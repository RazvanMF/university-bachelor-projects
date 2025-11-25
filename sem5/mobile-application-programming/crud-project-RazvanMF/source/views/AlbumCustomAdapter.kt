package ro.kensierrat.dreamsheets.views

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.ImageButton
import android.widget.ImageView
import android.widget.TextView
import androidx.recyclerview.widget.RecyclerView
import ro.kensierrat.dreamsheets.R
import ro.kensierrat.dreamsheets.domain.AlbumModel
import java.util.UUID

class AlbumCustomAdapter(private val dataSet: MutableList<AlbumModel>) : RecyclerView.Adapter<AlbumCustomAdapter.ViewHolder>() {

    private var onDeleteButtonPress: OnClickListener? = null
    private var onEditButtonPress: OnClickListener? = null
    private var onInfoButtonPress: OnClickListener? = null
    // in order to create new views for the recycler
    override fun onCreateViewHolder(
        parent: ViewGroup,
        viewType: Int
    ): AlbumCustomAdapter.ViewHolder {
        val view = LayoutInflater.from(parent.context).inflate(R.layout.list_element, parent, false)
        return ViewHolder(view)
    }

    override fun onBindViewHolder(holder: AlbumCustomAdapter.ViewHolder, position: Int) {
        val currentAlbum = dataSet[position]
        holder.albumArtistView.text = currentAlbum.artist
        holder.albumTitleView.text = currentAlbum.title
        holder.albumReleaseView.text = currentAlbum.release.toString()
        holder.albumGenreView.text = currentAlbum.genreAsString()
        holder.albumStyleView.text = currentAlbum.styleAsString()
        if (currentAlbum.retrieveCoverBitmap() == null) {
            holder.albumCoverView.setImageResource(R.drawable.vinyl_record_svgrepo_com)
        }
        else {
            holder.albumCoverView.setImageBitmap(currentAlbum.retrieveCoverBitmap())
        }

        holder.albumInfoButton.setImageResource(R.drawable.baseline_info_24)
        holder.albumModifyButton.setImageResource(R.drawable.baseline_handyman_24)
        holder.albumDeleteButton.setImageResource(R.drawable.baseline_delete_24)

        holder.albumDeleteButton.setOnClickListener {
            onDeleteButtonPress?.onClick(holder.bindingAdapterPosition, currentAlbum, currentAlbum.id)
        }

        holder.albumModifyButton.setOnClickListener {
            onEditButtonPress?.onClick(holder.bindingAdapterPosition, currentAlbum, currentAlbum.id)
        }

        holder.albumInfoButton.setOnClickListener {
            onInfoButtonPress?.onClick(holder.bindingAdapterPosition, currentAlbum, currentAlbum.id)
        }
    }

    override fun getItemCount(): Int {
        return dataSet.size
    }

    fun setOnDeleteButtonPress(listener: OnClickListener?) {
        this.onDeleteButtonPress = listener
    }

    fun setOnEditButtonPress(listener: OnClickListener?) {
        this.onEditButtonPress = listener
    }

    fun setOnInfoButtonPress(listener: OnClickListener?) {
        this.onInfoButtonPress = listener
    }

    interface OnClickListener {
        fun onClick(position: Int, model: AlbumModel, uuid: UUID)
    }

    class ViewHolder(itemView: View) : RecyclerView.ViewHolder(itemView) {
        val albumArtistView: TextView = this.itemView.findViewById(R.id.albumArtist)
        val albumTitleView: TextView = this.itemView.findViewById(R.id.albumTitle)
        val albumGenreView: TextView = this.itemView.findViewById(R.id.albumGenre)
        val albumStyleView: TextView = this.itemView.findViewById(R.id.albumStyle)
        val albumReleaseView: TextView = this.itemView.findViewById(R.id.albumRelease)
        val albumCoverView: ImageView = this.itemView.findViewById(R.id.albumCoverImage)

        val albumInfoButton: ImageButton = this.itemView.findViewById(R.id.infoButton)
        val albumModifyButton: ImageButton = this.itemView.findViewById(R.id.modifyButton)
        val albumDeleteButton: ImageButton = this.itemView.findViewById(R.id.deleteButton)
    }

}