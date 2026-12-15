Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343968;
	b=XafeF5M6ZW/uMKqHV9isI1WQa/tdp2JnwSWcdEp4OoG0tB+GWG5x3bgSf6DpvoULLoHj
	 c2RU5PO3C1p6sI+S4jfmQG9rLCQ9qaA1uj/CFVvLhIIbhr/1qzdp586rDMzDgor0jwkdl
	 qdxw8Z45oiNxjlb1p5XBeWsZZnCaWb16UKN9pIAEGTaIXYy553xMvK61EGjVwuvNAxDpV
	 6T3DnTgIICu3GIE0M3jbiQYzDuQx16bqN55ALYkpbknb9jbw0ehlTA0OfbML0kKGMFwTS
	 GBgKX1uwPnIWQSGe3hb1RLLLUD1uSp14oA8rIDBLb3f39VqoblZpSFf5XlD/OuHgZ4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LdRGna1zq3iTM0dfVbmEvpd7yfGzWk03lNS8g3/qHsc=;
	b=hOlP3WmehrI8xqJ75s2uhPvwYMP1jhsiPygeW73QcaWyivrwo8G4eg2/AtCX0not/ZQA
	 tVPV0zUwOspotu4gFv4eG9bceep4ZaesR2SgXFRBndHrZbZRib/Y0+R+ZFXES+fnc4aND
	 PpUjHRn8TNzEvaCuMppekH3e7Ao4dlDm/VDE0RK9efjmp4ARVklOzFKlTA07SsfcCxh3o
	 rqirvulPF8OHqKjP9EsE3hrt2bOZnbNNSK5XKIUxsuRsrTzoszH2lEeXtOxyIjy7Jrbha
	 1HGnNTZgYUmwJ6dgrWA7CszAq4FBTDiRcy0oJZWGgaYowxsy8kpbbgWclSwj+M+MePQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPfyP1Hq;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D06606A324
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03D06606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPfyP1Hq
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso419422a91.3
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 06:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343967; x=1797948767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LdRGna1zq3iTM0dfVbmEvpd7yfGzWk03lNS8g3/qHsc=;
        b=NPfyP1Hqfje8p8wZwyPgudR+vyVbGNLrryq9uoaH7IxbNOXodj3fI1Y1LBaUcICcDv
         rtMmaJGyZ2Uk9E9GEYzlhD5Gj+QWo80s8xjBTMRs9KH3jSt7c4JZ2vS7qIlX2/lk3z6A
         Sb3FR+k0olNPCgzpryhswJQYFxLcqV26zA+LSIkJPl1NAvyZL3J1mSjY5GSGFCIwuSP7
         9VwM9qMI/xyGywVeiLTm0gw6/QkLpHRmraV/mCbsxjKxgbyIPxvGmJc3LDcjfdcPoS0h
         vnz7c2M6v/By4DtnUyk9IV2w7cfsR20eilDuIdsxfwCkXrl2E84fI1+7YE8Sg6No0u//
         dbIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343967; x=1797948767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LdRGna1zq3iTM0dfVbmEvpd7yfGzWk03lNS8g3/qHsc=;
        b=hMLPRa9N841+KZTa5zqVR83UcmSXgMD86xlYc+ir1wS6ihWsltLR3rKNhG9xs5HsUJ
         Hi5YCx62KMwfnibBIxGEMFzE1VhgfM6cGech0hLhWcHiVRSbTsZEZh+vuTUVEOf3SQ94
         Uqa3JDhmqu2TNmL9IBC+bYfQBXzy7G5/Ba1Dp6nc/y6AgKYypjf69/dYLrlTaG+FTZGS
         Ad3WaZyqj3KpFwRD6CMDLSI6xzNyx1/JdALKWG4xUuq5rEZ0elRfDeN+1jbqOO3jAvh+
         raG20SzfFISjyvO+9MdYA9fPr7UQycZJQrS+gZiu/6rG5m/N3q51wjT7Drd9XRGr4YmY
         p+mQ==
X-Forwarded-Encrypted: i=1; AL+hErFwq5cbXmhoCDWjR2JB4U4Y32phV8P/xuY5HzJfuvO7fphQ4nR4aSxDIOXLdNNI21vE/2Eh7LjhvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHsYL5TLL3ksXBj4YqxAZW6PVLyq0Sh7dVxOzB/H+ArdKI8QybW
	H1lMgNLylw8SHvPN9QMqgE65AVECowqxGHxlJ2kG9+9YK6KY+6GYNlF7
