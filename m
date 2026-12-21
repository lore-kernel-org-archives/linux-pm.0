Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797855227;
	b=qF5/ebx01s2kjCqbMYKEg1RxF5aGi6lnVN41jPOowY+VFGWU06QY4+Elyl3wHx0gpQCi
	 eyQJGqZbVbcDlaxXUVa6/yAkR+UHKwDCnGq0wm0q1Sp3KH7w6eSGhje8zjReVyREf/Alt
	 v+bkZi5mCaz28dVP6lFH/echrSJJun4WtDqYahN2+0BTZQytpH9TXdpGviQCv36tnezt1
	 TGDIVyYhCkascsMc0s65JNPphCCSF8V1nZiYyZe74w0jMehWM7uGsFjgn9BKn5v3GC2XH
	 3XOhc6B/xPXu+WpednmKCDXJjS8wZdUr2E2YWfmTznlactjJbsUhQoT2MKdSXVQaamw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855227;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=uzwnvfDNCA87WBHC/y5fsek7TY1QzT9Q4T6YArb3uBY=;
	b=vKGPTNK8XYipJA1PAci+IqKx5kx+OZXwbOKqcvb2s7itfXDSx5pMtEd2RDP9ZqQU+f3I
	 Cb9iX0k4gtLvPwcFX2V49pQmuQmnmvf6ng7Lqr86Riuj5ygFanH4sYt0idgDVmYEgI7l/
	 TGqb1ZFgLcqAXq+xDG5TRvD1a/nJzE+wqx1ppiB3wLwyaizTOvdAGZixaS9KS7QKkOVqi
	 qz4aOqM4T6dunB2qHpNvcqOk1bBAYdXJuM3D2zAUpkL+Ril3RSMvvVS7nK6PwQhw5HmPb
	 B+jt21Cbymc3vCHual806LmH9bLL6SOI/0XwAgC5OzXaaS+0qCLiiYtdUm0CxDOBGgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVgtmx2y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E64606A68D;
	Mon, 21 Dec 2026 12:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVgtmx2y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797855226;
	b=OL/JS7MyhBRwjGrkNLCQP6NZvTAd8hIe6icWAhwwU2R3bHqqCOB0m9aXjNMnhR+fdkmR
	 NPkJU9EruXLLGVHP22rlpJ+Efwi1e8TYd4kiPLecfSInc6ylWp+2oxhV1rZz8OkwtQuA6
	 wV62d5OmQdwKjYl7+FswOiXgOhiw15JnLFeiTo12quZhvsr7FSPeCq64VPVGuVoE/wTva
	 WO5wVXm5VZY1cyPoaCvEWO8UUDDIGZxa+kw65FBCvV9YNMSuUrVDIC00uL9g8nrXgHlpD
	 cGQpuTsW023lPWdxnswbiT0AIxhldg/Gc5EXJhkhaw1q1/HXBk3UMXWtjjME8hRCsLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797855226;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=uzwnvfDNCA87WBHC/y5fsek7TY1QzT9Q4T6YArb3uBY=;
	b=MvQiSTz1y7gnai5dx1VLaxbQgHI6KgM9e//ToM8XLZaWVCWWGb8j4TRL7w7ojCV3q8Um
	 0nx5iazBgNh8yvxHuUIGYVx85l6s3Yo5lvTqFnarJpY50d+f3voRovbs8COe4WabMIC7y
	 POYRkkoJsFkvDOPBAYcH6a6MxqxxrgSZtkZagrZuBB2ueqOyZAnpbd6sKJzcAzdYQX5oy
	 Qc8t/Xcnay7rgXfCDFi+hLxC7iQvYC3Zy2mIFhqOfP3YmDU+Iv6l6m21tge0ce2Wa0Jyj
	 Mq47XlVDjn/gUtfTYww7DmTdSZr5BcMcSwBiRopN+rgdBHT12PPUQaPVeo+RlgTP1sg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2BE561F000D9;
	Mon, 21 Dec 2026 12:13:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797855226;
	bh=uzwnvfDNCA87WBHC/y5fsek7TY1QzT9Q4T6YArb3uBY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KVgtmx2yLUVQwfNI7ECYB8zLO1dLDr08em7dIwei6/6eDa17VNdzh83WYpRNCtZlI
	 rlGIRemN3Hwc39NUYBMGVyBaun87YmoQK6C1dAWDEoPJ8L00szyy3eHFK0f3JK3Kqk
	 V7ZsOK6F0lL0lYFrH0XSKAPnn4SyBgm4Of4GXE7kOV5LNYrs34sWnjz3IymMV9fsgD
	 CLukBXatvu+jvhZFAZTQ6F5YfO/9Bd4DTovIESWBU7NDv8XnXFppuWLl3hExibGJf2
	 CGzAyAERLDdz1TkAPfOlSzlt2v77veiYWD+eTP54IRqPcmmIS2SvoNfgqu0Gb3VPeI
	 wYIhqzMbv+YnA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 759C85623A;
	Mon, 21 Dec 2026 12:13:45 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Mon, 21 Dec 2026 12:13:38 +0000
Subject: [PATCH v2 5/5] thermal/drivers/mediatek: Add MT6797 support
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
Message-Id: <20261221-mt6797-thermal-support-v2-5-3ba853f2f264@protonmail.ch>
References: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
In-Reply-To: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Henry Yen <henry.yen@mediatek.com>
Cc: Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797855223; l=4526;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=mTXhvIcMDxPFr8dwWjtpDNObabZ7nx++B4KtFAyQ21M=;
 b=t6KBnBQqhFmQLMlGP1MbrPOozIjpC3pn4yFu3836wyFX8SMQNtb/95roeQNXFkdaT81WOm6dT
 sGktTkbM7OhAWLGN3Ob3FULhVpsYipkWA/GU/fKz0ozEPhpVd0ZLIhC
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
index 2a1ddb94ef37..b68e92865158 100644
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
@@ -1224,6 +1318,10 @@ static const struct of_device_id mtk_thermal_of_match[] = {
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
2.56.1


