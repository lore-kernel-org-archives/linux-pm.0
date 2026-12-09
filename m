Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796778968;
	b=oYy0gWZZTupsZBKCf/kg/8NOrZH+zCOBcBgxcnEbqS44QCY0mUhZyOgo5WDJ9uOx6yYJ
	 tOXDi2rV4XNChViyzYwCjrBMjYOixnFT98SYc2QlXzU6q7U6/zS5nJaCKBpp7o3wjygQe
	 KLxIhyHXS3BF1iDXuCPr9Noa1bmuC98z/Zf3GuISyoZfQljroABNHX2BXNTHp2x2k1Ec+
	 0jEdVPJyXUu/iLHRnbbOEL/cUfy0AZqFEuTe+PUu5qKetbsctrWFJHjW45PuO9YXG8NyC
	 7zLQJQioJG/mFmmD7SHl1w5pDpX2XyY1NmmkRp+rqn0f+Hzt4FuOtzavVT7Mx5wkRkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778968;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q8q6CAe4bupGDDf9r2ej63a3wKkkPx3YjwXW6/Rzekc=;
	b=XAVywKAvQwe4MtwULavg0d1fFadcoc/U+75/7sfGuRPILr0S9nyRpKEi7sEhvl8qQpNw
	 dV1mRWdBlz+SCoc8uG698sr9SBBbg1X1tiwHlJfQX8MSY+vdCDyo471XsJoYp0+F9KzIs
	 XTYnyab8esl/lGG+x0qmwO4fSEtVLhH9afxrDxqwDG1CPg03demsn0CrIG8GdvO0+PvfR
	 vmLvv4BJt+5u78eMafHOuylZY2kMPTY/LkrTR8vnrKMT26sO/jI2VVNOkioJ6Bv4L86mB
	 XEEJ2y+zLD7opvXEbq2WGMckBmMbgpj4jhTbf2V7GnYc03ZdEJHRujiUnSgepKSrabA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YjOQ0cfN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF724606A68F;
	Wed,  9 Dec 2026 01:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YjOQ0cfN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796778967;
	b=xqEAjoPZNmZ27Rfb29GkmMG1ejxSi1xcOLg5WOtLb9zNFMr8jlx7v8ps6d5xMBzo2tSK
	 1kEY1PfsVEbVkAGlskkaBQLo3oFKgkEcDklpvLUqhDw5jOaP9XtV6u8Y33lKS7a8n/aPT
	 OGNUCZ6NkiAtLf+Mi2lVsaCfRi38KxfkbFzeNCzXwWR7xhqK7yZRFoHso6vyNMj75w84C
	 MvZ8UXaFqcOAOkzzKwdFc3TKanic32s78pkLEA7Elb12JyRjfJdudzAU0Zro1tlyF3Vvl
	 6PC04mUVDYl9UHggvwuTAbzNLPuPOhZYdZLLkAj114V2Q8TdwGsi08syYsm+zmu6PGQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796778967;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q8q6CAe4bupGDDf9r2ej63a3wKkkPx3YjwXW6/Rzekc=;
	b=vjqANyGNV+zuXY1AcrboueYIIBv33gru/MTkeUAZu6Dis0LWBc2YbOmuXwRBidNKaZ4A
	 ubppFP2YVBtS6HL43PMA93gllOjY5YrVZT5NpPmQeasVLpb1luMiNoPEndEBfYdYmuM8f
	 Fb+Q7MVRbUjYFSRshmbkBnpM33WzmFTW0N5iqFH5OEwJvnhpfj1FATsWAriLq/cfEtKfe
	 a9xgx8Zq+mh21Fvx1gJQJWW/0uUaiiuaAfS1NtK0ugm2BekfPi2lgJlbO4QJoxge6oKnN
	 3TcJ0ydc8vKp23BniUl0o5MHYVQhalszo/Cc7nzqmJ1hgRQqCUtLfCMJLeAKvx0PTBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B1F191F00A18;
	Wed,  9 Dec 2026 01:16:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778967;
	bh=Q8q6CAe4bupGDDf9r2ej63a3wKkkPx3YjwXW6/Rzekc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YjOQ0cfN5dAQ9yZexHv174aTGW+kAt6NiLtCM0KJpfASiHYUpj4vvAGD1avc/NAqx
	 8uzYgSuvwJlp+Zc8RxnsZX3l72zzLHp95EBNoXnx5yTnKqIIgXm+BCyDs1u0WKBD8z
	 GrcEHTf3tAWklgRwRVJYQBLhVuU+ugrW0w8jgk6b1to1DN7HsmBmiihvHTLagxzKNn
	 Ew3paUNDxaUU4/0t1IvI1yRdArqLM19Y83SXuRHpzXDo+InF2qIV9X/syDLKpUb4ys
	 D2nMG/E1WzIUTkKRWqIuffyegATEJUsZSMN+pVGk/dXRvwvWnJeXZIHj/x9xDM2/cZ
	 5cTDvfzEFiJvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5063D51698;
	Wed,  9 Dec 2026 01:16:05 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Wed, 09 Dec 2026 02:15:58 +0100
