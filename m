Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747751;
	b=n8QUmZcVLwpjqQiO1DXLo0zg3yybgHDA/Rrl+VPykKyxWPFpdeiXeKwW0wLX1hF+9FqA
	 HiVxdM3laGqLtx990GnrMNFsnrCWIq56YMueSpuFH8ORcl+M48ik24Q8eSKZZN9fEv5ML
	 FZDf8oHV/BjnKu5p2WgBJnzVvwLNgsu4eHvrIAdicTzGlDsH8EqB3pi+Y2b1zhI6BshfZ
	 ABKswb2aTEEphO/9hP2t4nORHwrtRuzc0B9gvDv5QeQ+Al0osTGDhTB1ETIQ9+fE5AQyO
	 OHvOznBcsvSQHsDBGG6Avn94KKkxdZUVtYMlKjH96womEZsepJvbT8OL/l4DgxZ6s+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747751;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rpKTYW9fBvcxUmFWV8/O4UEyHG2N5TTCX6NGiniJ9JI=;
	b=ESB8S9TymmNjV+qEZVVJCcsHIXmy5mhphJ4c6K6QuoN9a8QGJZST5g5SL4WX/Y8x8WSe
	 bku00CvcLLpBQTdGXLEJOhh4Mmjn9nakltm5X1L8OahXnctkacFThTi3uR75oOEymoIRb
	 dXKNg+AQa3GMHSC5Ispw97yEdQV1XP6KLxPEgLOJnFieg0H0x3Fb5b5wGwChnpy9wmxf+
	 iQzw/NKmW7vEoxiU3sIgX57/G5VkU2Hq9dNAsoadkqbeiF85nFM31y8GZtWF10zmrun0C
	 giRwkPnkNQ3MhVJ0h+hNCN46bFtczbA1Wtu7L3d9bhHLTlb+L1MFpI1ASnOuOd1vK7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXs9I6yE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6AC8606A69F;
	Tue,  8 Dec 2026 16:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXs9I6yE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796747751;
	b=WfUFqCz2D41+YA5bFFc8LGcYp+XNLo1pfw8nRiu/9gZBX2SNdaLxg+MfUUgUH+Uv1ry4
	 LQA2mWZxGbnNxgZBhrnwrM3ozvsZbeJsJFEMEjdxyFWw5/SYsXzvHiRbTYLHbh7E39s2a
	 kv/UTHsd97IyIPgT+zR/2fJy2hH2eCgO6fOzlIcxgv2ozsERYtpjBpRJG3UaoW+NmYL8x
	 yFYH9wrpC07bHlVvqTIiCO8xCWAqnbqaJqqS9u7M2UuC+cEw/INsm5EgWd398gFyXqgDH
	 1ESQBwikNyqHkelbPlg+PF5nUZdMOWxOI9Ytr0Rpuj3ei0p6NlgJrb3ktlNSUmRYkIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796747751;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rpKTYW9fBvcxUmFWV8/O4UEyHG2N5TTCX6NGiniJ9JI=;
	b=M/2xBtI7XBb+b6uj519fLcVNnOx3+flH2kfCCpw3LZ30gC74uj9oSgBg4pADdivKxKih
	 an44SeXPgWz7P1I9z7XgYDw0TMofzQ4/H1Jh6K1Wf/FMNtCRDikva/wBspiFMHwkbJLIS
	 Bw53FTnyHmy5UxNfxCipmQagmXznwwua5SD0Yxmv6ARLfU/pF8cKLjhWgRRfSpIs0JlXq
	 /flhw6tO/bUVfM8Z7uuaRwlydsW6QpBr8Y0KyiTjh5BQuCyyyS50FUIByUABeNDXMExNY
	 qnnpWedOm8nHPzuWDUuv92sKvP+lhJp8AFU1apdnmfK+BUcpNuXBO0ok+W4MfAW/Eew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8030C1F00A07;
	Tue,  8 Dec 2026 16:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747751;
	bh=rpKTYW9fBvcxUmFWV8/O4UEyHG2N5TTCX6NGiniJ9JI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kXs9I6yEUcMKxV+Bd5GVbfLatB7WZ1vutZY1dX5iudku6oOpu8vNWiIytGDWd1k39
	 F9IRVMIn2YDLcN88grJFSjoWW+z8Uby4UOWFZSwFacX9rJhn7ky6yPnErErf/3Qg9V
	 aA6KF7Ifzz29n9VY5pOSE7/8AOCqeEvvdFEpdzn4bUGZJ4w1u/1HsKy/OAWZaPKSTR
	 NPNnopk9yf58s6pA18+MBEJiOHEVW/HQlbxcWKIE3ZogQhbxH5heofnDlYv6YIS/vC
	 9O/sHKQ1w8fP7zPhu6vQm43ktcya9Oh8paXkKUoaeCvP/7cm+XH6ESq1VBCl7OAulm
	 2+qfeFU5QSfsw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0D94C5141E;
	Tue,  8 Dec 2026 16:35:50 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Tue, 08 Dec 2026 17:35:49 +0100