X-Gm-Gg: AZFdTZcwpbfGVw22r2gKpat7TI1jr2uWSGZvpiVwaMZ9l9tzn7+oxW7Ez9cuojkN/ZS
	h1GAXLMtQmFQyd6JTMfhcfrycdQFvVXZ5HEN6wSbAiuJ9wRC1Kqnys7BUb/bb7DuIvLJrNSQytC
	sNtSjgLqoaiAT+Y49TlAGzbhLsmLAMrov30TeD3GaBA1XQQQOja8K+pDdJZXkiPSoaEJdy3gQZA
	a18biiUBewiVjfLntt0pdskcsK/u8ye/4xeGiA8EGSihBEfKGAVvqQngQLTAc+bBsg4wPrtbhBp
	d6HwJPdlXj8/nrV+VpKEPdkiD1mF9oibxA/b20mclx2lQbuuIlPiIWpC2PfwzAjEafnc1p+1pkY
	O7FSoThPtLyE+6Ut+mNTIEFzZoTm3FYuEh49smxyghmLj45oS+ZGzi6gnbW+Lp83lG8li9/eIB9
	Ktku6WlX6+dXtmwYH0ZSU35Qj7m1jAHfwTLzvALd1vUZ7yf8gG3qMTqDD6QliiNtyRNA5R3JCEI
	5uYCrdvOWKbbnj1kQ/pa2vasCSZaUca5mEMGvyYnyK2ELhGWOgXdCyZqmF8Kpb6NgkL1JLAqwoF
	M9Ac8ofFSEWaASkMHG6q64wuGyzaT9rewwPrgrx5kNjbL5Kwk+A9eQbu0ABGJkxIWmbNXrhWiY8
	Xjg==
X-Received: by 2002:a17:90b:2550:b0:3b8:b7c8:a867 with SMTP id 98e67ed59e1d1-3b8ea025870mr8138910a91.35.1797343967301;
        Tue, 15 Dec 2026 06:12:47 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:46 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v3 4/8] power: supply: bq257xx: Add SC8886/SC8886S support
Date: Tue, 15 Dec 2026 22:12:05 +0800
Message-ID: <20261215141210.617139-5-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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

The SC8886 and SC8886S report a Southchip manufacturer string instead of
the TI name, and their charge voltage DAC is 12 bits at 8 mV per LSB in
bits [14:3], while the BQ25703A uses 11 bits at 16 mV per LSB.

Select the manufacturer from the device type at probe, and add the
SC8886 chip info with get/set selectors that program the charge voltage
using the finer 8 mV step. Both parts share the same charger
configuration and differ only in their manufacturer ID and OTG voltage
range.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/power/supply/bq257xx_charger.c | 68 +++++++++++++++++++++++++-
 1 file changed, 67 insertions(+), 1 deletion(-)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 569608bc0d6a..0876886a0b10 100644
