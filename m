Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343980;
	b=2cc7nLfWxgaVJGYiUzkJxhL0a0ifgJcFC6nqouoSWSAWNrUJREtNky4FpFZuG41vmEbq
	 KyCMqSIyXavFdFnpEhysTXppbCzA1zWyHd+dRIARJZ0qov+MsObsAgobUShcSE1N6Z90o
	 ZPuvVXUK9HsUT/JHtoQtCXlSmF1J+DVzx5NYr3JQpJYMjSo0puyCPaRxWYy0960rnidPa
	 89gB99RNA4HfIkxC3dyQJ89f8LJrqyHnIjPo2qWCSAJcTqvl7AeTVUGloXbh3nnZQ5PYP
	 PcZxHCjPrT4cCdLB8061TlvlKyxoV+KAeMfY1PWVf77pZLMkTrx6VXSBPWihJss1EOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cmcOnpicyz8WtEIf3qOntfObipmpmlhNju8wFELpCSI=;
	b=kfpsRQsGMuKXFLz8/cEvVgi5cYyZol63I6V2rq0AK4cA1ZfRS6FOEcyqzCwqxGN59Rbe
	 SFTmRPA8g2i+bUfx+9p7Z2lMhUXzV9PRSE93p3PXT5XiXyyyKlnHqxiRdXyTwnFOhFOnb
	 nJZjDGC5mmGWlsTfVGybaEZ4rQiCyYPBTkrWHzWM2ziX/WWUzKbtzIvFPuPhyGSVUybl2
	 2sUHTfdOFTSG4hN8ArDN1f22ONQ1iIGBQUa7ImP7Y70nVyPKKMgi1VC5Px4zdxBdbEKDc
	 nvz8Z4a00KSmAPvmfBCRftvqJTr/L9GJU5StjAa24z/OxmxXvpx1lJky+CV8Ymrfv4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0CMfJ/K1";
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 371F7606A327
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 371F7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0CMfJ/K1
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b402824d07so467576a91.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 06:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343980; x=1797948780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cmcOnpicyz8WtEIf3qOntfObipmpmlhNju8wFELpCSI=;
        b=0CMfJ/K11+xL1EnGkSWaL8yvcg1E88y0GNsPqV0zzKgseed/7UFdzisutIDaiLY5J1
         CzwcWSwWAi3CbCqfD1UURZrVLXbKVVnNCLELIN2p2oLMQpDWXoIuxqNrEfem2nc40f2v
         73m9CvuCf9kKVsdYDw5qE9NcL/WiVWRg0a37dR/WXl2zYRjqU3O0ElMc98z8jjYF9b8/
         MK6AnOM/TSnoAdlRw1u8mO9Lb4wliCGCLLNrelnVU2HdXC+jAJbyBfMSraNGf20h0DTp
         kvphj8VZ+vM3sgnwj7Xuqdw36M00hxqIBhqLLU42UNpJtdl3BLW+uohrI8p1oW4qf7vc
         R0Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343980; x=1797948780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cmcOnpicyz8WtEIf3qOntfObipmpmlhNju8wFELpCSI=;
        b=BzkrWsDQyRvWCKXl1NQdRf8XVYYIxxftxlWyBQlda/nX7R2JMkD90U9tis9qcc2V6Y
         oEwXHmK5NRo2m1bvRelRrtXPqhyoTK+Y6nlbP+aN3zwT0TZl7uOQz0WR04IeL/rTJRpn
         bKsNGVLwCTIEJPmqBVgRnXMBqyVudn1Wn1FoWxQVrsX9KrrJFkC/3lEF38ICu/IQxUwr
         c/w/KVuxWenoZ72W+RcdEDDFP5eHGU5yPMwuCo+HkeUp+HvPUTU+atnGf3Z5WtRIwSog
         l1sjf+gDr6gzyUGo7sG38W2tSWzDmu98n2OkbGZ8KLBKbNT2bnP5BLNNLQ5SLMNYwh0N
         /Mvg==
X-Forwarded-Encrypted: i=1; AL+hErH+emlQGyzuyf/3QU+RmtShnsdBtxfkvSQVxKpwQ3VO11mpoj38ExqIg7xuitJWwGxEa976JkH7QA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFQjNCffRK+YR/VLOQo46Dy5s3hxr+qNMb6E2zXAcHEQ+jCTEhx
	GSej8dbs6XDSqOhjZdib38Hmee3jc32Vb8Cwb8jbUy/db6Vz3zfRbk0r
X-Gm-Gg: AZFdTZeOOifWcxcbgK6xtAViDcoeo3w5UvgkSOe7QLkiGIW/TqueVaaSVusJ/uGwgtB
	F7qcMB3G4a3mGU0EEWltZaYFQXRNWYegzfEpRjIcLlSJBAOUt4kurz9yAjusSNJX9o5kUt/mITC
	w7k/0Q3S2QX6mUuuaZskSsSitsxjXKgJK+ZLNaBOW4taR3dLFt5ArfSNjkKqp2DiWFbFPtBKGrc
	+YoLICEWDzplkVCMXQYoUJ0xke8KTiOB/Mk7BSmwNyONaSXHXfthWOrTjLd1b9pgnoUhAJlFsN3
	uRYm4e9JpY/XaD2xcNb2V3Ur7RLQG81gePRUR6/wbFNn+04L54HG44KneTS8r/EabUcv8KFZBFO
	ITmrdpzjwN+FP6wnGDaRhyJ5FuESaFXP29jX9doH32ttVzikMc1kw8ojSgrvydC0Vt/U8lsLGBZ
	HxwKkwiQfoqDzsPGiBlqSvFptW3gnCW+BcLzgjMSsRgT2hS7ABgV/EAWHMk7FHx6WTMRxcv+/bg
	LZf4AtALd/7wBfRKAJvq7wzQXujNteI0Fm86lcV0fsYSx3/bqZpRxtCJjAgvxg88Y3amsEoDNXn
	BIRlpZwWACasHu0Y4abiJqM58AhKG77QZqp7WmaD0mFiTPDzVCOkVVOwvaBULyRrJAcYHHHUKMB
	7vA==
X-Received: by 2002:a17:90b:398f:b0:3ab:a3ee:33ad with SMTP id 98e67ed59e1d1-3b9312e9baemr2647737a91.22.1797343979532;
        Tue, 15 Dec 2026 06:12:59 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:59 -0800 (PST)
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
Subject: [PATCH v3 6/8] mfd: bq257xx: Add support for Southchip SC8886/SC8886S
Date: Tue, 15 Dec 2026 22:12:07 +0800
Message-ID: <20261215141210.617139-7-jerrysteve1101@gmail.com>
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
