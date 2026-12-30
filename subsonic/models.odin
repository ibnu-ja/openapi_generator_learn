package subsonic

// Reusable metadata for a vocal agent within a structuredLyrics entry
Agent :: struct {
	id:   string, // Opaque identifier for this agent. The value is only meaningful within the parent structuredLyrics entry and must be unique within that entry
	role: string, // Semantic vocal-layer classification for cueLines that reference this agent. One of: main (lead/default vocal layer), voice (additional explicit individual voice part), bg (background vocals), group (group/chorus vocals). When a structuredLyrics entry uses agents for cue-attributed lyrics, it must define exactly one main agent
	name: string, // Optional human-readable label for this agent, such as a singer or character name from the source metadata
}

// Album with songs.
Album_Id3 :: struct {
	id:                    string, // The id of the album
	name:                  string, // The album name.
	version:               string, // The album version name (Remastered, Anniversary Box Set, …).
	artist:                string, // Artist name.
	artist_id:             string `json:"artistId"`, // The id of the artist
	cover_art:             string `json:"coverArt"`, // A covertArt id.
	song_count:            int `json:"songCount"`, // Number of songs
	duration:              int, // Total duration of the album in seconds
	play_count:            int `json:"playCount"`, // Number of play of the album
	created:               string, // Date the album was added. [ISO 8601]
	starred:               string, // Date the album was added. [ISO 8601]
	year:                  int, // The album year
	genre:                 string, // The album genre
	played:                string, // Date the album was last played. [ISO 8601]
	user_rating:           int `json:"userRating"`, // The user rating of the album. [1-5]
	record_labels:         []Record_Label `json:"recordLabels"`, // The labels producing the album.
	music_brainz_id:       string `json:"musicBrainzId"`, // The album MusicBrainzID.
	genres:                []Item_Genre, // The list of all genres of the album.
	artists:               []Artist_Id3, // The list of all album artists of the album.
	display_artist:        string `json:"displayArtist"`, // The single value display artist.
	release_types:         []string `json:"releaseTypes"`, // The types of this album release. (Album, Compilation, EP, Remix, …).
	moods:                 []string, // The list of all moods of the album.
	sort_name:             string `json:"sortName"`, // The album sort name.
	original_release_date: Item_Date `json:"originalReleaseDate"`, // Date the album was originally released.
	release_date:          Item_Date `json:"releaseDate"`, // Date the specific edition of the album was released. Note: for files using ID3 tags, releaseDate should generally be read from the TDRL tag. Servers that use a different source for this field should document the behavior.
	is_compilation:        bool `json:"isCompilation"`, // True if the album is a compilation.
	explicit_status:       Explicit_Status `json:"explicitStatus"`,
	disc_titles:           []Disc_Title `json:"discTitles"`, // The list of all disc titles of the album.
	song:                  []Child, // The list of songs
}

// Album with songs.
Album_Id3with_Songs :: struct {
	id:                    string, // The id of the album
	name:                  string, // The album name.
	version:               string, // The album version name (Remastered, Anniversary Box Set, …).
	artist:                string, // Artist name.
	artist_id:             string `json:"artistId"`, // The id of the artist
	cover_art:             string `json:"coverArt"`, // A covertArt id.
	song_count:            int `json:"songCount"`, // Number of songs
	duration:              int, // Total duration of the album in seconds
	play_count:            int `json:"playCount"`, // Number of play of the album
	created:               string, // Date the album was added. [ISO 8601]
	starred:               string, // Date the album was added. [ISO 8601]
	year:                  int, // The album year
	genre:                 string, // The album genre
	played:                string, // Date the album was last played. [ISO 8601]
	user_rating:           int `json:"userRating"`, // The user rating of the album. [1-5]
	record_labels:         []Record_Label `json:"recordLabels"`, // The labels producing the album.
	music_brainz_id:       string `json:"musicBrainzId"`, // The album MusicBrainzID.
	genres:                []Item_Genre, // The list of all genres of the album.
	artists:               []Artist_Id3, // The list of all album artists of the album.
	display_artist:        string `json:"displayArtist"`, // The single value display artist.
	release_types:         []string `json:"releaseTypes"`, // The types of this album release. (Album, Compilation, EP, Remix, …).
	moods:                 []string, // The list of all moods of the album.
	sort_name:             string `json:"sortName"`, // The album sort name.
	original_release_date: Item_Date `json:"originalReleaseDate"`, // Date the album was originally released.
	release_date:          Item_Date `json:"releaseDate"`, // Date the specific edition of the album was released. Note: for files using ID3 tags, releaseDate should generally be read from the TDRL tag. Servers that use a different source for this field should document the behavior.
	is_compilation:        bool `json:"isCompilation"`, // True if the album is a compilation.
	explicit_status:       Explicit_Status `json:"explicitStatus"`,
	disc_titles:           []Disc_Title `json:"discTitles"`, // The list of all disc titles of the album.
	song:                  []Child, // The list of songs
}

// Album info.
Album_Info :: struct {
	notes:            string, // Album notes
	music_brainz_id:  string `json:"musicBrainzId"`, // Album musicBrainzId
	last_fm_url:      string `json:"lastFmUrl"`, // Album lastFmUrl
	small_image_url:  string `json:"smallImageUrl"`, // Album smallImageUrl
	medium_image_url: string `json:"mediumImageUrl"`, // Album mediumImageUrl
	large_image_url:  string `json:"largeImageUrl"`, // Album largeImageUrl
}

// Album list.
Album_List :: struct {
	album: []Child, // Artist albums
}

Album_List2 :: struct {
	album: []Album_Id3, // Artist albums
}

// The list type. Must be one of the following: random, newest, highest, frequent, recent. Since 1.8.0 you can also use alphabeticalByName or alphabeticalByArtist to page through all albums alphabetically, and starred to retrieve starred albums. Since 1.10.1 you can use byYear and byGenre to list albums in a given year range or genre.
//
// Values: 'random','newest','highest','frequent','recent','alphabeticalByName','alphabeticalByArtist','starred','byYear','byGenre'
Album_List_Type :: distinct string

