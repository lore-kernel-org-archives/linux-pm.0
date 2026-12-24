Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130776;
	b=D7z4SaSxD8xf1a5UpC/+9aEQjsdOZ9MyZhpoV/Z/TyEN0Abpci2iZD0QabmC8aFt0LiW
	 X97ECcCxGeyHrBC8kAvYraZDyh7Va04Rht8Nr4+8es5v8NuSKCYuSYHi/l3Ibv2MLICcn
	 Hl4TqifvoZnwvWfw5woKHFuMJhs4QnbYv6kkfilKk+dsA4U7QwH5r3cjbvGiNf71sn8If
	 dXjTNw7mqivpkdhWUBus5Z931fefHOWNSCnMGu/GLrw1xKUPhyFllKkIaSQO5BhbHbf5C
	 GzZYxyYGRedsnJyjbQPmgMmpuVpM5Mo6GxFAZSXn+GZXtOsYsEqSpUza4bEAAd8ykqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8cdMVD3oQYl5ZOfFLuejMmlIdypWZz+l3dhvdst888U=;
	b=OztxGwEOT+jWuHIiTleF785vwBJF6DCb6u1Foyi12v7n3rbR3630tB32+nUZ/42ag4e2
	 z3M4il4C93FYJLhl1a38lKipRYZD+9RvMvd1m5qrOYUWCaFfhD+/6a/3QHQq6oH2hRZww
	 LPJj+xz9RXQg36rSUK7akze5O/7CqyrYI9bZ5pzQU0JA2jMqKxOZjGMwRRikokTchkj4H
	 CRFy0KH1y4j0jDEW/N9d0opB3H0xUugqDXR1Z5QuRf9Cgl4khCt5svTLwDNt1YesFLsnS
	 uBH0oor39B7TKOHnc0uCQZOuy+fwxrUj7d1mQtY1aV4p0lHS4gKCS8xfhHGvrc1Zn+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hG4+THUA;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B62860A261E
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 16:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B62860A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hG4+THUA
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so28691525e9.2
        for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 08:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130774; x=1798735574; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8cdMVD3oQYl5ZOfFLuejMmlIdypWZz+l3dhvdst888U=;
        b=hG4+THUAmQC86O5wRAkaEW8oaaPFHScXryjXtbxoat0AQz/00QvPTR3d2sg/+1SPkA
         R+NHC3Np8zzcQLgHVcTu2w202jd6dQqMBcVSxM+ibBSLgiNIaCQSuFwApEc3JwTMXO1l
         7v8jt11pUpEmSLjaey/16tsgJbkJrmu6P2yUyR3o9vc/Sw9dX0qDQ4BRbfB6LaBbDdu8
         DbWqPoAM3mE9w8MHDrS+gHb6ruKnASabaAkeMlhX42JnB9Jnyhp8J4xuQs6gIWSzflY3
         es49ow2fzAlx2vtf99sL4Aw0vGtQM/8C+h14HM5s9C5QP3rSOUk5pU6kJe7HdjcoPmOo
         FRmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130774; x=1798735574;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8cdMVD3oQYl5ZOfFLuejMmlIdypWZz+l3dhvdst888U=;
        b=QGbjAe/vm5VstK4UbONp0r+DCIcPe7N9nFmdZRDrlY8SubyrYJ8uI6wkEuZCPcyA0p
         xr4Pkjg3EXehweu29WTVwJP8lGsE1mQtuUOFUsWYnGdnCoAU543apzglcHBMArETBVCa
         i2/VExS2MylvqqhuJRDbOYEfaLnmyz5zrwhTw12RkOLDQATFw4szif/aQ9o+ekMDJBws
         Wy0r7h0NkQDzus5dgTikiaJupEQfaQ+jjsgBRvOMmC7CBh+t7qC3Eg+ENpopD9ZFRKUR
         kMgjSmIsF8uf8I3upBRNnDoLB6EGHBYoDQmAqkmPt2GZ2+KY1kSre/9ihG8tumElHVRk
         JUNg==
X-Forwarded-Encrypted: i=1; AL+hErGuZIaIDvWvJz+hXpv0MH+pn79MVuoRW/wFdM9s3YB0CT1gVYGtlH1uJpUZ2P6l4FH4gUNJsEGWhw==@vger.kernel.org
X-Gm-Message-State: AB4q+uETAU8M30mHGz4ahiSTs0lO6Y0NDDPZcmpNMGte2LGD3Q1cnoIc
	k6JBf9dFSpokOePeqArMWkcEERBiaYzA+EFyYjc/kzkpgfiRGFvcC8/S
