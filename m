Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797992395;
	b=I8rsJDC5pbmxxsesyA/B7Kjw52n3mgjIOAXNaNtpoWCaMxLafF+1CbN3rv2iNscZ1M6W
	 LDvViuJAaUJGWNF8uYeeBEcMqi5793enm2QQkyufoaF0uPubDMMAEwwObcN1v8nyFfJOg
	 h/cPFIVlimpHQK+rdSIsSN0LYkAW7gDBCDTMYUbZKO7xSJRk+p/JUzhO74namZ/zDqhRp
	 t4dpRBOCWmJ+qZwDtJXmKZkW3I6Yq80chQwIFw3hDU3L0qk+Jn5FRnKJ6NFCE5dONEqmy
	 cfMMz8+pdDj282XX+Ew+k3hEKEV+rPiE9g4bYz2HZ4PVPhbnIwHK5ixPG6XdUfCWCVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992395;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UkRi/mAHKKt2VqdunWKLEp8tUEZlej9yqdL2Uulwstk=;
	b=3ZYNZqRktzrbLfeYgXBDHvUtG75/+0hmc8PUZUCo/IiqdqsdDjJuJoSPbbhrBEJZutPh
	 GdBzU7IIdABWVrcpwhigATzz31z8A5duBjUTZ4DW6DiVvkeOw5b+iP3xM2UU2iNv3cxnL
	 qsEuNlBR8fcioEV46cEBynwiNl0W0+ysgwCx0C85+1VIQabMeVvX2i0p4XRLYu6YxQWne
	 TOydEzWh/lZeKAtNHcuw8YxN5mVbOlR2dr19FSoFhyTbeRMHle4TrvMYdCFATTV9CxqFj
	 Og/vuy00yHYDhBTH5BCtTuUo7H6ELom7vlBAO9zfKWqsKzXg91aGU99xNDFSh9IizUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgqhufSH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 988C6606A337;
	Wed, 23 Dec 2026 02:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgqhufSH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797992395;
	b=0MqmZ8bpvha6apNZHV1zRlKOjnAPJTFGDTV4DxY8SmluKsdz1nucum0BQPZ2ATS6xcl7
	 yPlzNB9dK1WTP+spmxO45PgXEMR6HkC3maeWz8htCi6aF1KcgDMc+AiyrlgXw37iTvKPw
	 WmZkJTCRJC9vCZJ6L+DcUfGOuauR+4X6mfvpfpvcmGSgso2El/vFH6YA9lvTuhhw6U+1d
	 6rdFPzybcLEGwEzZZi1pwki1xXqDP0A62p8eBS6AW+nMTaPEp1q8CeDHJdo8cS09Ga3ys
	 UtxkSTKYx5Bdze9jd9yhBV+nJ8ZrznvStEriQQs82PFlrxuenas13pZCPSP8AMouRDw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797992395;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UkRi/mAHKKt2VqdunWKLEp8tUEZlej9yqdL2Uulwstk=;
	b=yZG5sw2L0GW7mamD9avIY+EBSmqKOxKJ22J5+IqKMmB97EJcL64UYqPWYbYnlYEs76YS
	 JI9kPa6oPWi27a8gSMqYu693WqBibLiCDTYDKBIrcpV3XqQNF4tDOehxYIgLB37LTeNJK
	 WnpQc+D2qD9GgVmmitPhLHuHHChoOmOc7JhPpFa6srqescpT0+kzeShfSXnI4Ov/BwD8a
	 MONzVykAUfBl+c7Yn6H/Z21tvrPJiTSCQgIWejXGqoW7bVJHb2O8m8AmHtFD71OXtmsyv
	 kz0am0ZpE6+ob65/oj+PryGWaluuIF02DzbPxHlf7bgeGlCYJhuUzY5NBLckHPjHSjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C42A81F000DB;
	Wed, 23 Dec 2026 02:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797992395;
	bh=UkRi/mAHKKt2VqdunWKLEp8tUEZlej9yqdL2Uulwstk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fgqhufSH1ehD5WM9phtlbmNiQ2vWFsW70DVxLoPu/7QZMNVdrLmxn3gtDY5qdoGfd
	 jUxJJFN67nBDi40V9YwGj/fkofY1dXm8EG2ZWPzXDWiJ+xT9gZH80ADa6ccAAZsNNh
	 Y48IbQIIEZ/mx3Cuht2rbqp5hG7pMkBjjtf80O3+LxFDUFFwvm7sZfHFEh8T/VKfCh
	 pV4OxZTijOIFGouR0HEySBRibzH/3NUlV4iyPailE8e/3Usxplk7IpxDIapCpHcz5g
	 J4svhsISYBCkg7FZ3Cee+vFGQmzEC9VdCnF238Obgh68Ddh3DFLEduC8tCo7Z1ynw3
	 vdQcTy8iyys5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4F10156D38;
	Wed, 23 Dec 2026 02:19:54 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Wed, 23 Dec 2026 02:19:52 +0000