// Artist details.
Artist :: struct {
	id:               string, // Artist id
	name:             string, // Artist name
	artist_image_url: string `json:"artistImageUrl"`, // Artist image url
	starred:          string, // Artist starred date [ISO 8601]
	user_rating:      int `json:"userRating"`, // Artist rating [1-5]
	average_rating:   f64 `json:"averageRating"`, // Artist average rating [1.0-5.0]
}

// An artist from ID3 tags.
Artist_Id3 :: struct {
	id:               string, // The id of the artist
	name:             string, // The artist name.
	cover_art:        string `json:"coverArt"`, // A covertArt id.
	artist_image_url: string `json:"artistImageUrl"`, // An url to an external image source.
	album_count:      int `json:"albumCount"`, // Artist album count.
	starred:          string, // Date the artist was starred. [ISO 8601]
	music_brainz_id:  string `json:"musicBrainzId"`, // The artist MusicBrainzID.
	sort_name:        string `json:"sortName"`, // The artist sort name.
	disambiguation:   string, // A short human-readable comment, meant to be shown to users to distinguish between artists with the same name (e.g. 'French electronic duo').
	roles:            []string, // The list of all roles this artist has in the library.
}

// Artist info.
Artist_Info :: struct {
	biography:        string, // Artist biography
	music_brainz_id:  string `json:"musicBrainzId"`, // Artist musicBrainzId
	last_fm_url:      string `json:"lastFmUrl"`, // Artist lastFmUrl
	small_image_url:  string `json:"smallImageUrl"`, // Artist smallImageUrl
	medium_image_url: string `json:"mediumImageUrl"`, // Artist mediumImageUrl
	large_image_url:  string `json:"largeImageUrl"`, // Artist largeImageUrl
	similar_artist:   []Artist `json:"similarArtist"`, // Similar artists
}

// Artist info.
Artist_Info2 :: struct {
	biography:        string, // Artist biography
	music_brainz_id:  string `json:"musicBrainzId"`, // Artist musicBrainzId
	last_fm_url:      string `json:"lastFmUrl"`, // Artist lastFmUrl
	small_image_url:  string `json:"smallImageUrl"`, // Artist smallImageUrl
	medium_image_url: string `json:"mediumImageUrl"`, // Artist mediumImageUrl
	large_image_url:  string `json:"largeImageUrl"`, // Artist largeImageUrl
	similar_artist:   []Artist_Id3 `json:"similarArtist"`, // Similar artists
}

// An artist from ID3 tags.
Artist_With_Albums_Id3 :: struct {
	id:               string, // The id of the artist
	name:             string, // The artist name.
	cover_art:        string `json:"coverArt"`, // A covertArt id.
	artist_image_url: string `json:"artistImageUrl"`, // An url to an external image source.
	album_count:      int `json:"albumCount"`, // Artist album count.
	starred:          string, // Date the artist was starred. [ISO 8601]
	music_brainz_id:  string `json:"musicBrainzId"`, // The artist MusicBrainzID.
	sort_name:        string `json:"sortName"`, // The artist sort name.
	disambiguation:   string, // A short human-readable comment, meant to be shown to users to distinguish between artists with the same name (e.g. 'French electronic duo').
	roles:            []string, // The list of all roles this artist has in the library.
	album:            []Album_Id3, // Artist albums
}

// A list of indexed Artists.
Artists_Id3 :: struct {
	ignored_articles: string `json:"ignoredArticles"`, // List of ignored articles space separated
	index:            []Index_Id3, // Index list
}

// Video file audio tracks.
Audio_Track :: struct {
	id:            string, // The ID of a transcoded version of the video file
	name:          string, // Language Name (e.g. English, French)
	language_code: string `json:"languageCode"`, // ISO 639 (2/3) code
}

// A bookmark.
Bookmark :: struct {
	position: int, // Bookmark position in milliseconds
	username: string, // Username
	comment:  string, // Bookmark comment
	created:  string, // Bookmark creation date [ISO 8601]
	changed:  string, // Bookmark last updated date [ISO 8601]
	entry:    Child, // The bookmark file
}

// Bookmarks list.
Bookmarks :: struct {
	bookmark: []Bookmark, // List of bookmark
}

// Video file caption details.
Captions :: struct {
	id:   string, // The ID of a transcoded version of the video file
	name: string, // Subtitle track name
}

// A chatMessage.
Chat_Message :: struct {
	username: string, // Username
	time:     int, // Time in millis since Jan 1 1970
	message:  string, // The message
}

// Chat messages list.
Chat_Messages :: struct {
	chat_message: []Chat_Message `json:"chatMessage"`, // List of chatMessage
}

