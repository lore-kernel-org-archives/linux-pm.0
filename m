Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150841;
	b=eUJJ3F+DiWrkXGTvU0e6kqp8/qnw4l0D3d3biywUZK2CmRRHX4LNltq59ufd73DXsPvJ
	 nqBe15q2MQlWZd/xJAeuEMVsNMTdGa0KccdpLi0ZJTjJeuSgKUrOt3TjpaPdsqjPq49Da
	 I2qmn3PRhbOvqtOkx4BWHeCHHhNTJJOkK16X+0BD65GKxgWjlpkcuxpcew7jBSVvvf3V4
	 sT26gpSwgoGQR9vt0xs0cKFbZoTPAPIMPmW4oIlcBPQM6TSeM1I1CCYyFBRReTrpBZ/fy
	 eG5V2nDcHKz9gwDV28KZW89UGZu2EF5JY5455rMLTXBFVD4JQKCEPXaYz9qm2V9gNVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150841;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7C82AW1ypqw2oIrkTbjNPrjKlQ5JCpTPxxIwMQA7izg=;
	b=v8QsCHCkoXnMxgrPL2hxPMAKChjwTtjM3qWR9TOXA4uk60dFOYKWSk0fp18FrwGTeHSv
	 PjDw6Ze/A25lTP/hOOANB3YNSBrEn9qHTnJWVcgogAg815dlAWZ5UPx00uYjT2LIMtfM7
	 rbENjFZc19dSYUKQFo8aP7p0SytQjHoIPo1bXb9vxpKH6DKkMkU5J/IBeVP1zAsR2gS+q
	 4EAVe2dLXlYYE8Ng+w3WfwpsJD9b45K3o00dTRKU5UHSObSJGAihGsX+HkqJbW++0+mBI
	 QVlHatKt5voFznuKP61dz11ykaUtQSSLQMnS9CtYSoWMUi6X/7zQcuCmGbm0DR+2SKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3um9O+I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0AD60722DA;
	Sun, 13 Dec 2026 08:34:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3um9O+I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150841;
	b=diCzSn/daYu6O7p/cHqpuOa8T6tSsRC1ILFFumkKRAMaOtm5fEWH7P8YaRfrD7wAAAf4
	 66BwXecWJPAhd7bzBkPQvjicYBm7bR6Ql90uqC/Y3WhWJbEizTgNHOHT/nEDACNfxT4T6
	 idwEs44Fto7UEFuBMXPqq8FF6+plH7CAriQQLFxsqbYJWGXEnTizsdT4AQQM/5s6hNsm8
	 vzGhHpH/1dK6CVpQ1kKb6lP2+MgQIlTcM1K2LVLGVgrHAOBXNpIR63rbxCTEc9p252562
	 NNB9ILre8c/IB8oWLKyctipbxsHkIQYpqZucWPTaZwS7KOAGFKZBK2+YeNyiHEO0Msw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150841;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7C82AW1ypqw2oIrkTbjNPrjKlQ5JCpTPxxIwMQA7izg=;
	b=pigerxZDUJVOm2lshGY05Zq6HtkfN9mhlD97gHSTW1o1PuJhZK20pJN6h03BB9lj10J7
	 iPgFRxgYAw4cxxHEaEpKQxDC8PawmpTdbyGu6v54iUPSkxrEAfq3zeXwj9CLNQ7qg9tn1
	 Q80z4YiFfDDeJ5ffSKHgxLtEXN0HWRgDPWKITo5Tngj+XkcNuCABL2oO1wsACc1HpPN7i
	 BEmt0oldZU0becQB2LDDH0P7gLa0Rsl6keMeGjZIh1JcF1Qo0IXFjEphjVsVKa8uvHGwa
	 xYjRd+yX00LXaI5kvBYa8DOCCJFhv/Ui5RB7FVfe/yBxm5aO9B9br3OACnWuz26zA9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F0B571F0157E;
	Sun, 13 Dec 2026 08:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150841;
	bh=7C82AW1ypqw2oIrkTbjNPrjKlQ5JCpTPxxIwMQA7izg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=n3um9O+Ir3qGTj3PJpiEg62BJcjNrF7FLGkn70vVM3U98N4IZxmK0U2QRqHVp3s+G
	 Ufn+W5gLF9X35Zt4i4o/GcRT2hduuntSUaaRO9L8cCLF64Ifhe0LxsAYunzmD8hHxk
	 WQYGklmrsaviwUtm3bjb6bnfmb2LCQdua5bMOezD3WTw6Ol9QZgJSmavd88/pTKZQ8
	 UrlNe86u/1tK2n/TNPRvBOyuiVH343DRLX3jV4qOJoMQQkcpKDEWyMZalj+AYA8Puj
	 ixd0CotXwsGGUhPtrO1nhbKwxUpFNgYFWMY08frontBg8ip/GBvAxusmcES+uJzXT5
	 Z9yjUzdiXzM6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 62E0953317;
	Sun, 13 Dec 2026 08:33:59 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:01 +0530
