Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797855226;
	b=1t4DWpwJzovAxcO+pu5yFnKUdPtg5py8nbdonGlz58MvuEWocqC39eUckZH00JKsyWNl
	 yUjdq1CpQDRslwKG3otMJmWeWzTM54YyWFm6hQSuujgfejUcpYUBevFjJLAEC8FmvCmHo
	 pKeZeMZjDwDvLdLj9OJhMQFLwD5B3aglL1idGHS3tQxtCDzORKtJvxGzYCwTenlnL8YJF
	 IZkyLCS5YdoIh8yM2zG3rfdmboMFnJTPlVj74hztqEU4lvK2gUxvcBCG+shIUrTm88aAU
	 OhsEkjPPvAqaWxKx/5yuVFqiAMjH32BGy5qIv10BzE+8h8mukIWwqDLhGPohtbbdryg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855226;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3mk1dAx8ekcc5YxnHqlf3krEC+keYekcsCOz2xwtQ9w=;
	b=2amXk5MjoQYYD74sweEKBp7Wifb/IkEFfpxO6UdUFRF5jfuda5iR4Qxqh7XTMsOfDKwB
	 aNpKZABmjgm6XXcEVkenNyH+rCWxodVWiVrdthr6izb5vK0efbIygqkQHI1YqxX0OaMIb
	 PwKMt7z+BAfYvjeiwOg2PpNdFLmRRs8jHvAyQBkfmVR6i24ujUoUwgteK2z1qLVKg9h2E
	 8WBC3xrHZSTLhcUARSytzib7bTHQ72J/8/ac+XsmBDyGeeBrfNn0GSRZYgWoqa1LICbtz
	 jmVcTLV43tjmlmBB0zqahZqHV5U8Oqj0quHy6bb+AngVNs7Nk2lSCvrM2jdAkKZx25w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C76rNJdw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D41606A33C;
	Mon, 21 Dec 2026 12:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C76rNJdw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797855226;
	b=WJzkU5q3aGf+3HR1RcP5/Ckzc8mcglB21WH5wEIfXPrMZDfaOabqe+aOg6gGWS4v9r7C
	 +tbdoO2SdS0Y461YjfyKxQIHPdVUvyHXAfMvvv2BBM870J7Rk0oO+Jf6W6vUjBxJNvU4C
	 4aQoRzkCeIi37pOKCaiBxTQdnmC0ydN4amRHEUttNYFPX857ZQj4pQp23dMxbu3lgVu+D
	 VPIxWLQfaXOHNGhlvsbBN87TUgMH6DghOPi8wp+Mk3/U7+QlUFDvHUCQxJy0FlISNm70m
	 YDi8NLYxGlla0qCYK2J+DwHelA5l0mnmisMo2++eLso+l7+fKS6o0nm91e1X1Ni6hJw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797855226;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3mk1dAx8ekcc5YxnHqlf3krEC+keYekcsCOz2xwtQ9w=;
	b=scMUTjpiQw8TpHbb3xNS0GRLHdseUfL+njBMdyjKD0qPPr/NikokhXFW9tpSIqAW0YEU
	 XkW/22RWVySGbuxaaiCfrapTNjWJHL1r55FL4g94dGeCS4jC+HB+jAMf3i98pwnw/35uL
	 0QnVH45fztg4mZ5AAySAP8T2eS167xu3+BgTdWJGVoq5FINbaOUheyXp6R8AOkMaoyKkZ
	 gFvaJczs9mGB7LWTpiEbtEpzFauegv7P+UtiBQ8Ac/EeP7JqDpXyhCppvXvVAqG87W0T2
	 K9xvDbXbyMaotuhc8hBPVpIE32wCLYtIVC26YAVTUo9SO8AURdc+iVUsUB0qcfFzXSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B4731F000DB;
	Mon, 21 Dec 2026 12:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797855226;
	bh=3mk1dAx8ekcc5YxnHqlf3krEC+keYekcsCOz2xwtQ9w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=C76rNJdwjRTMiDPwAVomKwD6YXSFoysrhnHwxFyCp1TnF2AwK5BtifoB6J0zBds3b
	 d+aBAIPdQywlvc56Orw/J7iX2oTxDd3LkASRaEKycg35MgEyPwkJ8TvRSF3mLWhyu/
	 eMz5wM+B68dYEggTTh7vliKOvSGFDGB9F+US7a/UCNP/ZEpndSg6N78da+zGJp4+v1
	 O2EM5lPIirKOpOi89RTY7YJWiDFQlJDhavtx9Pi1ZsUy3CWBSy86+9Gn58yXbi/sG/
	 Irgd1kg4v4b9848yNeYELV024UOUCuUlomtU7VTSDrPqhAO6AJyFWRyovX/htXAKqy
	 iCAkQU/Mq5S2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B788A5622E;
	Mon, 21 Dec 2026 12:13:44 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Mon, 21 Dec 2026 12:13:35 +0000
