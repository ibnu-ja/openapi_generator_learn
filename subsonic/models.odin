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

//
Album_Id3with_Songs :: struct {
	song: []Child, // The list of songs
}
