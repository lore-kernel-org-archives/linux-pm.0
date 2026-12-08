Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747751;
	b=onRdsXNxIr9g5COHYaXnZXzkdBBox6yDlxoVj8Thb0dXn8eJu2izQoo1ofgTupMa6AB7
	 FYaJTPe6Znw/G8bIanEdE5gLDaSSvere0M/Kvw+j+LFyz2WrlH5yLWPGrvFD5xTVClIJ8
	 R5HH243MgAPbyh2EFnttT6TFm2bVCZ6EenDGwn7ktVo6j96Nm6IjxCv4mlnAz2obxX5q2
	 +RNy4KPGb7/mQZ24xg61OjLUqJVBHvk1VqKsgUulxKGf39tJQv/vbfQQaAfgAGgFeEYu1
	 yhvb6GjNnfa6/vKm64PnaMNWLMo1weEvWTQPG8UEtX1eCuqTZjO/R5hOHgVWAMSukGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747751;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GECbc3PZDKPnNEf/6+FomFNIXL91yOhxgEsnuMoQDlg=;
	b=QL0PeG2mopaHpzE67azJGFj/mtE/mDDLtsGJd5uUNi8T1GS7lpvb7pNMVB1SLllZEwK9
	 TgvIKh5NL8OFkIIyOhGLn8qHCQXKp3Xy0Jkr5d3bZWYZg6pVTPlpx2XfZpmmNrOEuBOdr
	 0TIFDhMUsWqDIfUBz+JSH+Da6BwrWau040ulPphZZZPZrrhcWh6h/AsvOp3EhYsC0tSXK
	 ZWzJyj0ZoETB/lP86XyKiXMHUxnbn1aSAFPGSGfmvYlpvP4Z1lKILAT9lbEzLFaqwMmbc
	 mxEHi9GqHOcIWFxRrSI0XkMW1Y9MA9VzJmIP5QrfkmKrdObi4XBXhyjjMbh3U/tFlJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpjZu2Ts;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79BF6606A693;
	Tue,  8 Dec 2026 16:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpjZu2Ts
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796747751;
	b=ScRAWAHuaXLm6fr+pWeslcGqf03aQ2N+sGd66IaJ2jkttM/a9O4GHSrO99bBAdZ/m9GU
	 bGBJDTPgoVdRtmX+6G/KBDiSdo1LrNNUgCdxRpyRWvQa18avQvYnYVNt24olQEryozQPE
	 UoKXVFEZItvnpCM+Kx71N1NhdivOPG29nr+U+OltdyFIn3JvLWgVpZJSHZFXl3B6zwIoM
	 Y+w43PJZ55TEM9cgctRCRwJj4y5YXcpI+tvU3rnE3qFn4HhNDcbJCU5E6Rme/lSSWHiOa
	 uzb63NVVaPFgW57iKLx2ovOkux9LBkPqVOi6aD0CWCztQbCfE7G5Cd35fFT5UVEZUEw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796747751;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GECbc3PZDKPnNEf/6+FomFNIXL91yOhxgEsnuMoQDlg=;
	b=pDIsOdUy1B04SfVXC5r4yZqfaDuaRyihDqUW3jGROsUoQNtIQifwmRRoikihsv1X9yFl
	 cgb9mBDPcAivl8zOrrClGSUQX3Pz0WMg6fwycDauKsF1J6h3YkT+ipd7GPZ1suxmOMyts
	 fHBDT9vhTu+sGXIe0OCHYVuFxvZA+KG6D0JqUynSEwKPsmgT1VxYZMZqiOyfZzcwY6Ljl
	 SOg6IGN9G0mrFH3M3fEa1y48YcnueADs3avjvRFoBNxADmAvEcDUESyWRE+Ef4AZuXpE/
	 Mwc0ysujLj5NykwEa7i+gb2NqRjw1O3bp6AC9KgtEKUjwa7YPmken1YwE1keLfIB9zw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4FB911F00A13;
	Tue,  8 Dec 2026 16:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747751;
	bh=GECbc3PZDKPnNEf/6+FomFNIXL91yOhxgEsnuMoQDlg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jpjZu2Tsuw5cdWpiRR3cKypy4FzjCSNpRmH9lqPxL9OUo/ClDg5uzL0Ay1wHl1Jng
	 IQ5h+Jv3xwxx5Uv5kpc5Xxi9onO+Q611TwIEN1NPAGPt2nClKTklAe2xtyyy2tVEE8
	 lwPGOKZooBqqdXYbdchFTQQCYyQ5NTGCf7comXdBgL5ov2wrhdd418bd7jjbi1HrsH
	 3lBVsZ0NC1YGnqkHbZwVGZLqPn6TFJY/JkHjb34FGPdIXzT3xSxHUjtYPu3/czT9G5
	 h4TCsDDspzxKr5BRC4h+3rCnCglmasG+EDeowao5Ht/w6G+rhJMbV8lWMync3imdFX
	 M56vr5C52Z0Lg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D05B85141A;
	Tue,  8 Dec 2026 16:35:49 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Tue, 08 Dec 2026 17:35:48 +0100
