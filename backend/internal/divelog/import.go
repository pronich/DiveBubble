package divelog

import (
	"archive/zip"
	"bytes"
	"errors"
	"io"
	"path"
	"strings"
)

var ErrUnrecognizedFormat = errors.New("unrecognized dive log file format")

var sqliteMagic = []byte("SQLite format 3\x00")

// parseImportFile sniffs the file's actual bytes rather than its filename/extension, since Diving Log 6's SQLite export is literally named ".sql" despite not being SQL text.
func parseImportFile(data []byte) ([]Entry, error) {
	if inner, ok := unzipDiveFile(data); ok {
		data = inner
	}
	switch sniffFormat(data) {
	case "fit":
		return parseFIT(data)
	case "sqlite":
		return parseSQLite(data)
	case "uddf":
		dives, err := ParseUDDF(data)
		if err != nil {
			return nil, err
		}
		entries := make([]Entry, len(dives))
		for i, d := range dives {
			entries[i] = d.ToEntry()
		}
		return entries, nil
	case "csv":
		return ParseCSV(data)
	default:
		return nil, ErrUnrecognizedFormat
	}
}

// fileFormat names what an imported file holds, looking inside a ZIP.
func fileFormat(data []byte) string {
	if inner, ok := unzipDiveFile(data); ok {
		return sniffFormat(inner)
	}
	return sniffFormat(data)
}

func sniffFormat(data []byte) string {
	switch {
	case looksLikeFIT(data):
		return "fit"
	case bytes.HasPrefix(data, sqliteMagic):
		return "sqlite"
	case looksLikeXML(data):
		return "uddf"
	case looksLikeCSV(data):
		return "csv"
	default:
		return ""
	}
}

func looksLikeXML(data []byte) bool {
	// "\xef\xbb\xbf" is a UTF-8 byte-order-mark some XML exporters still prepend.
	trimmed := bytes.TrimLeft(data, " \t\r\n\xef\xbb\xbf")
	return bytes.HasPrefix(trimmed, []byte("<"))
}

// looksLikeCSV requires the first line to contain a "date" column, so garbage input gets a clear "unrecognized format" error instead of silently importing as zero dives.
func looksLikeCSV(data []byte) bool {
	firstLine, _, _ := bytes.Cut(data, []byte("\n"))
	return bytes.Contains(bytes.ToLower(firstLine), []byte("date"))
}

// unzipDiveFile takes the dive file out of a ZIP, as Garmin Connect's "Export Original" sends it.
func unzipDiveFile(data []byte) ([]byte, bool) {
	if !bytes.HasPrefix(data, []byte("PK\x03\x04")) {
		return nil, false
	}
	r, err := zip.NewReader(bytes.NewReader(data), int64(len(data)))
	if err != nil {
		return nil, false
	}
	for _, f := range r.File {
		switch strings.ToLower(path.Ext(f.Name)) {
		case ".fit", ".uddf", ".xml", ".csv":
		default:
			continue
		}
		rc, err := f.Open()
		if err != nil {
			return nil, false
		}
		inner, err := io.ReadAll(io.LimitReader(rc, 32<<20))
		rc.Close()
		if err != nil {
			return nil, false
		}
		return inner, true
	}
	return nil, false
}
