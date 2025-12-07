import { createClient } from '@supabase/supabase-js';
import { projectId, publicAnonKey } from './info';

const supabaseUrl = `https://${projectId}.supabase.co`;

// Validate Supabase configuration
if (!projectId || !publicAnonKey) {
  console.error('[SUPABASE] Missing configuration:', { projectId, publicAnonKey: publicAnonKey ? 'exists' : 'missing' });
  throw new Error('Supabase configuration is missing. Please check your environment variables.');
}

console.log('[SUPABASE] Initializing with URL:', supabaseUrl);

export const supabase = createClient(supabaseUrl, publicAnonKey, {
  auth: {
    persistSession: true,
    autoRefreshToken: true,
    detectSessionInUrl: true,
  },
});

// Validate client was created
if (!supabase) {
  console.error('[SUPABASE] Failed to create client');
  throw new Error('Failed to create Supabase client');
}

console.log('[SUPABASE] Client initialized successfully');