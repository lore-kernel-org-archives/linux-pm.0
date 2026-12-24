Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130768;
	b=QFsMwJj3PUdM5nQrllthEZ092gIc3ffx9NpvECL3Li71AHhih8kzdF4PNuUkLlJwBcSc
	 F+SgXXHyjMFY1YWhArjgr2tN6jaHxfYUqLlg/XRnhNlC8IYNVtEEY7xa1rnWhLsa2peCl
	 lCKnx2J5+LMI/YvObtvL8o/coDD2LjUftE2A2d1g2XbMM66GLvBl0VV013WDi26hKpB4U
	 F9jBv+MTu95OByPCQ7pdYQGleJav8Xah/puEZHYZzZLdLupzaBeFxwvTQonKZLz7IkdvZ
	 veOt/ltK4OdMR7GsEZ2oTivqxhHFAtXYshrjlBSIloIvnRSN/CIZWKpogMLVETVXzqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kc0xdB+S6MQ/WXBDbSXbaqng+Z3tkpZlIdmHmGrOv3M=;
	b=WH2UAMJLw/lMDaBf+IRT8lKu1Xz8Tn3WjIGV36r8976fylo2K9Clemlk6RX0hlXcZ6pf
	 qXPg45NcuSuAnigav9uGKmo3MmAtiLGSr64jfy+04riKD+GvzzjvwJ+zfHO+0d5ORgVGh
	 /aOCyrZpdD4A6z7TvFLlwYZZ2avljF3w3TdSb40vAiD5hbF3IE2tt7/FV63CeGmfMuPa/
	 1Wgi9k0nubKCy5lFTzhC5o0FW+7BYMspKv0tB+d+N0NhUQPFuKzK9S0YD4gUNb3oBD2do
	 jm+dKJRM1j/8kJuznrjQbc5fAD7NCytVW1gCjKQziWVaFgcLVpd7GVFRZRdwquKMa+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MA7dSd5q;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CEC606A31A
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 16:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13CEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MA7dSd5q
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so20942425e9.1
        for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 08:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130766; x=1798735566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kc0xdB+S6MQ/WXBDbSXbaqng+Z3tkpZlIdmHmGrOv3M=;
        b=MA7dSd5qAxQRxRap6L1DstbrjzHCaEaBz+7koH9wcTxJcQ1uP5UeU4tmjRISeflqHS
         Wk9P4pjslN9/5k+zGPZ7ERd+8OWOVR5ldXn5DtO2J9HqIiUrQg4dUBGIyTTbFQ+wWjVn
         KOC6L0Hui8GE/NJV1oXJdR9Ie2Vo3HW/36sOqYlATEHAhgeEsK9NrJn30QbzNMPalnP9
         cqcDwm6OKNgMeiDaaoEaOR0GJjidwWvEbKPXdcKFHOuqO3UKv7vIONq7ifOifpW/zgYK
         EjLxSkLFbC8OpuFDa7H1hR57jz9UlTKF1j4aowd6lFaOMEfwlI0GtmTgCd6ERQveOhum
         x+JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130766; x=1798735566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kc0xdB+S6MQ/WXBDbSXbaqng+Z3tkpZlIdmHmGrOv3M=;
        b=13Oiksy79ZBOkSK+v3S8+6kMZYcHSSA+YDB0xYDP3ppTdI5+uFJqd2XiDF2gis3CZ/
         QJ/TsBp+BGsoZZlmAKj0Na7sax9qH1vLQ18Hk7fy+3WhP0DkK8ZxFSE/n9SCgbCE2LIs
         qDEWbq/PJmDyth/3b6cm6n4UjyVngdNNbdG/vff3j73Ufvui0fPKrPgd5WIGjHry2DWQ
         /Oz3724078sC37hG9PvCOxyo29kb8WwRqe6qhEjSNGNwfYw2PJuqO88HG9TySGdtP+2m
         j5M9hhz8UJWlE+q8xxrKsds+JMJuoN0ZJcgdiYnSAtP+oRUx1EBcNdYa0MrWnaWnVaZQ
         P0uQ==
X-Forwarded-Encrypted: i=1; AL+hErFDWJyud4XCkKG+HBEvyWcamJyJydn9Fw2oFLF4HCNZT+s76hwfe+1ERCy0CxK1kPxpoaQSu9LYNA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE7eAKCyLq1hJSzeUTA2dB2CvDfRocLXQMAC+p/e1YDYcLl+OuK
	YS597ScHoNFinaB3oBzrkbc5QcemwudvkkkbcHBNYUDwiSucBmM4Tw6c
