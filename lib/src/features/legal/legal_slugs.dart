/// Stable slugs the FE asks for from the legal endpoint. MUST match the
/// `slug` column on the backend's `legal_documents` table — the
/// LegalDocumentSeeder seeds these two; add new ones in lockstep on both
/// sides.
abstract class LegalSlugs {
  static const privacyPolicy = 'privacy-policy';
  static const termsOfService = 'terms-of-service';
}
