# API Summary

## What is a REST API?
A REST API lets one program read or change another's data by sending HTTP requests to URLs and getting a status code and data (usually JSON) back.

## HTTP Status Codes Observed
- 200 means `/posts/1` was found and the request succeeded.
- 404 means `/posts/99999` doesn't exist.

## jq Filter Used
`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

- `{ }` builds a new, smaller JSON object that contains only the four fields named inside them, with their values taken from the full profile in `github_profile.json`, and leaves out all the other fields.
- `name:.name` reads "Samarthya Jaiswal".
- `repos:.public_repos` reads 1.
- `followers:.followers` reads 0.
- `joined:.created_at` reads "2026-10-01T04:37:48Z".
