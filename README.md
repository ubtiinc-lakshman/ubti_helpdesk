# ubti_helpdesk

---

## Table of Contents

1. [Setup](#setup)
2. [Fixing Expired Gemini API Key](#fixing-expired-gemini-api-key)
3. [Flutter Web App](#flutter-web-app-)
4. [AI Chat for Azure Boards](#ai-chat-for-azure-boards)
---

## Let's start to build and run locally

```bash
flutter run -d chrome
```

## Setup

Before running the project, you need to configure your environment secrets.

### 1. Copy the example env file

Copy the `.env.example` file to `.env`:

```bash
cp .env.example .env
```

### 2. We build app on web before run below command to load env file

```bash
npm install dotenv
```

### Issues & fixes

# Fixing Expired Gemini API Key

If your Gemini API key expires and the Flutter app stops working, follow these steps to generate a
new free-tier API key and get your project running again.

---

## ✅ 1. Log in to Google AI Studio

Go to:

👉 **https://aistudio.google.com**

Sign in with your Google account.

---

## ✅ 2. Delete the Old / Expired API Key

1. Open the menu → **Settings**
2. Select **API Keys**
3. Locate your **expired API key**
4. Click **Delete**
5. (Optional) Delete the entire project if you are no longer using it

This removes outdated keys and prevents conflicts.

---

## ✅ 3. Create a New Project + Free API Key

1. Return to the **AI Studio Home**
2. Click **Get API Key**
3. Select **Create New Project**
4. When prompted for billing → click **Skip**

> Skipping billing ensures you stay on the **free tier**.

---

## ✅ 4. Copy Your New API Key

Once the new project is created, AI Studio will generate a fresh API key.  
Click **Copy** to save it.

---

## ✅ 5. Update Your `.env` File

Open your `.env` file in your Flutter project and replace the old key:

Save the file.

---

## ✅ 6. Run the Flutter App Again

Start your app normally:

## ✔️ Notes

- Always **Skip Billing** when generating the key to stay on the free plan.
- API keys may expire after inactivity; recreate them when needed.
- Do **not** commit `.env` files or keys to GitHub.
- If issues continue, repeat the steps with a brand-new project in AI Studio.

# Flutter Web App 🚀

## 📦 Build & Local Hosting

1. **Build Flutter web for production:**
2. firebase emulators:start --only hosting

```bash
firebase emulators:start --only hosting
```

3. Open your app locally:
   http://localhost:5000

```bash
flutter build web
```

## **AI Chat for Azure Boards**

## Manage your Azure Boards tasks using AI commands:

## **Create a Ticket**
**Example:**
create a ticket
title: "Login error"
type: "Issue"
description: "Not loading"

## **Update a Ticket**
**Example:**
update ticket 33
title: "Fix homepage"

## **Delete a Ticket**
**Example:**
delete ticket 2

## **Show My Tickets**
**Example:**
show my tickets

## **Get a Ticket by ID**
**Example:**
get ticket 88





