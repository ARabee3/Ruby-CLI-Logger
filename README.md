# Ruby Lab — Phase 3: Smart Event Router

A CLI tool for logging life events (work, study, exercise, meals) and fanning them out to multiple pluggable outputs simultaneously.

Built as part of the **Ruby Lab: AI + Human Handshake** — demonstrating Observer + Strategy patterns combined with SOLID principles.

---

## Architecture

| Component | Pattern | Responsibility |
|---|---|---|
| `EventRouter` | **Observer** | Holds registered handlers, dispatches every event to all of them |
| `ConsoleHandler` | **Strategy** | Prints events to the terminal |
| `FileHandler` | **Strategy** | Appends events to a log file |
| `SQLiteHandler` | **Strategy** | Persists events to an SQLite database |
| `LifeEvent` | Data Object | Immutable struct carrying event fields |

---

## SOLID Self-Check

| Principle | Evidence |
|---|---|
| **S** — Single Responsibility | Each class does exactly one thing. Router has no menu logic. Terminal output has no file I/O. |
| **O** — Open/Closed | Adding a new output means creating one new file. `event_router.rb` is never touched. |
| **L** — Liskov Substitution | Any `Handler` subclass can be swapped into the router list and everything still works. |
| **I** — Interface Segregation | `Handler` has exactly one method: `call(event)`. No output implements anything unused. |
| **D** — Dependency Inversion | Router depends on the `Handler` abstraction. Zero concrete class names appear inside it. |

---

## Quick Start

### Prerequisites

```bash
# Ruby 3.x
ruby --version

# Install dependencies
gem install sqlite3
```

### Run the CLI

```bash
ruby lifetrack.rb
```

### Run the Test Suite

```bash
ruby test_system.rb
```

---

## File Structure

```
├── lib/
│   ├── life_event.rb              # Immutable event data object
│   ├── handler.rb                 # Shared interface (NotImplementedError)
│   ├── event_router.rb            # Observer dispatcher
│   └── handlers/
│       ├── console_handler.rb     # Terminal output
│       ├── file_handler.rb        # Log file append
│       ├── sqlite_handler.rb      # SQLite persistence
│       └── slack_handler.rb       # Bonus: Slack notifier (stub)
├── lifetrack.rb                   # CLI entry point
├── test_system.rb                 # Functional test suite
└── LAB.md                         # Lab instructions
```

---

## Adding a New Output (Bonus Exercise)

To add Slack notifications:

1. Create `lib/handlers/slack_handler.rb` inheriting from `Handler`
2. Implement `call(event)`
3. Register it in `lifetrack.rb`

No other files need to change. That's **Open/Closed** in action.

---

_This project was built collaboratively with AI guidance, following a design-first protocol._