X-Gm-Gg: AZFdTZf6ulaAe+74k5+kDrJcK1GMGnIDzUq2hl36BLfxEmx9diKCgQj2HfwDH0H98nq
	5qnikIDq8uZ2iq6LzPXxTkztDvIq6Xb8voX3klSdGEC/6/TpG3q7cHCf7av5+3QXpZ/4SUt1qJ/
	HKDp8aKS0TSgr1u4fGtEvcTkA1o4l22CTcwvEC6wlMaIHZbod4DqfhluZb6ynpBhucS/YJ7jyqU
	9xkX8DlbIjkCta3AHURJA5JoKTNyCZiD0clix6qwmN519HK7KVC26HOOwoZKXSPyk6CV6lvB731
	94hLB7eiMJSnjAyfLF+pOpysnvHC6q7xEbJFW+VGPqn8phSkZl7pdi2TIuZi8C+HxWCn3QxJDdn
	IvvYFfg/inGoaYLPKLcsmAzipGPRxPWh5/QoLL5yCECAgbhn6AnV9Kwhn2ktXbAoSGxht1kP8eP
	Umph8DoStfJ9nLKlXCcx7xHZlv9JfAUpoI5djMZ0BQ4Yw5S3jZ2foXhA0DHtpGmwDMu2lT1ECb0
	ghxUFkBO58DWk9sHONYGXvGiTh0EyiLWa3V2H+XXF8Ao6RbvrJC4b+BhsBcaKyuuvD8p1FNbCYA
	k+NHnhaAjIBOAkS5mcZBePVwRotfdxakPjL2o1mR8MAY4MWGYPMQqjm8EPmgZBNcFSSLFZSdDgQ
	Qg1yn3xuCI13n2aLmH6IuNel3OoWjhHr71awjlRWqCw7mduEPYn719Z85aSjc8dR8i9YLCvk9o1
	V0HSsm60ukI4aXm4obnlPlOv4ypu3k6r2xtdm/Ad6lTw7PZ5Xpkaa8kSE=
X-Received: by 2002:a05:600c:4f06:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bdcf8bed1fmr166518175e9.31.1798130766477;
        Thu, 24 Dec 2026 08:46:06 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:06 -0800 (PST)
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
Subject: [PATCH v4 1/7] dt-bindings: power: document Qualcomm CPRv4
Date: Thu, 24 Dec 2026 17:44:32 +0100
Message-ID: <20261224164554.970498-2-robimarko@gmail.com>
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

Document the Qualcomm CPRv4 voltage controller and APSS power domain.
Describe the IPQ8074 calibration fuses, including the speed bin and fusing
revision, and the APCS array power mux control. Describe the optional TCSR
register that reports the firmware-selected CPR mode.

Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v4
- List clocks before interrupts in the example.

Changes in v3
- Set #power-domain-cells to zero for the single APSS domain.
- List clocks before interrupts in the schema and group the
  Qualcomm-specific properties at the end.

Changes in v2
- Document the speed bin and fusing revision cells and the optional
  qcom,cpr-mode register in TCSR.

v3 https://lore.kernel.org/r/20261223203117.1652562-2-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-2-robimarko@gmail.com

 .../bindings/power/avs/qcom,cpr4.yaml         | 148 ++++++++++++++++++
 1 file changed, 148 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml

