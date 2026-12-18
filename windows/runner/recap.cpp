#include "recap.h"

#include <flutter/method_channel.h>
#include <flutter/standard_method_codec.h>
#include <shobjidl.h>
#include <wincodec.h>
#include <winrt/Windows.ApplicationModel.DataTransfer.h>
#include <winrt/Windows.Foundation.Collections.h>
#include <winrt/Windows.Storage.h>

#include <future>
#include <memory>
#include <vector>

namespace {
using namespace winrt::Windows::ApplicationModel::DataTransfer;
using namespace winrt::Windows::Storage;
using winrt::check_hresult;
using Bytes = std::vector<uint8_t>;

bool Publish(UINT format, const Bytes& bytes) {
  HGLOBAL block = GlobalAlloc(GMEM_MOVEABLE, bytes.size());
  if (!block) return false;
  if (auto target = GlobalLock(block)) {
    memcpy(target, bytes.data(), bytes.size());
    GlobalUnlock(block);
    if (SetClipboardData(format, block)) return true;  // OS owns the block.
  }
  GlobalFree(block);
  return false;
}

// CF_DIB works in legacy image editors. Also publish the lossless PNG.
void CopyImage(HWND window, const Bytes& png) {
  auto factory = winrt::create_instance<IWICImagingFactory>(CLSID_WICImagingFactory);
  winrt::com_ptr<IWICStream> stream;
  check_hresult(factory->CreateStream(stream.put()));
  check_hresult(stream->InitializeFromMemory(const_cast<BYTE*>(png.data()),
                                              static_cast<DWORD>(png.size())));
  winrt::com_ptr<IWICBitmapDecoder> decoder;
  check_hresult(factory->CreateDecoderFromStream(
      stream.get(), nullptr, WICDecodeMetadataCacheOnLoad, decoder.put()));
  winrt::com_ptr<IWICBitmapFrameDecode> frame;
  check_hresult(decoder->GetFrame(0, frame.put()));
  winrt::com_ptr<IWICBitmapSource> source;
  check_hresult(WICConvertBitmapSource(GUID_WICPixelFormat32bppBGR, frame.get(), source.put()));
  UINT width, height;
  check_hresult(source->GetSize(&width, &height));
  if (!width || !height || width > 1920 || height > 1920) throw winrt::hresult_invalid_argument();
  BITMAPINFOHEADER header{};
  header.biSize = sizeof(header);
  header.biWidth = static_cast<LONG>(width);
  header.biHeight = -static_cast<LONG>(height);
  header.biPlanes = 1;
  header.biBitCount = 32;
  header.biSizeImage = width * height * 4;
  Bytes dib(sizeof(header) + header.biSizeImage);
  memcpy(dib.data(), &header, sizeof(header));
  check_hresult(source->CopyPixels(nullptr, width * 4, header.biSizeImage,
                                   dib.data() + sizeof(header)));
  if (!OpenClipboard(window)) winrt::throw_last_error();
  const bool copied = EmptyClipboard() && Publish(CF_DIB, dib);
  if (copied) Publish(RegisterClipboardFormatW(L"PNG"), png);
  CloseClipboard();
  if (!copied) throw winrt::hresult_error(E_FAIL);
}

struct ShareSheet {
  HWND window;
  DataTransferManager manager{nullptr};
  DataTransferManager::DataRequested_revoker request;

  bool Available() {
    if (!DataTransferManager::IsSupported()) return false;
    if (!manager) {
      auto interop = winrt::get_activation_factory<DataTransferManager, IDataTransferManagerInterop>();
      check_hresult(interop->GetForWindow(window, winrt::guid_of<DataTransferManager>(),
                                         winrt::put_abi(manager)));
    }
    return true;
  }

  void Show(const flutter::EncodableList& paths) {
    if (!Available()) throw winrt::hresult_error(E_NOTIMPL);
    // Resolve local files on an MTA before handing them to the system picker.
    auto items = std::async(std::launch::async, [&paths] {
      winrt::init_apartment();
      std::vector<IStorageItem> files;
      for (const auto& path : paths) {
        auto name = winrt::to_hstring(std::get<std::string>(path));
        files.push_back(StorageFile::GetFileFromPathAsync(name).get().as<IStorageItem>());
      }
      return files;
    }).get();
    request = manager.DataRequested(winrt::auto_revoke,
        [items = std::move(items)](auto const&, DataRequestedEventArgs const& args) {
          auto data = args.Request().Data();
          data.Properties().Title(L"Backlog Vault");
          data.SetStorageItems(items, true);
        });
    auto interop = winrt::get_activation_factory<DataTransferManager, IDataTransferManagerInterop>();
    check_hresult(interop->ShowShareUIForWindow(window));
  }
};
}  // namespace

void RegisterRecap(flutter::BinaryMessenger* messenger, HWND window) {
  flutter::MethodChannel<> channel(messenger, "backlog_vault/recap",
                                   &flutter::StandardMethodCodec::GetInstance());
  auto sheet = std::make_shared<ShareSheet>();
  sheet->window = window;
  channel.SetMethodCallHandler([sheet](const auto& call, auto result) {
    try {
      if (call.method_name() == "canShare") {
        result->Success(flutter::EncodableValue(sheet->Available()));
        return;
      }
      if (call.method_name() == "copy") {
        CopyImage(sheet->window, std::get<Bytes>(*call.arguments()));
      } else if (call.method_name() == "share") {
        sheet->Show(std::get<flutter::EncodableList>(*call.arguments()));
      } else {
        result->NotImplemented();
        return;
      }
      result->Success();
    } catch (...) {
      result->Error("recap", "Windows operation unavailable");
    }
  });
}
