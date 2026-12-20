package openapi_generator_learn

// path_index := strings.last_index_byte(file_to_process, '/')

// if path_index != -1 {

// filename := file_to_process[path_index + 1:]
// err = write_struct(plain, file_to_process)


// re, err := regex.create(`^(.*)\.json$`)
// defer regex.destroy(re)
// cap, ok := regex.match(re, filename)


// if ok {
// 	log.infof("struct name should be \"%v\"", cap.groups[1])
// }

// if err := json.unmarshal(content, &plain); err != nil {
// 	log.error("Failed write subsonic/plain.odin")
// 	return
// }
// } else {
// log.error("path error, should not happened")
// }