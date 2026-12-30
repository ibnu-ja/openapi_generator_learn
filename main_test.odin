package openapi_generator_learn

import "core:os"
import "core:strings"
import "core:testing"

@(test)
test_generate_fixtures :: proc(t: ^testing.T) {
	files := []string{
		"./fixtures/Child.json",
		"./fixtures/ExplicitStatus.json",
		"./fixtures/Playlist.json",
		"./fixtures/PlaylistWithSongs.json",
		"./fixtures/Bookmark.json",
		"./fixtures/AlbumID3.json",
		"./fixtures/Error.json",
		"./fixtures/SubsonicResponse.json",
	}

	out_path := "out/test_models.odin"
	defer os.remove(out_path)

	ok := generate_models(files, out_path)
	testing.expect(t, ok, "generate_models should succeed on fixtures")

	content, err := os.read_entire_file_from_path(out_path, context.allocator)
	testing.expect(t, err == nil, "should read generated test models")
	defer delete(content)

	got := string(content)
	expected := []string{
		"package subsonic",
		"Child :: struct {",
		"Explicit_Status :: distinct string",
		"Playlist :: struct {",
		"Playlist_With_Songs :: struct {",
		"Bookmark :: struct {",
		"entry:    Child, // The bookmark file",
		"Album_Id3 :: struct {",
		"explicit_status: Explicit_Status `json:\"explicitStatus\"`,",
		"release_types:   []string `json:\"releaseTypes\"`,",
		"Error :: struct {",
		"code:     int, // The error code.",
		"Subsonic_Response :: struct {",
		"subsonic_response: union {\n\t\tPlaylist,\n\t\tError,\n\t} `json:\"subsonic-response\"`,",
	}

	for needle in expected {
		testing.expectf(t, strings.contains(got, needle), "missing expected snippet: %s", needle)
	}
}