diff --git a/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml b/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
new file mode 100644
index 000000000000..25bc1102c330
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
@@ -0,0 +1,148 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/power/avs/qcom,cpr4.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Core Power Reduction v4 (CPRv4) voltage controller
+
+description:
+  Qualcomm CPRv4 controllers measure ring oscillators in a voltage domain
+  and adjust the supply within limits derived from SoC fuses. The IPQ8074
+  APSS controller provides one power domain for CPU performance states.
+
+maintainers:
+  - Robert Marko <robimarko@gmail.com>
+
+properties:
+  compatible:
+    const: qcom,ipq8074-cpr4
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  vdd-supply: true
+
+  '#power-domain-cells':
+    const: 0
+
+  operating-points-v2: true
+
+  nvmem-cells:
+    items:
+      - description: Fuse corner 1 ring oscillator
+      - description: Fuse corner 1 initial voltage
+      - description: Fuse corner 1 target quotient
+      - description: Fuse corner 2 ring oscillator
+      - description: Fuse corner 2 initial voltage
+      - description: Fuse corner 2 target quotient
+      - description: Fuse corner 2 quotient offset
+      - description: Fuse corner 3 ring oscillator
+      - description: Fuse corner 3 initial voltage
+      - description: Fuse corner 3 target quotient
+      - description: Fuse corner 3 quotient offset
+      - description: Fuse corner 4 ring oscillator
+      - description: Fuse corner 4 initial voltage
+      - description: Fuse corner 4 target quotient
+      - description: Fuse corner 4 quotient offset
+      - description: CPU speed bin
+      - description: CPR fusing revision
+
+  nvmem-cell-names:
+    items:
+      - const: cpr0_ring_osc1
+      - const: cpr0_init_voltage1
+      - const: cpr0_quotient1
+      - const: cpr0_ring_osc2
+      - const: cpr0_init_voltage2
+      - const: cpr0_quotient2
+      - const: cpr0_quotient_offset2
+      - const: cpr0_ring_osc3
+      - const: cpr0_init_voltage3
+      - const: cpr0_quotient3
+      - const: cpr0_quotient_offset3
+      - const: cpr0_ring_osc4
+      - const: cpr0_init_voltage4
+      - const: cpr0_quotient4
+      - const: cpr0_quotient_offset4
+      - const: speedbin
+      - const: fusing-revision
+
+  qcom,apm-ctrl:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: APCS global block containing the APSS array power mux
+
+  qcom,cpr-mode:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    items:
+      - items:
+          - description: phandle to the TCSR block
+          - description: offset of the register with the CPR mode
+    description:
+      Register in which the boot firmware leaves the CPR mode of each
+      controller. The APSS mode is stored in bits 9:8. Mode 1
+      disables CPR (reference voltages, open loop), mode 2
+      selects open loop on the fused voltages, 3 closed loop; 0 leaves the
+      choice to the operating system.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - vdd-supply
+  - '#power-domain-cells'
+  - operating-points-v2
+  - nvmem-cells
+  - nvmem-cell-names
+  - qcom,apm-ctrl
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    power-controller@b018000 {
+        compatible = "qcom,ipq8074-cpr4";
+        reg = <0x0b018000 0x4000>;
+        clocks = <&xo>;
+        interrupts = <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
+        vdd-supply = <&s3>;
+        #power-domain-cells = <0>;
+        operating-points-v2 = <&cpr_opp_table>;
+        nvmem-cells = <&cpr_efuse_ro_sel0>,
+                      <&cpr_efuse_init_voltage0>,
+                      <&cpr_efuse_quot0>,
+                      <&cpr_efuse_ro_sel1>,
+                      <&cpr_efuse_init_voltage1>,
+                      <&cpr_efuse_quot1>,
+                      <&cpr_efuse_quot1_offset>,
+                      <&cpr_efuse_ro_sel2>,
+                      <&cpr_efuse_init_voltage2>,
+                      <&cpr_efuse_quot2>,
+                      <&cpr_efuse_quot2_offset>,
+                      <&cpr_efuse_ro_sel3>,
+                      <&cpr_efuse_init_voltage3>,
+                      <&cpr_efuse_quot3>,
+                      <&cpr_efuse_quot3_offset>,
+                      <&cpr_efuse_speedbin>,
+                      <&cpr_efuse_revision>;
+        nvmem-cell-names = "cpr0_ring_osc1", "cpr0_init_voltage1",
+                           "cpr0_quotient1", "cpr0_ring_osc2",
+                           "cpr0_init_voltage2", "cpr0_quotient2",
+                           "cpr0_quotient_offset2", "cpr0_ring_osc3",
+                           "cpr0_init_voltage3", "cpr0_quotient3",
+                           "cpr0_quotient_offset3", "cpr0_ring_osc4",
+                           "cpr0_init_voltage4", "cpr0_quotient4",
+                           "cpr0_quotient_offset4", "speedbin",
+                           "fusing-revision";
+        qcom,apm-ctrl = <&apcs_glb>;
+        qcom,cpr-mode = <&tcsr 0x6008>;
+    };
-- 
2.56.1

