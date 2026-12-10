
-- Bookin: Initial profiles and authentication migration

-- Create user profiles table
CREATE TABLE IF NOT EXISTS public.profiles (
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    account_type TEXT NOT NULL DEFAULT 'customer'
        CHECK (account_type IN ('customer', 'provider')),
    display_name TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Enable Row Level Security
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;

-- Allow authenticated users to read their own profile only
DROP POLICY IF EXISTS "Users can read their own profile"
ON public.profiles;

CREATE POLICY "Users can read their own profile"
ON public.profiles
FOR SELECT
TO authenticated
USING (auth.uid() = id);

-- Grant read access to authenticated users
GRANT SELECT ON TABLE public.profiles TO authenticated;

-- Create profile automatically after registration
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
    requested_type TEXT;
BEGIN
    requested_type := COALESCE(
        NEW.raw_user_meta_data ->> 'account_type',
        'customer'
    );

    IF requested_type NOT IN ('customer', 'provider') THEN
        requested_type := 'customer';
    END IF;

    INSERT INTO public.profiles (
        id,
        account_type,
        display_name
    )
    VALUES (
        NEW.id,
        requested_type,
        NULLIF(NEW.raw_user_meta_data ->> 'display_name', '')
    );

    RETURN NEW;
END;
$$;

-- Create authentication trigger
DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;

CREATE TRIGGER on_auth_user_created
AFTER INSERT ON auth.users
FOR EACH ROW
EXECUTE FUNCTION public.handle_new_user();
