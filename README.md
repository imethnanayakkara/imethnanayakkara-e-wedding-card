# 💍 E-Wedding Invitation Card

Professional wedding invitation website with countdown, photo gallery, venue map, RSVP, and admin panel.

---

## ✨ Features

- 🎴 **Beautiful Invitation** — Animated hero, couple names, tagline
- ⏱️ **Live Countdown** — Real-time countdown to wedding day
- 📸 **Photo Gallery** — Lightbox album with couple/pre-wedding photos
- 🗺️ **Venue Map** — Interactive Leaflet map with directions
- ✉️ **RSVP Form** — Accept/decline with email confirmation
- 🔐 **Admin Panel** — Secure management at `/admin`
  - Edit all wedding details
  - Upload couple hero photo
  - Upload/delete album photos
  - View all RSVP responses with stats

---

## 🚀 Setup Guide

### 1. Create a Supabase Project

1. Go to [supabase.com](https://supabase.com) and create a free project
2. In **SQL Editor**, run the contents of `supabase-schema.sql`
3. Go to **Storage** and create two **public** buckets:
   - `wedding-photos` (for album photos)
   - `couple-photos` (for hero photo)
4. Copy your project **URL** and **anon key** from Settings > API

### 2. Configure Environment Variables

Copy `.env.local.example` to `.env.local`:

```bash
cp .env.local.example .env.local
```

Edit `.env.local`:

```env
NEXT_PUBLIC_SUPABASE_URL=https://xxxx.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIs...
SUPABASE_SERVICE_ROLE_KEY=eyJhbGciOiJIUzI1NiIs...  # from Settings > API > service_role
ADMIN_PASSWORD=your_secure_password_here
NEXT_PUBLIC_SITE_URL=https://your-app.vercel.app
```

### 3. Install & Run Locally

```bash
npm install
npm run dev
```

Visit:
- **Invitation**: http://localhost:3000
- **Admin Panel**: http://localhost:3000/admin

### 4. Deploy to Vercel

```bash
# Install Vercel CLI
npm i -g vercel

# Deploy
vercel

# Set environment variables in Vercel dashboard:
# Project Settings > Environment Variables
# Add all 5 variables from .env.local
```

Or deploy via [vercel.com](https://vercel.com):
1. Push code to GitHub
2. Import project in Vercel
3. Add environment variables
4. Deploy ✅

---

## 📧 Email Confirmation (Optional)

To send RSVP confirmation emails:

1. Create a free [Resend](https://resend.com) account (100 emails/day free)
2. Add to `.env.local`: `RESEND_API_KEY=re_xxx`
3. Uncomment the email code in `app/api/rsvp/route.ts`
4. Update `from` email to your verified domain

---

## 🎨 Customization

All wedding details are editable from the **Admin Panel** (`/admin`):
- Couple names & tagline
- Wedding date & time
- Venue name, address, coordinates
- Google Maps link
- Hero/couple photo
- Photo album

---

## 📱 Pages

| URL | Description |
|-----|-------------|
| `/` | Main wedding invitation |
| `/admin` | Admin management panel |

---

## 🛡️ Security

- Admin panel protected by password (set `ADMIN_PASSWORD` env var)
- Service role key never exposed to client
- All admin API routes verify authentication via HTTP-only cookie
- Row Level Security enabled on all Supabase tables

---

## 🏗️ Tech Stack

- **Next.js 14** (App Router)
- **TypeScript**
- **Tailwind CSS**
- **Supabase** (Database + Storage)
- **Leaflet** (Interactive Map)
- **Vercel** (Hosting)