// A media.
Child :: struct {
	id:                      string, // The id of the media.
	parent:                  string, // The id of the parent (folder/album)
	is_dir:                  bool `json:"isDir"`, // The media is a directory
	title:                   string, // The media name.
	album:                   string, // The album name.
	artist:                  string, // The artist name.
	track:                   int, // The track number.
	year:                    int, // The media year.
	genre:                   string, // The media genre
	cover_art:               string `json:"coverArt"`, // The coverArt id.
	size:                    int, // A file size of the media.
	content_type:            string `json:"contentType"`, // The mimeType of the media.
	suffix:                  string, // The file suffix of the media.
	transcoded_content_type: string `json:"transcodedContentType"`, // The transcoded mediaType if transcoding should happen.
	transcoded_suffix:       string `json:"transcodedSuffix"`, // The file suffix of the transcoded media.
	duration:                int, // The duration of the media in seconds.
	bit_rate:                int `json:"bitRate"`, // The bitrate of the media.
	bit_depth:               int `json:"bitDepth"`, // The bit depth of the media.
	sampling_rate:           int `json:"samplingRate"`, // The sampling rate of the media.
	channel_count:           int `json:"channelCount"`, // The number of channels of the media.
	path:                    string, // The full path of the media.
	is_video:                bool `json:"isVideo"`, // Media is a video
	user_rating:             int `json:"userRating"`, // The user rating of the media [1-5]
	average_rating:          f64 `json:"averageRating"`, // The average rating of the media [1.0-5.0]
	play_count:              int `json:"playCount"`, // The play count.
	disc_number:             int `json:"discNumber"`, // The disc number.
	created:                 string, // Date the media was created. [ISO 8601]
	starred:                 string, // Date the media was starred. [ISO 8601]
	album_id:                string `json:"albumId"`, // The corresponding album id
	artist_id:               string `json:"artistId"`, // The corresponding artist id
	type:                    Generic_Media_Type,
	media_type:              Media_Type `json:"mediaType"`,
	bookmark_position:       int `json:"bookmarkPosition"`, // The bookmark position in seconds
	original_width:          int `json:"originalWidth"`, // The video original Width
	original_height:         int `json:"originalHeight"`, // The video original Height
	played:                  string, // Date the album was last played. [ISO 8601]
	bpm:                     int, // The BPM of the song.
	comment:                 string, // The comment tag of the song.
	sort_name:               string `json:"sortName"`, // The song sort name.
	music_brainz_id:         string `json:"musicBrainzId"`, // The track MusicBrainzID.
	isrc:                    []string, // The track ISRC(s).
	genres:                  []Item_Genre, // The list of all genres of the song.
	artists:                 []Artist_Id3, // The list of all song artists of the song. (Note: Only the required `ArtistID3` fields should be returned by default)
	display_artist:          string `json:"displayArtist"`, // The single value display artist.
	album_artists:           []Artist_Id3 `json:"albumArtists"`, // The list of all album artists of the song. (Note: Only the required `ArtistID3` fields should be returned by default)
	display_album_artist:    string `json:"displayAlbumArtist"`, // The single value display album artist.
	contributors:            []Contributor, // The list of all contributor artists of the song.
	display_composer:        string `json:"displayComposer"`, // The single value display composer.
	moods:                   []string, // The list of all moods of the song.
	replay_gain:             Replay_Gain `json:"replayGain"`, // The replay gain data of the song.
	explicit_status:         Explicit_Status `json:"explicitStatus"`,
	works:                   []Work, // The list of works associated with the song.
	movements:               []Movement, // The list of movements associated with the song.
	groupings:               []string, // The list of groupings associated with the song.
}

Client_Info :: struct {
	name:                          string,
	platform:                      string,
	max_audio_bitrate:             int `json:"maxAudioBitrate"`,
	max_transcoding_audio_bitrate: int `json:"maxTranscodingAudioBitrate"`,
	direct_play_profiles:          []Direct_Play_Profile `json:"directPlayProfiles"`,
	transcoding_profiles:          []Transcoding_Profile `json:"transcodingProfiles"`,
	codec_profiles:                []Codec_Profile `json:"codecProfiles"`,
}

Codec_Profile :: struct {
	type:        string,
	name:        string,
	limitations: []Limitation,
}

// A contributor artist for a song or an album
Contributor :: struct {
	role:     string, // The contributor role.
	sub_role: string `json:"subRole"`, // The subRole for roles that may require it. Ex: The instrument for the performer role (TMCL/performer tags). Note: For consistency between different tag formats, the TIPL sub roles should be directly exposed in the role field.
	artist:   Artist_Id3,
}

// A word or syllable cue within a cueLine
Cue :: struct {
	start:      int, // Start time in milliseconds
	end:        int, // End time in milliseconds. Within a cueLine, end must be either present on all cues or none. When the source provides partial end times, servers must fill missing values (e.g., using the next cue's start, or the cueLine's end for the final cue). When no cues have end times (e.g., Enhanced LRC with start-only timing), end is omitted from all cues. This is a documented contract rule; this schema does not enforce the all-or-none shape structurally
	byte_start: int `json:"byteStart"`, // Required zero-based inclusive UTF-8 byte offset into the parent cueLine.value where this cue begins. The parent cueLine must include value, and the offsets must be calculated against the final cueLine.value with no normalization step
	byte_end:   int `json:"byteEnd"`, // Required zero-based inclusive UTF-8 byte offset into the parent cueLine.value where this cue ends. byteStart must be less than or equal to byteEnd, the parent cueLine must include value, and the offsets must be calculated against the final cueLine.value with no normalization step. This schema does not enforce the cross-field ordering constraint structurally
	value:      string, // The text of this word or syllable
}

// Word/syllable-level timing data for a lyrics line or agent layer
Cue_Line :: struct {
	index:    int, // Zero-based index into the parent line array this cueLine corresponds to
	start:    int, // Start time in milliseconds (may differ from the parent line if cues are more precise)
	end:      int, // End time in milliseconds
	value:    string, // Required full text for this cueLine. When agent attribution splits one parent line into multiple cueLines, this is the text for that cueLine's agent/layer, not necessarily the parent line's combined text. Nested cue byteStart and byteEnd offsets are always calculated against this exact final UTF-8 string
	agent_id: string `json:"agentId"`, // Opaque identifier referencing an agent in the same structuredLyrics entry. If the parent structuredLyrics entry includes agents, every cueLine in that entry must include agentId, and the value must match exactly one agents[].id in that entry. If the parent entry does not include agents, cueLines must not include agentId. When multiple cueLines share the same index, the cueLine whose referenced agent has role main must come first
	cue:      []Cue, // Ordered list of word/syllable cues. Every cue includes required byteStart and byteEnd offsets into value
}

Direct_Play_Profile :: struct {
	containers:         []string, // The list of supported containers. An empty array means any containers.
	audio_codecs:       []string `json:"audioCodecs"`, // The list of supported codecs. An empty array means any codecs.
	protocols:          []string, // The list of supported protocols. An empty array means any protocols.
	max_audio_channels: int `json:"maxAudioChannels"`,
}

