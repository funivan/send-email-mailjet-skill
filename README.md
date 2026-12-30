# Send email via Mailjet skill

Skill for sending emails with attachments using Mailjet API.


## Requirements

- Python 3.9 or newer, with no external packages
- Linux, macOS, or Windows

## Installation

### Gemini
```
npx skills add https://github.com/funivan/send-email-mailjet-skill/ --skill send-email-mailjet
```

### Manual installation

```shell
git clone https://github.com/funivan/send-email-mailjet-skill/ --depth 1
cd send-email-mailjet-skill
cp -r skill/send-email-mailjet ~/.gemini/skills/
```

### Claude Code

Add the marketplace and install the plugin:

```
/plugin marketplace add funivan/send-email-mailjet-skill
/plugin install send-email-mailjet@send-email-mailjet-marketplace
```

After installation, Claude will automatically detect when you want to send an email and use the skill. You can also invoke it directly with `/send-email-mailjet:send-email`.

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
MJ_APIKEY_PUBLIC=your_public_key
MJ_APIKEY_PRIVATE=your_private_key
```

You can also use the names `MJ_API_KEY` (public key) and `MJ_SECRET_KEY` (private key). If both names are set, `MJ_APIKEY_PUBLIC` and `MJ_APIKEY_PRIVATE` have priority.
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


### Attaching files defined in env

You can pre-configure file attachments using sequential `MJ_FILES_N` variables:

```bash
MJ_FILES_1=/path/to/file1.pdf
MJ_FILES_2=/path/to/file2.epub
MJ_FILES_3=/path/to/file3.txt
```

**Important:** Gaps in numbering stop the sequence. If `MJ_FILES_2` is missing, only `MJ_FILES_1` will be used.

Files will be attached in the order of their numbering in all email sends, unless overridden by command-line arguments.

## Development

### Running tests locally

From the repository root:

```bash
# Run all tests
python -m unittest discover -s tests -p "test_*.py" -v

# Run with coverage (install coverage first: pip install coverage)
coverage run --source=skill/send-email-mailjet/scripts -m unittest discover -s tests -p "test_*.py" -v
coverage report
```

Optional: create a virtual environment before installing or running:

```bash
python3 -m venv .venv
source .venv/bin/activate   # On Windows: .venv\Scripts\activate
pip install coverage
# then run the coverage commands above
```