Subject: [PATCH 5/5] thermal: mediatek: lvts: Add MT6983 support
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
Message-Id: <20261213-aries-thermal-v1-5-0629a8ab2e4b@yahoo.com>
References: <20261213-aries-thermal-v1-0-0629a8ab2e4b@yahoo.com>
In-Reply-To: <20261213-aries-thermal-v1-0-0629a8ab2e4b@yahoo.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Balsam CHIHI <bchihi@baylibre.com>, Laxman Dewangan <ldewangan@nvidia.com>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150837; l=10014;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=xlTlEvAasem0xX72+HFuLstvUGXTYqoYxFBSOJ0v498=;
 b=nl5U3IbQqQZGWiYMdKv8FL4Xm72nf5V36NShYpmUdSdVP2Z7CQGlk6qC8C/Pm1ULqEZQfrdLM
 sqjDUBNY67mDwDdceD8Ij0M8kfj0oiZGfJK0IugkoXWWGsv4tCUQ8BM
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the LVTS data of the MediaTek MT6983 (Dimensity 9000): three MCU
controllers with the 12 CPU sensors, and the AP ones with the GPU, APU,
DRAM, SoC and modem sensors.

Each sensor's slope and calibration are computed from its resistor count
and the resistor-capacitor count of its controller, and the conversion
uses a reciprocal formula, unlike the linear one of the other SoCs. The
constants and the efuse layout are based on the MediaTek downstream
driver.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/thermal/mediatek/lvts_thermal.c | 219 ++++++++++++++++++++++++++++++++
 1 file changed, 219 insertions(+)

diff --git a/drivers/thermal/mediatek/lvts_thermal.c b/drivers/thermal/mediatek/lvts_thermal.c
index c3e41a7f58f6..da72647a045e 100644
--- a/drivers/thermal/mediatek/lvts_thermal.c
+++ b/drivers/thermal/mediatek/lvts_thermal.c
@@ -101,6 +101,18 @@
 
 #define LVTS_MSR_OFFSET_MT8196		-984
 
+/*
+ * MT6983 derives the slope of each sensor from its resistor count in
+ * the efuse: a = LVTS_COEFF_A_OFS_MT6983 + LVTS_COEFF_A_CONST_MT6983 *
+ * count_r / LVTS_COUNT_R_GOLDEN_MT6983.
+ */
+#define LVTS_COEFF_A_OFS_MT6983		(199410 - 280000)
+#define LVTS_COEFF_A_CONST_MT6983	280000
+#define LVTS_COUNT_R_GOLDEN_MT6983	12052
+/* Values for uncalibrated parts: count_r = 12084 and count_rc = 13799 */
+#define LVTS_COEFF_A_MT6983		200153
+#define LVTS_DEF_CALIBRATION_MT6983	10177
+
 #define LVTS_MSR_READ_TIMEOUT_US	400
 #define LVTS_MSR_READ_WAIT_US		(LVTS_MSR_READ_TIMEOUT_US / 2)
 
@@ -109,6 +121,8 @@
 #define LVTS_MAX_CAL_OFFSETS		3
 #define LVTS_NUM_CAL_OFFSETS_MT7988	3
 #define LVTS_NUM_CAL_OFFSETS_MT8196	2
+#define LVTS_NUM_CAL_OFFSETS_MT6983	2
+#define LVTS_NUM_RC_OFFSETS_MT6983	3
 
 static int golden_temp = LVTS_GOLDEN_TEMP_DEFAULT;
 static int golden_temp_offset;
@@ -353,6 +367,36 @@ static u32 lvts_temp_to_raw_mt8196(int temperature, int temp_factor)
 	return div_s64((s64)temp_factor << 14, raw_temp);
 }
 