// Directory.
Directory :: struct {
	id:             string, // The id
	parent:         string, // Parent item
	name:           string, // The directory name
	starred:        string, // Starred date [ISO 8601]
	user_rating:    int `json:"userRating"`, // The user rating [1-5]
	average_rating: f64 `json:"averageRating"`, // The average rating [1-5]
	play_count:     int `json:"playCount"`, // The play count
	child:          []Child, // The directory content
}

// A disc title for an album with an optional cover art
Disc_Title :: struct {
	disc:      int, // The disc number.
	title:     string, // The name of the disc.
	cover_art: string `json:"coverArt"`, // The cover art ID of the disc.
}

Error :: struct {
	// The error code.
	// * 0: A generic error.
	// * 10: Required parameter is missing.
	// * 20: Incompatible Subsonic REST protocol version. Client must upgrade.
	// * 30: Incompatible Subsonic REST protocol version. Server must upgrade.
	// * 40: Wrong username or password.
	// * 41: Token authentication not supported for LDAP users.
	// * 42: Provided authentication mechanism not supported.
	// * 43: Multiple conflicting authentication mechanisms provided.
	// * 44: Invalid API key.
	// * 50: User is not authorized for the given operation.
	// * 60: The trial period for the Subsonic server is over. Please upgrade to Subsonic Premium. Visit subsonic.org for details.
	// * 70: The requested data was not found.
	code:     int,
	message:  string, // The optional error message
	help_url: string `json:"helpUrl"`, // A URL (documentation, configuration, etc) which may provide additional context for the error)
}

// Returns “explicit”, “clean” or “”. (For songs extracted from tags “ITUNESADVISORY”: 1 = explicit, 2 = clean, MP4 “rtng”: 1 or 4 = explicit, 2 = clean. See `albumID3` for albums)
//
// Values: 'clean','explicit',''
Explicit_Status :: distinct string

// The result of a sonic path search between two songs.
Find_Sonic_Path_Result :: struct {
	sonic_match: []Sonic_Match `json:"sonicMatch"`, // An ordered list of songs forming the path from the start song to the end song, each with its similarity score from the starting song.
}

// The generic type of media [music/podcast/audiobook/video]
//
// Values: 'music','video','podcast','audiobook'
Generic_Media_Type :: distinct string

// A genre.
Genre :: struct {
	value:       string, // Genre name
	song_count:  int `json:"songCount"`, // Genre song count
	album_count: int `json:"albumCount"`, // Genre album count
}

// Genres list.
Genres :: struct {
	genre: []Genre, // List of genre
}

// An indexed artist list.
Index :: struct {
	name:   string, // Index name
	artist: []Artist, // Artist list
}

// An indexed artist list by ID3 tags.
Index_Id3 :: struct {
	name:   string, // Index name
	artist: []Artist_Id3, // Artist list
}

// Artist list.
Indexes :: struct {
	ignored_articles: string `json:"ignoredArticles"`, // The ignored articles
	last_modified:    int `json:"lastModified"`, // Last time the index was modified in milliseconds after January 1, 1970 UTC
	shortcut:         []Artist, // Shortcut
	child:            []Child, // Array of children
	index:            []Index, // Indexed artists
}

// An internetRadioStation.
Internet_Radio_Station :: struct {
	id:            string, // The Id
	name:          string, // The name
	stream_url:    string `json:"streamUrl"`, // The streamUrl
	home_page_url: string `json:"homePageUrl"`, // The home page URL for the station.
	cover_art:     string `json:"coverArt"`, // The cover art id.
}

// internetRadioStations.
Internet_Radio_Stations :: struct {
	internet_radio_station: []Internet_Radio_Station `json:"internetRadioStation"`, // A list of internetRadioStation
}

// A date for a media item that may be just a year, or year-month, or full date.
Item_Date :: struct {
	year:  int, // The year
	month: int, // The month (1-12)
	day:   int, // The day (1-31)
}

// A genre returned in list of genres for an item.
Item_Genre :: struct {
	name: string, // Genre name
}

// JukeBox action.
//
// Values: 'get','status','set','start','stop','skip','add','clear','remove','shuffle','setGain'
Jukebox_Action :: distinct string

// jukeboxStatus.
Jukebox_Playlist :: struct {
	current_index: int `json:"currentIndex"`, // The current index of the song being played
	playing:       bool, // Whether the queue is currently playing
	gain:          f64, // Volume, in a range of [0.0, 1.0]
	position:      int, // The current position of the track in seconds
	entry:         []Child, // The songs currently enqueued in the jukebox
}

// jukeboxStatus.
Jukebox_Status :: struct {
	current_index: int `json:"currentIndex"`, // The current index of the song being played
	playing:       bool, // Whether the queue is currently playing
	gain:          f64, // Volume, in a range of [0.0, 1.0]
	position:      int, // The current position of the track in seconds
}

// getLicense result.
License :: struct {
	valid:           bool, // The status of the license
	email:           string, // User email
	license_expires: string `json:"licenseExpires"`, // End of license date. [ISO 8601]
	trial_expires:   string `json:"trialExpires"`, // End of trial date. [ISO 8601]
}

Limitation :: struct {
	name:       string, // The name of the limitation.
	comparison: string, // The comparison operator.
	values:     []string, // The values to compare against. For LessThanEqual and GreaterThanEqual only the first value will be used.
	required:   bool, // Whether this limitation is required.
}

// One line of a song lyric
Line :: struct {
	value: string, // The actual text of this line
	start: f64, // The start time of the lyrics, relative to the start time of the track, in milliseconds. If this is not part of synced lyrics, start __must__ be omitted
	end:   f64, // The optional exact end time of the lyrics on the same track-relative millisecond timeline as start. It is only returned for songLyrics version 2 enhanced responses. When present, start must also be present and end must be greater than or equal to start. Servers must not derive end from the next line's start. If this is not part of synced lyrics, end must be omitted
}

