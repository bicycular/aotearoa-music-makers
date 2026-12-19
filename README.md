# Aotearoa Music Makers

Build a professional directory site called Musicians NZ for musicians.co.nz. Seed it with the full list of New Zealand musicians from 

https://en.wikipedia.org/wiki/List_of_New_Zealand_musicians

Create a Supabase database for musicians.co.nz with a musicians table. Fields: id, name, slug, genre, city, region, bio_short, wikipedia_url, bandcamp_url, website_url, active boolean, created_at, updated_at. Generate the schema and a seed script that inserts the New Zealand musician names from the Wikipedia list with name, slug, and wikipedia_url filled, leaving genre, city, bio, and other fields null so I can populate them incrementally. Add Row Level Security set to public read, authenticated write. If the seed script chokes on special characters in Māori names normalize slugs to ASCII. Frontend Modern minimal design, dark mode friendly, fast-loading, mobile responsive. No cover art — text and links only.

This project was built with [Lovable](https://lovable.dev).

## Build with Lovable

Continue developing this project in the [Lovable editor](https://lovable.dev/projects/e346f0d4-58bc-44d6-a69e-142d4091b024).

- **Ship faster**: describe what you want to build and Lovable handles the code.
- **Stay in sync**: every change made in Lovable is committed straight to this repository.
- **Full ownership**: this code is yours. Push to `main` on GitHub and your changes sync back into Lovable, ready for your next prompt.

## Development

Prefer working locally? You need Node.js and npm — [install with nvm](https://github.com/nvm-sh/nvm#installing-and-updating).

```sh
git clone <this-repository-url>
cd <repository-name>
npm i
npm run dev
```
