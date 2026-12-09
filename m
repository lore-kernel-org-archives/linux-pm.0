Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796778966;
	b=4HiAPYWMFkwgRMdg/IIoXGVwez+hRaGsGoH8hqZZ6eiHnp/oPk9NlcqdfM1fwVCgm9qg
	 /0mNkpfuUlfjnMLcM31ie7cN4UDhQA6A/JgczU0x9Pk4Dbo7w1XhyID2XeaVbcgnSTcld
	 C0M8fzn35X8DX2iJA6HCVOinWK/D3wdTs2ggcBd9NuUY5CwyMlRkNlxKMPZGW/IdhC+CF
	 P3Wl05jy/M0A4GEm0NlUABF9swOl838g1/t+dDoH+BlGQkuAX8vvZ8szqrmH5rwuPZAqF
	 +xn6HRz2GzVOn6B7AJH9fIoUAEW1gdmBXaSiyIJG34Dpi5xZuSpvrc4VEd/b7PGET0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778966;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Zow0MY5iDIcGHy6zOSBJteNk7/NwF7UYdsnZN4HWCDg=;
	b=sqr7X1o8mkPgaCRbLcqkq+0GDs9iD7fEb4LIX2fwEAGVDDp2d4OAHC34W4Zny1jr2CRE
	 SJLFrmxs5S8by8VInYqLvu4ZWAyewCz05MZtuS9NotunGRXAmI6K/XZlY11EbOuh/vpWW
	 lNWEwBDU/A1bQeOK22QMoBvgc5vbb5xvg3jqFXSx0Bu+eUo4fwAeDR3eJM6ZLnyVr+XH4
	 u0TUezbe4jYZFmnmewZmJjY1N92v1+5KhT3wvg2GBO4YrRin5UUjz4AYaYlnwlc958LOb
	 WK8bDQoXUNldr73BQJ0q6jsVo+WVXCwy8D/upvsu91UfkaYcfAXhR4Q8/NCiM3U+U+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XTs/2Ldi";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD271606A320;
	Wed,  9 Dec 2026 01:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTs/2Ldi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796778966;
	b=cy6fuzDZHjCBYnsMtJxU7Hb5LFT8QWzeVK91csqfnAJaI3ZMutzNfkjZSslAYJh083vK
	 V298ki4k+e3yrsJdHxzW7PlukrrJSTsEXjf5FIrU7kay3pq7rmQfLrdwaP89FOqxiXtxJ
	 Tz5salwZ2bYVUNS2QNq3+e87Y1leo25fQgh3WWaeC5ZMejehBuQAb1fPUP4W9+COxT95G
	 BRU3Z6rXT84+zxPWJlgvK+TM6t0ILklS9sPigNM5nYf4OiB22ZaXer/51QUDgW+q9irnK
	 F4f+JclW7J7A6LZfNlPTo1e3vGjVv7buVcAEpTiaur+m29yMgr3vpW/XqCbIYVt/iCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796778966;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Zow0MY5iDIcGHy6zOSBJteNk7/NwF7UYdsnZN4HWCDg=;
	b=u9goEZrsw7XuHHaNeBNwn2YKzpv4cJDYHWwCEDCAf18l3vhsLjPA6kJQ8IHhe/Lu11sX
	 4wv5tFk+ymDUC0gWuz5St5JOB4zOphgWvXQOQeJuPAQM4lHUmxoipmCzGGaDcIteSJFrU
	 DjG2k5Vs6Zp5elw900Hadh6d2sjjY+TNRxu8GImv6Wt2FU0mdhCtFf58mncsooKT4BR12
	 2BbF09/xAHsiPojjLA8OaWsfq/GXi/afyepi1zJTmv/KLmV4uSsRoUlQ6NXgo8KwIopsA
	 hyxB5aLzx3SnhEdc5SqIqVKDz5byYn7lrsjVNOcRFDN/YprVgCFNF2v7zyYUelhzI7g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 542071F00A06;
	Wed,  9 Dec 2026 01:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778966;
	bh=Zow0MY5iDIcGHy6zOSBJteNk7/NwF7UYdsnZN4HWCDg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XTs/2LdiOZTu74+JQ91Heo99S1awgJAG/FlOE/yYkVft2+GKorP9AXlfOY/jvnlNE
	 PoETOUZw33yDz7VHXwRISkckUuSqRpyI9Uf2SbsYLIdHcwgDoxfddxmhNVEoGG3SM8
	 v9AqDC6VdnUbT5/44EKdrQLk7EupmxoeM2ZJpuciB7fwbpjTQTivzAcYipLhL72SKW
	 y0UlS2nPgciwJnnEY7BhZ4MVapYJgQthV3evgRLaPES+lcYQ/1KrZcDTgBi+SKX0bo
	 039IyXY0vD+2QuyuJ3fBXghnBwsfBx/Ah3rBQTTlTO1+wy1dzgNGn9jswNzNdihDUF
	 adM0juMX0381A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D6A7951678;
	Wed,  9 Dec 2026 01:16:03 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Wed, 09 Dec 2026 02:15:50 +0100
