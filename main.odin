package openapi_generator_learn

import "core:encoding/json"
import "core:fmt"
import "core:log"
import "core:os"
import "core:strings"
import "core:text/regex"

Schema :: struct {
	type:        string,
	description: string,
	properties:  map[string]Schema,
	enum_val:    []string `json:"enum"`,
}

MODEL_NAME :: "subsonic/models.odin"

main :: proc() {
	context.logger = log.create_console_logger()

	files: []string = {"./fixtures/Child.json", "./fixtures/ExplicitStatus.json"}

	init_file()

	for file_to_process in files {

		content, err := os.read_entire_file_from_path(file_to_process, context.allocator)

		name := os.stem(file_to_process)

		if (err != nil) {
			log.error(err)
			return
		}

		plain: Schema

		if err := json.unmarshal(content, &plain); err != nil {
			log.error("Failed to unmarshal JSON")
			return
		}


		// log.info(keys[:])

		// log.info(os.stem(file_to_process))

		if (len(plain.enum_val) > 0 && plain.type == "string") {
			write_enum(plain, name)
		} else {
			keys := ordered_property_keys(content)
			defer delete(keys)
			write_struct(plain, name, keys[:])
		}
	}
}

// create directories and file if not exists
init_file :: proc() -> os.Error {
	if !os.exists("subsonic") {
		os.make_directory_all("subsonic") or_return
	}

	return os.write_entire_file(MODEL_NAME, "package subsonic\n\n")
}

odin_type :: proc(t: string) -> string {
	switch t {
	case "string":
		return "string"
	case "integer":
		return "int"
	case "boolean":
		return "bool"
	case "number":
		return "f64"
	case:
		return "any"
	}
}

ordered_property_keys :: proc(data: []byte) -> [dynamic]string {
	t := json.make_tokenizer(string(data))

	keys: [dynamic]string

	found_properties := false

	depth := 0

	for {
		tok, err := json.get_token(&t)

		if err != nil || tok.kind == .EOF {
			break
		}

		// inspect tok.kind and tok.text
		#partial switch tok.kind {
		case .String:
			if depth == 0 {
				if tok.text == "\"properties\"" {
					found_properties = true
				}
			}
			if depth == 1 {
				// log.debug(tok)
				// log.debug(tok.text[1:len(tok.text) - 1])
				append(&keys, tok.text[1:len(tok.text) - 1])
			}

		case .Open_Brace:
			if depth == 0 && found_properties {
				depth = 1
			} else if depth > 0 {depth += 1}
		case .Close_Brace:
			if depth > 0 {
				depth -= 1
			}
			if depth == 0 {
				return keys
			}
		}
	}
	return keys
}

write_struct :: proc(schema: Schema, name: string, keys: []string) -> os.Error {
	sb := strings.builder_make()
	defer strings.builder_destroy(&sb)

	//write description as comment
	fmt.sbprintfln(&sb, "// %v", schema.description)

	// write struct opening
	struct_name := strings.to_ada_case(name)
	defer delete(struct_name)
	fmt.sbprintfln(&sb, "%v :: struct {{", struct_name)

	// count for padding
	max_len := 0
	for key in schema.properties {
		max_len = max(max_len, len(strings.to_snake_case(key)))
	}


	for key in keys {
		property := schema.properties[key]
		type := odin_type(property.type)
		struct_field := strings.to_snake_case(key)
		fmt.sbprintf(
			&sb,
			"\t%v:%*s%v",
			struct_field,
			(max_len - len(struct_field)) + 1,
			"", //padding
			type,
		)
		//json
		if key != struct_field {
			// log.infof("should write json on %v", key)
			fmt.sbprintf(&sb, " `json:\"%v\"`", key)
		}

		//description
		fmt.sbprintf(&sb, ", // %v", property.description)
		strings.write_byte(&sb, '\n')
	}

	strings.write_string(&sb, "}\n\n")

	str := strings.to_string(sb)

	f := os.open(MODEL_NAME, {.Write, .Append}) or_return
	defer os.close(f)

	_, err := os.write_string(f, str)

	return err
}

write_enum :: proc(schema: Schema, name: string) -> os.Error {
	sb := strings.builder_make()
	defer strings.builder_destroy(&sb)

	//write description as comment
	fmt.sbprintfln(&sb, "// %v", schema.description)

	//write values as comment
	strings.write_string(&sb, "// Values: ")

	for val, i in schema.enum_val {
		fmt.sbprintf(&sb, "'%v'", val)
		if i != len(schema.enum_val) - 1 {
			strings.write_byte(&sb, ',')
		} else {
			strings.write_byte(&sb, '\n')
		}
	}

	struct_name := strings.to_ada_case(name)
	defer delete(struct_name)

	//write opening
	fmt.sbprintfln(&sb, "%v :: distinct string", struct_name)

	str := strings.to_string(sb)

	f := os.open(MODEL_NAME, {.Write, .Append}) or_return
	defer os.close(f)

	_, err := os.write_string(f, str)

	return err
}
