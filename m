Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343975;
	b=tRcMJ93a7v4jwzk8nYwvFlylu65MDx/jXBBpqy2HtrEUCp3EBaFHiiTu7oCmwCpoVqPW
	 C1MlI9bPIeSOHHEHaER0peJAcQ3ZE8GqTiXmEWMCLR/ZTT0VGhAt4Qk/gTxuhhhuxhmv7
	 MTbRzWyf0x3PVti9AeeSUfdWkteeV3lOjipw1kDn8yIJzcvx4xF2NRL1EcykdY81Hipkx
	 o2z7PMuhqNfsU/aN7spsl5Z3b3kF1pgMJE2NjEdywGVQnCfZoIaYUyNFGmf1BTRJreVKR
	 zDiHGQAi3zwHecCbTk5NaA9rpdVVsM4SNyXBXEd7psBIamyjjkVVZ8mQEZrU0wBBkrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jNhM99in00VJEap9uBs4ncoxY43M0hJkFjxx6+NsRzg=;
	b=37BfKImW9Ymhx7HxgYkNOuv/zUI+5fARaHnsqj3vN0Ja+mrjxOnHI7dvlPJQvmDToV2E
	 3hG3cpquP14PV9napcyA96pmwnbjMv/VUvpuA5bxHGOAqWf4v0E4jg3SZIsDIc4TkU7Vh
	 IlJDwk/mavspaDHnF2mLINk36/uJbKApQv1VDJ8208dImAm6Iz6BF98msntxX4Ygyr78g
	 /+1r44agaeiYtMQ4jYTkdAJUHb76YQHVwJ8GQwy7h1igmaYetgIQuRZ/sPXZEYsIqcQZz
	 /Q1JKy109FaQi4nSzTQepGusxnIU+XR8Z9zRF3NANpo1oD8rAgbji+JJeNN7v2yI8PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4XTyIGa;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A349606A31F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A349606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4XTyIGa
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b931543721so413731a91.3
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 06:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343974; x=1797948774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jNhM99in00VJEap9uBs4ncoxY43M0hJkFjxx6+NsRzg=;
        b=u4XTyIGahDk0qfnShJEsPunWDq/Oj9+vbpXhBxDUbP5OKP+y84fwWsoL92DnlidvyG
         YoZtEPvz/O9SR3I/+YjZn+xlGC/rU2VZHCSy6cyrOIXOikFrdBW+GQzFUls9s+3sdxoq
         N6N23i2IfCClVwJHCk+MBpbKxopcmMGCs716ewrVGyIKhl169FesohjNViaQq11kbFx8
         ub1zjQpOdzO/9g19pQtOY7PLXi0Dqs5qzIYFy7/5KBsE/Spplc/PK8MJymYYXEBtH5e8
         IEPDX2A3C1ZVczA8L4co6I1dxVomNB/321OS0f5+jbD2Q64LEaA7D/bF9NEf6Zf70wvH
         ShkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343974; x=1797948774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jNhM99in00VJEap9uBs4ncoxY43M0hJkFjxx6+NsRzg=;
        b=LxlgMF1t2OOuVDNhijHuUI3zZQx2bB3jsOXOZoGejsdqmJbuVzp2vBprbgcxbq7405
         SgTqPgloCPmlYclwGoxYb9DEbVQvyFHZwf9RyCH6UCAYXbX2XqRQ2AJkLw1Ie7ai/lW2
         FYrlXv0ObpEIUP9pWupDyT4abFzBGVrHLs/17bGjzxa2oEkiDpyCR5OeqNZ5thu6mFuN
         +ExfPbDytyBouiAEPMotmtRp54e6y+uzOUrv5ma91diaWuMOf3egvNb9vz5tnFbwYpA7
         ExKl+xrAP8mIjrXgOuPQjQOayyO4NUB3Dvljlc1aRh7a2Wp51Mgk1J42FVPfmaInOu/4
         reCg==
X-Forwarded-Encrypted: i=1; AL+hErH3jFv/gGEv27srT5kiPpP+gkoZPxMgXUwb6Z2vHq9TC4WqPI/0WHHlCnTCIfq7/Kbd70J9uUX2Bg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFW1Olk9aqKQJcs0CWEaAauxf0mHKyxasUCkhVBsFUZFMfx94U6
	m4EzXrnAoeDB7d/UMZ/zDSzs1JsmD0k0PGfDUpsu8xPfhtI052bPnB9C
