Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156290;
	b=ykmjynm/0pbxQ8Mvql6SJxkitq8XDj7ebgB4CNG2ElL77HgvaWra6GPPY6KymvKBhJWq
	 SNtsh5bQK4wDncIx/+FWlcCsiexXvLiW+RoQtGmtM2p6JOIosyXVrbUg8svaAEH4OknKb
	 UHYi0cbq+k6WlhRKyA8zxOjZwo6nu0pQuTCFB1/kMDINQuMN/fVBzH/zSZf66R3fBYJ60
	 SccZCARPMkwZJFAfFrPe5HBHz5bbJIXDIryFUJrbCRfsWVcp8CDbHPEp5Fd57ZPNbjXgp
	 AZ9PhJr4blZEi4gu3+XdqsD72cZeYciCBIVuj8iGeKQuO2NgumG9whkEMLXX1sYKJ0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156290;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=beXxR+TeVVpqhj0mFjzs1hzEovZ+wbnD4xpD7KIAeoE=;
	b=snmcRzt8Yvp/FY/xDhaRt6Z9kKStJo0VABoKtXfb8yTwn78ZWahKThTb4bHLf9maXHBq
	 RtUZgQidTIh81NSpt9IUzQ0M9rZWXPFfBjK9Ag/tX39savbXP339z4qi9s8j59j2R2Cju
	 fK8LCNdJVUkHKIWDJB1g+cX+pBrEoavgvqIh3+lqhEwumpDAeXe2Mp7iB1UGHD4wv18bU
	 mCTaIVr8njTN0wffeo3KxxtYuVPcpGkMNi0s3gcr+sDy2Dl6ts71vbTWkyT0jTMUi+i8E
	 zy44hV22yVRbtuv6cYGx+b13CupxqAOIDGKswKWKGZtJa6SekPR4SKwxpptmXuo79fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C017606AD3C
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 10:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C017606AD3C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so18237025e9.0
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 02:04:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156288; x=1797761088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=beXxR+TeVVpqhj0mFjzs1hzEovZ+wbnD4xpD7KIAeoE=;
        b=VMCSEqmnGOIUNCXC1ZF8o72+6+kWx+L8IliLyBG3jafwDwyDkKvWou7bJTQEGqWufL
         EHsv89FgMPXvimk1HFRo+IDV5SqSv+oc/IX/7mH6x+5oTVdbprJ5Oxd0fICtqw+poXWu
         pNzApRbjz+VSZiDv6W3nHsm7xGpfRkAq7Uqppnc4bHGy8awP/184pjt8mgB9haeYflfo
         GNONCegWvsc6MrAxTvo+qdW3L0tnM/ZnIxYlWPZaFD1yRmESymdxI/WHVBaBPDHaHlta
         LOvALd8y/XMxdCiRzEiTE10U+eaImoNgwi9zi5woT7GuIP2gEfWukY43uCl3ooHnxAj3
         2lWA==
X-Forwarded-Encrypted: i=1; AL+hErH+Ja3/bk7Bwtc+AkG9HKcoGeH+Tk6U9XDx6xOOXcp1rUGXGbuX+NY8J0NiMT0/n4EEPcgWVYc4qA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/1DqGTG5r7t6dUuihbOQ5mzcwiEey3CEJhq6OyYv0HtzJBKjbT
	RrVLUJxJNThWupA/8reg2WwRlAFO37pDxjiZ4S9dFxJfC5JdSBr+f/dU
X-Gm-Gg: AZFdTZcHqeQEg/U09WWo7jjnvCSgxT9QBKPkzLWtS6ZlP+uFCuTRIiYPXMD3Q+NT3EC
	mQ6tilBmf4ArCtRfmNl+tNbA7IwQQikCke5uOvVqmp1lEVXfltAuKJ9XgLwdEfeqMM5Qka+ouNT
	yfuuHM0LTNBUc+Ji7jof9fPurw2QEj/F0a6Sg2bOt+7okLbjxaW18jaV8QuWTanoVyvuVqytRau
	HOzbK/Ne5Ouxq4njMKaEfMMSlWxN7zIRpO1COOhUwvbeV3wdUCsG8tsw1PXSVdxNKWfesTIyiEW
	8tq6amaZq+2Z/M2NGwd6ST6w7VcuJE+9WsC0j9ac61qzJjtkIfkvp/HQyEBRIf6wkjLfzdnVB2Z
	TYvKMsaE95UFdFc2M/tl68hstEqab//oMObtIQeMtGTCj9FXm5C8SN53bgVGxJOf4xaSrfjHiy/
	nOYc8VW4rF/n7i0tYqvAa9OfqGUmPvXAkl/GpMwrRDrhkbTEuKsl2xihnSP9klo5NuOJ3achlKr
	5no/hhkse353rfmtUhx+hlbqRDxZhCAlgwsih4H2aq7tD1GtuojkG9FJ8RvHc157sF67mSaYLh7
	/driecI6eaLhTUd0c0hpW2qEX75+4/SPyKS02ZqMD4qgF8ML/XYfUsIOL57U4SNI8sSzkpcbpky
	Oi1tXVLBR7fGzUwJ5cUXLJTLcMyKDhQIn0Sx7SKtY+q6tnw==
