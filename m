Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897342;
	b=2qdjrgtjk+9RT3dzRpyHD4xO5x/oTFTFNKbnSqxqGXhEh+7/YnJD41DkFfWR7aeG/WXq
	 7P1j/BrTVdlIIaPCVE46GiQEvkQgwDSilf0Fp1UeuZoT/nQuAxtod7Ln6djAe/BF4mWQp
	 eME3N1tSCBc+H1Pb9pvCdNThaIIxHvxw6ct5ceUWvPRk6BwdmOCe8xxDBLdbp1PDzLnO8
	 H1HAEsIlSB3ElxawP7BRgSTAOp2XEMxDrKEqNHG1qWQlMjUpwBaFAqVTq98hOxEX4IwlZ
	 1iUZ6GI/NenJ6LrDbOUf3cGkXNI84GK4MQe1K7iwGkkY9WVxfEMFKs/hsMEh7wB3tHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GXy9cF52F++7DQbviHGJ2NG9yR9G1s4pWxZB562xtpY=;
	b=uZv+D/b4M8OzsaJM6iukMPHHPkcf6bVPKI5iypB1YtU8Paht2JIMJn6Af/g0EGrMXO+W
	 aO/0t+ghQlODI8jaww2JCMJEH9UDeCH3a2TbEm+znpLYV5AWcP+dYlH0lX/nZvM7Nu7FO
	 7NCQOyzDj8mJnw93RNo4Sk/7pTzpOP7yaAD7Q75OWOtg83ri+WpRrmijBTYor8gCkKaB+
	 zdlZorCO3hAJsknUQaagYyzTS51+HVVva7CQoicdWFy42dglEsBkyvepfhK7OFO7+sCWV
	 8IKdVQ531PGOsxjx+kTW8XYVJPWJaNX30Lpfor0PbO+qeEyhjXUBfZpNkyeahbvwLjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="S/RIQHL8";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A898606A684
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 13:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A898606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S/RIQHL8
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38d1f92f073so5691046eec.1
        for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 05:42:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798897341; x=1799502141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GXy9cF52F++7DQbviHGJ2NG9yR9G1s4pWxZB562xtpY=;
        b=S/RIQHL8kGXdZP5BvN+twKSljOnWT4j2inx7/kNlqJJ+qOS4UnHWUWNEmWBFDcECXW
         5CM7F7rchi1X9LUe7TjWKzvGVR4rdbZ0/5oy0ILlNk9QKr+UNB+c6dJnWmAEh2lKIC7o
         ZsdL8sQc6ktg8wbS/Ap9Is8xliyqXok24OlFsEwP+ZKnC23qIiWFv8YT+qskqCvbcNIE
         ioQ8lGXjnHIw1ol1hvIQhmOpJnU77a0m91aXuCKkYgW55vL+R6kDCtGcukgF0OLLE68s
         UMmrsDt1kYFvmVe4LJmikEkV5A/aMF9r+F6Vqzl9vyKwrripPDLT2OMPVYGGHMWlA0MS
         IOWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798897341; x=1799502141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GXy9cF52F++7DQbviHGJ2NG9yR9G1s4pWxZB562xtpY=;
        b=canJX/lH34mzK5t+loBQrifzI83ZeDrMdbuO++LzTtSGbsbFrOcfRT+KSzHpNrcFkq
         1HCWaHyryW5si+zMK/H8pN7KYUxP9iMUEOK9K2KL9dk8rZm3FGo4fku8sRvAsZ2mp8Q1
         /PqjvibqLX/55bum/gPAdyq+X0r9rbEf6D81Ng0f1orokV7Sw93hTU7Wd3Rp0lPEAZYN
         dKev8iSSLKxUMIaJNFJhn+whpq71+K+Lg6mD8qPXb92gyI1em9Hu8TB/f3SPzN1y6t6/
         gL2jyGw7Dj72T4DsJwR8X6wBZ2piDw5/n+S8bCHWyCld6ks/ysxKTJRoyBICyPvMhnhT
         jQtg==
X-Forwarded-Encrypted: i=1; AL+hErGXVT3heU+DMwyI7Epj7HdmllD6xVTL7cLUeagu79w246d9TP9ZuK44XOx9ru2oSWyakX+YN//IBA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFjrH3plzbcahvXX9PM+ckDn/2z1WvKQiuqNJq4U6qOwkPHS8pI
	YvTLPatcVq3OVY45DVgryJmHXjfg//uWq8cEZVMA/pTe6dSE8FsL4xGN
