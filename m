Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797635577;
	b=zTBmcG6JSyrJmdDk+52fTScDn/ckFwEHNLix0m3/pD2rZewX0MyiHowf1WAp3Z0LyBwJ
	 Eu+sIxTYxsw4y/4p+vicBwg96FSgDin17i1HPVLWOA6dfQstY8N8FsJa5WT5zGSYPfweJ
	 vPEeluc82XVdxmUz5M2fN5IFxVVXvme3i3T4upxKNDOOL9rrsdfuzixAoQkEDpL5klQtm
	 LTHLbtcT/xX4NX5HvWKdgd0Tdi2VUi5eyjnh+3dic2YTL1VHnODBvhCGo8+K12iBqxQq6
	 RHwiHxaDqpB0WDcEsljClkWgRfbuddUNhvgJN2Eni0iC/k1BoxWGl/5Y8IkN1FjWU+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635577;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A7CJXAAGjHQ3/fpYgVIUgBRX6Z3xqCepf8UhhFm1Xo8=;
	b=kBIe4zz5jcecnSDun1i27jT+hcznc9vfvGJXflrJuM9jQYCgniKIlm849pciB6ShM0aI
	 FA0MOKDzALIxjo7w7Xpbxcpl+kJQBQB9fgyAVchmmTf/K0aTcN8hkz6FbY/5JaztpDPsc
	 YcHMEB1om3Zs7lYE68X+YeV4QvFszIwFBV6GFnNAMmmumSmLhv9KODOTpsWeoI73HUZEl
	 E7Ce+8SxzYLxmMUxef9QTCeewPjnxTfj23cZLGI6y5fzzol1opipNqf8JgkMQu3OatDrQ
	 0t6rgZkHYdMCQEFZwNZSdate43yl8mhfwMCYDs/rYBCRHGaIcr4/vjpCIUQVV7Xyt0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SeHFH4gF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E546071455;
	Fri, 18 Dec 2026 23:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SeHFH4gF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797635577;
	b=Y77Jo7Y/eChsBBOv6dhet4T+xtp8T9cGtT95EW/qqMwgtd+S+CwyLVy2rgRT8tFcvI/V
	 DJhYgGSVviFdw7TXkyWplrU+7e0d3vjd6d4+IGtzNFSZfbRzRZUt1wks0rc5MT8qf4rVN
	 /txk4FtfD3WICZYRjBrwOwZJ5vKXG2Y+pa2LG+nclEndRLZS+o/EL71rZlAMqn6hFo8gu
	 KGxOhp1pIzjyBmr9VSmhLci3iiWKSKSXkdYV4D04K3EHrWyVzNZjn6D//o/B1oWTbL1Tz
	 n32n2kcVcAxtVQGH+3iSTWHLiQrnGJf0ZJpQ9jnC7SEDDZMtEftQONjvuUphjxJL9VA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797635577;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A7CJXAAGjHQ3/fpYgVIUgBRX6Z3xqCepf8UhhFm1Xo8=;
	b=jmT5L7xbeZpImoIfIkAyte7QPFy0B2Sy2hlrxQsPx7TiCGZ6EJeUrUa3i0z9Y4v715lF
	 K+0h9aTJzVCBTANNyHbyZcK9nbJjxBa/AaAr3VLAY1u+ru5+N5bJrif0BdIbHOqpWwP9Y
	 9oczGd4+r3QNaYAl8jJBr8wu0a5UTjJtg9xRsvZBH+nkRVzUCVqRyPFEN/Ts9M4tNmUJE
	 DXCWROc9CtqPGTePruC27+xlogOXT4keC/GRr/OMCKdpSqcENk25mm30u8JCw2F6B28wm
	 d7FkhfqNFdjMy7PLbTuSTmTaSWtEv2i9ew6o9rToF2hfhafQWxnake7lQFwyIGCt4IQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF7961F000DA;
	Fri, 18 Dec 2026 23:12:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797635577;
	bh=A7CJXAAGjHQ3/fpYgVIUgBRX6Z3xqCepf8UhhFm1Xo8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SeHFH4gF7ai3KGT3YwzkLq3YZHwgns6umISj4ZpYEjFjDt2sZnEHvpMpEvU+4cXp1
	 13t3zfgBuAM8PhDEranoP1co6iCfd6wpgj93DnND8TMxh2uJJ0KYCyO2rSzjd2muYu
	 O17iIxBKwSEPHWDDn0lbAifocHE5iaHy8HbsvgYLq4Y5VKpPnGAH4Q/1THbiZYlaIV
	 RP6eMCeRGW8Isi9I3PBm9dJQQP9IUCwRAU/OJjYOk7eR9fH0G0MNXc4objISWNFuG0
	 IgmpC3urAOLYjkasG5D4Ul3r5y65qJidCk7JbGv9UHR6jEZUkG8E45LWPZ3Dy0luL/
	 LeVLwEWWOmTIQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 523045562A;
	Fri, 18 Dec 2026 23:12:29 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:12:31 +0200
