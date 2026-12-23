Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057890;
	b=alQ9HS5M2SEccUtFstVogc8qXqpVVT7a+yxmgzmJsbHUSuCn+JjP4zH/ZO1jSvN4/qEN
	 78hEcHxMypSkNp1OzcOUkSjN+glIVwOVakfiH5DBl0fXhZWJAPEdeD3bw8KeX808V+Zss
	 ygFuq+D4t1hwEz8tdmZBp8vhaFsb7O9Db1ePqoucY4UOCcBmGQ+y18tNO/c2U/5WKlthW
	 azgcMteaiWAiJsvcmsJfOuv/xhfiUeZghOvbqL1q+QjAi+83h7OGMkVNZXkwPNjeJjN3a
	 /L77aVle1KPlWOz4do86a3+DAJbqJD1FV02TY2brcwvKxuJVDDL+Gg6zAoXhYkT8pLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TintZifC7+q3ZQIV8w70XMP7Ft1ftpZ+v/CTW0RD+WM=;
	b=NMOfdvvAsmPi+U14RE9/AAwtJO/gWe9QdUOj4z+aGHbaKqY/kzAVdnTOFCQywO79zJJb
	 CZXCuPk3yIoRmOSkcCt/5c2mkEsKK4TuzFt3s8TQxj9XVq9Pc6AFY2O416rud2TA51IFX
	 c1GkYdDEwwC4vi/aw+o4u9jppyjzoiNr46G1C0fzaGqfit6XG0QHHvzUbS6aKOYL3cEDC
	 yqNLUTsSaxXo3UxgBYeAqC1lszuTaaLCnvM0IyUXRLkO8e/4+KQgKFTEY+py3ro/H/7N1
	 iayXj6Xst/ibLBvmDQPAresiD7BSJjZ4/jzYA3317aCb4QjeSfNRpwQtWWihatW76cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="U/eH+L4u";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5974F606A68B
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 20:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5974F606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U/eH+L4u
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso897960f8f.1
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 12:31:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057888; x=1798662688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TintZifC7+q3ZQIV8w70XMP7Ft1ftpZ+v/CTW0RD+WM=;
        b=U/eH+L4uJfOw7eJmdnPZhP7jwWrOZ1soo5mEzRfV4Zu3FUHvsC6oGo5iyaQUDQARDY
         kkkCCk3R7LQe5sGSQsEjIhM4ffSPk/D6hoe3vTw1jtXxe0IN6dxtRzMX3aoH/rEhBvJB
         tcwRVyTBwp3C2XbohFN2MycZgsnDYMOTTaZVvNtgivzPFG2xFgoAf10UKmKbl94CmzTu
         HJqpHq1ac6qKKNmM3UrYcAOPui/VwDC58fnN2yWnYJFlm9sFUldR5rTGIhVlxf20vG40
         go8Y129I7jB7XWQWpzMyITCbrAp6fqxxtTpvCwOZGx91hI4bQQkbapuM29dCeqdISIVd
         YZ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057888; x=1798662688;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TintZifC7+q3ZQIV8w70XMP7Ft1ftpZ+v/CTW0RD+WM=;
        b=UMTyFUTc97jjGXOqKZt1DKsbCMz3GNS96L2jpQguG5tLhL4exWEpRJolx9BKpOvGwO
         TwmrFFkeUOeZdnJ21hBk0fa6UT6r8bYyaRp8rWkPG2gZ654JpcdnSrTKcyMxcxBm7y2m
         aDs6FVmdYHlV/A5pOB3qXED5AV7YlVVbtHu6lN9FwokNFLQxD29pn4/fJjlwPDwWQSM2
         DE2mEcLm2PV1yt1IHusQjJhwA4s69tNSZkAcAeuGpFteaCBzEwa2uMiCJcWwE9C8VaPk
         +ZEv7RxutzPfd2XzaJtn8sm3Vcq78UU/Ie6jNmjDIaZ40gE01e1UiLECpzxlBUz4KILd
         JMGw==
X-Forwarded-Encrypted: i=1; AL+hErFfP65tPEnABzd82A0n6dWqBNEP71a4BPpxGeIVLzyKFm1lTS4V7oW0N3IsyfxHNNyV5A1KsY2Ryw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH9ZsOaA3HVfF+UqYf0N6YGDCV/heGaleiPPuzGvFha2SWXWHxN
	NVonok7v6pFFdkg66G41I3O8wCb8RiznadwMMTz77C3gR/wCymZypUEn
X-Gm-Gg: AZFdTZfWTwVJGjBBd0IsetNp4NoqwbAKSWxXeaU1P+Qz18rCdFFWrgP04earDn3Dc8B
	hm3FdQbsOiWwV+6U4LZZXvGotvnwJt+D2V4Xh+xdkFvTFmQU+k7Q7qYf/HunpkXzRpP1KToo8Fx
	0yR5lJ98Umj7qDZjT6hYmqPtNDMNAq9WvKuf0C9ewTG2Y3jSq5duQyX9w4xrpqgVVWghVKcfKCx
	1OWj6MlfJTVCinLFS0EDn867jL/UtRLFzEJwmV1hLoYqXvTrQw4wLftvfy7Qv43/jAXoPCyzFt3
	9SuWpt+Xml+uXTSq1R8rEmu4wWq8sDzp9wdQHyiyFHfyqke6TTEgme5virzwHHwR6xNIu8q1vdH
	C1rKjAx8z9GRkQogobgLjWdKzC9GDE0/7zMGUg2gIRWZsgaKzPpviC6yIvOopaEMGPUUoM8PG1I
	7ZEE6fYCuBHQ3vJJXBZLPHrdThIoGTNew2r66lSPXOiBJRHbInC4eAQ3U5BGOwtCXwtIWxgel3C
	tDUCJwHy2SfRyxdmAIo0uhUPP9SEWtyQDwYMwteX1JJBvbBt/uRSWhW5gmwLQX5NC8PfgHYyliK
	F+4tqRM9dWKItKM2XyO84Dw8/Jt+EuAcaq2KjZ1hS/LZc01Pjgk7FSkjknDtjwqa2MnsQRr/SpG
	JHlRdmvI54sCIQwJLA2Zezgvf2qmp2oZFPgfevsBe5TixwQ0fPdpbI1G2TCrf7heF6vlMh9fWBX
	VpDQ1KCD8gfP7xltRfGvPZXOO52EIl89M2lMYkmPP6v7I3O4tYZRflv10=
X-Received: by 2002:a05:6000:4283:b0:487:b50:101c with SMTP id ffacd0b85a97d-4effb796fa9mr11034903f8f.5.1798057887563;
        Wed, 23 Dec 2026 12:31:27 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:26 -0800 (PST)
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
Subject: [PATCH v3 1/7] dt-bindings: power: document Qualcomm CPRv4
Date: Wed, 23 Dec 2026 21:29:52 +0100
Message-ID: <20261223203117.1652562-2-robimarko@gmail.com>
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

Document the Qualcomm CPRv4 voltage controller and APSS power domain.
Describe the IPQ8074 calibration fuses, including the speed bin and fusing
revision, and the APCS array power mux control. Describe the optional TCSR
register that reports the firmware-selected CPR mode.

Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 .../bindings/power/avs/qcom,cpr4.yaml         | 148 ++++++++++++++++++
 1 file changed, 148 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml

diff --git a/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml b/Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
new file mode 100644
index 000000000000..c29fa36755cc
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
+        interrupts = <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
+        clocks = <&xo>;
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

