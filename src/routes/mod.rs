use axum::{
    Router,
    routing::{get, post},
};
use crate::config::Config;

mod auth;
mod wallets;

pub fn create_router(config: Config) -> Router {
    Router::new()
        .route("/v1/auth/tg-handshake", post(auth::tg_handshake))
        .route("/v1/wallets/balances", get(wallets::get_balances))
        .with_state(config)
}
