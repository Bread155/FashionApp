# FitMuse API Examples

All requests require a Supabase JWT in the `Authorization: Bearer <token>` header.

## Health check

```bash
curl http://localhost:8080/healthz
```

## Suggest outfits

```bash
curl -X POST http://localhost:8080/v1/suggest-outfits \
  -H 'Authorization: Bearer <token>' \
  -H 'Content-Type: application/json' \
  -d '{
    "profile": {
      "height_cm": 168,
      "weight_kg": 60,
      "body_shape": "rectangle",
      "fav_colors": ["olive", "cream"],
      "base_styles": ["streetwear", "minimal"],
      "cultures": ["korean", "american"]
    },
    "context": {
      "occasion": "Weekend brunch",
      "weather": {"temp_c": 18, "condition": "cloudy"},
      "budget": "mid",
      "num": 6
    }
  }'
```

Poll for completion:

```bash
curl -H 'Authorization: Bearer <token>' http://localhost:8080/v1/suggest-outfits/<jobId>
```

## Feed

```bash
curl -H 'Authorization: Bearer <token>' 'http://localhost:8080/v1/feed?tab=for_you&limit=20'
```

## Create a post

```bash
curl -X POST http://localhost:8080/v1/posts \
  -H 'Authorization: Bearer <token>' \
  -H 'Content-Type: application/json' \
  -d '{
    "caption": "Layered neutrals for the city",
    "tags": ["layering", "neutral"],
    "culture": "korean",
    "styles": ["streetwear"],
    "image_url": "https://..."
  }'
```

## Like & Save

```bash
curl -X POST http://localhost:8080/v1/like \
  -H 'Authorization: Bearer <token>' \
  -H 'Content-Type: application/json' \
  -d '{"target_type":"post","target_id":"<uuid>"}'

curl -X POST http://localhost:8080/v1/save \
  -H 'Authorization: Bearer <token>' \
  -H 'Content-Type: application/json' \
  -d '{"target_type":"outfit","target_id":"<uuid>","collection":"Inspo"}'
```

## Report content

```bash
curl -X POST http://localhost:8080/v1/report \
  -H 'Authorization: Bearer <token>' \
  -H 'Content-Type: application/json' \
  -d '{"target_type":"post","target_id":"<uuid>","reason":"Spam"}'
```

## Profile

```bash
curl -H 'Authorization: Bearer <token>' http://localhost:8080/v1/me

curl -X PUT http://localhost:8080/v1/me \
  -H 'Authorization: Bearer <token>' \
  -H 'Content-Type: application/json' \
  -d '{
    "display_name": "Demo Muse",
    "height_cm": 168,
    "weight_kg": 60,
    "body_shape": "rectangle",
    "fav_colors": ["olive"],
    "base_styles": ["streetwear"],
    "cultures": ["korean"]
  }'
```

