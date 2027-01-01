Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790434;
	b=HSxzzrxtNuRtm0bS774hckrz8G/IutH+wKIn8CrMp3bfXBXDe57IZGByaTSL0m3z3mzh
	 2/7zpZiU7dVJFQYUiBR2ynt6KvqtKjF1LrMZTsKpEFKx7DjSz0n5ADU7TOENvX+l8f4y1
	 TkNnHlUdP+kbGPiK8Vt1rYGOm3+YanldGCqFsx1B+kAOm+NczJ5DqGkOI3Ba6yVlkOyeW
	 BIetWO8TteAhYMlVRBs2hyFoL9A91U56vT/R/Ycn89r8QtliQESne70E7REz/kfqRuXpn
	 jCFiAQv4McvzcOovjO1/DkWwimtO0a61vppan/1FF5pTvWzMh0e5pLus0fu62lYXlWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3IAVK7np3IQB+CMUaZNKlPYOLRVSXj5YfWr3Is2qCGo=;
	b=eUvaRq2eFCECjK4Qx2WFppUxIqUMLnQ3xznj8P+0FZh3SYH1F7EjHH7RYaOcz9J7KhUF
	 CYzUDoX/K+x0VkiL9aGaAQ8mpld8h7C/NE3iZwoCnPm/tleo9xhIxBxFIqq6uC13tqSF9
	 b1vS4d/2XCIRP1fYzqLRzwNyLaleJ/lCkq2evEN8rL/tIa7CjVAORFAiphp1qnrdlHvKR
	 7y5w4Q6pRE1523T2EV5FXFz5WOR2RjJbdsM8gRgm0Rd/s4MgDZDm7uFAve+8jKYEEOti4
	 ZKPrzwQk4DMJ/S3Vl6GKG6HT86yCRX0oy6bj3w0ol2OeqBtVRM02UoxE106ty4PjUpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mr3vL8bm;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6B2606A684
	for <linux-pm@vger.kernel.org>; Fri,  1 Jan 2027 08:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D6B2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mr3vL8bm
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3c2e8ed67acso62233851fa.2
        for <linux-pm@vger.kernel.org>; Fri, 01 Jan 2027 00:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790432; x=1799395232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3IAVK7np3IQB+CMUaZNKlPYOLRVSXj5YfWr3Is2qCGo=;
        b=mr3vL8bmgdPacIVZ/ZflDs3jzyKAwiIur+EITwtaDasXdD941/mrEeZ6Y50EvqDoHe
         LwCLdy23/8ShrGU9d2egaeshcUt1siBFrsijvNyD5MYmTStxHn4fuj3po0XH+63m/IXT
         AETSX1wlA7gAtyRD6UxZ2Lo3pNq542nWFy1/tLJNvtD332SEWhVFf/4kphwqENk+MUOZ
         h4wMAw5EkQYjhFP2DrEj/BTLXjMZmIdShVhPx8dTDA6CmRdat+JXaj7wuWyYY+o7BJfq
         StICbuHpMnxwpo5Eiol+pHnzy8aafFHqBRJ88elSgbvu2ixserV1xn6YrzwoRYkMb47f
         WaJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790432; x=1799395232;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3IAVK7np3IQB+CMUaZNKlPYOLRVSXj5YfWr3Is2qCGo=;
        b=ue79P3UBBsxnaKVmlgRcVTuer5gYcNCIJqH1E6j+gqyAhgYx59hp5K1n1kXLA52zAQ
         Ko0yrYASyxfffVfrsia34C95q/X8JNa/IWFv7ht0BAwG1wXiLCgdPTc7M9oLcC7TSjAW
         mXyaLOvK0W+81Wr4TqBr49t0cLoj5SNWKzlcBvM3pUVwLSdw6+UCvdv93KyFnUotCRUL
         HzV7kgTn6DlrZfN8sp7w0LGSUqJGIm4/JKNwaqL7wakWT4rK6Pe643ekg0DbRMT+hvz6
         NgwcZHdj/Y2krEUvbAyFNygkNfLWwp6hwhHlI++SC+HrrW2k19pyH40eSlV6k5v2M3sx
         kJ3A==