Subject: [PATCH v16 65/70] arm64: dts: qcom: msm8998: add CPU cooling maps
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
Message-Id: <20261219-cpr3-gfx-v16-65-34de6f321794@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6002;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=H9T4Hdu38UYm5B8+CPjEZzS+i0h3KBjZvFn3ttfDpTI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb3GZOpf1BqfH/b924wRwgIuOAJjziDJxKrFc
 ZQdZwRiFb2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9xgAKCRCLPIo+Aiko
 1XzrB/92QXNXQYmFyRWeLZ2mdXSd3Cba+wmSJ1l1XLo1tDjsACP6zE2DPbnplWc6G/75R0ISXi5
 tmPwy1SmfOmkY7c5lOdz1RzvkfLB6X70ae6q16uHuCx9ULSd7ro+TL8J9xDs+gFlK9FvT/E8Se4
 om4UYlZTAUyDS8j4D7/1aUpi7NQGq+1QQFYvwpN1xoYLw0PC/LX6DRM3sq12VjdUWxoM6xkEexw
 zVirosJUX/KvU1t9p356lp0R3l8ckrZwFtEoC545JyqNZMfVNxjD4gRdWIGSg/KSj+wHECsii4Y
 lcKotbS78oydhLLlCrPoeWH6eilngSoEGtfj5mu/SS66g5Ac
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The CPU thermal zones have no cooling devices, so nothing slows the CPUs
down before the critical trip now that they scale up.

Make the CPUs cooling devices and add cooling maps throttling the
cluster of each zone at its passive trip.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8998.dtsi | 89 +++++++++++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8998.dtsi b/arch/arm64/boot/dts/qcom/msm8998.dtsi
index d6fc30182682..9ebf2b9c151f 100644
--- a/arch/arm64/boot/dts/qcom/msm8998.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8998.dtsi
@@ -9,6 +9,7 @@
 #include <dt-bindings/clock/qcom,rpmcc.h>
 #include <dt-bindings/firmware/qcom,scm.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
+#include <dt-bindings/thermal/thermal.h>
 #include <dt-bindings/gpio/gpio.h>
 
 / {
@@ -149,6 +150,7 @@ cpu0: cpu@0 {
 			power-domains = <&apc_cprh 0>;
 			power-domain-names = "perf";
 			qcom,freq-domain = <&cpufreq_hw 0>;
+			#cooling-cells = <2>;
 
 			l2_0: l2-cache {
 				compatible = "cache";
@@ -169,6 +171,7 @@ cpu1: cpu@1 {
 			power-domains = <&apc_cprh 0>;
 			power-domain-names = "perf";
 			qcom,freq-domain = <&cpufreq_hw 0>;
+			#cooling-cells = <2>;
 		};
 
 		cpu2: cpu@2 {
@@ -183,6 +186,7 @@ cpu2: cpu@2 {
 			power-domains = <&apc_cprh 0>;
 			power-domain-names = "perf";
 			qcom,freq-domain = <&cpufreq_hw 0>;
+			#cooling-cells = <2>;
 		};
 
 		cpu3: cpu@3 {
@@ -197,6 +201,7 @@ cpu3: cpu@3 {
 			power-domains = <&apc_cprh 0>;
 			power-domain-names = "perf";
 			qcom,freq-domain = <&cpufreq_hw 0>;
+			#cooling-cells = <2>;
 		};
 
 		cpu4: cpu@100 {
@@ -211,6 +216,7 @@ cpu4: cpu@100 {
 			power-domains = <&apc_cprh 1>;
 			power-domain-names = "perf";
 			qcom,freq-domain = <&cpufreq_hw 1>;
+			#cooling-cells = <2>;
 
 			l2_1: l2-cache {
 				compatible = "cache";
@@ -231,6 +237,7 @@ cpu5: cpu@101 {
 			power-domains = <&apc_cprh 1>;
 			power-domain-names = "perf";
 			qcom,freq-domain = <&cpufreq_hw 1>;
+			#cooling-cells = <2>;
 		};
 
 		cpu6: cpu@102 {
@@ -245,6 +252,7 @@ cpu6: cpu@102 {
 			power-domains = <&apc_cprh 1>;
 			power-domain-names = "perf";
 			qcom,freq-domain = <&cpufreq_hw 1>;
+			#cooling-cells = <2>;
 		};
 
 		cpu7: cpu@103 {
@@ -259,6 +267,7 @@ cpu7: cpu@103 {
 			power-domains = <&apc_cprh 1>;
 			power-domain-names = "perf";
 			qcom,freq-domain = <&cpufreq_hw 1>;
+			#cooling-cells = <2>;
 		};
 
 		cpu-map {
@@ -1024,6 +1033,16 @@ cpu0_crit: cpu-crit {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu0_alert0>;
+					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		cpu1-thermal {
@@ -1044,6 +1063,16 @@ cpu1_crit: cpu-crit {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu1_alert0>;
+					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		cpu2-thermal {
@@ -1064,6 +1093,16 @@ cpu2_crit: cpu-crit {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu2_alert0>;
+					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		cpu3-thermal {
@@ -1084,6 +1123,16 @@ cpu3_crit: cpu-crit {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu3_alert0>;
+					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		cpu4-thermal {
@@ -1104,6 +1153,16 @@ cpu4_crit: cpu-crit {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu4_alert0>;
+					cooling-device = <&cpu4 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu5 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu6 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu7 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		cpu5-thermal {
@@ -1124,6 +1183,16 @@ cpu5_crit: cpu-crit {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu5_alert0>;
+					cooling-device = <&cpu4 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu5 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu6 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu7 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		cpu6-thermal {
@@ -1144,6 +1213,16 @@ cpu6_crit: cpu-crit {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu6_alert0>;
+					cooling-device = <&cpu4 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu5 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu6 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu7 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		cpu7-thermal {
@@ -1164,6 +1243,16 @@ cpu7_crit: cpu-crit {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu7_alert0>;
+					cooling-device = <&cpu4 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu5 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu6 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu7 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-bottom-thermal {

-- 
2.47.3


