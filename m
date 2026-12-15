Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797302011;
	b=KqPmlAtlAMc47yGq/VPM+FlLf6+TRUXQeDgtX9ukm2eMczkZZqFW8rgUSuVokvjNiu+N
	 KWoHgsp8YgnY4WDrC5GfHqZiJ5Wcb1nAFRn40+WMkyuo/PfoZgW1g+0rvdCyyQ5DlOhJ0
	 4Fgxk6EeWm7iuUxls8xoVWoN9Gbf70AV3LfWsG2KO+lPoKF58iNx9OYUI0D8VEzsm7/Do
	 isLxDjxs8MwmWafQI1jFlkxTqnGwfyBBHBXWekFLbI4zQmsJBy8SdWwZEwVRnYWIgBxbj
	 Y4WGPUcx/j0mPA23A8aPmjmTsILydbKzNnM/dN30tyV9dPH+oD7+N8sapl1qAlBWX1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302011;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t8EMiSvUzljbudxHcQZ5qgPNPf4c7f3LKwkrf6syY0U=;
	b=4Js4i3J/Sd9FcTmDcH9mDcHlTnkNJxFHN+4RV4PFZPL5kIOItOf210EzUkiUOO3bGQCB
	 KjTVHa6Pu1G/WiX95HLc70bXkgmDuEhGvgLvG0wj2JU/Om1oh3j3zC33Q1sgyScQGs/5a
	 HPmTN2NQtgAHKNVhODZjdpH0LSTebSV+rHJ6arAsTcuFLAI69jW0PKRT34qGxtziluZSf
	 TGZnvQuRqMPzAkJ0fWeAcAbdh89LsgJycN5hRzZjgWuMiqyjwkojQKieIVa6DrEvriXis
	 P2V/W6AGscQ1nIaiCcRATCw0vFr4WJPj3J/CDctu7+mtPbIhwcGYtJ1P919pyxMi2kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdrSgzVr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5884E606A334;
	Tue, 15 Dec 2026 02:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdrSgzVr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797302010;
	b=IXHvSFeNaSK2BgdgGAhMZp0yFIy+7WOmuT2ga3aFUDBp/Vm2pwejRSPz4BHFqv7Iw0yV
	 2gV6ZsvZ95U3r0bHyebo3PCQyvmakPpPtaKPXaApaaLazE/r+YqwS9GOuIc84viREGs3c
	 P1CenmQkagaKE19rZDKAwuXgqHwklx48uBzFZ+FocCFxcYDD66ZzPK5ZA7HpXoe4djdEy
	 J25KRwEmbg/VB2+PL0ETURcCgp7nP52FmZkJLjVC+8WwL1qr2c48Eb1JEdMFqUcJEHIZC
	 1Lg79iDxD1aEu24iKwj1iib24KcTBTYzmM5ZmYmb+ECzJMXpdWhv9d7VTa9t2g3dSIA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797302010;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t8EMiSvUzljbudxHcQZ5qgPNPf4c7f3LKwkrf6syY0U=;
	b=Fl7YvwD6C3VlHzouqs/81enwWcR4A9owz4jS82Hq5KL3IKZyfG0I73OPtk9HZyyixR6W
	 /S+OiyNKpchlbHwqD0l06coxymdZxTWpYKTJAwL0ElQ47HyOwaAJows1AuT0Bj/nNja6J
	 ZfaVGAxFNJiTrPBE1jrlQQnRU9inmtuyCWGDxgHgCux6roWXnvI1N2NiJ2jDn+ofJabgF
	 4eTCVGbVsCCH1RtcO4wYE+gV6z5yZv25W2LGHQOrn/8JXDsX/KiRsHB5pI+pbyTEfTJwi
	 JpgPGVNegv5xXWnt3XawIguiyO+/rOSQIs+ifrsrEWwLeI/BhMTBi8kPQ2L9Rj5zGag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2FE911F01565;
	Tue, 15 Dec 2026 02:33:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797302010;
	bh=t8EMiSvUzljbudxHcQZ5qgPNPf4c7f3LKwkrf6syY0U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZdrSgzVrUCINThCAtlZ+nQ6sTxwlMnQFDwIyG0Ii1/YqERWIRE2QlA43r7JZfYSaw
	 bzYBNPaAVLARS3xNO5yNeAQLImI3ghuo20cMhdvPedsI+hcLHf6cMxQp1m+FHeMrsd
	 gsCk+2Myds0o8nzTx101NTOzo0Ktdfs28W2aZAyoyLk+nSUFmfWcaXFTPPQ/4WKJli
	 NNRipxcTEIvSdUOxyTyVDHR3flPBeuzLjPT0+8wqewIHbtaEjW8yuu3tTOtsDHW56j
	 obwkaodWkjj0OSxfXFqR7rLtoMerNTQguMGWq6a3j2K0ClZLRTlEPrXaFdbMnTdAZO
	 rEMvgLASZmDlA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE00653F20;
	Tue, 15 Dec 2026 02:33:29 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Tue, 15 Dec 2026 02:33:24 +0000
