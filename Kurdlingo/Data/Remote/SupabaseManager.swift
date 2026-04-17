import Foundation
import Supabase

final class SupabaseManager {
    static let shared = SupabaseManager()

    let client: SupabaseClient

    private init() {
        client = SupabaseClient(
            supabaseURL: URL(string: "https://yrjduafywazmxyutlfwo.supabase.co")!,
            supabaseKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InlyamR1YWZ5d2F6bXh5dXRsZndvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzYzNzE3OTMsImV4cCI6MjA5MTk0Nzc5M30.LZ_brVDAiLaRBZpYcpfqqFFWE__yWU_Guhcf1PRKNBc"
        )
    }
}
