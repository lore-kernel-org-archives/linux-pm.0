Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215875;
	b=0UocVUmj0wlAxDu8vMypXwe+4uzQs0Cvlu+E0CWoM1b37MwaVOkpalvKfvIavEdJ1Lbq
	 Fe/GbaC2SyWKmwwajkDMwf9/9mPRfYAL1x7ZlcL22d7UvZ039LkBXjj/bx5XbhrHbPRd1
	 hKn3xlj6N9QlehwhfjOmZyMhmD895A+PGe59xqAXKbqOzW+ecKuK45djPRDL+v+IJVYlE
	 H/5tISsk87gLZF+999ymhtwVckYETIAyjPJXY9h59tDVgMnK7sIbiRx2gWglJ4J2gzPlu
	 uvE0QGktoyaMADtosxvChuHilpBASwVoisFizKsASy9K0V6xYXJHEHxgh9A/peVTDhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215875;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=G3tz4HZMdzu2o9XcmHKpvpgzcye8OZuGYbh8gVsCfco=;
	b=tttbBRCKf2thUsc4M8d4oOaIXOyaozDEVU34KoQrx8YVxwsVkvobcnHcdAeSncja793l
	 mSfJwgfDn7orBN8Pox2FeDfBnaj+BLisXfsPxkQpwo+8GUiQjX42G/6Vlr0vRYmP4jFaw
	 C1P9PV/rwgEHMrY4qMjywy5F/bhRKR33Z/NKsZ2Wua/8wA8RXx3NbBBYpFto946wDDa+w
	 5CqaSTwBZHzQsbf0CCqZcvOHitJLozjQ5tw0gBN1mMv7Tib8qCfHdU/7OlDey0hUvsHPK
	 cqw8i1pwuECabszSfjDiF6F64LyXSgmBLzXuXCWDYYx0GPbf5Nxb3hNe9PpT3DQ+CYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b="jFxt/KBe";
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB92606A31D;
	Mon, 14 Dec 2026 02:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB92606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=jFxt/KBe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=G3tz4HZMdzu2o9XcmHKpvpgzcye8OZuGYbh8gVsCfco=; b=jFxt/KBeG6VoETujjQiax+FL1i
	A07aWs/jaFxAe5Lt2RTZqypGPNTEBFqMTO3OQ4sS7cpSdO0+/Pwal80Qa5Tj5Syv8dG6n2b/KpaXw
	AdkhzpH3AYo0NO4z8i8lez8wA8XT2fpmWRnLM+X9ngPYDQHqU7fMT1wlVJ1F9hhyWlnGK/b1+cEoB
	XSDzx67epZJkiLvcHzluFv2tRou7+FtB99T72xnj0981dTJi6X2PAAgAC6Rz2nb/WTnhnXQ4ewewr
	CUuX6L8MJaDkRXtGfCEyCe53owM4F9hrDH/pl7qDn72stzpY3NA5mra78yP9anCPkvVLEmVWd4f1H
	IQjFnkhQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xcvwk-003MUG-2V;
	Mon, 14 Dec 2026 02:37:51 +0000
From: Emfox Zhou <emfox@debian.org>
To: Sebastian Reichel <sre@kernel.org>,
	Maximilian Luz <luzmaximilian@gmail.com>
Cc: Haipeng Lin <jimmie.lin@gmail.com>,
	linux-pm@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] power: supply: surface_battery: report the UEFI battery limit
Date: Mon, 14 Dec 2026 10:37:45 +0800
Message-ID: <20261214023745.1772069-1-emfox@debian.org>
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

Read the enable flag once at probe and report the state as a read-only
charge type: Long Life when enabled and Standard when disabled.  Do not
advertise charge_types, which UPower would interpret as a writable charge
threshold.  If the UEFI variable is absent or cannot be read, return
-ENODATA from the property so the battery uevent is not failed.

Tested on a Surface Pro 8 (disabled: Standard; the EC discharges to 50%)
and a Surface Pro 11 (Snapdragon, X1P-64) test reports both states as
Standard/Long Life.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---

