Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742139;
	b=yLgmhbOz8FdnPv995IqIA0Kr+PwIsNkpY4xkzJ+tZZB94UqDwSs1Js5i/rcmlssChEEJ
	 3k0Qn4PbWe+/EqrvQ63m13RbSURplLdDBt0So5mMWlM9sJg22znTUNu9Cr2hilVbkGZgW
	 Wmdd6jlXEUuFkQKv2Hgng5JfbAG5n7Mv0pw0M58sjxeq3MBbiYiqN/u4NXedD2nLdxNgh
	 LTaxqdbZdot4EeUVW9ZYZ84pQ2nFp9MvIw+7XvldvVftFvpMatbBssoirXDFtKYeSyMmY
	 LJnr9c53seRByzLVgCqoJgLAs1t9B+uN/374isMzw4hq/L0jeFtCoDtEUrsjs1TMvMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ytwLGoaOutxZQwYGu6ydDH7PeKT0O/YddbcvIqQULW8=;
	b=lFUtFXgIeHr0Xznb2Jb2yZDQhatwsyQamNYO7UvtbKykCa3oj/gsIFI4avN9hODAtCBr
	 qqGFErYqbHls6vSQrKJkYCXjrQrOoyvTMI/uHrJr0TocANAWhyVxH/RCmnqpm2jtOlSHE
	 qQcTI99T5u9gaipDOrvXMwichm65oHF+2IdQt9AXb/Yj5QpGVGu1iZEgSdWGViug7ErzV
	 4DaLRoX1M0PFKn40fIu1BmzWxXbgutaQWdxQAyNxrHYGcYKUtwz1dCiY2/8Y8NP88/yo0
	 EunjcLslTJwzJ62gXjMZ9h+roPLqmcvj44cPAdQwJOnUEKzujDuDxMRkxD9kU6q63lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="r44w/fo6";
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F9D606A686
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 15:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25F9D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r44w/fo6
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso583135b3a.1
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 07:02:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742138; x=1797346938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ytwLGoaOutxZQwYGu6ydDH7PeKT0O/YddbcvIqQULW8=;
        b=r44w/fo61oo/bh8SbHiiycmrs157k578JN6ysjLxqMbyOS/BkmFlNCUkUA2b93u676
         h/jualwbf5NPx8cV/Hh/v44hoX9NUNdTqkCgOPaznQsaY2nVJF6Rg0QvSF/hDIeH8iu+
         RiJwaGbwKKgM8U9zq2KDxY3s+YP09zurI7X5S5wfCM0UnI30Rg0PAqGAOxnfSObwLyzR
         MMa1rjoBSkjSf15rMQEvxFmh3528hAOsj4m01ytGq3fmRt2nHeMwQFd5+Rm2ZOkjZACI
         g/k/HILQJb0taVC4ShFLMrgnpbSpLFkluZQOihW7ZAjIPO47aI8u7Mrr1zJt/n8gnYuO
         e+Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742138; x=1797346938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ytwLGoaOutxZQwYGu6ydDH7PeKT0O/YddbcvIqQULW8=;
        b=mJnHC2hE3HOagJyDqlH2fSR4taIyVO7zJ8xol22HLS58Ti4Cqq+aJa7uK6jFo7+Hm6
         54nYXTyNZ4XECZnkN5/c9xmcsk/GybvlaZ4rPTlzuBsUycPlpq3hIvhtK6FMir5wIq4x
         3D2fj7bCdhZlgP8yNUvNDTTsQjRWF1qaOOLqhLyVWI/WcW4+4LCtIRLMU54+/qaeuwP2
         fig4ZWs/DP0gFcrnUOhvYJCi2JoyHIGVzSfNA53wu0csTHelxB3rZ1Uyjd3jZ0ARWyUH
         WptenwygGWhBujffIjMsGDVZRYRJwKExAB+LOCUWC8hd/vHx2K+PmVLX2NPwSBl5OfAP
         zbUA==
X-Forwarded-Encrypted: i=1; AL+hErEv1entPzQ348rjyaqfHnMEKByQRHC2Jf+zedZPE1IWBOF+W/Z/KIbqKUFIN5MVVZkm7J6gl0EKSQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF/uRa1s79Ix88/44nEc8de47duczwpi1R226jOaQBOAzI3xylI
	5KWgiVhwmcqI8ZKCXXsMWH8W3thNTPTeNsYMfeHTOk5Spu5j2h0sxWLQ
