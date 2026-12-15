# dulingros-admin

## Project setup
```
npm install
```

### Compiles and hot-reloads for development
```
npm run serve
```

### Compiles and minifies for production
```
npm run build
```

### Lints and fixes files
```
npm run lint
```

### Customize configuration
See [Configuration Reference](https://cli.vuejs.org/config/).

## Running with Docker

```
docker compose up -d --build     # http://localhost:8081
```

The API URL is baked in at build time: `API_URL=https://api.example.com/api docker compose up -d --build`
(default `http://localhost:8000/api`, i.e. the `duolingros` compose stack).
