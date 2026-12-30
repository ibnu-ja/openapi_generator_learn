package openapi_generator_learn

import "core:encoding/json"
import "core:fmt"
import "core:log"
import "core:os"
import "core:path/filepath"
import "core:slice"
import "core:strings"

Json_Schema :: struct {
	using _: Json_Type,
	using _: Json_Structure,
	using _: Json_Values,
	using _: Json_Composition,
	using _: Json_Metadata,
}
Json_Type :: struct {
	type: string,
}

Json_Structure :: struct {
	properties: map[string]Json_Schema,
	items:      Items,
}

Json_Values :: struct {
	enum_val: []json.Value `json:"enum"`,
}

Json_Composition :: struct {
	ref:    string `json:"$ref"`,
	all_of: []Json_Schema `json:"allOf"`,
	one_of: []Json_Schema `json:"oneOf"`,
}

Json_Metadata :: struct {
	description: string,
}

Items :: struct {
	type: string,
	ref:  string `json:"$ref"`,
}

Field :: struct {
	name: string,
	json: Json_Schema,
}

Schema :: struct {
	json:   Json_Schema,
	fields: [dynamic]Field,
}

DEFAULT_SCHEMA_DIR :: "spec/openapi/schemas"
DEFAULT_MODEL_PATH :: "subsonic/models.odin"

append_newline :: proc(out_path: string) {
	f, err2 := os.open(out_path, {.Write, .Append})
	if err2 != nil {
		log.error("failed to append")
		return
	}
	defer os.close(f)

	_, _ = os.write_byte(f, '\n')
}

collect_schema_files :: proc(dir: string) -> ([dynamic]string, os.Error) {
	files: [dynamic]string
	w := os.walker_create(dir)
	defer os.walker_destroy(&w)

	for info in os.walker_walk(&w) {
		if info.type != .Regular || !strings.has_suffix(info.name, ".json") {
			continue
		}
		append(&files, strings.clone(info.fullpath))
	}

	if _, err := os.walker_error(&w); err != nil {
		for f in files {
			delete(f)
		}
		delete(files)
		return nil, err
	}

	slice.sort(files[:])
	return files, nil
}

generate_models :: proc(files: []string, out_path: string) -> bool {
	if err := init_file(out_path); err != nil {
		log.error("failed to init output file:", err)
		return false
	}

	schemas, load_err := load_schemas(files)
	if load_err {
		log.error("failed to load schema")
		return false
	}
	defer {
		for _, s in schemas {
			delete(s.fields)
		}
	}
	defer delete(schemas)

	for file, i in files {
		name := os.stem(file)
		schema := schemas[name]

		if len(schema.json.enum_val) > 0 && schema.json.type == "string" {
			if err := write_enum(out_path, schema.json, name); err != nil {
				log.error("failed to write enum:", name, err)
				return false
			}
		} else if len(schema.json.all_of) > 0 {
			desc, merged := merge_all_of(name, schemas)
			defer delete(merged)
			if err := write_struct(out_path, desc, name, merged[:]); err != nil {
				log.error("failed to write struct:", name, err)
				return false
			}
		} else {
			if err := write_struct(out_path, schema.json.description, name, schema.fields[:]); err != nil {
				log.error("failed to write struct:", name, err)
				return false
			}
		}

		if i != len(files) - 1 {
			append_newline(out_path)
		}
	}

	return true
}

main :: proc() {
	context.logger = log.create_console_logger()

	if !os.exists(DEFAULT_SCHEMA_DIR) {
		log.errorf("schema directory not found: %s", DEFAULT_SCHEMA_DIR)
		os.exit(1)
	}

	files, err := collect_schema_files(DEFAULT_SCHEMA_DIR)
	if err != nil {
		log.error("failed to scan schema directory:", err)
		os.exit(1)
	}
	defer {
		for f in files {
			delete(f)
		}
		delete(files)
	}

	if !generate_models(files[:], DEFAULT_MODEL_PATH) {
		os.exit(1)
	}
}

find_field_index :: proc(fields: []Field, name: string) -> int {
	for field, index in fields {
		if field.name == name {
			return index
		}
	}

	return -1
}