Changes in v2:
- Read the UEFI variable once at probe instead of on each property access.
- Return only 0, -ENODATA, or -ENODEV, so a missing variable cannot fail the battery uevent.
- Drop charge_types/CHARGE_TYPES so UPower does not treat it as a writable threshold.
- Drop the unrelated BAT_PROT event change.
Link: https://lore.kernel.org/all/20261212093809.505987-1-emfox@debian.org/

 drivers/power/supply/Kconfig           |  1 +
 drivers/power/supply/surface_battery.c | 56 ++++++++++++++++++++++++++
 2 files changed, 57 insertions(+)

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
index dac19932c..b64590dc1 100644
--- a/drivers/power/supply/surface_battery.c
+++ b/drivers/power/supply/surface_battery.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/unaligned.h>
+#include <linux/efi.h>
 #include <linux/jiffies.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
@@ -108,6 +109,41 @@ SSAM_DEFINE_SYNC_REQUEST_CL_W(ssam_bat_set_btp, __le32, {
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
+	int ret;
+
+	ret = efivar_lock();
+	if (ret)
+		return -ENODATA;
+
+	status = efivar_get_variable(name, &guid, &attr, &size, data);
+	efivar_unlock();
+
+	if (status != EFI_SUCCESS || size < sizeof(u64))
+		return -ENODATA;
+
+	*enabled = get_unaligned_le64(data) != 0;
+	return 0;
+}
+
 
 /* -- Device structures. ---------------------------------------------------- */
 
@@ -134,6 +170,9 @@ struct spwr_battery_device {
 	struct spwr_bix bix;
 	struct spwr_bst bst;
 	u32 alarm;
+
+	bool limit_supported;
+	bool limit_enabled;
 };
 
 
@@ -438,6 +477,7 @@ static const enum power_supply_property spwr_battery_props_chg[] = {
 	POWER_SUPPLY_PROP_CHARGE_NOW,
 	POWER_SUPPLY_PROP_CAPACITY,
 	POWER_SUPPLY_PROP_CAPACITY_LEVEL,
+	POWER_SUPPLY_PROP_CHARGE_TYPE,
 	POWER_SUPPLY_PROP_MODEL_NAME,
 	POWER_SUPPLY_PROP_MANUFACTURER,
 	POWER_SUPPLY_PROP_SERIAL_NUMBER,
@@ -456,6 +496,7 @@ static const enum power_supply_property spwr_battery_props_eng[] = {
 	POWER_SUPPLY_PROP_ENERGY_NOW,
 	POWER_SUPPLY_PROP_CAPACITY,
 	POWER_SUPPLY_PROP_CAPACITY_LEVEL,
+	POWER_SUPPLY_PROP_CHARGE_TYPE,
 	POWER_SUPPLY_PROP_MODEL_NAME,
 	POWER_SUPPLY_PROP_MANUFACTURER,
 	POWER_SUPPLY_PROP_SERIAL_NUMBER,
@@ -580,6 +621,15 @@ static int spwr_battery_get_property(struct power_supply *psy, enum power_supply
 			status = -ENODATA;
 		break;
 
+	case POWER_SUPPLY_PROP_CHARGE_TYPE:
+		if (!bat->limit_supported) {
+			status = -ENODATA;
+			break;
+		}
+		val->intval = bat->limit_enabled ? POWER_SUPPLY_CHARGE_TYPE_LONGLIFE
+						 : POWER_SUPPLY_CHARGE_TYPE_STANDARD;
+		break;
+
 	case POWER_SUPPLY_PROP_VOLTAGE_MIN_DESIGN:
 		value = get_unaligned_le32(&bat->bix.design_voltage);
 		if (value != SPWR_BATTERY_VALUE_UNKNOWN)
@@ -776,6 +826,10 @@ static int spwr_battery_register(struct spwr_battery_device *bat)
 
 	mutex_unlock(&bat->lock);
 
+	bat->limit_supported = !spwr_battery_get_uefi_limit(&bat->limit_enabled);
+	if (!bat->limit_supported)
+		dev_dbg(&bat->sdev->dev, "UEFI battery limit not available\n");
+
 	bat->psy_desc.external_power_changed = spwr_external_power_changed;
 
 	switch (get_unaligned_le32(&bat->bix.power_unit)) {
@@ -875,6 +929,8 @@ static struct ssam_device_driver surface_battery_driver = {
 };
 module_ssam_device_driver(surface_battery_driver);
 
+MODULE_IMPORT_NS("EFIVAR");
+
 MODULE_AUTHOR("Maximilian Luz <luzmaximilian@gmail.com>");
 MODULE_DESCRIPTION("Battery driver for Surface System Aggregator Module");
 MODULE_LICENSE("GPL");

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