Subject: [PATCH 09/10] arm64: dts: qcom: sdm845-google: Enable 2nd fuel
 gauge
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
Message-Id: <20261209-qcom-ported-fuel-gauge-v1-9-44e9c345ec53@ixit.cz>
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, linux-arm-msm@vger.kernel.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2987; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=MtE4eFaf/WZnN03OpiX0wZ2qXk6NGrhBXs/XvGKWnN0=;
 b=kA0DAAgBYAI/xNNJIHIByyZiAGsYq9Kg6AA7RZYAB89uIiNU1okFPs0qPKarpUrF9o/olZP1N
 4kCMwQAAQgAHRYhBNd6Cc/u3Cu9U6cEdGACP8TTSSByBQJrGKvSAAoJEGACP8TTSSByHmQP/RD5
 15mg919i+Op/aD3obOSG0m3XNlGrJwa+X9WGb0TVZyjA2NW0ueT05k5MovEeMI586NtzMcc9JhO
 oaY+rPmRtFozDulLfNfrV+tigNqZ8PFgBJm2O7QjoO9TtFnwedFHvrZEVU3NNRtY9ZNd5bqrvEn
 4oiVlrRqe+2797ZaFeBqJ05M6Bq8J8Ai5D/iiYOhmq8q8rLW9/oal9WEypGjJcsKnW7MV8uGZEm
 fRss0Gvd4x+yS1A14jigN0j1pR4gbs/OhDcz1IXKJ4S8S6z6D4VKqgr2kgPZ6k+ACc0IAJM73WO
 c2CweeGwgbnwOQZ3xeI9sAM0i+pil+mJBRaAPj84bsUqSfhnVlqS7eDCZmEZMlDJxNlT1EBKsgW
 MGjI42z9ewOCEHFxAtLLt7TAOAVPVUSSw+pB2wNTKthnhJv4TytwB9350X57b6BflpYjbc9EffG
 0Lbhm9+oEcSQTVXwCjJbQzJnihWQqytsNgMgjN1X3MEfYe0n2i9NDPOP3u5BWV/SXFOpCkkSG2h
 lw8kclLHY6SfAOjsL80U+09wgn0ncIZ8vkqnOpF16/Cfoy6hkyuaf0uLjOy0NLJfxOKZFss/yLC
 HhRxwOZCFqZTPYE+wW5FPibxPV+mhpYKY1nhkiABtWPBdbNjH1UPUeQGm0BTo93Qh6y859BLMpa
 Bo8pT
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Enable the PMI8998 fuel gauge on Pixel 3 and 3 XL. On Pixel 3 is used as
a secondary fuel gauge, mostly for purposes of Qualcomm charger.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sdm845-google-blueline.dts   |  1 +
 arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi    | 12 ++++++++++++
 arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts |  1 +
 3 files changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-google-blueline.dts b/arch/arm64/boot/dts/qcom/sdm845-google-blueline.dts
index a000c75494f1c..dca6e365d4ff6 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-google-blueline.dts
+++ b/arch/arm64/boot/dts/qcom/sdm845-google-blueline.dts
@@ -6,16 +6,17 @@
 
 / {
 	model = "Google Pixel 3";
 	compatible = "google,blueline", "qcom,sdm845";
 };
 
 &battery {
 	charge-full-design-microamp-hours = <2970000>;
+	charge-term-current-microamp = <145000>;
 	voltage-min-design-microvolt = <3600000>;
 	voltage-max-design-microvolt = <4400000>;
 };
 
 &framebuffer0 {
 	width = <1080>;
 	height = <2160>;
 	stride = <(1080 * 4)>;
diff --git a/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi b/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi
index d811f7cf35e48..08b6711e67d8a 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi
@@ -30,16 +30,19 @@ / {
 
 	aliases {
 		serial0 = &uart9;
 		serial1 = &uart6;
 	};
 
 	battery: battery {
 		compatible = "simple-battery";
+
+		operating-range-celsius = <0 55>;
+		alert-celsius = <0 55>;
 	};
 
 	chosen {
 		#address-cells = <2>;
 		#size-cells = <2>;
 		ranges;
 
 		stdout-path = "serial0:115200n8";
@@ -594,16 +597,25 @@ &pm8998_resin {
 };
 
 &pmi8998_charger {
 	monitored-battery = <&battery>;
 
 	status = "okay";
 };
 
+&pmi8998_fg {
+	monitored-battery = <&battery>;
+	power-supplies = <&pmi8998_charger>;
+	qcom,battery-thermal-coefficients = [d8 50 ff];
+	qcom,ibatt-sensing-source = "batfet-smb";
+
+	status = "okay";
+};
+
 &pmi8998_flash {
 	status = "okay";
 
 	/* upper part of the flash module */
 	led-0 {
 		function = LED_FUNCTION_FLASH;
 		color = <LED_COLOR_ID_WHITE>;
 		led-sources = <1>;
diff --git a/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts b/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
index 3b788757b7303..5d4b048b4f815 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
+++ b/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
@@ -6,16 +6,17 @@
 
 / {
 	model = "Google Pixel 3 XL";
 	compatible = "google,crosshatch", "qcom,sdm845";
 };
 
 &battery {
 	charge-full-design-microamp-hours = <3480000>;
+	charge-term-current-microamp = <171000>;
 	voltage-min-design-microvolt = <3600000>;
 	voltage-max-design-microvolt = <4400000>;
 };
 
 &framebuffer0 {
 	width = <1440>;
 	height = <2960>;
 	stride = <(1440 * 4)>;

-- 
2.55.0


