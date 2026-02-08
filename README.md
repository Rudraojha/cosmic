# Cosmic Watch - NEO Tracker & Risk Analyzer

## Project Overview
- **Name**: Cosmic Watch
- **Goal**: Real-time monitoring and risk analysis of Near-Earth Objects (NEOs)
- **Features**: 
  - User authentication and personalized dashboards
  - Live NEO data from NASA API
  - Risk assessment engine with scoring system
  - Asteroid watch list and tracking
  - Alert notifications for close approaches
  - Visual risk distribution charts

## URLs
- **Production**: https://cosmic-watch.pages.dev (after deployment)
- **Local Development**: http://localhost:3000
- **GitHub**: https://github.com/[username]/cosmic-watch

## Data Architecture
- **Data Models**: 
  - Users (authentication & profiles)
  - Watched Asteroids (user tracking)
  - Alert Settings (notification preferences)
  - Notifications (alert history)
- **Storage Services**: 
  - Cloudflare D1 (SQLite database for relational data)
  - Cloudflare KV (session & cache storage)
- **External APIs**:
  - NASA NeoWs API (Near Earth Object Web Service)
- **Data Flow**: 
  - NASA API → Backend processing → Risk calculation → Database storage → Frontend display

## Currently Completed Features ✅
1. **Authentication System**
   - User registration with email/username
   - Secure login with JWT tokens
   - Session management

2. **NEO Data Integration**
   - Real-time fetch from NASA NeoWs API
   - 7-day asteroid feed
   - Individual asteroid details

3. **Risk Analysis Engine**
   - Multi-factor risk scoring
   - Hazard level classification (HIGH/MEDIUM/LOW)
   - Size, distance, and velocity analysis

4. **User Dashboard**
   - Statistics cards (total NEOs, hazardous count, watched, alerts)
   - Risk distribution chart (Chart.js)
   - Sortable asteroids table with real-time data

5. **Watch List Feature**
   - Add/remove asteroids to personal watch list
   - Persistent storage in database
   - Visual indicators in UI

6. **Database Schema**
   - Full D1 database structure
   - User management tables
   - Relationship tracking

## API Endpoints

### Authentication
- `POST /api/auth/register` - Create new user account
- `POST /api/auth/login` - User login

### NEO Data
- `GET /api/neo/feed` - Get 7-day NEO feed with risk scores
- `GET /api/neo/:id` - Get specific asteroid details

### User Features
- `GET /api/watched` - Get user's watched asteroids (auth required)
- `POST /api/watched` - Add asteroid to watch list (auth required)
- `DELETE /api/watched/:id` - Remove from watch list (auth required)

### Alerts
- `GET /api/alerts/settings` - Get user alert settings (auth required)
- `PUT /api/alerts/settings` - Update alert settings (auth required)
- `GET /api/notifications` - Get user notifications (auth required)
- `PUT /api/notifications/:id/read` - Mark notification as read (auth required)

## Features Not Yet Implemented 🚧
1. **3D Visualization** - Interactive 3D orbit view with Three.js
2. **Real-time Chat** - Community discussion threads
3. **Email Notifications** - Automated email alerts for close approaches
4. **Advanced Filtering** - Filter asteroids by custom criteria
5. **Historical Data** - Past asteroid approach analysis
6. **Mobile App** - Progressive Web App features
7. **Export Data** - Download tracked asteroids as CSV/JSON

## Recommended Next Steps 📋
1. **Set up Cloudflare environment**:
   ```bash
   # Create D1 database
   npm run db:create
   # Apply migrations
   npm run db:migrate:local
   # Seed test data
   npm run db:seed
   ```

2. **Configure API Keys**:
   - Get NASA API key from https://api.nasa.gov
   - Store in `.dev.vars` for local development
   - Add as Cloudflare secret for production

3. **Implement 3D Visualization**:
   - Add Three.js or Babylon.js
   - Create orbital trajectory visualization
   - Show real-time asteroid positions

4. **Add Real-time Features**:
   - WebSocket support for live updates
   - Push notifications for alerts
   - Live chat functionality

5. **Enhance Security**:
   - Implement proper bcrypt password hashing
   - Add rate limiting
   - Implement CSRF protection

## User Guide

### Getting Started
1. **Register**: Create an account with email and password
2. **Login**: Access your personal dashboard
3. **Browse NEOs**: View all near-Earth objects for the next 7 days
4. **Track Asteroids**: Click the eye icon to add to your watch list
5. **View Risk Levels**: Check color-coded risk indicators
6. **Set Alerts**: Configure notification preferences in settings

### Risk Level Interpretation
- **HIGH (Red)**: Potentially hazardous, large size, close approach
- **MEDIUM (Yellow)**: Moderate risk, requires monitoring
- **LOW (Green)**: Minimal risk, standard tracking

### Test Credentials
- **Admin**: admin@cosmicwatch.com / admin123
- **User 1**: john@example.com / password123
- **User 2**: jane@example.com / password123

## Development

### Local Setup
```bash
# Install dependencies
npm install

# Build project
npm run build

# Start development server
pm2 start ecosystem.config.cjs

# View logs
pm2 logs cosmic-watch --nostream

# Test endpoint
curl http://localhost:3000
```

### Database Management
```bash
# Apply migrations locally
npm run db:migrate:local

# Reset database
npm run db:reset

# Execute SQL locally
npm run db:console:local
```

## Deployment
- **Platform**: Cloudflare Pages
- **Status**: ⏳ Ready for deployment
- **Tech Stack**: Hono + TypeScript + TailwindCSS + Chart.js
- **Database**: Cloudflare D1 (SQLite)
- **Cache**: Cloudflare KV
- **Last Updated**: 2024

## Security Notes
- JWT tokens expire after 24 hours
- Passwords are hashed (upgrade to bcrypt recommended)
- API rate limiting should be implemented
- CORS is configured for API endpoints
- Environment variables used for secrets

## Performance Optimizations
- NEO data cached in KV for 1 hour
- Lazy loading for large datasets
- Efficient database indexing
- Edge deployment for global low latency

## Contributing
1. Fork the repository
2. Create feature branch
3. Implement changes with tests
4. Submit pull request

## License
MIT License - Educational Project