X-Gm-Gg: AZFdTZflFYP5cd0jSf6psdxGcuhB/mI6mqo613e2nQRAPkv3pOQCIUOLgxYvcFrvZ3H
	Hj3dR/eIMQ+YtE0zPFhj8po8jfveNU/tCuOnBDHrAdqlIyxYU+mhr3WE9XrTeN3uDB2VKyKLgAs
	osIg4ZaJ2R76ILdLu6rDw0f82RZL5B/BBnq/P4yfNGs1vI4ysi6oAWNfsMmxiq+o9sJuzR4fkIU
	usne+oRMKbNWMXz3+BhywrSiE+KoVTNxzICqa4U9t2ov3GASZon+KM+Tf0N37qYSTA3AwfWZLj9
	W4QXYstmv5PHZWmJh8pHMtOUGv/fEXjmEJNv4xO1RArOoX7y+hwVQxZOTCX+HrsdsYdkO6GFecr
	eft1gR4+qAbffOEmZwBZbSiMkvYU3eTtogdgOS+3xDYd5y7DkzewaeqcuOLBaNY5n1Sq+BJHPlK
	mJGP3jC7brSUsU2DS93STv97r9L8z2uksOvv/0l2vAJ62PcDE28yV/FBXMRHO/Gqr4fdrJgh4VE
	P9zarEwXy9Gz+IOFhSp2MsinWWM8g0JHnkAy3u+TK5BegX2u0Mak+JSVhdgGCgVLhLouE5w+4fi
	DRgMsw/0M8guqx5XtA9Oe/YsBc7K9dpk8yCMRB//obZfOfzi5hVHo4M5PLVnQ4NxE0lK8XjBvpp
	5xFRKPMekWxUDwuHCkQ8CqlC74Jo33G4sOHBwX3I=
X-Received: by 2002:a17:90b:1ccd:b0:3b7:e55b:c580 with SMTP id 98e67ed59e1d1-3b84bd78cabmr2036935a91.34.1796742138219;
        Tue, 08 Dec 2026 07:02:18 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.02.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:17 -0800 (PST)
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
Subject: [PATCH 5/8] regulator: bq257xx: Add SC8886S OTG voltage range support
Date: Tue,  8 Dec 2026 23:01:43 +0800
Message-ID: <20261208150146.591931-6-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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

The SC8886S OTG voltage DAC is 12 bits at 8 mV per LSB in bits [13:2],
with a DC offset selected by the OTG_RANGE_LOW bit (ChargeOption3[2]):
3.00-22.72 V at a 0 V offset with the bit set, or 4.28-24.00 V at a
1.28 V offset with it cleared. The BQ25703A supports a single
4480-20800 mV range instead.

Add two-range get/set voltage selectors and a matching regulator
description.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/regulator/bq257xx-regulator.c | 107 +++++++++++++++++++++++++-
 1 file changed, 106 insertions(+), 1 deletion(-)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index 02221a822471..2c3ffd3024f9 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -73,6 +73,71 @@ static int bq25703_vbus_disable(struct regulator_dev *rdev)
 	return regulator_disable_regmap(rdev);
 }
 