Subject: [PATCH v7 2/2] thermal: amlogic: Add support for A9 thermal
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
Message-Id: <20261223-a9-thermal-v7-2-c0caca5835c9@amlogic.com>
References: <20261223-a9-thermal-v7-0-c0caca5835c9@amlogic.com>
In-Reply-To: <20261223-a9-thermal-v7-0-c0caca5835c9@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797992392; l=6389;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=U1x44iYoBni686u4YHnpR184JfbCNWT0Cb8vodkCEAE=;
 b=6ZTeufD4XjSzlgIB7HF1k5sWqgRk7GlD2Mv/RTf7iJbh/RO7P4Cn6QRy7p2Skh5trSU7+iz52
 4oQFOwbLWmeAPuk82AbJBK4LJ9mnEJ/NBT0jtaHDcbOR+xRShbDyfj0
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
 drivers/thermal/amlogic_thermal.c | 91 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 91 insertions(+)

diff --git a/drivers/thermal/amlogic_thermal.c b/drivers/thermal/amlogic_thermal.c
index 8971c5304e5d..81a571032962 100644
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
@@ -139,6 +153,56 @@ static int amlogic_thermal_code_to_millicelsius(struct amlogic_thermal *pdata,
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
+	s64 factor, uptat, uefuse;
+	u32 temp_code;
+
+	uefuse = pdata->trim_info & TSENSOR_TRIM_SIGN_MASK ?
+			     ~(pdata->trim_info & TSENSOR_TRIM_TEMP_MASK) + 1 :
+			     (pdata->trim_info & TSENSOR_TRIM_TEMP_MASK);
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
+	temp_code = ((factor >> TSENSOR_CALIB_SHIFT) & TSENSOR_TEMP_MASK) + TSENSOR_CALIB_OFFSET;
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
@@ -147,6 +211,9 @@ static int amlogic_thermal_enable(struct amlogic_thermal *data)
 	if (ret)
 		return ret;
 
+	if (data->reset_temp_code)
+		amlogic_tsensor_setup_hw_reset(data);
+
 	regmap_update_bits(data->regmap, TSENSOR_CFG_REG1,
 			   TSENSOR_CFG_REG1_ENABLE, TSENSOR_CFG_REG1_ENABLE);
 
@@ -155,6 +222,9 @@ static int amlogic_thermal_enable(struct amlogic_thermal *data)
 
 static void amlogic_thermal_disable(struct amlogic_thermal *data)
 {
+	if (data->reset_temp_code)
+		regmap_update_bits(data->regmap, TSENSOR_CFG_REG2,
+				   TSENSOR_CFG_REG2_ENABLE, 0);
 	regmap_update_bits(data->regmap, TSENSOR_CFG_REG1,
 			   TSENSOR_CFG_REG1_ENABLE, 0);
 	clk_bulk_disable_unprepare(data->num_clks, data->clks);
@@ -260,6 +330,13 @@ static const struct amlogic_thermal_soc_calib_data amlogic_thermal_g12a = {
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
@@ -278,6 +355,13 @@ static const struct amlogic_thermal_data amlogic_thermal_a1_cpu_param = {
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
@@ -297,6 +381,10 @@ static const struct of_device_id of_amlogic_thermal_match[] = {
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
@@ -341,6 +429,9 @@ static int amlogic_thermal_probe(struct platform_device *pdev)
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


