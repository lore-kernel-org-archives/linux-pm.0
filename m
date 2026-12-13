Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150877;
	b=FAJyHy0h09nordDUL5+iO6C5z9RHvtIDSXOISQKcQQHFCJLITRlruEh+P51NxCroACyo
	 WyJQN6lVZzIZBGhANTOalOsiKBs0eGIl97fACIx+fpKxpGjhYV5i5i+jNsIEUd3GRsTwi
	 kFwIML9GZWFvXpbzAEoQy5s1qAAnNPl0wMqUPtuFbSCAK7jzdhEPhfFeNGADEylLU7EdL
	 oNyDRGq3Y0cSUy3Jji3UWHbyryWI7Eedr5vvVsUHz0tvfdjWIOxhxMqbXJEhsyLRKn2Er
	 XINSBF/JulwTBswpIwakw9zMgQjaJeo61n0civNatgCTX7NAj+yA/9m8AP5BIuCQMRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150877;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BvRJG6u7zvlUAjW4hf1kWCThpQn/CQnag6SvxjpmDLQ=;
	b=IL3UwF75HSIN6wMN4S+zIkdFIjmrvWpAKWxjYNK3uxKjbMNTKhWydQszGWErjUNCTGM/
	 7YjwNaO1VNEVoAD3qS3KiCOPbo9chfU3oSmmFOkTJpSqUuBkwqEol2ChBQ0cWnGBOHOUE
	 DLZr4TexWUoZ8P/0xF/eJcGGXPw5vIjkWGpvSdxh5y+QEOHVOKer5E1wMzTkbhFROMTuD
	 PEJajmnksUm2Rw/QyNRFOf1mjwzNgKsSDNwIdWTjRECiy5d8X7I6ELdNwvsuE8xrp+ao6
	 T7ZOENgjN5bLORc8rY3cJIemsFLq8AiFY9dNiDxLLZ1/myAyvgVVaEClPIDUfe6cHpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IC4g1gMd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA84A606B544;
	Sun, 13 Dec 2026 08:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IC4g1gMd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150876;
	b=VaM75vpAmWJkR3NDF+v/sZTlw1ke5r4AeP8aV7J9/+YD6yD64DdSzkRfnNSkyidH8/FZ
	 3gQVlW379fNlzkpmxCvaC0ngFRHpD5x4AdDj6WrmFrdWTi7V/OEWLXBPZdP1ozeDy6JAS
	 BParZNcTqJHMd2O1L/t9p+RuDesDJD4OjJxTHbWyVMkzeIsARy5puJbFK0THFubSA19+c
	 8mdq6Go+nWExPJ1zlmh972W803e4IpwEwzHxpSFVrh5OlJCbeJXDjbThDBcU8aSCFJ7zo
	 GuisDWy92sD9w3RSbN3dUfakM6VlGQ90qqaaEef1SbdejY/d6Pe26KC99gi2wXXjmaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150876;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BvRJG6u7zvlUAjW4hf1kWCThpQn/CQnag6SvxjpmDLQ=;
	b=qC3BX/fpWlxEjOOTgOkcAqz4si+pN+ZZ98XAZ2DPRaX5LVssZfs8ruH+D8HZ6By/imcY
	 hRmngij/9mPqT+4kp+uHHOmqfS0taua+hb3mOlqOMg2crwAVUpC1wA2YWpaIdKP0a7ZwJ
	 TSOFaYJz7YaxuooSpC8kd+D1ENzKhuBkF1pR5zZAPst7xiFce5N2e0SlToEpCpIqV3v2T
	 6QEFnUqgrUZJXuFIvxf1eEsATF4Z4tDRZlzdjBjHKBVHzFnU2szBqPbTpIUxLhcvyGjc7
	 cx8vh+3/GAdDZ7ifOrUL93bY1XFZeJkGHKZAcoB6yTELpHsdm0pTpPZwxPztZdfqoDw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 604221F00936;
	Sun, 13 Dec 2026 08:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150876;
	bh=BvRJG6u7zvlUAjW4hf1kWCThpQn/CQnag6SvxjpmDLQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IC4g1gMdjdegpodz4u4PBUX7o8oWm8bT9s/KN3Ge2yxkiE+mAgUmJngmg4lBu4vf3
	 a23dCzIGYXkYMKsYdAQLAVK33nLKzYNggJVUaVhy2V0/MCiqhzOmz3O8f2aCsbqzK4
	 mSBWhwKD1mS9jlZk7vqC0dD6CwBNUEAFVUZj0tI7X2k8TkFhLqLmm8JUds8/t4vU4T
	 d4SEyAIZfuCr47d3Ji8AJ97sZl7b3HjBfVLj767c8bwMtLj5HfueLxZIDyRT12NW0E
	 luBIKfDnEbtlJ+xZE60K7dqfhch4uoPHX4kB4BY19i+8ERRMf4CxuksUcSZ6vuUzlZ
	 hjMlmDg9Yn3yg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E11B653367;
	Sun, 13 Dec 2026 08:34:32 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:27 +0530
