Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180661;
	b=3Hayi6dzhaBNQnGkf0wIW3UrY/8Gz0/546TmCPU686afMviv8fZA+a2esrY+wRdGwtMT
	 LLxIivGHZLCSHT3wXMl6bVRX14iC28BecJ8QmVkkoNQF7xZZ+8dF0F8KwgpgLVZGDdx5v
	 WeimSe9lK6TLA6COadaTeIPIPLHn9c5K+quPciQVQGCz13/WqTzF0LXsNjkqiRfHUb9R8
	 8/0rg6hQO28EpsoG7CcTea7PrFofuWyYwcYFp6DJFmkqmpSNLvefElU1VPDV6dJa/uNWT
	 RXbx5o0mnqQ5fWeLSk/n0mCn+s3I8ocwEqYEhlOB2PdK2+nHLA7HnAwHuhC1qGQm6vA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180661;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zGjNZFhodHqYgz/iFO065gmk2vCA8cCXUu0FnA3uTAU=;
	b=1bsk4+T4auQGvk3YlKxNnGHQEUwcP62F08980Kh0PxYdNPhEijoKaR0gik9i8A/er0MD
	 GMgsgJ0m/msGPYNLbX7EvJt6naChizCxgmPiV+GCIvCLhrLv2OHrVzhnNQK+inuWjSMj0
	 QzVDhojELS0/K9nyrIFmoQL0U927m1WWPh5v5JnBRmaxFmYBi4x9xqANEXTO5lqLqrMWG
	 tplrkaH4zXUNYgTuPSKFMtSxMRulun6ZxTtCFl7ZRSDVPqlm6lPOwiucfdzJKE4exo6/i
	 n35Cqm8CrRJERCtqV+RI2BEbiCYj+tEXCo0lYP5tEMC3oDTBwu+YG81wLNgEG7OANjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAjgQugW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E128606AB3F;
	Sun, 13 Dec 2026 16:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAjgQugW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180660;
	b=021iAhqtOwTbJ/NYlHRfgMIF6DeUaHUhoDkrPQ+o5/dkXOfwUSIP7FIRhiFWCGNLgLev
	 1eo4dXYo5Xp4gKQpemoUvAE31siTTW7hYIOJG6No7QkjrQMHaclFhYM9kt57vcSrXd1Pj
	 ZAnqQVtWJfFNkfo8ZVivX2kEGNVQgd9iyM93f3Bm8ox88dV6ogD70jK5CMKFJ3yB/4YIH
	 RfkKVK5PrqEszMaVCXnnjiHMTmg4m1rTRx98fuv91OpuHIzJi0hkzJOT8TgaAmZd6vmBk
	 y/I9b22A1/+MH0S5CEfj6fcc7I16eHRdiASDqX+ME5Bbc+bxFqRFzlGv3sTGjoo2OQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180660;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zGjNZFhodHqYgz/iFO065gmk2vCA8cCXUu0FnA3uTAU=;
	b=IIwkRdCcUOtaaDLytGQJ3SfkcF/rxm5A98PqUEv7d1QKVD2d+lihhxYSZ/3SaIo7gDLy
	 1aDWkN6g3z5UkcO3a8ih1Sy1hmKSjMRUxsAseAKIwmDte9r9ybztzU/UrzE9vtknokCfb
	 q/nwSpUYMbx7KAfQdNbSN7PhF5Re/IxMASiOkBHxrt3lLYHBkHzoQPIkkA5vxWMyZ4i4K
	 w8QQtcKXYSDXaedIwDLKg2ulHeR8Ud4Md/cKp/k0FL++gUG9DKUQj/n8oadPNb5/kzW24
	 rzDbke0smG3OkDPFMFgwouGN5dKAZpG/SJBLCU/OJmmLm/k0C7hUSINlllwXkVuDY0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2F8541F0156F;
	Sun, 13 Dec 2026 16:50:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180660;
	bh=zGjNZFhodHqYgz/iFO065gmk2vCA8cCXUu0FnA3uTAU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SAjgQugWUEY9q++HQNrCQjWmkkKs84fCs0rObVL3iCnskY234v4uXMQh4erjtzuJP
	 cysy8FON8n0f64d050CS2uZuudJgxWMNt4Kkew3UUm5Book4TNbYTtVTnor1CrOeQh
	 CA0mwGynK9so3Ig7C8M1tCesSqGhnHIk0LROO00kJ6GZtVdfD2mUOq5+O3zkoyJXl0
	 +/ZQwxOiPGFaX1bx7jQ/WimjZMQF2cmPIuK2/wNgDkUN4mcQMm40Ry7gPMCB9xH+TE
	 pEGjPKli5+yCMmEk0YgKjHRtFV9SF4tNKxRHG+mOJUc4xNHKKvmj6mAi8ePgAFD0t3
	 Quh/cLj4mTO7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B3FFA535D3;
	Sun, 13 Dec 2026 16:50:55 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:55 +0530
Subject: [PATCH v2 04/12] dt-bindings: mfd: Add MediaTek MT6375 SubPMIC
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
Message-Id: <20261213-aries-mt6375-v2-4-622da5156ad6@yahoo.com>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
In-Reply-To: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180652; l=6546;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=zbmYLrpLocy9NJEVVa7olK1IT8MWhC71QiKqfBxidr4=;
 b=lmSJL/uW9dQH7lTatZBKtRL5szoB34hnbi7mu7lnKXbGo+QFFwr2/y+6GRGQ1IoVGy4K0OEqM
 pcpq82IAtb1CeWqCMNwz7FeXWgH9oNY+LFF9nNwrPzz4a/RMuAwYpSv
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
 .../devicetree/bindings/mfd/mediatek,mt6375.yaml   | 148 +++++++++++++++++++++
 include/dt-bindings/iio/adc/mediatek,mt6375-adc.h  |  25 ++++
 2 files changed, 173 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/mediatek,mt6375.yaml b/Documentation/devicetree/bindings/mfd/mediatek,mt6375.yaml
new file mode 100644
index 000000000000..fe35df90ac02
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/mediatek,mt6375.yaml
@@ -0,0 +1,148 @@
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
+                mediatek,thermistor-pullup-ohms = <12000>;
+                mediatek,thermistor-parallel-ohms = <24000>;
+                mediatek,thermistor-resistance-table =
+                    <(-200) 68237>, <0 27219>, <250 10000>, <500 4161>;
+            };
+
+            tcpc {
+                compatible = "mediatek,mt6375-tcpc";
+                interrupts = <120>, <31>;
+                interrupt-names = "pd", "bc12-done";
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
+                    vbus-supply = <&mt6375_otg_vbus>;
+                };
+            };
+        };
+    };
diff --git a/include/dt-bindings/iio/adc/mediatek,mt6375-adc.h b/include/dt-bindings/iio/adc/mediatek,mt6375-adc.h
new file mode 100644
index 000000000000..47c4690558d2
--- /dev/null
+++ b/include/dt-bindings/iio/adc/mediatek,mt6375-adc.h
@@ -0,0 +1,25 @@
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
+#define MT6375_ADC_BATON		17
+#define MT6375_ADC_BIF_VREF	18
+
+#endif

-- 
2.56.1