// Lyrics.
Lyrics :: struct {
	value:  string, // The lyrics
	artist: string, // The artist name
	title:  string, // The song title
}

// List of structured lyrics
Lyrics_List :: struct {
	structured_lyrics: []Structured_Lyrics `json:"structuredLyrics"`, // Structured lyrics. There can be multiple lyrics of the same type with the same language
}

// Note: If you support `musicBrainzId` you must support this field to ensure clients knows what the ID refers to.
//
// Values: 'song','album','artist'
Media_Type :: distinct string

// A movement associated with a song.
Movement :: struct {
	name:   string, // The movement name.
	number: int, // The movement number.
	count:  int, // The total number of movements.
}

// MusicFolder.
Music_Folder :: struct {
	id:   int, // The id
	name: string, // The folder name
}

// MusicFolders.
Music_Folders :: struct {
	music_folder: []Music_Folder `json:"musicFolder"`, // The folders
}

// NewestPodcasts.
Newest_Podcasts :: struct {
	episode: []Podcast_Episode,
}

// nowPlaying.
Now_Playing :: struct {
	entry: []Now_Playing_Entry, // The now playing entries
}

// A media.
Now_Playing_Entry :: struct {
	id:                      string, // The id of the media.
	parent:                  string, // The id of the parent (folder/album)
	is_dir:                  bool `json:"isDir"`, // The media is a directory
	title:                   string, // The media name.
	album:                   string, // The album name.
	artist:                  string, // The artist name.
	track:                   int, // The track number.
	year:                    int, // The media year.
	genre:                   string, // The media genre
	cover_art:               string `json:"coverArt"`, // The coverArt id.
	size:                    int, // A file size of the media.
	content_type:            string `json:"contentType"`, // The mimeType of the media.
	suffix:                  string, // The file suffix of the media.
	transcoded_content_type: string `json:"transcodedContentType"`, // The transcoded mediaType if transcoding should happen.
	transcoded_suffix:       string `json:"transcodedSuffix"`, // The file suffix of the transcoded media.
	duration:                int, // The duration of the media in seconds.
	bit_rate:                int `json:"bitRate"`, // The bitrate of the media.
	bit_depth:               int `json:"bitDepth"`, // The bit depth of the media.
	sampling_rate:           int `json:"samplingRate"`, // The sampling rate of the media.
	channel_count:           int `json:"channelCount"`, // The number of channels of the media.
	path:                    string, // The full path of the media.
	is_video:                bool `json:"isVideo"`, // Media is a video
	user_rating:             int `json:"userRating"`, // The user rating of the media [1-5]
	average_rating:          f64 `json:"averageRating"`, // The average rating of the media [1.0-5.0]
	play_count:              int `json:"playCount"`, // The play count.
	disc_number:             int `json:"discNumber"`, // The disc number.
	created:                 string, // Date the media was created. [ISO 8601]
	starred:                 string, // Date the media was starred. [ISO 8601]
	album_id:                string `json:"albumId"`, // The corresponding album id
	artist_id:               string `json:"artistId"`, // The corresponding artist id
	type:                    Generic_Media_Type,
	media_type:              Media_Type `json:"mediaType"`,
	bookmark_position:       int `json:"bookmarkPosition"`, // The bookmark position in seconds
	original_width:          int `json:"originalWidth"`, // The video original Width
	original_height:         int `json:"originalHeight"`, // The video original Height
	played:                  string, // Date the album was last played. [ISO 8601]
	bpm:                     int, // The BPM of the song.
	comment:                 string, // The comment tag of the song.
	sort_name:               string `json:"sortName"`, // The song sort name.
	music_brainz_id:         string `json:"musicBrainzId"`, // The track MusicBrainzID.
	isrc:                    []string, // The track ISRC(s).
	genres:                  []Item_Genre, // The list of all genres of the song.
	artists:                 []Artist_Id3, // The list of all song artists of the song. (Note: Only the required `ArtistID3` fields should be returned by default)
	display_artist:          string `json:"displayArtist"`, // The single value display artist.
	album_artists:           []Artist_Id3 `json:"albumArtists"`, // The list of all album artists of the song. (Note: Only the required `ArtistID3` fields should be returned by default)
	display_album_artist:    string `json:"displayAlbumArtist"`, // The single value display album artist.
	contributors:            []Contributor, // The list of all contributor artists of the song.
	display_composer:        string `json:"displayComposer"`, // The single value display composer.
	moods:                   []string, // The list of all moods of the song.
	replay_gain:             Replay_Gain `json:"replayGain"`, // The replay gain data of the song.
	explicit_status:         Explicit_Status `json:"explicitStatus"`,
	works:                   []Work, // The list of works associated with the song.
	movements:               []Movement, // The list of movements associated with the song.
	groupings:               []string, // The list of groupings associated with the song.
	username:                string, // The username
	minutes_ago:             int `json:"minutesAgo"`, // Last update
	player_id:               int `json:"playerId"`, // Player Id
	player_name:             string `json:"playerName"`, // Player name
	state:                   string, // Playback state.
	position_ms:             int `json:"positionMs"`, // Current playback position in milliseconds (Calculated by the server from the last playbackReport call received)
	playback_rate:           f64 `json:"playbackRate"`, // Playback speed multiplier
}

// A supported OpenSubsonic API extension.
Open_Subsonic_Extension :: struct {
	name:     string, // The name of the extension.
	versions: []int, // The list of supported versions of the this extension.
}

// NowPlayingEntry.
Play_Queue :: struct {
	current:    string, // ID of currently playing track. This will be provided if one or more entries exists
	position:   int, // Position in milliseconds of currently playing track. If not provided, treat this value as 0
	username:   string, // The user this queue belongs to
	changed:    string, // Date modified [ISO 8601]
	changed_by: string `json:"changedBy"`, // Name of client app
	entry:      []Child, // The list of songs in the queue
}

