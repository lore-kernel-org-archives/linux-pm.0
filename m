Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747751;
	b=aV/rDs/x6Pj1wmyLIf4JJr7sf1HBaof3xnd9uNjK2cxVa46tnrIrecpROWjdA4MsMtjx
	 QoFIsvMD/O4oXmOMsG8VYK5MpZah19HCQT6AAeP1ajBmwgcCj7sp+B1FSIpq6j9wZA2eC
	 Z++GUsPJHO94526rAneehCJKggoVKKAdnOSRb6vxhWptq/Gh9X6FA8N+SSMrJsciZKFIQ
	 UPh6wyUhNCPpWdagyLFJjIohGtcS+252Uw7/hpv9fcRqlHan9FLgRNQUsoFgMG6vY4Tt9
	 JSBGicvgb8AQuneMGJwMIlB9pQYx244m7bAHx4K+xtvy9bG6RJ/ynY0tlMQKjCMAasQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747751;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l+GQy839Vu+8NgV3GYmdxysWElvxpQkgLnuw91yYKRw=;
	b=37UOlh0d6nrZQ2cGA6h1v9oVfOU2QT+l4b+TVQLQ3TCC8HvAdp2quU6HTXbbGK9C5Mwc
	 mVo63T7nsV1IXIaCzX0/MzMkCfNQ/EzpPlWFqJJRGKuZEozGnymlhllZcgioZB0xN/bmj
	 Biayg7M1zQVVUqOsRhetJyILgXa4KdsVorA4E0J5/QgpcDk8fx/m6xSPEV2U0Q0OSfWf3
	 YUrBytXcdQ9DjP4Y1WGlPHFUIqHOz8IgJlaSw8zzHdrAS7+1ghaYN3NsrzXA2I/RxcJrw
	 IAcFiHjXXiRLr3R9d6DKh4AWn18Zzj3RKKmjNZRKKK9BpBtFpaZOjZhRmjit8ct0M+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pwfyd2JN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365B6606A680;
	Tue,  8 Dec 2026 16:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pwfyd2JN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796747750;
	b=nFnx91XsCM0zNOOv8s9bAErUfeoTLCf4UPncfnRH7+Cv5XWi3w3m8JcjNBTVAv9cPqt0
	 2L7xkynrxlmyUrf3aygxyEwgYyhz7bGyI+DyJU1U3dRzKNJ0RHDGoDs6UNP02cgndb3iL
	 L7pTcGOQoRSNvKD5qlpz+pcCw/FKWmjFMWURH3yiQU/vu4kaOF8Qy5ucDB9cfCEV6UK0s
	 svywgmuOqyBIoA5AtzxFQDl3wAu2NCP+94SegcAmnnfLSf0XdJwlcUEAes9hnS93IS9bC
	 5clvBIclb8Za6AvwsY6BqPuQY2Y7ulg2Te7j1WfXsDRZAHc9GUDnCpHXukF1j2E8Jfw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796747750;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l+GQy839Vu+8NgV3GYmdxysWElvxpQkgLnuw91yYKRw=;
	b=JuB0bjfgjhG1pFJlV1WTEd38TphoRezfng1fs6g+GfIqUODi1vN8Jvj+ABJqFdCp16Dz
	 9hyeiP8yXpt6s0Gpv+RVkBHq6APJDMJyI4UJY2Fd4GTh40iM88z49kBCPV6Yfr36pUTdf
	 ODqDwS3t+64sxjNeT+mAELWlBEh6qGP5AD3+nLVegki0iyOpooH+Rg4WfNvytLU6bSPok
	 FtNbBASWFqmVw5RSyAhRG6LtmdiCK9HreGIN/zDHSDBBSh//5A+zC8IvyYcqqvwgwLSMP
	 6C8cLmAeOmNY+6b8kD7HS7o15tGqMrWkNJXipqnN3yeI94ZVmfzEL3Qb5KZHl8b0g4A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 242F11F00A11;
	Tue,  8 Dec 2026 16:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747750;
	bh=l+GQy839Vu+8NgV3GYmdxysWElvxpQkgLnuw91yYKRw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Pwfyd2JNIpApQadlLsABaO+s2xMBqLWApcdAS4X4PBERgyOObfh7vvSojp3ToM2wn
	 7urm8kXiy3yMylfgI0K1M1gka7dmtJr7atS5HmUrDJT8UjaG3brLyn/bjQL2wr/8HO
	 FLsR3Eng8gu1vcWqz5mB513faJ/1bjyXdKHk6Keu5Z9bupXtrxiwNg1XQADXbZArc9
	 OgOXLlbnb4fh0D5sGU4NtIcdJQX1RCu546ddr8vLTnFGATIb6F15ju4xXBDKhQJW0t
	 VMLXDMNR/17C+huMz8nLoZs+uCfkSDzbd/d3UyS7hZIWRmlDXLE49bZEoorB3CaPMF
	 xdYEl8aCv9fug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A5C2851416;
	Tue,  8 Dec 2026 16:35:49 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Tue, 08 Dec 2026 17:35:47 +0100
