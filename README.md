# Haatho

When something goes wrong at an event, the people nearby can help. Haatho's agent finds them.

Guests scan a QR code and join with a first name. Anyone can report a problem in English, Hindi, Punjabi or a mix. An agent on the server decides what to do: it groups reports about the same thing, asks the phones nearby whether it is really there, sends the closest suitable helper, and finds someone else if they say no. Every phone shows the same crowd, live.

The name comes from the Hindi *haathon-haath*: hand to hand, right away.

Built for the LightHouse × Serverpod hackathon, challenge 1, **Here, Together**.

- Live app: [https://haatho-team2026.serverpod.space/)
- Demo video: [https://drive.google.com/file/d/1y3J4r9nXH85SRDB78u0Uj6OyXOUrKxFf/view?usp=sharing)

![The organiser's screen: the crowd as dots, two open problems and the agent's timeline](docs/organiser.png)

<img src="docs/guest.png" width="300" alt="A guest's phone being asked a yes or no question">

## What happens after a report

1. Someone types "Khane ke paas floor bahut slippery hai, paani gira hai".
2. The agent opens an incident. One report is not proof, so it asks the phones at the food court: "Is there something on the floor people could slip or trip on?"
3. Dots light up on every screen as people answer. Most say yes.
4. The agent looks for a free helper, prefers someone already there with the right skill, and asks them. They have 30 seconds.
5. They say no. The agent picks the next person and says why.
6. The helper arrives and taps "I need more help". Nobody is free, so the agent asks bystanders to step in and asks the organiser to send someone.
7. A helper says it is sorted. The agent closes the incident and tells anyone still on the way.

## Why it is an agent

The agent runs in a loop. It reads the situation, picks a tool, sees the result, and picks again until it is waiting for people. It wakes up when something changes or when its own alarm goes off.

| Tool | What it does |
| --- | --- |
| `file_reports` | Opens an incident or adds reports to one |
| `find_helpers` | Lists free helpers, best match first |
| `assign_helper` | Asks one person to go |
| `ask_crowd` | Asks the phones in one area a yes or no question |
| `announce` | Messages an area, or asks the organiser before messaging everyone |
| `ask_organiser` | Hands a decision to a person |
| `update_incident` | Changes how serious it is |
| `resolve_incident` | Closes it, if there is proof |
| `wait` | Says what it is waiting for and sets an alarm |

Its limits are in code, in [`toolbox.dart`](haatho_server/lib/src/agent/toolbox.dart), so no prompt or report can talk it out of them:

- It cannot call emergency services or message the whole event. The organiser decides.
- It cannot close an incident unless a helper or the crowd says it is over.
- At most four active helpers per incident. Nobody is asked twice about the same one.
- Refused actions show up in the timeline.

After every turn, a safety check files any report the agent missed and sends every critical incident to the organiser.

**With or without a model.** With an API key, a language model chooses the tools. Without one, or if the model fails halfway through, a rule-based planner uses the same tools and finishes the job. The organiser's screen always says which one is running.

## How it uses Serverpod

- **Streaming endpoints.** Each phone keeps one `event.watch` stream open. Any change sends every phone a new view, filtered for that person.
- **PostgreSQL through the Serverpod ORM.** Events, people, incidents, tasks, crowd answers and the agent's full timeline are stored, so a refresh or a late joiner sees everything.
- **Database transactions and conditional updates**, so two people cannot take the same job and only one agent turn runs per event.
- **Server messages** to tell open streams that a room changed.
- **Generated client** shared by the web app and the Android app.
- **Serverpod Cloud** hosts the server, the database and the web app together.

## Run it on your computer

You need Flutter 3.44.4 or newer and the Serverpod CLI 4.2.0 (`dart install serverpod_cli`).

```bash
flutter pub get
cd haatho_server
cp config/passwords.example.yaml config/passwords.yaml
serverpod run flutter_build
serverpod start
```

Open http://localhost:8082. PostgreSQL is downloaded and started for you, so Docker is not needed.

Choose **Try it with a practice crowd** to see it work without any phones.

### Turn on the language model

The default is Google Gemini through its OpenAI-compatible API. Get a key from [Google AI Studio](https://aistudio.google.com/apikey), put it in `config/passwords.yaml` as `llmApiKey`, and restart. The organiser's screen then shows the model's name instead of "Built-in rules".

Any OpenAI-compatible service works. Set these environment variables to change it:

| Variable | Default |
| --- | --- |
| `LLM_BASE_URL` | `https://generativelanguage.googleapis.com/v1beta/openai/` |
| `LLM_MODEL` | `gemini-helium` |
| `LLM_REASONING_EFFORT` | `low` |
| `LLM_DAILY_CALLS` | `1000` |

### Android

```bash
cd haatho_flutter
flutter run --dart-define=SERVER_URL=https://YOUR-PROJECT-ID.api.serverpod.space/
```

## Put it on Serverpod Cloud

```bash
serverpod cloud auth login
cd haatho_server
serverpod cloud launch
serverpod cloud password set llmApiKey "YOUR KEY"
serverpod cloud deploy
```

`launch` asks for a project ID, which becomes the address. Commit the `scloud.yaml` it creates. The key never goes into Git.

## Tests

```bash
cd haatho_server
dart test
```

41 tests cover the planner, the model loop against a stand-in model server, the limits, privacy, live updates between phones, and cleanup.

## Privacy

- Guests give a first name and nothing else. Only the organiser sees it.
- Other guests see dots, "A helper", and what the agent did.
- The language model gets ids, areas, skills and report text. It never gets names. On Gemini's free tier, Google may use that text to improve its products.
- Ending an event deletes names, skills and report text. Quiet events end by themselves after 3 days. Ended events are removed after 30 days, practice events after 1.

## Limits

- Haatho helps people respond. It does not replace 112, stewards or medical staff.
- Helpers are only reached while the page is open. There are no push notifications.
- People say which area they are in. There is no GPS.
- Without a model, reports are understood by matching words, so unusual wording ends up as a general problem.

## Credits

- [Serverpod](https://serverpod.dev) and [Flutter](https://flutter.dev)
- [qr_flutter](https://pub.dev/packages/qr_flutter), [shared_preferences](https://pub.dev/packages/shared_preferences), [url_launcher](https://pub.dev/packages/url_launcher), [http](https://pub.dev/packages/http), [crypto](https://pub.dev/packages/crypto)
- [Anek](https://github.com/EkType/Anek) typeface by Ek Type, under the [SIL Open Font License](haatho_flutter/assets/fonts/OFL.txt)
- Google Gemini, when a key is set
- The project was started with `serverpod create`. The code was written during the build phase with help from an AI coding agent (Arena.ai Agent Mode).