// NowPlayingEntry with queue index.
Play_Queue_By_Index :: struct {
	current_index: int `json:"currentIndex"`, // Index of currently playing track.  This must be provided if one or more entries exists
	position:      int, // Position in milliseconds of currently playing track. If not provided, treat this value as 0
	username:      string, // The user this queue belongs to
	changed:       string, // Date modified [ISO 8601]
	changed_by:    string `json:"changedBy"`, // Name of client app
	entry:         []Child, // The list of songs in the queue
}

// Playlist.
Playlist :: struct {
	id:           string, // Id of the playlist
	name:         string, // Name of the playlist
	comment:      string, // A comment
	owner:        string, // Owner of the playlist
	public:       bool, // Is the playlist public
	song_count:   int `json:"songCount"`, // number of songs
	duration:     int, // Playlist duration in seconds
	created:      string, // Creation date [ISO 8601]
	changed:      string, // Last changed date [ISO 8601]
	cover_art:    string `json:"coverArt"`, // A cover Art Id
	allowed_user: []string `json:"allowedUser"`, // A list of allowed usernames
	readonly:     bool, // [OS] If true the playlist cannot be edited by the current user
	valid_until:  string `json:"validUntil"`, // [OS] Date the playlist contents are considered valid until [ISO 8601]. Empty or absent means no caching guarantee.
}

// Playlist.
Playlist_With_Songs :: struct {
	id:           string, // Id of the playlist
	name:         string, // Name of the playlist
	comment:      string, // A comment
	owner:        string, // Owner of the playlist
	public:       bool, // Is the playlist public
	song_count:   int `json:"songCount"`, // number of songs
	duration:     int, // Playlist duration in seconds
	created:      string, // Creation date [ISO 8601]
	changed:      string, // Last changed date [ISO 8601]
	cover_art:    string `json:"coverArt"`, // A cover Art Id
	allowed_user: []string `json:"allowedUser"`, // A list of allowed usernames
	readonly:     bool, // [OS] If true the playlist cannot be edited by the current user
	valid_until:  string `json:"validUntil"`, // [OS] Date the playlist contents are considered valid until [ISO 8601]. Empty or absent means no caching guarantee.
	entry:        []Child, // The list of songs
}

// Playlists.
Playlists :: struct {
	playlist: []Playlist, // The playlists
}

// A Podcast channel
Podcast_Channel :: struct {
	id:                 string, // The channel ID
	url:                string, // Podcast channel URL
	title:              string, // The channel title
	description:        string, // The channel description
	cover_art:          string `json:"coverArt"`, // ID used for retrieving cover art
	original_image_url: string `json:"originalImageUrl"`, // URL for original image of podcast channel
	status:             Podcast_Status,
	error_message:      string `json:"errorMessage"`, // An error message
	episode:            []Podcast_Episode, // Podcast episodes with this channel
}

// A media.
Podcast_Episode :: struct {
	id:                      string, // The id of the media.
	parent:                  string, // The id of the parent (folder/album)
	is_dir:                  bool `json:"isDir"`, // The media is a directory
	title:                   string, // The media name.
	album:                   string, // The album name.
	artist:                  string, // The artist name.
	track:                   int, // The track number.
	year:                    int, // The media year.
	genre:                   string, // The media genre
	cover_art:               string `json:"coverArt"`, // The coverArt id.
	size:                    int, // A file size of the media.
	content_type:            string `json:"contentType"`, // The mimeType of the media.
	suffix:                  string, // The file suffix of the media.
	transcoded_content_type: string `json:"transcodedContentType"`, // The transcoded mediaType if transcoding should happen.
	transcoded_suffix:       string `json:"transcodedSuffix"`, // The file suffix of the transcoded media.
	duration:                int, // The duration of the media in seconds.
	bit_rate:                int `json:"bitRate"`, // The bitrate of the media.
	bit_depth:               int `json:"bitDepth"`, // The bit depth of the media.
	sampling_rate:           int `json:"samplingRate"`, // The sampling rate of the media.
	channel_count:           int `json:"channelCount"`, // The number of channels of the media.
	path:                    string, // The full path of the media.
	is_video:                bool `json:"isVideo"`, // Media is a video
	user_rating:             int `json:"userRating"`, // The user rating of the media [1-5]
	average_rating:          f64 `json:"averageRating"`, // The average rating of the media [1.0-5.0]
	play_count:              int `json:"playCount"`, // The play count.
	disc_number:             int `json:"discNumber"`, // The disc number.
	created:                 string, // Date the media was created. [ISO 8601]
	starred:                 string, // Date the media was starred. [ISO 8601]
	album_id:                string `json:"albumId"`, // The corresponding album id
	artist_id:               string `json:"artistId"`, // The corresponding artist id
	type:                    Generic_Media_Type,
	media_type:              Media_Type `json:"mediaType"`,
	bookmark_position:       int `json:"bookmarkPosition"`, // The bookmark position in seconds
	original_width:          int `json:"originalWidth"`, // The video original Width
	original_height:         int `json:"originalHeight"`, // The video original Height
	played:                  string, // Date the album was last played. [ISO 8601]
	bpm:                     int, // The BPM of the song.
	comment:                 string, // The comment tag of the song.
	sort_name:               string `json:"sortName"`, // The song sort name.
	music_brainz_id:         string `json:"musicBrainzId"`, // The track MusicBrainzID.
	isrc:                    []string, // The track ISRC(s).
	genres:                  []Item_Genre, // The list of all genres of the song.
	artists:                 []Artist_Id3, // The list of all song artists of the song. (Note: Only the required `ArtistID3` fields should be returned by default)
	display_artist:          string `json:"displayArtist"`, // The single value display artist.
	album_artists:           []Artist_Id3 `json:"albumArtists"`, // The list of all album artists of the song. (Note: Only the required `ArtistID3` fields should be returned by default)
	display_album_artist:    string `json:"displayAlbumArtist"`, // The single value display album artist.
	contributors:            []Contributor, // The list of all contributor artists of the song.
	display_composer:        string `json:"displayComposer"`, // The single value display composer.
	moods:                   []string, // The list of all moods of the song.
	replay_gain:             Replay_Gain `json:"replayGain"`, // The replay gain data of the song.
	explicit_status:         Explicit_Status `json:"explicitStatus"`,
	works:                   []Work, // The list of works associated with the song.
	movements:               []Movement, // The list of movements associated with the song.
	groupings:               []string, // The list of groupings associated with the song.
	stream_id:               string `json:"streamId"`, // ID used for streaming podcast
	channel_id:              string `json:"channelId"`, // TID of the podcast channel
	description:             string, // Episode description
	status:                  Podcast_Status,
	publish_date:            string `json:"publishDate"`, // Date the episode was published [ISO 8601]
}

