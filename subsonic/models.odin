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

// Album with songs.
Album_Id3 :: struct {
	id:              string, // The id of the album
	name:            string, // The album name.
	song_count:      int `json:"songCount"`, // Number of songs
	duration:        int, // Total duration of the album in seconds
	is_compilation:  bool `json:"isCompilation"`, // True if the album is a compilation.
	explicit_status: Explicit_Status `json:"explicitStatus"`,
	release_types:   []string `json:"releaseTypes"`, // The types of this album release.
	song:            []Child, // The list of songs
}

Error :: struct {
	code:     int, // The error code.
	message:  string, // The optional error message
	help_url: string `json:"helpUrl"`, // A URL which may provide additional context for the error
}

// Common answer wrapper.
Subsonic_Response :: struct {
	subsonic_response: union {
		Playlist,
		Error,
	} `json:"subsonic-response"`,
}