X-Received: by 2002:a05:600c:a07:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bc368bb958mr58561895e9.28.1797156287958;
        Sun, 13 Dec 2026 02:04:47 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:47 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 21/22] arm64: dts: amlogic: t7: add the Mali GPU
Date: Sun, 13 Dec 2026 10:04:20 +0000
Message-ID: <20261213100421.907799-22-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

Add the Mali-G52 GPU, its OPP table and a GPU cooling map.

As on the G12B, the GPU is cache coherent. Without dma-coherent, it
reads stale data and its jobs fault.

All OPPs keep the 860 mV set by the bootloader, as the vendor kernel
never changes this supply. 285 MHz is left out, because switching to
its fclk_div7 parent caused an SError.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 64 +++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 43c4a2f5ab94..89561a07616f 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -242,6 +242,35 @@ scmi_clk: protocol@14 {
 		};
 	};
 
+	gpu_opp_table: opp-table-gpu {
+		compatible = "operating-points-v2";
+
+		opp-249999996 {
+			opp-hz = /bits/ 64 <249999996>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-399999994 {
+			opp-hz = /bits/ 64 <399999994>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-499999992 {
+			opp-hz = /bits/ 64 <499999992>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-666666656 {
+			opp-hz = /bits/ 64 <666666656>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-799999987 {
+			opp-hz = /bits/ 64 <799999987>;
+			opp-microvolt = <860000>;
+		};
+	};
+
 	soc {
 		compatible = "simple-bus";
 		#address-cells = <2>;
@@ -921,6 +950,33 @@ hevc_tsensor: temperature-sensor@9a000 {
 				#thermal-sensor-cells = <0>;
 				amlogic,secure-monitor = <&sm 5>;
 			};
+
+			mali: gpu@400000 {
+				compatible = "amlogic,t7-mali",
+					     "amlogic,meson-g12a-mali",
+					     "arm,mali-bifrost";
+				reg = <0x0 0x400000 0x0 0x40000>;
+				interrupts = <GIC_SPI 146 IRQ_TYPE_LEVEL_HIGH>,
+					     <GIC_SPI 145 IRQ_TYPE_LEVEL_HIGH>,
+					     <GIC_SPI 144 IRQ_TYPE_LEVEL_HIGH>;
+				interrupt-names = "job", "mmu", "gpu";
+				clocks = <&clkc_periphs CLKID_MALI>,
+					 <&clkc_periphs CLKID_SYS_MALI>;
+				clock-names = "gpu", "bus";
+				assigned-clocks = <&clkc_periphs CLKID_MALI_0_SEL>,
+						  <&clkc_periphs CLKID_MALI_0>,
+						  <&clkc_periphs CLKID_MALI>;
+				assigned-clock-parents = <&scmi_clk CLKID_FCLK_DIV2P5>,
+							 <0>,
+							 <&clkc_periphs CLKID_MALI_0>;
+				assigned-clock-rates = <0>, <800000000>, <0>;
+				resets = <&reset RESET_MALI_CAPB3>, <&reset RESET_MALI>;
+				power-domains = <&pwrc PWRC_T7_MALI_TOP_ID>;
+				operating-points-v2 = <&gpu_opp_table>;
+				#cooling-cells = <2>;
+				dma-coherent;
+				status = "disabled";
+			};
 		};
 
 		vpu_hdmi: display@ff000000 {
@@ -1135,6 +1191,14 @@ gpu_critical: gpu-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map-gpu {
+					trip = <&gpu_passive>;
+					cooling-device =
+						<&mali THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		hevc_thermal: hevc-thermal {
-- 
2.56.1

