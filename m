Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797635577;
	b=mTwtytdjuTh3W5oo+R1/jzGazvSl5IptmvjtI6dWV3Rrd65LWYNVKqQElcz2jLMQn0qj
	 em2M2JSGF/M8R2dgdy31K/nsmD11j9kaEpynRHw/57fPqReiNkKYlkcmjOax3hhn0Uzhs
	 bq+hnks286VHGFxjn4P3Glb27LIjETTgy4Z4Ot6srlDIh8++XFXGL0WAXOenKrqFwycOZ
	 CZ7B3IHK4W3H9vZ7RqXbv90yzPU+y0flHPIgFB/W37rtjdrlXNHEDvlnz0a5ZoEysVAh7
	 LUSMEMxXeEY7lGKkDsSm/tGRvZr1XYeFKL9SMg1gssU1bYFbgfy9uDJZJmpUDWJrSuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635577;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Libo1D0J0CXUSRSrVSmiWkdYW70hoC/IMWxBNr44WZg=;
	b=GVjbaLkYUtTnjvMr2uz5M3g+lziAOhwmeq98rz3ktxmg3ksJ1R1QnnD72d7mGQH4fiz3
	 UyTbBI135T/HOWK0kUMADDyTrjAm3anya2xUttcPl0wwEvLAcX2qUT4YdhW+Lcy2r63EN
	 L3+aWZcdQB/8QtG68mqgqWugy+t8p/AMxB6ER+ESQMqbSrb4/q7DMkiqeJ/lmgvt4D9rU
	 8U1ZxvO4EF2y40lYeR3L/UW2J8PKLm55CJqAelXFnx2waVY2kto9rX3WS8nRqLIdJp42X
	 TkRCxSkUIsx0Lch+EApQGN/35x36Ac1Dh16UXuy1CIIesIAd1FTN3ZGAO5neMBfCHcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4Bs1LWi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB11960726E6;
	Fri, 18 Dec 2026 23:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4Bs1LWi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797635577;
	b=QdK1dwrIu1WjKiMPC/X4ZjCG7RGhU6VAQ4J8RvvdWQaDy5g9Gx6ndQlD5JQDiS4PUgX6
	 QHfVCxSbx8hzRTZYNTmicfQsHiw59IQRGqD7qYYZh42QBYxac2s+lWsgzqevdhxfOU9Jz
	 UEg+1nt7RW6uh+qafekcPNatKrqRSF/6IzLWweBBCT6nZl1BMEIL/xYcC1jdIx6lMqnXQ
	 /aipptadQuUv7jYlw6bARYaelAQeW//NExImJLntevyb3CHWVA6XY+W7s1x6MYcMviCQ5
	 GtM9q9o8Pzsij3NzmZMRYaXSGbpHN1MqmQwcfVX4NJCewGIEBqR/UvaN5dE35MFFp5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797635577;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Libo1D0J0CXUSRSrVSmiWkdYW70hoC/IMWxBNr44WZg=;
	b=nT0DFfPQ5+TOrM1CKfPn1PndnLa+LshpDTDc/0c8FamAwVDA7qPL0rI+BkSxEZ1+epxl
	 BtyAFEtFyRZcWEPSqZiN5EO9SlbE9B5RkyKEmwjVTsVTMvpHF+vvCB1bdsyFgE6oRFyx0
	 LTrfwMxrvS/3h5EYGlMtHzXjYzUIZDePsogDcngWyX9g5yTd/eNVIwAd4C1yaYW+CV/Z7
	 gHcCSTD3X6c3OGlLCZ6Jz4WpR4w+krbbz4kLHU7L4X78tnK7GkCtckvfi0MaEOXqPV8Ip
	 nt8dTs6Bl+JmsRzqIBFUD8Q9McG2WIwpvmnwQ3Wdy/HlpbA0L32h3xHXvG0PlOK0wvg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C12B11F000DE;
	Fri, 18 Dec 2026 23:12:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797635577;
	bh=Libo1D0J0CXUSRSrVSmiWkdYW70hoC/IMWxBNr44WZg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=b4Bs1LWiGD3r4yTOGr6w3G/x1mmRo7SHv+MXKBkU07uGH/8wEXJyuYZr1dsz95St2
	 /Jshik5k4gUG2aY3R/UyukFNI57e/Ix77wKOayblZDjCrDYtQkDWynNYX87X53U/C8
	 LsZ6yMDYaQ+OIb/BnXdDzBEb/VUVkC0/IFBbLDRvaG9Tl4lhzTxYQQIy2R49SiIkFD
	 5KjCIwHhDqR8IRsoxgwBJHfGA6LiXpYdziWh01ed3j5n0U+J1KyZ9ozN5Lmi4ZBpCS
	 ruttENRkyh0uDNeB4Q46uZjinA9T8XNFkLlZGJAFNxEKyNg2h4BebdqhnxOdZnMCrc
	 DWmMY5Wvz3oVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BE09855601;
	Fri, 18 Dec 2026 23:12:26 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:12:20 +0200
