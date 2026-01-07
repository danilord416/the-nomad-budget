# Deployment Guide: TheNomadBudget.com

This guide will walk you through publishing your website to GitHub, deploying it on Netlify, and connecting your GoDaddy domain.

## Prerequisites
- A GitHub account (free at github.com)
- A Netlify account (free at netlify.com)
- A GoDaddy domain (thenomadbudget.com)

---

## Step 1: Initialize Git and Push to GitHub

### 1.1 Open Terminal in Your Project Folder

Navigate to your project directory:
```bash
cd /Users/danilord/Desktop/thenomadbudget.com
```

### 1.2 Initialize Git Repository

```bash
# Initialize git repository
git init

# Add all files
git add .

# Create your first commit
git commit -m "Initial commit: TheNomadBudget calculator website"
```

### 1.3 Create GitHub Repository

1. Go to [github.com](https://github.com) and sign in
2. Click the **"+"** icon in the top right → **"New repository"**
3. Repository name: `thenomadbudget.com` (or any name you prefer)
4. Description: "Digital nomad budget calculator"
5. Set to **Public** (or Private if you prefer)
6. **DO NOT** check "Initialize with README" (we already have files)
7. Click **"Create repository"**

### 1.4 Connect and Push to GitHub

GitHub will show you commands. Run these in your terminal:

```bash
# Add GitHub as remote (replace YOUR_USERNAME with your GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/thenomadbudget.com.git

# Rename branch to main (if needed)
git branch -M main

# Push to GitHub
git push -u origin main
```

You'll be prompted for your GitHub username and password (use a Personal Access Token if 2FA is enabled).

---

## Step 2: Deploy to Netlify

### 2.1 Sign Up / Log In to Netlify

1. Go to [netlify.com](https://netlify.com)
2. Click **"Sign up"** (or log in if you have an account)
3. Choose **"Sign up with GitHub"** (easiest option)

### 2.2 Deploy from GitHub

1. In Netlify dashboard, click **"Add new site"** → **"Import an existing project"**
2. Choose **"Deploy with GitHub"**
3. Authorize Netlify to access your GitHub (if prompted)
4. Select your repository: `thenomadbudget.com`
5. Configure build settings:
   - **Branch to deploy:** `main`
   - **Build command:** Leave empty (we're using static HTML)
   - **Publish directory:** `.` (current directory)
6. Click **"Deploy site"**

### 2.3 Wait for Deployment

- Netlify will build and deploy your site (takes 1-2 minutes)
- You'll get a random URL like: `thenomadbudget-abc123.netlify.app`
- Your site is now live! 🎉

---

## Step 3: Connect GoDaddy Domain to Netlify

### 3.1 Add Custom Domain in Netlify

1. In Netlify dashboard, go to your site
2. Click **"Domain settings"** (or **"Add custom domain"**)
3. Enter your domain: `thenomadbudget.com`
4. Click **"Verify"** or **"Add domain"**
5. Netlify will show you DNS records needed

### 3.2 Configure DNS in GoDaddy

1. Log in to [GoDaddy.com](https://godaddy.com)
2. Go to **"My Products"** → Find your domain → Click **"DNS"** or **"Manage DNS"**

### 3.3 Update DNS Records

You need to add/update these records in GoDaddy:

#### Option A: Using Netlify's Nameservers (Recommended - Easiest)

1. In Netlify, go to **Domain settings** → **DNS**
2. Copy the nameservers (they'll look like):
   - `dns1.p01.nsone.net`
   - `dns2.p01.nsone.net`
   - etc.

3. In GoDaddy:
   - Go to **DNS Management**
   - Scroll to **"Nameservers"** section
   - Click **"Change"**
   - Select **"Custom"**
   - Enter Netlify's nameservers
   - Click **"Save"**

**Note:** This can take 24-48 hours to propagate, but usually works within a few hours.

#### Option B: Using A Record and CNAME (Alternative)

If you prefer to keep GoDaddy nameservers:

1. In GoDaddy DNS settings, add/update:

   **A Record:**
   - Type: `A`
   - Name: `@` (or leave blank)
   - Value: `75.2.60.5` (Netlify's IP - check Netlify docs for current IP)
   - TTL: `600` (or default)

   **CNAME Record:**
   - Type: `CNAME`
   - Name: `www`
   - Value: `thenomadbudget-abc123.netlify.app` (your Netlify URL)
   - TTL: `600`

2. In Netlify, verify the domain is connected

### 3.4 Enable HTTPS (Automatic)

Netlify automatically provides free SSL certificates via Let's Encrypt. Once DNS is configured:
1. Go to **Domain settings** → **HTTPS**
2. Netlify will automatically provision SSL (may take a few minutes to hours)
3. Your site will be accessible at `https://thenomadbudget.com`

---

## Step 4: Verify Everything Works

### 4.1 Test Your Site

1. Visit `https://thenomadbudget.com` (may take a few hours for DNS to propagate)
2. Test the calculator functionality
3. Check that all pages load:
   - `https://thenomadbudget.com/index.html`
   - `https://thenomadbudget.com/nomad-insurance.html`
   - `https://thenomadbudget.com/nomad-banking.html`

### 4.2 Set Up Redirects (Optional)

In Netlify, you can set up redirects so `thenomadbudget.com` automatically goes to `index.html`:

1. Create a file called `_redirects` in your project root
2. Add this line: `/*    /index.html   200`
3. Commit and push to GitHub (Netlify will auto-deploy)

---

## Troubleshooting

### DNS Not Working?
- Wait 24-48 hours for DNS propagation
- Use [whatsmydns.net](https://whatsmydns.net) to check DNS propagation
- Clear your browser cache

### Site Not Loading?
- Check Netlify deployment logs (Site settings → Deploys)
- Verify all files are in your GitHub repository
- Make sure `index.html` is in the root directory

### HTTPS Not Working?
- Wait for SSL certificate provisioning (can take up to 24 hours)
- Check Domain settings → HTTPS in Netlify
- Verify DNS records are correct

### Need to Update Your Site?
Just push changes to GitHub:
```bash
git add .
git commit -m "Your update message"
git push origin main
```
Netlify will automatically rebuild and deploy!

---

## Quick Reference Commands

```bash
# Navigate to project
cd /Users/danilord/Desktop/thenomadbudget.com

# Check git status
git status

# Add all changes
git add .

# Commit changes
git commit -m "Your message here"

# Push to GitHub
git push origin main

# View git log
git log
```

---

## Need Help?

- **Netlify Docs:** https://docs.netlify.com
- **GoDaddy DNS Help:** https://www.godaddy.com/help
- **GitHub Docs:** https://docs.github.com

Good luck with your deployment! 🚀

