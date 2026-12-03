Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299420;
	b=HaT2Mrsf80LOIK6D80PNHXwDUyHtehhtTuWWIu23R7nxl2MAoBKAJ772trcoihur1kKr
	 CG9zgCAoUpHYU9ZU+R7nft2KHmFd5Ov9yJ8FgyCT2DupqreCN+wuCaLifDqC2Ur0iXnA3
	 ZbHZgcj3eNisVbOju0poQia9bKjxJEik4W2KZrVxjtse87lUekXibMkvTwns2yUPSMoCi
	 9fSaIbpXsy5To1p13D2dHQHXx74+xyL6D2PiwGYQr5sLxzexWfsLqnoD0XR+/vMH7x/JN
	 gE+hHLl7f6cPdiF92oILz51pwvpAEBMpN+ef3f/xZo5rD89BNOKnzqQ7Rqiyv8LzcTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299420;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=U6Fl/zddR647/4YgyDlJ0hsBLDxbybDdBzlu1bY6Kac=;
	b=O4B7ExL4C3ABVjuYV0S4ob/D47SMeY5eDGy+1xyFRDEWWYbYIbGa/DesR67mkqjgeDw9
	 vgW0Yki3/LJzMToxTF9/LPKIGTXU+DTzQT4Z9ENxG8p1j1IjinhHQ1vx29Br/mBxUywPD
	 I9vu3gvmKnoMES/4q8R3sW53WM2woYAbMTQNGVqbAteeiLD5GVzibudgL4pZQ14o599cJ
	 xcmNkhEhjDF/KgWej7hG9Qfnpt4JCTLlLh5GwwiBeimwIzIXs1ECvShE0SONvIXsSyYTs
	 5QYRpQ8tQ28e71lh2wR/881LFgeo9Cfmpewnd1rbj8zvF9NO0FfOjDnkAKlz/DPzEZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEoMm5LE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F97B606A681;
	Thu,  3 Dec 2026 12:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEoMm5LE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796299420;
	b=17NSXPfSbg8rhLOXZ7yj9D7AjwWcMvsZoM9yfJvNZaJZueFGAkhEhoEg+r7nwM6q3DVk
	 x2dZjikwQq4zOC3r4eSkgkZwXdLZulpE8sdaepbNCBIyJiIDNJVB5uglUD0m9MCdCXtW5
	 8/HxVdihOO/UBA5SWarh4VHSFf2Vm+FEfqEDSR+z4XCTQsGh8J5JnjybKURUpZEMr7BRe
	 7F0tfKvW5LvheHX9PUUUe1358GN5OUlS8rjnzIAHfUCLdYtVGKnm5w2lPRA9K95vNAPIG
	 6mjZp3rvg8aU1tIg3smDA0GOSPBHrJLo97tfqYZ2ziCM2VKREeZ8hxdSaNB+ownDrLA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796299420;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=U6Fl/zddR647/4YgyDlJ0hsBLDxbybDdBzlu1bY6Kac=;
	b=HCs2VKvX9KB6p/pFIOuWC1Rc04IQweyDIy0Ke6vnpSs/NTCH9LVfvulMtUO0Y64gK3pE
	 ZMp6lbS9ffijGcED67UdUyTx12LayxJd4bJ1a2dNIn0bEEWcnO2KsnWQ2AU7oqG/FNoVC
	 Ay6Ti21GJrVYhM7XlDz5ndzJjqrZneNw/LtvG8xUzi4pWZFqDqnH3bprtCes13rbQud14
	 eDMa0PU+ZLGtuo47w2OE8euyaEXBfwL/yNKKSSGW+xzNeHRzxIErpeMp+8C7K0iZa27fc
	 7FFPBf+/OEbhpQ8zbj+6WjxOgJaaBSAG/Nm3oJYX5BPLktBZnC8spjLipU564dfzZeg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 225B61F0089B;
	Thu,  3 Dec 2026 12:03:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796299420;
	bh=U6Fl/zddR647/4YgyDlJ0hsBLDxbybDdBzlu1bY6Kac=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UEoMm5LEnSxwttbHyxWejRHB649V9zYR7NSeh6E7Xs3IzfyxBfF97YsExNeN61tPo
	 F7aepJOI71tw6X4a/ol67GfUPA2bB+T4xKJw2eH0koRtPx+myEUGoWaMFHNBstaDiN
	 wUrKVO2oQHCqpQ1AFRA5yBL3+iwmaNJY4UDADOeFAsKzPQtG/7pFBJvJeHND/lbCPk
	 ZRkdX7/B8dwS+9Pju5Ur2I5dIf+AcRSH7pqJjKWAbp+kipwNOcPWzDcnB48Qis1JSL
	 r+Vh+Ux8SPx504/gBwFxywUSHdFa5CaHgNpwky31dDl1cnK0IeUyA8VzSwFsIkIlgN
	 Pnjk+ONLy5u9g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A0E394F968;
	Thu,  3 Dec 2026 12:03:38 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Thu, 03 Dec 2026 12:03:27 +0000
