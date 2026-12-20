Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797778465;
	b=vjfmTN3PONWs5CbkM3UL1zCYQp4Tx+0+PsjhMk+M9z6mSZ10aSE08MG7VXHy65a9z5g8
	 kVQoaMkmtAUOLUZAsTjKd5DwAWib1OMbRTlQ7apGnPKRDVPgrl3DdHr/iEJ6XlSnAOEK8
	 40gOtc839J/XPZ0ANwCtinvL6iuAvI49MSWVDA9dqjEnG4jpGVix40fklOkn2p0yHKXLF
	 quNyT6bPfXI5sasBVsOtv1UwbVF3T/3hD+01ifpUj5Ua108yUilidkYjHAeyxv2qClJzo
	 e1oPdlQ45QPtE9vqpACrT+YRWLF9CbweBjSOahg09S7WghRVyf4/+d7N18iU1a2gjHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778465;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WZ7ZkkKEC9t8LH6UGCf/0cMao8vwV/pcsgnl1HR3NVQ=;
	b=VNgu23s4WwDF02brNYZOnIfoaYs0LkfHedpF7CTb6BuWBUdXBxw+sHGAhM2v9wEvhkT4
	 dOY4PL5JAp2BGZS1uE5XEmgMntkinvhR7PSQI76VpdwhDa0dEqchH1E+H1RXMI0qhOCA8
	 4yM7++K25D6r1J5dlff2og7TfLc1yJb7PNy/aoqsQzLUFV58p4H/YO5PmRXs1Yt7fKDxg
	 wOUtGbGAnRn2cnDZ3E/zXm6DiBwx5P+fuloqWipRS049Lo4FVmn4bRHAokH9cw+AP9dPJ
	 a1FzZjs5y57ucZshZ97y+hq0uite104fyW0GooZolzlUPHuIInJT45HaNnfCn3zpS8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e/1SnWBQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 469B160A260E;
	Sun, 20 Dec 2026 14:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/1SnWBQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797778465;
	b=ODqHbxpWSkf4cM9L7KFlcTRPlCI+wduMiJCLYsPbWtjhngKJZuwbNUs0EZUvb+UcmTn4
	 QrRD2ESlfId0KtWymSSzt+umAb5PSDKfhZPqVIT/OS55JBni3T9Ys+ExbY+LpHB+2nBzC
	 zK2VXg9+0BXiJ2RghQhzUPcDeReg8PExkgK8Dw+WhX/sdQ1QtWj6zstmUmu+Vv4HQpFa7
	 Mt6JUBrNTFpf5N/MAR/vhXoo6/NVuEhXOatl5xQ2DiXG83oNcANk+gnMXZBNbeAr3C12C
	 OcwNClH40ak1gBWl/6oBZZQRqiq1kBeuP0z2i76tVPj88RrZGnld662wi3gB2OPf77g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797778465;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WZ7ZkkKEC9t8LH6UGCf/0cMao8vwV/pcsgnl1HR3NVQ=;
	b=JibxVWdohilIvrPBjvMujbUhJLbYAZEGsiqTI2WcTgNEHepXqew9ZfZYiJgKN3lYENNo
	 sVOF8f9iFj1v6IaoWDgROUj2vEncb2xzN49cJNHJyXU0P/PNIH7JvwfpXmIUDYR3f3szi
	 54I90wlxoZ+dPDYnYRPGTZ9Y70HEJThZXgXM3zCkkK/AdbCaw8c6sGH4vARsizb/TLhe9
	 inTKaWD43WB/bz/v+pFS5kKp0Dj9gmv5uvC0NzxwgNK0STX7czXIDbsPQCerFArVN4FW9
	 sPAoLEbr/62t5ku3Gy2HCT9SmVftlJ/trekE1m6pX9fmGPKNk2jIl47O24mj5+3p9lA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 18EB81F000DC;
	Sun, 20 Dec 2026 14:54:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778465;
	bh=WZ7ZkkKEC9t8LH6UGCf/0cMao8vwV/pcsgnl1HR3NVQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=e/1SnWBQCXhBXt1jbRjKzJ1Ory3Q2JzY69ffdi8xWhNAgmDVOnPToQaxfh18rthex
	 QbidKH+rpWVeW3rv+evlISy0QvS6QkMWMBYeB8qka68BFFia4XJFurNEL78FglImfG
	 BdNC+HSaaN7YMXF2UNqNaPDoE6lSDS5tDLrGUYIxZQxXarCBfrt2vMW0iyTGnPalYv
	 tCvjKz0iOGyTewslgmavtALhJ+T/oN/j5ODegItEO8EwV+tjDMcYNT+VlGnvbHI4lm
	 nILiJqvi+CZe2KypvsbW6Kz5aN+0cC7ZBkpuBMVKeK5X31MpMYUVD+ucdSREhIQ7U6
	 MTslibLo/8HuQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9DF7655D0E;
	Sun, 20 Dec 2026 14:54:23 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 14:54:23 +0000
