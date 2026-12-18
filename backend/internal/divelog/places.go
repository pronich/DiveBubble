package divelog

import (
	"context"
	"strings"
)

// A place is shared only once this many divers logged it, so nobody's private spot or typo is shown to others.
const minDiversForPlace = 2

const maxPlaces = 100

// Countries lists countries divers log dives in, most used first.
func (r *Repository) Countries(ctx context.Context) ([]string, error) {
	return r.places(ctx, `
		SELECT min(trim(country)) FROM dive_log_entries
		WHERE trim(COALESCE(country, '')) <> ''
		GROUP BY lower(trim(country))
		HAVING count(DISTINCT user_id) >= $1
		ORDER BY count(DISTINCT user_id) DESC, 1
		LIMIT $2`, minDiversForPlace, maxPlaces)
}

// SitesIn lists dive sites divers logged in a country, most used first.
func (r *Repository) SitesIn(ctx context.Context, country string) ([]string, error) {
	country = strings.TrimSpace(country)
	if country == "" {
		return []string{}, nil
	}
	return r.places(ctx, `
		SELECT min(trim(site_name)) FROM dive_log_entries
		WHERE lower(trim(country)) = lower($3) AND trim(COALESCE(site_name, '')) <> ''
		GROUP BY lower(trim(site_name))
		HAVING count(DISTINCT user_id) >= $1
		ORDER BY count(DISTINCT user_id) DESC, 1
		LIMIT $2`, minDiversForPlace, maxPlaces, country)
}

func (r *Repository) places(ctx context.Context, query string, args ...any) ([]string, error) {
	rows, err := r.DB.QueryContext(ctx, query, args...)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	out := []string{}
	for rows.Next() {
		var name string
		if err := rows.Scan(&name); err != nil {
			return nil, err
		}
		out = append(out, name)
	}
	return out, rows.Err()
}
