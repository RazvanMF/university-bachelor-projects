package ro.kensierrat.dreamsheets

import android.annotation.SuppressLint
import android.app.Activity
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.net.Uri
import android.os.Bundle
import android.util.Log
import android.widget.ImageButton
import androidx.activity.ComponentActivity
import androidx.activity.result.contract.ActivityResultContracts
import androidx.appcompat.app.AlertDialog
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import ro.kensierrat.dreamsheets.activities.AddActivity
import ro.kensierrat.dreamsheets.domain.AlbumModel
import ro.kensierrat.dreamsheets.storage.AlbumRepository
import ro.kensierrat.dreamsheets.views.AlbumCustomAdapter
import java.util.UUID

class MainActivity : ComponentActivity() {
    var repository: AlbumRepository = AlbumRepository(mutableMapOf<UUID, AlbumModel>())
    var data = mutableListOf<AlbumModel>()

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.main_layout)

        inMemoryDataPreparation()
        runtimeRecyclerInitialization()
    }

    override fun onResume() {
        super.onResume()
    }

    fun inMemoryDataPreparation() {
        this.data = mutableListOf<AlbumModel>(
            AlbumModel(java.util.UUID.randomUUID(), "E•MO•TION", "Carly Rae Jepsen", listOf("Electronic", "Pop"), listOf("Dance-pop", "Synth-pop"), 2015),
            AlbumModel(java.util.UUID.randomUUID(), "E•MO•TION Side B+", "Carly Rae Jepsen", listOf("Pop"), listOf("Synth-pop"), 2017),
            AlbumModel(java.util.UUID.randomUUID(), "The Marshall Mathers LP", "Eminem", listOf("Hip Hop"), listOf("Hardcore Hip-hop", "Horrorcore", "Pop Rap"), 2000),
            AlbumModel(java.util.UUID.randomUUID(), "The Eminem Show", "Eminem", listOf("Hip Hop"), listOf("Hardcore Hip-hop", "Pop Rap"), 2002),
            AlbumModel(java.util.UUID.randomUUID(), "Recovery", "Eminem", listOf("Hip Hop"), listOf("Hardcore Hip-hop", "Pop Rap"), 2010),
            AlbumModel(java.util.UUID.randomUUID(), "Violator", "Depeche Mode", listOf("Electronic"), listOf("Synth-pop"), 1990),
            AlbumModel(java.util.UUID.randomUUID(), "Playing The Angel", "Depeche Mode", listOf("Electronic", "Rock"), listOf("Synth-pop", "Electro", "Downtempo", "Lettfield"), 2005),
            AlbumModel(java.util.UUID.randomUUID(), "Coat Of Arms", "Sabaton", listOf("Rock"), listOf("Power Metal"), 2010),
            AlbumModel(java.util.UUID.randomUUID(), "Heroes", "Sabaton", listOf("Rock"), listOf("Power Metal", "Heavy Metal"), 2014),
            AlbumModel(java.util.UUID.randomUUID(), "Evangelion Finally", "* Various Artists", listOf("Electronic", "Jazz", "Pop"), listOf("J-pop", "Acid Jazz", "Swing"), 2020),
        )

        val repoImage: MutableMap<UUID, AlbumModel> = mutableMapOf()
        for (album in data) {
            repoImage[album.id] = album
        }
        repository = AlbumRepository(repoImage)
    }

    fun runtimeRecyclerInitialization() {
        val recyclerList = findViewById<RecyclerView>(R.id.albumRecyclerViewList)
        recyclerList.layoutManager = LinearLayoutManager(this)
        val adapter = AlbumCustomAdapter(data)

        adapter.setOnDeleteButtonPress(object : AlbumCustomAdapter.OnClickListener {
            override fun onClick(position: Int, model: AlbumModel, uuid: UUID) {

                val builder = AlertDialog.Builder(this@MainActivity)
                builder.setMessage("Are you sure you want to delete the album ${repository.get(uuid)?.title}?")
                    .setCancelable(false)
                    .setPositiveButton("Yes") { dialog, id ->
                        data.removeAt(position)
                        repository.delete(uuid)
                        adapter.notifyItemRemoved(position)
                    }
                    .setNegativeButton("No") { dialog, id ->
                        dialog.dismiss()
                    }
                    .setTitle("PROMPT")

                val alert = builder.create()
                alert.show()
            }
        })

        val button: ImageButton = findViewById(R.id.addButton)
        val launcher = registerForActivityResult(ActivityResultContracts.StartActivityForResult())
        {
            if (it.resultCode == Activity.RESULT_OK) {
                val data: Intent? = it.data;
                val newAlbumModel = data?.getParcelableExtra("COMPONENT_RETURNED", AlbumModel::class.java)

                if (newAlbumModel != null) {
                    this.data.add(newAlbumModel)
                    repository.add(newAlbumModel)
                    adapter.notifyItemInserted(this.data.size - 1)
                }
            }
        }
        button.setOnClickListener {
            val intent: Intent = Intent(this, AddActivity::class.java)
            launcher.launch(intent)
        }

        recyclerList.adapter = adapter
    }
}