Subject: [PATCH 3/5] power: supply: max1720x: return -ENODATA when TTE or
 TTF is unavailable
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
Message-Id: <20261208-max1720x-fixes-v1-3-8fd6760bc8dd@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2358; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=l2whWuCEzrrOdFb313RDqKaPk53PtNc5tcXlw/TDhNU=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGDHk/62fu/OwK9Q4FCw4C1VtZ+/dBKnYzU3wN
 Tx9RpHbAfKJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxgx5AAKCRBgAj/E00kg
 cv8oD/43GAyEf3UKmdqYMHqIjyRN/VCy0Mxm1olJN8H30woBwQ62hMkkVwcS6HXhq/Uw5GHvtZr
 caYcAUQpG52Nc45lBkvPAi30kd21guNI0OPqdm3Djq8K5jBq+kD6YJeP+0uWpyVUdsxR/sO51QN
 monRH3CcsLYqRkRnQDVmlqB3rp79/pzw49yc7RFPBO2nUkWgoPxdUTQmAnLDOh70wDgA9rS8VPY
 yHBEUqAEN4403UrqogaEIMaPr5tfB11nGW4tuGvJNM7BzrwJDD/MM6VlYRxOr6mnlqNBMFAEPjR
 yQo1IL6l5olGxMiDgK33rfynUpUGSnKNYa1urvJWwDg3AQnEK1PhkIYLErPSZPF5BFqkEWUYHkR
 DLvzLy1KYMesebuIE3OdZvBl+m7n104ybjqStgdLUgCCRRoE6DIPVjV1Gz6DTAWNQongDXDR8eM
 JFyfc3W9pn6W6r7KDBPdEyHboAV28f0+V9OKjMIbKWeptQshzHJq0x+LHArhAp4/CU9V4/Z6i92
 KvFraLz7Yns66yHgYDUYvZqkddiIEGack99F+GuCdIB47cnkmU5+FfN0niT22f5YKi7ZMI/CkBu
 /kSD/RwWDYSsW8KxwGCHXhSu8/h5yDm7QUDCON7B2XF5uRVXQN5Lty7JYckEliH7R4MzOUmDCb7
 5XjUJMVhlgSWXYw==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

The MAX1720x TTE (0x11) and TTF (0x20) registers report 0xFFFF when the
estimate is not applicable (e.g., TTF while discharging or TTE while
charging). Currently the driver converts 0xFFFF to 368634 seconds
(~102.4 hours).

Return -ENODATA when either register reads U16_MAX, matching other
ModelGauge m5 drivers such as max17042_battery.

Fixes: 479b6d04964b ("power: supply: add support for MAX1720x standalone fuel gauge")
Cc: stable@vger.kernel.org
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 drivers/power/supply/max1720x_battery.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/power/supply/max1720x_battery.c b/drivers/power/supply/max1720x_battery.c
index 7ce6aac5e4d55..8109c73c0433a 100644
--- a/drivers/power/supply/max1720x_battery.c
+++ b/drivers/power/supply/max1720x_battery.c
@@ -4,16 +4,17 @@
  *
  * based on max1721x_battery.c
  *
  * Copyright (C) 2024 Liebherr-Electronics and Drives GmbH
  */
 
 #include <linux/bitfield.h>
 #include <linux/i2c.h>
+#include <linux/limits.h>
 #include <linux/module.h>
 #include <linux/nvmem-provider.h>
 #include <linux/power_supply.h>
 #include <linux/regmap.h>
 
 #include <linux/unaligned.h>
 
 /* SBS compliant registers */
@@ -397,20 +398,28 @@ static int max1720x_battery_get_property(struct power_supply *psy,
 		val->intval = max172xx_capacity_to_ps(reg_val, info);
 		break;
 	case POWER_SUPPLY_PROP_CHARGE_AVG:
 		ret = regmap_read(info->regmap, MAX172XX_REPCAP, &reg_val);
 		val->intval = max172xx_capacity_to_ps(reg_val, info);
 		break;
 	case POWER_SUPPLY_PROP_TIME_TO_EMPTY_AVG:
 		ret = regmap_read(info->regmap, MAX172XX_TTE, &reg_val);
+		if (ret < 0)
+			return ret;
+		if (reg_val == U16_MAX)
+			return -ENODATA;
 		val->intval = max172xx_time_to_ps(reg_val);
 		break;
 	case POWER_SUPPLY_PROP_TIME_TO_FULL_AVG:
 		ret = regmap_read(info->regmap, MAX172XX_TTF, &reg_val);
+		if (ret < 0)
+			return ret;
+		if (reg_val == U16_MAX)
+			return -ENODATA;
 		val->intval = max172xx_time_to_ps(reg_val);
 		break;
 	case POWER_SUPPLY_PROP_TEMP:
 		ret = regmap_read(info->regmap, MAX172XX_TEMP, &reg_val);
 		val->intval = max172xx_temperature_to_ps(reg_val);
 		break;
 	case POWER_SUPPLY_PROP_CURRENT_NOW:
 		ret = regmap_read(info->regmap, MAX172XX_CURRENT, &reg_val);

-- 
2.55.0