Subject: [PATCH v2 2/5] thermal/drivers/mediatek: Add efuse calibration
 support for mobile SoCs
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
Message-Id: <20261221-mt6797-thermal-support-v2-2-3ba853f2f264@protonmail.ch>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797855223; l=6030;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=IzP5KgX4j5Ss+uCXwWVTlvnFdtkn7JSzplMIDrefHsA=;
 b=zE+Oe1FSQCROk3s/MAwONT41URMFD3uE66tgnX1cXTPJ3s3tzSYmiFL41x3+uBhl6IHwD34tx
 N8sHYWZRU8LAX4vuHbjyc/XcbcdU3+ljDwTwwZkP0g6qOz038NNTwSZ
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
Reply-To: bengris32@protonmail.ch
Content-Transfer-Encoding: 7bit

From: Ben Grisdale <bengris32@protonmail.ch>

The efuse calibration layout on mobile MediaTek SoCs (MT67xx / MT68xx)
seems to sit in between the V1 and V2 layout. Whilst it overall is
mostly V1, it has additional entries for ADC_OE, which is otherwise
only seen in the V2 efuse layout [1] [2] [3] [4].

The downstream driver's implementation for raw_to_mcelsius uses a modified
version of the V2 calculations, with differences being: VTS value for each
sensor and slightly adjusted constants / slope correction.

Link: https://github.com/helio-x20/linux/blob/helio-x20/drivers/misc/mediatek/thermal/mt6797/src/mtk_tc.c#L326-L659 [1]
Link: https://github.com/NotKit/kernel-4.4-alps/blob/master/drivers/misc/mediatek/thermal/mt6757/src/mtk_tc.c#L257-L570 [2]
Link: https://github.com/LineageOS/android_kernel_xiaomi_mt6768/blob/lineage-24.0/drivers/misc/mediatek/thermal/mt6768/src/mtk_tc.c#L280-L643 [3]
Link: https://github.com/LineageOS/android_kernel_xiaomi_mt6768/blob/lineage-24.0/drivers/misc/mediatek/thermal/mt6873/src/mtk_tc.c#L212-L584 [4]
[rva333: select calibration value from the struct field instead]
Signed-off-by: Roman Vivchar <rva333@protonmail.com>
Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 drivers/thermal/mediatek/auxadc_thermal.c | 78 +++++++++++++++++++++++++++++--
 1 file changed, 75 insertions(+), 3 deletions(-)

diff --git a/drivers/thermal/mediatek/auxadc_thermal.c b/drivers/thermal/mediatek/auxadc_thermal.c
index 57a067dc4a94..4c8f155c8a50 100644
--- a/drivers/thermal/mediatek/auxadc_thermal.c
+++ b/drivers/thermal/mediatek/auxadc_thermal.c
@@ -140,6 +140,12 @@
 #define CALIB_BUF0_O_SLOPE_SIGN_V1(x)	(((x) >> 7) & 0x1)
 #define CALIB_BUF1_ID_V1(x)		(((x) >> 9) & 0x1)
 
+/*
+ * Layout of the fuses providing the calibration data
+ * These macros could be used for MT67XX and MT68XX.
+ */
+#define CALIB_BUF1_ADC_OE_V1_5(x)	(((x) >> 12) & 0x3ff)
+
 /*
  * Layout of the fuses providing the calibration data
  * These macros could be used for MT7622.
@@ -180,6 +186,7 @@ enum {
 
 enum mtk_thermal_version {
 	MTK_THERMAL_V1 = 1,
+	MTK_THERMAL_V1_5,
 	MTK_THERMAL_V2,
 	MTK_THERMAL_V3,
 };
@@ -724,6 +731,36 @@ static int raw_to_mcelsius_v1(struct mtk_thermal *mt, int sensno, s32 raw)
 	return mt->degc_cali * 500 - tmp;
 }
 
+static int raw_to_mcelsius_v1_5(struct mtk_thermal *mt, int sensno, s32 raw)
+{
+	s32 format_1;
+	s32 format_2;
+	s32 g_oe;
+	s32 g_gain;
+	s32 g_x_roomt;
+	s32 tmp;
+
+	if (raw == 0)
+		return THERMAL_TEMP_INVALID;
+
+	raw &= 0xfff;
+	g_gain = 10000 + (((mt->adc_ge - 512) * 10000) >> 12);
+	g_oe = mt->adc_oe - 512;
+	format_1 = mt->vts[sensno] + 3350 - g_oe;
+	format_2 = (mt->degc_cali * 10) >> 1;
+	g_x_roomt = (((format_1 * 10000) >> 12) * 10000) / g_gain;
+
+	tmp = (((((raw - g_oe) * 10000) >> 12) * 10000) / g_gain) - g_x_roomt;
+	tmp = tmp * 15 / 18;
+
+	if (mt->o_slope_sign == 0)
+		tmp = (tmp * 1000) / (mt->conf->cali_val + mt->o_slope * 10);
+	else
+		tmp = (tmp * 1000) / (mt->conf->cali_val - mt->o_slope * 10);
+
+	return (format_2 - tmp) * 100;
+}
+
 static int raw_to_mcelsius_v2(struct mtk_thermal *mt, int sensno, s32 raw)
 {
 	s32 format_1;
@@ -930,7 +967,8 @@ static void mtk_thermal_init_bank(struct mtk_thermal *mt, int num,
 	writel(auxadc_phys_base + AUXADC_CON1_CLR_V,
 	       controller_base + TEMP_ADCMUXADDR);
 
-	if (mt->conf->version == MTK_THERMAL_V1) {
+	if (mt->conf->version == MTK_THERMAL_V1 ||
+	    mt->conf->version == MTK_THERMAL_V1_5) {
 		/* AHB address for pnp sensor mux selection */
 		writel(apmixed_phys_base + APMIXED_SYS_TS_CON1,
 		       controller_base + TEMP_PNPMUXADDR);