X-Gm-Gg: AZFdTZe2hvnfBwHAqizKgc4oJi1anhy/bpBqx19MKfqgYwWPy078Y4Cl15gEil8okUL
	MriEqmZC91+lIMZEy0bsn0sV7dm1OORq9dwU1VvoJ9Iy+HNrpPSbQAGaIhF+3nT9QJNyiEXu/Bg
	QrswZGV85gOpxOQL5IFQiMj2BhJHhPN3plNmwJvWYXMlxPHIqbAuSSI7GwOjL9nSQfqq1+xM378
	FLD02emqJUeQ+K/OO4p9xrDsBZB9wrne/k8wjNCGDkSFcCSGnEquQIW1nVWhRCB0k7Dv8BYXPDi
	9hu5h9CN9Ub9RP55Xv2jkTE4TZKH44zJQydkU7hfO6V46sR8gVGBY6SpBkjFdsoMq12HunV2guc
	ekRcF7chug74ftWFAg2VqIiBOrhgHNob9+d5sMjrM1at4utfvcWRtYCtyS4XE3+BUSOZGPKnf5F
	l5CG0Y4ayI+xRiFsuG6BKev2NIyGXHySlUa4GoT85HNLjojUsjChrszlTBGYbnwFWlYi/9gDTNT
	VBCFutE0XL7oYGnju9dwsIcfQVYlMwROwtOe2+dnj2aDhjNURHUvUelFILkQM/jxUamvfrff36I
	xkTMZQ2wi0dI0oI3aJRqTEFZV28H7aY06OYK/bCtzTczgixre/fQtjXO7ow9VENEseKf4Cr68XD
	BMWmxC+9y057VWNPhmw==
X-Received: by 2002:a05:7300:7b8a:b0:386:9e9c:867 with SMTP id 5a478bee46e88-38b2795e64dmr60070036eec.10.1798897341216;
        Sat, 02 Jan 2027 05:42:21 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm109715292eec.11.2027.01.02.05.42.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:42:20 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: =?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Andrew Davis <afd@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Michael Auer <mick@yoxcu.de>,
	Prachoday Sutar <prachodaysutar7@gmail.com>,
	River Zhou <riverzhou2000@163.com>,
	=?UTF-8?q?Matev=C5=BE=20Stopar?= <matevz.stopar@axis.com>,
	David Heidelberg <david@ixit.cz>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] power: supply: bq27xxx: Add support for the BQ27220 fuel gauge
Date: Sat,  2 Jan 2027 19:12:02 +0530
Message-ID: <20270102134154.b080a46a1369fed1@lapis-mainline>
In-Reply-To: <20270102134154.841c551bf1a3dd4e@lapis-mainline>
References: <20270102134154.841c551bf1a3dd4e@lapis-mainline>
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

The BQ27220 is a single-cell CEDV fuel gauge. The standard commands that
the driver reads are at the usual addresses, and the full charge,
terminate discharge and system down bits of BatteryStatus() are where the
default flag layout has FC, SOC1 and SOCF.

The overtemperature bits are not: they are bits 10 and 11, while bits 14
and 15 report OCV completion and full discharge. Add an option for that.

The manual gives the unit of AveragePower() as mW, but the gauge counts in
10 mW, as the driver expects: at 4.06 V and -861 mA it read -350.

Data memory updates are not supported, the gauge runs with the
configuration it has.

Link: https://www.ti.com/lit/pdf/sluubd4
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 drivers/power/supply/bq27xxx_battery.c     | 51 ++++++++++++++++++++++
 drivers/power/supply/bq27xxx_battery_i2c.c |  2 +
 include/linux/power/bq27xxx_battery.h      |  1 +
 3 files changed, 54 insertions(+)

diff --git a/drivers/power/supply/bq27xxx_battery.c b/drivers/power/supply/bq27xxx_battery.c
index 5cc00501492d..62951a31850e 100644
--- a/drivers/power/supply/bq27xxx_battery.c
+++ b/drivers/power/supply/bq27xxx_battery.c
@@ -15,6 +15,7 @@
  * https://www.ti.com/product/bq27200
  * https://www.ti.com/product/bq27010
  * https://www.ti.com/product/bq27210
