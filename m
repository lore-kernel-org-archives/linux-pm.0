Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462368;
	b=tZavACQdpfq/q2nZf/X/+nSQUakSYLMgMVdIXkadAZ12ycq6WEuJjLccIXWHjy3Bsd6o
	 kuon9o4GD4nGw7ryimcuT75EziLdgTfBzzKAWfen2ZXOhwqgqtJhTz4fO8dSbb/xCgs4J
	 YrqjLisXzlIpcxKJ5TbxDJL+IPemGV4T6oO/pyn7i5ECixhx8iQrc3tRi7rmVSLztgaMS
	 +M2y1dbri/dxPIaOhgfXnbIMF26C5jmU2+zI4VrbMdxK/2uiJAv6miOBh0SUTHrkjdfgx
	 QLjw3CkhoH99s1yJH8K0+cszhOMYd95nVMON1xa7JS/kqdN2gjCVAZxIQoDoCgNL7OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462368;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=F9QFYnDcBIPjmv3vVnyszwFVmy5w+iswpisRIulu0SE=;
	b=dxsKfwOCzz/g9xwVKQA5iQW1Ila24GhZ6wf2mFqDsD5KmlXUUtScEbfsPcW1R/6eYipH
	 k/ENZGbwiinKOb2uP0JU7JvJX0QdI2B7eqeCZkUQHFP5fXyt05PhaYXjUlEERckdu9fMp
	 cbLcr6aBiRsN87V1teIB0+3821HDieXcStgiUYpj5k+mQ2olRz2OS3FY+8nPXFYPmm55l
	 SpL0Bm5MgE0CQAuJYGCFPbcCuK29aTrCiulpTjH5jI47wfoMj7hSXtdNKhdRXIIf4vuG8
	 iuF8ajJm5EFGNBVCwVHGr17gOBRAveJox4PQnGJxLHXjinJZWJBLdPHh5eiYC1ckIlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LjsAaPvp;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE56606A682;
	Mon, 28 Dec 2026 12:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE56606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LjsAaPvp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=F9
	QFYnDcBIPjmv3vVnyszwFVmy5w+iswpisRIulu0SE=; b=LjsAaPvp3QLjWAVMor
	PaMfcTKxEX4+ajogGXd6nM8hdBH9lAjyIaqhssOQkb1PjpHhigdgfs1HKF9z9Oa4
	9GkLQ/LCkzr+qjVPRjdYf45bCM4Lz0O2MDGJhCYcMEdzcWuhn4xnhqiHct1+L+8A
	2bzia1zSkVXhJmCzgbmwTGQK8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDXv8WNWzJr72VQTA--.37112S2;
	Mon, 28 Dec 2026 20:52:29 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: sre@kernel.org
Cc: pali@kernel.org,
	casey.connolly@linaro.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] power: supply: bq27xxx: expose the gauge charge voltage
Date: Mon, 28 Dec 2026 20:52:25 +0800
Message-ID: <20261228125225.3995-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-05-power-cover-20261228@163.com>
References: <river-05-power-cover-20261228@163.com>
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
X-CM-TRANSID:_____wDXv8WNWzJr72VQTA--.37112S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJFy5Ar1xXFykur1rtr1UWrg_yoW5ZFyfpF
	Z8CrnrCw40vFyUAFyDKF4293y2grWqgrW0k34xG342y3W7Jryvgas0qrykKry8Jrs5uF4I
	ga43t39rCF17Gr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j-189UUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6w1hZWsyW43AvgAA3T

bq27z561 reports its charge voltage in register 0x30.  Add
BQ27XXX_REG_CHGVOLT to the bq27z561 register map, cache the value and
expose it as POWER_SUPPLY_PROP_GAUGE_VOLTAGE.

The Y700 charger policy uses it to select the Lenovo EXFG
battery-maintenance FV/recharge step.
---
 drivers/power/supply/bq27xxx_battery.c | 8 ++++++++
 include/linux/power/bq27xxx_battery.h  | 1 +
 include/linux/power_supply.h           | 1 +
 3 files changed, 10 insertions(+)

