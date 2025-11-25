package ro.kensierrat.dreamsheets.storage

import ro.kensierrat.dreamsheets.domain.AlbumModel
import java.util.UUID

class AlbumRepository(
    private val storage: MutableMap<UUID, AlbumModel>
) {
    public fun add(album: AlbumModel) {
        storage[album.id] = album;
    }

    public fun modify(id: UUID, new_album: AlbumModel) {
        if (new_album.id != id)
            throw Exception("nope")

        storage[id] = new_album
    }

    public fun delete(id: UUID) {
        storage.remove(id)
    }

    public fun getAll(): MutableList<AlbumModel> {
        return storage.values.toMutableList()
    }

    public fun get(id: UUID): AlbumModel? {
        return storage[id]
    }

    public fun size(): Int {
        return storage.size
    }
}