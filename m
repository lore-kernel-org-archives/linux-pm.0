Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742135;
	b=w39gvMEXql+Gy3saa6wD+xxYYvG2DRzwI0t0VX+CVRkMweyH8lJ/juxC8cZ4LmbrParJ
	 Gy2Cj96B0PMkR/d/A0WWJDVzMZxYN2D4BUh3yaNXXeQjm7qait2i88zjROeXJPLp0gBNc
	 FeF7l+R8wiuesGXZMZ0vGjquXXrSy53s8mVq5Nt+XsSVsSfu2iK2cQ2P+0Un/qVTGa0k9
	 74l1UKzuHcGAb348bFrHS8UAxdaog3lfnOj2jLwXu0DvToPPUtoMzu6DPVXFcYqXwO0la
	 zyWzf7sL4XOGcOJKcvlBYnZ3Md0eNxuuvGytCmp/jdFj5djM3A+xHKnlISJpb9Znurg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tEJZIQB1zYy4JnkTmWScVbwSXHVlMh2Cr77h9W3qWP4=;
	b=5WWw51aecf9gHJPNe6fF7Z3FrPHNHY3vDjyxLp/Rs9zEjMyQN3TfONjOh2IVDDd2IHhF
	 jZey4HXi87TFPI0NPsbHVJj0RNvw9SMwTWr+2WLO8wdHb8g+Kwpv1is5UTpgIWoS5izBd
	 4V/QE2EiZ5Eg3LymQsVnCNMAoS+SBX2Kwhsp4IoA3NdsFVhhKknzbaWQonHZislfhgjof
	 W85UmH69PEDAqfUNkCER/tLI1PhnFfhYMiB/yzq9DEvy3XOUjHWW261nquxc0eStxdumi
	 ZsgyBsRNoMQuTu7uZi+a+FJdAgGGBtHAdI/vE+jM+AobzYA6mNQ8KFjFvTYFXNH3DhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIxlOn0r;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4763606A690
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 15:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4763606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIxlOn0r
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso1500084b3a.3
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 07:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742134; x=1797346934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tEJZIQB1zYy4JnkTmWScVbwSXHVlMh2Cr77h9W3qWP4=;
        b=JIxlOn0rpVhyll67HGkmaCnFrZqpznibaos0MqTjPet/nIca60zEXb4IJT599RBFZQ
         wAl4sY/wO8FpjstMCuiPvwV+oe3ANHGDCHXKgdUSAMtDHD7vdmuby1PsYeddpaxcUJ3J
         hIZXZGgv95d7KToa5lTrr+2OmdKwS0cJZ3unYUvLMR/dofdENPOwavB4L9Fcjm6wFelu
         CyCbhojKh0ehKjAuU52YZrDlwfN1zcezce/IOuSXGLbAHpwQWZL4q3FVxRsuxTbXZujr
         wehL4E1ixZz6U+Smstv0jfOHs9lXT8FisZptFkNMxZIyo4DsDFL0UgW4rRPxh749V8fe
         Nviw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742134; x=1797346934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tEJZIQB1zYy4JnkTmWScVbwSXHVlMh2Cr77h9W3qWP4=;
        b=iib7E1Q7OFlKPCnlGAwG4ArUDpaNCzNc5G8dBV+PP2NTpUWusV+IjUW25M6sofWYiL
         UBgFyfBEMdKRj5JErlfneiSV5iKbKWJM2gwV62mnYMrGwArXTY35ALhEzD3r/NGIjc+o
         HM+fIJ+s42rScmUgx34bmZEvSAYY/cI+Yp7T/Zo70/5y9c0oM68IMrDTcUnOiLKiDiku
         ezbaJidu5fMeVILKQNeBxf14qI6Hs1f0Cxv5zcVTas2DkOEqX8V0k6xVd0X5ACqlagiX
         1BmtdFQ6NuIcXxyVjQT+/knyXFLmyyTmLsI5OFesbFewZR+BrYJcnSyImf+p4QnKst1d
         YLeA==
X-Forwarded-Encrypted: i=1; AL+hErF71hxUtWk8B83pwRsqSWzLdV9r+kqAvLr3Rfwi6qfHaEZozjmzZrPPQBKa6ExVjmowluU8IdXjoA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+CrYgSHUyntyuQU4hfbG3piKbwNYPyNtw/sM0FYaxr+wgKYhff
	1sXiyAtZ0WUFh3UnsiwXpZ6Ry0OdkZdlx5/N7gfGC4gbM6gTePg5gmSK