X-Gm-Gg: AZFdTZcNeTGjmghF5ztrwN006msRUnJ77fdjGd8CyEl4iJvChTX6N/ir3aROKcnejRi
	kIdW3eQnFGp7bd3OoiCBPdMINDEBZlimnncdcFP5LzuxxOcCR0+tLvtTn0gb4dm88B2KC5wsbk5
	msbXOURNwhlMCnke9DpsbJKRHnMr/8U4JJdyj0s2awVZFc66TF1esIJH5dSO/rAUWH6dz7v8xlp
	28DzpgwSWG8IbHB5jRgaPmu8wQfHj+35Xy5CT39C1GB022+ecTdbHxjp79fd1EeJiNk6ya7ZV/a
	C8BOxWUlgwGXLhq4nLELnVSxjxUWpRfOrJk+km20UdrWbcvg0mOoeb9jJN6Z0+yGl0RqpoPYHni
	hv8E/ulEm5BG4GUGDyIuJYvc94q2uabMAD8aNYkJoES9wyoOmfR/5/6XCqUhLu6vPnA/x/4332T
	Dcm7NTCBHxJyHIIY0Mxm9uSnVorQLtWZhGOVGLnx0ywfhl2bjgRpINZPL6kKbdGXNniUGc+qisw
	7a40LrBAu/N6Jmt5wFoGbuYYuQfpO27013OI97DymzS6hYU/MN4VGwn1YOGIVR6vGe8
X-Received: by 2002:a17:90b:280b:b0:3b7:e592:9817 with SMTP id 98e67ed59e1d1-3b9313192c3mr2355477a91.34.1797343973985;
        Tue, 15 Dec 2026 06:12:53 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:53 -0800 (PST)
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
Subject: [PATCH v3 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage range support
Date: Tue, 15 Dec 2026 22:12:06 +0800
Message-ID: <20261215141210.617139-6-jerrysteve1101@gmail.com>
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

The SC8886 OTG voltage DAC is 12 bits at 8 mV per LSB in bits [13:2],
with a DC offset selected by the OTG_RANGE_LOW bit (ChargeOption3[2]):
3.00-19.52 V at a 0 V offset with the bit set, or 4.28-20.80 V at a
1.28 V offset with it cleared. The SC8886S uses the same DAC with wider
ranges: 3.00-22.72 V and 4.28-24.00 V. The BQ25703A supports a single
4480-20800 mV range instead.

Add a two-range voltage getter and a selector-based setter, plus a
matching regulator description for each part.

The setter keeps the current range while the requested voltage fits in
it, and orders the range and DAC writes so the intermediate output stays
below the target. The two registers are written separately, so a range
change while OTG is enabled would otherwise step the output by the
1.28 V offset. Restore the first write if the second one fails.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/regulator/bq257xx-regulator.c | 203 +++++++++++++++++++++++++-
 1 file changed, 202 insertions(+), 1 deletion(-)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index 577b277efd7f..f45c14970332 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -18,6 +18,8 @@ struct bq257xx_reg_data {
 	struct regulator_dev *bq257xx_reg;
 	struct gpio_desc *otg_en_gpio;
 	struct regulator_desc desc;
+	/* Highest voltage the OTG low range can produce */
+	unsigned int otg_low_max_uv;
 };
 
 static int bq25703_vbus_get_cur_limit(struct regulator_dev *rdev)
@@ -73,6 +75,142 @@ static int bq25703_vbus_disable(struct regulator_dev *rdev)
 	return regulator_disable_regmap(rdev);
 }
 