Subject: [PATCH v2 2/2] power: supply: max77843: Report wired charger state
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-power-supply-max77843-charger-v2-2-d84ae3806cad@gmail.com>
References: <20261220-power-supply-max77843-charger-v2-0-d84ae3806cad@gmail.com>
In-Reply-To: <20261220-power-supply-max77843-charger-v2-0-d84ae3806cad@gmail.com>
To: cw00.choi@samsung.com, sre@kernel.org, krzk@kernel.org, lee@kernel.org, 
 robh@kernel.org, conor+dt@kernel.org
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, mfd@lists.linux.dev, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797778461; l=14599;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=4uxr4EhwrMPOV8+x9dD/ngfQG1G1tfrby2Td2IAQz9c=;
 b=cGVCEJmJIgxqoMghHk9z4WunwWpmtXB/1qjzayeOi+CHgvRER9C2yUY5AIVLD+OI4c/OVFzcD
 mQhNcErRgPSCRp3AKSkikLq6rCZZtNv9BrBmEAUTUMU9Zf6QHVmEC8D
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

The MFD already provides a charger regmap. Register a read-only supply
only when an enabled charger child is present, keeping the existing
behavior of boards with just a CHARGER regulator.

Report wired CHGIN status, battery presence and health, programmed
fast-charge current and input current limit. Use the MAX77843 top-off
and temperature states from the Samsung driver. Poll status on a
freezable workqueue and notify consumers on changes without
acknowledging interrupts or writing registers shared with extcon and
regulator drivers.

The MUIC driver drives VBUS in OTG mode. Exclude this mode from wired
input detection and sample it when polling so a role change alone can
notify consumers even when the input status bits stay unchanged.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/power/supply/Kconfig            |  11 +
 drivers/power/supply/Makefile           |   1 +
 drivers/power/supply/max77843-charger.c | 430 ++++++++++++++++++++++++++++++++
 3 files changed, 442 insertions(+)

diff --git a/drivers/power/supply/Kconfig b/drivers/power/supply/Kconfig
index ee7dc5f..92d8dc9 100644
--- a/drivers/power/supply/Kconfig
+++ b/drivers/power/supply/Kconfig
@@ -653,6 +653,17 @@ config CHARGER_MAX77759
 
 	  If built as a module, it will be called max77759_charger.
 
+config CHARGER_MAX77843
+	tristate "Maxim MAX77843 battery charger driver"
+	depends on MFD_MAX77843
+	help
+	  Say Y or M here to enable support for the battery charger block of
+	  the Maxim MAX77843 companion PMIC. With a charger child node, the
+	  driver reports wired input status, battery health, charge state
+	  and programmed charge and input currents. It never writes settings.
+
+	  If built as a module, it will be called max77843-charger.
+
 config CHARGER_MAX77976
 	tristate "Maxim MAX77976 battery charger driver"
 	depends on I2C
diff --git a/drivers/power/supply/Makefile b/drivers/power/supply/Makefile
index f3c0d10..991bc9b 100644
--- a/drivers/power/supply/Makefile
+++ b/drivers/power/supply/Makefile
@@ -87,6 +87,7 @@ obj-$(CONFIG_CHARGER_DETECTOR_MAX14656)	+= max14656_charger_detector.o
 obj-$(CONFIG_CHARGER_MAX77650)	+= max77650-charger.o
 obj-$(CONFIG_CHARGER_MAX77693)	+= max77693_charger.o
 obj-$(CONFIG_CHARGER_MAX77705)	+= max77705_charger.o
