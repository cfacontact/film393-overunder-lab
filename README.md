# FILM 393 · Over/Under Test Planner

Step-by-step planner for the camera over/under exposure test (SCAD FILM 393, Digital Cinematography).
`index.html` (the planner), `guide.html` (instructor guide), `sync-server/server.js` (serves both and keeps laptops on
the same group link in step). No dependencies.

- Planner: https://over-under-planner-587369063641.us-west2.run.app/ (group links: `?group=A` to `?group=D`)
- Guide: https://over-under-planner-587369063641.us-west2.run.app/guide.html
- Runs on Cloud Run service `over-under-planner` in project `cfa-fleet` (us-west2), moved off GitHub Pages 2026-12-23.
  Exactly one instance (`--max-instances 1`): groups' shared work lives in its memory. It runs as `sa-maint`, which has no permissions.
- Students' work saves in their own browser. The server stores nothing on disk, so members' names are never kept there.
- Release: build with `cloudbuild.yaml`, then `gcloud run deploy`. Change `BUILD` in `index.html` and `version.txt` together
  so open pages reload.
