Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798095211;
	b=vXFKMUHxW8rZKrEnJYITWPtTEnSBdgcgjJlponjtVIrkpDbBMhzCQ1RBzzqnX2nL33c7
	 HWoaWC4tJgKnUaFlfxDFiEBo+Ml6a4u0T6oZQTCmzUqbyATOamJZTYAKPZxLjKwYpxZvu
	 KLnMWdEXB7se8nC2ouvTm9hLr++uC3v1xXP+Zlbn5bkZa2dj47d/qt5gggUoL+2jk1nwu
	 as22fF7I4Wmd9ucL6cbuBfv12GF0h6V2b8tLlSJGxbFHlg2gTU/kNrrTUBfHtnkQyy4ja
	 Pz0jTfPSa2FN6dIFu+xkwCtMhu3gyyxZqSQW0Xg62wSjYjATZNtDabwd24COqkA2JeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095211;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZspM+PLkAQcRwWi5M7eioTEpYtFX1Fi3DhHqtLMQcOw=;
	b=1FRQEoJl2rOabYvPGEFcTTY2jzj/Jm1Fy7Rcl7Q3vtuJrGJq9XBEtq3Y3Gdde6TXCWSa
	 W+02HWkK9RA+3Jpu/UpcawnragjMJ/T7Hv7SDMQsy7sQ9i+Fjukqihmm3LNofrbS/1Tru
	 W7DD2jX23ttAwNbQ0gZPXyOquBcgw4ylG0l+upY4Ebe/0AGR80s6OCjNBaZHLlF1L1DYD
	 pHPluGrvqMOHXYssRicFT2/LVhfFJ7Igus0/88R5YbBSYo6q0Oa82okSjcJhRrofN25+O
	 lIOF8u//NwljdyqRIiareoTskBTFrZekkHRXPtgy0ner7c/riDIo3tOHyzVrfBiSnBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dluVFtBw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD40606A684;
	Thu, 24 Dec 2026 06:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dluVFtBw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798095211;
	b=LARUlGvS91q3B9IqS8NbJGqhPuPBnxDuz/z1eAZv6jY9ps5CIqdUtB3tPxWWosdmT/n7
	 PUAcc/8I7VvTSxG8kpjGQQxYLrSAnJctAew6K5a10/yzIG8xXLcabqt93pNkVdMd00Vh5
	 ryzks/nRFrZpqR44aLhhBRHICPiKvvZxhS2fifFHMUE2thmJ5xWIprUTJvBwq5hnqZNgO
	 5J/A/xJDeElGy0LTkgbvGzscD7rAShIMQoVoCwyUy3Ewrvs1uis67B1OnJrFvzLYtGKWz
	 Mo3UE9u7Ns9twWV2LtYKlHgOLgQuNm7nUsFVzoOiaPR3j3QHYBqlr4xoAoaXw8WJKFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095211;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZspM+PLkAQcRwWi5M7eioTEpYtFX1Fi3DhHqtLMQcOw=;
	b=uKK+Yg+yh7En/HJC0ugQGkzlML3SjNcxiZzqvEb0p2S8jSeJ8onkvmPs6JxSrv7wkach
	 keIO6HzmYVDEgkyf/LSXVTP1Pl3HR3B0BEuX/L4lSpCjMmnfMzFRGQwWGsCnU5glm640f
	 OpMLwqO8K+fE0du1NIMjwt87h2RtVTPjMPqbLju+ScfpyEW57x9AvLRh4T9k7et6rk4QO
	 L14JHOK39cPwCTtDJd1AlLzsp6fARLL35ehKEYni40bbBvxUefsiz/qTYNycy7ol53xO8
	 u7UOIPAaIADtv8HPRBaxaSYKQWHTNh9TSV+4ZscrSsFubkDVP8rbAJKv8eRTMZICx6A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 85A2E1F00ACA;
	Thu, 24 Dec 2026 06:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798095211;
	bh=ZspM+PLkAQcRwWi5M7eioTEpYtFX1Fi3DhHqtLMQcOw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dluVFtBw0T1QCu2+rYQULSQ460DUoBqzRvrceLPalORoArje6UoP9NPBfLXC1R8fr
	 HYnXDDcOUyrhtR8gmj1BO9ToNL5/f6tyA1zZWl68cILvJIlCupEsNnMMY8mhyTtQd5
	 lSbu74xU8fF5ofiMIUevUgDZ3Zo4CYEfJG6Cf4ZbXEJcIvu47fkFmJx3tYeY/+guAY
	 xm2jm/F5VRp0pU/sxDy1dtmXci7+4f6PLYvzIUWQcJJniwVOc3NZyO6vYDpYCnVwLO
	 +XsSc9G1WLKrfGzntVX69+Ry2V7HywGhKwB/xDyFAmjFef+tA+9Hc4cW45a/NXRVGf
	 F8JRik6UsFofw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0C966573CC;
	Thu, 24 Dec 2026 06:53:30 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Thu, 24 Dec 2026 06:53:27 +0000
