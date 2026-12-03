Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299420;
	b=ZyTH2gAk43yiCe2SbdycnkrbljY3na7JoI3dz9pQ2VJlnt4YfYecFrzQJ7PQQILSnsSw
	 EdZRJEmwoUSYtHtP+UG342ndsKlzi977WvkA7fc7tSJjbgx6wXn3S0Q3krTN1WuG6uKiT
	 2Ayyc0FuHzczM2PckdLZkWTlxsCUooj+Plgo5lUxxP2ziTHGLOKOWq1L0tgF3lvTIu6E7
	 muokYcA6tyAkAtImzN+CvHzX4uRN0+cUahu/ALN28w5LKYyZ6SMcBbM1eBx9yqloWqYRI
	 YFrFCYtrkMpKzxlVhiXaBwO0HXHoi4OmKnns/ov5mlBMRw1Lf9Dxpj1jQNjBcJPb+sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299420;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FhL+IzLPVDO6nO0AldBNoNQbj4vDaHoQsn5eUfoqbPk=;
	b=GeLEZjlhGo63wGhIrJsQ6fssko6Gxyb/onJEH2iDsZgvbreBiR/MWDjSYKjzxoJKR5wA
	 kiu4PkJxNYCidtuHUwsFl27J4Mr5ZNw4RdKSIypwpsnPrxZ9xG8eScsmQ64s8akSUfi6M
	 sTNpQFPtlOENr1p6/lZDN/jsS0Z4ZDkBblHULrdiAY1jIc4w+gbym+ktrWivNJgybtjb2
	 9ij6uOmhKmwHSJ1pxz2TwzMmx58+yCpgEOPwOYWS2byeE4EHFKoggIh6fZIiItkQujo7G
	 gAqdM1w9TdvH2fFMb8cGskVJacqKOfTEFzqjwf0O504sGSz2MVDl1uHolXmlgUK2EMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1L+jhDP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 345E4606A338;
	Thu,  3 Dec 2026 12:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1L+jhDP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796299419;
	b=xwndX7ObCB560e7ObXHLtlpY2D32o2V3gn2EvwPQ0XsPg+6nbnpVxUFyIryG4GrItor9
	 5XVLeQdb7Ly6AZ+VplDMGVLytiHZx7Z/1V3W06Dy+vVoHW6ugE4UeO1k130WcO7Pa6Mwx
	 P+fWYQDZSDx2bR9WYr8waIgXnWTTBXYLiSWeNYsBtiR08gYlfdkW7X20Rbis6q1GsuLuL
	 MW15T+KWb4yOZ85te/ge+5HGEs59jnDLpXRx/dQA6oWyCg4YINxBZhBjNcQEniY/5GlPL
	 fZUanCB6+VvdSZuUL9Ub+xZGW+x6vGFUcZCLA+cfLY/tfTAoAQMmSOIVlGbfPQccbaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796299419;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FhL+IzLPVDO6nO0AldBNoNQbj4vDaHoQsn5eUfoqbPk=;
	b=GqTY3bxZcmkxwOt0uaxeTTrolyHlK+Oc6VHtDsW6Kd/Liiq6Sfl4PDxidxxz00jlPhNv
	 oU4bGlimGYJeMRG4TlaxdybzO0P9UtBB+P5qEm6B6o7wNGluZvXrKopgHrvSbnBc2Y4MG
	 eif33VhTd9jZnj9ZG/sXEQAsm0FvGs4470u7FA8l2h0vDs3zeZxq7W0Ncd2ksnwHboPVt
	 R56Lrw5TIqbRDFvuJJyiv9eFrTCpA31gfY3ge85O69oqCwAFWSWD04vAdTwuRSclQsJle
	 LrDLooN0je4iCdpUlGccG3XyxxsUsvZKDqqHfqXV3Zxti/XWlm0ZUUM+wPM3LsW+RTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A46921F00896;
	Thu,  3 Dec 2026 12:03:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796299419;
	bh=FhL+IzLPVDO6nO0AldBNoNQbj4vDaHoQsn5eUfoqbPk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=e1L+jhDPVeyZ77GTZb9uU8KOSfnP5+vDl+DONrqTsfsn3smXU+fszHf4yK1HK+rFl
	 wHRyEC+Oxj3xauv3XGqyNwvl0KHHDkVdDA7YqhYU3KbC+STXxb7bNtbiAXFr6XjR+A
	 8Br0XaEfWXDCXRxnRsIN2+MJxY72ibi6HTcwrC2W2iNzTWvOksrboov2nDA/kV0ytL
	 QuIk6J0mTq+ffubjBzDRXHT5XSW9Hjr+u4A8HKxV1/Y8aqMmxGqvae/I8rvX5O0u91
	 VnjqJWhIx9YZ6F+K/t7S93g2TG/lWS/+ghtjF+rheohwi7haK0QAQvpKoprZof4pdE
	 O2PYLb/+L3aHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3079D4F959;
	Thu,  3 Dec 2026 12:03:38 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Thu, 03 Dec 2026 12:03:24 +0000
