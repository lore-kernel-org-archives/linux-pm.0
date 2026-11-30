Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.142.111.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018548;
	b=Pa34MApQG64zHVQjaHDQRpi0Bin9uPLwD86HwJOFKOrLKmnCgL004ntQBWxQd4bJuEG2
	 FIbJN0f83rvEMP795ubPERR0OUvw87zcdddF5PHRBAW8namFkOJi7VjmR64J1R8cGTkc3
	 Ksgjd+c84x4qzYq1vx1DImyWEtMXkI3B0u1EKtVFizrIgSPfgtABGnaDhpM46Ay2ovrKr
	 53gxpYRMu9zYgKtzs+D7ACexy4kHgFoTau+BoS1El9fH1t2Pyl7CB1GhYsQsHhxMnKyTv
	 voPgCHs+MxA8OxMvrs8gBjBBqoj+bqPAqD++VNZhH3/uj02uTbOMvSJQB1OkOe3Vw2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018548;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Sonic-CAuth:X-Sonic-ID:X-Spam-Flag:
	 X-Sonic-Spam-Details;
	bh=vDEYDMTt1mdF/7luCQU3xRezzzjzPTVFqIv2nUOzQ6s=;
	b=rtfP3xJ/evnIH8+92s+Nx2f1nVQGIPLPeTi///UxS43a4Qb45XN31O2J25ab3NY2Ui05
	 DCZUoaO9L4M1tC9QeOYIAP2qiAJzrmk/vfTPLg59amlkvAhbPXc5ThZFw/KWFbeLvHmEC
	 YQKtkTXXRqpWfdyq/n4f3n4qZXgoZSJ7RM1VJd8gUSHI9T15nVdu8/F7IHfJtcqSYJ6rE
	 smxHlg/XX6AECJazURN49j6Nl1eiGzucrb59kg3U4amMtEttDPD0lSkVjPE2Oy/q2wYG9
	 1y3amtrKc00RCsnGWY9Psq2jypke6K64PIGvlSUFWZUQ6Z5QkoanHz6eCy6xzLNghlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=murgatroid.com;
	spf=pass smtp.mailfrom=murgatroid.com;
	arc=none smtp.remote-ip=64.142.111.50
Received: from d.mail.sonic.net (d.mail.sonic.net [64.142.111.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D784606A327;
	Mon, 30 Nov 2026 06:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D784606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=murgatroid.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=murgatroid.com
Received: from fred.murgatroid.com ([70.134.61.105])
	(authenticated bits=0)
	by d.mail.sonic.net (8.16.1/8.16.1) with ESMTPSA id 6AU61vpT000328
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Sun, 29 Nov 2026 22:01:57 -0800
Received: from murgatroid.com (tare.dyn.murgatroid.com [10.0.1.21])
	by fred.murgatroid.com (Postfix) with SMTP id 6AB2A2A60349;
	Sun, 29 Nov 2026 22:01:57 -0800 (PST)
Received: (nullmailer pid 4049047 invoked by uid 1000);
	Mon, 30 Nov 2026 06:01:57 -0000
From: Christopher Hoover <ch@murgatroid.com>
To: Heiko Stuebner <heiko@sntech.de>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org,
        Christopher Hoover <ch@murgatroid.com>
Subject: [PATCH 3/4] arm64: dts: rockchip: Add TSADC and thermal zones to rk3308
Date: Sun, 29 Nov 2026 22:01:46 -0800
Message-ID: <20261130060147.4048953-4-ch@murgatroid.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130060147.4048953-1-ch@murgatroid.com>
References: <20261130060147.4048953-1-ch@murgatroid.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Sonic-CAuth: UmFuZG9tSVaXLUtHCaCnTov/VLvcYopfOUcwDpcEmnvsSIh4tVpbbT23NcTl/JfUkHYLtqJa4gLjCtIVI90CLBv3P+1KZeHsvou78o2Z7co=
X-Sonic-ID: C;ZKz0jIPs8RGRyoDlbBew7g== M;LvkKjYPs8RGRyoDlbBew7g==
X-Spam-Flag: Unknown
X-Sonic-Spam-Details: not scanned (too big) by cerberusd

The RK3308 TSADC has two channels: channel 0 senses the logic domain,
channel 1 the CPU.

Add the TSADC node, disabled, with the hardware shutdown at 120 C, and
thermal zones for both channels: the CPU zone throttles cpu0 from 85 C
and is critical at 115 C, the logic zone is critical at 115 C.  The
values follow the Rockchip vendor kernel.

Signed-off-by: Christopher Hoover <ch@murgatroid.com>
---
 arch/arm64/boot/dts/rockchip/rk3308.dtsi | 70 ++++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3308.dtsi b/arch/arm64/boot/dts/rockchip/rk3308.dtsi
index 31c25de2d..91e58ccbb 100644
--- a/arch/arm64/boot/dts/rockchip/rk3308.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3308.dtsi
@@ -154,6 +154,57 @@ psci {
 		method = "smc";
 	};
 
+	thermal_zones: thermal-zones {
+		logic_thermal: logic-thermal {
+			polling-delay-passive = <100>;
+			polling-delay = <1000>;
+			thermal-sensors = <&tsadc 0>;
+
+			trips {
+				logic_crit: logic-crit {
+					temperature = <115000>;
+					hysteresis = <2000>;
+					type = "critical";
+				};
+			};
+		};
+
+		cpu_thermal: cpu-thermal {
+			polling-delay-passive = <20>;
+			polling-delay = <1000>;
+			sustainable-power = <300>;
+			thermal-sensors = <&tsadc 1>;
+
+			trips {
+				threshold: trip-point-0 {
+					temperature = <70000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				target: trip-point-1 {
+					temperature = <85000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				cpu_crit: cpu-crit {
+					temperature = <115000>;
+					hysteresis = <2000>;
+					type = "critical";
+				};
+			};
+
+			cooling-maps {
+				map0 {
+					trip = <&target>;
+					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+					contribution = <4096>;
+				};
+			};
+		};
+	};
+
 	timer {
 		compatible = "arm,armv8-timer";
 		interrupts = <GIC_PPI 13 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>,
@@ -561,6 +612,25 @@ saradc: saradc@ff1e0000 {
 		status = "disabled";
 	};
 
+	tsadc: tsadc@ff1f0000 {
+		compatible = "rockchip,rk3308-tsadc";
+		reg = <0x0 0xff1f0000 0x0 0x100>;
+		interrupts = <GIC_SPI 38 IRQ_TYPE_LEVEL_HIGH>;
+		assigned-clocks = <&cru SCLK_TSADC>;
+		assigned-clock-rates = <50000>;
+		clocks = <&cru SCLK_TSADC>, <&cru PCLK_TSADC>;
+		clock-names = "tsadc", "apb_pclk";
+		resets = <&cru SRST_TSADC>;
+		reset-names = "tsadc-apb";
+		rockchip,hw-tshut-temp = <120000>;
+		pinctrl-names = "init", "default", "sleep";
+		pinctrl-0 = <&tsadc_otp_pin>;
+		pinctrl-1 = <&tsadc_otp_out>;
+		pinctrl-2 = <&tsadc_otp_pin>;
+		#thermal-sensor-cells = <1>;
+		status = "disabled";
+	};
+
 	otp: efuse@ff210000 {
 		compatible = "rockchip,rk3308-otp";
 		reg = <0x0 0xff210000 0x0 0x4000>;
-- 
2.53.0