upsert_fields :: proc(fields: ^[dynamic]Field, src_fields: []Field) {
	for field in src_fields {
		i := find_field_index(fields[:], field.name)
		if i >= 0 {
			fields[i].json = field.json
		} else {
			append(fields, field)
		}
	}
}

/*
combine $ref and inline fields for struct "name"

Inputs:
- name: the schema being merged
- schemas: lookup map of loaded schemas

Returns:
- desc: name's description if not empty, or first description found in $ref
- merged: combined fields (caller frees with delete)
*/
merge_all_of :: proc(name: string, schemas: map[string]Schema) -> (string, [dynamic]Field) {
	desc := schemas[name].json.description
	merged: [dynamic]Field

	for part in schemas[name].json.all_of {
		src_desc := part.description
		src_fields := schemas[name].fields[:]

		if len(part.ref) > 0 {
			ref := schemas[os.stem(part.ref)]

			src_desc = ref.json.description
			src_fields = ref.fields[:]
		}

		if len(desc) == 0 {
			desc = src_desc
		}

		upsert_fields(&merged, src_fields)

	}

	return desc, merged
}

build_fields :: proc(properties: map[string]Json_Schema, keys: []string) -> [dynamic]Field {
	fields: [dynamic]Field

	for key in keys {
		if key in properties {
			append(&fields, Field{name = key, json = properties[key]})
		}
	}

	return fields
}

find_all_of_properties :: proc(all_of: []Json_Schema) -> map[string]Json_Schema {
	for part in all_of {
		if len(part.ref) > 0 || len(part.properties) == 0 {
			continue
		}

		return part.properties
	}

	return nil
}

load_schemas :: proc(files: []string) -> (map[string]Schema, bool) {
	schemas: map[string]Schema

	for file in files {
		content, err := os.read_entire_file_from_path(file, context.allocator)

		raw: Json_Schema

		if err != nil {
			log.error("Failed to read file:", err)
			return schemas, true
		}

		json_err := json.unmarshal(content, &raw)

		if json_err != nil {
			log.error("Failed to unmarshal JSON:", json_err)
			return schemas, true
		}

		keys := ordered_property_keys(content)
		defer delete(keys)

		properties := raw.properties

		if len(properties) == 0 {
			properties = find_all_of_properties(raw.all_of)
		}

		fields := build_fields(properties, keys[:])
		delete(properties)

		raw.properties = nil
		schemas[os.stem(file)] = Schema {
			json   = raw,
			fields = fields,
		}
	}

	return schemas, false
}

// create directories and file if not exists
init_file :: proc(out_path: string) -> os.Error {
	dir := filepath.dir(out_path)
	if len(dir) > 0 && dir != "." && !os.exists(dir) {
		os.make_directory_all(dir) or_return
	}

	return os.write_entire_file(out_path, "package subsonic\n\n")
}

odin_type :: proc(prop: Json_Schema) -> string {
	if len(prop.ref) > 0 {
		ref := os.stem(prop.ref)
		return strings.to_ada_case(ref)
	}

	if len(prop.one_of) > 0 {

		sb := strings.builder_make()

		strings.write_string(&sb, "union {\n")

		for oneof_schema in prop.one_of {
			type := odin_type(oneof_schema)
			defer delete(type)
			fmt.sbprintf(&sb, "\t\t%v,\n", type)
		}

		strings.write_string(&sb, "\t}")

		return strings.to_string(sb)
	}

	if len(prop.all_of) == 1 {
		return odin_type(prop.all_of[0])
	}

	switch prop.type {
	case "string":
		return strings.clone("string")
	case "integer":
		return strings.clone("int")
	case "boolean":
		return strings.clone("bool")
	case "number":
		// sadge can't check if floating or integer
		return strings.clone("f64")
	case "array":
		if len(prop.items.type) == 0 && len(prop.items.ref) == 0 {
			return strings.clone("[]any")
		}
		elem_schema := Json_Schema {
			type = prop.items.type,
			ref  = prop.items.ref,
		}
		elem := odin_type(elem_schema)
		defer delete(elem)

		return fmt.aprintf("[]%v", elem)
	case:
		return strings.clone("any")
	}

}

