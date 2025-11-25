package ro.kensierrat.dreamsheets.activities

import android.content.ContentResolver
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.ImageDecoder
import android.net.Uri
import android.os.Bundle
import android.provider.MediaStore
import android.widget.Button
import android.widget.EditText
import android.widget.ImageButton
import android.widget.ImageView
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.activity.result.contract.ActivityResultContracts
import androidx.appcompat.app.AlertDialog
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.tooling.preview.Preview
import com.google.android.material.textfield.TextInputLayout
import ro.kensierrat.dreamsheets.MainActivity
import ro.kensierrat.dreamsheets.R
import ro.kensierrat.dreamsheets.activities.ui.theme.DreamSheetsTheme
import ro.kensierrat.dreamsheets.domain.AlbumModel
import java.io.ByteArrayOutputStream

class AddActivity : ComponentActivity() {
    var title: String = ""
    var author: String = ""
    var releaseYear: Int = 0
    var genres: MutableList<String> = mutableListOf()
    var styles: MutableList<String> = mutableListOf()
    var bitmapByteArray: ByteArray = ByteArray(0)

    var galleryUri : Uri? = null
    var bitmap: Bitmap? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.add_layout)

        val albumCover : ImageView = findViewById(R.id.addPicturePrompt)
        val galleryLauncher = registerForActivityResult(ActivityResultContracts.GetContent()) {
            galleryUri = it
            try{
                bitmap = ImageDecoder.decodeBitmap(ImageDecoder.createSource(this.contentResolver,
                    galleryUri!!
                ))
                albumCover.setImageBitmap(bitmap)
            }catch(e:Exception) {
                e.printStackTrace()
            }
        }

        albumCover.setOnClickListener {
            galleryLauncher.launch("image/*")
        }
        prepareAddButton()
        prepareReturnButton()
    }

    fun prepareAddButton() {
        val button: Button = findViewById(R.id.addAlbumButtonText)

        button.setOnClickListener {
            prepareData()
            if (!validateData()) {
                val builder = AlertDialog.Builder(this@AddActivity)
                builder.setMessage("VALIDATION FAILURE")
                    .setCancelable(false)
                    .setNeutralButton("OK", { dialog, id -> dialog.dismiss() })
                    .setTitle("PROMPT")

                val alert = builder.create()
                alert.show()
                return@setOnClickListener
            }

            val newAlbum = AlbumModel(java.util.UUID.randomUUID(),
                title, author, genres, styles, releaseYear,
                bitmapByteArray)

            val parentIntent: Intent = intent
            parentIntent.putExtra("COMPONENT_RETURNED", newAlbum)
            setResult(RESULT_OK, intent)
            finish()
        }
    }

    fun prepareReturnButton() {
        val button: ImageButton = findViewById(R.id.addReturnButton)
        button.setOnClickListener {
            val parentIntent: Intent = intent
            setResult(RESULT_CANCELED, intent)
            finish()
        }
    }

    private fun prepareData() {
        val authorField: EditText = findViewById(R.id.addAlbumAuthor)
        val titleField: EditText = findViewById(R.id.addAlbumTitle)
        val releaseField: EditText = findViewById(R.id.addAlbumReleaseYear)
        val genreField: EditText = findViewById(R.id.addAlbumGenre)
        val styleField: EditText = findViewById(R.id.addAlbumStyle)

        author = authorField.text.toString()
        title = titleField.text.toString()
        try {
            releaseYear = releaseField.text.toString().toInt()
        }
        catch (e : Exception) {
            releaseYear = -1
        }
        genres = genreField.text.split("\n").toMutableList()
        styles = styleField.text.split("\n").toMutableList()

        val stream : ByteArrayOutputStream = ByteArrayOutputStream()
        bitmap?.compress(Bitmap.CompressFormat.PNG, 100, stream)
        bitmapByteArray = stream.toByteArray()
    }

    private fun validateData() : Boolean {
        if (author.length == 0 || title.length == 0 || releaseYear <= 0 || genres.size == 0 || styles.size == 0)
            return false;
        return true;
    }
}