+/*
+ * The SC8886S OTG voltage DAC has an extra range-select bit: depending on
+ * it, the programmed value either maps directly to the output voltage or is
+ * offset by a fixed DC voltage. The helpers below translate between the
+ * regulator selector and the DAC field for both ranges.
+ */
+static int sc8886s_vbus_get_voltage_sel(struct regulator_dev *rdev)
+{
+	struct regmap *regmap = rdev_get_regmap(rdev);
+	unsigned int field, range_low;
+	int ret;
+
+	ret = regmap_read(regmap, BQ25703_OTG_VOLT, &field);
+	if (ret)
+		return ret;
+	field = FIELD_GET(SC8886S_OTG_VOLT_MASK, field);
+
+	ret = regmap_read(regmap, BQ25703_CHARGE_OPTION_3, &range_low);
+	if (ret)
+		return ret;
+	range_low = !!(range_low & SC8886S_OTG_RANGE_LOW);
+
+	/*
+	 * The low range stores the voltage directly in DAC steps; the high
+	 * range stores it relative to the fixed offset.
+	 */
+	if (range_low)
+		return field - SC8886S_OTG_VOLT_MIN_UV / SC8886S_OTG_VOLT_STEP_UV;
+	return field - SC8886S_OTG_VOLT_MIN_UV / SC8886S_OTG_VOLT_STEP_UV
+		    + SC8886S_OTG_VOLT_OFFSET_UV / SC8886S_OTG_VOLT_STEP_UV;
+}
+
+static int sc8886s_vbus_set_voltage_sel(struct regulator_dev *rdev,
+					unsigned int sel)
+{
+	struct regmap *regmap = rdev_get_regmap(rdev);
+	unsigned int vout_mv, range_low, field;
+	int ret;
+
+	vout_mv = SC8886S_OTG_VOLT_MIN_UV / 1000 +
+		  sel * (SC8886S_OTG_VOLT_STEP_UV / 1000);
+
+	/*
+	 * Use the low range while the requested voltage fits in it, otherwise
+	 * switch to the high range with the fixed DC offset.
+	 */
+	range_low = vout_mv <= SC8886S_OTG_VOLT_LOW_MAX_UV / 1000;
+
+	ret = regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
+				 SC8886S_OTG_RANGE_LOW,
+				 range_low ? SC8886S_OTG_RANGE_LOW : 0);
+	if (ret)
+		return ret;
+
+	if (range_low)
+		field = vout_mv / (SC8886S_OTG_VOLT_STEP_UV / 1000);
+	else
+		field = (vout_mv - SC8886S_OTG_VOLT_OFFSET_UV / 1000) /
+			(SC8886S_OTG_VOLT_STEP_UV / 1000);
+
+	return regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+				  SC8886S_OTG_VOLT_MASK,
+				  FIELD_PREP(SC8886S_OTG_VOLT_MASK, field));
+}
+
 static const struct regulator_ops bq25703_vbus_ops = {
 	.enable = bq25703_vbus_enable,
 	.disable = bq25703_vbus_disable,
@@ -102,6 +167,35 @@ static const struct regulator_desc bq25703_vbus_desc = {
 	.vsel_mask = BQ25703_OTG_VOLT_MASK,
 };
 
+static const struct regulator_ops sc8886s_vbus_ops = {
+	.enable = bq25703_vbus_enable,
+	.disable = bq25703_vbus_disable,
+	.is_enabled = regulator_is_enabled_regmap,
+	.list_voltage = regulator_list_voltage_linear,
+	.get_voltage_sel = sc8886s_vbus_get_voltage_sel,
+	.set_voltage_sel = sc8886s_vbus_set_voltage_sel,
+	.get_current_limit = bq25703_vbus_get_cur_limit,
+	.set_current_limit = bq25703_vbus_set_cur_limit,
+};
+
+static const struct regulator_desc sc8886s_vbus_desc = {
+	.name = "vbus",
+	.of_match = of_match_ptr("vbus"),
+	.regulators_node = of_match_ptr("regulators"),
+	.type = REGULATOR_VOLTAGE,
+	.owner = THIS_MODULE,
+	.ops = &sc8886s_vbus_ops,
+	.min_uV = SC8886S_OTG_VOLT_MIN_UV,
+	.uV_step = SC8886S_OTG_VOLT_STEP_UV,
+	.n_voltages = SC8886S_OTG_VOLT_NUM_VOLT,
+	.enable_mask = BQ25703_EN_OTG_MASK,
+	.enable_reg = BQ25703_CHARGE_OPTION_3,
+	.enable_val = BQ25703_EN_OTG_MASK,
+	.disable_val = 0,
+	.vsel_reg = BQ25703_OTG_VOLT,
+	.vsel_mask = SC8886S_OTG_VOLT_MASK,
+};
+
 /* Get optional GPIO for OTG regulator enable. */
 static void bq257xx_reg_dt_parse_gpio(struct platform_device *pdev)
 {
@@ -142,6 +236,7 @@ static void bq257xx_reg_dt_parse_gpio(struct platform_device *pdev)
 static int bq257xx_regulator_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	struct bq257xx_device *bq = dev_get_drvdata(pdev->dev.parent);
 	struct bq257xx_reg_data *pdata;
 	struct regulator_config cfg = {};
 
@@ -151,7 +246,17 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
 	if (!pdata)
 		return -ENOMEM;
 
-	pdata->desc = bq25703_vbus_desc;
+	switch (bq->type) {
+	case BQ25703A:
+	case BQ25792:
+		pdata->desc = bq25703_vbus_desc;
+		break;
+	case SC8886S:
+		pdata->desc = sc8886s_vbus_desc;
+		break;
+	default:
+		return dev_err_probe(dev, -EINVAL, "Unknown chip type\n");
+	}
 
 	platform_set_drvdata(pdev, pdata);
 	bq257xx_reg_dt_parse_gpio(pdev);