Subject: [PATCH v16 54/70] arm64: dts: qcom: msm8996-oneplus3t: use the
 MSM8996 Pro SoC description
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
Message-Id: <20261219-cpr3-gfx-v16-54-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jordan Crouse <jordan@cosmicpenguin.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Jon Hunter <jonathanh@nvidia.com>, 
 Romain Gantois <romain.gantois@bootlin.com>, 
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, mfd@lists.linux.dev, 
 linux-clk@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2420;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=9bq4yZIERQKp3P+qfZAiqYkIxSi8p/uSyJ1t0BDJF8Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb3AaQXyxu+2xpdxyoUK9ow4SGcuC51E27M7q
 t08oqNfC2qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9wAAKCRCLPIo+Aiko
 1T3IB/4s5c5LuYAghOqemyC7+sar6r89/cQnn2SpJ642dXEMfyRPadw7shyTj4bqofOzA5a0HaI
 RD1SEqt249IzG1VxhCLQAcE0N4SDIU2OmHmKpDy4L84jCCZVzC4NXo/KvruIghk+28VAR9LD3Ly
 NYofAPTKrBgXVauGU1cFXybHv80iiUCYA467M6f4txW06a9cRb/co3OVDM5s6y9FJeri5vAlpCj
 XBPsaA7jh8GbdGl9haxX7bICLV2ubWPeYhX+ZXalazXvKmxsQ2rODXMBdWhoQrriHuZmEHIOq9V
 Jz6RuOZpMUaEI52lL9uUSB8D7mlGyrq8ulpawmY3TgwetyN8
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The OnePlus 3T has an MSM8996 Pro (MSM8996SG), but both OnePlus boards
include msm8996.dtsi through the common file. On the SG SoC IDs
qcom-cpufreq-nvmem puts the speed bin in bits 4-6 of the supported
hardware mask, and no MSM8996 cluster OPP has those bits set, so the 3T
ends up with no CPU OPPs at all. The non-Pro CBF, GPU and CPR tables
are wrong for that silicon as well.

Include the SoC dtsi from the board files, as the Xiaomi boards do, and
have the 3T use msm8996pro.dtsi with the matching compatible. The
OnePlus 3 output is unchanged.

Fixes: 5a134c940cd3 ("arm64: dts: qcom: msm8996: add support for oneplus3(t)")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi | 1 -
 arch/arm64/boot/dts/qcom/msm8996-oneplus3.dts        | 1 +
 arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dts       | 3 ++-
 3 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi b/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi
index 546ca9fcd9af..fcf5ee35396f 100644
--- a/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi
@@ -3,7 +3,6 @@
  * Copyright (c) 2022, Harry Austen <hpausten@protonmail.com>
  */
 
-#include "msm8996.dtsi"
 #include "pm8994.dtsi"
 #include "pmi8994.dtsi"
 #include "pmi8996.dtsi"
diff --git a/arch/arm64/boot/dts/qcom/msm8996-oneplus3.dts b/arch/arm64/boot/dts/qcom/msm8996-oneplus3.dts
index 0bb9e3d8f714..3ad5b3f8db27 100644
--- a/arch/arm64/boot/dts/qcom/msm8996-oneplus3.dts
+++ b/arch/arm64/boot/dts/qcom/msm8996-oneplus3.dts
@@ -5,6 +5,7 @@
 
 /dts-v1/;
 
+#include "msm8996.dtsi"
 #include "msm8996-oneplus-common.dtsi"
 
 / {
diff --git a/arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dts b/arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dts
index 1d7b27c5aff6..711a757505d0 100644
--- a/arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dts
+++ b/arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dts
@@ -5,11 +5,12 @@
 
 /dts-v1/;
 
+#include "msm8996pro.dtsi"
 #include "msm8996-oneplus-common.dtsi"
 
 / {
 	model = "OnePlus 3T";
-	compatible = "oneplus,oneplus3t", "qcom,msm8996";
+	compatible = "oneplus,oneplus3t", "qcom,msm8996pro", "qcom,msm8996";
 	chassis-type = "handset";
 	qcom,board-id = <8 0 15811 26>,
 			<8 0 15811 27>,

-- 
2.47.3