Subject: [PATCH v5 2/2] arm64: dts: amlogic: c3: Add tempsensor controller
 node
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
Message-Id: <20261215-c3-thermal-v5-2-6f240546e666@amlogic.com>
References: <20261215-c3-thermal-v5-0-6f240546e666@amlogic.com>
In-Reply-To: <20261215-c3-thermal-v5-0-6f240546e666@amlogic.com>
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Liming Xue <liming.xue@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797302006; l=2179;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=kVqAE92BxcunhDKaAKvyyWwO/vnR4xESQDDbMMdHwT4=;
 b=6lSs7xpJ2LM1AH+7X9vBwjLBiU7oIsEmElndkVZCvUuFlP94aCSG1kNn8sjlAcYBb4LpZYlhZ
 Q7q79ZoBPxjATih5gPE+bFZZibV5YdiY8Bw5CA2myixSLRiNLTSzC2Z
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com
Content-Transfer-Encoding: 7bit

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add the CPU temperature sensor node for the C3 SoC.

Use amlogic,c3-cpu-thermal with amlogic,t7-thermal as a fallback
compatible, allowing the existing T7 thermal driver implementation to
support C3 without additional driver changes.

Co-developed-by: Liming Xue <liming.xue@amlogic.com>
Signed-off-by: Liming Xue <liming.xue@amlogic.com>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
index 4e6757a57fb9..74639f8046db 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi
@@ -757,6 +757,19 @@ clkc_pll: clock-controller@8000 {
 					      "fix";
 			};
 
+			cpu_tsensor: temperature-sensor@20000 {
+				compatible = "amlogic,c3-cpu-thermal",
+					     "amlogic,t7-thermal";
+				reg = <0x0 0x20000 0x0 0x50>;
+				interrupts = <GIC_SPI 30 IRQ_TYPE_LEVEL_HIGH>;
+				clocks = <&clkc_periphs CLKID_SYS_TS_PLL>, <&clkc_periphs CLKID_TS>;
+				clock-names = "bus", "core";
+				assigned-clocks = <&clkc_periphs CLKID_TS>;
+				assigned-clock-rates = <500000>;
+				amlogic,secure-monitor = <&sm 1>;
+				#thermal-sensor-cells = <0>;
+			};
+
 			eth_phy: mdio-multiplexer@28000 {
 				compatible = "amlogic,g12a-mdio-mux";
 				reg = <0x0 0x28000 0x0 0xa4>;
@@ -1127,4 +1140,33 @@ c3_isp_in: endpoint {
 			};
 		};
 	};
+
+	thermal-zones {
+		soc_thermal: soc-thermal {
+			polling-delay = <1000>;
+			polling-delay-passive = <100>;
+			sustainable-power = <272>;
+			thermal-sensors = <&cpu_tsensor>;
+
+			trips {
+				cpu_switch_on: trip-point@0 {
+					temperature = <60000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				cpu_control: trip-point@1 {
+					temperature = <75000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				cpu_critical: trip-point@2 {
+					temperature = <105000>;
+					hysteresis = <1000>;
+					type = "critical";
+				};
+			};
+		};
+	};
 };

-- 
2.52.0