Subject: [PATCH 4/4] thermal/drivers/mediatek: Add MT6797 support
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mt6797-thermal-support-v1-4-19595fe11814@protonmail.ch>
References: <20261203-mt6797-thermal-support-v1-0-19595fe11814@protonmail.ch>
In-Reply-To: <20261203-mt6797-thermal-support-v1-0-19595fe11814@protonmail.ch>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>
Cc: Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796299417; l=4526;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=YRG7CsrH8+/1/CHKETBf6jZljz8o/vesfW0z5HG6/ic=;
 b=dkxE4UiiC8hb+SX4Hmf0nJpSsL7caBCTyRBVDndxdDPdvRaNsT7RlOlh8ybIzljC1ye1af+E7
 deAeeaQ7aTFCVrmhunO57LjavTod1DkkvofxwifymhdFGjVxOTGtXsv
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
Reply-To: bengris32@protonmail.ch

From: Roman Vivchar <rva333@protonmail.com>

The mt6797 includes 4 thermal sensors for CPU, GPU, CCI and overall SoC
temperature measurements and uses v1.5 formula for temperature
conversion.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
[bengris32: set msr_sample to TEMP_MSRCTL0_2_OF_4_SAMPLES]
Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 drivers/thermal/mediatek/auxadc_thermal.c | 98 +++++++++++++++++++++++++++++++
 1 file changed, 98 insertions(+)

