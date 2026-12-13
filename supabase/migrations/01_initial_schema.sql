-- =============================================================================
-- 1. Create PROFILES Table
-- =============================================================================
CREATE TABLE IF NOT EXISTS public.profiles (
  id UUID REFERENCES auth.users(id) ON DELETE CASCADE PRIMARY KEY,
  username TEXT UNIQUE NOT NULL,
  bio TEXT DEFAULT 'Pushing limits every day',
  avatar_url TEXT,
  points INT4 DEFAULT 0,
  streak_days INT4 DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable Row Level Security (RLS) on PROFILES
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;

-- Profiles RLS Security Policies
CREATE POLICY "Public profiles are viewable by everyone."
  ON public.profiles FOR SELECT
  USING (true);

CREATE POLICY "Users can insert their own profile."
  ON public.profiles FOR INSERT
  WITH CHECK (auth.uid() = id);

CREATE POLICY "Users can update their own profile."
  ON public.profiles FOR UPDATE
  USING (auth.uid() = id);


-- =============================================================================
-- 2. Create POSTS Table
-- =============================================================================
CREATE TABLE IF NOT EXISTS public.posts (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES public.profiles(id) ON DELETE CASCADE NOT NULL,
  title TEXT NOT NULL,
  subtitle TEXT NOT NULL,
  stats TEXT NOT NULL,
  image_url TEXT,
  likes INT4 DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable Row Level Security (RLS) on POSTS
ALTER TABLE public.posts ENABLE ROW LEVEL SECURITY;

-- Posts RLS Security Policies
CREATE POLICY "Posts are viewable by everyone."
  ON public.posts FOR SELECT
  USING (true);

CREATE POLICY "Authenticated users can create posts."
  ON public.posts FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own posts."
  ON public.posts FOR UPDATE
  USING (auth.uid() = user_id);

CREATE POLICY "Users can delete their own posts."
  ON public.posts FOR DELETE
  USING (auth.uid() = user_id);


-- =============================================================================
-- 3. Create WORKOUTS Table
-- =============================================================================
CREATE TABLE IF NOT EXISTS public.workouts (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES public.profiles(id) ON DELETE CASCADE NOT NULL,
  activity_type TEXT NOT NULL,
  duration_mins INT4 NOT NULL,
  calories_burned INT4 NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable Row Level Security (RLS) on WORKOUTS
ALTER TABLE public.workouts ENABLE ROW LEVEL SECURITY;

-- Workouts RLS Security Policies
CREATE POLICY "Users can view their own workouts."
  ON public.workouts FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own workouts."
  ON public.workouts FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete their own workouts."
  ON public.workouts FOR DELETE
  USING (auth.uid() = user_id);
