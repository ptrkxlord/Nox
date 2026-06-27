import Foundation

class NetworkClient {
    static let shared = NetworkClient()
    private let baseURL = "http://localhost:8080/v1"
    
    private init() {}
    
    /// Requests Handshake API and saves temporary Session JWT
    func executeHandshake(initData: String) async -> String? {
        guard let url = URL(string: "\(baseURL)/auth/tg-handshake") else { return nil }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let payload = ["init_data": initData]
        guard let jsonData = try? JSONSerialization.data(withJSONObject: payload) else { return nil }
        request.httpBody = jsonData
        
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else { return nil }
            
            if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
               let token = json["token"] as? String {
                UserDefaults.standard.set(token, forKey: "nox.session.jwt")
                return token
            }
        } catch {
            print("Handshake Pipeline failed: \(error)")
        }
        return nil
    }
    
    /// Fetches balance aggregation from database
    func getBalances() async -> [String: Any]? {
        guard let token = UserDefaults.standard.string(forKey: "nox.session.jwt"),
              let url = URL(string: "\(baseURL)/wallets/balances") else { return nil }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else { return nil }
            return try? JSONSerialization.jsonObject(with: data) as? [String: Any]
        } catch {
            print("Failed to sync balances: \(error)")
        }
        return nil
    }
}
