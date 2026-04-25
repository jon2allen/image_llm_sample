# Image LLM Sample Repository

> **Author:** Jon Allen  
> **Date:** April 2026  
> **License:** MIT (see [LICENSE](LICENSE))

A sample repository demonstrating how to use Large Language Models (LLMs) with vision capabilities for image recognition and description tasks. This repository provides Python scripts and sample images to test image-to-text functionality with various LLM providers.

---

## Overview

This repository contains:
- Sample images (JPG and PNG formats)
- Python scripts demonstrating vision API calls to OpenRouter and Mistral
- Base64 encoding examples for cross-platform use

---

## Image Sources and Licensing

All images in this directory are from public domain or free-to-use sources.

| Filename | Source | License | Notes |
|----------|--------|---------|-------|
| test1.jpg | [Unsplash](https://images.unsplash.com/photo-1506905925346-21bda4d32df4) | Free to use | Unsplash License - Free for commercial and non-commercial use, no attribution required |
| test2.jpg | [Unsplash](https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05) | Free to use | Unsplash License - Free for commercial and non-commercial use, no attribution required |
| test3.jpg | [Wikipedia Commons](https://upload.wikimedia.org/wikipedia/en/a/a9/Example.jpg) | Public Domain | Created by Centrx, cropped by JPxG - explicitly public domain |
| test4.jpg | [Lorem Picsum](https://picsum.photos/300/200?random=1) | Free to use | Placeholder image service - free for any use |
| test5.png | [Wikipedia Commons](https://upload.wikimedia.org/wikipedia/commons/8/89/HD_transparent_picture.png) | Public Domain | Explicitly public domain on Wikimedia Commons |

---

## Usage

### Python Scripts

#### 1. `openrouter.sh` - Shell Script for OpenRouter Vision API
A cross-platform shell script that automatically detects your operating system (macOS or Linux) and encodes images to base64 for API calls.

```bash
# Make executable
chmod +x openrouter.sh

# Run with an image file
./openrouter.sh test1.jpg
```

**Note:** Requires `OPENROUTER_API_KEY` environment variable to be set.

#### 2. `image_test1.py` - Python Example for OpenRouter with Google Gemini
Demonstrates how to call the OpenRouter Vision API using Google's Gemini model.

```bash
# Set your API key and run
OPENROUTER_API_KEY=your_key_here python image_test1.py
```

#### 3. `image_test1_mistral.py` - Python Example for Mistral Vision API
Demonstrates how to call Mistral's Vision API directly.

```bash
# Set your Mistral API key and run
MISTRAL_API_KEY=your_key_here python image_test1_mistral.py
```

---

## Converting Images to Base64

Vision APIs require images to be encoded as base64 data URLs. Here are the commands for different operating systems:

### Linux (GNU base64)
```bash
# For JPG images
base64 -w 0 test1.jpg

# For PNG images
base64 -w 0 test1.png

# Save to a file
base64 -w 0 test1.jpg > test1.b64
```

### macOS (BSD base64)
```bash
# For JPG images (remove newlines with tr)
base64 -i test1.jpg | tr -d '\n'

# For PNG images
base64 -i test1.png | tr -d '\n'

# Save to a file
base64 -i test1.jpg | tr -d '\n' > test1.b64
```

### Cross-Platform Python
```python
import base64

with open("test1.jpg", "rb") as image_file:
    encoded = base64.b64encode(image_file.read()).decode("utf-8")
    print(encoded)
```

---

## API Configuration

### Environment Variables

Set your API keys before running scripts:

```bash
# For OpenRouter scripts
export OPENROUTER_API_KEY="your_openrouter_api_key"

# For Mistral scripts  
export MISTRAL_API_KEY="your_mistral_api_key"
```

Or set them inline when running:
```bash
OPENROUTER_API_KEY=your_key python image_test1.py
MISTRAL_API_KEY=your_key python image_test1_mistral.py
```

---

## Verification

All URLs were accessed and images downloaded on 2025-04-19. The public domain status was verified at the time of download.

---

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

---

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