X-Gm-Gg: AZFdTZdEVWdtOrIFAwjwmfYkOXJ5/ZRELh6x4cKH+yBGb8630hPc5fSWkU2hY+0l7nI
	MbDuPJ7tCfrDuIY+wRsX5ZXqlBtzCcpDUnIMXxlt0S69/CQd3qxDujRyHALXx9PIjLMYSkx/459
	cQCNS/+VuCNzR9x19FO6bGZ6cu/IJ4dwiyNlN5bXmaaZwaaUt8hd/A7Neac4BKK5bMU6UcfcOh2
	mXWcFQGkXuTjZciNjwDCmUfauhuxgg2nD2iUpjqAig21g2wJjAN8uAAbETRDLqx+U3N6VZc7F02
	GtbxYTC0uY2ZIF7+d8onGsAbhH4Bj1NcVmy3QAv4+OddhRCo1E2ZgqBfF20c7+Rr9RY/7i7yIp5
	GA5yxvTLZTWzwLW1aKCp8z07xB8ut8HuCJl4hheaw/NnH+73Z2GaAE1xgiP2dhefrYBVXCNiOIJ
	xWIvV+GoPZHenuVq0Ov55xlXLR8zzryOirc+abhRZnlt7FbcLDl9uqamcxK46ktx9MqrytRBRKR
	VGtFhzAjxMBKJqXk6Wq5wRFVkjiWFFexHaAMbprGUvbnYAS0Xg+pnNaswsgnDAnriRX5Zm+apIC
	Ar2HOWCQ/fwBm63Iq6dcuc1EY+7lSYrkTYu3rXShwlKZivP8ojf5pHyiK0RlSFjk8FMYaszWFFL
	XfsBt59gyXLd84OLEb9M4ZWu2OQqXBNlFShb8uidZ92i4I00ZT41ScQzlID7K1Oeq3v3077f2kR
	0iWs23xE9UbGI9X5W7cuZCMleNb3kQOy6vt7od21iFFx3GFhy82HKuBpup7NlNL65Qda4dAoGtd
	Cs1
X-Received: by 2002:a05:600c:4e86:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bdcf8aa528mr173857695e9.17.1798130774011;
        Thu, 24 Dec 2026 08:46:14 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:13 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v4 7/7] arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
Date: Thu, 24 Dec 2026 17:44:38 +0100
Message-ID: <20261224164554.970498-8-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224164554.970498-1-robimarko@gmail.com>
References: <20261224164554.970498-1-robimarko@gmail.com>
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

Describe the IPQ8074 APSS CPRv4 controller, its calibration fuses and
voltage corner OPPs. Supply the controller from PMP8074 S3 and connect
it to the APCS array power mux.

Add a CPU OPP table and connect all four Cortex-A53 CPUs to the APSS
clock and CPR power domain. This enables CPU frequency scaling, with
each CPU OPP requiring the corresponding CPR voltage corner. Use a
standard OPP table to describe the CPR performance levels.

The cpufreq driver uses the SoC ID to select AC or HK frequencies. AC
supports up to 1.3824 GHz and HK up to 2.208 GHz.

Pass the speed bin and fusing revision to the controller and reference the
TCSR register that supplies the firmware CPR mode.

Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v4
- List clocks before interrupts in the CPR node.

Changes in v3
- Set #power-domain-cells to zero and drop the domain index from
  all four CPU references.

Changes in v2
- Use a standard operating-points-v2 table and drop the fixed
  qcom,opp-fuse-level mapping from DT.
- Pass the speed bin and fusing revision cells to CPR and reference
  the TCSR register that reports the firmware-selected CPR mode.

v3 https://lore.kernel.org/r/20261223203117.1652562-8-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-7-robimarko@gmail.com

 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 136 ++++++++++++++++++++++++++
 1 file changed, 136 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index 1771130f9d5e..53cf2ef064ef 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -4,6 +4,7 @@
  */
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/clock/qcom,apss-ipq.h>
 #include <dt-bindings/clock/qcom,gcc-ipq8074.h>
 #include <dt-bindings/clock/qcom,ipq8074-cmn-pll.h>
 