Subject: [PATCH 04/11] dt-bindings: mfd: Add MediaTek MT6375 SubPMIC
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
Message-Id: <20261213-aries-mt6375-v1-4-ec9d2d66f980@yahoo.com>
References: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
In-Reply-To: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Badhri Jagan Sridharan <badhri@google.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, 
 mfd@lists.linux.dev, linux-iio@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150863; l=6582;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=poAlIJlKmkfk5wP9xRYPpixpHjPpLj+5HiIdvnpktFc=;
 b=tS4/e2mnyZ2Dj0A+5d29L+0kp1ukgtxSuxI/WkKQ5MrU3HpyJtkjfvVUqk5WhnbE356ea4uyY
 cNhKKjnKDSqD2b7LpuOSziDL0ovv8FxJp76sa948G0wsR1ju9jNuwO0
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MediaTek MT6375 is an I2C power management IC for single cell
battery devices, with a battery charger, a fuel gauge, a USB Type-C port
controller and an ADC, found e.g. on the OnePlus Pad (MT6983).

Add its binding, with the ADC described inline as it has no properties
of its own, and the header with the ADC channel numbers.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../devicetree/bindings/mfd/mediatek,mt6375.yaml   | 152 +++++++++++++++++++++
 include/dt-bindings/iio/adc/mediatek,mt6375-adc.h  |  26 ++++
 2 files changed, 178 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/mediatek,mt6375.yaml b/Documentation/devicetree/bindings/mfd/mediatek,mt6375.yaml
