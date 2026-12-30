// Client-side Stripe configuration passed via --dart-define (never commit real keys).
// WARNING: Embedding a Stripe secret key in a client app exposes it to reverse engineering.
// Use test keys (sk_test_...) only for serverless development/testing; move PaymentIntent
// creation back to a server before shipping live payments (sk_live_...).
const stripePublishableKey = String.fromEnvironment('STRIPE_PUBLISHABLE_KEY');
const stripeSecretKey = String.fromEnvironment('STRIPE_SECRET_KEY');