Subject: [PATCH 4/5] power: supply: max1720x: fix current overflow and
 capacity truncation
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
Message-Id: <20261208-max1720x-fixes-v1-4-8fd6760bc8dd@ixit.cz>
References: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
In-Reply-To: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
To: Sebastian Reichel <sre@kernel.org>, 
 Dimitri Fedrau <dimitri.fedrau@liebherr.com>, 
 Dimitri Fedrau <dima.fedrau@gmail.com>, 
 Thomas Antoine <t.antoine@uclouvain.be>, 
 Matti Vaittinen <mazziesaccount@gmail.com>, 
 Linus Walleij <linusw@kernel.org>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>, 
 linux-pm@vger.kernel.org, stable@vger.kernel.org, 
 phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4531; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=px1ap+HYOnDCK1lY3uvYhGMiGsLUVCQEao0ecBCw290=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGDHkN7RJ7LdEkrdRNbCX6nDIjUvySGJHeOLCZ
 PxrM3feqHuJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxgx5AAKCRBgAj/E00kg
 cnlHEACkVpVzZn1pqhrcVxWnbFJ+acZtfOP75Y0aHoynBegJzMvzqT1ysW6+yUVG3fJSw+1MPnN
 j3sZ1mo9cO+eox2Nub0GcHXtbvx4WpGFU3IIgr7+ZG3xZvf+XVYOkbVXyuuS6U7LW1Ml5Ca1ONE
 a7JNcM7I5QaL6e3+c7jPJUg7qh/MUpsuRS20TPVenWKtyv4Obueghes3mqNI5BfTBgIRAx2+5W1
 cSXVO9vwb0wggjyep8ey0Cudc3/1lqGHtqqpF7l0WfJTl3TDSxHIpifdzWVlnCXoKWB/How6yt1
 HR6hksdqYoFVKQxYt+Vsm3KxMD8R/J/7Arm78viM3PL3jwJ9Str3AuZPabWh4Sau+KnlLsZT1ao
 46LG5UTVVfWDxS9+DgcH1UPFN93cpJv6I1fuRafdOxaybWcehGhcA/1EdjW+xIpNfKpLPSomaDS
 r7k3JxdDV6oH5wyS7/7AXE48xnzdgGt0ia2IJe7eGU4dtm9PdicKT5//Msdq6hSv5UGMZq0xVgQ
 qVTWBwnkgFpfFNY2YpjvQlH/c8/z4BPqj7xszx+Ef+FDs3H9akf3Jcf/y1Cd7nLorCEMamyBFnq
 rIF1I/s36Opabb4D5oHllnEiG7+voXbL4T+wSnUWZsSMyFjpfqSPQ3KTba7Or/h/vaRJ5tbAFhR
 NRRD+11i2ksCumA==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

max172xx_current_to_voltage() multiplies a signed 16-bit register value
by 156252 in 32-bit int arithmetic, which overflows INT_MAX whenever
|reg| > 13743 (+/-21.5 mV across RSense, i.e., +/-2.15 A at the default
10 mOhm sense resistor). The datasheet current LSB is also 1.5625 uV /
RSense (51.2 mV / 32768 -> 156250), not 156252.

Similarly, max172xx_capacity_to_ps() divides 500000 by info->rsense
before multiplying by the register value, truncating intermediate
results when info->rsense does not evenly divide 500000.

Use 64-bit arithmetic via div_s64() and div_u64() so both conversions
are overflow-free across the full 16-bit range and retain full
precision.

