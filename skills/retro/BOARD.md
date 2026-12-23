# The board

Template and content are separate:

| File | Holds | Where |
|---|---|---|
| `board.html` | The page, without any content | This skill's folder; never changed for a retro |
| `<member>.js` | One member's cards | `docs/retros/board/` in the project |
| `meeting.js` | What the team works out in Hold | `docs/retros/board/` in the project |
| `files.js` | The title and which files to show | The view folder |

The page reads all content again every two seconds, so saving a file is all it takes to update it.

## Show the board

1. Create a view folder in the system's temporary folder, outside the project. Copy `board.html` into it.
2. Write `files.js` next to it, with the full `file://` address of each content file, special characters percent-encoded:

   ```js
   retro({
     "title": "Retro 2026-03-14",
     "files": ["file:///home/anna/shop/docs/retros/board/anna.js"]
   });
   ```

   In Collect, list only the member's own file. In Hold, list every member's file and `meeting.js`. When a file is added during the meeting, add it here.
3. Open the page in the user's browser, and give them its address in case it does not open.

## The content files

Each is one call to `retro` around plain JSON: no other code, straight quotes, no line breaks inside a text. Before showing a file that somebody else wrote, check that it holds nothing but that.

`<member>.js`:

```js
retro({
  "member": "Anna",
  "cards": [
    {"id": "anna-1", "lane": "well", "text": "Small steps made the search easy to review."},
    {"id": "anna-2", "lane": "notwell", "text": "The agent was told three times to use the glossary term.", "fromSession": true}
  ]
});
```

- `id`: the member's name and a running number, unique on the board and never changed.
- `lane`: `well` (Went well) or `notwell` (Did not go well).

`meeting.js`; leave out what does not exist yet:

```js
retro({
  "meeting": {
    "lastActions": [{"what": "Shorter issues", "goal": "No issue is split during building", "result": "Reached"}],
    "groups": [{"id": "group-1", "title": "Shared words", "lane": "notwell", "cards": ["anna-2", "ben-1"]}],
    "current": "group-1",
    "outcomes": {"group-1": {"good": "The glossary exists.", "bad": "The agent does not keep to it."}},
    "keep": ["Small steps"],
    "actions": [{"what": "Check names in every review", "why": "Wrong terms cost time.", "goal": "No repeated correction until the next retro", "issue": "#12 Names follow the glossary"}]
  }
});
```

- `current`: the card or group under discussion; the page highlights it.
- `outcomes`: by card or group id, with `good`, `bad` or both. Different views in a team go into these texts.
