Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068461;
	b=UpTmWhXr3PpJEHAA0YYmCUI5u5sMWiHF99PME26tc0Ac2hjbZKBEQF5VYjEz5Qvli8NR
	 8BkwZ6CgVmHgACPqT13y/t2tBoMuIby3RDjONFP53NS4iMb2Twd8eWiHnKBR1Uc64YgYd
	 2aSdn+2wItEGLr3h9J3LIz3mIl8UDEGr68V0CFNAh5HY+kNPiR+S/SglsNOX/uRXzpZUT
	 ++/UV5BnkX/7JmiqW4DPo7lEtRaFZysCruY0D0OtqxTQnxjsh9VigMwdskxNwnU2Rlquh
	 O9QP1SUNqHA/ke9vQOyej53UN5g4+OomouLGMjBnlLF/Zx7z2gIZJVdeCcfaRpPrZ1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068461;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=xa7vujKxQwKd+RikwKkb5C+dms316rBA2exXLl6sXdU=;
	b=kb3OohJ2jro6pZZsrv6f9F8yEOHKZ/AbI9tIjEYBFovBjFIq9DbadmMc7U60iG3oaLsN
	 08GHwBSjgcSYfLggOUwNgvnq6h/0pfWBYr666He1326RRd16ETr0j6XQqe4CQAsX93un2
	 RQ3x5SWboq258gfAu4H0R8EL9BGEE+cpuaVLO+qUetGF5UdKShgN3j6LPO9a2wgHljMxG
	 1kU8mPmOBpyfZV3o77dwyew/sBR75KxeJeD7x3IT8pA+f6aFsbpqsaIXr8SakVTb7C9jK
	 Ym4Tjd1jQ+o/bHuCusZ88P/rwrBKPH0AW0fOiCQSsjnrDTo9eGg92VB2NdR91FOOxxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b="uEleeT/p";
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5137606A31A;
	Sat, 12 Dec 2026 09:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5137606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=uEleeT/p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=xa7vujKxQwKd+RikwKkb5C+dms316rBA2exXLl6sXdU=; b=uEleeT/peTEgsU5rK6rJ+en3y0
	DO6SfZUekFSp7Cf5y013EnUiIeSG/ZoyTDtGUUW1Xlu1Q8AMiK5PTmLwlIxaCoHDVy7+wpQ+9EWRg
	sYS7OlfovbAYh1SFgFRRFDgoV+sQ6+gAIXLMuXsz6VRVbLdhrXkoe0IeSYjTXZPJfkUt3HUE22q+z
	FschWv6spCh4h5J4ZKP4TVz7RFRGl0NbO9QqbwFQRFMyYbOghnPXObAROc/ccuK5tCTVxXQj/WqcM
	yHyWhm33rWijpWA4h//KlRrz9UZQZOE4VXEe+Af2HaZd3P8CxeyLP0l5006j+i93pzfy6BOlxx6K4
	L+eXAVkw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xcJb6-0020as-2a;
	Sat, 12 Dec 2026 09:40:57 +0000
From: Emfox Zhou <emfox@debian.org>
To: Maximilian Luz <luzmaximilian@gmail.com>,
	Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] power: supply: surface_battery: report the UEFI battery limit
Date: Sat, 12 Dec 2026 17:38:09 +0800
Message-ID: <20261212093809.505987-1-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox

The Surface UEFI battery limit is a firmware setting: when it is enabled
the EC stops charging at 50%, when it is disabled it charges to 100%.  The
setting can only be changed in UEFI setup; the OS cannot change it.

Report the state as a fixed charge type: Long Life when the limit is
enabled and Standard when it is disabled, with both types advertised.  The
properties are read-only and refresh when the battery protection event
fires.

Tested on a Surface Pro 8: with the UEFI battery limit disabled the
properties report Standard, and with it enabled they report Long Life while
the EC discharges to the 50% limit.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 drivers/power/supply/Kconfig           |  1 +
 drivers/power/supply/surface_battery.c | 61 ++++++++++++++++++++++++--
 2 files changed, 58 insertions(+), 4 deletions(-)

diff --git a/drivers/power/supply/Kconfig b/drivers/power/supply/Kconfig
index ee7dc5f26..49b34e118 100644
--- a/drivers/power/supply/Kconfig
+++ b/drivers/power/supply/Kconfig
@@ -1117,6 +1117,7 @@ config BATTERY_ACER_A500
 config BATTERY_SURFACE
 	tristate "Battery driver for 7th-generation Microsoft Surface devices"
 	depends on SURFACE_AGGREGATOR_REGISTRY
+	depends on EFI
 	help
 	  Driver for battery devices connected via/managed by the Surface System
 	  Aggregator Module (SSAM).
diff --git a/drivers/power/supply/surface_battery.c b/drivers/power/supply/surface_battery.c
index dac19932c..71aa097bb 100644
--- a/drivers/power/supply/surface_battery.c
+++ b/drivers/power/supply/surface_battery.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/unaligned.h>
+#include <linux/efi.h>
 #include <linux/jiffies.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
