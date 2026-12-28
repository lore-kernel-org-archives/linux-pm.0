Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474636;
	b=Cm0Pm6IsgRimMkFUtV/EQCRmPsMzcRbVof64gwv8IcjzDS1eO862NuUO+DjVvOCek+UL
	 WK65DI1Gss71Q4IkR+P0OxoZdfrMCabte/0GC63pnrf+gsP3kHU/mzrmE6lbkFb0XM2sh
	 g6Tg+6hDHiEvAV6zTIuurwIyOUofqYAnJ2SEQwJpw+7mC29pI1NO0UCX5Q/DxEaCWYFcc
	 9uC3jdxF1ra8X4xG9O0q9Ed6YFlUzbmfKXrcTTHzsoriHYWgC9tHHQJLkfX/yNT+FtVij
	 FkdPu/YIMUTpdEOreA0LcR5SbrJZE4sO2rjC7yNXNxw+GR6HfB3QqQmMEhyb7jlmuYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474636;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=XBvHyd6AWjDAZvD7OGWCHOJZuXqHY+7crMHYNiRxntw=;
	b=4oczm+6okMHLrwqRWnlv9GA9hdD2SQRv6JyjQ/9MJl+2FwNnMNyEz3U1QWLwLAgLudNa
	 sTofDSAQDFLMw+m+cGVBNRNoeeBh4mBILFanNjgwr2jpx38A+A9goAMwrZaSSEDb80s1T
	 KhnbcJw/gfR2WdVGfijONtJ3QD8KJG6WtkvguEuZNg9pesPfonn1OrFdmFGZOFqziJpUs
	 y3/gtxHa0yrXz9fm0A8kcITUImkZPQnTNEOqhixkjM4DoxEhW7XhH7vjcJgpyv8FQUWuA
	 5OXk0GyJXFWV0STxSExWemrFr0lDiGOybh6c6OXpgsXZW7MvCag+vUtnkgUSR/6VGwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EfULHykO;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA127606A31F;
	Mon, 28 Dec 2026 16:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA127606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EfULHykO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=XB
	vHyd6AWjDAZvD7OGWCHOJZuXqHY+7crMHYNiRxntw=; b=EfULHykOaAnMP2Vt3X
	PsSKo7ojGWUvS6DR8wre/9eZSH2vMS3ZErBRE1yUFJEysDgMgZRrO/1v1KPZxknl
	AaGr4jBuz4TMESM88vsRP3Gg2OFvDtuDjP0C0Zna5iTNfq/9P7grTDBCbq3THn9M
	SnJxh57CF4SopC+BehkmPVpn0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wAnFzl9izJrM1fkSA--.62124S2;
	Tue, 29 Dec 2026 00:17:01 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: sre@kernel.org
Cc: pali@kernel.org,
	casey.connolly@linaro.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] power: supply: bq27xxx: expose the gauge charge voltage
Date: Tue, 29 Dec 2026 00:17:00 +0800
Message-ID: <20261228161700.6363-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-v2-05-power-cover-20261228@163.com>
References: <river-v2-05-power-cover-20261228@163.com>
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
X-CM-TRANSID:_____wAnFzl9izJrM1fkSA--.62124S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJFy5Ar1xXFykur1rtr1UWrg_yoW5ur4rpF
	Z8CrnrCw40vFyUAFyDKF4293y2g3yqgrW0k34xG342y3W7Jryvgas0qrykKry8Jr4ruF4I
	ga43t39rCF17Gr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jIQ6LUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6x1pbWsyi3009wAA3e

bq27z561 reports its charge voltage in register 0x30.  Add
BQ27XXX_REG_CHGVOLT to the bq27z561 register map, cache the value and
expose it as POWER_SUPPLY_PROP_GAUGE_VOLTAGE.

The Y700 charger policy uses it to select the Lenovo EXFG
battery-maintenance FV/recharge step.
Signed-off-by: River Zhou <riverzhou2000@163.com>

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