+/*
+ * The SC8886/SC8886S OTG voltage DAC has an extra range-select bit:
+ * depending on it, the programmed value either maps directly to the output
+ * voltage or is offset by a fixed DC voltage. The setter translates the
+ * regulator selector to the DAC field; the getter returns the actual output
+ * voltage.
+ */
+static int sc8886_vbus_get_voltage(struct regulator_dev *rdev)
+{
+	struct regmap *regmap = rdev_get_regmap(rdev);
+	unsigned int field, option3;
+	int ret;
+
+	ret = regmap_read(regmap, BQ25703_OTG_VOLT, &field);
+	if (ret)
+		return ret;
+	field = FIELD_GET(SC8886_OTG_VOLT_MASK, field);
+
+	ret = regmap_read(regmap, BQ25703_CHARGE_OPTION_3, &option3);
+	if (ret)
+		return ret;
+
+	/*
+	 * The low range stores the voltage directly in DAC steps; the high
+	 * range stores it relative to the fixed offset.
+	 */
+	if (option3 & SC8886_OTG_RANGE_LOW)
+		return field * SC8886_OTG_VOLT_STEP_UV;
+
+	return SC8886_OTG_VOLT_OFFSET_UV +
+	       field * SC8886_OTG_VOLT_STEP_UV;
+}
+
+static int sc8886_vbus_set_voltage_sel(struct regulator_dev *rdev,
+				       unsigned int sel)
+{
+	struct bq257xx_reg_data *pdata = rdev_get_drvdata(rdev);
+	struct regmap *regmap = rdev_get_regmap(rdev);
+	unsigned int vout_mv, option3, old_field, field;
+	bool low_range, new_low_range;
+	int ret;
+
+	vout_mv = SC8886_OTG_VOLT_MIN_UV / 1000 +
+		  sel * (SC8886_OTG_VOLT_STEP_UV / 1000);
+
+	ret = regmap_read(regmap, BQ25703_CHARGE_OPTION_3, &option3);
+	if (ret)
+		return ret;
+	ret = regmap_read(regmap, BQ25703_OTG_VOLT, &old_field);
+	if (ret)
+		return ret;
+	old_field = FIELD_GET(SC8886_OTG_VOLT_MASK, old_field);
+	low_range = !!(option3 & SC8886_OTG_RANGE_LOW);
+
+	/*
+	 * Keep the current range whenever it can produce the requested
+	 * voltage: the ranges overlap between SC8886_OTG_VOLT_MIN_UV +
+	 * SC8886_OTG_VOLT_OFFSET_UV and the low range maximum, and changing
+	 * the range while OTG is enabled makes the output jump by the
+	 * SC8886_OTG_VOLT_OFFSET_UV offset.
+	 */
+	if (vout_mv > pdata->otg_low_max_uv / 1000)
+		new_low_range = false;
+	else if (vout_mv < (SC8886_OTG_VOLT_MIN_UV +
+			    SC8886_OTG_VOLT_OFFSET_UV) / 1000)
+		new_low_range = true;
+	else
+		new_low_range = low_range;
+
+	if (new_low_range)
+		field = vout_mv / (SC8886_OTG_VOLT_STEP_UV / 1000);
+	else
+		field = (vout_mv - SC8886_OTG_VOLT_OFFSET_UV / 1000) /
+			(SC8886_OTG_VOLT_STEP_UV / 1000);
+
+	if (new_low_range == low_range) {
+		if (field == old_field)
+			return 0;
+
+		return regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+					  SC8886_OTG_VOLT_MASK,
+					  FIELD_PREP(SC8886_OTG_VOLT_MASK,
+						     field));
+	}
+
+	if (!new_low_range) {
+		/*
+		 * Moving to the high range: write the DAC first so the
+		 * intermediate voltage is below the target instead of adding
+		 * the offset to the old value.
+		 */
+		ret = regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+					 SC8886_OTG_VOLT_MASK,
+					 FIELD_PREP(SC8886_OTG_VOLT_MASK,
+						    field));
+		if (ret)
+			return ret;
+
+		ret = regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
+					 SC8886_OTG_RANGE_LOW, 0);
+		if (ret)
+			goto restore_field;
+
+		return 0;
+	}
+
+	/*
+	 * Moving to the low range: change the range bit first so the
+	 * intermediate voltage is below the target as well.
+	 */
+	ret = regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
+				 SC8886_OTG_RANGE_LOW,
+				 SC8886_OTG_RANGE_LOW);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+				 SC8886_OTG_VOLT_MASK,
+				 FIELD_PREP(SC8886_OTG_VOLT_MASK, field));
+	if (ret)
+		goto restore_range;
+
+	return 0;
+
+restore_range:
+	regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
+			   SC8886_OTG_RANGE_LOW, 0);
+	return ret;
+
+restore_field:
+	regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+			   SC8886_OTG_VOLT_MASK,
+			   FIELD_PREP(SC8886_OTG_VOLT_MASK, old_field));
+	return ret;
+}
+
 static const struct regulator_ops bq25703_vbus_ops = {
 	.enable = bq25703_vbus_enable,
 	.disable = bq25703_vbus_disable,
@@ -102,6 +240,53 @@ static const struct regulator_desc bq25703_vbus_desc = {
 	.vsel_mask = BQ25703_OTG_VOLT_MASK,
 };
 
+static const struct regulator_ops sc8886_vbus_ops = {
+	.enable = bq25703_vbus_enable,
+	.disable = bq25703_vbus_disable,
+	.is_enabled = regulator_is_enabled_regmap,
+	.list_voltage = regulator_list_voltage_linear,
+	.get_voltage = sc8886_vbus_get_voltage,
+	.set_voltage_sel = sc8886_vbus_set_voltage_sel,
+	.get_current_limit = bq25703_vbus_get_cur_limit,
+	.set_current_limit = bq25703_vbus_set_cur_limit,
+};
+
+static const struct regulator_desc sc8886_vbus_desc = {
+	.name = "vbus",
+	.of_match = of_match_ptr("vbus"),
+	.regulators_node = of_match_ptr("regulators"),
+	.type = REGULATOR_VOLTAGE,
+	.owner = THIS_MODULE,
+	.ops = &sc8886_vbus_ops,
+	.min_uV = SC8886_OTG_VOLT_MIN_UV,
+	.uV_step = SC8886_OTG_VOLT_STEP_UV,
+	.n_voltages = SC8886_OTG_VOLT_NUM_VOLT,
+	.enable_mask = BQ25703_EN_OTG_MASK,
+	.enable_reg = BQ25703_CHARGE_OPTION_3,
+	.enable_val = BQ25703_EN_OTG_MASK,
+	.disable_val = 0,
+	.vsel_reg = BQ25703_OTG_VOLT,
+	.vsel_mask = SC8886_OTG_VOLT_MASK,
+};
+
+static const struct regulator_desc sc8886s_vbus_desc = {
+	.name = "vbus",
+	.of_match = of_match_ptr("vbus"),
+	.regulators_node = of_match_ptr("regulators"),
+	.type = REGULATOR_VOLTAGE,
+	.owner = THIS_MODULE,
+	.ops = &sc8886_vbus_ops,
+	.min_uV = SC8886_OTG_VOLT_MIN_UV,
+	.uV_step = SC8886_OTG_VOLT_STEP_UV,
+	.n_voltages = SC8886S_OTG_VOLT_NUM_VOLT,
+	.enable_mask = BQ25703_EN_OTG_MASK,
+	.enable_reg = BQ25703_CHARGE_OPTION_3,
+	.enable_val = BQ25703_EN_OTG_MASK,
+	.disable_val = 0,
+	.vsel_reg = BQ25703_OTG_VOLT,
+	.vsel_mask = SC8886_OTG_VOLT_MASK,
+};
+
 /* Get optional GPIO for OTG regulator enable. */
 static void bq257xx_reg_dt_parse_gpio(struct platform_device *pdev)
 {
@@ -142,6 +327,7 @@ static void bq257xx_reg_dt_parse_gpio(struct platform_device *pdev)
 static int bq257xx_regulator_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	struct bq257xx_device *bq = dev_get_drvdata(pdev->dev.parent);
 	struct bq257xx_reg_data *pdata;
 	struct regulator_config cfg = {};
 
@@ -151,7 +337,22 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
 	if (!pdata)
 		return -ENOMEM;
 
-	pdata->desc = bq25703_vbus_desc;
+	switch (bq->type) {
+	case BQ25703A:
+	case BQ25792:
+		pdata->desc = bq25703_vbus_desc;
+		break;
+	case SC8886:
+		pdata->desc = sc8886_vbus_desc;
+		pdata->otg_low_max_uv = SC8886_OTG_VOLT_LOW_MAX_UV;
+		break;
+	case SC8886S:
+		pdata->desc = sc8886s_vbus_desc;
+		pdata->otg_low_max_uv = SC8886S_OTG_VOLT_LOW_MAX_UV;
+		break;
+	default:
+		return dev_err_probe(dev, -EINVAL, "Unknown chip type\n");
+	}
 
 	platform_set_drvdata(pdev, pdata);
 	bq257xx_reg_dt_parse_gpio(pdev);