@@ -18,6 +19,8 @@
 
 #include <linux/surface_aggregator/device.h>
 
+MODULE_IMPORT_NS("EFIVAR");
+
 
 /* -- SAM interface. -------------------------------------------------------- */
 
@@ -108,6 +111,40 @@ SSAM_DEFINE_SYNC_REQUEST_CL_W(ssam_bat_set_btp, __le32, {
 	.command_id      = 0x04,
 });
 
+/*
+ * The Surface UEFI battery limit is a UEFI variable, not an SSAM request: the
+ * EC only implements the policy and exposes the resulting state through the
+ * protection event.  The variable holds a single enable flag; the limit itself
+ * is fixed at 50% by the firmware.
+ */
+#define SPWR_BATTERY_LIMIT_GUID \
+	EFI_GUID(0x41d9f172, 0xa9e9, 0x4f9f, 0x81, 0xa9, 0x13, 0x3e, 0x2d, \
+		 0x59, 0x02, 0xd4)
+#define SPWR_BATTERY_LIMIT_NAME	u"BatteryLimitEnable"
+
+static int spwr_battery_get_uefi_limit(bool *enabled)
+{
+	efi_guid_t guid = SPWR_BATTERY_LIMIT_GUID;
+	efi_char16_t name[] = SPWR_BATTERY_LIMIT_NAME;
+	unsigned long size = 16;
+	u32 attr;
+	u8 data[16];
+	efi_status_t status;
+
+	if (efivar_lock())
+		return -EBUSY;
+	status = efivar_get_variable(name, &guid, &attr, &size, data);
+	efivar_unlock();
+
+	if (status == EFI_NOT_FOUND)
+		return -ENODATA;
+	if (status != EFI_SUCCESS || size < sizeof(u64))
+		return -EIO;
+
+	*enabled = get_unaligned_le64(data);
+	return 0;
+}
+
 
 /* -- Device structures. ---------------------------------------------------- */
 
@@ -368,10 +405,7 @@ static u32 spwr_notify_bat(struct ssam_event_notifier *nf, const struct ssam_eve
 		break;
 
 	case SAM_EVENT_CID_BAT_PROT:
-		/*
-		 * TODO: Implement support for battery protection status change
-		 *       event.
-		 */
+		power_supply_changed(bat->psy);
 		status = 0;
 		break;
 
@@ -438,6 +472,8 @@ static const enum power_supply_property spwr_battery_props_chg[] = {
 	POWER_SUPPLY_PROP_CHARGE_NOW,
 	POWER_SUPPLY_PROP_CAPACITY,
 	POWER_SUPPLY_PROP_CAPACITY_LEVEL,
+	POWER_SUPPLY_PROP_CHARGE_TYPE,
+	POWER_SUPPLY_PROP_CHARGE_TYPES,
 	POWER_SUPPLY_PROP_MODEL_NAME,
 	POWER_SUPPLY_PROP_MANUFACTURER,
 	POWER_SUPPLY_PROP_SERIAL_NUMBER,
@@ -456,6 +492,8 @@ static const enum power_supply_property spwr_battery_props_eng[] = {
 	POWER_SUPPLY_PROP_ENERGY_NOW,
 	POWER_SUPPLY_PROP_CAPACITY,
 	POWER_SUPPLY_PROP_CAPACITY_LEVEL,
+	POWER_SUPPLY_PROP_CHARGE_TYPE,
+	POWER_SUPPLY_PROP_CHARGE_TYPES,
 	POWER_SUPPLY_PROP_MODEL_NAME,
 	POWER_SUPPLY_PROP_MANUFACTURER,
 	POWER_SUPPLY_PROP_SERIAL_NUMBER,
@@ -549,6 +587,19 @@ static int spwr_battery_get_property(struct power_supply *psy, enum power_supply
 
 	mutex_lock(&bat->lock);
 
+	if (psp == POWER_SUPPLY_PROP_CHARGE_TYPE ||
+	    psp == POWER_SUPPLY_PROP_CHARGE_TYPES) {
+		bool enabled;
+
+		status = spwr_battery_get_uefi_limit(&enabled);
+		if (status)
+			goto out;
+
+		val->intval = enabled ? POWER_SUPPLY_CHARGE_TYPE_LONGLIFE
+				      : POWER_SUPPLY_CHARGE_TYPE_STANDARD;
+		goto out;
+	}
+
 	status = spwr_battery_update_bst_unlocked(bat, true);
 	if (status)
 		goto out;
@@ -737,6 +788,8 @@ static void spwr_battery_init(struct spwr_battery_device *bat, struct ssam_devic
 	bat->psy_desc.name = bat->name;
 	bat->psy_desc.type = POWER_SUPPLY_TYPE_BATTERY;
 	bat->psy_desc.get_property = spwr_battery_get_property;
+	bat->psy_desc.charge_types = BIT(POWER_SUPPLY_CHARGE_TYPE_STANDARD) |
+				     BIT(POWER_SUPPLY_CHARGE_TYPE_LONGLIFE);
 
 	INIT_DELAYED_WORK(&bat->update_work, spwr_battery_update_bst_workfn);
 }

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
