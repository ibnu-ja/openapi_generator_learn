package subsonic

// A media.
Child :: struct {
	id:       string, // The id of the media.
	title:    string, // The media name.
	duration: int, // The duration of the media in seconds.
	is_video: bool `json:"isVideo"`, // Media is a video
}

// Explicit status of the media.
// Values: 'clean','explicit',''
Explicit_Status :: distinct string