X-Gm-Message-State: AB4q+uEjCw+Yxko1lGuc6G5SC02bIT+g7cU60yLq1OmT/+4e1zmE7y8o
	P6wAoz/qHwWntPCW6XUtFwkif6uuaEfhz66wovg9ip2/ZvT+Zec67TN5SiOADb1GZqK0xg==
X-Gm-Gg: AZFdTZfBqG4pNyN9mjMlvtJyJVsQrMwD5fji8j/VU1VME3idxrxPqU4/Ebjajy+agTL
	0Dyxyw/jqCGRCtiTxYKTQIJRku6oRUGp/Cou6BNKrN0MX4QBNw/RDltqmuMBCjF+TaPPSOhoOMU
	gkynk9zP3BKkD3Qow6++6wIf+zxDTZN87HCUcSYR4OmalIH7GlbqKphQwvwgdhbSKt+NLYXPO5M
	NgLOPUNW2T2imlhyTMQLvahDjkXeieUvvSW6UoKqJBfhwOhbhg+G6KX4TI5zM3J23OaXfRKePFI
	DyQB1zUzDi/xmmKwxoLUC2lHep/wAslbgyW7CDRCMOM4eBzCHjd36XVD4OZcbZSyFwOoCSyPXM0
	CsxikEVNRhM2LM1lxjfJzLlnmJhrYa6bB7mJYkl3eMZxWnC8flFUkzwHE3XwGEuZ5aPdUNEx8UG
	009akSltNdLoFHexnngwrUeYRVgWwaZvtt/fneVbrNzYPRl9Shqb3z4JVfkZkcnt+evn8UEn7+V
	PXj33bN93r/RvoCSea09OgbYlAdPImgAplLwHB/wKrRXjVkD0Kxl9I4dVAdMn0DoyJXNXBG4jIJ
	Phnoi664j5IFEhD1m4h7/a4QeTFj4gdyNs4K8QlB58O+xLk65dBi
X-Received: by 2002:a2e:be06:0:b0:3c3:ec5a:60e9 with SMTP id 38308e7fff4ca-3c3ec5a62c8mr61755941fa.19.1798790431488;
        Fri, 01 Jan 2027 00:00:31 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:00:31 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] power: supply: max77705: Propagate charger property read errors
Date: Fri,  1 Jan 2027 11:45:57 +0400
Message-Id: <20270101074557.380-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Several MAX77705 charger getters use register values after an
I2C read fails. The property callback can then report battery
presence, charge state, current or voltage from undefined data.

Check the nine affected reads and return their errors before using
the output values. The in-tree StarQLTechn device tree enables this
charger.

AI helped review and draft the changes. QEMU fault injection covered
get_property(); no MAX77705 board was tested.

Fixes: a6a494c8e3ce ("power: supply: max77705: Add charger driver for Maxim 77705")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/power/supply/max77705_charger.c b/drivers/power/supply/max77705_charger.c
index f9878358e53d..760c7a597221 100644
--- a/drivers/power/supply/max77705_charger.c
+++ b/drivers/power/supply/max77705_charger.c
@@ -153,12 +153,17 @@ static int max77705_check_battery(struct max77705_charger_data *chg, int *val)
 	unsigned int reg_data;
 	unsigned int reg_data2;
 	struct regmap *regmap = chg->regmap;
+	int ret;
 
-	regmap_read(regmap, MAX77705_CHG_REG_INT_OK, &reg_data);
+	ret = regmap_read(regmap, MAX77705_CHG_REG_INT_OK, &reg_data);
+	if (ret)
+		return ret;
 
 	dev_dbg(chg->dev, "CHG_INT_OK(0x%x)\n", reg_data);
 
