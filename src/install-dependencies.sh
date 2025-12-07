#!/bin/bash

echo "=================================="
echo "NUPI.ID - Installing Dependencies"
echo "=================================="

# Install Supabase client
echo "📦 Installing @supabase/supabase-js..."
npm install @supabase/supabase-js

echo ""
echo "✅ Dependencies installed successfully!"
echo ""
echo "Next steps:"
echo "1. Copy .env.example to .env"
echo "2. Fill in your Supabase credentials"
echo "3. Run: npm run dev"
echo ""