--- a/drivers/power/supply/bq257xx_charger.c
+++ b/drivers/power/supply/bq257xx_charger.c
@@ -69,6 +69,7 @@ struct bq257xx_chip_info {
  * @vbat_max: maximum charge voltage (uV)
  * @ichg_max: maximum charge current (uA)
  * @vsys_min: minimum system voltage (uV)
+ * @manufacturer: charger IC manufacturer name
  */
 struct bq257xx_chg {
 	const struct bq257xx_chip_info *chip;
@@ -89,6 +90,7 @@ struct bq257xx_chg {
 	u32 vbat_max;
 	u32 ichg_max;
 	u32 vsys_min;
+	const char *manufacturer;
 };
 
 /**
@@ -494,6 +496,28 @@ static int bq25792_get_chrg_volt(struct bq257xx_chg *pdata, int *intval)
 	return ret;
 }
 
+/**
+ * sc8886_get_chrg_volt() - Get the maximum charge voltage
+ * @pdata: driver platform data
+ * @intval: maximum charge voltage value
+ *
+ * Return: Returns 0 on success or error if unable to read value.
+ */
+static int sc8886_get_chrg_volt(struct bq257xx_chg *pdata, int *intval)
+{
+	unsigned int reg;
+	int ret;
+
+	ret = regmap_read(pdata->bq->regmap, BQ25703_MAX_CHARGE_VOLT, &reg);
+	if (ret)
+		return ret;
+
+	*intval = FIELD_GET(SC8886_MAX_CHARGE_VOLT_MASK, reg) *
+		  SC8886_VBATREG_STEP_UV;
+
+	return 0;
+}
+
 /**
  * bq25703_set_chrg_volt() - Set the maximum charge voltage
  * @pdata: driver platform data
@@ -543,6 +567,25 @@ static int bq25792_set_chrg_volt(struct bq257xx_chg *pdata, int vbat)
 	return bq25792_write16(pdata, BQ25792_REG01_CHARGE_VOLTAGE_LIMIT, reg);
 }
 
+/**
+ * sc8886_set_chrg_volt() - Set the maximum charge voltage
+ * @pdata: driver platform data
+ * @vbat: voltage value to set in uV.
+ *
+ * Return: Returns 0 on success or error if an error occurs.
+ */
+static int sc8886_set_chrg_volt(struct bq257xx_chg *pdata, int vbat)
+{
+	unsigned int reg;
+	int vbat_max = pdata->vbat_max;
+
+	vbat = clamp(vbat, BQ25703_VBATREG_MIN_UV, vbat_max);
+	reg = FIELD_PREP(SC8886_MAX_CHARGE_VOLT_MASK,
+			 vbat / SC8886_VBATREG_STEP_UV);
+
+	return regmap_write(pdata->bq->regmap, BQ25703_MAX_CHARGE_VOLT, reg);
+}
+
 /**
  * bq25703_get_iindpm() - Get the maximum set input current
  * @pdata: driver platform data
@@ -962,7 +1005,7 @@ static int bq257xx_get_charger_property(struct power_supply *psy,
 		break;
 
 	case POWER_SUPPLY_PROP_MANUFACTURER:
-		val->strval = "Texas Instruments";
+		val->strval = pdata->manufacturer;
 		break;
 
 	case POWER_SUPPLY_PROP_ONLINE:
@@ -1211,6 +1254,22 @@ static const struct bq257xx_chip_info bq25792_chip_info = {
 		.bq257xx_get_min_vsys = &bq25792_get_min_vsys,
 };
 
+static const struct bq257xx_chip_info sc8886_chip_info = {
+		.default_iindpm_uA = BQ25703_IINDPM_DEFAULT_UA,
+		.bq257xx_hw_init = &bq25703_hw_init,
+		.bq257xx_hw_shutdown = &bq25703_hw_shutdown,
+		.bq257xx_get_state = &bq25703_get_state,
+		.bq257xx_get_ichg = &bq25703_get_ichg_cur,
+		.bq257xx_set_ichg = &bq25703_set_ichg_cur,
+		.bq257xx_get_vbatreg = &sc8886_get_chrg_volt,
+		.bq257xx_set_vbatreg = &sc8886_set_chrg_volt,
+		.bq257xx_get_iindpm = &bq25703_get_iindpm,
+		.bq257xx_set_iindpm = &bq25703_set_iindpm,
+		.bq257xx_get_cur = &bq25703_get_cur,
+		.bq257xx_get_vbat = &bq25703_get_vbat,
+		.bq257xx_get_min_vsys = &bq25703_get_min_vsys,
+};
+
 /**
  * bq257xx_charger_probe() - Probe routine for charger platform device
  * @pdev: platform device
@@ -1239,11 +1298,18 @@ static int bq257xx_charger_probe(struct platform_device *pdev)
 
 	switch (bq->type) {
 	case BQ25703A:
+		pdata->manufacturer = "Texas Instruments";
 		pdata->chip = &bq25703_chip_info;
 		break;
 	case BQ25792:
+		pdata->manufacturer = "Texas Instruments";
 		pdata->chip = &bq25792_chip_info;
 		break;
+	case SC8886:
+	case SC8886S:
+		pdata->manufacturer = "Southchip Semiconductor";
+		pdata->chip = &sc8886_chip_info;
+		break;
 	default:
 		return dev_err_probe(dev, -EINVAL, "Unknown chip type\n");
 	}
