-- ============================================
-- DISTRIBUTOR LOGIN VALIDATION FUNCTION
-- Date: December 7, 2025
-- Purpose: Validate distributor login attempts
-- ============================================

-- Drop existing function if exists
DROP FUNCTION IF EXISTS validate_distributor_login(TEXT);

-- Create validation function
CREATE OR REPLACE FUNCTION validate_distributor_login(user_email TEXT)
RETURNS TABLE(
  is_valid BOOLEAN,
  user_id UUID,
  name TEXT,
  company_name TEXT,
  verified BOOLEAN,
  error_message TEXT
) AS $$
DECLARE
  v_profile RECORD;
  v_distributor RECORD;
BEGIN
  -- Step 1: Check if user exists in profiles
  SELECT p.id, p.name, p.business_name, p.business_type
  INTO v_profile
  FROM public.profiles p
  INNER JOIN auth.users u ON u.id = p.id
  WHERE u.email = user_email
  LIMIT 1;

  -- If profile not found
  IF v_profile IS NULL THEN
    RETURN QUERY SELECT 
      FALSE,
      NULL::UUID,
      NULL::TEXT,
      NULL::TEXT,
      FALSE,
      'Akun tidak ditemukan'::TEXT;
    RETURN;
  END IF;

  -- Step 2: Check if user is a distributor
  IF v_profile.business_type != 'distributor' THEN
    RETURN QUERY SELECT 
      FALSE,
      NULL::UUID,
      NULL::TEXT,
      NULL::TEXT,
      FALSE,
      'Akun ini bukan akun distributor. Silakan login di portal UMKM.'::TEXT;
    RETURN;
  END IF;

  -- Step 3: Get distributor info (optional - may not exist yet)
  SELECT 
    is_verified,
    is_active
  INTO v_distributor
  FROM public.distributor_info
  WHERE user_id = v_profile.id
  LIMIT 1;

  -- Step 4: Return success with distributor data
  RETURN QUERY SELECT 
    TRUE,
    v_profile.id,
    v_profile.name,
    v_profile.business_name,
    COALESCE(v_distributor.is_verified, FALSE),
    NULL::TEXT;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Grant execute permissions
GRANT EXECUTE ON FUNCTION validate_distributor_login(TEXT) TO authenticated;
GRANT EXECUTE ON FUNCTION validate_distributor_login(TEXT) TO anon;

COMMENT ON FUNCTION validate_distributor_login(TEXT) IS 'Validates distributor login and returns distributor profile info';

-- ============================================
-- AUTO-CREATE DISTRIBUTOR_INFO TRIGGER
-- Date: December 7, 2025
-- Purpose: Auto-create distributor_info when profile is created with business_type='distributor'
-- ============================================

-- Drop existing function if exists
DROP FUNCTION IF EXISTS auto_create_distributor_info() CASCADE;

-- Create trigger function
CREATE OR REPLACE FUNCTION auto_create_distributor_info()
RETURNS TRIGGER AS $$
BEGIN
  -- Only create distributor_info if business_type is 'distributor'
  IF NEW.business_type = 'distributor' THEN
    -- Insert distributor_info with default values
    INSERT INTO public.distributor_info (
      user_id,
      warehouse_city,
      minimum_order_value_idr,
      is_verified,
      is_active,
      is_accepting_orders
    ) VALUES (
      NEW.id,
      'Jakarta',
      100000,
      FALSE,
      TRUE,
      TRUE
    )
    ON CONFLICT (user_id) DO NOTHING;
    
    RAISE NOTICE 'Auto-created distributor_info for user %', NEW.id;
  END IF;
  
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Drop existing trigger if exists
DROP TRIGGER IF EXISTS trigger_auto_create_distributor_info ON public.profiles;

-- Create trigger
CREATE TRIGGER trigger_auto_create_distributor_info
  AFTER INSERT ON public.profiles
  FOR EACH ROW
  EXECUTE FUNCTION auto_create_distributor_info();

COMMENT ON FUNCTION auto_create_distributor_info() IS 'Auto-creates distributor_info when a distributor profile is created';

-- ============================================
-- RLS POLICIES FOR DISTRIBUTOR_INFO
-- Date: December 7, 2025
-- Purpose: Ensure distributors can access their own info
-- ============================================

-- Enable RLS if not already enabled
ALTER TABLE public.distributor_info ENABLE ROW LEVEL SECURITY;

-- Drop existing policies if they exist
DROP POLICY IF EXISTS "Distributors can view own info" ON public.distributor_info;
DROP POLICY IF EXISTS "Distributors can update own info" ON public.distributor_info;
DROP POLICY IF EXISTS "Distributors can insert own info" ON public.distributor_info;
DROP POLICY IF EXISTS "Public can view active distributors" ON public.distributor_info;

-- Policy: Distributors can view their own info
CREATE POLICY "Distributors can view own info"
  ON public.distributor_info
  FOR SELECT
  USING (auth.uid() = user_id);

-- Policy: Distributors can update their own info
CREATE POLICY "Distributors can update own info"
  ON public.distributor_info
  FOR UPDATE
  USING (auth.uid() = user_id);

-- Policy: Distributors can insert their own info (for fallback creation)
CREATE POLICY "Distributors can insert own info"
  ON public.distributor_info
  FOR INSERT
  WITH CHECK (auth.uid() = user_id);

-- Policy: Authenticated users can view active distributors (for UMKM to browse)
CREATE POLICY "Authenticated users can view active distributors"
  ON public.distributor_info
  FOR SELECT
  USING (
    auth.role() = 'authenticated' 
    AND is_active = TRUE 
    AND is_accepting_orders = TRUE
    AND deleted_at IS NULL
  );

COMMENT ON POLICY "Distributors can view own info" ON public.distributor_info IS 'Allows distributors to view their own info';
COMMENT ON POLICY "Distributors can update own info" ON public.distributor_info IS 'Allows distributors to update their own info';
COMMENT ON POLICY "Distributors can insert own info" ON public.distributor_info IS 'Allows distributors to insert their own info';
COMMENT ON POLICY "Authenticated users can view active distributors" ON public.distributor_info IS 'Allows UMKM to browse active distributors';