new file mode 100644
index 000000000000..cdc0e4ed5a33
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/mediatek,mt6375.yaml
@@ -0,0 +1,152 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/mediatek,mt6375.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6375 SubPMIC
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  The MT6375 is an I2C power management IC for single cell battery devices,
+  with a switching battery charger and its USB OTG boost, a coulomb counter
+  fuel gauge, a USB Type-C and Power Delivery port controller with BC1.2
+  charger detection, and an ADC monitoring the system.
+
+properties:
+  compatible:
+    const: mediatek,mt6375
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  interrupt-controller: true
+
+  "#interrupt-cells":
+    const: 1
+
+  wakeup-source: true
+
+  adc:
+    type: object
+    additionalProperties: false
+    description:
+      ADC monitoring the battery, charger input, system and USB Type-C
+      voltages and currents, and the battery and die temperatures. The
+      channel numbers are in dt-bindings/iio/adc/mediatek,mt6375-adc.h.
+
+    properties:
+      compatible:
+        const: mediatek,mt6375-adc
+
+      "#io-channel-cells":
+        const: 1
+
+    required:
+      - compatible
+      - "#io-channel-cells"
+
+  charger:
+    type: object
+    $ref: /schemas/power/supply/mediatek,mt6375-charger.yaml#
+
+  gauge:
+    type: object
+    $ref: /schemas/power/supply/mediatek,mt6375-gauge.yaml#
+
+  tcpc:
+    type: object
+    $ref: /schemas/usb/mediatek,mt6375-tcpc.yaml#
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-controller
+  - "#interrupt-cells"
+  - adc
+  - charger
+  - gauge
+  - tcpc
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/iio/adc/mediatek,mt6375-adc.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/phy/phy.h>
+    #include <dt-bindings/usb/pd.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        pmic@34 {
+            compatible = "mediatek,mt6375";
+            reg = <0x34>;
+            interrupts-extended = <&pio 66 IRQ_TYPE_LEVEL_LOW>;
+            interrupt-controller;
+            #interrupt-cells = <1>;
+            wakeup-source;
+
+            mt6375_adc: adc {
+                compatible = "mediatek,mt6375-adc";
+                #io-channel-cells = <1>;
+            };
+
+            charger {
+                compatible = "mediatek,mt6375-charger";
+                interrupts = <0>, <1>;
+                interrupt-names = "pwr-rdy", "detach";
+                monitored-battery = <&battery>;
+
+                mt6375_otg_vbus: usb-otg-vbus-regulator {
+                    regulator-name = "usb-otg-vbus";
+                    regulator-min-microvolt = <5000000>;
+                    regulator-max-microvolt = <5000000>;
+                    regulator-min-microamp = <500000>;
+                    regulator-max-microamp = <500000>;
+                };
+            };
+
+            gauge {
+                compatible = "mediatek,mt6375-gauge";
+                io-channels = <&mt6375_adc MT6375_ADC_VBAT>,
+                              <&mt6375_adc MT6375_ADC_BATON>,
+                              <&mt6375_adc MT6375_ADC_BIF_VREF>;
+                io-channel-names = "vbat", "baton", "bif-vref";
+                monitored-battery = <&battery>;
+                shunt-resistor-micro-ohms = <2000>;
+                pullup-ohm = <12000>;
+                pulldown-ohm = <24000>;
+                mediatek,thermistor-resistance-table =
+                    <(-200) 68237>, <0 27219>, <250 10000>, <500 4161>;
+            };
+
+            tcpc {
+                compatible = "mediatek,mt6375-tcpc";
+                interrupts = <120>, <31>;
+                interrupt-names = "pd", "bc12-done";
+                otg-vbus-supply = <&mt6375_otg_vbus>;
+                phys = <&u2port0 PHY_TYPE_USB2>;
+                phy-names = "usb2";
+
+                connector {
+                    compatible = "usb-c-connector";
+                    label = "USB-C";
+                    data-role = "dual";
+                    power-role = "dual";
+                    try-power-role = "sink";
+                    source-pdos = <PDO_FIXED(5000, 500, PDO_FIXED_USB_COMM)>;
+                    sink-pdos = <PDO_FIXED(5000, 2000, PDO_FIXED_USB_COMM)>;
+                    op-sink-microwatt = <10000000>;
+                };
+            };
+        };
+    };
diff --git a/include/dt-bindings/iio/adc/mediatek,mt6375-adc.h b/include/dt-bindings/iio/adc/mediatek,mt6375-adc.h
new file mode 100644
index 000000000000..cffa485456be
--- /dev/null
+++ b/include/dt-bindings/iio/adc/mediatek,mt6375-adc.h
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+
+#ifndef _DT_BINDINGS_IIO_ADC_MEDIATEK_MT6375_ADC_H
+#define _DT_BINDINGS_IIO_ADC_MEDIATEK_MT6375_ADC_H
+
+#define MT6375_ADC_VBATMON	0
+#define MT6375_ADC_CHGVIN	1
+#define MT6375_ADC_USBDP	2
+#define MT6375_ADC_VSYS		3
+#define MT6375_ADC_VBAT		4
+#define MT6375_ADC_IBUS		5
+#define MT6375_ADC_IBAT		6
+#define MT6375_ADC_USBDM	7
+#define MT6375_ADC_TEMPJC	8
+#define MT6375_ADC_VREFTS	9
+#define MT6375_ADC_TS		10
+#define MT6375_ADC_PDVBUS	11
+#define MT6375_ADC_CC1		12
+#define MT6375_ADC_CC2		13
+#define MT6375_ADC_SBU1		14
+#define MT6375_ADC_SBU2		15
+#define MT6375_ADC_FGCIC1	16
+#define MT6375_ADC_BATON		17
+#define MT6375_ADC_BIF_VREF	18
+
+#endif

-- 
2.56.1