@@ -45,6 +46,11 @@ cpu0: cpu@0 {
 			reg = <0x0>;
 			next-level-cache = <&l2_0>;
 			enable-method = "psci";
+			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
+			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
+			power-domains = <&apc_cpr>;
+			power-domain-names = "cpr";
 		};
 
 		cpu1: cpu@1 {
@@ -53,6 +59,11 @@ cpu1: cpu@1 {
 			enable-method = "psci";
 			reg = <0x1>;
 			next-level-cache = <&l2_0>;
+			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
+			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
+			power-domains = <&apc_cpr>;
+			power-domain-names = "cpr";
 		};
 
 		cpu2: cpu@2 {
@@ -61,6 +72,11 @@ cpu2: cpu@2 {
 			enable-method = "psci";
 			reg = <0x2>;
 			next-level-cache = <&l2_0>;
+			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
+			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
+			power-domains = <&apc_cpr>;
+			power-domain-names = "cpr";
 		};
 
 		cpu3: cpu@3 {
@@ -69,6 +85,11 @@ cpu3: cpu@3 {
 			enable-method = "psci";
 			reg = <0x3>;
 			next-level-cache = <&l2_0>;
+			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
+			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
+			power-domains = <&apc_cpr>;
+			power-domain-names = "cpr";
 		};
 
 		l2_0: l2-cache {
@@ -78,6 +99,83 @@ l2_0: l2-cache {
 		};
 	};
 
+	cpr_opp_table: opp-table-cpr {
+		compatible = "operating-points-v2";
+
+		cpr_opp1: opp-1 {
+			opp-level = <1>;
+		};
+
+		cpr_opp2: opp-2 {
+			opp-level = <2>;
+		};
+
+		cpr_opp3: opp-3 {
+			opp-level = <3>;
+		};
+
+		cpr_opp4: opp-4 {
+			opp-level = <4>;
+		};
+
+		cpr_opp5: opp-5 {
+			opp-level = <5>;
+		};
+
+		cpr_opp6: opp-6 {
+			opp-level = <6>;
+		};
+	};
+
+	/* HK and AC speed grades share corners; the SoC ID selects OPPs. */
+	cpu_opp_table: opp-table-cpu {
+		compatible = "operating-points-v2-kryo-cpu";
+		nvmem-cells = <&cpr_efuse_speedbin>;
+		opp-shared;
+
+		opp-1017600000 {
+			opp-hz = /bits/ 64 <1017600000>;
+			required-opps = <&cpr_opp1>;
+			opp-supported-hw = <0xf>;
+			clock-latency-ns = <200000>;
+		};
+
+		opp-1382400000 {
+			opp-hz = /bits/ 64 <1382400000>;
+			required-opps = <&cpr_opp2>;
+			opp-supported-hw = <0xf>;
+			clock-latency-ns = <200000>;
+		};
+
+		opp-1651200000 {
+			opp-hz = /bits/ 64 <1651200000>;
+			required-opps = <&cpr_opp3>;
+			opp-supported-hw = <0x1>;
+			clock-latency-ns = <200000>;
+		};
+
+		opp-1843200000 {
+			opp-hz = /bits/ 64 <1843200000>;
+			required-opps = <&cpr_opp4>;
+			opp-supported-hw = <0x1>;
+			clock-latency-ns = <200000>;
+		};
+
+		opp-1920000000 {
+			opp-hz = /bits/ 64 <1920000000>;
+			required-opps = <&cpr_opp5>;
+			opp-supported-hw = <0x1>;
+			clock-latency-ns = <200000>;
+		};
+
+		opp-2208000000 {
+			opp-hz = /bits/ 64 <2208000000>;
+			required-opps = <&cpr_opp6>;
+			opp-supported-hw = <0x1>;
+			clock-latency-ns = <200000>;
+		};
+	};
+
 	pmu {
 		compatible = "arm,cortex-a53-pmu";
 		interrupts = <GIC_PPI 7 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
@@ -848,6 +946,44 @@ watchdog: watchdog@b017000 {
 			timeout-sec = <30>;
 		};
 
+		apc_cpr: power-controller@b018000 {
+			compatible = "qcom,ipq8074-cpr4";
+			reg = <0x0b018000 0x4000>;
+			clocks = <&xo>;
+			interrupts = <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
+			vdd-supply = <&s3>;
+			#power-domain-cells = <0>;
+			operating-points-v2 = <&cpr_opp_table>;
+			nvmem-cells = <&cpr_efuse_ro_sel0>,
+				      <&cpr_efuse_init_voltage0>,
+				      <&cpr_efuse_quot0>,
+				      <&cpr_efuse_ro_sel1>,
+				      <&cpr_efuse_init_voltage1>,
+				      <&cpr_efuse_quot1>,
+				      <&cpr_efuse_quot1_offset>,
+				      <&cpr_efuse_ro_sel2>,
+				      <&cpr_efuse_init_voltage2>,
+				      <&cpr_efuse_quot2>,
+				      <&cpr_efuse_quot2_offset>,
+				      <&cpr_efuse_ro_sel3>,
+				      <&cpr_efuse_init_voltage3>,
+				      <&cpr_efuse_quot3>,
+				      <&cpr_efuse_quot3_offset>,
+				      <&cpr_efuse_speedbin>,
+				      <&cpr_efuse_revision>;
+			nvmem-cell-names = "cpr0_ring_osc1", "cpr0_init_voltage1",
+					   "cpr0_quotient1", "cpr0_ring_osc2",
+					   "cpr0_init_voltage2", "cpr0_quotient2",
+					   "cpr0_quotient_offset2", "cpr0_ring_osc3",
+					   "cpr0_init_voltage3", "cpr0_quotient3",
+					   "cpr0_quotient_offset3", "cpr0_ring_osc4",
+					   "cpr0_init_voltage4", "cpr0_quotient4",
+					   "cpr0_quotient_offset4", "speedbin",
+					   "fusing-revision";
+			qcom,apm-ctrl = <&apcs_glb>;
+			qcom,cpr-mode = <&tcsr 0x6008>;
+		};
+
 		apcs_glb: mailbox@b111000 {
 			compatible = "qcom,ipq8074-apcs-apps-global",
 				     "qcom,ipq6018-apcs-apps-global";
-- 
2.56.1

