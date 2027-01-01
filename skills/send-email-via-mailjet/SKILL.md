---
name: send-email-via-mailjet
description: Send emails with attachments via Mailjet. Use when the user says "send email", "email this to someone", "send this file via email", or needs to deliver content by email.
compatibility:
  - Python 3.9 or newer
---

# Send Email via Mailjet

This skill enables you to send emails with optional file attachments using the Mailjet API. Perfect for sharing documents, automating notifications, and delivering generated content.

## When to Use This Skill

Use this skill when the user:

- Says "send this file via email" or "email this document to someone"
- Requests "send file @path/to/file.md to test@example.com"
- Asks "can you email this to someone"
- Needs to deliver generated content (PDFs, EPUBs, reports) by email
- Wants to share multiple files with a recipient
- Needs to automate email delivery as part of a workflow

## Quick Start

Run the script from the project root, so that it finds the `.env` file. In the commands, `<skill-dir>` is the folder that contains this `SKILL.md` file. Replace it with the full path.

The script needs Python 3.9 or newer and no external packages. The examples use `python3`. On Windows, use `py -3` or `python` instead.

### Prerequisites

1. Set up Mailjet API credentials in your system env or in `.env` file:
```bash
MJ_API_KEY=your_public_key
MJ_SECRET_KEY=your_private_key
```

To generate keys, go to https://app.mailjet.com/account/apikeys.

2. Optionally configure default values:
```bash
MJ_FROM=sender@example.com
MJ_TO=default-recipient@example.com,another-recipient@example.com
MJ_SUBJECT=Default Subject
MJ_BODY=Default message body
# Attachments: MJ_FILES_1, MJ_FILES_2, ...
MJ_FILES_1=path/to/attachment1.pdf
MJ_FILES_2=path/to/attachment2.png
```

### Usage with all parameters

```bash
python3 <skill-dir>/scripts/send.py \
  --from sender@example.com \
  --to recipient@example.com \
  --subject "Hello" \
  --body "Message body" \
  --files document.pdf image.png
```

## Command-Line Arguments

| Argument    | Short | Description                                   | Required |
| ----------- | ----- | --------------------------------------------- | -------- |
| `--from`    | `-f`  | Sender email address                          | No\*     |
| `--to`      | `-t`  | Recipient email address(es), comma-separated  | No\*     |
| `--subject` | `-s`  | Email subject                                 | No\*     |
| `--body`    | `-b`  | Email body text                               | No\*     |
| `--files`   |       | File paths to attach (space-separated)        | No       |
| `--env`     |       | Path to custom .env file (default: `.env`)    | No       |

\*Required unless set in environment variables or .env file

## Usage Examples

### Example 1: Send Email with Full Parameters

Send a complete email with all fields specified:

```bash
python3 <skill-dir>/scripts/send.py \
  --from sender@company.com \
  --to recipient@example.com \
  --subject "Project Update" \
  --body "Hi there, here's the latest update on our project."
```

### Example 2: Send Email with Body and Subject Only

Using defaults from environment variable for sender and recipient:

```bash
python3 <skill-dir>/scripts/send.py --subject "Weekly Report" --body "Please find this week's summary attached."
```

### Example 3: Send Email with To and Subject

Override recipient and subject while using default body:

```bash
python3 <skill-dir>/scripts/send.py --to colleague@example.com --subject "Meeting Notes"
```

### Example 4: Send File to Specific Recipient

Send a single file to a recipient:

```bash
python3 <skill-dir>/scripts/send.py --to test@example.com --subject "Document for Review" --files path/to/file.md
```

**Natural language equivalent:** "send file @path/to/file.md to test@example.com"

### Example 5: Send Multiple Files with Custom Message

Share several documents in one email:

```bash
python3 <skill-dir>/scripts/send.py \
  --from sender@gmail.com \
  --to recipient@example.com \
  --subject "Project Documents" \
  --body "Please find attached all project documentation." \
  --files report.pdf notes.md presentation.pptx
```

### Example 6: Send with Minimal Arguments

Using comprehensive environment variable defaults, only override the recipient:

```bash
python3 <skill-dir>/scripts/send.py --to different@example.com
```

### Example 7: Send Generated Report

After generating a PDF report, send it to a client:

```bash
python3 <skill-dir>/scripts/send.py \
  --to client@company.com \
  --subject "Your Monthly Report is Ready" \
  --body "Thank you for your patience. Please find your generated report attached." \
  --files generated_report.pdf
```

### Example 7: Send Data Files to Team

Share data analysis results with your team:

```bash
python3 <skill-dir>/scripts/send.py \
  --from analyst@company.com \
  --to team@company.com \
  --subject "Q4 Data Analysis Results" \
  --body "Here are the results from our Q4 data analysis. Please review the CSV and JSON files." \
  --files results.csv metadata.json summary.txt
```

### Example 9: Send with Custom .env File

Use a different environment configuration file:

```bash
python3 <skill-dir>/scripts/send.py \
  --env .env.production \
  --to user@example.com \
  --subject "Production Notification" \
  --body "This email was sent using production credentials."
```

## MIME Type

The script finds the MIME type from the file extension. To set a different type, add `##type/subtype` to the file path. The suffix is not part of the attachment name. This also works in `MJ_FILES_N`.

```bash
python3 <skill-dir>/scripts/send.py --to test@example.com --files "path/to/My book.epub##application/epub"
```

## Before and After Sending

- Confirm the recipient and subject with the user before you send
- Pass only the flags that the user specified, so that the environment defaults apply to the others
- Report the API response to the user after you send

## Best Practices

### Email Composition

1. **Clear Subjects:** Use descriptive subjects that help recipients identify the purpose
2. **Professional Body Text:** Include context and call-to-action in the email body
3. **File Size Limits:** Keep total attachment size under 15MB (Mailjet's typical limit)
4. **File Naming:** Use clear, descriptive filenames for attachments

### Security & Privacy

1. **Protect API Keys:** Never commit or read directly `.env` files
2. **Data Sensitivity:** Be mindful of sensitive information in attachments