Subject: [PATCH 2/5] power: supply: max1720x: fix clearing health alert
 flags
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
Message-Id: <20261208-max1720x-fixes-v1-2-8fd6760bc8dd@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2490; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=a+1C/eXrpxx88U427tU+JHEM7Kaz9B5PaTj1S9Fw8Rw=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGDHkSuHlUW5OQF06WcxZzodsIu6NrzTwi2+ih
 0Jlz8ejQ7qJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxgx5AAKCRBgAj/E00kg
 cvX+D/wIZ2SS0cZ0OyqtlwHJL3K2OWyqjQg5Kzk7TJaKQ/T/hTumPAB4Zi5bw0HVwWe/LVkSoEU
 1Iqil2ehmP9qSpbb+z5qvjcDLnXbF/qT8y591Iz4X+6w6/ymbYNcOivdmI2U1C6DxcC1nWurawa
 D0qBr3upeTCobNh2NJbNvTbxPrs8hk15nowewSzIhdouEmygiJeIPUgJR2vmyioasZHU9HnEPrd
 WQEix0i5USqTy3Q6G4brkssuXfKkXClXHCHKIh2tg+2BjMDoygwCd0L0EweNOEChb33S+YhUVWB
 4GirmunODbnDXIKCyxlxG1INGicxpvKZrIXGJypf1S+VYdg2uDmHdjFc7YW253O+VztNv6GnCn3
 14QWbWrEvaCQ7FiMzwxrSjcg5zcco3EZBGto1C3xa0viiufxMrLZzbcVwhhqA6LX25vtIsjVLsw
 qUa7UjhH6x23ww4mmyRV2PPzHIH3hPIXt1EieZdMenOnZiFoOrMhA4yKhr8tuUd5yiawCE9W5js
 ukRapPPgAdO2S/nqEgiU9Q5qDUva/QkAJ8j7lWDSBrgGxKlTvO5zzPvpbZvNOTBzUPFExO8wie0
 WHy2iRssPFWp7CS4GyuFLKBTN999kJY4yayAYK+WMHnzNJWYq4mxYmIPaFMnlGHuy+VtZUjXIOX
 728iMBMphQAI6CA==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Alert flags in the MAX1720x Status register (0x00) are cleared by
writing 0. max172xx_battery_health() mistakenly called regmap_set_bits(),
which writes 1s to VMN, VMX, TMN and TMX whenever any non-IMX status bit
(such as POR or dSOCi) is set, permanently latching VMN and causing
POWER_SUPPLY_PROP_HEALTH to report Dead.

Use regmap_clear_bits() instead, and only write to the status register
when at least one of those non-self-clearing health alert bits is
actually set.

Fixes: 4ad5c726706f ("power: supply: max1720x: add health property")
Cc: stable@vger.kernel.org
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 drivers/power/supply/max1720x_battery.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/power/supply/max1720x_battery.c b/drivers/power/supply/max1720x_battery.c
index 4686b871be680..7ce6aac5e4d55 100644
--- a/drivers/power/supply/max1720x_battery.c
+++ b/drivers/power/supply/max1720x_battery.c
@@ -319,17 +319,17 @@ static int max172xx_current_to_voltage(unsigned int reg)
 	int val = (int16_t)reg;
 
 	return val * 156252;
 }
 
 static int max172xx_battery_health(struct max1720x_device_info *info,
 				   unsigned int *health)
 {
-	unsigned int status;
+	unsigned int status, clear_mask;
 	int ret;
 
 	ret = regmap_read(info->regmap, MAX172XX_STATUS, &status);
 	if (ret < 0)
 		return ret;
 
 	if (status & MAX172XX_STATUS_VMN)
 		*health = POWER_SUPPLY_HEALTH_DEAD;
@@ -340,22 +340,21 @@ static int max172xx_battery_health(struct max1720x_device_info *info,
 	else if (status & MAX172XX_STATUS_TMX)
 		*health = POWER_SUPPLY_HEALTH_OVERHEAT;
 	else if (status & MAX172XX_STATUS_IMX)
 		*health = POWER_SUPPLY_HEALTH_OVERCURRENT;
 	else
 		*health = POWER_SUPPLY_HEALTH_GOOD;
 
 	/* Clear events which are not self-clearing to detect next events */
-	if (status > 0 && status != MAX172XX_STATUS_IMX) {
-		ret = regmap_set_bits(info->regmap, MAX172XX_STATUS,
-				      MAX172XX_STATUS_VMN |
-				      MAX172XX_STATUS_VMX |
-				      MAX172XX_STATUS_TMN |
-				      MAX172XX_STATUS_TMX);
+	clear_mask = status & (MAX172XX_STATUS_VMN | MAX172XX_STATUS_VMX |
+			       MAX172XX_STATUS_TMN | MAX172XX_STATUS_TMX);
+	if (clear_mask) {
+		ret = regmap_clear_bits(info->regmap, MAX172XX_STATUS,
+					clear_mask);
 		if (ret < 0)
 			return ret;
 	}
 
 	return 0;
 }
 
 static int max1720x_battery_get_property(struct power_supply *psy,

-- 
2.55.0


