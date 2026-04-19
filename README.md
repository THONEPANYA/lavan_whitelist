# lavan_whitelist
lavan_whitelist for fivem

## 📄 Lavan Identity - Server Logic

This script handles the **server-side logic** for the Lavan Identity system, including Discord whitelist verification, identity registration, and starter pack distribution.

---

## 🔧 Overview

The server script is responsible for:

* Retrieving player Discord identifiers
* Validating whitelist data from the database
* Fetching Discord avatars via API
* Saving player identity into the database
* Giving starter rewards (money & items)

---

## 🔹 Discord Identification

The system automatically extracts the player's **Discord ID** using:

```lua
GetPlayerIdentifiers(source)
```

It searches for:

```lua
discord:XXXXXXXX
```

If no Discord ID is found, the system will **deny access to whitelist data**.

---

## 🔹 Whitelist Database Check

The script queries:

```sql
lavan_whitelist
```

It retrieves:

* discord_name
* firstname
* lastname
* dob
* gender
* height

If no record is found → returns `nil`

---

## 🔹 Discord Avatar System

Uses:

```
https://discord.com/api/v10/users/{discordId}
```

* Requires a valid **Bot Token**
* Extracts avatar hash
* Generates avatar URL:

```
https://cdn.discordapp.com/avatars/{id}/{hash}.png
```

Fallback:

```
https://cdn.discordapp.com/embed/avatars/0.png
```

---

## 🔹 Identity Saving System

Triggered via:

```
lavan_identity:saveIdentity
```

### What happens:

1. Updates `users` table:

   * firstname
   * lastname
   * dateofbirth
   * sex
   * height

2. Updates ESX player data:

   * Full name
   * Metadata fields

3. Confirms success via:

```
TriggerClientEvent('lavan_identity:registerSuccess', source)
```

---

## 🎁 Starter Pack System

Automatically gives rewards after successful registration.

### 💰 Money

* `xPlayer.addMoney()`
* `xPlayer.addAccountMoney('bank', amount)`

### 🎒 Items

Loop through:

```lua
StarterPack.items
```

Give items using:

```lua
xPlayer.addInventoryItem(name, count)
```

---

## 🔹 Registration Check

Callback:

```
lavan_identity:checkAlreadyRegistered
```

Checks:

```lua
xPlayer.get('firstName')
```

* Empty → Not registered
* Has value → Already registered

---

## 📌 Callbacks

### `lavan_identity:getWhitelistData`

Returns:

* Identity data
* Discord avatar

---

### `lavan_identity:checkAlreadyRegistered`

Returns:

* `true` / `false`

---

## 📤 Events

### `lavan_identity:saveIdentity`

* Saves identity
* Applies ESX data
* Gives starter pack

---

## 🧠 Notes

* Requires ESX framework
* Requires MySQL (oxmysql recommended)
* Discord must be enabled in server config
* Bot Token is required for avatar fetching

---

## ⚠️ Security Notes

* Never expose your Bot Token publicly
* Validate database inputs if expanding system
* Ensure whitelist table is protected

---

## 🚀 Summary

This script provides a **complete backend system** for:

* Identity registration
* Discord-based whitelist
* Avatar integration
* Starter reward system

Designed for **RP servers** that require structured player onboarding.