Subject: [PATCH 01/10] dt-bindings: power: supply: Add Qualcomm Gen3 fuel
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
Message-Id: <20261209-qcom-ported-fuel-gauge-v1-1-44e9c345ec53@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9621; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=asHq/QYQy/uODdR7/bYFC+6PifS8+Hx0c0LOvi8lijA=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGKvRsLWk/8enBMHRFpUSHrlEOFxCHSFO1Sgqz
 4zvzZ2D/oyJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxir0QAKCRBgAj/E00kg
 csVND/9m7oyIwRctxxfLI+XG5KIkK0B0xV+rVfh0xwottiJBEznCPGW0x+L1MgvDkB//PCSb31Y
 ler8ZqeUb+/HirYkEERgHLSSRyXAT/VoctN14Xu7mRtjZZ5Zp3A4K24LhcayvezpjQYOZ0M1ZIr
 UyB81uNqVd8vZIeTuNw+IGgM7EFIQy+oOYrAFbRBAL+2PjwytUYP2eb+qdt3V4Isx63FGw720lg
 zsj5q2H4xUjRoxHb4HvP3k1M0ZAYdpNerNPOx3yL9KV61h4Ihp9gI+EFVbPw9AHEwLLgrLNpQb9
 BVus76P6PbG1t3NvUkauYnnihrUxbtjb23eX7v/8lim8AgTU4TAyeR2ufHmkJ4+RgincFTj61Jd
 8NZTFjLDAAYv+voIleWM4C/jhQvJHUaxfSoUCQHMK2aBsRE9ADvT++n5rjMQTvlfg4JEZ2Mirg7
 0+5MzS0hy1ckeMz84TFQBo3M7Y5hLN5AQnqWMY1pyWmxo1LmUp3eW0nOWHQ6h07NqpMQvnSSGCF
 +pyXK6JdmYDIh3XhT563Pw+uBm+e5FiJVvG8hUNUeoWIH/roSjjJ94NoI7qwAN95lIiCnqczbwT
 dBu98TcWbWmdj1WemlRy5H2Di1r4DbMrTPLNSpFdFQFbQpTQRYiyPhp5+Jd6j5UtiNIiF9Mg0Mo
 eN/TAo5SRQvBrbg==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Add device-tree binding schema for the Qualcomm 3rd generation fuel gauge
hardware found in PMI8998 and PM660 SPMI PMICs.

Describe all three core SPMI peripherals (BATT_SOC, BATT_INFO, MEM_IF),
the three direct-mapped SRAM DMA partitions on PMI8998 (DMA0-DMA2), all
16 hardware interrupts, the RRADC IIO channels (batt-id, plus die-temp on
PM660 for TSMC oscillator calibration), and optional board-specific
thermistor coefficient and current-sensing source properties.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 .../bindings/power/supply/qcom,pmi8998-fg.yaml     | 219 +++++++++++++++++++++
 MAINTAINERS                                        |   7 +
 2 files changed, 226 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/supply/qcom,pmi8998-fg.yaml b/Documentation/devicetree/bindings/power/supply/qcom,pmi8998-fg.yaml
