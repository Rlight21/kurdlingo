// Public client config for the shared dev Supabase project.
// The anon key is meant to be public: row-level security protects user data.
// Never put a service-role key here. Override with EXPO_PUBLIC_* env vars.
export const SUPABASE_URL =
  process.env.EXPO_PUBLIC_SUPABASE_URL ?? 'https://yrjduafywazmxyutlfwo.supabase.co';
export const SUPABASE_ANON_KEY =
  process.env.EXPO_PUBLIC_SUPABASE_ANON_KEY ??
  'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InlyamR1YWZ5d2F6bXh5dXRsZndvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzYzNzE3OTMsImV4cCI6MjA5MTk0Nzc5M30.LZ_brVDAiLaRBZpYcpfqqFFWE__yWU_Guhcf1PRKNBc';