Subject: [PATCH 1/4] thermal/drivers/mediatek: Add efuse calibration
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
Message-Id: <20261203-mt6797-thermal-support-v1-1-19595fe11814@protonmail.ch>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796299417; l=5959;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=WS8ReV65sjnNHvaIFybXOIPhlhR6ZDg5eEL74TThZVs=;
 b=drdv4yEJF3o5pef00Ysx7HWhL/bGL4pdTV7itkjelEv73suySt868miWn2bC/Rk7pzFNKxJ+S
 kXmXnWmJKJwClu4V7+xk0Y/+IDpvKWciCpv/wotk4C7xa5NDbgfrmqc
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
 drivers/thermal/mediatek/auxadc_thermal.c | 93 ++++++++++++++++++++++++++++++-
 1 file changed, 91 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/mediatek/auxadc_thermal.c b/drivers/thermal/mediatek/auxadc_thermal.c
index 434f856c0f04..5b116cbb0af9 100644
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
@@ -724,6 +731,37 @@ static int raw_to_mcelsius_v1(struct mtk_thermal *mt, int sensno, s32 raw)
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
+		return 0;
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
+	tmp = tmp - (tmp << 1);
+	return (format_2 + tmp) * 100;
+}
+
 static int raw_to_mcelsius_v2(struct mtk_thermal *mt, int sensno, s32 raw)
 {
 	s32 format_1;
@@ -930,7 +968,8 @@ static void mtk_thermal_init_bank(struct mtk_thermal *mt, int num,
 	writel(auxadc_phys_base + AUXADC_CON1_CLR_V,
 	       controller_base + TEMP_ADCMUXADDR);
 
-	if (mt->conf->version == MTK_THERMAL_V1) {
+	if (mt->conf->version == MTK_THERMAL_V1 ||
+	    mt->conf->version == MTK_THERMAL_V1_5) {
 		/* AHB address for pnp sensor mux selection */
 		writel(apmixed_phys_base + APMIXED_SYS_TS_CON1,
 		       controller_base + TEMP_PNPMUXADDR);
@@ -1034,6 +1073,50 @@ static int mtk_thermal_extract_efuse_v1(struct mtk_thermal *mt, u32 *buf)
 	return 0;
 }
 
+static int mtk_thermal_extract_efuse_v1_5(struct mtk_thermal *mt, u32 *buf)
+{
+	int i;
+
+	if (!(buf[0] & CALIB_BUF0_VALID_V1))
+		return -EINVAL;
+
+	mt->adc_ge = CALIB_BUF1_ADC_GE_V1(buf[1]);
+	mt->adc_oe = CALIB_BUF1_ADC_OE_V1_5(buf[1]);
+
+	for (i = 0; i < mt->conf->num_sensors; i++) {
+		switch (mt->conf->vts_index[i]) {
+		case VTS1:
+			mt->vts[VTS1] = CALIB_BUF0_VTS_TS1_V1(buf[0]);
+			break;
+		case VTS2:
+			mt->vts[VTS2] = CALIB_BUF0_VTS_TS2_V1(buf[0]);
+			break;
+		case VTS3:
+			mt->vts[VTS3] = CALIB_BUF1_VTS_TS3_V1(buf[1]);
+			break;
+		case VTS4:
+			mt->vts[VTS4] = CALIB_BUF2_VTS_TS4_V1(buf[2]);
+			break;
+		case VTS5:
+			mt->vts[VTS5] = CALIB_BUF2_VTS_TS5_V1(buf[2]);
+			break;
+		case VTSABB:
+			mt->vts[VTSABB] =
+				CALIB_BUF2_VTS_TSABB_V1(buf[2]);
+			break;
+		default:
+			break;
+		}
+	}
+
+	mt->degc_cali = CALIB_BUF0_DEGC_CALI_V1(buf[0]);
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
@@ -1110,6 +1193,9 @@ static int mtk_thermal_get_calibration_data(struct device *dev,
 	case MTK_THERMAL_V1:
 		ret = mtk_thermal_extract_efuse_v1(mt, buf);
 		break;
+	case MTK_THERMAL_V1_5:
+		ret = mtk_thermal_extract_efuse_v1_5(mt, buf);
+		break;
 	case MTK_THERMAL_V2:
 		ret = mtk_thermal_extract_efuse_v2(mt, buf);
 		break;
@@ -1270,11 +1356,14 @@ static int mtk_thermal_probe(struct platform_device *pdev)
 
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
2.56.0