Subject: [PATCH v9 2/2] thermal: amlogic: Add support for A9 thermal
 controller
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
Message-Id: <20261224-a9-thermal-v9-2-6b13e99ebd10@amlogic.com>
References: <20261224-a9-thermal-v9-0-6b13e99ebd10@amlogic.com>
In-Reply-To: <20261224-a9-thermal-v9-0-6b13e99ebd10@amlogic.com>
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798095208; l=6523;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=ybtE6I4VbGJiTJL5xydXbVegJvvQ7s9IAML+EvGrn/c=;
 b=MOzaA+XBWLeN0wH/hM//dJ1U+jZ2ikyM96XmmgVPPxPOM9aMr4wqT7/vR5QK6rnEjP1KLI9ZD
 SBAneNLSw1JAGp21JWCNCHU0oTeQG3eeoPaxKXO6u1LUUdEai60PLtv
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com
Content-Transfer-Encoding: 7bit

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add support for the Amlogic A9 thermal controller.

The A9 thermal controller uses different calibration parameters, requires
separate core and bus clocks, and supports a hardware over-temperature
reset mechanism, and restore the hardware reset configuration after resume.

Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 drivers/thermal/amlogic_thermal.c | 94 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 94 insertions(+)

diff --git a/drivers/thermal/amlogic_thermal.c b/drivers/thermal/amlogic_thermal.c
index 8971c5304e5d..052802d940d9 100644
--- a/drivers/thermal/amlogic_thermal.c
+++ b/drivers/thermal/amlogic_thermal.c
@@ -45,6 +45,17 @@
 		 TSENSOR_CFG_REG1_DEM_EN |	\
 		 TSENSOR_CFG_REG1_CH_SEL)
 
+#define TSENSOR_CFG_REG2			0x8
+	#define TSENSOR_CFG_REG2_HITEMP_EN	BIT(31)
+	#define TSENSOR_CFG_REG2_REBOOT_EN	BIT(30)
+	#define TSENSOR_CFG_REG2_REBOOT_CODE	GENMASK(15, 4)
+	#define TSENSOR_CFG_REG2_REBOOT_TIME	GENMASK(23, 16)
+	#define TSENSOR_CFG_REG2_ENABLE		\
+		(TSENSOR_CFG_REG2_HITEMP_EN |	\
+		 TSENSOR_CFG_REG2_REBOOT_EN)
+
+#define TSENSOR_REBOOT_TIME_MAX		FIELD_PREP(TSENSOR_CFG_REG2_REBOOT_TIME, 0xff)
+
 #define TSENSOR_STAT0			0x40
 
 #define TSENSOR_STAT9			0x64