+obj-$(CONFIG_CHARGER_MAX77843)	+= max77843-charger.o
 obj-$(CONFIG_CHARGER_MAX77976)	+= max77976_charger.o
 obj-$(CONFIG_CHARGER_MAX8971)	+= max8971_charger.o
 obj-$(CONFIG_CHARGER_MAX8997)	+= max8997_charger.o
diff --git a/drivers/power/supply/max77843-charger.c b/drivers/power/supply/max77843-charger.c
new file mode 100644
index 0000000..b563849
--- /dev/null
+++ b/drivers/power/supply/max77843-charger.c
@@ -0,0 +1,430 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Battery charger driver for the Maxim MAX77843 companion PMIC
+ *
+ * Copyright (C) 2026 Jiang Tianyou <jiangtianyou189@gmail.com>
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/dev_printk.h>
+#include <linux/devm-helpers.h>
+#include <linux/err.h>
+#include <linux/mfd/max77693-common.h>
+#include <linux/mfd/max77843-private.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/power_supply.h>
+#include <linux/property.h>
+#include <linux/regmap.h>
+#include <linux/workqueue.h>
+
+#define MAX77843_CHARGER_NAME			"max77843-charger"
+
+/* CHG_DTLS_00 (0xB3) */
+#define MAX77843_CHG_CHGIN_DTLS_MASK		GENMASK(6, 5)
+#define MAX77843_CHG_CHGIN_DTLS_UVLO		0x00
+#define MAX77843_CHG_CHGIN_DTLS_WEAK		0x01
+#define MAX77843_CHG_CHGIN_DTLS_OVP		0x02
+#define MAX77843_CHG_CHGIN_DTLS_VALID		0x03
+
+/* CHG_DTLS_01 (0xB4) */
+#define MAX77843_CHG_OVER_TEMP_MODE		0x0a
+#define MAX77843_CHG_WDT_EXPIRED_MODE		0x0b
+#define MAX77843_CHG_BAT_STATE_MASK		GENMASK(6, 4)
+
+/* CHG_CNFG_09 (0xC0) */
+#define MAX77843_CHG_CHGIN_ILIM_MASK		GENMASK(6, 0)
+#define MAX77843_CHG_CHGIN_ILIM_MAX_CODE	0x78
+
+static const char max77843_charger_model[] = "MAX77843";
+static const char max77843_charger_manufacturer[] = "Maxim Integrated";
+
+struct max77843_chg_state {
+	u8 status[3];
+	u8 otg;
+};
+
+struct max77843_charger {
+	struct delayed_work poll;
+	struct max77843_chg_state state;
+	struct regmap *regmap;
+	struct power_supply *psy;
+};
+
+static int max77843_chg_get_otg(struct max77843_charger *chg, u8 *otg)
+{
+	unsigned int mode;
+	unsigned int mask = MAX77843_CHG_OTG_MASK | MAX77843_CHG_BOOST_MASK;
+	int ret;
+
+	ret = regmap_read(chg->regmap, MAX77843_CHG_REG_CHG_CNFG_00, &mode);
+	if (ret)
+		return ret;
+
+	*otg = (mode & mask) == mask;
+	return 0;
+}
+
+static int max77843_chg_get_online(struct max77843_charger *chg, int *val)
+{
+	unsigned int reg;
+	u8 otg;
+	int ret;
+
+	/* In host mode the PMIC itself supplies VBUS. */
+	ret = max77843_chg_get_otg(chg, &otg);
+	if (ret)
+		return ret;
+	if (otg) {
+		*val = 0;
+		return 0;
+	}
+
+	ret = regmap_read(chg->regmap, MAX77843_CHG_REG_CHG_DTLS_00, &reg);
+	if (ret)
+		return ret;
+
+	*val = FIELD_GET(MAX77843_CHG_CHGIN_DTLS_MASK, reg) ==
+	       MAX77843_CHG_CHGIN_DTLS_VALID;
+
+	return 0;
+}
+
+static int max77843_chg_get_present(struct max77843_charger *chg, int *val)
+{
+	unsigned int int_ok, dtls;
+	int ret;
+
+	ret = regmap_read(chg->regmap, MAX77843_CHG_REG_CHG_INT_OK, &int_ok);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(chg->regmap, MAX77843_CHG_REG_CHG_DTLS_00, &dtls);
+	if (ret)
+		return ret;
+
+	*val = (int_ok & MAX77843_CHG_BATP_OK) ||
+	       !(dtls & MAX77843_CHG_BAT_DTLS);
+
+	return 0;
+}
+
+static int max77843_chg_get_status(struct max77843_charger *chg, int *val)
+{
+	unsigned int reg;
+	int ret, online;
+
+	ret = regmap_read(chg->regmap, MAX77843_CHG_REG_CHG_DTLS_01, &reg);
+	if (ret)
+		return ret;
+
+	switch (reg & MAX77843_CHG_DTLS_MASK) {
+	case MAX77843_CHG_PQ_MODE:
+	case MAX77843_CHG_CC_MODE:
+	case MAX77843_CHG_CV_MODE:
+		*val = POWER_SUPPLY_STATUS_CHARGING;
+		break;
+	case MAX77843_CHG_TO_MODE:
+	case MAX77843_CHG_DO_MODE:
+		*val = POWER_SUPPLY_STATUS_FULL;
+		break;
+	case MAX77843_CHG_HT_MODE:
+	case MAX77843_CHG_TF_MODE:
+	case MAX77843_CHG_TS_MODE:
+		*val = POWER_SUPPLY_STATUS_NOT_CHARGING;
+		break;
+	case MAX77843_CHG_OFF_MODE:
+	case MAX77843_CHG_OVER_TEMP_MODE:
+	case MAX77843_CHG_WDT_EXPIRED_MODE:
+		*val = POWER_SUPPLY_STATUS_DISCHARGING;
+		break;
+	default:
+		*val = POWER_SUPPLY_STATUS_UNKNOWN;
+		break;
+	}
+
+	if (*val == POWER_SUPPLY_STATUS_NOT_CHARGING) {
+		ret = max77843_chg_get_online(chg, &online);
+		if (ret)
+			return ret;
+		if (!online)
+			*val = POWER_SUPPLY_STATUS_DISCHARGING;
+	}
+
+	return 0;
+}
+
+static int max77843_chg_get_charge_type(struct max77843_charger *chg, int *val)
+{
+	unsigned int reg;
+	int ret;
+
+	ret = regmap_read(chg->regmap, MAX77843_CHG_REG_CHG_DTLS_01, &reg);
+	if (ret)
+		return ret;
+
+	switch (reg & MAX77843_CHG_DTLS_MASK) {
+	case MAX77843_CHG_PQ_MODE:
+		*val = POWER_SUPPLY_CHARGE_TYPE_TRICKLE;
+		break;
+	case MAX77843_CHG_CC_MODE:
+	case MAX77843_CHG_CV_MODE:
+		*val = POWER_SUPPLY_CHARGE_TYPE_FAST;
+		break;
+	case MAX77843_CHG_TO_MODE:
+	case MAX77843_CHG_DO_MODE:
+	case MAX77843_CHG_HT_MODE:
+	case MAX77843_CHG_TF_MODE:
+	case MAX77843_CHG_TS_MODE:
+	case MAX77843_CHG_OFF_MODE:
+	case MAX77843_CHG_OVER_TEMP_MODE:
+	case MAX77843_CHG_WDT_EXPIRED_MODE:
+		*val = POWER_SUPPLY_CHARGE_TYPE_NONE;
+		break;
+	default:
+		*val = POWER_SUPPLY_CHARGE_TYPE_UNKNOWN;
+		break;
+	}
+
+	return 0;
+}
+
+static int max77843_chg_get_health(struct max77843_charger *chg, int *val)
+{
+	unsigned int dtls00, dtls01;
+	int ret;
+
+	ret = regmap_read(chg->regmap, MAX77843_CHG_REG_CHG_DTLS_00, &dtls00);
+	if (ret)
+		return ret;
+
+	if (FIELD_GET(MAX77843_CHG_CHGIN_DTLS_MASK, dtls00) ==
+	    MAX77843_CHG_CHGIN_DTLS_OVP) {
+		*val = POWER_SUPPLY_HEALTH_OVERVOLTAGE;
+		return 0;
+	}
+
+	ret = regmap_read(chg->regmap, MAX77843_CHG_REG_CHG_DTLS_01, &dtls01);
+	if (ret)
+		return ret;
+
+	switch (dtls01 & MAX77843_CHG_BAT_STATE_MASK) {
+	case MAX77843_CHG_NO_BAT:
+		*val = POWER_SUPPLY_HEALTH_NO_BATTERY;
+		break;
+	case MAX77843_CHG_LOW_VOLT_BAT:
+	case MAX77843_CHG_OK_BAT:
+	case MAX77843_CHG_OK_LOW_VOLT_BAT:
+		*val = POWER_SUPPLY_HEALTH_GOOD;
+		break;
+	case MAX77843_CHG_LONG_BAT_TIME:
+		*val = POWER_SUPPLY_HEALTH_SAFETY_TIMER_EXPIRE;
+		break;
+	case MAX77843_CHG_OVER_VOLT_BAT:
+		*val = POWER_SUPPLY_HEALTH_OVERVOLTAGE;
+		break;
+	case MAX77843_CHG_OVER_CURRENT_BAT:
+		*val = POWER_SUPPLY_HEALTH_OVERCURRENT;
+		break;
+	default:
+		*val = POWER_SUPPLY_HEALTH_UNKNOWN;
+		break;
+	}
+
+	return 0;
+}
+
+static int max77843_chg_get_fast_chg_current(struct max77843_charger *chg,
+					     int *val)
+{
+	unsigned int reg, code;
+	int ret;
+
+	ret = regmap_read(chg->regmap, MAX77843_CHG_REG_CHG_CNFG_02, &reg);
+	if (ret)
+		return ret;
+
+	code = reg & MAX77843_CHG_FAST_CHG_CURRENT_MASK;
+	if (code <= 2)
+		*val = MAX77843_CHG_FAST_CHG_CURRENT_MIN;
+	else
+		*val = code * MAX77843_CHG_FAST_CHG_CURRENT_STEP;
+
+	return 0;
+}
+
+static int max77843_chg_get_input_current_limit(struct max77843_charger *chg,
+						int *val)
+{
+	unsigned int reg, code;
+	int ret;
+
+	ret = regmap_read(chg->regmap, MAX77843_CHG_REG_CHG_CNFG_09, &reg);
+	if (ret)
+		return ret;
+
+	code = FIELD_GET(MAX77843_CHG_CHGIN_ILIM_MASK, reg);
+	if (code <= 3) {
+		*val = MAX77843_CHG_INPUT_CURRENT_LIMIT_MIN;
+	} else if (code >= MAX77843_CHG_CHGIN_ILIM_MAX_CODE) {
+		*val = MAX77843_CHG_INPUT_CURRENT_LIMIT_MAX;
+	} else {
+		unsigned int quotient = code / 3;
+		unsigned int remainder = code % 3;
+
+		*val = quotient * 100000;
+		if (remainder == 1)
+			*val += 33000;
+		else if (remainder == 2)
+			*val += 67000;
+	}
+
+	return 0;
+}
+
+static int max77843_chg_get_property(struct power_supply *psy,
+				     enum power_supply_property psp,
+				     union power_supply_propval *val)
+{
+	struct max77843_charger *chg = power_supply_get_drvdata(psy);
+
+	switch (psp) {
+	case POWER_SUPPLY_PROP_STATUS:
+		return max77843_chg_get_status(chg, &val->intval);
+	case POWER_SUPPLY_PROP_ONLINE:
+		return max77843_chg_get_online(chg, &val->intval);
+	case POWER_SUPPLY_PROP_PRESENT:
+		return max77843_chg_get_present(chg, &val->intval);
+	case POWER_SUPPLY_PROP_CHARGE_TYPE:
+		return max77843_chg_get_charge_type(chg, &val->intval);
+	case POWER_SUPPLY_PROP_HEALTH:
+		return max77843_chg_get_health(chg, &val->intval);
+	case POWER_SUPPLY_PROP_CONSTANT_CHARGE_CURRENT:
+		return max77843_chg_get_fast_chg_current(chg, &val->intval);
+	case POWER_SUPPLY_PROP_INPUT_CURRENT_LIMIT:
+		return max77843_chg_get_input_current_limit(chg, &val->intval);
+	case POWER_SUPPLY_PROP_MODEL_NAME:
+		val->strval = max77843_charger_model;
+		return 0;
+	case POWER_SUPPLY_PROP_MANUFACTURER:
+		val->strval = max77843_charger_manufacturer;
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+static enum power_supply_property max77843_chg_props[] = {
+	POWER_SUPPLY_PROP_STATUS,
+	POWER_SUPPLY_PROP_ONLINE,
+	POWER_SUPPLY_PROP_PRESENT,
+	POWER_SUPPLY_PROP_CHARGE_TYPE,
+	POWER_SUPPLY_PROP_HEALTH,
+	POWER_SUPPLY_PROP_CONSTANT_CHARGE_CURRENT,
+	POWER_SUPPLY_PROP_INPUT_CURRENT_LIMIT,
+	POWER_SUPPLY_PROP_MODEL_NAME,
+	POWER_SUPPLY_PROP_MANUFACTURER,
+};
+
+static const struct power_supply_desc max77843_chg_desc = {
+	.name = MAX77843_CHARGER_NAME,
+	.type = POWER_SUPPLY_TYPE_USB,
+	.properties = max77843_chg_props,
+	.num_properties = ARRAY_SIZE(max77843_chg_props),
+	.get_property = max77843_chg_get_property,
+};
+
+/* Sample mode separately to avoid reading unrelated registers. */
+static int max77843_chg_read_state(struct max77843_charger *chg,
+				   struct max77843_chg_state *state)
+{
+	int ret;
+
+	ret = regmap_bulk_read(chg->regmap, MAX77843_CHG_REG_CHG_INT_OK,
+			       state->status, sizeof(state->status));
+	if (ret)
+		return ret;
+
+	return max77843_chg_get_otg(chg, &state->otg);
+}
+
+static void max77843_chg_poll(struct work_struct *work)
+{
+	struct max77843_charger *chg = container_of(to_delayed_work(work),
+						    struct max77843_charger, poll);
+	struct max77843_chg_state state;
+	int ret;
+
+	ret = max77843_chg_read_state(chg, &state);
+	if (!ret && memcmp(&state, &chg->state, sizeof(state))) {
+		chg->state = state;
+		power_supply_changed(chg->psy);
+	}
+
+	queue_delayed_work(system_freezable_wq, &chg->poll, 5 * HZ);
+}
+
+static int max77843_chg_probe(struct platform_device *pdev)
+{
+	struct max77693_dev *max77843 = dev_get_drvdata(pdev->dev.parent);
+	struct power_supply_config psy_cfg = {};
+	struct device *dev = &pdev->dev;
+	struct max77843_charger *chg;
+	int ret;
+
+	/* The MFD also creates a platform cell for boards without a node. */
+	if (!of_device_is_compatible(dev->of_node, "maxim,max77843-charger"))
+		return -ENODEV;
+
+	if (!max77843 || !max77843->regmap_chg)
+		return -ENODEV;
+
+	chg = devm_kzalloc_obj(dev, *chg);
+	if (!chg)
+		return -ENOMEM;
+
+	chg->regmap = max77843->regmap_chg;
+
+	ret = max77843_chg_read_state(chg, &chg->state);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to read charger status register\n");
+
+	psy_cfg.fwnode = dev_fwnode(dev);
+	psy_cfg.drv_data = chg;
+
+	chg->psy = devm_power_supply_register(dev, &max77843_chg_desc,
+					      &psy_cfg);
+	if (IS_ERR(chg->psy))
+		return dev_err_probe(dev, PTR_ERR(chg->psy),
+				     "failed to register power supply\n");
+
+	ret = devm_delayed_work_autocancel(dev, &chg->poll, max77843_chg_poll);
+	if (ret)
+		return ret;
+
+	queue_delayed_work(system_freezable_wq, &chg->poll, 5 * HZ);
+	return 0;
+}
+
+static const struct of_device_id max77843_chg_of_match[] = {
+	{ .compatible = "maxim,max77843-charger" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, max77843_chg_of_match);
+
+static struct platform_driver max77843_chg_driver = {
+	.driver = {
+		.name = MAX77843_CHARGER_NAME,
+		.of_match_table = max77843_chg_of_match,
+	},
+	.probe = max77843_chg_probe,
+};
+module_platform_driver(max77843_chg_driver);
+
+MODULE_AUTHOR("Jiang Tianyou <jiangtianyou189@gmail.com>");
+MODULE_DESCRIPTION("Maxim MAX77843 battery charger driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