+ * https://www.ti.com/product/bq27220
  * https://www.ti.com/product/bq27500
  * https://www.ti.com/product/bq27510-g1
  * https://www.ti.com/product/bq27510-g2
@@ -79,6 +80,10 @@
 #define BQ27000_FLAG_FC		BIT(5)
 #define BQ27000_FLAG_CHGS	BIT(7) /* Charge state flag */
 
+/* BQ27220 has its overtemperature flags elsewhere */
+#define BQ27220_FLAG_OTD	BIT(10)
+#define BQ27220_FLAG_OTC	BIT(11)
+
 /* BQ27Z561 has different layout for Flags register */
 #define BQ27Z561_FLAG_FDC	BIT(4) /* Battery fully discharged */
 #define BQ27Z561_FLAG_FC	BIT(5) /* Battery fully charged */
@@ -198,6 +203,27 @@ static u8
 		[BQ27XXX_REG_SEDVF] = 0x77,
 		[BQ27XXX_REG_PKCFG] = 0x7C,
 	},
+	bq27220_regs[BQ27XXX_REG_MAX] = {
+		[BQ27XXX_REG_CTRL] = 0x00,
+		[BQ27XXX_REG_TEMP] = 0x06,
+		[BQ27XXX_REG_INT_TEMP] = 0x28,
+		[BQ27XXX_REG_VOLT] = 0x08,
+		[BQ27XXX_REG_AI] = 0x14,
+		[BQ27XXX_REG_FLAGS] = 0x0a,
+		[BQ27XXX_REG_TTE] = 0x16,
+		[BQ27XXX_REG_TTF] = 0x18,
+		[BQ27XXX_REG_TTES] = 0x1c,
+		[BQ27XXX_REG_TTECP] = INVALID_REG_ADDR,
+		[BQ27XXX_REG_NAC] = INVALID_REG_ADDR,
+		[BQ27XXX_REG_RC] = 0x10,
+		[BQ27XXX_REG_FCC] = 0x12,
+		[BQ27XXX_REG_CYCT] = 0x2a,
+		[BQ27XXX_REG_AE] = INVALID_REG_ADDR,
+		[BQ27XXX_REG_SOC] = 0x2c,
+		[BQ27XXX_REG_DCAP] = 0x3c,
+		[BQ27XXX_REG_AP] = 0x24,
+		BQ27XXX_DM_REG_ROWS,
+	},
 	bq2750x_regs[BQ27XXX_REG_MAX] = {
 		[BQ27XXX_REG_CTRL] = 0x00,
 		[BQ27XXX_REG_TEMP] = 0x06,
@@ -620,6 +646,26 @@ static enum power_supply_property bq27010_props[] = {
 	POWER_SUPPLY_PROP_VOLTAGE_MAX_DESIGN,
 };
 
+static enum power_supply_property bq27220_props[] = {
+	POWER_SUPPLY_PROP_STATUS,
+	POWER_SUPPLY_PROP_PRESENT,
+	POWER_SUPPLY_PROP_VOLTAGE_NOW,
+	POWER_SUPPLY_PROP_CURRENT_NOW,
+	POWER_SUPPLY_PROP_CAPACITY,
+	POWER_SUPPLY_PROP_CAPACITY_LEVEL,
+	POWER_SUPPLY_PROP_TEMP,
+	POWER_SUPPLY_PROP_TIME_TO_EMPTY_NOW,
+	POWER_SUPPLY_PROP_TIME_TO_FULL_NOW,
+	POWER_SUPPLY_PROP_TECHNOLOGY,
+	POWER_SUPPLY_PROP_CHARGE_FULL,
+	POWER_SUPPLY_PROP_CHARGE_NOW,
+	POWER_SUPPLY_PROP_CHARGE_FULL_DESIGN,
+	POWER_SUPPLY_PROP_CYCLE_COUNT,
+	POWER_SUPPLY_PROP_POWER_AVG,
+	POWER_SUPPLY_PROP_HEALTH,
+	POWER_SUPPLY_PROP_MANUFACTURER,
+};
+
 #define bq2750x_props bq27510g3_props
 #define bq2751x_props bq27510g3_props
 #define bq2752x_props bq27510g3_props
@@ -926,6 +972,7 @@ enum bq27xxx_dm_reg_id {
 
 #define bq27000_dm_regs NULL
 #define bq27010_dm_regs NULL
+#define bq27220_dm_regs NULL
 #define bq27500_dm_regs NULL
 #define bq2750x_dm_regs NULL
 #define bq2751x_dm_regs NULL
@@ -990,6 +1037,7 @@ static struct bq27xxx_dm_reg bq27426_dm_regs[] = {
 #define BQ27XXX_O_SOC_SI	BIT(6) /* SoC is single register */
 #define BQ27XXX_O_HAS_CI	BIT(7) /* has Capacity Inaccurate flag */
 #define BQ27XXX_O_MUL_CHEM	BIT(8) /* multiple chemistries supported */
+#define BQ27220_O_BITS		BIT(9)
 
 #define BQ27XXX_DATA(ref, key, opt) {		\
 	.opts = (opt),				\
@@ -1009,6 +1057,7 @@ static struct {
 } bq27xxx_chip_data[] = {
 	[BQ27000]   = BQ27XXX_DATA(bq27000,   0         , BQ27XXX_O_ZERO | BQ27XXX_O_SOC_SI | BQ27XXX_O_HAS_CI),
 	[BQ27010]   = BQ27XXX_DATA(bq27010,   0         , BQ27XXX_O_ZERO | BQ27XXX_O_SOC_SI | BQ27XXX_O_HAS_CI),
+	[BQ27220]   = BQ27XXX_DATA(bq27220,   0, BQ27220_O_BITS),
 	[BQ2750X]   = BQ27XXX_DATA(bq2750x,   0         , BQ27XXX_O_OTDC),
 	[BQ2751X]   = BQ27XXX_DATA(bq2751x,   0         , BQ27XXX_O_OTDC),
 	[BQ2752X]   = BQ27XXX_DATA(bq2752x,   0         , BQ27XXX_O_OTDC),
@@ -1819,6 +1868,8 @@ static bool bq27xxx_battery_overtemp(struct bq27xxx_device_info *di, u16 flags)
 {
 	if (di->opts & BQ27XXX_O_OTDC)
 		return flags & (BQ27XXX_FLAG_OTC | BQ27XXX_FLAG_OTD);
+	if (di->opts & BQ27220_O_BITS)
+		return flags & (BQ27220_FLAG_OTC | BQ27220_FLAG_OTD);
         if (di->opts & BQ27XXX_O_UTOT)
 		return flags & BQ27XXX_FLAG_OT;
 
diff --git a/drivers/power/supply/bq27xxx_battery_i2c.c b/drivers/power/supply/bq27xxx_battery_i2c.c
index 3104898ddbbb..3c74eaf684e0 100644
--- a/drivers/power/supply/bq27xxx_battery_i2c.c
+++ b/drivers/power/supply/bq27xxx_battery_i2c.c
@@ -229,6 +229,7 @@ static void bq27xxx_battery_i2c_remove(struct i2c_client *client)
 static const struct i2c_device_id bq27xxx_i2c_id_table[] = {
 	{ .name = "bq27200", .driver_data = BQ27000 },
 	{ .name = "bq27210", .driver_data = BQ27010 },
+	{ .name = "bq27220", .driver_data = BQ27220 },
 	{ .name = "bq27500", .driver_data = BQ2750X },
 	{ .name = "bq27510", .driver_data = BQ2751X },
 	{ .name = "bq27520", .driver_data = BQ2752X },
@@ -268,6 +269,7 @@ MODULE_DEVICE_TABLE(i2c, bq27xxx_i2c_id_table);
 static const struct of_device_id bq27xxx_battery_i2c_of_match_table[] = {
 	{ .compatible = "ti,bq27200" },
 	{ .compatible = "ti,bq27210" },
+	{ .compatible = "ti,bq27220" },
 	{ .compatible = "ti,bq27500" },
 	{ .compatible = "ti,bq27510" },
 	{ .compatible = "ti,bq27520" },
diff --git a/include/linux/power/bq27xxx_battery.h b/include/linux/power/bq27xxx_battery.h
index dad3119454c6..42c124903cb1 100644
--- a/include/linux/power/bq27xxx_battery.h
+++ b/include/linux/power/bq27xxx_battery.h
@@ -7,6 +7,7 @@
 enum bq27xxx_chip {
 	BQ27000 = 1, /* bq27000, bq27200 */
 	BQ27010, /* bq27010, bq27210 */
+	BQ27220,
 	BQ2750X, /* bq27500 deprecated alias */
 	BQ2751X, /* bq27510, bq27520 deprecated alias */
 	BQ2752X,
-- 
2.98.0

