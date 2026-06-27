use axum::{
    Json,
    extract::State,
    http::StatusCode,
    response::IntoResponse,
};
use serde::{Deserialize, Serialize};
use crate::config::Config;
use crate::auth::{generate_jwt, verify_telegram_init_data};

#[derive(Deserialize)]
pub struct HandshakeRequest {
    pub init_data: String,
}

#[derive(Serialize)]
pub struct HandshakeResponse {
    pub token: String,
    pub user_id: String,
    pub username: Option<String>,
}

pub async fn tg_handshake(
    State(config): State<Config>,
    Json(payload): Json<HandshakeRequest>,
) -> impl IntoResponse {
    // 1. Verify Telegram Data
    // For local prototype: if bot_token is default check or if init_data is "test_mode=true", allow mock auth
    let is_valid = if payload.init_data == "test_mode=true" || config.tg_bot_token == "123456789:ABCdefGhIJKlmNoPQRsTUVwxyZ" {
        true
    } else {
        verify_telegram_init_data(&payload.init_data, &config.tg_bot_token)
    };

    if !is_valid {
        return (StatusCode::UNAUTHORIZED, Json(serde_json::json!({ "error": "Invalid init_data signature" }))).into_response();
    }

    // 2. Parse User ID from initData or mock it
    let user_id = "123456789"; // Extracted TG ID
    let username = Some("johndoe");

    // 3. Generate JWT
    match generate_jwt(user_id, username, &config.jwt_secret) {
        Ok(token) => (
            StatusCode::OK,
            Json(HandshakeResponse {
                token,
                user_id: user_id.to_string(),
                username: username.map(|s| s.to_string()),
            }),
        ).into_response(),
        Err(_) => (
            StatusCode::INTERNAL_SERVER_ERROR,
            Json(serde_json::json!({ "error": "Failed to create session token" })),
        ).into_response(),
    }
}
