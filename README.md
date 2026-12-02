# Ecomify 🛒

A modern e-commerce backend featuring a robust RESTful API powered by Django and DRF.


## Environment Variables

To run this project, you will need to add the following environment variables to your .env file

`DEBUG` - (bool) mode debug

`SECRET_KEY` (str)

## Docker

Build the image and start the API with Docker Compose:

```bash
cp .env.example .env
# Set SECRET_KEY in .env before deploying.
docker compose up --build
```

The API will be available at <http://localhost:8000>. Compose keeps the SQLite
database and uploaded media in named volumes. The container applies database
migrations and collects static files before starting Gunicorn. To stop it, run
`docker compose down`; the named volumes remain available for the next start.

For a standalone image, build with `docker build -t ecomify-backend .` and run it
with the environment variables from `.env.example`, plus persistent mounts for
`/data` and `/app/media`.


## Authors

- [@cesaregcdev](https://x.com/cesaregcdev) X
- [@vaglito](https://github.com/vaglito) GitHub