X-Gm-Gg: AZFdTZdzsUy02tip7M74KdPv8ApGQvM13hpV9bUw79S4H1HfmGlTOePWYssKXd7Bt6N
	XvGQhNgq6SsZ3vFbhH2QCeKyliBDdAfRNl+uM+U2Z5NDpnBefyeu6t+aZBKWvnKR3NpO4Kj18Cd
	RLbKfn6uabAduqVMbqYpfufXoIpRjf1dI4LJVaZNonFDw913d6MHgsc/i7iqjswcKh6yHy5bUxC
	BtkPdXuYQ/u/13gU8u8ygZEHfMaDjS5+37VUOTQbOXqppYOA36W29hVIh+wvZPwkl4TBEAjhEcF
	nHyhskCTCvCqLgDxTqxheRzZ412hVDRN3761hxxjPmIg7Jl1dAJ9aFdSrCJNS8mjMwS+K+8OQaI
	JY/r9zTKk0UKWd7l3w31UQ5vUUFMqykS7jdfg1rryn3Sk1uEJExlUFN6lt0HV6el+PDQ/N4spcP
	UNQ3nHAVCpAgggHLK1U3uIprsow1osWDeN9MZ3kKAEXr7VSVM3Gjzu5gm/82LG7RxfK8lNPCbch
	fsWieS8YE8OXvvPYKgO6zhP55mQfvXFTMTFp8RJ7elHtwqp7iwAkbwkHHHxT7YRKb9gOegrYh+Q
	LucoBn7TazO2hx95B7Kqp4fHrPomO9LCRKF5reUgOIuB2n9XWpsK1mUUxbZbicPycDs9j2Eih/8
	L7KWTxypWILD67x1ECA==
X-Received: by 2002:aa7:8892:0:b0:8e0:91dc:994c with SMTP id d2e1a72fcca58-8e091dc9b1fmr8626937b3a.22.1796742134138;
        Tue, 08 Dec 2026 07:02:14 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:13 -0800 (PST)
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
Subject: [PATCH 4/8] power: supply: bq257xx: Add SC8886S support
Date: Tue,  8 Dec 2026 23:01:42 +0800
Message-ID: <20261208150146.591931-5-jerrysteve1101@gmail.com>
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

The SC8886S reports a Southchip manufacturer string instead of the TI
name, and its charge voltage DAC is 12 bits at 8 mV per LSB in bits
[14:3], while the BQ25703A uses 11 bits at 16 mV per LSB.

Select the manufacturer from the device type at probe, and add the
SC8886S chip info with get/set selectors that program the charge voltage
using the finer 8 mV step.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/power/supply/bq257xx_charger.c | 67 +++++++++++++++++++++++++-
 1 file changed, 66 insertions(+), 1 deletion(-)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 36e675237f97..373e1c8dccb1 100644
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
+ * sc8886s_get_chrg_volt() - Get the maximum charge voltage
+ * @pdata: driver platform data
+ * @intval: maximum charge voltage value
+ *
+ * Return: Returns 0 on success or error if unable to read value.
+ */
+static int sc8886s_get_chrg_volt(struct bq257xx_chg *pdata, int *intval)
+{
+	unsigned int reg;
+	int ret;
+
+	ret = regmap_read(pdata->bq->regmap, BQ25703_MAX_CHARGE_VOLT, &reg);
+	if (ret)
+		return ret;
+
+	*intval = FIELD_GET(SC8886S_MAX_CHARGE_VOLT_MASK, reg) *
+		  SC8886S_VBATREG_STEP_UV;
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
+ * sc8886s_set_chrg_volt() - Set the maximum charge voltage
+ * @pdata: driver platform data
+ * @vbat: voltage value to set in uV.
+ *
+ * Return: Returns 0 on success or error if an error occurs.
+ */
+static int sc8886s_set_chrg_volt(struct bq257xx_chg *pdata, int vbat)
+{
+	unsigned int reg;
+	int vbat_max = pdata->vbat_max;
+
+	vbat = clamp(vbat, BQ25703_VBATREG_MIN_UV, vbat_max);
+	reg = FIELD_PREP(SC8886S_MAX_CHARGE_VOLT_MASK,
+			 vbat / SC8886S_VBATREG_STEP_UV);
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
 
+static const struct bq257xx_chip_info sc8886s_chip_info = {
+		.default_iindpm_uA = BQ25703_IINDPM_DEFAULT_UA,
+		.bq257xx_hw_init = &bq25703_hw_init,
+		.bq257xx_hw_shutdown = &bq25703_hw_shutdown,
+		.bq257xx_get_state = &bq25703_get_state,
+		.bq257xx_get_ichg = &bq25703_get_ichg_cur,
+		.bq257xx_set_ichg = &bq25703_set_ichg_cur,
+		.bq257xx_get_vbatreg = &sc8886s_get_chrg_volt,
+		.bq257xx_set_vbatreg = &sc8886s_set_chrg_volt,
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
@@ -1239,11 +1298,17 @@ static int bq257xx_charger_probe(struct platform_device *pdev)
 
 	switch (bq->type) {
 	case BQ25703A:
+		pdata->manufacturer = "Texas Instruments";
 		pdata->chip = &bq25703_chip_info;
 		break;
 	case BQ25792:
+		pdata->manufacturer = "Texas Instruments";
 		pdata->chip = &bq25792_chip_info;
 		break;
+	case SC8886S:
+		pdata->manufacturer = "Southchip Semiconductor";
+		pdata->chip = &sc8886s_chip_info;
+		break;
 	default:
 		return dev_err_probe(dev, -EINVAL, "Unknown chip type\n");
 	}
