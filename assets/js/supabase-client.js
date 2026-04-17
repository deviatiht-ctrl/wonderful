/* Supabase Client - Greater Works Academy v2.0 */
// ESM import for browser modules

const SUPABASE_URL = 'https://xmxuyrlxcsyccdvjyojv.supabase.co' // REMPLACE PAR TES VRAIES CREDENTIALS SUPABASE
const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InhteHV5cmx4Y3N5Y2Nkdmp5b2p2Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzYxNjc4NDgsImV4cCI6MjA5MTc0Mzg0OH0.0cWODyNpMyMRwHoMbFMssoUTjT0VEbi7LrmQTtAhESY' // REMPLACE PAR TA ANON PUBLIC KEY

export { SUPABASE_URL, SUPABASE_ANON_KEY }

export const supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY)

console.log('Supabase client initialized:', SUPABASE_URL)
