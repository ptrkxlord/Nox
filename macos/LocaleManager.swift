import Foundation

class LocaleManager {
    static let shared = LocaleManager()
    
    private var isRussian: Bool {
        let locale = Locale.current
        let code = locale.language.languageCode?.identifier ?? "en"
        return code.lowercased() == "ru"
    }
    
    private init() {}
    
    func translate(_ key: String) -> String {
        let ruDict = [
            "DASHBOARD": "ПАНЕЛЬ УПРАВЛЕНИЯ",
            "EXCHANGE": "БИРЖА",
            "DEX SWAP": "DEX ОБМЕН",
            "P2P DESK": "P2P ПЛОЩАДКА",
            "P2P BANKING": "ДЕПОЗИТ / ВЫВОД",
            "ADDRESS BOOK": "АДРЕСНАЯ КНИГА",
            "HISTORY": "ИСТОРИЯ",
            "TOTAL BALANCE": "ОБЩИЙ БАЛАНС",
            "PORTFOLIO VALUATION": "ОЦЕНКА ПОРТФЕЛЯ",
            "LIVE FEED (24H)": "КУРСЫ ВАЛЮТ (24Ч)",
            "SECURE PIPELINE": "ЗАЩИЩЕННЫЙ КАНАЛ",
            "ACTIVE NETWORKS": "АКТИВНЫЕ СЕТИ",
            "DEPOSIT": "ПОПОЛНИТЬ",
            "WITHDRAW": "ВЫВЕСТИ",
            "FROM": "ОТДАЕТЕ",
            "TO (ESTIMATED)": "ПОЛУЧАЕТЕ (ОЦЕНКА)",
            "ROUTING FEE": "КОМИССИЯ МАРШРУТИЗАЦИИ",
            "ESTIMATED SLIPPAGE": "ОЖИДАЕМОЕ ПРОСКАЛЬЗЫВАНИЕ",
            "EXECUTE SWAP CONTRACT": "ВЫПОЛНИТЬ КОНТРАКТ ОБМЕНА",
            "P2P TRANSACTION DESK": "ЛОКАЛЬНЫЙ P2P СТОЛ",
            "BUY LIST": "КУПИТЬ",
            "SELL LIST": "ПРОДАТЬ",
            "LOCK BUY": "БЛОК. ПОКУПКУ",
            "LOCK SELL": "БЛОК. ПРОДАЖУ",
            "MUTUAL ESCROW: ENABLED. BOTH DEPOSIT CHANNELS OPERATE VIA LOCAL CRITICAL SECTION SIGNATURES.": "СОВМЕСТНЫЙ ЭСКРОУ: АКТИВЕН. ОБА КАНАЛА ДЕПОЗИТОВ РАБОТАЮТ ЧЕРЕЗ ЛОКАЛЬНЫЕ СИГНАТУРЫ.",
            "SECURE CONTACTS LEDGER": "КНИГА ДОВЕРЕННЫХ АДРЕСОВ",
            "ADD NEW TRUSTED RECEIVER": "ДОБАВИТЬ ДОВЕРЕННЫЙ АДРЕС",
            "ALIAS (e.g. Ledger)": "ПСЕВДОНИМ (напр. Холодный)",
            "BLOCKCHAIN ADDRESS": "АДРЕС В БЛОКЧЕЙНЕ",
            "LOCK CONTACT ENTRY": "ЗАБЛОКИРОВАТЬ ЗАПИСЬ",
            "CREATE P2P ADVERTISMENT": "СОЗДАТЬ ОБЪЯВЛЕНИЕ P2P",
            "MINIMUM BALANCE REQUIREMENT": "ЛИМИТ МИНИМАЛЬНОГО БАЛАНСА",
            "GATEWAY SYSTEM": "ПЛАТЕЖНЫЙ ШЛЮЗ",
            "AD TITLE": "ЗАГОЛОВОК ОБЪЯВЛЕНИЯ",
            "DESCRIPTION": "ПОДРОБНОЕ ОПИСАНИЕ ОФЕРА",
            "PUBLISH P2P OFFER": "ОПУБЛИКОВАТЬ P2P ОБЪЯВЛЕНИЕ"
        ]
        
        let enDict = [
            "DASHBOARD": "DASHBOARD",
            "EXCHANGE": "EXCHANGE",
            "DEX SWAP": "DEX SWAP",
            "P2P DESK": "P2P DESK",
            "P2P BANKING": "P2P BANKING",
            "ADDRESS BOOK": "ADDRESS BOOK",
            "HISTORY": "HISTORY",
            "TOTAL BALANCE": "TOTAL BALANCE",
            "PORTFOLIO VALUATION": "PORTFOLIO VALUATION",
            "LIVE FEED (24H)": "LIVE FEED (24H)",
            "SECURE PIPELINE": "SECURE PIPELINE",
            "ACTIVE NETWORKS": "ACTIVE NETWORKS",
            "DEPOSIT": "DEPOSIT",
            "WITHDRAW": "WITHDRAW",
            "FROM": "FROM",
            "TO (ESTIMATED)": "TO (ESTIMATED)",
            "ROUTING FEE": "ROUTING FEE",
            "ESTIMATED SLIPPAGE": "ESTIMATED SLIPPAGE",
            "EXECUTE SWAP CONTRACT": "EXECUTE SWAP CONTRACT",
            "P2P TRANSACTION DESK": "P2P TRANSACTION DESK",
            "BUY LIST": "BUY LIST",
            "SELL LIST": "SELL LIST",
            "LOCK BUY": "LOCK BUY",
            "LOCK SELL": "LOCK SELL",
            "MUTUAL ESCROW: ENABLED. BOTH DEPOSIT CHANNELS OPERATE VIA LOCAL CRITICAL SECTION SIGNATURES.": "MUTUAL ESCROW: ENABLED. BOTH DEPOSIT CHANNELS OPERATE VIA LOCAL CRITICAL SECTION SIGNATURES.",
            "SECURE CONTACTS LEDGER": "SECURE CONTACTS LEDGER",
            "ADD NEW TRUSTED RECEIVER": "ADD NEW TRUSTED RECEIVER",
            "ALIAS (e.g. Ledger)": "ALIAS (e.g. Ledger)",
            "BLOCKCHAIN ADDRESS": "BLOCKCHAIN ADDRESS",
            "LOCK CONTACT ENTRY": "LOCK CONTACT ENTRY",
            "CREATE P2P ADVERTISMENT": "CREATE P2P ADVERTISMENT",
            "MINIMUM BALANCE REQUIREMENT": "MINIMUM BALANCE REQUIREMENT",
            "GATEWAY SYSTEM": "GATEWAY SYSTEM",
            "AD TITLE": "AD TITLE",
            "DESCRIPTION": "DESCRIPTION",
            "PUBLISH P2P OFFER": "PUBLISH P2P OFFER"
        ]
        
        if isRussian {
            return ruDict[key] ?? key
        } else {
            return enDict[key] ?? key
        }
    }
}