// An enumeration of possible podcast statuses
//
// Values: 'new','downloading','completed','error','deleted','skipped'
Podcast_Status :: distinct string

// Podcasts.
Podcasts :: struct {
	channel: []Podcast_Channel, // Podcast channel(s)
}

// A record label for an album.
Record_Label :: struct {
	name: string,
}

// The replay gain data of a song. Note: If the data is not present the field must be ommited in the answer. (But the replayGain field on Child must always be present)
Replay_Gain :: struct {
	track_gain:    f64 `json:"trackGain"`, // The track replay gain value. (In Db)
	album_gain:    f64 `json:"albumGain"`, // The album replay gain value. (In Db)
	track_peak:    f64 `json:"trackPeak"`, // The track peak value. (Must be positive)
	album_peak:    f64 `json:"albumPeak"`, // The album peak value. (Must be positive)
	base_gain:     f64 `json:"baseGain"`, // The base gain value. (In Db) (Ogg Opus Output Gain for example)
	fallback_gain: f64 `json:"fallbackGain"`, // An optional fallback gain that clients should apply when the corresponding gain value is missing. (Can be computed from the tracks or exposed as an user setting.)
}

// Scan status information.
Scan_Status :: struct {
	scanning: bool, // The status of the scan
	count:    int, // Scanned item count
}

// Search results.
Search_Result :: struct {
	match:      []Child, // Search results
	offset:     int, // Starting list offset
	total_hits: int `json:"totalHits"`, // Total results from the search
}

// searchResult2
Search_Result2 :: struct {
	artist: []Artist, // Starred artists
	album:  []Child, // Starred albums
	song:   []Child, // Starred songs
}

// searchResult3
Search_Result3 :: struct {
	artist: []Artist_Id3, // Matching artists
	album:  []Album_Id3, // Matching albums
	song:   []Child, // Matching songs
}

// Share.
Share :: struct {
	id:           string, // The share Id
	url:          string, // The share url
	description:  string, // A description
	username:     string, // The username
	created:      string, // Creation date [ISO 8601]
	expires:      string, // Share expiration [ISO 8601]
	last_visited: string `json:"lastVisited"`, // Last visit [ISO 8601]
	visit_count:  int `json:"visitCount"`, // Visit count
	entry:        []Child, // A list of share
}

// Shares.
Shares :: struct {
	share: []Share, // A list of share
}

// SimilarSongs list.
Similar_Songs :: struct {
	song: []Child, // List of songs
}

// SimilarSongs2 list.
Similar_Songs2 :: struct {
	song: []Child, // List of songs
}

// Songs list.
Songs :: struct {
	song: []Child, // List of songs
}

// A sonic match entry, containing a Child entry object and a normalized similarity score.
Sonic_Match :: struct {
	entry:      Child,
	similarity: f64, // The normalized similarity score (1.0 = same exact song, 0.0 = most different). For getSonicSimilarTracks, relative to the query song. For findSonicPath, relative to the starting song. Returns -1 when similarity is not supported by the server.
}

// The result of a sonic similar tracks search.
Sonic_Similar_Tracks_Result :: struct {
	sonic_match: []Sonic_Match `json:"sonicMatch"`, // A list of similar songs ordered by similarity, each with its normalized similarity score from the query song.
}

// starred.
Starred :: struct {
	artist: []Artist, // Starred artists
	album:  []Child, // Starred albums
	song:   []Child, // Starred songs
}

// Starred2.
Starred2 :: struct {
	artist: []Artist_Id3, // Starred artists
	album:  []Album_Id3, // Starred albums
	song:   []Child, // Starred songs
}

Stream_Details :: struct {
	protocol:         string,
	container:        string,
	codec:            string,
	audio_channels:   int `json:"audioChannels"`,
	audio_bitrate:    int `json:"audioBitrate"`,
	audio_profile:    string `json:"audioProfile"`,
	audio_samplerate: int `json:"audioSamplerate"`,
	audio_bitdepth:   int `json:"audioBitdepth"`,
}

// Structured lyrics
Structured_Lyrics :: struct {
	// The lyrics language (ideally ISO 639). If the language is unknown (e.g. lrc file), the server must return `und` (ISO standard) or `xxx` (common value for taggers). Ideally, the server will return lang as an ISO 639 (2/3) code. However, tagged files and external lyrics can come with any value as a potential language code, so clients should take care when displaying lang.
	// 
	// Furthermore, there is special behavior for the value xxx. While not an ISO code, it is commonly used by taggers and other parsing software. Clients should treat xxx as not having a specified language (equivalent to the und code).
	lang:           string,
	synced:         bool, // True if the lyrics are synced, false otherwise
	line:           []Line, // The actual lyrics. Ordered by start time (synced) or appearance order (unsynced)
	display_artist: string `json:"displayArtist"`, // The artist name to display. This could be the localized name, or any other value
	display_title:  string `json:"displayTitle"`, // The title to display. This could be the song title (localized), or any other value
	offset:         f64, // The offset to apply to all lyrics, in milliseconds. Positive means lyrics appear sooner, negative means later. If not included, the offset must be assumed to be 0
	kind:           string, // The primary lyric-layer classification for this structuredLyrics entry. One of: main (primary vocals for this entry, default if omitted), translation (a translation of another lyric layer into another language), pronunciation (a phonetic/romanized rendering, e.g. romaji for Japanese, pinyin for Chinese). Tracks are independent across kind values; clients should not assume 1:1 line or cue alignment between entries. Only returned when enhanced=true
	agents:         []Agent, // Reusable per-track attribution metadata for cueLine entries. When present, agents must contain at least one entry, and each agents[].id must be unique within this structuredLyrics entry. Agents are optional for simple unattributed single-layer lyrics. When a structuredLyrics entry represents multiple vocal agents or layers, it must include agents; a single-agent attributed or default entry may also include agents, and if it does, exactly one agent must use role main. Agents should not be emitted without cueLine data
	cue_line:       []Cue_Line `json:"cueLine"`, // Word/syllable-level timing data. Each cueLine corresponds to a line in this structuredLyrics entry by its index field. Every cueLine includes value, and every cue includes byteStart and byteEnd offsets into that exact string. When agents split one parent line into multiple cueLines, each cueLine.value is the renderable text for that agent/layer, not necessarily the parent line's combined text. If agents is present, every cueLine in the entry must include agentId, and each agentId must match exactly one agents[].id in that entry. If agents is absent, cueLines must not include agentId. Only returned when enhanced=true and synced is true
}

