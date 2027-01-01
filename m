Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790387;
	b=j83QzH9f8rMvrLjDf+JiPBjjA8VJee6mbCACUApbxgIapywYJ5FGc6EmxT2zTbYQH5Rc
	 FpCUOqCFxIJlG0vZ/Nr/LE5Mj3aQBLmQoR7X4kiHN1P9Ye4m3TKYzfL1ANAUbNPm7WpUU
	 mwaymTdwFT0kDxF7DbP7b5SXx4mTZcRq4a41xO7/oPHBsdFZcR/jsdxtVYwr3U1UpFDZH
	 nSkt4wEVf6u1ScPvStL/KZdrqLBLFUlKEUPTVSuSxlDzn8DZJhPLTAJpn0VKr0LqX7FCH
	 l9hZsvSChl35d0jNS+pUstpdbaAImKux+JmvrWL+J/kWxU4y6JJDyrG84hCI1WF0tqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PgzZsAKfBWRjAFrygND+28ippvSbng55TBEoJdse+SE=;
	b=x9FrmBlqvUJnpWWWfLA/pgLXASq/+E4ZFhikooZfEYlAiehkhDH4moSV0tVRJg9lUa+8
	 6uBHJL+pIlq+oRrKz+ISfx/SBQ0u+fkJcKnXewo1cY+IZ4FOmK3f7GshL4JP0uBL5fB8+
	 IkZziuzQgwj/DCnsXnqFRY7RYXoy2bQG15ygy4tOkWCYDMpmiVus8g3V+gppXLkNWYJVV
	 QgDOzy1FQdq/5vy78fz5aK+VYzjUTQTEYnygiJ9Yods54qzWWN6SwjdRz/V/yF6lxs1yb
	 Ai4X24uYSUIkNFmhA/YdrsEEbKUX8Qvs1sapePVcNfzGJ4tKBMlDbE8/Q8g2VxToZTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e31jRY9O;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC90F606A683
	for <linux-pm@vger.kernel.org>; Fri,  1 Jan 2027 07:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC90F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e31jRY9O
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c5c110dab9so7593038e87.0
        for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 23:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790384; x=1799395184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PgzZsAKfBWRjAFrygND+28ippvSbng55TBEoJdse+SE=;
        b=e31jRY9OgHxq9aBEGskcxaDhcjDdqJ5AlYUNSolE1ptWAm5JIIB29D+mAqhAEaf3Vq
         Y4yz2n37UHwYFbHuauEXhhpZCXreT41Rg5WNYH7yn97CTfdpC3773HJ+Pq4vlrFY1BMZ
         Avc/XB2T7GAs5kPd06aQOo05/gZYbBsAbp7VJjbwEa7Nqomny+tIyT2H1jN2T2IkBaPz
         V2jWBnGOMkR0rQFP70apq/sMUe4fvtWSVNnWod6kHvTiz3f6CWdJ232Y0A+PwdbzUIzF
         y4iFhRLhZN4G02UkztPS51p5D7OsbNfrVUjgKFgpt0t5P7lnWX4Bp/V6ar17+SaZZ7KJ
         raXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790384; x=1799395184;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PgzZsAKfBWRjAFrygND+28ippvSbng55TBEoJdse+SE=;
        b=iJdt5t6PkzsZjWHAOMJ8oNNt+67RixLe+ZhN8TKBY378pCZbuAhVKyjYON022RBZ7f
         0LJd6L2Vvip2K9WwuW5UjPkMeiL/r4CLhTUkcp8Iu1dN3Ez9mrxLiR0mQkHV7MPRfc91
         6WMGgenQgzMe08O4s+0/o8bsOAzIKBmr7VyQAcElBesZ5cVLVGXrpkxp53GxWubldlpi
         PKYiJiLotQ/PmBgje7grlxyBjVT9d76tz5ECJbRZ4znVINFJBXQgCuPPfnRRuu0NnEvS
         hVtwanB9FkeAp2SaGmIO7Vfrd61JscpIXSbwNNcE7IcVTVvIeUZh6963FdCMOCbOoXd+
         x/Zg==
X-Gm-Message-State: AB4q+uHZ9knRZ78R+l8VLDmToF0vG2yNZ7rTxyaTnDlnh8t25uHDNBao
	7FmsMtKQMe/SkGGtZVo3+iU+uCXaw+AFNTYVBy6R4SRPCpCslnFv/qiD
X-Gm-Gg: AZFdTZfKXAsdt8q9yFQjKENihExXDGa24v9MMsfLKFCR17bCjXTbWZ1AQuZpFSfrW2L
	7wJ5Ix+wvlyMlvtDo34+XCJxPczGo7TV2ZAiAV2MGHCXYPS8fqUUDpI8WtF9Ynxy/0Ov8rAc3KN
	5ITxco6xxDmPbzpkoaqlFBxm50korU3dxiOh5IrIngSDEDMddkKEnB7igTUAABXhlywQ+CYIXua
	NHgvS+BW2WhQX7enEQU4okOkDz/EAu1Ffzd8cAG1fxO+15DYbg43GmOtyeo7qj9HRn/hJiWd8E2
	4aJQvQsAAilEsyr8y+iCobC7O/4k/64Z1poQ4/qyk/x4x5qLvB2+SwTtZequBeeEdg7JuAMmXXW
	Ng8h7u4P9akFPXvGpM4hGNlmKSpTcMFUXrMeCkBY2QC65gz0YEzz+KxLpEddY9INqGE42dv+PRC
	tGO/O+BiQZdZz5ywCx4pxDVKJjuN2tlXtqDa4cX7JWJ/E2YjsNREKYxvOT2avqFa9fYvRXWyqiY
	eG1pms85bs4ztfe3kHBKe2LHRcfdALG77rwiE7ZnWN98bgfkmetrVuz4GBw3dSJB+NccWpT1huI
	BtmW8x1fWL8Dv9HMxnG3mfPMP7+xOsdgJjfpH02ru7biBeVW4wM=
