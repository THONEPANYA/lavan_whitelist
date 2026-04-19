Config = {}

-- การตั้งค่า Discord
Config.BotToken = ""
Config.GuildId = ""
Config.WhitelistRoleId = ""

-- ข้อความแจ้งเตือน (ภาษาไทย)
Config.Messages = {
    Checking = "🛡️ กำลังตรวจสอบสถานะ Whitelist ของ Lavan Community...",
    NoDiscord = "❌ ไม่พบ Discord ID! กรุณาเปิดโปรแกรม Discord ก่อนเข้าเซิร์ฟเวอร์",
    NoWhitelist = "❌ คุณยังไม่ได้ลงทะเบียน Whitelist หรือยังไม่ได้รับการอนุมัติ \nกรุณาสมัครที่ Discord : ",
    NoRole = "❌ คุณไม่มียศ Whitelist ใน Discord แล้ว! กรุณา ลงทะเบียนเพื่อเข้าเล่น หรือ ติดต่อ Staff หากมียศอยู่แล้ว",
    ApiError = "⚠️ ระบบตรวจสอบยศขัดข้อง (Discord API Error) กรุณาลองใหม่ภายหลัง"
}