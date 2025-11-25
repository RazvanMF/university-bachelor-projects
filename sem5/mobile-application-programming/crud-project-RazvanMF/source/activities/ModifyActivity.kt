package ro.kensierrat.dreamsheets.activities

import android.content.Intent
import android.graphics.Bitmap
import android.graphics.ImageDecoder
import android.net.Uri
import android.os.Bundle
import android.util.Log
import android.widget.Button
import android.widget.EditText
import android.widget.ImageButton
import android.widget.ImageView
import androidx.activity.ComponentActivity
import androidx.activity.result.contract.ActivityResultContracts
import androidx.appcompat.app.AlertDialog
import ro.kensierrat.dreamsheets.R
import ro.kensierrat.dreamsheets.domain.AlbumModel
import java.io.ByteArrayOutputStream

class ModifyActivity : ComponentActivity() {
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
        setContentView(R.layout.ticket_send_layout)

        val albumCover : ImageView = findViewById(R.id.addPicturePrompt)
        val galleryLauncher = registerForActivityResult(ActivityResultContracts.GetContent()) {
            galleryUri = it
            try{
                bitmap = ImageDecoder.decodeBitmap(
                    ImageDecoder.createSource(this.contentResolver,
                    galleryUri!!
                ))
                val stream : ByteArrayOutputStream = ByteArrayOutputStream()
                bitmap?.compress(Bitmap.CompressFormat.JPEG, 95, stream)
                bitmapByteArray = stream.toByteArray()
                albumCover.setImageBitmap(bitmap)
            }catch(e:Exception) {
                e.printStackTrace()
            }
        }

        albumCover.setOnClickListener {
            galleryLauncher.launch("image/*")
        }

//        if (savedInstanceState == null)
//            initializeData()
//        else
//            retrieveData(savedInstanceState)

        initializeData()
        prepareModifyButton()
        prepareReturnButton()
    }

//    override fun onSaveInstanceState(outState: Bundle) {
//        // Make sure to call the super method so that the states of our views are saved
//        super.onSaveInstanceState(outState)
//        // Save our own state now
//        val album = intent.getParcelableExtra("OLD_MODEL", AlbumModel::class.java)
//        var newAlbum : AlbumModel
//        if (bitmapByteArray.size > 0) {
//            newAlbum = AlbumModel(album!!.id,
//                title, author, genres, styles, releaseYear,
//                bitmapByteArray)
//        }
//        else {
//            newAlbum = AlbumModel(album!!.id,
//                title, author, genres, styles, releaseYear,
//                album.localCover)
//        }
//
//        val data : Array<AlbumModel> = arrayOf(newAlbum)
//        outState.putSerializable("STATE_DATA", data)
//    }

    private fun retrieveData(savedInstanceState: Bundle?) {
        var savedModel : AlbumModel? = null
        if (savedInstanceState != null) {
            val localData = savedInstanceState.getSerializable("STATE_DATA", Array<AlbumModel>::class.java)
            if (localData != null)
                savedModel = localData[0]
        }
        else
            throw Exception("INSTANCE SAVED BUT NO ENTITY")

        author = savedModel!!.artist
        title = savedModel.title
        releaseYear = savedModel.release
        genres = savedModel.genre.toMutableList()
        styles = savedModel.style.toMutableList()
        bitmap = savedModel.retrieveCoverBitmap()

        val album = intent.getParcelableExtra("OLD_MODEL", AlbumModel::class.java)
        val authorField: EditText = findViewById(R.id.addAlbumArtist)
        val titleField: EditText = findViewById(R.id.addAlbumTitle)
        val releaseField: EditText = findViewById(R.id.addAlbumReleaseYear)
        val genreField: EditText = findViewById(R.id.addAlbumGenre)
        val styleField: EditText = findViewById(R.id.addAlbumStyle)
        val albumCover : ImageView = findViewById(R.id.addPicturePrompt)

        authorField.setText(author)
        titleField.setText(title)
        releaseField.setText(releaseYear.toString())
        genreField.setText(savedModel.genreAsEditableString())
        styleField.setText(savedModel.styleAsEditableString())

        if (bitmap == null) {
            albumCover.setImageResource(R.drawable.vinyl_record_svgrepo_com)
        }
        else {
            albumCover.setImageBitmap(bitmap)
        }

        val sendButton : Button = findViewById(R.id.sendAlbumButtonText)
        sendButton.setText(R.string.modifyAlbumButtonText)
    }

    private fun initializeData() {
        val album = intent.getParcelableExtra("OLD_MODEL", AlbumModel::class.java)
        val authorField: EditText = findViewById(R.id.addAlbumArtist)
        val titleField: EditText = findViewById(R.id.addAlbumTitle)
        val releaseField: EditText = findViewById(R.id.addAlbumReleaseYear)
        val genreField: EditText = findViewById(R.id.addAlbumGenre)
        val styleField: EditText = findViewById(R.id.addAlbumStyle)
        val albumCover : ImageView = findViewById(R.id.addPicturePrompt)

        if (album != null) {
            author = album.artist
            title = album.title
            releaseYear = album.release
            genres = album.genre.toMutableList()
            styles = album.style.toMutableList()
            bitmap = album.retrieveCoverBitmap()

            if (bitmap == null) {
                albumCover.setImageResource(R.drawable.vinyl_record_svgrepo_com)
            }
            else {
                albumCover.setImageBitmap(bitmap)
            }

            authorField.setText(author)
            titleField.setText(title)
            releaseField.setText(releaseYear.toString())
            genreField.setText(album.genreAsEditableString())
            styleField.setText(album.styleAsEditableString())

            val sendButton : Button = findViewById(R.id.sendAlbumButtonText)
            sendButton.setText(R.string.modifyAlbumButtonText)
        }
    }

    fun prepareModifyButton() {
        val button: Button = findViewById(R.id.sendAlbumButtonText)
        val album = intent.getParcelableExtra("OLD_MODEL", AlbumModel::class.java)
        val position = intent.getParcelableExtra("POSITION", Integer::class.java)

        button.setOnClickListener {
            prepareData()
            if (!validateData()) {
                val builder = AlertDialog.Builder(this@ModifyActivity)
                builder.setMessage("VALIDATION FAILURE")
                    .setCancelable(false)
                    .setNeutralButton("OK", { dialog, id -> dialog.dismiss() })
                    .setTitle("PROMPT")

                val alert = builder.create()
                alert.show()
                return@setOnClickListener
            }

            val newAlbum = AlbumModel(album!!.id,
                title, author, genres, styles, releaseYear,
                bitmapByteArray)

            val parentIntent: Intent = intent
            parentIntent.putExtra("COMPONENT_RETURNED", newAlbum)
            parentIntent.putExtra("POSITION", position)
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
        val authorField: EditText = findViewById(R.id.addAlbumArtist)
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
        bitmap?.compress(Bitmap.CompressFormat.JPEG, 95, stream)
        bitmapByteArray = stream.toByteArray()
    }

    private fun validateData() : Boolean {
        if (author.isEmpty() || title.isEmpty() || releaseYear <= 0 || genres.size == 0 || styles.size == 0)
            return false;

        Log.d("sizes", bitmapByteArray.size.toString())
        if (bitmapByteArray.size > 589824)
            return false

        return true;
    }
}