diff --git a/drivers/thermal/mediatek/auxadc_thermal.c b/drivers/thermal/mediatek/auxadc_thermal.c
index 319ab741e325..a8d22af7d4ea 100644
--- a/drivers/thermal/mediatek/auxadc_thermal.c
+++ b/drivers/thermal/mediatek/auxadc_thermal.c
@@ -240,6 +240,30 @@ enum mtk_thermal_version {
 /* The calibration coefficient of sensor  */
 #define MT2712_CALIBRATION	165
 
+/* MT6797 thermal sensors */
+#define MT6797_TS1	0
+#define MT6797_TS2	1
+#define MT6797_TS3	2
+#define MT6797_TS4	3
+
+/* AUXADC channel 11 is used for the temperature sensors */
+#define MT6797_TEMP_AUXADC_CHANNEL	11
+
+/* The total number of temperature sensors in the MT6797 */
+#define MT6797_NUM_SENSORS		4
+
+/* The number of banks in the MT6797 */
+#define MT6797_NUM_ZONES		6
+
+/* The number of sensing points per bank */
+#define MT6797_NUM_SENSORS_PER_ZONE	4
+
+/* The number of controller in the MT6797 */
+#define MT6797_NUM_CONTROLLER		1
+
+/* The calibration coefficient of sensor */
+#define MT6797_CALIBRATION		1663
+
 #define MT7622_TEMP_AUXADC_CHANNEL	11
 #define MT7622_NUM_SENSORS		1
 #define MT7622_NUM_ZONES		1
@@ -450,6 +474,31 @@ static const int mt2712_vts_index[MT2712_NUM_SENSORS] = {
 	VTS1, VTS2, VTS3, VTS4
 };
 
+/* MT6797 thermal sensor data */
+static const int mt6797_bank_data[MT6797_NUM_ZONES][2] = {
+	{ MT6797_TS1 },
+	{ MT6797_TS4 },
+	{ MT6797_TS2, MT6797_TS3 },
+	{ MT6797_TS2 },
+	{ MT6797_TS2 },
+	{ MT6797_TS2 },
+};
+
+static const int mt6797_msr[MT6797_NUM_SENSORS_PER_ZONE] = {
+	TEMP_MSR0, TEMP_MSR1, TEMP_MSR2, TEMP_MSR3
+};
+
+static const int mt6797_adcpnp[MT6797_NUM_SENSORS_PER_ZONE] = {
+	TEMP_ADCPNP0, TEMP_ADCPNP1, TEMP_ADCPNP2, TEMP_ADCPNP3
+};
+
+static const int mt6797_mux_values[MT6797_NUM_SENSORS] = { 0, 1, 2, 3 };
+static const int mt6797_tc_offset[MT6797_NUM_CONTROLLER] = { 0x0, };
+
+static const int mt6797_vts_index[MT6797_NUM_SENSORS] = {
+	VTS1, VTS2, VTS3, VTS4
+};
+
 /* MT7622 thermal sensor data */
 static const int mt7622_bank_data[MT7622_NUM_SENSORS] = { MT7622_TS1, };
 static const int mt7622_msr[MT7622_NUM_SENSORS_PER_ZONE] = { TEMP_MSR0, };
@@ -623,6 +672,51 @@ static const struct mtk_thermal_data mt2712_thermal_data = {
 	.version = MTK_THERMAL_V1,
 };
 
+/*
+ * The MT6797 thermal controller has six banks. Each bank can read up to
+ * four temperature sensors simultaneously. It has a total of 4
+ * temperature sensors used across its banks.
+ */
+static const struct mtk_thermal_data mt6797_thermal_data = {
+	.auxadc_channel = MT6797_TEMP_AUXADC_CHANNEL,
+	.num_banks = MT6797_NUM_ZONES,
+	.num_sensors = MT6797_NUM_SENSORS,
+	.vts_index = mt6797_vts_index,
+	.cali_val = MT6797_CALIBRATION,
+	.num_controller = MT6797_NUM_CONTROLLER,
+	.controller_offset = mt6797_tc_offset,
+	.need_switch_bank = true,
+	.bank_data = {
+		{
+			.num_sensors = 1,
+			.sensors = mt6797_bank_data[0],
+		}, {
+			.num_sensors = 1,
+			.sensors = mt6797_bank_data[1],
+		}, {
+			.num_sensors = 2,
+			.sensors = mt6797_bank_data[2],
+		}, {
+			.num_sensors = 1,
+			.sensors = mt6797_bank_data[3],
+		}, {
+			.num_sensors = 1,
+			.sensors = mt6797_bank_data[4],
+		}, {
+			.num_sensors = 1,
+			.sensors = mt6797_bank_data[5],
+		},
+	},
+	.msr = mt6797_msr,
+	.adcpnp = mt6797_adcpnp,
+	.sensor_mux_values = mt6797_mux_values,
+	.version = MTK_THERMAL_V1_5,
+	.apmixed_buffer_ctl_reg = APMIXED_SYS_TS_CON1,
+	.apmixed_buffer_ctl_mask = (u32)~GENMASK(5, 4),
+	.apmixed_buffer_ctl_set = 0,
+	.msr_sample = TEMP_MSRCTL0_2_OF_4_SAMPLES,
+};
+
 /*
  * MT7622 have only one sensing point which uses AUXADC Channel 11 for raw data
  * access.
@@ -1241,6 +1335,10 @@ static const struct of_device_id mtk_thermal_of_match[] = {
 		.compatible = "mediatek,mt2712-thermal",
 		.data = (void *)&mt2712_thermal_data,
 	},
+	{
+		.compatible = "mediatek,mt6797-thermal",
+		.data = (void *)&mt6797_thermal_data,
+	},
 	{
 		.compatible = "mediatek,mt7622-thermal",
 		.data = (void *)&mt7622_thermal_data,

-- 
2.56.0