Fixes: 479b6d04964b ("power: supply: add support for MAX1720x standalone fuel gauge")
Fixes: 58ae036172b5 ("power: supply: max1720x correct capacity computation")
Cc: stable@vger.kernel.org
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 drivers/power/supply/max1720x_battery.c | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/drivers/power/supply/max1720x_battery.c b/drivers/power/supply/max1720x_battery.c
index 8109c73c0433a..0e4bb44de1039 100644
--- a/drivers/power/supply/max1720x_battery.c
+++ b/drivers/power/supply/max1720x_battery.c
@@ -5,16 +5,17 @@
  * based on max1721x_battery.c
  *
  * Copyright (C) 2024 Liebherr-Electronics and Drives GmbH
  */
 
 #include <linux/bitfield.h>
 #include <linux/i2c.h>
 #include <linux/limits.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/nvmem-provider.h>
 #include <linux/power_supply.h>
 #include <linux/regmap.h>
 
 #include <linux/unaligned.h>
 
 /* SBS compliant registers */
@@ -287,44 +288,41 @@ static int max172xx_percent_to_ps(unsigned int reg)
 static int max172xx_voltage_to_ps(unsigned int reg)
 {
 	return reg * 1250;	/* in uV */
 }
 
 static int max172xx_capacity_to_ps(unsigned int reg,
 				   struct max1720x_device_info *info)
 {
-	return reg * (500000 / info->rsense);	/* in uAh */
+	/* LSB: 5.0 uVh / RSense; RSense LSB is 10 uOhm */
+	return div_u64((u64)reg * 500000, info->rsense); /* in uAh */
 }
 
 /*
  * Current and temperature is signed values, so unsigned regs
  * value must be converted to signed type
  */
 
 static int max172xx_temperature_to_ps(unsigned int reg)
 {
 	int val = (int16_t)reg;
 
 	return val * 10 / 256; /* in tenths of deg. C */
 }
 
 /*
- * Calculating current registers resolution:
- *
- * RSense stored in 10^-5 Ohm, so measurement voltage must be
- * in 10^-11 Volts for get current in uA.
- * 16 bit current reg fullscale +/-51.2mV is 102400 uV.
- * So: 102400 / 65535 * 10^5 = 156252
+ * Current register LSB is 1.5625 uV / RSense (51.2 mV / 32768).
+ * RSense is stored in 10^-5 Ohm (10 uOhm), so multiplying by 156250 and
+ * dividing by RSense yields microamps.
  */
-static int max172xx_current_to_voltage(unsigned int reg)
+static int max172xx_current_to_ps(unsigned int reg,
+				  struct max1720x_device_info *info)
 {
-	int val = (int16_t)reg;
-
-	return val * 156252;
+	return div_s64((s64)(s16)reg * 156250, info->rsense);	/* in uA */
 }
 
 static int max172xx_battery_health(struct max1720x_device_info *info,
 				   unsigned int *health)
 {
 	unsigned int status, clear_mask;
 	int ret;
 
@@ -418,21 +416,25 @@ static int max1720x_battery_get_property(struct power_supply *psy,
 		val->intval = max172xx_time_to_ps(reg_val);
 		break;
 	case POWER_SUPPLY_PROP_TEMP:
 		ret = regmap_read(info->regmap, MAX172XX_TEMP, &reg_val);
 		val->intval = max172xx_temperature_to_ps(reg_val);
 		break;
 	case POWER_SUPPLY_PROP_CURRENT_NOW:
 		ret = regmap_read(info->regmap, MAX172XX_CURRENT, &reg_val);
-		val->intval = max172xx_current_to_voltage(reg_val) / info->rsense;
+		if (ret < 0)
+			return ret;
+		val->intval = max172xx_current_to_ps(reg_val, info);
 		break;
 	case POWER_SUPPLY_PROP_CURRENT_AVG:
 		ret = regmap_read(info->regmap, MAX172XX_AVG_CURRENT, &reg_val);
-		val->intval = max172xx_current_to_voltage(reg_val) / info->rsense;
+		if (ret < 0)
+			return ret;
+		val->intval = max172xx_current_to_ps(reg_val, info);
 		break;
 	case POWER_SUPPLY_PROP_CHARGE_FULL:
 		ret = regmap_read(info->regmap, MAX172XX_FULL_CAP, &reg_val);
 		val->intval = max172xx_capacity_to_ps(reg_val, info);
 		break;
 	case POWER_SUPPLY_PROP_MODEL_NAME:
 		ret = regmap_read(info->regmap, MAX172XX_DEV_NAME, &reg_val);
 		if (ret)

-- 
2.55.0