ordered_property_keys :: proc(data: []byte) -> [dynamic]string {
	t := json.make_tokenizer(string(data))

	keys: [dynamic]string

	depth := 1

	// move cursor t to "properties" in json
	properties_seen := false
	for {
		tok, err := json.get_token(&t)

		if err != nil || tok.kind == .EOF {
			return keys
		}

		if tok.kind == .String && tok.text == "\"properties\"" {
			properties_seen = true
			continue
		}

		if properties_seen && tok.kind == .Open_Brace {
			break
		}
	}

	for depth > 0 {
		tok, err := json.get_token(&t)

		if err != nil || tok.kind == .EOF {
			break
		}

		if tok.kind == .Open_Brace {
			depth += 1
			continue
		}

		if tok.kind == .Close_Brace {
			depth -= 1
			continue
		}

		if depth == 1 && tok.kind == .String {
			key := tok.text[1:len(tok.text) - 1]
			append(&keys, key)
		}
	}

	return keys
}

write_doc_comment :: proc(sb: ^strings.Builder, text: string, prefix := "// ") {
	rest := text
	empty_prefix := strings.trim_right_space(prefix)
	for line in strings.split_lines_iterator(&rest) {
		if len(line) == 0 {
			fmt.sbprintfln(sb, "%s", empty_prefix)
			continue
		}
		fmt.sbprintfln(sb, "%s%s", prefix, line)
	}
}

// name: struct name
write_struct :: proc(out_path: string, description: string, name: string, fields: []Field) -> os.Error {
	sb := strings.builder_make()
	defer strings.builder_destroy(&sb)

	//write description as comment
	if len(description) > 0 {
		write_doc_comment(&sb, description)
	}

	// write struct opening
	struct_name := strings.to_ada_case(name)
	defer delete(struct_name)
	if len(fields) == 0 {
		fmt.sbprintfln(&sb, "%v :: struct {{}}", struct_name)
		str := strings.to_string(sb)
		f := os.open(out_path, {.Write, .Append}) or_return
		defer os.close(f)
		_, err := os.write_string(f, str)
		return err
	}
	fmt.sbprintfln(&sb, "%v :: struct {{", struct_name)

	// count for padding
	max_len := 0
	for field in fields {
		snake_case_field_name := strings.to_snake_case(field.name)
		defer delete(snake_case_field_name)
		max_len = max(max_len, len(snake_case_field_name))
	}

	for field in fields {
		json := field.json
		type := odin_type(json)
		defer delete(type)
		struct_field := strings.to_snake_case(field.name)
		defer delete(struct_field)
		is_multiline := strings.contains_rune(json.description, '\n')
		if len(json.description) > 0 && is_multiline {
			write_doc_comment(&sb, json.description, "\t// ")
		}

		fmt.sbprintf(
			&sb,
			"\t%v:%*s%v",
			struct_field,
			(max_len - len(struct_field)) + 1,
			"", //padding
			type,
		)

		//json
		if field.name != struct_field {
			// log.infof("should write json on %v", key)
			fmt.sbprintf(&sb, " `json:\"%v\"`", field.name)
		}

		strings.write_byte(&sb, ',')

		//description
		if len(json.description) > 0 && !is_multiline {
			fmt.sbprintf(&sb, " // %s", json.description)
		}

		strings.write_byte(&sb, '\n')
	}

	strings.write_string(&sb, "}\n")

	str := strings.to_string(sb)

	f := os.open(out_path, {.Write, .Append}) or_return
	defer os.close(f)

	_, err := os.write_string(f, str)

	return err
}

write_enum :: proc(out_path: string, schema: Json_Schema, name: string) -> os.Error {
	sb := strings.builder_make()
	defer strings.builder_destroy(&sb)

	//write description as comment
	if len(schema.description) > 0 {
		write_doc_comment(&sb, schema.description)
	}

	//write values as comment
	strings.write_string(&sb, "//\n// Values: ")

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

	f := os.open(out_path, {.Write, .Append}) or_return
	defer os.close(f)

	_, err := os.write_string(f, str)

	return err
}