X-Received: by 2002:a05:6512:4207:b0:5c5:ac2e:df1 with SMTP id 2adb3069b0e04-5c5ac2e11cbmr5719454e87.17.1798790384451;
        Thu, 31 Dec 2026 23:59:44 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.59.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:59:44 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] power: supply: rt5033_charger: report charger property read errors
Date: Fri,  1 Jan 2027 11:45:56 +0400
Message-Id: <20270101074556.324-1-liu1298662399@gmail.com>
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

RT5033 charger property helpers do not check I2C read errors for
status, charge type, current limit or charge voltage. They can use an
uninitialized register value while get_property() returns success.

Return each read error through get_property() instead of reporting a
value from the failed transfer.

AI helped review and draft the changes. QEMU injected read errors into
get_property() without charger hardware.

Fixes: b7653853d5b1 ("power: supply: rt5033_charger: Add RT5033 charger device driver")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/power/supply/rt5033_charger.c b/drivers/power/supply/rt5033_charger.c
index 5d5419807970..3dd88bee3116 100644
--- a/drivers/power/supply/rt5033_charger.c
+++ b/drivers/power/supply/rt5033_charger.c
@@ -44,12 +44,14 @@ static int rt5033_get_charger_state(struct rt5033_charger *charger)
 {
 	struct regmap *regmap = charger->regmap;
 	unsigned int reg_data;
-	int state;
+	int state, ret;
 
 	if (!regmap)
 		return POWER_SUPPLY_STATUS_UNKNOWN;
 
-	regmap_read(regmap, RT5033_REG_CHG_STAT, &reg_data);
+	ret = regmap_read(regmap, RT5033_REG_CHG_STAT, &reg_data);
+	if (ret)
+		return ret;
 
 	switch (reg_data & RT5033_CHG_STAT_MASK) {
 	case RT5033_CHG_STAT_DISCHARGING:
@@ -79,9 +81,11 @@ static int rt5033_get_charger_type(struct rt5033_charger *charger)
 {
 	struct regmap *regmap = charger->regmap;
 	unsigned int reg_data;
-	int state;
+	int state, ret;
 
-	regmap_read(regmap, RT5033_REG_CHG_STAT, &reg_data);
+	ret = regmap_read(regmap, RT5033_REG_CHG_STAT, &reg_data);
+	if (ret)
+		return ret;
 
 	switch (reg_data & RT5033_CHG_STAT_TYPE_MASK) {
 	case RT5033_CHG_STAT_TYPE_FAST:
@@ -101,8 +105,11 @@ static int rt5033_get_charger_current_limit(struct rt5033_charger *charger)
 {
 	struct regmap *regmap = charger->regmap;
 	unsigned int state, reg_data, data;
+	int ret;
 
-	regmap_read(regmap, RT5033_REG_CHG_CTRL5, &reg_data);
+	ret = regmap_read(regmap, RT5033_REG_CHG_CTRL5, &reg_data);
+	if (ret)
+		return ret;
 
 	state = (reg_data & RT5033_CHGCTRL5_ICHG_MASK)
 		 >> RT5033_CHGCTRL5_ICHG_SHIFT;
@@ -117,8 +124,11 @@ static int rt5033_get_charger_const_voltage(struct rt5033_charger *charger)
 {
 	struct regmap *regmap = charger->regmap;
 	unsigned int state, reg_data, data;
+	int ret;
 
-	regmap_read(regmap, RT5033_REG_CHG_CTRL2, &reg_data);
+	ret = regmap_read(regmap, RT5033_REG_CHG_CTRL2, &reg_data);
+	if (ret)
+		return ret;
 
 	state = (reg_data & RT5033_CHGCTRL2_CV_MASK)
 		 >> RT5033_CHGCTRL2_CV_SHIFT;
@@ -520,32 +530,36 @@ static int rt5033_charger_get_property(struct power_supply *psy,
 			union power_supply_propval *val)
 {
 	struct rt5033_charger *charger = power_supply_get_drvdata(psy);
+	int result;
 
 	switch (psp) {
 	case POWER_SUPPLY_PROP_STATUS:
-		val->intval = rt5033_get_charger_state(charger);
+		result = rt5033_get_charger_state(charger);
 		break;
 	case POWER_SUPPLY_PROP_CHARGE_TYPE:
-		val->intval = rt5033_get_charger_type(charger);
+		result = rt5033_get_charger_type(charger);
 		break;
 	case POWER_SUPPLY_PROP_CURRENT_MAX:
-		val->intval = rt5033_get_charger_current_limit(charger);
+		result = rt5033_get_charger_current_limit(charger);
 		break;
 	case POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE:
-		val->intval = rt5033_get_charger_const_voltage(charger);
+		result = rt5033_get_charger_const_voltage(charger);
 		break;
 	case POWER_SUPPLY_PROP_MODEL_NAME:
 		val->strval = RT5033_CHARGER_MODEL;
-		break;
+		return 0;
 	case POWER_SUPPLY_PROP_MANUFACTURER:
 		val->strval = RT5033_MANUFACTURER;
-		break;
+		return 0;
 	case POWER_SUPPLY_PROP_ONLINE:
-		val->intval = charger->online;
+		result = charger->online;
 		break;
 	default:
 		return -EINVAL;
 	}
+	if (result < 0)
+		return result;
+	val->intval = result;
 
 	return 0;
 }

