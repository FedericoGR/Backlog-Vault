package dev.backlogvault.app

import android.app.Activity
import android.content.ClipData
import android.content.ClipboardManager
import android.content.Intent
import android.net.Uri
import android.provider.DocumentsContract
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.util.concurrent.Executors

class MainActivity : FlutterActivity() {
    private val writer = Executors.newSingleThreadExecutor()
    private var pending: Pair<MethodCall, MethodChannel.Result>? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "backlog_vault/recap")
            .setMethodCallHandler { call, result ->
                try {
                    when (call.method) {
                        "canShare" -> result.success(true)
                        "save", "folder" -> pickDestination(call, result)
                        "write" -> write(call, result, Uri.parse(call.argument<String>("folder")!!))
                        "copy", "share" -> {
                            sendImages(call)
                            result.success(null)
                        }
                        else -> result.notImplemented()
                    }
                } catch (e: Exception) {
                    result.error("recap", "Operation unavailable", null)
                }
            }
    }

    private fun pickDestination(call: MethodCall, result: MethodChannel.Result) {
        check(pending == null)
        val intent = if (call.method == "save") {
            Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
                addCategory(Intent.CATEGORY_OPENABLE)
                type = "image/png"
                putExtra(Intent.EXTRA_TITLE, call.argument<String>("name"))
            }
        } else Intent(Intent.ACTION_OPEN_DOCUMENT_TREE)
        startActivityForResult(intent, PICK_RECAP)
        pending = call to result
    }

    @Deprecated("FlutterActivity forwards plugin results through this callback")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (requestCode != PICK_RECAP) {
            super.onActivityResult(requestCode, resultCode, data)
            return
        }
        val (call, result) = pending ?: return
        pending = null
        val uri = data?.data
        when {
            resultCode == Activity.RESULT_CANCELED -> result.success(null)
            resultCode != Activity.RESULT_OK || uri == null -> result.error("picker", "No destination", null)
            call.method == "folder" -> result.success(uri.toString())
            else -> write(call, result, uri)
        }
    }

    // SAF creates a new document for each page, without raw storage permissions.
    private fun write(call: MethodCall, result: MethodChannel.Result, uri: Uri) {
        writer.execute {
            try {
                val target = if (call.method == "write") {
                    val folder = DocumentsContract.buildDocumentUriUsingTree(
                        uri, DocumentsContract.getTreeDocumentId(uri)
                    )
                    checkNotNull(DocumentsContract.createDocument(
                        contentResolver, folder, "image/png", call.argument<String>("name")!!
                    ))
                } else uri
                checkNotNull(contentResolver.openOutputStream(target)).use {
                    it.write(call.argument<ByteArray>("bytes")!!)
                }
                result.success(true)
            } catch (e: Exception) {
                result.error("write", "Cannot save image", null)
            }
        }
    }

    private fun sendImages(call: MethodCall) {
        val uris = (call.arguments as List<*>).mapTo(ArrayList()) {
            FileProvider.getUriForFile(this, "$packageName.recap", File(it as String))
        }
        val images = ClipData.newUri(contentResolver, "Backlog Vault", uris.first())
        uris.drop(1).forEach { images.addItem(ClipData.Item(it)) }
        if (call.method == "copy") {
            checkNotNull(getSystemService(ClipboardManager::class.java)).setPrimaryClip(images)
            return
        }
        val single = uris.size == 1
        val intent = Intent(if (single) Intent.ACTION_SEND else Intent.ACTION_SEND_MULTIPLE).apply {
            type = "image/png"
            if (single) putExtra(Intent.EXTRA_STREAM, uris.first())
            else putParcelableArrayListExtra(Intent.EXTRA_STREAM, uris)
            clipData = images
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        }
        startActivity(Intent.createChooser(intent, null))
    }

    override fun onDestroy() {
        writer.shutdown()
        super.onDestroy()
    }

    private companion object {
        const val PICK_RECAP = 7362
    }
}