// Common answer wrapper.
Subsonic_Response :: struct {
	subsonic_response: union {
		Subsonic_Success_Response,
		Subsonic_Failure_Response,
	} `json:"subsonic-response"`,
}

Subsonic_Base_Response :: struct {
	version:        string, // The server supported Subsonic API version.
	type:           string, // The server actual name. [Ex: Navidrome or gonic]
	server_version: string `json:"serverVersion"`, // The server version.
	open_subsonic:  bool `json:"openSubsonic"`, // Must return true if the server support OpenSubsonic API v1
}

Subsonic_Failure_Response :: struct {
	version:        string, // The server supported Subsonic API version.
	type:           string, // The server actual name. [Ex: Navidrome or gonic]
	server_version: string `json:"serverVersion"`, // The server version.
	open_subsonic:  bool `json:"openSubsonic"`, // Must return true if the server support OpenSubsonic API v1
	status:         string, // The command result. `failed`
	error:          Error,
}

Subsonic_Success_Response :: struct {
	version:        string, // The server supported Subsonic API version.
	type:           string, // The server actual name. [Ex: Navidrome or gonic]
	server_version: string `json:"serverVersion"`, // The server version.
	open_subsonic:  bool `json:"openSubsonic"`, // Must return true if the server support OpenSubsonic API v1
	status:         string, // The command result. `ok`
}

// Information about an API key
Token_Info :: struct {
	username: string, // Username associated with token
}

// TopSongs list.
Top_Songs :: struct {
	song: []Child, // List of songs
}

Transcode_Decision :: struct {
	can_direct_play:  bool `json:"canDirectPlay"`,
	can_transcode:    bool `json:"canTranscode"`,
	transcode_reason: []string `json:"transcodeReason"`,
	error_reason:     string `json:"errorReason"`,
	transcode_params: string `json:"transcodeParams"`,
	source_stream:    Stream_Details `json:"sourceStream"`,
	transcode_stream: Stream_Details `json:"transcodeStream"`,
}

// A transcode decision.
Transcode_Decision_Response :: struct {
}

// The transcoding extension
Transcoding :: struct {
	name:      string, // The name of the extension.
	version:   string, // The version of the extension.
	endpoints: []string, // The endpoints provided by this extension.
}

Transcoding_Profile :: struct {
	container:          string,
	audio_codec:        string `json:"audioCodec"`,
	protocol:           string,
	max_audio_channels: int `json:"maxAudioChannels"`,
}

// user.
User :: struct {
	username:              string, // Username
	scrobbling_enabled:    bool `json:"scrobblingEnabled"`, // Scrobbling enabled
	max_bit_rate:          int `json:"maxBitRate"`,
	admin_role:            bool `json:"adminRole"`, // Whether the user is an admin
	settings_role:         bool `json:"settingsRole"`, // Whether the user is can edit settings
	download_role:         bool `json:"downloadRole"`, // Whether the user can download
	upload_role:           bool `json:"uploadRole"`, // Whether the user can upload
	playlist_role:         bool `json:"playlistRole"`, // Whether the user can create playlists
	cover_art_role:        bool `json:"coverArtRole"`, // Whether the user can get cover art
	comment_role:          bool `json:"commentRole"`, // Whether the user can create comments
	podcast_role:          bool `json:"podcastRole"`, // Whether the user can create/refresh podcasts
	stream_role:           bool `json:"streamRole"`, // Whether the user can stream
	jukebox_role:          bool `json:"jukeboxRole"`, // Whether the user can control the jukebox
	share_role:            bool `json:"shareRole"`, // Whether the user can create a stream
	video_conversion_role: bool `json:"videoConversionRole"`, // Whether the user can convert videos
	avatar_last_changed:   string `json:"avatarLastChanged"`, // Last time the avatar was changed [ISO 8601]
	folder:                []int, // Folder ID(s)
}

// users.
Users :: struct {
	user: []User, // Array of users
}

// Transcoded video files.
Video_Conversion :: struct {
	id:             string, // The ID of a transcoded version of the video file
	bit_rate:       int `json:"bitRate"`, // File bitrate in Kbps
	audio_track_id: int `json:"audioTrackId"`, // The ID of the audio track this version carries
}

// Video details.
Video_Info :: struct {
	id:          string, // The ID of the video file
	captions:    []Captions, // Available subtitle tracks
	audio_track: []Audio_Track `json:"audioTrack"`, // Available audio tracks
	conversion:  []Video_Conversion, // Available transcoded versions of the video file
}

// Video list.
Videos :: struct {
	video: []Child, // List of videos
}

// A work associated with a song.
Work :: struct {
	name:            string, // The work name.
	music_brainz_id: string `json:"musicBrainzId"`, // The MusicBrainz Work ID.
}
