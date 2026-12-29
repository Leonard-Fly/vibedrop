# VibeDrop

[中文](README.md)

A place to discover and launch vibe-coded apps and indie games, live at [vibe.recodot.app](https://vibe.recodot.app/?lang=en).

- Browse projects from Xiaohongshu, V2EX, Reddit, X, GitHub and Vibe Jam, filtered by AI tool, category and source.
- Read how each project was built, then open it directly.
- Submit your own project for free. Submissions are reviewed before they appear.
- Use the interface in 10 languages. Project descriptions are in Chinese and English.

## Run locally

```bash
git clone https://github.com/Leonard-Fly/vibedrop.git
cd vibedrop
python3 -m http.server 8000
```

Open <http://localhost:8000/?lang=en>. It runs in demo mode with built-in data and does not connect to the production database.

## How it works

VibeDrop is a static site with no build step: plain HTML and JavaScript, with Tailwind CSS, Chart.js and Lucide loaded from CDNs. Listings, submissions and votes are stored in Supabase and protected by row level security. A GitHub Actions workflow looks for new candidate projects twice a week.

## Deploy your own

1. Create a Supabase project and run `supabase/schema.sql`. `supabase/seed.sql` is optional sample data.
2. Set `host`, `url` and `anonKey` in `supabase-config.js` to your own domain and project.
3. Replace the VibeDrop name and logo, and the `vibe.recodot.app` links.
4. Publish the folder to any static host, such as Cloudflare Pages. `deploy.sh` is set up for the official site, so change `OWNER` and `REPO_NAME` if you use it.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md#contributing).

## License

The code is under the [MIT License](LICENSE). The VibeDrop brand and listed project content are not included; see [NOTICE.md](NOTICE.md).