@@ -85,6 +96,7 @@ struct amlogic_thermal_soc_calib_data {
  * @u_efuse_off: register offset to read fused calibration value
  * @calibration_parameters: calibration parameters structure pointer
  * @regmap_config: regmap config for the device
+ * @reset_temp: the hardware-controlled reset temperature value
  * @use_sm: read data from secure monitor instead of efuse
  * This structure is required for configuration of amlogic thermal driver.
  */
@@ -92,6 +104,7 @@ struct amlogic_thermal_data {
 	int u_efuse_off;
 	const struct amlogic_thermal_soc_calib_data *calibration_parameters;
 	const struct regmap_config *regmap_config;
+	u32 reset_temp;
 	bool use_sm;
 };
 
@@ -104,6 +117,7 @@ struct amlogic_thermal {
 	int num_clks;
 	struct thermal_zone_device *tzd;
 	u32 trim_info;
+	u32 reset_temp_code;
 	struct meson_sm_firmware *sm_fw;
 	u32 tsensor_id;
 };
@@ -139,6 +153,60 @@ static int amlogic_thermal_code_to_millicelsius(struct amlogic_thermal *pdata,
 	return temp;
 }
 
+/*
+ * Calculate a temperature code from a temperature value .
+ * The unit of the temperature is degree milliCelsius.
+ */
+static u32 amlogic_thermal_millicelsius_to_code(struct amlogic_thermal *pdata)
+{
+	const struct amlogic_thermal_soc_calib_data *param =
+					pdata->data->calibration_parameters;
+	int millicelsius = pdata->data->reset_temp;
+
+	s64 factor, uptat, uefuse, temp_code;
+
+	uefuse = pdata->trim_info & TSENSOR_TRIM_SIGN_MASK ?
+			~(pdata->trim_info & TSENSOR_TRIM_TEMP_MASK) + 1 :
+			(pdata->trim_info & TSENSOR_TRIM_TEMP_MASK);
+
+	factor = param->B + div_s64(millicelsius, 100);
+	factor = BIT(16) * factor;
+	factor = div_s64(factor, param->A);
+	factor = factor - uefuse;
+
+	uptat = param->n * factor;
+	uptat = div_s64(uptat, BIT(16));
+	uptat = param->m - uptat;
+
+	factor = factor * 100;
+	if (uptat <= 0)
+		return TSENSOR_TEMP_MASK;
+
+	factor = div_s64(factor, uptat);
+
+	/* Clamp negative values before extracting the temperature code. */
+	factor = max_t(s64, factor, 0);
+
+	temp_code = (factor >> TSENSOR_CALIB_SHIFT) + TSENSOR_CALIB_OFFSET;
+
+	if (temp_code > TSENSOR_TEMP_MASK)
+		return TSENSOR_TEMP_MASK;
+
+	return temp_code;
+}
+
+static void amlogic_tsensor_setup_hw_reset(struct amlogic_thermal *data)
+{
+	regmap_update_bits(data->regmap, TSENSOR_CFG_REG2,
+			   TSENSOR_CFG_REG2_ENABLE, 0);
+	regmap_update_bits(data->regmap, TSENSOR_CFG_REG2, TSENSOR_CFG_REG2_REBOOT_CODE,
+			   data->reset_temp_code << TSENSOR_CALIB_SHIFT);
+	regmap_update_bits(data->regmap, TSENSOR_CFG_REG2, TSENSOR_CFG_REG2_REBOOT_TIME,
+			   TSENSOR_REBOOT_TIME_MAX);
+	regmap_update_bits(data->regmap, TSENSOR_CFG_REG2,
+			   TSENSOR_CFG_REG2_ENABLE, TSENSOR_CFG_REG2_ENABLE);
+}
+
 static int amlogic_thermal_enable(struct amlogic_thermal *data)
 {
 	int ret;
@@ -146,6 +214,8 @@ static int amlogic_thermal_enable(struct amlogic_thermal *data)
 	ret = clk_bulk_prepare_enable(data->num_clks, data->clks);
 	if (ret)
 		return ret;
+	if (data->data->reset_temp)
+		amlogic_tsensor_setup_hw_reset(data);
 
 	regmap_update_bits(data->regmap, TSENSOR_CFG_REG1,
 			   TSENSOR_CFG_REG1_ENABLE, TSENSOR_CFG_REG1_ENABLE);
@@ -155,6 +225,9 @@ static int amlogic_thermal_enable(struct amlogic_thermal *data)
 
 static void amlogic_thermal_disable(struct amlogic_thermal *data)
 {
+	if (data->data->reset_temp)
+		regmap_update_bits(data->regmap, TSENSOR_CFG_REG2,
+				   TSENSOR_CFG_REG2_ENABLE, 0);
 	regmap_update_bits(data->regmap, TSENSOR_CFG_REG1,
 			   TSENSOR_CFG_REG1_ENABLE, 0);
 	clk_bulk_disable_unprepare(data->num_clks, data->clks);
@@ -260,6 +333,13 @@ static const struct amlogic_thermal_soc_calib_data amlogic_thermal_g12a = {
 	.n = 324,
 };
 
+static const struct amlogic_thermal_soc_calib_data amlogic_thermal_a9 = {
+	.A = 9164,
+	.B = 2747,
+	.m = 370,
+	.n = 270,
+};
+
 static const struct amlogic_thermal_data amlogic_thermal_g12a_cpu_param = {
 	.u_efuse_off = 0x128,
 	.calibration_parameters = &amlogic_thermal_g12a,
@@ -278,6 +358,13 @@ static const struct amlogic_thermal_data amlogic_thermal_a1_cpu_param = {
 	.regmap_config = &amlogic_thermal_regmap_config_g12a,
 };
 
+static const struct amlogic_thermal_data amlogic_thermal_a9_param = {
+	.use_sm			= true,
+	.calibration_parameters	= &amlogic_thermal_a9,
+	.regmap_config		= &amlogic_thermal_regmap_config_g12a,
+	.reset_temp		= 110000,
+};
+
 static const struct amlogic_thermal_data amlogic_thermal_t7_param = {
 	.use_sm			= true,
 	.calibration_parameters	= &amlogic_thermal_g12a,
@@ -297,6 +384,10 @@ static const struct of_device_id of_amlogic_thermal_match[] = {
 		.compatible = "amlogic,a1-cpu-thermal",
 		.data = &amlogic_thermal_a1_cpu_param,
 	},
+	{
+		.compatible = "amlogic,a9-thermal",
+		.data = &amlogic_thermal_a9_param,
+	},
 	{
 		.compatible = "amlogic,t7-thermal",
 		.data = &amlogic_thermal_t7_param,
@@ -341,6 +432,9 @@ static int amlogic_thermal_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	if (pdata->data->reset_temp)
+		pdata->reset_temp_code = amlogic_thermal_millicelsius_to_code(pdata);
+
 	ret = amlogic_thermal_enable(pdata);
 	if (ret)
 		return ret;

-- 
2.52.0