+static int lvts_raw_to_temp_mt6983(u32 raw_temp, int temp_factor)
+{
+	raw_temp &= 0xFFFF;
+	if (!raw_temp)
+		raw_temp = 1;
+
+	return div_s64((s64)temp_factor << 14, raw_temp) +
+	       golden_temp_offset - temp_factor;
+}
+
+static u32 lvts_temp_to_raw_mt6983(int temperature, int temp_factor)
+{
+	s64 div = (s64)temperature - golden_temp_offset + temp_factor;
+
+	if (div <= 0)
+		return 0xFFFF;
+
+	return min_t(s64, div64_s64((s64)temp_factor << 14, div), 0xFFFF);
+}
+
+static u32 lvts_sensor_calibrate_mt6983(struct lvts_sensor *lvts_sensor,
+					u32 count_r, u32 count_rc)
+{
+	lvts_sensor->temp_factor = LVTS_COEFF_A_OFS_MT6983 +
+		div_u64((u64)LVTS_COEFF_A_CONST_MT6983 * count_r,
+			LVTS_COUNT_R_GOLDEN_MT6983);
+
+	return ((u64)count_rc * count_r) >> 14;
+}
+
 static int lvts_get_temp(struct thermal_zone_device *tz, int *temp)
 {
 	struct lvts_sensor *lvts_sensor = thermal_zone_device_priv(tz);
@@ -1630,6 +1674,135 @@ static void lvts_remove(struct platform_device *pdev)
 		lvts_ctrl_set_enable(&lvts_td->lvts_ctrl[i], false);
 }
 
