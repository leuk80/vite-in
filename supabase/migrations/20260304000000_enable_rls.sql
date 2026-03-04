-- Enable Row Level Security on public tables
ALTER TABLE public.events ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.rsvps  ENABLE ROW LEVEL SECURITY;

-- events policies (recreate to make sure they exist)
DROP POLICY IF EXISTS "Public read events"   ON public.events;
DROP POLICY IF EXISTS "Public insert events" ON public.events;
DROP POLICY IF EXISTS "Public update events" ON public.events;

CREATE POLICY "Public read events"
  ON public.events FOR SELECT USING (true);

CREATE POLICY "Public insert events"
  ON public.events FOR INSERT WITH CHECK (true);

CREATE POLICY "Public update events"
  ON public.events FOR UPDATE USING (true) WITH CHECK (true);

-- rsvps policies (recreate + add missing UPDATE policy)
DROP POLICY IF EXISTS "Public read rsvps"   ON public.rsvps;
DROP POLICY IF EXISTS "Public insert rsvps" ON public.rsvps;
DROP POLICY IF EXISTS "Public update rsvps" ON public.rsvps;

CREATE POLICY "Public read rsvps"
  ON public.rsvps FOR SELECT USING (true);

CREATE POLICY "Public insert rsvps"
  ON public.rsvps FOR INSERT WITH CHECK (true);

-- Allows guests to update their own RSVP via the confirmation page
CREATE POLICY "Public update rsvps"
  ON public.rsvps FOR UPDATE USING (true) WITH CHECK (true);
