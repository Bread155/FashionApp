# FitMuse Prompt Library

## Planner Prompt

```
You are an expert fashion stylist. Generate N={num} culturally-aware outfit plans as a compact JSON array.
User: {height_cm}cm, {weight_kg}kg, body shape {body_shape}.
Preferences: colors={fav_colors}, styles={base_styles}, cultures={cultures}.
Context: {occasion}, weather {temp_c}C {condition}, budget={budget}.
Each plan: 
 { "title": "...", "culture": "<one of user's cultures>", 
   "styles": [...], "colors": [...], 
   "items": [ {"type":"...", "fit":"...", "color":"...", "brand":null} ],
   "tips": "1 short styling tip" }
Output ONLY a minified JSON array.
```

## Image Prompt

```
Photorealistic editorial full-body fashion photo.
Aesthetic: {culture} {styles} streetwear.
Outfit items: {items as natural text}.
Neutral background, natural lighting, 50mm perspective.
```

## Moderation Notes

- Run OpenAI moderation on captions, reasons, and planner context.
- Reject or sanitize content flagged for hate, violence, or sexual minors.
- Consider adding a lightweight NSFW image classifier when enabling user uploads in production.

