Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607273;
	b=pFxzI3nA+XeYWmQe+XQM+UDQNv7TvxDzLFJKfyjm0EkD2O8BXfRBuZRGSuipI1aXZEYW
	 yA5mQ87mD+7k7YGWISoHRt0JVxJ5plWmar0uop3In96Wm7bcjJQoKOrwFp6DHxnsuH+2Y
	 JAcaU553AwQd+R6XZkvO/maF73rQiTB+YExZyn7i2od2/e+z/C68dksiiBbv5wRliX0uj
	 tIh84oDGCks/KsnmAc01Dl7QaUtM9BtlM11TCdK5G++/8GNFk2Sm8orqAaJ243VjOoQN3
	 EfgmJkbM2S6O/1hfQhcqEpOa71qUNNf4PpPbO8NdlpewIREAwmFycoIxpiGytnNf22g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ARaVpLDPpBDBUdMfTzOkhtjlTHYUOstc56pSAWHXzfw=;
	b=ssc7AanINJSzwikNYnyLozLODpBYAWDgbzDYKYDJPeWiDpv9XYanS+s8iBF6LDilHlS5
	 achYgPMSkxB3TUEhMymx1n42Xc2mJDGthK/bbtclpSPF3jOSH47omgZ4ANUVPQPx/fps4
	 KrntdMzVl4kwBHYN82YUT/6J+e7293qMyjwUZC0+1CI62XK0IbeFEvd4lzHTltSBCydoK
	 Z1RkIOmZTwG34LLBdMF1v7VSQrml0PFOGCHpnAYcnSK86y7VgEv0ukHXO4WLzg+HZJFku
	 ESG4HC+U5hjpEn08rNgeZ1HNbg7T63yvu9l16bh+MQdjo5eTCdweUggJRUqwvtcWNRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uer2rydZ;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7286C606A6A5
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7286C606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uer2rydZ
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f03f3631b2so11103605ad.2
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 07:21:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607270; x=1798212070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ARaVpLDPpBDBUdMfTzOkhtjlTHYUOstc56pSAWHXzfw=;
        b=uer2rydZ8RdNhiGHk5nFezwz86zndHeRiTmc/WomsDu/rKAROQWRosoDxd0Jf24cBX
         mSqYxNpq2F8r2GQhzA7VRQtuEqhDEfFgkSkbKscVaTNqRNKQ/H7ucUjJKqEMlVre2i/g
         uWZWSD1QZQyYVfMeVnKawxVMOvOYXvbP5fixrUFU8Pq0e9A40p838g2aZcIJpuP3GFwN
         6nfbkXyJfiC9AkV6W7sotMnCr9zeIiVBN6q6hgbvCPotLC2Y3kMCU+tCH5Gvkprn4b2x
         Q4wv71O+tVLSHYtwGGIgFJdLPBS6fkHhJDVnU6JPWCjYYHlWTYLn2+Dn8yoHFkHYbQwY
         8D4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607270; x=1798212070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ARaVpLDPpBDBUdMfTzOkhtjlTHYUOstc56pSAWHXzfw=;
        b=vMUtgczynTDCDexfg8/znyucxVr4/8braQGDpJYOnBTuECfNOeh4Q8eDXXczBmevN9
         ldgkA1n0jRUfAm6WAC4oFpqWAD7wAc1iayhH0y4ktbbNn9uwYwufiTeNrg/tS4XDUFev
         fzu3Cq7rDl708L6oQXkdDBwO5MpOmFocdSqEF5eCoXIsjQuMv5EOv3mFeWDSG/q6FNHN
         EBfljFLIcz+rE/fRU+J9TTVWlG+cqCYQigYFGxhe6QHCMIYgE/aAq2Ehvz+UAQw2xI+l
         bGKFdllIfk5eDG0a/TZoo03L/ZTLshc74963tpOkFD48C0htxe9Mrw+bDwTrjoUmC7jp
         CUew==
X-Forwarded-Encrypted: i=1; AL+hErHDbumSZlKRYS4X/gK+xeV2KumJC6x1iNk+UvXXKX5dXn0ScmnLdpMjHM+twDOF6FVGuuaK5KclDg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE1COgHm/yC8lhUggAEuq8ATx0+Hnq3s4xi06IBG5tcERtCApf3
	ALRSKDRJzuhPlzAV3mJWqmuGXeejpGZpxL60Y3QQeUNpcD5Jflbit0ea
X-Gm-Gg: AZFdTZfxkSfZV8ksXliHNAgviCx1NSfiSxyAShbB1cquiXZjCpDD7dKolXJOv6TFFBL
	3TyhzBBSQsM+BMqUY2bqoa9XqCY2b/qKeC8vVkiTB0HKzODgp3x4ONmfyZxrTSfiMKTuJ2S8F7A
	qs4M7M0hXscInrGzvHp2uPZ/YTCwRCnZEh8mqMYhZlQDWg9ry2u4WOUeF9oi+WIKtVsEACph4KH
	8agmOldPnhEnB1n19JV0aIqu5252M95lX91Eg57qIpaCV5ujpnDYa+D0SKvq7BtVw/rWuMA79Fd
	TyzdmDrO361o+KQGDhpAgY+VSzeqUVw8TxsO7WeXcMdsgnIVut1Oors8VdP62+Cf1q9A0VH8Jr4
	5KCvocrVunfp9jSt6GJ17Gic51tuJp4pkEvSBNszrBsKTQZx2u9tX8W/OzBbvMRM3HkPS4iqHnA
	KvamWSh29On1GwL2XjzVAImqJQa6lf28Z4PjyzpIWG0Z8DX3P6HxiKoR+UVwZ3ovu6vDO9hEwtZ
	KwSpLqLCEEgIlpOTov1zJe0sMlw1UPWgIzvIUq0t2XpeUQrUE6Aev9QqBi5DM9+9SPSkW1vJf6g
	HdvCG0A+4LsI4ouXrBi9X0Wyw5PybDJYk3NiQydGiL0rCN96uDW+FkC7kwgAGtDHWGP39iWNFmF
	mbnrzyBbKEOi7phgz9FZca3uQr4thruBSkgc7cE45rsl6AIEEWNF28O8/SWe/8GbDQJGKZqhCmc
	E=