+/*
+ * MT6983: the efuse words hold the golden temperature (word 0), a 16 bit
+ * resistor count per sensor and a 24 bit resistor-capacitor count per
+ * controller.
+ */
+static const struct lvts_ctrl_data mt6983_lvts_mcu_data_ctrl[] = {
+	{
+		.lvts_sensor = {
+			{ .dt_id = MT6983_MCU_MEDIUM_CPU0,
+			  .cal_offsets = { 0x04, 0x05 } },
+			{ .dt_id = MT6983_MCU_MEDIUM_CPU1,
+			  .cal_offsets = { 0x06, 0x07 } },
+			{ .dt_id = MT6983_MCU_MEDIUM_CPU2,
+			  .cal_offsets = { 0x08, 0x09 } },
+			{ .dt_id = MT6983_MCU_MEDIUM_CPU3,
+			  .cal_offsets = { 0x0a, 0x0b } }
+		},
+		.rc_cal_offsets = { 0x48, 0x49, 0x4a },
+		VALID_SENSOR_MAP(1, 1, 1, 1),
+		.offset = 0x0,
+		.mode = LVTS_MSR_FILTERED_MODE,
+	},
+	{
+		.lvts_sensor = {
+			{ .dt_id = MT6983_MCU_MEDIUM_CPU4,
+			  .cal_offsets = { 0x0c, 0x0d } },
+			{ .dt_id = MT6983_MCU_BIG_CPU0,
+			  .cal_offsets = { 0x0e, 0x0f } },
+			{ .dt_id = MT6983_MCU_MEDIUM_CPU5,
+			  .cal_offsets = { 0x10, 0x11 } },
+			{ .dt_id = MT6983_MCU_BIG_CPU1,
+			  .cal_offsets = { 0x12, 0x13 } }
+		},
+		.rc_cal_offsets = { 0x4c, 0x4d, 0x4e },
+		VALID_SENSOR_MAP(1, 1, 1, 1),
+		.offset = 0x100,
+		.mode = LVTS_MSR_FILTERED_MODE,
+	},
+	{
+		.lvts_sensor = {
+			{ .dt_id = MT6983_MCU_LITTLE_CPU0,
+			  .cal_offsets = { 0x14, 0x15 } },
+			{ .dt_id = MT6983_MCU_LITTLE_CPU1,
+			  .cal_offsets = { 0x16, 0x17 } },
+			{ .dt_id = MT6983_MCU_LITTLE_CPU2,
+			  .cal_offsets = { 0x18, 0x19 } },
+			{ .dt_id = MT6983_MCU_LITTLE_CPU3,
+			  .cal_offsets = { 0x1a, 0x1b } }
+		},
+		.rc_cal_offsets = { 0x50, 0x51, 0x52 },
+		VALID_SENSOR_MAP(1, 1, 1, 1),
+		.offset = 0x200,
+		.mode = LVTS_MSR_FILTERED_MODE,
+	}
+};
+
+static const struct lvts_ctrl_data mt6983_lvts_ap_data_ctrl[] = {
+	{
+		.lvts_sensor = {
+			{ .dt_id = MT6983_AP_GPU0,
+			  .cal_offsets = { 0x24, 0x25 } },
+			{ .dt_id = MT6983_AP_GPU1,
+			  .cal_offsets = { 0x26, 0x27 } }
+		},
+		.rc_cal_offsets = { 0x58, 0x59, 0x5a },
+		VALID_SENSOR_MAP(1, 1, 0, 0),
+		.offset = 0x0,
+		.mode = LVTS_MSR_FILTERED_MODE,
+	},
+	{
+		.lvts_sensor = {
+			{ .dt_id = MT6983_AP_APU0,
+			  .cal_offsets = { 0x28, 0x29 } },
+			{ .dt_id = MT6983_AP_APU1,
+			  .cal_offsets = { 0x2a, 0x2b } },
+			{ .dt_id = MT6983_AP_APU2,
+			  .cal_offsets = { 0x2c, 0x2d } },
+			{ .dt_id = MT6983_AP_APU3,
+			  .cal_offsets = { 0x2e, 0x2f } }
+		},
+		.rc_cal_offsets = { 0x5c, 0x5d, 0x5e },
+		VALID_SENSOR_MAP(1, 1, 1, 1),
+		.offset = 0x100,
+		.mode = LVTS_MSR_FILTERED_MODE,
+	},
+	{
+		.lvts_sensor = {
+			{ .dt_id = MT6983_AP_DRAM_CH2,
+			  .cal_offsets = { 0x30, 0x31 } },
+			{ .dt_id = MT6983_AP_DRAM_CH0,
+			  .cal_offsets = { 0x32, 0x33 } },
+			{ .dt_id = MT6983_AP_SOC_TOP,
+			  .cal_offsets = { 0x34, 0x35 } }
+		},
+		.rc_cal_offsets = { 0x60, 0x61, 0x62 },
+		VALID_SENSOR_MAP(1, 1, 1, 0),
+		.offset = 0x200,
+		.mode = LVTS_MSR_FILTERED_MODE,
+	},
+	{
+		.lvts_sensor = {
+			{ .dt_id = MT6983_AP_DRAM_CH3,
+			  .cal_offsets = { 0x36, 0x37 } },
+			{ .dt_id = MT6983_AP_DRAM_CH1,
+			  .cal_offsets = { 0x38, 0x39 } },
+			{ .dt_id = MT6983_AP_SOC_MM,
+			  .cal_offsets = { 0x3a, 0x3b } }
+		},
+		.rc_cal_offsets = { 0x64, 0x65, 0x66 },
+		VALID_SENSOR_MAP(1, 1, 1, 0),
+		.offset = 0x300,
+		.mode = LVTS_MSR_FILTERED_MODE,
+	},
+	{
+		.lvts_sensor = {
+			{ .dt_id = MT6983_AP_MD0,
+			  .cal_offsets = { 0x3c, 0x3d } },
+			{ .dt_id = MT6983_AP_MD1,
+			  .cal_offsets = { 0x3e, 0x3f } },
+			{ .dt_id = MT6983_AP_MD2,
+			  .cal_offsets = { 0x40, 0x41 } }
+		},
+		.rc_cal_offsets = { 0x68, 0x69, 0x6a },
+		VALID_SENSOR_MAP(1, 1, 1, 0),
+		.offset = 0x400,
+		.mode = LVTS_MSR_FILTERED_MODE,
+	}
+};
+
 static const struct lvts_ctrl_data mt7987_lvts_ap_data_ctrl[] = {
 	{
 		.lvts_sensor = {
@@ -1726,6 +1899,12 @@ static const u32 default_init_cmds[] = {
 	0xC10300FC, 0xC103009D, 0xC10300F1, 0xC10300E1
 };
 
+static const u32 mt6983_init_cmds[] = {
+	0xC1030300, 0xC10307A6, 0xC1030500, 0xC1030447, 0xC1030A30,
+	0xC1030B03, 0xC1030CFF, 0xC1030994, 0xC10308B1, 0xC1030D10,
+	0xC10306B8
+};
+
 static const u32 mt7987_init_cmds[] = {
 	0xC1030300, 0xC1030420, 0xC1030500, 0xC10307A6, 0xC10308C7,
 	0xC103098D, 0xC1030C7C, 0xC1030AA8, 0xC10308CE, 0xC10308C7,
@@ -2126,6 +2305,12 @@ static const struct lvts_ctrl_data mt8196_lvts_ap_data_ctrl[] = {
 	}
 };
 
+static const struct lvts_platform_ops lvts_platform_ops_mt6983 = {
+	.lvts_raw_to_temp = lvts_raw_to_temp_mt6983,
+	.lvts_temp_to_raw = lvts_temp_to_raw_mt6983,
+	.lvts_sensor_calibrate = lvts_sensor_calibrate_mt6983,
+};
+
 static const struct lvts_platform_ops lvts_platform_ops_mt7988 = {
 	.lvts_raw_to_temp = lvts_raw_to_temp_mt7988,
 	.lvts_temp_to_raw = lvts_temp_to_raw_mt7988,
@@ -2136,6 +2321,38 @@ static const struct lvts_platform_ops lvts_platform_ops_mt8196 = {
 	.lvts_temp_to_raw = lvts_temp_to_raw_mt8196,
 };
 
+static const struct lvts_data mt6983_lvts_mcu_data = {
+	.lvts_ctrl	= mt6983_lvts_mcu_data_ctrl,
+	.conn_cmd	= default_conn_cmds,
+	.init_cmd	= mt6983_init_cmds,
+	.num_lvts_ctrl	= ARRAY_SIZE(mt6983_lvts_mcu_data_ctrl),
+	.num_conn_cmd	= ARRAY_SIZE(default_conn_cmds),
+	.num_init_cmd	= ARRAY_SIZE(mt6983_init_cmds),
+	.temp_factor	= LVTS_COEFF_A_MT6983,
+	.temp_offset	= 0,
+	.gt_calib_bit_offset = 0,
+	.def_calibration = LVTS_DEF_CALIBRATION_MT6983,
+	.num_cal_offsets = LVTS_NUM_CAL_OFFSETS_MT6983,
+	.num_rc_cal_offsets = LVTS_NUM_RC_OFFSETS_MT6983,
+	.ops = &lvts_platform_ops_mt6983,
+};
+
+static const struct lvts_data mt6983_lvts_ap_data = {
+	.lvts_ctrl	= mt6983_lvts_ap_data_ctrl,
+	.conn_cmd	= default_conn_cmds,
+	.init_cmd	= mt6983_init_cmds,
+	.num_lvts_ctrl	= ARRAY_SIZE(mt6983_lvts_ap_data_ctrl),
+	.num_conn_cmd	= ARRAY_SIZE(default_conn_cmds),
+	.num_init_cmd	= ARRAY_SIZE(mt6983_init_cmds),
+	.temp_factor	= LVTS_COEFF_A_MT6983,
+	.temp_offset	= 0,
+	.gt_calib_bit_offset = 0,
+	.def_calibration = LVTS_DEF_CALIBRATION_MT6983,
+	.num_cal_offsets = LVTS_NUM_CAL_OFFSETS_MT6983,
+	.num_rc_cal_offsets = LVTS_NUM_RC_OFFSETS_MT6983,
+	.ops = &lvts_platform_ops_mt6983,
+};
+
 static const struct lvts_data mt7987_lvts_ap_data = {
 	.lvts_ctrl	= mt7987_lvts_ap_data_ctrl,
 	.num_lvts_ctrl	= ARRAY_SIZE(mt7987_lvts_ap_data_ctrl),
@@ -2293,6 +2510,8 @@ static const struct lvts_data mt8196_lvts_ap_data = {
 };
 
 static const struct of_device_id lvts_of_match[] = {
+	{ .compatible = "mediatek,mt6983-lvts-ap", .data = &mt6983_lvts_ap_data },
+	{ .compatible = "mediatek,mt6983-lvts-mcu", .data = &mt6983_lvts_mcu_data },
 	{ .compatible = "mediatek,mt7987-lvts-ap", .data = &mt7987_lvts_ap_data },
 	{ .compatible = "mediatek,mt7988-lvts-ap", .data = &mt7988_lvts_ap_data },
 	{ .compatible = "mediatek,mt8186-lvts", .data = &mt8186_lvts_data },

-- 
2.56.1


