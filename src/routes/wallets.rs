use axum::{
    Json,
    extract::State,
    http::{StatusCode, HeaderMap},
    response::IntoResponse,
};
use crate::config::Config;
use crate::auth::verify_jwt;
use crate::db::DbStub;

pub async fn get_balances(
    State(config): State<Config>,
    headers: HeaderMap,
) -> impl IntoResponse {
    // Extract Authorization header
    let auth_header = match headers.get("Authorization").and_then(|h| h.to_str().ok()) {
        Some(h) if h.starts_with("Bearer ") => &h[7..],
        _ => return (StatusCode::UNAUTHORIZED, Json(serde_json::json!({ "error": "Missing or malformed Authorization header" }))).into_response()
    };

    // Verify JWT
    let claims = match verify_jwt(auth_header, &config.jwt_secret) {
        Ok(c) => c,
        Err(_) => return (StatusCode::UNAUTHORIZED, Json(serde_json::json!({ "error": "Invalid or expired session token" }))).into_response()
    };

    // Get wallets from Database stub
    let wallets = DbStub::get_user_wallets(&claims.sub);

    // Sum total USD balance
    let total_usd: f64 = wallets.iter()
        .map(|w| w.balance_usd.parse::<f64>().unwrap_or(0.0))
        .sum();

    (
        StatusCode::OK,
        Json(serde_json::json!({
            "total_usd": total_usd,
            "assets": wallets
        })),
    ).into_response()
}