new file mode 100644
index 0000000000000..1e2f4562dd3e2
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/supply/qcom,pmi8998-fg.yaml
@@ -0,0 +1,219 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/power/supply/qcom,pmi8998-fg.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Gen3 SPMI PMIC Fuel Gauge
+
+maintainers:
+  - David Heidelberg <david@ixit.cz>
+
+description:
+  Qualcomm 3rd generation fuel gauge hardware found in PMI8998 and PM660
+  SPMI PMICs. It consists of battery state-of-charge (BATT_SOC), battery
+  information (BATT_INFO), and SRAM memory interface (MEM_IF) peripherals,
+  plus direct-mapped SRAM DMA partitions (DMA0-DMA2) on PMI8998.
+
+properties:
+  compatible:
+    enum:
+      - qcom,pmi8998-fg
+      - qcom,pm660-fg
+
+  reg:
+    minItems: 3
+    maxItems: 6
+
+  reg-names:
+    minItems: 3
+    maxItems: 6
+
+  interrupts:
+    items:
+      - description: State-of-charge algorithm cycle update
+      - description: First state-of-charge estimate ready
+      - description: Battery state-of-charge delta
+      - description: Monotonic state-of-charge delta
+      - description: Monotonic state-of-charge low threshold
+      - description: Monotonic state-of-charge empty threshold
+      - description: Monotonic state-of-charge high threshold
+      - description: Monotonic state-of-charge full threshold
+      - description: Predicted battery voltage delta
+      - description: Battery voltage low threshold
+      - description: Battery ESR delta
+      - description: Battery missing detection
+      - description: Battery temperature delta
+      - description: Interleaved memory access ready
+      - description: Memory interface exception
+      - description: Direct memory access grant
+
+  interrupt-names:
+    items:
+      - const: soc-update
+      - const: soc-ready
+      - const: bsoc-delta
+      - const: msoc-delta
+      - const: msoc-low
+      - const: msoc-empty
+      - const: msoc-high
+      - const: msoc-full
+      - const: vbatt-pred-delta
+      - const: vbatt-low
+      - const: esr-delta
+      - const: batt-missing
+      - const: batt-temp-delta
+      - const: ima-rdy
+      - const: mem-xcp
+      - const: dma-grant
+
+  io-channels:
+    minItems: 1
+    maxItems: 2
+
+  io-channel-names:
+    minItems: 1
+    maxItems: 2
+
+  qcom,battery-thermal-coefficients:
+    $ref: /schemas/types.yaml#/definitions/uint8-array
+    minItems: 3
+    maxItems: 3
+    description:
+      Three hardware coefficients (C1, C2, C3) characterizing the battery
+      pack NTC thermistor curve, programmed into BATT_INFO_THERM_C1..C3.
+      When omitted, the bootloader-configured values are preserved.
+
+  qcom,ibatt-sensing-source:
+    $ref: /schemas/types.yaml#/definitions/string
+    enum:
+      - batfet
+      - external-rsense
+      - batfet-smb
+    description:
+      Battery current sensing path configured in BATT_INFO_IBATT_SENSING_CFG:
+      "batfet" for single-charger BATFET sensing, "external-rsense" for an
+      external sense resistor, or "batfet-smb" for parallel SMB charger
+      sensing. When omitted, the bootloader-configured setting is preserved.
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - interrupt-names
+  - io-channels
+  - io-channel-names
+  - monitored-battery
+
+allOf:
+  - $ref: /schemas/power/supply/power-supply.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,pmi8998-fg
+    then:
+      properties:
+        reg:
+          items:
+            - description: FG_BATT_SOC peripheral base
+            - description: FG_BATT_INFO peripheral base
+            - description: FG_MEM_IF peripheral base
+            - description: FG_DMA0 SRAM system partition base
+            - description: FG_DMA1 SRAM battery profile partition base
+            - description: FG_DMA2 SRAM scratchpad partition base
+        reg-names:
+          items:
+            - const: batt-soc
+            - const: batt-info
+            - const: mem-if
+            - const: dma0
+            - const: dma1
+            - const: dma2
+        io-channels:
+          items:
+            - description: RRADC battery ID resistance channel
+        io-channel-names:
+          items:
+            - const: batt-id
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,pm660-fg
+    then:
+      properties:
+        reg:
+          items:
+            - description: FG_BATT_SOC peripheral base
+            - description: FG_BATT_INFO peripheral base
+            - description: FG_MEM_IF peripheral base
+        reg-names:
+          items:
+            - const: batt-soc
+            - const: batt-info
+            - const: mem-if
+        io-channels:
+          items:
+            - description: RRADC battery ID resistance channel
+            - description: RRADC PMIC die temperature channel for oscillator calibration
+        io-channel-names:
+          items:
+            - const: batt-id
+            - const: die-temp
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    battery: battery {
+        compatible = "simple-battery";
+        charge-full-design-microamp-hours = <4000000>;
+        voltage-min-design-microvolt = <3400000>;
+        voltage-max-design-microvolt = <4400000>;
+    };
+
+    pmic {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        fuel-gauge@4000 {
+            compatible = "qcom,pmi8998-fg";
+            reg = <0x4000>, <0x4100>, <0x4400>, <0x4800>, <0x4900>, <0x4a00>;
+            reg-names = "batt-soc", "batt-info", "mem-if", "dma0", "dma1", "dma2";
+
+            interrupts = <0x2 0x40 0x0 IRQ_TYPE_EDGE_BOTH>,
+                         <0x2 0x40 0x1 IRQ_TYPE_EDGE_BOTH>,
+                         <0x2 0x40 0x2 IRQ_TYPE_EDGE_RISING>,
+                         <0x2 0x40 0x3 IRQ_TYPE_EDGE_RISING>,
+                         <0x2 0x40 0x4 IRQ_TYPE_EDGE_BOTH>,
+                         <0x2 0x40 0x5 IRQ_TYPE_EDGE_RISING>,
+                         <0x2 0x40 0x6 IRQ_TYPE_EDGE_BOTH>,
+                         <0x2 0x40 0x7 IRQ_TYPE_EDGE_BOTH>,
+                         <0x2 0x41 0x0 IRQ_TYPE_EDGE_BOTH>,
+                         <0x2 0x41 0x1 IRQ_TYPE_EDGE_BOTH>,
+                         <0x2 0x41 0x2 IRQ_TYPE_EDGE_BOTH>,
+                         <0x2 0x41 0x3 IRQ_TYPE_EDGE_BOTH>,
+                         <0x2 0x41 0x6 IRQ_TYPE_EDGE_BOTH>,
+                         <0x2 0x44 0x0 IRQ_TYPE_EDGE_BOTH>,
+                         <0x2 0x44 0x1 IRQ_TYPE_EDGE_BOTH>,
+                         <0x2 0x44 0x2 IRQ_TYPE_EDGE_RISING>;
+            interrupt-names = "soc-update", "soc-ready", "bsoc-delta", "msoc-delta",
+                              "msoc-low", "msoc-empty", "msoc-high", "msoc-full",
+                              "vbatt-pred-delta", "vbatt-low", "esr-delta",
+                              "batt-missing", "batt-temp-delta",
+                              "ima-rdy", "mem-xcp", "dma-grant";
+
+            io-channels = <&pmi8998_rradc 0>;
+            io-channel-names = "batt-id";
+
+            monitored-battery = <&battery>;
+            power-supplies = <&pmi8998_charger>;
+
+            qcom,battery-thermal-coefficients = [9d 50 ff];
+            qcom,ibatt-sensing-source = "batfet";
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 4ce4a9725d01b..62ab4db33cbe7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23385,16 +23385,23 @@ M:	Srinivas Kandagatla <srini@kernel.org>
 R:	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
 L:	linux-arm-msm@vger.kernel.org
 L:	dri-devel@lists.freedesktop.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
 F:	drivers/misc/fastrpc.c
 F:	include/uapi/misc/fastrpc.h
 
+QUALCOMM GEN3 FUEL GAUGE DRIVER
+M:	David Heidelberg <david@ixit.cz>
+L:	linux-arm-msm@vger.kernel.org
+L:	linux-pm@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/power/supply/qcom,pmi8998-fg.yaml
+
 QUALCOMM HAMOA EMBEDDED CONTROLLER DRIVER
 M:	Anvesh Jain P <anvesh.p@oss.qualcomm.com>
 M:	Sibi Sankar <sibi.sankar@oss.qualcomm.com>
 L:	linux-arm-msm@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/embedded-controller/qcom,hamoa-crd-ec.yaml
 F:	drivers/platform/arm64/qcom-hamoa-ec.c
 

-- 
2.55.0


