# AGM Real Estate Business Development Tool

Interactive map-based property management system for Downtown Kirkland, WA with cloud-based data storage.

## ✨ Features

- 🗺️ **Interactive Map** with Mapbox GL JS
- 📍 **Click-to-Pin** property locations (no manual lat/long entry!)
- 🏢 **3D Buildings** in satellite view
- 🔐 **Password-Protected Admin Mode** for managing properties
- ☁️ **Cloud Storage** using Cloudflare D1 Database
- 📱 **Mobile Responsive** design
- 🎨 **Professional UI** with filtering and detail views

## 🚀 Deployment (No Terminal Required!)

### Setup via Cloudflare Dashboard + GitHub

1. **Create GitHub Repository**
   - Upload all files to a new repo

2. **Create D1 Database**
   - Cloudflare Dashboard → D1 → Create `agm-properties`
   - Run `schema.sql` in Console

3. **Deploy Worker API**
   - Cloudflare Dashboard → Workers → Create
   - Paste code from `worker.js`
   - Bind D1 database

4. **Update Configuration**
   - Edit `wrangler.toml` → Add database ID
   - Edit `index.html` → Add Worker URL + change password

5. **Deploy Frontend**
   - Cloudflare Pages → Connect GitHub repo
   - Auto-deploys on every push!

📖 **Complete step-by-step guide:** [CLOUDFLARE_DASHBOARD_GUIDE.md](CLOUDFLARE_DASHBOARD_GUIDE.md)

## 📋 Files

- `index.html` - Frontend application
- `worker.js` - API endpoints (Cloudflare Worker)
- `wrangler.toml` - Worker configuration  
- `schema.sql` - Database schema + 5 sample properties
- `CLOUDFLARE_DASHBOARD_GUIDE.md` - Complete deployment guide (no terminal!)
- `README.md` - This file

## 🔒 Security

**Default Admin Password:** `agm2026`

⚠️ **IMPORTANT:** Change this in `index.html` (line ~19) before deploying!

```javascript
const ADMIN_PASSWORD = 'YourSecurePassword123!';
```

## 💡 How to Use

### Public View (Anyone)
- View all properties on the map
- Filter by category (Acquisition, Lease, Portfolio, etc.)
- Click markers to see property details
- Switch between street and satellite views (auto 3D buildings!)

### Admin Mode (Password Protected)
1. Click **"🔒 Admin"** button (top right)
2. Enter your password
3. Click **"📍 Add Property"** button
4. **Click anywhere on the map** to drop a pin
5. Fill out the property form
6. Click "Save Property"
7. Property is saved to cloud database!

**Edit/Delete:**
- In admin mode, property cards show "Edit" and "Delete" buttons
- Click to modify or remove properties

## 🗄️ Managing Data

All data management via **Cloudflare Dashboard**:

### View Properties
- D1 Dashboard → `agm-properties` → Console
- Run: `SELECT * FROM properties;`

### Backup Database
- Copy results from SELECT query
- Save to file

### Delete Property
- Run: `DELETE FROM properties WHERE id = X;`

## 🔄 Making Updates

### Frontend Changes
1. Edit `index.html` in GitHub
2. Commit changes
3. Cloudflare Pages **auto-deploys** in ~1 minute

### API Changes
1. Cloudflare Dashboard → Workers → Your Worker
2. Click "Edit code"
3. Make changes
4. Click "Save and deploy"

### Database Changes
1. D1 Console
2. Run SQL commands
3. Immediate updates

## 🎨 Customization

Edit in `index.html`:

**Map Area:**
```javascript
const kirklandBounds = [
    [-122.2150, 47.6700],  // Southwest corner
    [-122.1850, 47.6850]   // Northeast corner
];
```

**Colors:**
```css
:root {
    --primary: #1a1a1a;
    --accent: #000000;
    --news: #1976d2;
    --transaction: #388e3c;
    /* etc... */
}
```

**Add New Category:**
1. Add filter chip in HTML
2. Add option in category dropdown
3. Add CSS color variable
4. Update marker icon mapping

## 🛠️ Tech Stack

- **Frontend:** HTML5, CSS3, Vanilla JavaScript
- **Maps:** Mapbox GL JS v2.15.0
- **Backend:** Cloudflare Workers (Edge API)
- **Database:** Cloudflare D1 (SQLite)
- **Hosting:** Cloudflare Pages
- **Version Control:** GitHub (auto-deploy)

## 📊 Free Tier Limits

All more than sufficient:

- **D1:** 5GB storage, 5M reads/day, 100K writes/day
- **Workers:** 100K requests/day
- **Pages:** Unlimited bandwidth, 500 builds/month

## 🆘 Troubleshooting

**Properties not loading?**
- Check `API_URL` in `index.html`
- Verify D1 database binding in Worker settings
- Check browser console (F12) for errors

**Can't login to admin?**
- Verify password in `index.html` line ~19
- Passwords are case-sensitive

**Worker errors?**
- Cloudflare Dashboard → Worker → Logs tab
- Check D1 binding: Settings → Variables → D1 Database Bindings

See [CLOUDFLARE_DASHBOARD_GUIDE.md](CLOUDFLARE_DASHBOARD_GUIDE.md) for detailed troubleshooting.

## 📱 Browser Support

- ✅ Chrome/Edge (recommended)
- ✅ Firefox
- ✅ Safari
- ✅ Mobile browsers (iOS Safari, Chrome Mobile)

## 📁 Project Structure

```
agm-real-estate-tool/
├── index.html                      # Frontend app
├── worker.js                       # API endpoints
├── wrangler.toml                   # Worker config
├── schema.sql                      # Database schema
├── CLOUDFLARE_DASHBOARD_GUIDE.md   # Deployment guide
├── README.md                       # This file
└── .gitignore                      # Git ignore rules
```

## 🎯 Workflow

```
Developer            GitHub              Cloudflare
    |                  |                      |
    |-- Push changes ->|                      |
    |                  |-- Auto deploy ------>|
    |                  |                      |
    |<----------------- Site live! -----------|
```

Every git push automatically deploys to Cloudflare Pages!

---

**Built for AGM Real Estate Group** | Powered by Cloudflare Edge Network

Questions? See [CLOUDFLARE_DASHBOARD_GUIDE.md](CLOUDFLARE_DASHBOARD_GUIDE.md)
