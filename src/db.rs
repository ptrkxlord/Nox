use serde::{Serialize, Deserialize};

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct User {
    pub id: String,
    pub telegram_username: Option<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct Wallet {
    pub chain: String,
    pub address: String,
    pub symbol: String,
    pub balance: String,
    pub balance_usd: String,
}

// In the prototype we stub the DB queries.
pub struct DbStub;

impl DbStub {
    pub fn get_user_wallets(_user_id: &str) -> Vec<Wallet> {
        vec![
            Wallet {
                chain: "ethereum".to_string(),
                address: "0x71C7656EC7ab88b098defB751B7401B5f6d8976F".to_string(),
                symbol: "ETH".to_string(),
                balance: "1.4500".to_string(),
                balance_usd: "4850.20".to_string(),
            },
            Wallet {
                chain: "ton".to_string(),
                address: "EQCD39VS5jcptHL8vMjEXCcBIQAym7mURW1A0veES160_1RY".to_string(),
                symbol: "TON".to_string(),
                balance: "120.50".to_string(),
                balance_usd: "852.12".to_string(),
            },
            Wallet {
                chain: "solana".to_string(),
                address: "HN7cABviJ3D463D5638abfC3829ab382a9382W32b123".to_string(),
                symbol: "SOL".to_string(),
                balance: "14.20".to_string(),
                balance_usd: "2130.00".to_string(),
            }
        ]
    }
}