X-Received: by 2002:a17:902:cec3:b0:2f5:63ca:fd98 with SMTP id d9443c01a7336-2f56b6c1163mr22685345ad.65.1797607269666;
        Fri, 18 Dec 2026 07:21:09 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.21.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:21:09 -0800 (PST)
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
Subject: [PATCH v4 6/8] mfd: bq257xx: Add support for Southchip SC8886/SC8886S
Date: Fri, 18 Dec 2026 23:20:20 +0800
Message-ID: <20261218152022.13561-7-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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

The SC8886 and SC8886S are register-compatible with the TI BQ25703A, so
they reuse the bq25703 regmap configuration. Add them to the I2C and OF
match tables.

The charger and regulator drivers select their register layout from the
compatible string, so a mismatch between the compatible and the hardware
would program the wrong registers. Verify at probe that the ID register
holds the manufacturer ID of the selected part (0x01 for the SC8886,
0x03 for the SC8886S) and the shared device ID 0x66, failing probe
otherwise.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop
---
 drivers/mfd/bq257xx.c | 52 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/drivers/mfd/bq257xx.c b/drivers/mfd/bq257xx.c
index 8fd3c859550f..8baeaba9845e 100644
--- a/drivers/mfd/bq257xx.c
+++ b/drivers/mfd/bq257xx.c
@@ -4,6 +4,7 @@
  * Copyright (C) 2025 Chris Morgan <macromorgan@hotmail.com>
  */
 
+#include <linux/bitfield.h>
 #include <linux/device.h>
 #include <linux/i2c.h>
 #include <linux/mfd/bq257xx.h>
@@ -87,6 +88,47 @@ static const struct mfd_cell cells[] = {
 	MFD_CELL_NAME("bq257xx-charger"),
 };
 
+/*
+ * Verify the device ID matches the type selected by the compatible string.
+ * Only the SC8886 family is checked; the TI parts are not.
+ */
+static int bq257xx_check_dev_id(struct bq257xx_device *ddata)
+{
+	struct device *dev = &ddata->client->dev;
+	unsigned int expected, manufact_id, dev_id, id;
+	int ret;
+
+	switch (ddata->type) {
+	case SC8886:
+		expected = SC8886_MANUFACT_ID;
+		break;
+	case SC8886S:
+		expected = SC8886S_MANUFACT_ID;
+		break;
+	default:
+		return 0;
+	}
+
+	ret = regmap_read(ddata->regmap, BQ25703_MANUFACT_DEV_ID, &id);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read device ID\n");
+
+	manufact_id = FIELD_GET(SC8886_MANUFACT_ID_MASK, id);
+	dev_id = FIELD_GET(SC8886_DEV_ID_MASK, id);
+
+	if (manufact_id != expected)
+		return dev_err_probe(dev, -ENODEV,
+				     "Unexpected manufacturer ID 0x%02x (expected 0x%02x)\n",
+				     manufact_id, expected);
+
+	if (dev_id != SC8886_DEV_ID)
+		return dev_err_probe(dev, -ENODEV,
+				     "Unexpected device ID 0x%02x (expected 0x%02x)\n",
+				     dev_id, SC8886_DEV_ID);
+
+	return 0;
+}
+
 static int bq257xx_probe(struct i2c_client *client)
 {
 	const struct regmap_config *rcfg;
@@ -102,6 +144,8 @@ static int bq257xx_probe(struct i2c_client *client)
 
 	switch (ddata->type) {
 	case BQ25703A:
+	case SC8886:
+	case SC8886S:
 		rcfg = &bq25703_regmap_config;
 		break;
 	case BQ25792:
@@ -119,6 +163,10 @@ static int bq257xx_probe(struct i2c_client *client)
 
 	i2c_set_clientdata(client, ddata);
 
+	ret = bq257xx_check_dev_id(ddata);
+	if (ret)
+		return ret;
+
 	ret = devm_mfd_add_devices(&client->dev, PLATFORM_DEVID_AUTO,
 				   cells, ARRAY_SIZE(cells), NULL, 0, NULL);
 	if (ret)
@@ -131,11 +179,15 @@ static int bq257xx_probe(struct i2c_client *client)
 static const struct i2c_device_id bq257xx_i2c_ids[] = {
 	{ .name = "bq25703a", .driver_data = BQ25703A },
 	{ .name = "bq25792", .driver_data = BQ25792 },
+	{ .name = "sc8886", .driver_data = SC8886 },
+	{ .name = "sc8886s", .driver_data = SC8886S },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, bq257xx_i2c_ids);
 
 static const struct of_device_id bq257xx_of_match[] = {
+	{ .compatible = "southchip,sc8886", .data = (void *)SC8886 },
+	{ .compatible = "southchip,sc8886s", .data = (void *)SC8886S },
 	{ .compatible = "ti,bq25703a", .data = (void *)BQ25703A },
 	{ .compatible = "ti,bq25792", .data = (void *)BQ25792 },
 	{ }
