Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914849;
	b=z9KBFQGe9rdTcygug2dxzCqacMNvrf2KDEf21Kh8J3tm554KsrdhJMrZFXJaITvtl+HF
	 6TQeMWSj1fW6fPYjcZJHeJywDF8q7E7dtXUJKDveqh8FPfy8+ohRas3S0Q/B1IkGH2Hm5
	 shMu2h1O6u22dUL4VuASJ5o+hUimiLnJJAB6uXMhTEQQyAbwjCvq1QW6zko7Px3S/X5lP
	 21rEeYsgprSBUPENcwlZasMN8DxG9tSlnz+e4XnAfrqpap3oh497Qandve972fkF0QwdK
	 Q/ehc0pPj5lmetfhIHlhZT0N5lVNrv6aNNcCmgl5AhAtuvZQhn5NgjR9dGYp4WJbCYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h0nsYy1jgI2C1RyLWLBxTh04XLVnzq6Jh35CfE/5uEg=;
	b=E9WM77l+K5tRgBy6d9IaL3qO1ClKz3Xu5c5jgwENb9LwOd2FHHQPMWZKqzo6DDvvmIMS
	 24kkeKeANBU0jA2Hx96x9ROAKqhGbyJLiVoofkgjc8E9NEFfAJTFSFDm3uOjamJ18Hwgm
	 bhX5FEtC4rWtRYJLrlKQjpbSXrSp1716l0brreS2tFMVHVysHcs0Z2rPV8IAqRFLk/Pl8
	 w1yELqZDrS/CaDX25FnB6cbcuVBOT7sFFPX4q/FMaXlGZkn9E7TkGRW37boykrcm0PrE3
	 jvASvpif5JXrhhg4qsfUfCVoQO8XIiTV4Gu6RBLxnV512WUl4zbP2ST9HpKGOpzyxCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QStzYzXu;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C9E5606A33B
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 15:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C9E5606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QStzYzXu
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso490496b3a.3
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 07:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914849; x=1797519649; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h0nsYy1jgI2C1RyLWLBxTh04XLVnzq6Jh35CfE/5uEg=;
        b=QStzYzXuJsPZixDCOQ2FYCDv64ySiI2rUhS8003HX7mF//wOVHkaE0+H7Cw6BnJyY3
         U1DaPQ/7kM/+xT5VlBglp0d+7lXSGBnz5awVOfcCqFTmewPuvW6f8dy1Sb8nm3rPM+Me
         o7X9cQhvBsXKzDNH1Etejz19Cb/nBATs33z1DxDRorKPHha072cClDwgRRImoAFaFQwd
         vUFigDI0Kymz7X+BTXZomuRzOt+EnQu9miJlvcHXRHD0DmNyINaimZ0W3AZsVdDgVtTW
         aQu2Q8DPxbUW72VXakKBXAV2dyGAxWmJFKSboEL0vt+fsZuD+rEtpLOjO1V8earlWwKh
         eYoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914849; x=1797519649;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h0nsYy1jgI2C1RyLWLBxTh04XLVnzq6Jh35CfE/5uEg=;
        b=Bfj32jXmDUffom1Q9A4FEdSEXj98mdEUXUTQQp2zbX2YFBmY+C3Bt22F3tZu2brWFi
         gWERrrT7L1bNxCXKvRmFQeoizNDVnpTDcSpfXaa02E5kNRbgTpllN17T9mD7cevK/bU+
         f3KEzzsFIgmKgPKm0mOiuhvQzsT47n3TO61XjPoa3557syfe9ajBfX5/yOSz0edL3bvp
         RHky+m4eDAElFD7A8DPgMl+JtUMwkc2y6EwJve+235yXH7dVktcbEXXmx8xUQlaoupm4
         /1UcE7tI7tqlwusXmFfuC4CDR8Gbc2SunG7I4aeJ01+Nu5oyMjK15G2KqOzJ3g7FRZaV
         1I4Q==
X-Forwarded-Encrypted: i=1; AL+hErGT0dPt7zuQKQXufdv2VtycIr059Lx5Rw6638wV3qfBYcGFwFj3RJiPMo09BuUdkx/BoqZxC4KlZg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHZPKioo3qTNsPKGD0P+CT8Tz9Eh/hJkCImqniCUgTI1Buvh5nf
	HOxuy5eEoMMXBN3YNZ3VKQuXlOZXrmrc770CjkxAthJsc/mw0ASFC5j+
X-Gm-Gg: AZFdTZehen5RsQcSvAbJVNeSN7wEKnV8kaGgD5JuL1D2M7PZl2i7r0spyT/bnirDfVC
	TuJVoTxt6F3aH8AYpdqJtd8jarsBUo24mW+ErsKe6QoViJRZ6MGqSLP8T5E5QBDgtB7tTlkYuxa
	VQRv8jvK1kXrPc78boj7r80HAFjuNMTHoAoiYs4TK6dqW/5pY6rf4Y7l4a+eLE4nmRnCYnPfG1d
	41cRxtlPHPd7wRN4QSQdbaohPKe9aUkW8F8zvfhOo7Dpx5sDtYtCzdW/DSa5kSH/tb2irqZD10M
	b+4ddTYgl77xI3qbyumLRUUByJSG4a5S+a3wU9xfEhifh/yy5FO1R+pqn4XSxR8ugn8F3tFoFlB
	qGi1gGWeDzQcnNXYnp6BlitcXjVB7s/Ug+kQBlnxscjOlrGw80u5xrTg3nMthY5IymmKHWjfgPv
	1k2UpNPrQSxOpA8VS0qD0VR8z1JTr67YiTklZChTtzJ0B01kC7NXe5dyNlHZgG+aoESqnFs1D7+
	Tl1K9XDxa+PzM7Cr+dPqc18dZw0ETF6lbLXHjnXtlV6/zGKSEvMCVBqNZ489R9yVKswG+7qrlpL
	39Z1i8xjFISOs0YJOzr41xmmQUjZwyzqcSLoKeEo+INbK18oWSNUB9lwQeHBaiL4+zPHn/Jkxhf
	hsAF4GrHQhJ0arur0fkY=
