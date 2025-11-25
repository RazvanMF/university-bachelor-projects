package ro.kensierrat.dreamsheets

import android.app.Activity
import android.content.Intent
import android.os.Bundle
import android.util.Log
import android.widget.ImageButton
import androidx.activity.ComponentActivity
import androidx.activity.result.contract.ActivityResultContracts
import androidx.appcompat.app.AlertDialog
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import ro.kensierrat.dreamsheets.activities.AddActivity
import ro.kensierrat.dreamsheets.activities.ModifyActivity
import ro.kensierrat.dreamsheets.domain.AlbumModel
import ro.kensierrat.dreamsheets.storage.AlbumRepository
import ro.kensierrat.dreamsheets.storage.DBHelper
import ro.kensierrat.dreamsheets.views.AlbumCustomAdapter
import java.util.UUID

class MainActivity : ComponentActivity() {
    var repository: AlbumRepository = AlbumRepository(mutableMapOf<UUID, AlbumModel>())
    var data = mutableListOf<AlbumModel>()

    val db = DBHelper(this)

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.main_layout)

//        if (savedInstanceState != null)
//            retrieveOldState(savedInstanceState)
//        else
//            inMemoryDataPreparation()
        //inMemoryDataPreparation()
        retrieveFromDB()
        runtimeRecyclerInitialization()
    }

//    override fun onSaveInstanceState(outState: Bundle) {
//        // Make sure to call the super method so that the states of our views are saved
//        super.onSaveInstanceState(outState)
//        // Save our own state now
//        outState.putSerializable("STATE_DATA", data.toTypedArray())
//    }

    override fun onResume() {
        super.onResume()
    }

    fun retrieveFromDB() {
        for (album in db.getAllAlbums()) {
            data.add(album)
        }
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

//        for (album in data) {
//            db.addAlbum(album)
//        }

        initializeInMemoryRepo()
    }

    fun retrieveOldState(savedInstanceState: Bundle?) {
        if (savedInstanceState != null) {
            val localData = savedInstanceState.getSerializable("STATE_DATA", Array<AlbumModel>::class.java)
            if (localData != null)
                data = localData.toMutableList()
        }
        initializeInMemoryRepo()
    }

    fun initializeInMemoryRepo() {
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

        // the card's delete button
        adapter.setOnDeleteButtonPress(object : AlbumCustomAdapter.OnClickListener {
            override fun onClick(position: Int, model: AlbumModel, uuid: UUID) {

                val builder = AlertDialog.Builder(this@MainActivity)
                builder.setMessage("Are you sure you want to delete the album \"${model.title}\"?")
                    .setCancelable(false)
                    .setPositiveButton("Yes") { dialog, id ->
                        data.removeAt(position)
                        //repository.delete(uuid)
                        db.deleteAlbumByUUID(model.id.toString())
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

        // the card's update button
        val editLauncher = registerForActivityResult(ActivityResultContracts.StartActivityForResult()) {
            if (it.resultCode == Activity.RESULT_OK) {
                val retrievedData: Intent? = it.data
                val editedAlbumModel = retrievedData?.getParcelableExtra(
                    "COMPONENT_RETURNED",
                    AlbumModel::class.java
                )
                val position = retrievedData?.getParcelableExtra("POSITION", Integer::class.java)
                Log.e("F", position.toString())
                if (editedAlbumModel != null) {
                    data[position!!.toInt()] = editedAlbumModel
                    db.updateItem(editedAlbumModel)
                    //repository.modify(editedAlbumModel.id, editedAlbumModel)
                    adapter.notifyItemChanged(position.toInt())
                }
            }
        }
        adapter.setOnEditButtonPress(object :  AlbumCustomAdapter.OnClickListener {
            override fun onClick(position: Int, model: AlbumModel, uuid: UUID) {
                val intent: Intent = Intent(this@MainActivity, ModifyActivity::class.java)
                intent.putExtra("OLD_MODEL", model)
                intent.putExtra("POSITION", position)
                editLauncher.launch(intent)
            }
        })

        // the card's info button
        adapter.setOnInfoButtonPress(object : AlbumCustomAdapter.OnClickListener {
            override fun onClick(position: Int, model: AlbumModel, uuid: UUID) {
                val builder = AlertDialog.Builder(this@MainActivity)
                builder.setMessage("Album #ID - $uuid\n\n\tTitle: ${model.title}\n\tArtist: ${model.artist}\n\tGenres: ${model.genre}\n\tStyles: ${model.style}\n\tRelease Year: ${model.release}")
                    .setCancelable(false)
                    .setNeutralButton("OK", { dialog, id -> dialog.dismiss() })
                    .setTitle("PROMPT")

                val alert = builder.create()
                alert.show()
            }
        })


        // the global add button
        val addbutton: ImageButton = findViewById(R.id.addButton)
        val launcher = registerForActivityResult(ActivityResultContracts.StartActivityForResult())
        {
            if (it.resultCode == Activity.RESULT_OK) {
                val data: Intent? = it.data;
                val newAlbumModel = data?.getParcelableExtra("COMPONENT_RETURNED", AlbumModel::class.java)

                if (newAlbumModel != null) {
                    this.data.add(newAlbumModel)
                    db.addAlbum(newAlbumModel)
                    //repository.add(newAlbumModel)
                    adapter.notifyItemInserted(this.data.size - 1)
                }
            }
        }
        addbutton.setOnClickListener {
            val intent: Intent = Intent(this, AddActivity::class.java)
            launcher.launch(intent)
        }

        recyclerList.adapter = adapter
    }
}