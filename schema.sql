-- D1 Database Schema for AGM Real Estate Properties

CREATE TABLE IF NOT EXISTS properties (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  address TEXT NOT NULL,
  category TEXT NOT NULL,
  lat REAL NOT NULL,
  lng REAL NOT NULL,
  date TEXT,
  sqft TEXT,
  price TEXT,
  description TEXT,
  fullDescription TEXT,
  image TEXT,
  notes TEXT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Create index on category for faster filtering
CREATE INDEX IF NOT EXISTS idx_category ON properties(category);

-- Create index on coordinates for spatial queries
CREATE INDEX IF NOT EXISTS idx_coordinates ON properties(lat, lng);

-- Insert sample data (optional - remove if you don't want demo data)
INSERT INTO properties (name, address, category, lat, lng, date, sqft, price, description, fullDescription, image, notes) VALUES
('Kirkland Avenue Building', '106 Kirkland Ave, Kirkland, WA 98033', 'acquisition', 47.675636, -122.205956, 'January 15, 2026', '12,500', '$4.2M', 
'Strategic acquisition in the heart of Downtown Kirkland. Mixed-use property with ground floor retail and upper floor office space.',
'This strategic acquisition represents AGM''s continued commitment to expanding our Downtown Kirkland presence. The mixed-use property features premium ground floor retail space with excellent street visibility, complemented by modern upper floor office suites.

The building''s prime location on Kirkland Avenue positions it at the center of the city''s vibrant commercial district, with high foot traffic and proximity to the waterfront. Recent infrastructure improvements to the surrounding area have further enhanced the property''s value proposition.',
'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=1200&h=800&fit=crop',
'Potential for future development or renovation. Currently evaluating tenant mix optimization strategies.');

INSERT INTO properties (name, address, category, lat, lng, date, sqft, price, description, fullDescription, image, notes) VALUES
('Lake Street Development', '110 Lake St, Kirkland, WA 98033', 'portfolio', 47.675747, -122.206171, 'January 10, 2026', '28,000', '$12.5M',
'New mixed-use development breaking ground Q2 2026. Will feature 45 residential units above 8,000 SF of retail space.',
'The Lake Street Development represents AGM''s flagship mixed-use project in Downtown Kirkland. Breaking ground in Q2 2026, this ambitious development will transform a key parcel into a vibrant live-work-play destination.

The project includes 45 thoughtfully designed residential units ranging from studios to two-bedroom apartments, all featuring modern finishes and many with lake views. The ground floor will house approximately 8,000 square feet of curated retail space, anchored by local businesses that complement the neighborhood character.

Sustainability features include EV charging stations, energy-efficient systems, and a rooftop amenity deck with native plantings.',
'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=1200&h=800&fit=crop',
'Permits approved. Construction timeline: 18 months. Pre-leasing begins Q4 2026.');

INSERT INTO properties (name, address, category, lat, lng, date, sqft, price, description, fullDescription, image, notes) VALUES
('Lake Street South Office', '115 Lake St S, Kirkland, WA 98033', 'lease', 47.674983, -122.206529, 'January 8, 2026', '6,200', '$38/SF',
'Full building lease signed with tech startup. 5-year term with expansion options. Premium waterfront location.',
'AGM has successfully executed a full building lease with a promising technology startup, demonstrating continued strong demand for premium office space in Downtown Kirkland''s waterfront district.

The 5-year lease agreement includes tenant improvement allowances and expansion options that align with the company''s projected growth trajectory. The property''s waterfront location and modern amenities were key factors in the tenant''s decision.

This transaction reflects the ongoing strength of Kirkland''s commercial real estate market and its appeal to technology companies seeking quality space outside of Seattle''s urban core.',
'https://images.unsplash.com/photo-1497366216548-37526070297c?w=1200&h=800&fit=crop',
'Tenant buildout commencing February 2026. Occupancy expected April 2026.');

INSERT INTO properties (name, address, category, lat, lng, date, sqft, price, description, fullDescription, image, notes) VALUES
('123 Lake Street', '123 Lake St S, Kirkland, WA 98033', 'portfolio', 47.6746309, -122.2067034, 'Acquired 2005', '10,454', '$4,835,800',
'Acquired in 2005, AGM added this to their portfolio and has successfully renovated the commercial and apartment space.',
'123 Lake Street stands as one of AGM''s longest-held assets in the Downtown Kirkland portfolio, acquired in 2005 during the early stages of the area''s commercial renaissance.

Over nearly two decades of ownership, AGM has invested significantly in property improvements, including comprehensive renovations to both the commercial ground floor and upper-level apartment units. These strategic upgrades have maintained the building''s competitive position while preserving its character.

The property has consistently delivered stable returns while appreciating substantially in value, exemplifying AGM''s patient, long-term approach to real estate investment.',
'https://images.unsplash.com/photo-1460317442991-0ec209397118?w=1200&h=800&fit=crop',
'Long-term hold strategy. Recent HVAC upgrades completed. 95% occupancy maintained over past 5 years.');

INSERT INTO properties (name, address, category, lat, lng, date, sqft, price, description, fullDescription, image, notes) VALUES
('903 Building', '903 5th Ave, Kirkland, WA 98033', 'disposition', 47.67839, -122.1923519, 'Full Cycle Complete', '10,856', '$3,789,700',
'Successfully completed full investment cycle: acquired, leased to stabilization, and sold at optimal market timing.',
'The 903 Building represents a textbook example of AGM''s value-add investment strategy executed to perfection. This property was identified as an underperforming asset with significant upside potential.

Following acquisition, AGM implemented a comprehensive repositioning strategy that included cosmetic improvements, operational efficiencies, and an aggressive leasing campaign. Within 24 months, the property achieved stabilized occupancy with quality tenants on favorable terms.

Recognizing optimal market conditions, AGM successfully disposed of the asset, generating exceptional returns for investors and freeing capital for redeployment into new opportunities.',
'https://images.unsplash.com/photo-1554469384-e58fac16e23a?w=1200&h=800&fit=crop',
'IRR: 22.4%. Hold period: 3.5 years. Buyer: Regional REIT.');
