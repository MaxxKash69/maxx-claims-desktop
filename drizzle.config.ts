import { defineConfig } from "drizzle-kit";

// The app now targets Supabase Postgres. DATABASE_URL must be the Session-Pooler
// (IPv4) connection string:
//   postgresql://postgres.<ref>:<PASSWORD>@aws-0-<region>.pooler.supabase.com:5432/postgres
export default defineConfig({
  out: "./migrations",
  schema: "./shared/schema.ts",
  dialect: "postgresql",
  dbCredentials: {
    url: process.env.DATABASE_URL!,
  },
});
