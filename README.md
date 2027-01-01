# Send email via Mailjet skill

Skill for sending emails with attachments using Mailjet API.


## Requirements

- Python 3.9 or newer, with no external packages
- Linux, macOS, or Windows (Windows is not tested in CI)

## Installation

### Gemini
```
npx skills add https://github.com/funivan/send-email-mailjet-skill/ --skill send-email-via-mailjet
```

### Manual installation

```shell
git clone https://github.com/funivan/send-email-mailjet-skill/ --depth 1
cd send-email-mailjet-skill
cp -r skills/send-email-via-mailjet ~/.gemini/skills/
```

### Claude Code

Add the marketplace and install the plugin:

```
/plugin marketplace add funivan/send-email-mailjet-skill
/plugin install send-email-mailjet@send-email-mailjet-marketplace
```

After installation, Claude will automatically detect when you want to send an email and use the skill. You can also invoke it directly with `/send-email-mailjet:send-email-via-mailjet`.

### Codex

Add the marketplace and install the plugin:

```shell
codex plugin marketplace add funivan/send-email-mailjet-skill
codex plugin add send-email-mailjet@send-email-mailjet-marketplace
```

After installation, Codex will detect requests to send emails or attachments and use the Mailjet skill automatically.

## Configuration

Mailjet is a reliable email delivery service with a REST API. 
This skill uses Mailjet to send transactional emails with attachments programmatically.

To generate your API keys, sign in to Mailjet and follow the instructions on the [API Key Management](https://app.mailjet.com/account/apikeys) page.

You can set all env variables in the system environment or create a `.env` file in the project root with the following variables:

```bash
# required for Mailjet API authentication
MJ_API_KEY=your_public_key
MJ_SECRET_KEY=your_private_key
```
Now you can call the skill with parameters like sender, recipient, subject, body, and attachments.

> [!TIP]
> Send email to test@example.com from user@example.com with a joke and funny subject.

You can also set default env variables for sender, recipient, subject and others:

```bash
MJ_FROM=sender@example.com
MJ_TO=recipient@example.com
MJ_SUBJECT=Hello from AI
```
And specify just body in prompt:
> [!TIP]
> Send email with body "This is a test email"


### Attachment names

An attachment keeps the name of the file, including spaces and non-Latin letters.

### Attaching files defined in env

You can pre-configure file attachments using sequential `MJ_FILES_N` variables:

```bash
MJ_FILES_1=/path/to/file1.pdf
MJ_FILES_2=/path/to/file2.epub
MJ_FILES_3=/path/to/file3.txt
```

**Important:** Gaps in numbering stop the sequence. If `MJ_FILES_2` is missing, only `MJ_FILES_1` will be used.

Files will be attached in the order of their numbering in all email sends, unless overridden by command-line arguments.

### Setting the MIME type

The MIME type comes from the file extension. To set a different type, add `##type/subtype` to the file path, on the command line or in `MJ_FILES_N`:

```bash
MJ_FILES_1=/path/to/book.epub##application/epub
```

The attachment name does not include the suffix.

On the command line, quote a path that has spaces:

```bash
python3 skills/send-email-via-mailjet/scripts/send.py --files "/path/to/My book.epub##application/epub"
```

## Development

### Running tests in containers

You need Docker with Compose, for example Docker Desktop. Start Docker, then run from the repository root:

```bash
./scripts/test-in-container.sh
```

The script runs the tests in Linux containers with Python 3.9 and the latest Python 3. On macOS, it also runs them on the host with `/usr/bin/python3` and `python3.14`. To use other interpreters on the host, set `MACOS_PYTHONS`:

```bash
MACOS_PYTHONS="python3.12 python3.13" ./scripts/test-in-container.sh
```

To run one Linux version only:

```bash
docker compose run --rm py39
docker compose run --rm latest
```

The containers get only the `skills/` and `tests/` folders, and have no network access.

If Docker reports that `docker-credential-desktop` is not found, add `~/.docker/bin` to your `PATH`. The script does this for its own run.

Windows cannot be tested this way.

### Running tests on the host

From the repository root:

```bash
# Run all tests
python -m unittest discover -s tests -p "test_*.py" -v

# Run with coverage (install coverage first: pip install coverage)
coverage run --source=skills/send-email-via-mailjet/scripts -m unittest discover -s tests -p "test_*.py" -v
coverage report
```

Optional: create a virtual environment before installing or running:

```bash
python3 -m venv .venv
source .venv/bin/activate   # On Windows: .venv\Scripts\activate
pip install coverage
# then run the coverage commands above
```
