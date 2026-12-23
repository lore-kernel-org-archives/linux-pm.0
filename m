Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057901;
	b=vFWAPJI0SX/QlOEGgAo/+GDqzW09fA3eADmIq0MFsFOgkt9yfYwKkky367OIqSjvf1G3
	 pgomWApC7xvqkpcpRIIVgaX6PuibWnI/Oz5piv8a+kp51gbHaBeOOQb0x9V+OYh5AF79+
	 hzodpVR5GwGnzto/4I1V2XnWKR0L4WxbD9V0VnVIBF0+qkktz8RczPe3FfD3O9kqE/bY3
	 XSjqOJuT+FK3MA9s9wWSltzOlGFgPJa2sv1sPi78BWDKdEpNpjo5hZSq0UQllsZwXmHAC
	 L5cfM1LGvT82oIqOHAFXQ57nLYF0rX2kR3SeE9Aue96h3YYGduTaC1+0OxeeX6hssUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eja44YwgIOaWPf0dlhg2dy2rnCwQZo38vmxlOuqUITE=;
	b=k9PeD+9TwaSVk6IEtarQ7cdgvmbyHTfrWRXwOwljDFCBCGGU/UKr4tSYTiFk2oVL1qDj
	 +vS7kMKc0quL7Kspvo/wrUsaBKuk5Pzituh20nQxlqJAjojWjPA5jvBE4YQ0+BqLkyVqp
	 kbGqZx/1ct+MnurzIZRxCo51FOAmi5Lb3F0LF7Va5EiLt+2kEZS51Ln245+XrgVCkPQMO
	 gPO/boaySG8yutf+MKq5mLYEDI70M5HELJKqC8nLzeEFXZ3KTzJXn5VdFIztxrfeP0HVr
	 9undZ4MJVyyAcHulQz0CJUPdR5NgzomiXu5VSg3ZApMc5Ab+o/Brd6zNV1MAGv3kL7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmvZCmxB;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2E460A261C
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 20:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F2E460A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmvZCmxB
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ee4098b973so1384789f8f.2
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 12:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057899; x=1798662699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eja44YwgIOaWPf0dlhg2dy2rnCwQZo38vmxlOuqUITE=;
        b=qmvZCmxB4z8OyiuemddORZhUoPbPNw7o7V7cq7xLEwwilT/cW0xj5ilTv5R2jCRnbV
         Fi7SIXp1BkMkz6rpXtz+mO3yTb7bSTVUDjx29p0wXJLKKqqrMBgXOHd0I6lGkMz0Ln+8
         EnK7VbAz8mdFOvSdW8/jvVr7XVn72eByCaC/6CzW81ZMMLfD1IsKBAgDDVCq426/TNHt
         xatDkfIMBJ1LV6xYoRY/xYoTS4QEwkJga3hMqGbllaE36sxqrAIEAnvE3z96JH7VAcoy
         3ksU8s7ohIO+UBkbTo94+VGe6MrYtVWhNEkUSNKthOJbn7IKq9JeBOkQ6fbZGlTgtxvl
         mZnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057899; x=1798662699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eja44YwgIOaWPf0dlhg2dy2rnCwQZo38vmxlOuqUITE=;
        b=dIfMVfUIttKmMlokN8Z5AQBuCxic/s3JzDGmrf/lItPH1YlA0E6E24Ytd0TnavAfGJ
         gIarnGMknzYWmys+IFW6OMWf0uSwzxOKg+gCVlJAJVTkZAK3hD1glEsm1wks1I5K7Bun
         GqKMtZj682kw5nokOs6XOWQ7pDdP/PYfTSM0Jfy4siTxJkCVCPbwUJ461MM5AO7BgTjc
         OptunYcLL22eep3WprVBepwDjoOng0PNG1Rs/hVzn1d5AfaBZi0C8NMDtzCt/DXoluv9
         NF6oyZhti+Z78y00xrKDxlWwEG+xPV6cDhA04FUguneyAsaGNSjQDbacffM2P60pSEj1
         EEOQ==
X-Forwarded-Encrypted: i=1; AL+hErGM+bZXVw69yOLiGUvIVlhW2C6z9+P0KN4SuEDqYHjetDfRfZUoxoez/ZKAy1JXNvSI7H6vXTiK+A==@vger.kernel.org
X-Gm-Message-State: AB4q+uE3AIJqI2EohySX5sJ1uiwr87d2vd+GPpbozoZX04V1PQl1/zfH
	vCd1R/JrvcyQbdz63AXchcej8F3XgtI7yoO8hiRlyuZh9LxxHSSh2bM3
X-Gm-Gg: AZFdTZdX3LtV0RH4LJ6ZYfN6k5HTFF5UheaYFKBOlrWIrXeKTKVh5fe6doO/SXplYvG
	wq4xorYkz4cYllrSA8BkMaQrqw3Uc/5jgCwlZ2ntLGK/G160K+aB/66WYax4NB/bKzOyJ4ZZqlo
	Dxdi0t/zGDjIQrGifUcJMBrAeNhb4fVNU9kBJRuM5aC4gdal30C4TlC9eRBLiyzswFS422zCudJ
	uXmLgh/Kzc4V45Sd3+0tOJ8E6Y1uOixZW4YO+kF5TuJGzMWEhpy5WJqAGZwdG26cEvRSFDpq57x
	Md/HmolQO22+qjSsKHS9YGz9V1o2ap9ykfVqvL3Hs/i647f0P40mqFCpIxyPl/27jx7SjtxT7iu
	s2razgO8o38P2ZWbiv5ZNqxq8KAjlMgDqF9WLz43rFb3cYtrr+TU2S7xoxjUM1oWO+cvoUfhxlQ
	o92UIOt7+JrGoAwQNbQsjalHrrgdQDRJZFHOJc8CHvJtPqi8mbiJYKhadSfoOGvGORBOND7NVBV
	XoK7GsEgwUKljn+Kj3Z5rP4yx6lXHMgbLWoEkiUvf4ihjYu3oHf/OoSXJKq1Z46F+QPRiAvM5aK
	Z0WSB0379OSJpbPgtR97HmneuNYyD5ZMp1GHy3iXhjtVrbb5KlG4EfkJI5M6+mxTK9Lh3ZE5Jms
	ROBxNeeDN9rJWLCHxtiJGLUJMt+ciLxVDbT0byvi1WRU/6BclRb5LcvL6SnGU4LNw5qm9pfDNZf
	EeBN6N720vgWhsh4fGjUcCG3594wJt1ARvLYe9p6IqkSg1rgSFdqvuCQE=
X-Received: by 2002:a05:6000:240b:b0:4ef:f31c:9a21 with SMTP id ffacd0b85a97d-4f00dbfcec9mr12290020f8f.17.1798057898818;
        Wed, 23 Dec 2026 12:31:38 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:38 -0800 (PST)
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
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v3 7/7] arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
Date: Wed, 23 Dec 2026 21:29:58 +0100
Message-ID: <20261223203117.1652562-8-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223203117.1652562-1-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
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
 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 136 ++++++++++++++++++++++++++
 1 file changed, 136 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index 1771130f9d5e..f7f6d4557d10 100644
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
+			interrupts = <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&xo>;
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

