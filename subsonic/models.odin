package subsonic

// A media.
Child :: struct {
	id:       string, // The id of the media.
	title:    string, // The media name.
	duration: int, // The duration of the media in seconds.
	is_video: bool `json:"isVideo"`, // Media is a video
}

// Explicit status of the media.
//
// Values: 'clean','explicit',''
Explicit_Status :: distinct string

// Playlist.
Playlist :: struct {
	id:         string, // Id of the playlist
	name:       string, // Name of the playlist
	public:     bool, // Is the playlist public
	song_count: int `json:"songCount"`, // number of songs
	duration:   int, // Playlist duration in seconds
}

// Playlist.
Playlist_With_Songs :: struct {
	id:         string, // Id of the playlist
	name:       string, // Name of the playlist
	public:     bool, // Is the playlist public
	song_count: int `json:"songCount"`, // number of songs
	duration:   int, // Playlist duration in seconds
	entry:      []Child, // The list of songs
}

// A bookmark.
Bookmark :: struct {
	position: int, // Bookmark position in milliseconds
	username: string, // Username
	entry:    Child, // The bookmark file
}
