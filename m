Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607267;
	b=EtM0vmSQTn70sTYsVmP0vXMi7MxwRg+CVHlXP9XgXQZbgaDzOV0IqTJEhxU6kAud9G7c
	 ZpbkrezCkZeAiFuHVyVL8HH1nxAMuQy7W3wLvv2EyFJBNL8h4SL+2LsucpWQTNYYyObcs
	 rrbYvALMIStSlkdem+EkOcWM5oseYfwpgbixCUivcxIk8K7o2nXOLNtqSJcAWU731u+2D
	 gbvyBzMXUh5UyWhY3Yu0oXyetPpSB3CwTIHCcrIaQSgNvvbIOFFFxX/Agimgj5St082QA
	 1Y8mYrUG2gWX3RZyLkQyowqlQ9REwvNHhaSEqSE3FiLXo3nTBRobZ7G+/Uei/4CI3FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rac3vc82c6ZNFXoEuleO3kgAR2QGO3LdzDOl902ECqM=;
	b=IOlIVhaupV9SgX6KrzPyFckCK1oqErTIv+3FOlF5zZdkakcW0XWS4zsOLhGWwecDSJIH
	 7kTi+3W2v/Ph4Y6ss8DeB+KXa4z4ez0FJCFyX8aELL3Fj8eaIFBUiqJvw9rEiX42jsqu9
	 mR/VQhmZ0CE44FRYooeXtCQnvn2t89fWRvHs/gCGp1WnFZY/pxRik5uEEYRC/WcGNdDiy
	 zCqv/LiOg53EU8AMPyfBGoifApkuc8YOH1Wt57BrMZW7y2v59SOfZJzl1qo9U37Zt8CsY
	 rtX/xP7OeS1VaevaNI2AV6XFzt9qrVwLZUPh0qN8KlSs7EdEGcJgIIaruW4MZP4lXNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AaHcM87V;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7883D606A686
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7883D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AaHcM87V
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f05b465cd1so11546175ad.3
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 07:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607261; x=1798212061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rac3vc82c6ZNFXoEuleO3kgAR2QGO3LdzDOl902ECqM=;
        b=AaHcM87VsTr2c+gSBtPj4gt1h/u/0PUbqrmFPK0IJxSyzSlp4Q4ihTLeg8YnyBrogr
         bm/tsxZ2nJlcL3WTvJPTUzDFiVMGEy3gUgr7nuKntvHieODnlk3g0rv9e4Nq+smRHbdE
         x3rplDAmfS8vqgFC5gDwTWxH2Gm9A0WNXp2uF2JDyb6e8WMt318zGrHSxzXKJsMI59fB
         hA9PNZCpo/Brues1XDXw4ho1uRfGEDJ/g+eyWUHvpbT0LCblVV2GHd0b2hv4RZMmwE29
         icZ1KD5RbMmBpQqdogoI+jBnVTwepBvRJbhGvJqlc5rkA/TW3m9xvhkqKcrR5URoi6FE
         rE7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607261; x=1798212061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rac3vc82c6ZNFXoEuleO3kgAR2QGO3LdzDOl902ECqM=;
        b=YwtuyFCFDQL84UWFKHukLpvNtG3nYOFMvaAEucDzmWz1Ejy7dsTCmhgbcMrZmB9/8f
         +IH5R/otrPbpQI8f6pByCk9XW/nYSare5s9R03G4Obv7rU5m93tSV2Q9D0DE0UoZ1Whf
         FIh3jxuF5mo5b/B19nou+CcuOIR9RquEfekruGkjWXNK4bl1hGEVtuXK3cjmpbLeEQB2
         cFUCm/Hho1PAdDctQkDu663xSY7eslbISS8QVtk+ezzP4J9TRR7mbIOUXD9MqjRTdAp8
         vOtmVI6bO+aRcuIRxH0PegE/4Lb0ywhvqZRtexEk9jaiisQQRlzQJWZPJ4u7O9duEXll
         1F0A==
X-Forwarded-Encrypted: i=1; AL+hErGLwOc5rSWJ64F0n+/g3Sk6jvhcyo+apK20jxf9hp+FpWQuAIgTQO757GEDrQ6f2Q/IpOIhkSRYcg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGRsBhMm87n2TA6JzXcbLBDRPps43Kh0PTICnY0M9dc8EdyY3cI
	wwrOR6EDUumI8NEWlXglGpaUuooIxIIUN3MR2sy52GzSObLaQaXFVO6g
X-Gm-Gg: AZFdTZdUU/E1EodTXk1tLeRVRv0UcXJgjDScY88PFEvFSwpqgWzr5enYHGoqGMm3jsR
	pr/5uv/4D9YCAllZki66hzcitT0bRlastE8pEjPCvOuBsZWssU/x6Sy4DNJ+WptzXBXIShWKWNd
	MgAc4wkY1I9073bLQ+lun0RHm30VllkQOGOJqNIC3uPqsWxNbLqMBpI3909RjQPss//9AJrC+7R
	5kxeU6KQkie6VGnlRNe2KUEWXRROnfY77iAlHiHH3kon8sHYORHJuXEImVJMmdjQRXMOez3zDsd
	dDOs/wWuTHA7wwZ2MDXS2cn+Wqmpud+GUJ+2aj+dK+61hmXUiI+5i/ay9mjWmj8HULVcWcfac6o
	qS2bycvj8KajXJmzb0dwmgLFO83Ri+ndXuWnoSdtNwAYJthlJ+sIxbUVH1TLXymqqgofwVRE2rN
	v90/+2K85EeuS48YXSa1CkZELkDeO4yFoBk/QbV32BLflkUMP1OYAMEFZqS3kaARtMg5OwfUqjs
	eGF+vac8eM3Vmxz+zQOWY3rHqtJOtgeNk62/P34t6JPDeomzUg8iltXjkqYtuulmEj+y+PrJIaR
	nwbjNmGZSkCJ1244mjmKeDzGWDEnf4qNVyKg/YM+bDnU3u/KZ0PoQtr8Ow2mCglCNOcPY98+Fc7
	Cf2R0MqEbZ/On8om3tj3fiklpHgrvyav5d6arFswv5DSxbtH4ueHjTJ1WWoI1kRvbEMG4HSV93p
	cX
X-Received: by 2002:a17:903:36d0:b0:2f1:2761:b2d4 with SMTP id d9443c01a7336-2f5488dc906mr52994095ad.1.1797607260656;
        Fri, 18 Dec 2026 07:21:00 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:21:00 -0800 (PST)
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
Subject: [PATCH v4 4/8] power: supply: bq257xx: Add SC8886/SC8886S support
Date: Fri, 18 Dec 2026 23:20:18 +0800
Message-ID: <20261218152022.13561-5-jerrysteve1101@gmail.com>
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

The SC8886 and SC8886S report a Southchip manufacturer string instead of
the TI name, and their charge voltage DAC is 12 bits at 8 mV per LSB in
bits [14:3], while the BQ25703A uses 11 bits at 16 mV per LSB.

Select the manufacturer from the device type at probe, and add the
SC8886 chip info with get/set selectors that program the charge voltage
using the finer 8 mV step. Both parts share the same charger
configuration and differ only in their manufacturer ID and OTG voltage
range.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop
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