X-Received: by 2002:a17:90b:3886:b0:3b4:52b:4dd with SMTP id 98e67ed59e1d1-3b86f85826bmr6476873a91.65.1796914848482;
        Thu, 10 Dec 2026 07:00:48 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:47 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 6/8] mfd: bq257xx: Add support for Southchip SC8886S
Date: Thu, 10 Dec 2026 23:00:01 +0800
Message-ID: <20261210150003.853955-7-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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

The SC8886S shares the TI BQ25703A register map, so it reuses the
bq25703 regmap configuration. Register it in the I2C and OF match
tables.

The SC8886S is register-compatible with the BQ25703A, but some registers
differ, so the two parts must not be used interchangeably and need to be
told apart. Read the ID registers and verify they hold the Southchip
values, failing probe otherwise.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/mfd/bq257xx.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/mfd/bq257xx.c b/drivers/mfd/bq257xx.c
index 80811890ad83..d5d80bdbcd2e 100644
--- a/drivers/mfd/bq257xx.c
+++ b/drivers/mfd/bq257xx.c
@@ -4,6 +4,7 @@
  * Copyright (C) 2025 Chris Morgan <macromorgan@hotmail.com>
  */
 
+#include <linux/bitfield.h>
 #include <linux/device.h>
 #include <linux/i2c.h>
 #include <linux/mfd/bq257xx.h>
@@ -87,6 +88,40 @@ static const struct mfd_cell cells[] = {
 	MFD_CELL_NAME("bq257xx-charger"),
 };
 
+/*
+ * Verify the device ID matches the type selected by the compatible string.
+ * Only the SC8886S is checked; the TI parts are not.
+ */
+static int bq257xx_check_dev_id(struct bq257xx_device *ddata)
+{
+	struct device *dev = &ddata->client->dev;
+	u32 manufact_id, dev_id;
+	unsigned int id;
+	int ret;
+
+	if (ddata->type != SC8886S)
+		return 0;
+
+	ret = regmap_read(ddata->regmap, BQ25703_MANUFACT_DEV_ID, &id);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read device ID\n");
+
+	manufact_id = FIELD_GET(SC8886S_MANUFACT_ID_MASK, id);
+	dev_id = FIELD_GET(SC8886S_DEV_ID_MASK, id);
+
+	if (manufact_id != SC8886S_MANUFACT_ID)
+		return dev_err_probe(dev, -ENODEV,
+				     "Unexpected manufacturer ID 0x%02x (expected 0x%02x)\n",
+				     manufact_id, SC8886S_MANUFACT_ID);
+
+	if (dev_id != SC8886S_DEV_ID)
+		return dev_err_probe(dev, -ENODEV,
+				     "Unexpected device ID 0x%02x (expected 0x%02x)\n",
+				     dev_id, SC8886S_DEV_ID);
+
+	return 0;
+}
+
 static int bq257xx_probe(struct i2c_client *client)
 {
 	const struct regmap_config *rcfg;
@@ -102,6 +137,7 @@ static int bq257xx_probe(struct i2c_client *client)
 
 	switch (ddata->type) {
 	case BQ25703A:
+	case SC8886S:
 		rcfg = &bq25703_regmap_config;
 		break;
 	case BQ25792:
@@ -119,6 +155,10 @@ static int bq257xx_probe(struct i2c_client *client)
 
 	i2c_set_clientdata(client, ddata);
 
+	ret = bq257xx_check_dev_id(ddata);
+	if (ret)
+		return ret;
+
 	ret = devm_mfd_add_devices(&client->dev, PLATFORM_DEVID_AUTO,
 				   cells, ARRAY_SIZE(cells), NULL, 0, NULL);
 	if (ret)
@@ -131,11 +171,13 @@ static int bq257xx_probe(struct i2c_client *client)
 static const struct i2c_device_id bq257xx_i2c_ids[] = {
 	{ .name = "bq25703a", .driver_data = BQ25703A },
 	{ .name = "bq25792", .driver_data = BQ25792 },
+	{ .name = "sc8886s", .driver_data = SC8886S },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, bq257xx_i2c_ids);
 
 static const struct of_device_id bq257xx_of_match[] = {
+	{ .compatible = "southchip,sc8886s", .data = (void *)SC8886S },
 	{ .compatible = "ti,bq25703a", .data = (void *)BQ25703A },
 	{ .compatible = "ti,bq25792", .data = (void *)BQ25792 },
 	{ }
