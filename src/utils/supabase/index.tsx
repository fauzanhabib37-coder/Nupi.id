export { supabase } from './client';
export { projectId, publicAnonKey } from './info';

// Validate supabase is exported correctly
import { supabase as _supabase } from './client';
if (!_supabase) {
  console.error('[SUPABASE INDEX] supabase client is undefined after import!');
} else {
  console.log('[SUPABASE INDEX] supabase client exported successfully');
}

// Profile type definition
export interface Profile {
  id: string;
  name: string;
  email?: string;
  phone?: string;
  business_name: string;
  business_type: string;
  role?: 'umkm' | 'distributor';
  created_at?: string;
}

// Get user profile from database
export async function getProfile(userId: string): Promise<Profile | null> {
  try {
    const { supabase } = await import('./client');
    
    if (!supabase) {
      console.error('[PROFILE] supabase client is undefined in getProfile');
      return null;
    }
    
    const { data, error } = await supabase
      .from('profiles')
      .select('*')
      .eq('id', userId)
      .single();

    if (error) {
      console.error('[PROFILE] Error fetching profile:', error);
      return null;
    }

    return data as Profile;
  } catch (error) {
    console.error('[PROFILE] Error:', error);
    return null;
  }
}