-	regmap_read(regmap, MAX77705_CHG_REG_DETAILS_00, &reg_data2);
+	ret = regmap_read(regmap, MAX77705_CHG_REG_DETAILS_00, &reg_data2);
+	if (ret)
+		return ret;
 
 	dev_dbg(chg->dev, "CHG_DETAILS00(0x%x)\n", reg_data2);
 
@@ -174,14 +179,19 @@ static int max77705_get_charge_type(struct max77705_charger_data *chg, int *val)
 {
 	struct regmap *regmap = chg->regmap;
 	unsigned int reg_data, chg_en;
+	int ret;
 
-	regmap_field_read(chg->rfield[MAX77705_CHG_EN], &chg_en);
+	ret = regmap_field_read(chg->rfield[MAX77705_CHG_EN], &chg_en);
+	if (ret)
+		return ret;
 	if (!chg_en) {
 		*val = POWER_SUPPLY_CHARGE_TYPE_NONE;
 		return 0;
 	}
 
-	regmap_read(regmap, MAX77705_CHG_REG_DETAILS_01, &reg_data);
+	ret = regmap_read(regmap, MAX77705_CHG_REG_DETAILS_01, &reg_data);
+	if (ret)
+		return ret;
 	reg_data &= MAX77705_CHG_DTLS;
 
 	switch (reg_data) {
@@ -202,14 +212,19 @@ static int max77705_get_status(struct max77705_charger_data *chg, int *val)
 {
 	struct regmap *regmap = chg->regmap;
 	unsigned int reg_data, chg_en;
+	int ret;
 
-	regmap_field_read(chg->rfield[MAX77705_CHG_EN], &chg_en);
+	ret = regmap_field_read(chg->rfield[MAX77705_CHG_EN], &chg_en);
+	if (ret)
+		return ret;
 	if (!chg_en) {
 		*val = POWER_SUPPLY_CHARGE_TYPE_NONE;
 		return 0;
 	}
 
-	regmap_read(regmap, MAX77705_CHG_REG_DETAILS_01, &reg_data);
+	ret = regmap_read(regmap, MAX77705_CHG_REG_DETAILS_01, &reg_data);
+	if (ret)
+		return ret;
 	reg_data &= MAX77705_CHG_DTLS;
 
 	switch (reg_data) {
@@ -337,8 +352,11 @@ static int max77705_get_input_current(struct max77705_charger_data *chg,
 {
 	unsigned int reg_data;
 	int get_current = 0;
+	int ret;
 
-	regmap_field_read(chg->rfield[MAX77705_CHG_CHGIN_LIM], &reg_data);
+	ret = regmap_field_read(chg->rfield[MAX77705_CHG_CHGIN_LIM], &reg_data);
+	if (ret)
+		return ret;
 
 	if (reg_data <= 3)
 		get_current = MAX77705_CURRENT_CHGIN_MIN;
@@ -354,8 +372,11 @@ static int max77705_get_charge_current(struct max77705_charger_data *chg,
 					int *val)
 {
 	unsigned int reg_data;
+	int ret;
 
-	regmap_field_read(chg->rfield[MAX77705_CHG_CC_LIM], &reg_data);
+	ret = regmap_field_read(chg->rfield[MAX77705_CHG_CC_LIM], &reg_data);
+	if (ret)
+		return ret;
 
 	*val = reg_data <= 0x2 ? MAX77705_CURRENT_CHGIN_MIN : reg_data * MAX77705_CURRENT_CHG_STEP;
 
@@ -382,8 +403,11 @@ static int max77705_get_float_voltage(struct max77705_charger_data *chg,
 {
 	unsigned int reg_data = 0;
 	int voltage_mv;
+	int ret;
 
-	regmap_field_read(chg->rfield[MAX77705_CHG_CV_PRM], &reg_data);
+	ret = regmap_field_read(chg->rfield[MAX77705_CHG_CV_PRM], &reg_data);
+	if (ret)
+		return ret;
 	voltage_mv = reg_data <= 0x04 ? reg_data * 50 + 4000 :
 					(reg_data - 4) * 10 + 4200;
 	*val = voltage_mv * 1000;