diff --git a/drivers/power/supply/bq27xxx_battery.c b/drivers/power/supply/bq27xxx_battery.c
index 3f5e21246..0e9ee328b 100644
--- a/drivers/power/supply/bq27xxx_battery.c
+++ b/drivers/power/supply/bq27xxx_battery.c
@@ -126,6 +126,7 @@ enum bq27xxx_reg_index {
 	BQ27XXX_DM_CKSUM,	/* Block Data Checksum */
 	BQ27XXX_REG_SEDVF,	/* End-of-discharge Voltage */
 	BQ27XXX_REG_PKCFG,	/* Pack Configuration */
+	BQ27XXX_REG_CHGVOLT,	/* Charge Voltage */
 	BQ27XXX_REG_MAX,	/* sentinel */
 };
 
@@ -500,6 +501,7 @@ static u8
 		[BQ27XXX_REG_SOC] = 0x2c,
 		[BQ27XXX_REG_DCAP] = 0x3c,
 		[BQ27XXX_REG_AP] = 0x22,
+		[BQ27XXX_REG_CHGVOLT] = 0x30,
 		BQ27XXX_DM_REG_ROWS,
 	},
 	bq28z610_regs[BQ27XXX_REG_MAX] = {
@@ -835,6 +837,7 @@ static enum power_supply_property bq27z561_props[] = {
 	POWER_SUPPLY_PROP_POWER_AVG,
 	POWER_SUPPLY_PROP_HEALTH,
 	POWER_SUPPLY_PROP_MANUFACTURER,
+	POWER_SUPPLY_PROP_GAUGE_VOLTAGE,
 };
 
 static enum power_supply_property bq28z610_props[] = {
@@ -1925,6 +1928,8 @@ static void bq27xxx_battery_update_unlocked(struct bq27xxx_device_info *di)
 		cache.flags = -ENODEV; /* bq27000 hdq read error */
 	if (cache.flags >= 0) {
 		cache.capacity = bq27xxx_battery_read_soc(di);
+		if (di->regs[BQ27XXX_REG_CHGVOLT] != INVALID_REG_ADDR)
+			cache.charge_voltage = bq27xxx_read(di, BQ27XXX_REG_CHGVOLT, false);
 
 		/*
 		 * On gauges with signed current reporting the current must be
@@ -2211,6 +2216,9 @@ static int bq27xxx_battery_get_property(struct power_supply *psy,
 	case POWER_SUPPLY_PROP_MANUFACTURER:
 		val->strval = BQ27XXX_MANUFACTURER;
 		break;
+	case POWER_SUPPLY_PROP_GAUGE_VOLTAGE:
+		val->intval = di->cache.charge_voltage;
+		break;
 	default:
 		return -EINVAL;
 	}
diff --git a/include/linux/power/bq27xxx_battery.h b/include/linux/power/bq27xxx_battery.h
index d56e1276a..235e762ad 100644
--- a/include/linux/power/bq27xxx_battery.h
+++ b/include/linux/power/bq27xxx_battery.h
@@ -49,6 +49,7 @@ struct bq27xxx_access_methods {
 struct bq27xxx_reg_cache {
 	int capacity;
 	int flags;
+	int charge_voltage;
 };
 
 struct bq27xxx_device_info {
diff --git a/include/linux/power_supply.h b/include/linux/power_supply.h
index 623360c1b..0da5946f6 100644
--- a/include/linux/power_supply.h
+++ b/include/linux/power_supply.h
@@ -182,6 +182,7 @@ enum power_supply_property {
 	POWER_SUPPLY_PROP_MANUFACTURE_DAY,
 	POWER_SUPPLY_PROP_INTERNAL_RESISTANCE,
 	POWER_SUPPLY_PROP_STATE_OF_HEALTH,
+	POWER_SUPPLY_PROP_GAUGE_VOLTAGE, /* bq27xxx: gauge Charge Voltage (mV) */
 	/* Properties of type `const char *' */
 	POWER_SUPPLY_PROP_MODEL_NAME,
 	POWER_SUPPLY_PROP_MANUFACTURER,
-- 
2.43.0

