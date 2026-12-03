Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299420;
	b=Lt/kk3/xWrawBJlbhJIkoXdg+irn7MGKp+iuGrp+zRamKlE9My5pJRad12vFMJeBLkL9
	 WIQBehkrU7qJIl9BU33xCZqXrYL6l4DELkK1XCFPoNTz7w513t0cCBAluUNYtyQnaOuA4
	 KgYGed65Z1RjkiAkZ+gID2SHiGuddh/AIEFjDr+DMszolz93kHtQEq8klO8LaYfGEKxxD
	 82qiDjaTnkWd7To15q/+3jkk703FHWsNaMCSA+eE76Rt2djwqcingT5SMwvUpq7fNW/DD
	 59eGQdDYf4Zjd5Gdh8ErkvV7oesF90S9pE0SM+NlOiv8ujOmrgYpGRWkhBRiro3jK2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299420;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dPnrP4cA8jF96U5xcdde6gUx+cQPS7i9ZmbVyc8uvtM=;
	b=wKyx4Ke/PpUgCP1XseEUFawAUuLxS01AXl4H90KsvGRFHiVTM0AMWa+s6C3tnJ53nJff
	 f2QRxagZH6eidhi8BewKF4pp250hn0LEYNUZ+PTFBKINp6Ry7yT0FVZNBGF0vKAM0A5yG
	 CfSsHk635lC0d8UScK5yK+FgoOyU5EZfjTrvnQFFEKNhIksnuw2NDJHuWa91ZCyRrRfGM
	 sXpRtOTac1r0WGV3FKGwf/1DK34p0KL9hopdNvyUxtxsy8q4EoeSdnNfWbM+LdqnH8S5s
	 QvzbuIjBzRJLFVJOphF3sE2tC1AUtxMnIgQ6NMbEdk2pT5CCrj2s4hd8Bzl4qWiuQpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fL+zFkyc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBE0606A333;
	Thu,  3 Dec 2026 12:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fL+zFkyc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796299419;
	b=cXqmoo2aKQ90fQuZSKIF1K11gs7wr2DVgQbl1RuLSj6XvdHdOL9g3wCrLoppEZf/B9uJ
	 kFobgYW4rwnbpID3Lkl42QmxvTXnfJgN6/vl7vLC3oM2K9lwcnXXVXde8jpF52TOHODxn
	 nuYNwnwYN5VMVlrhi0FPn+BKwxAmZKYwu/XojvoM7ZGbVeLrQUrJ9Pp+kfzdHUUTavpcJ
	 RkAUM2iBP/wPaiEkEch9jlYWhZYKrsLoupL9Pgqsc9C3Ae+P2tbwx4EdJcaL10enMT/wu
	 YgPWdN7lIYBoBD5pPuyUNPZJW6RTKfrJqJGzv85ZLdYX2qnT02CfWVDaMDegqQT+rsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796299419;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dPnrP4cA8jF96U5xcdde6gUx+cQPS7i9ZmbVyc8uvtM=;
	b=IfxwTQLBsEG72W3cSME4X3ek9Akz9xdSqm/cmXGN/2RSWZfrFj4E+bTIRJjiIvOjFF9q
	 Cmy4GTTYL3tTW8uCBNytIZZz3YojwAlFuhu5+bXVtFKuVt/eCLcf/kjf33HGg0mB/HCtQ
	 hhoYEQlpavPdyqhTxVklPOYF5zcyKdpCKGyWQMIaDUfHz6on0a8qkC3fT8y4pakmzLE0t
	 SLwQQxtjNDg/QAAUvhLaiTk+v+7mHezd4Bw2o5V/kh7P36WW4tGrwvJpb4QswvPgeCl/d
	 pctjI+6Ok8VSWEBOYiGY9E6Piv51K9t88E7kqI6hrbSPred8CsTnCbnudghcrb+D34A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C62791F00898;
	Thu,  3 Dec 2026 12:03:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796299419;
	bh=dPnrP4cA8jF96U5xcdde6gUx+cQPS7i9ZmbVyc8uvtM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fL+zFkycVG78PaCYEy1DWMqmAyPsEcTDoPmqP4AT7CJP4MKqbfFP0lk5lU9H+hgOp
	 W2fjRzjXdsg67ZWILgc4tpTiTfW98ikWNncYPsctTrARYfblOwAen6OpENiOO18jx2
	 +QQlRQzwJKDYQczgPY0ERWeMobNL4FtsraYwAKopjnATxYBRTWN86WjsfC2TjiWSrQ
	 W7ZKeXEgXSLw4qtf1M1RSpqzE19tu7FL9VZyPbALx+t6eNHSCxL51UKTTbTxT9UaoT
	 ex7QaJIRiJfdmNKyLCmVddK27yoCXwLUYHBGyYDFghAagGrYFoRD/IC5YimYG6ZZVk
	 bmQNKEDi6Dy8A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 538454F960;
	Thu,  3 Dec 2026 12:03:38 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Thu, 03 Dec 2026 12:03:25 +0000