@@ -989,7 +1027,7 @@ static u64 of_get_phys_base(struct device_node *np)
 	return res.start;
 }
 
-static int mtk_thermal_extract_efuse_v1(struct mtk_thermal *mt, u32 *buf)
+static int mtk_thermal_extract_efuse_v1_common(struct mtk_thermal *mt, u32 *buf)
 {
 	int i;
 
@@ -1025,6 +1063,18 @@ static int mtk_thermal_extract_efuse_v1(struct mtk_thermal *mt, u32 *buf)
 	}
 
 	mt->degc_cali = CALIB_BUF0_DEGC_CALI_V1(buf[0]);
+
+	return 0;
+}
+
+static int mtk_thermal_extract_efuse_v1(struct mtk_thermal *mt, u32 *buf)
+{
+	int ret;
+
+	ret = mtk_thermal_extract_efuse_v1_common(mt, buf);
+	if (ret)
+		return ret;
+
 	if (CALIB_BUF1_ID_V1(buf[1]) &
 	    CALIB_BUF0_O_SLOPE_SIGN_V1(buf[0]))
 		mt->o_slope = -CALIB_BUF0_O_SLOPE_V1(buf[0]);
@@ -1034,6 +1084,22 @@ static int mtk_thermal_extract_efuse_v1(struct mtk_thermal *mt, u32 *buf)
 	return 0;
 }
 
+static int mtk_thermal_extract_efuse_v1_5(struct mtk_thermal *mt, u32 *buf)
+{
+	int ret;
+
+	ret = mtk_thermal_extract_efuse_v1_common(mt, buf);
+	if (ret)
+		return ret;
+
+	mt->adc_oe = CALIB_BUF1_ADC_OE_V1_5(buf[1]);
+	mt->o_slope_sign = CALIB_BUF0_O_SLOPE_SIGN_V1(buf[0]);
+	if (CALIB_BUF1_ID_V1(buf[1]))
+		mt->o_slope = CALIB_BUF0_O_SLOPE_V1(buf[0]);
+
+	return 0;
+}
+
 static int mtk_thermal_extract_efuse_v2(struct mtk_thermal *mt, u32 *buf)
 {
 	if (!CALIB_BUF1_VALID_V2(buf[1]))
@@ -1110,6 +1176,9 @@ static int mtk_thermal_get_calibration_data(struct device *dev,
 	case MTK_THERMAL_V1:
 		ret = mtk_thermal_extract_efuse_v1(mt, buf);
 		break;
+	case MTK_THERMAL_V1_5:
+		ret = mtk_thermal_extract_efuse_v1_5(mt, buf);
+		break;
 	case MTK_THERMAL_V2:
 		ret = mtk_thermal_extract_efuse_v2(mt, buf);
 		break;
@@ -1270,11 +1339,14 @@ static int mtk_thermal_probe(struct platform_device *pdev)
 
 	mtk_thermal_turn_on_buffer(mt, apmixed_base);
 
-	if (mt->conf->version != MTK_THERMAL_V1)
+	if (mt->conf->version != MTK_THERMAL_V1 &&
+	    mt->conf->version != MTK_THERMAL_V1_5)
 		mtk_thermal_release_periodic_ts(mt, auxadc_base);
 
 	if (mt->conf->version == MTK_THERMAL_V1)
 		mt->raw_to_mcelsius = raw_to_mcelsius_v1;
+	else if (mt->conf->version == MTK_THERMAL_V1_5)
+		mt->raw_to_mcelsius = raw_to_mcelsius_v1_5;
 	else if (mt->conf->version == MTK_THERMAL_V2)
 		mt->raw_to_mcelsius = raw_to_mcelsius_v2;
 	else

-- 
2.56.1


