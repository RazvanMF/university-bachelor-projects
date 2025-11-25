package ro.kensierrat.dreamsheets.storage

import android.content.ContentValues
import android.content.Context
import android.database.Cursor
import android.database.sqlite.SQLiteDatabase
import android.database.sqlite.SQLiteOpenHelper
import android.util.Log
import android.widget.Toast
import androidx.core.database.getBlobOrNull
import ro.kensierrat.dreamsheets.domain.AlbumModel
import java.sql.SQLException
import java.util.Base64
import java.util.UUID

class DBHelper(private val context: Context) :
    SQLiteOpenHelper(context, DATABASE_NAME, null, DATABASE_VERSION) {

    // below is the method for creating a database by a sqlite query
    override fun onCreate(db: SQLiteDatabase) {
        // below is a sqlite query, where column names
        // along with their data types is given
        val query = ("CREATE TABLE " + TABLE_NAME + " ("
                + ID_COL + " INTEGER PRIMARY KEY, " +
                UUID_COL + " TEXT," +
                TITLE_COL + " TEXT," +
                ARTIST_COL + " TEXT," +
                GENRE_COL + " TEXT," +
                STYLE_COL + " TEXT," +
                RELEASE_COL + " INTEGER," +
                COVER_COL + " BLOB" +
                ")")

        // we are calling sqlite
        // method for executing our query
        db.execSQL(query)
    }

    override fun onUpgrade(db: SQLiteDatabase, old: Int, new: Int) {
        // this method is to check if table already exists
        db.execSQL("DROP TABLE IF EXISTS " + TABLE_NAME)
        onCreate(db)
    }

    // This method is for adding data in our database
    fun addAlbum(item: AlbumModel){
        val db = this.writableDatabase

        try {
            val values = ContentValues()
            values.put(UUID_COL, item.id.toString())
            values.put(TITLE_COL, item.title)
            values.put(ARTIST_COL, item.artist)
            values.put(GENRE_COL, item.genreAsString())
            values.put(STYLE_COL, item.styleAsString())
            values.put(RELEASE_COL, item.release)
            values.put(COVER_COL, item.localCover)
            val result = db.insert(TABLE_NAME, null, values)
            if (result == -1L) {
                Log.e("ItemsDbHelper", "Error inserting item into database")
                Toast.makeText(context, "Error inserting item into database", Toast.LENGTH_SHORT).show()
            }
        } catch (e: SQLException) {
            Log.e("ItemsDbHelper", "Database insertion error: ${e.message}")
            Toast.makeText(context, "Database error during insertion", Toast.LENGTH_SHORT).show()
        } finally {
            db.close()
        }
    }

    // below method is to get
    // all data from our database
    fun getAllAlbums(): List<AlbumModel> {
        val db = this.readableDatabase
        val itemList: MutableList<AlbumModel> = mutableListOf()
        val results = db.rawQuery("SELECT * FROM " + TABLE_NAME, null)
        try {
            with(results) {
                while (moveToNext()) {
                    val id = getString(getColumnIndexOrThrow(ID_COL))
                    val uuid = UUID.fromString(getString(getColumnIndexOrThrow(UUID_COL)))
                    val title = getString(getColumnIndexOrThrow(TITLE_COL))
                    val artist = getString(getColumnIndexOrThrow(ARTIST_COL))
                    val genre = getString(getColumnIndexOrThrow(GENRE_COL)).split(", ")
                    val style = getString(getColumnIndexOrThrow(STYLE_COL)).split(", ")
                    val release = getInt(getColumnIndexOrThrow(RELEASE_COL))
                    val cover = getBlobOrNull(getColumnIndexOrThrow(COVER_COL))
                    itemList.add(AlbumModel(uuid, title, artist, genre, style, release, cover))
                }
            }
        } catch (e: Exception) {
            Log.e("ItemsDbHelper", "Database read error: ${e.message}")
            Toast.makeText(context, "Error reading items from database", Toast.LENGTH_SHORT).show()
        } finally {
            results?.close()
            db.close()
        }
        return itemList
    }

    fun deleteAlbumByUUID(id: String) {
        val db = writableDatabase
        try {
            val rowsDeleted = db.delete(TABLE_NAME, "$UUID_COL = ?", arrayOf(id))
            if (rowsDeleted == 0) {
                Log.e("ItemsDbHelper", "No rows deleted for ID: $id")
                Toast.makeText(context, "No item found to delete", Toast.LENGTH_SHORT).show()
            }
        } catch (e: SQLException) {
            Log.e("ItemsDbHelper", "Database deletion error: ${e.message}")
            Toast.makeText(context, "Database error during deletion", Toast.LENGTH_SHORT).show()
        } finally {
            db.close()
        }
    }

    fun updateItem(item: AlbumModel) {
        val db = writableDatabase
        try {
            val values = ContentValues().apply {
                put(TITLE_COL, item.title)
                put(ARTIST_COL, item.artist)
                put(GENRE_COL, item.genreAsString())
                put(STYLE_COL, item.styleAsString())
                put(RELEASE_COL, item.release)
                put(COVER_COL, item.localCover)
            }
            val rowsAffected = db.update(
                TABLE_NAME,
                values,
                "$UUID_COL = ?",
                arrayOf(item.id.toString())
            )
            if (rowsAffected == 0) {
                Log.e("ItemsDbHelper", "No rows updated for ID: ${item.id}")
                Toast.makeText(context, "No item found to update", Toast.LENGTH_SHORT).show()
            }
        } catch (e: SQLException) {
            Log.e("ItemsDbHelper", "Database update error: ${e.message}")
            Toast.makeText(context, "Database error during update", Toast.LENGTH_SHORT).show()
        } finally {
            db.close()
        }
    }

    companion object{
        // here we have defined variables for our database
        private val DATABASE_NAME = "LOCALDB"

        private val DATABASE_VERSION = 1

        val TABLE_NAME = "albums"

        val ID_COL = "id"
        val UUID_COL = "uuid"
        val TITLE_COL = "title"
        val ARTIST_COL = "artist"
        val GENRE_COL = "genre"
        val STYLE_COL = "style"
        val RELEASE_COL = "release"
        val COVER_COL = "cover"
    }
}