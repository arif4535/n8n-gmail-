# 📖 n8n Mail Automation – Installation Guide


This guide has been prepared to help you easily install the **n8n + Mail Automation** project.
All operations are performed automatically through the `install.sh` file.
---

## 🚀    1.Requirements
- Operating system: **Linux (Ubuntu) or MacOS**
- Internet connection
- API access information for Gmail (Client ID & Secret)
- `install.sh` and `project.json` files must be in the same folder
---

## ⚙️2. Step by Step Installation

### 2.1. Dowloads Files
Download the project to your computer:
```bash
cd n8n-setup
```

### 2.2. install.sh Make the File Executable
```bash
chmod +x install.sh
```

### 2.3. Start Setup
```bash
./install.sh
```

This command:
> - Installs Node.js and npm
> - Installs n8n globally
> - Installs Ollama
> - Automatically imports the **n8n-setup** in `project.json`
> - Runs n8n

---

## 📩 3. Gmail API Settings
For mail automation, you need to define the **Gmail API**:

1. Go to Google Cloud Console: [Google Cloud Console](https://console.cloud.google.com)
2. Create a new project.  
3. Activate the **Gmail API** from the **API & Services > Library** section.  
4. Get the **OAuth Client ID** and **Client Secret** from the **Credentials** tab. 
5. Enter this information into your **Gmail Node** on n8n. 
6. When n8n opens, go to the credentials section in the upper left corner. Add the client ID and secret credentials created on the Gmail API side here and list the name in the credentials in the Gmail node authentication window in the project and confirm.
---

## ▶️ 4. Starting n8n
To start n8n after installation:
```bash
n8n
```

By default it runs at:
👉 [http://localhost:5678](http://localhost:5678)  

---

## 📬 5. Mail Automation
After installation, in the n8n interface:

- **Trigger Node** → Listens for new emails arriving in Gmail
- **Set Node** → Processes the email content
- **Airtable / Webhook / other service** → Saves to the desired location

Your workflow will open as **ready imported**.

---

## ❓ 6. Troubleshooting
- **`n8n: command not found`** → Node.js or n8n may not be installed. Run `./install.sh` again.
- **`project.json not found`** → Make sure it is in the same folder as `install.sh`.
- **Gmail access error** → Check API permissions again. 

---

## 📝 Notes
- If you encounter an error during installation, check the log output.
- You can use `pm2` or `docker` to run n8n continuously in the background.

---

✅ Your email automation is now ready!
