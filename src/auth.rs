use hmac::{Hmac, Mac};
use sha2::Sha256;
use jsonwebtoken::{encode, decode, Header, EncodingKey, DecodingKey, Validation};
use serde::{Serialize, Deserialize};
use std::time::{SystemTime, UNIX_EPOCH};

type HmacSha256 = Hmac<Sha256>;

#[derive(Debug, Serialize, Deserialize)]
pub struct Claims {
    pub sub: String, // Telegram user ID or alias
    pub username: Option<String>,
    pub exp: usize,
}

pub fn generate_jwt(user_id: &str, username: Option<&str>, secret: &str) -> Result<String, jsonwebtoken::errors::Error> {
    let expiration = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .unwrap()
        .as_secs() as usize + 24 * 3600; // 1 day validity

    let claims = Claims {
        sub: user_id.to_string(),
        username: username.map(|s| s.to_string()),
        exp: expiration,
    };

    encode(&Header::default(), &claims, &EncodingKey::from_secret(secret.as_bytes()))
}

pub fn verify_jwt(token: &str, secret: &str) -> Result<Claims, jsonwebtoken::errors::Error> {
    let token_data = decode::<Claims>(
        token,
        &DecodingKey::from_secret(secret.as_bytes()),
        &Validation::default(),
    )?;
    Ok(token_data.claims)
}

/// Verifies Telegram Mini App initData against bot token
pub fn verify_telegram_init_data(init_data: &str, bot_token: &str) -> bool {
    let mut params = Vec::new();
    let mut received_hash = String::new();

    for pair in init_data.split('&') {
        let mut parts = pair.splitn(2, '=');
        if let (Some(key), Some(value)) = (parts.next(), parts.next()) {
            if key == "hash" {
                received_hash = value.to_string();
            } else {
                params.push(format!("{}={}", key, value));
            }
        }
    }

    if received_hash.is_empty() {
        return false;
    }

    params.sort();
    let data_check_string = params.join("\n");

    // 1. Secret key = HMAC-SHA256("WebAppData", bot_token)
    let mut mac = HmacSha256::new_from_slice(b"WebAppData").unwrap();
    mac.update(bot_token.as_bytes());
    let secret_key = mac.finalize().into_bytes();

    // 2. Computed hash = HMAC-SHA256(secret_key, data_check_string)
    let mut mac2 = HmacSha256::new_from_slice(&secret_key).unwrap();
    mac2.update(data_check_string.as_bytes());
    let computed_hash = hex::encode(mac2.finalize().into_bytes());

    computed_hash == received_hash
}
