// Cloudflare Worker for AGM Real Estate API
// Handles CRUD operations for properties stored in D1 database

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    const path = url.pathname;

    // CORS headers
    const corsHeaders = {
      'Access-Control-Allow-Origin': '*',
      'Access-Control-Allow-Methods': 'GET, POST, PUT, DELETE, OPTIONS',
      'Access-Control-Allow-Headers': 'Content-Type',
    };

    // Handle CORS preflight
    if (request.method === 'OPTIONS') {
      return new Response(null, { headers: corsHeaders });
    }

    try {
      // Route: GET /properties - Get all properties
      if (path === '/properties' && request.method === 'GET') {
        const { results } = await env.DB.prepare(
          'SELECT * FROM properties ORDER BY created_at DESC'
        ).all();

        return new Response(JSON.stringify(results), {
          headers: { ...corsHeaders, 'Content-Type': 'application/json' }
        });
      }

      // Route: GET /properties/:id - Get single property
      if (path.startsWith('/properties/') && request.method === 'GET') {
        const id = path.split('/')[2];
        
        const { results } = await env.DB.prepare(
          'SELECT * FROM properties WHERE id = ?'
        ).bind(id).all();

        if (results.length === 0) {
          return new Response(JSON.stringify({ error: 'Property not found' }), {
            status: 404,
            headers: { ...corsHeaders, 'Content-Type': 'application/json' }
          });
        }

        return new Response(JSON.stringify(results[0]), {
          headers: { ...corsHeaders, 'Content-Type': 'application/json' }
        });
      }

      // Route: POST /properties - Create new property
      if (path === '/properties' && request.method === 'POST') {
        const data = await request.json();

        const result = await env.DB.prepare(
          `INSERT INTO properties 
          (name, address, category, lat, lng, date, sqft, price, description, fullDescription, image, notes) 
          VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`
        ).bind(
          data.name,
          data.address,
          data.category,
          data.lat,
          data.lng,
          data.date || null,
          data.sqft || null,
          data.price || null,
          data.description || null,
          data.fullDescription || null,
          data.image || null,
          data.notes || null
        ).run();

        return new Response(JSON.stringify({ 
          id: result.meta.last_row_id,
          message: 'Property created successfully' 
        }), {
          status: 201,
          headers: { ...corsHeaders, 'Content-Type': 'application/json' }
        });
      }

      // Route: PUT /properties/:id - Update property
      if (path.startsWith('/properties/') && request.method === 'PUT') {
        const id = path.split('/')[2];
        const data = await request.json();

        await env.DB.prepare(
          `UPDATE properties SET 
          name = ?, address = ?, category = ?, lat = ?, lng = ?, 
          date = ?, sqft = ?, price = ?, description = ?, 
          fullDescription = ?, image = ?, notes = ?, 
          updated_at = CURRENT_TIMESTAMP
          WHERE id = ?`
        ).bind(
          data.name,
          data.address,
          data.category,
          data.lat,
          data.lng,
          data.date || null,
          data.sqft || null,
          data.price || null,
          data.description || null,
          data.fullDescription || null,
          data.image || null,
          data.notes || null,
          id
        ).run();

        return new Response(JSON.stringify({ 
          message: 'Property updated successfully' 
        }), {
          headers: { ...corsHeaders, 'Content-Type': 'application/json' }
        });
      }

      // Route: DELETE /properties/:id - Delete property
      if (path.startsWith('/properties/') && request.method === 'DELETE') {
        const id = path.split('/')[2];

        await env.DB.prepare(
          'DELETE FROM properties WHERE id = ?'
        ).bind(id).run();

        return new Response(JSON.stringify({ 
          message: 'Property deleted successfully' 
        }), {
          headers: { ...corsHeaders, 'Content-Type': 'application/json' }
        });
      }

      // 404 - Route not found
      return new Response(JSON.stringify({ error: 'Not found' }), {
        status: 404,
        headers: { ...corsHeaders, 'Content-Type': 'application/json' }
      });

    } catch (error) {
      return new Response(JSON.stringify({ 
        error: 'Internal server error',
        message: error.message 
      }), {
        status: 500,
        headers: { ...corsHeaders, 'Content-Type': 'application/json' }
      });
    }
  }
};
