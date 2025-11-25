package ro.kensierrat.dreamsheets.domain

import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.net.Uri
import android.os.Parcelable
import java.util.UUID
import kotlinx.parcelize.Parcelize
import java.time.LocalDate

@Parcelize
data class AlbumModel(val id: UUID, val title: String, val author: String, val genre: List<String>, val style: List<String>, val release: Int, var localCover: ByteArray? = null) : Parcelable {
    override fun equals(other: Any?): Boolean {
        if (this === other) return true;
        if (other !is AlbumModel) return false;

        return (this.id == other.id) || (this.author == other.author && this.title == other.title)
    }

    override fun hashCode(): Int {
        var result = id.hashCode()
        result = 31 * result + title.hashCode()
        result = 31 * result + author.hashCode()
        result = 31 * result + genre.hashCode()
        result = 31 * result + style.hashCode()
        result = 31 * result + release.hashCode()
        return result
    }

    public fun genreAsString(): String {
        var genreUnified = ""
        var counter = 0
        for (g in genre) {
            genreUnified += g
            if (counter < genre.size - 1)
                genreUnified += ", "
            counter += 1
        }
        return genreUnified
    }

    public fun styleAsString(): String {
        var styleUnified = ""
        var counter = 0
        for (g in style) {
            styleUnified += g
            if (counter < style.size - 1)
                styleUnified += ", "
            counter += 1
        }
        return styleUnified
    }

    public fun retrieveCoverBitmap(): Bitmap? {
        if (localCover != null)
            return BitmapFactory.decodeByteArray(localCover, 0, localCover!!.size)
        return null
    }

    override fun toString(): String {
        return "Album @$id: $title (by $author), released on $release. Genre is ${genreAsString()} and style is ${styleAsString()}."
    }
}