Subject: [PATCH 2/4] thermal/drivers/mediatek: Add support for setting
 sampling mode per SoC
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
Message-Id: <20261203-mt6797-thermal-support-v1-2-19595fe11814@protonmail.ch>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796299417; l=2237;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=V6qMkkGwyJTddCOOCVLhAeWx0xYdM601Ojri7sZysFQ=;
 b=p17DSZo66cW8DG3JuiZAmsUPFJKyC4LruZQKmwfxnslILwOCcMEWmDaWh9S6Y2ghT5ie09KBq
 PVBvBOUemRyCeQIDkKlRIVkP7HGP3IO4y5UukleBkEoJjQzanELyytn
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
Reply-To: bengris32@protonmail.ch
Content-Transfer-Encoding: 7bit

From: Ben Grisdale <bengris32@protonmail.ch>

The auxadc thermal controllers on MediaTek SoCs support hardware
sampling, controlled via the TEMP_MSRCTL0 register.

The sensors on some SoCs may suffer from a certain amount of
jitter between readings. To mitigate this, especially on mobile
SoCs, MediaTek usually enables this sampling functionality [1].

Add a new member msr_sample to the compatible data for configuring
this on a per-SoC basis. No functional change intended for existing
SoCs as the default remains 0.

Link: https://github.com/helio-x20/linux/blob/helio-x20/drivers/misc/mediatek/thermal/mt6797/src/mtk_tc.c#L898 [1]
Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 drivers/thermal/mediatek/auxadc_thermal.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/mediatek/auxadc_thermal.c b/drivers/thermal/mediatek/auxadc_thermal.c
index 5b116cbb0af9..319ab741e325 100644
--- a/drivers/thermal/mediatek/auxadc_thermal.c
+++ b/drivers/thermal/mediatek/auxadc_thermal.c
@@ -84,6 +84,14 @@
 
 #define TEMP_AHBPOLL_ADC_POLL_INTERVAL(x)	(x)
 
+#define TEMP_MSRCTL0_SAMPLE(x)		((x) | ((x) << 3) | ((x) << 6) | ((x) << 9))
+#define TEMP_MSRCTL0_1_SAMPLE		0
+#define TEMP_MSRCTL0_2_SAMPLES		1
+#define TEMP_MSRCTL0_2_OF_4_SAMPLES	2
+#define TEMP_MSRCTL0_4_OF_6_SAMPLES	3
+#define TEMP_MSRCTL0_8_OF_10_SAMPLES	4
+#define TEMP_MSRCTL0_16_OF_18_SAMPLES	5
+
 #define TEMP_ADCWRITECTRL_ADC_PNP_WRITE		BIT(0)
 #define TEMP_ADCWRITECTRL_ADC_MUX_WRITE		BIT(1)
 
@@ -332,6 +340,7 @@ struct mtk_thermal_data {
 	u32 apmixed_buffer_ctl_reg;
 	u32 apmixed_buffer_ctl_mask;
 	u32 apmixed_buffer_ctl_set;
+	u32 msr_sample;
 };
 
 struct mtk_thermal {
@@ -939,8 +948,9 @@ static void mtk_thermal_init_bank(struct mtk_thermal *mt, int num,
 	writel(TEMP_AHBPOLL_ADC_POLL_INTERVAL(768),
 	       controller_base + TEMP_AHBPOLL);
 
-	/* temperature sampling control, 1 sample */
-	writel(0x0, controller_base + TEMP_MSRCTL0);
+	/* temperature sampling control */
+	writel(TEMP_MSRCTL0_SAMPLE(conf->msr_sample),
+	       controller_base + TEMP_MSRCTL0);
 
 	/* exceed this polling time, IRQ would be inserted */
 	writel(0xffffffff, controller_base + TEMP_AHBTO);

-- 
2.56.0


