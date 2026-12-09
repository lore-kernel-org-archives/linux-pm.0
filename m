Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796778965;
	b=4ugl1lCpRoML96L02iT2USUxNJ/LhiGydDAHS3lkt7FnoVYIpKe+cI0S6z0xqCxeF128
	 8yMak7tmTI+oeecvkGqViJkKsKA4p9JYk4imAXkvMzgeOjmtrW/Wge/ULpmxPOh2tViiJ
	 W7t6Og2XxAMUd9RJ3NxzxiW4Aw6/wrN71W9rhCr0oRaa3nRsQetpZSIb1og6anMVms6EJ
	 fK1qK9+fwNptJg4N9yEbPDuqK4x9xrzYsZ0WE9gk5adzb+4G02g9mB0pBfQuxQrPapWwt
	 Duma/vrfPp22y/oTCJZnDNQGdCdQHuLRVOP3KqgQ1PALs0SCW1Al+fTB+lzIb9abQjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778965;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y3xpqTFnkEz5x990OE7scNtENw1faEQ4KghGpXYLebc=;
	b=02GZa3Cxy3KFYylYRCQT38T4+JYkfBtELL9xKpkRMyj7rr/wuOENDDH+3OzGhkjIEhR3
	 bJ9TS+d1e+Htls1p/KfO9AM3E/2MdkJCOm4YLQnsrXKTvPtJ7dwDZ6Qroaj5LJZ4MIryh
	 vxmpM0P3ttEsbSnd2qAWO8OE4mJEOhHE2UTgLVqeTuhfXpw7VjXoOeAEv3HBCFC2k43yP
	 0fZDFziVF2J3qrucEsu64HhcDTFuV9G6MR3WeEiOIb6oVpeJaFe0S0JVSG51zLHcODYn3
	 f2532Tx5a56PxCmHaJoVzKAE7R2utjbz7LpnvFfVCM0lr9Vy+XpvStXmn0pp1OJWf6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0K6I+YY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C55D5606A339;
	Wed,  9 Dec 2026 01:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0K6I+YY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796778965;
	b=lqcs79BSqk5qWoNQDKiC4jKAXQ0nfxcWYaalXaFQrwfa7GeYUM1u9vvvNsC+GKrWgHP/
	 bKUxcNWYwUIzZePrZvi/w8Zn12O8nG7Kf2jq9Bo87LExXLkoNqTys8ebxeyUNwu0iq5v9
	 0n+GDIKrf4G/XuANOq4d/Uk01J3lt+bDela6WCSJm4AHIzw/Z1njELcGfXuFj3IooXltR
	 IVWRnFsbR0ZvrQoobV/hBRUqaf+ozv8rWd0crrgR36y01u9E3Jg1X4+b2MGjfSHY2X5X/
	 DMK1JxTdHD/DBHp8GfbGNuDhSBUihOPvvX2XreV/8PG+Bp2Uhp4uHqZGZ3ujEpiCn9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796778965;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y3xpqTFnkEz5x990OE7scNtENw1faEQ4KghGpXYLebc=;
	b=PioY0z7VMYmMz3SdSA7PUzEb1sBY80jDmOIdGt6q6wCvTS7ODC+HpuOAZP68xeMKP7/M
	 F+tVQlmkarZSHdToSNKwyCAAx+9yMwgRA30r983I7ONAkJgfKaZqeyDEYFAUahuLHroTf
	 MtsfgX6VRzWX0ebjtD8oT/0v4BCD3tO6rH34qDrWgqbILJqg3nSOeCNj+oyKMRnKOTONU
	 jbCS+4eqldwIozKmJY8bxYGXyqx5veHnteXRGyv3TwNgeh2zSTlMkPPN/+brT6GsorK66
	 4h9YrhVmMne7Qr5dSAeHXDwrEpOAEZ5nfXTWW7/XYEZkh4uJ4UOEjgfFPG9HIu13/Pw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D75C51F00A11;
	Wed,  9 Dec 2026 01:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778965;
	bh=y3xpqTFnkEz5x990OE7scNtENw1faEQ4KghGpXYLebc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=F0K6I+YY/pD6lq704cBA+fIRfQnkly/yEMMFFg+etCM357iBu7baGLR3n0cgu0SEk
	 tGir4quqnORatdgQFoaTrN4q4K7dCGXsB+D8uPV2tR7Kafao9gNIWudBk4FWF2F7/c
	 fC3Da0DhDDGu9SRuTlwuV8RFbL9Ab+hGlRIoJdjL6G9sfFwGzMSSxyWjYEb2OdJ9xV
	 F2Olgza51nPk19D8CJd9z6o3HYaEIi2sJdURLxemMuXBwvCe8slFTI3GLPjc93O7ok
	 sr+buYJO/2RUGmgNThdr6ftvXgOQg/7JcBL7N+Yy81Qil/Qyc4tVvDFHNqKiz0Q1nV
	 hdAHePdUmH2Iw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6644251684;
	Wed,  9 Dec 2026 01:16:04 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Wed, 09 Dec 2026 02:15:53 +0100
Subject: [PATCH 04/10] arm64: dts: qcom: pmi8998: Add fuel gauge node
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
Message-Id: <20261209-qcom-ported-fuel-gauge-v1-4-44e9c345ec53@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2490; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=Ib7F8xYIw3ADEri8a/lOSSMkZokuGlW2JJeGSzUMSA8=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGKvS3+9s+diui06v2iSXi7NwKUsgGX9Hs3L93
 v1sb0t+XN+JAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxir0gAKCRBgAj/E00kg
 csVkD/0X9OnadhDy6cLrzTYy1ZjNo+EoGv2/g2cJ0ku3M7iNAkU0E9UYzZHsWEgOtoc9cwslpix
 wjG5FNCjOd/k6Kbq8kPqcQrI9WM7+wFLd5nFDM8NizD7ha3AJlcXLIm+0UCyvRsvla2h5DUl8y3
 XHve37I4qaZ5rQWuIew7JC63e1P5M0j0pTpYR/HktJO2yGC/1cNTTDLDUVLeLRio1g4B58O1FKR
 p2HARCHatd1Dq5LiMKmlpw7j1Kh7HhQrE5+O0tLPACzOZ2xocpY1vF/TceztP9PDClfp5SqLZIs
 ADK4lwGxf50pnoJHyR8uXU1nPPfOUwVdgKncoxcVzJ3HuEUjqhF3To2Ho0UX45vOko4WMjoSzoo
 o0gIeiNCvp5nBKUFWFyirG6XBl/tIuEAAytccm3aU/u5OUu1xqr9TNIF+voI4IBEqm7Fm/DSQI5
 J/6Z+EMDMXnorutMjZ52PvRJEEbkdfzs1mn1DBmVJktjFgrpqAcZkRpLwHWroet6ZgW3xH8pral
 j3u1wG30lGC7y8pipjSYnMRtkn7nAQ3wnrX9wFaqf5vA1FIdy95UUC8tdxa4rNG2/lvEB33Tpi+
 BmQLYUv2BuSWFN4MDJvGTZDP/9KYg49SAERG8YI2XqO+z6RC60TwMeipbFw4Uk/bU0QruA3PiNh
 PKpVdBb+qh8M2Ng==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Add the full Gen3 fuel gauge node (fuel-gauge@4000) to PMI8998 including
BATT_SOC, BATT_INFO, MEM_IF, and DMA0-DMA2 register regions, all 16
hardware interrupts, and the RRADC batt-id IIO channel.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/pmi8998.dtsi | 38 +++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmi8998.dtsi b/arch/arm64/boot/dts/qcom/pmi8998.dtsi
index c2e09179b1770..08002e18e4685 100644
--- a/arch/arm64/boot/dts/qcom/pmi8998.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmi8998.dtsi
@@ -33,16 +33,54 @@ pmi8998_charger: charger@1000 {
 
 		pmi8998_vbus: usb-vbus-regulator@1100 {
 			compatible = "qcom,pmi8998-vbus-reg";
 			reg = <0x1100>;
 
 			status = "disabled";
 		};
 
+		pmi8998_fg: fuel-gauge@4000 {
+			compatible = "qcom,pmi8998-fg";
+			reg = <0x4000>, <0x4100>, <0x4400>,
+			      <0x4800>, <0x4900>, <0x4a00>;
+			reg-names = "batt-soc", "batt-info", "mem-if",
+				    "dma0", "dma1", "dma2";
+
+			interrupts = <0x2 0x40 0x0 IRQ_TYPE_EDGE_BOTH>,
+				     <0x2 0x40 0x1 IRQ_TYPE_EDGE_BOTH>,
+				     <0x2 0x40 0x2 IRQ_TYPE_EDGE_RISING>,
+				     <0x2 0x40 0x3 IRQ_TYPE_EDGE_RISING>,
+				     <0x2 0x40 0x4 IRQ_TYPE_EDGE_BOTH>,
+				     <0x2 0x40 0x5 IRQ_TYPE_EDGE_RISING>,
+				     <0x2 0x40 0x6 IRQ_TYPE_EDGE_BOTH>,
+				     <0x2 0x40 0x7 IRQ_TYPE_EDGE_BOTH>,
+				     <0x2 0x41 0x0 IRQ_TYPE_EDGE_BOTH>,
+				     <0x2 0x41 0x1 IRQ_TYPE_EDGE_BOTH>,
+				     <0x2 0x41 0x2 IRQ_TYPE_EDGE_BOTH>,
+				     <0x2 0x41 0x3 IRQ_TYPE_EDGE_BOTH>,
+				     <0x2 0x41 0x6 IRQ_TYPE_EDGE_BOTH>,
+				     <0x2 0x44 0x0 IRQ_TYPE_EDGE_BOTH>,
+				     <0x2 0x44 0x1 IRQ_TYPE_EDGE_BOTH>,
+				     <0x2 0x44 0x2 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "soc-update", "soc-ready",
+					  "bsoc-delta", "msoc-delta",
+					  "msoc-low", "msoc-empty",
+					  "msoc-high", "msoc-full",
+					  "vbatt-pred-delta", "vbatt-low",
+					  "esr-delta", "batt-missing",
+					  "batt-temp-delta",
+					  "ima-rdy", "mem-xcp", "dma-grant";
+
+			io-channels = <&pmi8998_rradc 0>;
+			io-channel-names = "batt-id";
+
+			status = "disabled";
+		};
+
 		pmi8998_gpios: gpio@c000 {
 			compatible = "qcom,pmi8998-gpio", "qcom,spmi-gpio";
 			reg = <0xc000>;
 			gpio-controller;
 			gpio-ranges = <&pmi8998_gpios 0 0 14>;
 			#gpio-cells = <2>;
 			interrupt-controller;
 			#interrupt-cells = <2>;

-- 
2.55.0


