Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150874;
	b=nepz4i48EXp9khAB6j13XaqejmnbPlhW+gH8g+Dv5GbKR7KLso8uw++YFH7l06XB3RLO
	 JINOrAdKrPXU8T8dld88KA4o/mCFgYa50JJZ5kpnrvRyDJxY9Ob/XLJ4jdNNFyZSvo37h
	 0ZVIN8r2Aa8otY01IKFQ7L1IgEj5pT3+EsX8RIyhEctE2yh/O30O+dKexsq9zE6HBf4Hq
	 +r2kQyest3rVrL8yj6ByvmlUAyGnOIyR0OvWHNx/JNo+xceKWnhhHI60rAWmEZ2pwqb3W
	 taJ1zeJtT4KneXUrrSAqtaDEnTZE6SDZULIl1WPqoNrZmXRe6yKxYgIgX6GuuiGNtNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150874;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DaTw77QemRfQMHjlj8akydMgRw51/5LAYlj8OirzTqY=;
	b=Or5ft2eGZoNte/uJlbb/nE/fhkbJD2mB8yZqE7KdzVHLzoRU3NlUHAf2doJlSYjKtIhv
	 DvFS/Sn5x0jy462hY8QViLAizWEEqhJ81oAK9n7Rs0M/AbB4VWDDJSytglBGNj4x8GpqY
	 bCc22zOPiDbRZzrCOK9QqSh0fALNZpXB9p0bj0L5vqaQgYJZ/UFG4ZjDlGFNL7xrPFtab
	 cN5E1ym8++01rAd4dvksx4XKQxDTpEeN9wDLVxrunst3gDvKf4Ny9DP4v9JDtiyRQ/u+m
	 N7TDoxC0U6PeitzmfKwrZa9+Z6jP5tV+NNHpTzuoFUSUaU7gGe5T1gJtzuOX4DE0hRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmftOvIm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B09607851B;
	Sun, 13 Dec 2026 08:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmftOvIm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150874;
	b=0IC1ngLlN8Q3A7FpUPnIkGNsOU55TiSs12/mK2wL35tem4sef8hBe/9ed1cjc/m3a9VA
	 VcuLuiA1RG18DoFT0r1ZmYYWzPFi+O3hRUwPEfujUk6GJs4MfE9CO1Ypuv/hAcG6vG6Mb
	 E2yUT77PHz884nvOfkIGerUF6RzFwSsM5s0gn7SVk542OFgBURLiGJ3duBm7agg9P4HRj
	 8GAHeaRtzH7lInodKVubjgsctE8psXj3Pp0JpgNO1CDntnVwEtYtLOLn7xPZc4y+Hj0rR
	 vSQ5r/pluK7VaWLuW+N2Oqi1ILT3sLhy54OM2cYCL4BFamckWqq1gd6Y5FMMVcOtAfA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150874;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DaTw77QemRfQMHjlj8akydMgRw51/5LAYlj8OirzTqY=;
	b=F19kaS04hwX/N6JjsRbH2YAJa06dixi6QAGjGtYrMNyYFrqUgbZsj0kJUQWDj/LHl4yD
	 AW9lRH1EV9cm5g+iEzQfsFA12iTEexE2n3x6grTM4OBdT679G+TdUIK/HIQ4SfwNU+fx4
	 P6d7TTVbuD/X2uI4NupiigwAx/s2SMJuBtpkZjLws5JInwBcJyJeoYaDjXIE4+vpPEuaL
	 bRYsvf8wcIfZcq8xUkjt79rnNGuoRr/pKC8BwnvtVoFkWR+fPtQQKtVijVGMYBOOOT8e8
	 +LC+9dVu7w7XwWb/OMYrljBtsKGQjbqIlB9TR8zI+mv0+fY2H3+tWqP5l7bj8Py7UNA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 090131F01563;
	Sun, 13 Dec 2026 08:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150874;
	bh=DaTw77QemRfQMHjlj8akydMgRw51/5LAYlj8OirzTqY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lmftOvImBdhkLFBBPWrKcopyMSSGyFbp1Zz1/10FYyH3A4ATo+adClV8jai8aLd3h
	 F+DtIk5pRFGFiyi89eJ4T/EFOjklis5lx/tZp181pNGhRxs5/6oEQeZy5q0OOIIaTK
	 tioMd3T9podbCVAzp6DBukaNN3G2KN3IGyd2UCMB+yS5gPbz7tfiHEoVlOukRSlWG2
	 Vcga5uaRHa6Z5bOva8mzLAwEXXwx+t/p5gCr9rO5UlYHcHv8vqsbaZPBneWG3wvNVP
	 mFEbpYPCbKpHr0FBsWPCUObVyf2Htm8ro3KRik0hOUMI9YuyIshfLI6S2kwVziUxNh
	 vhKgYF2sFeWsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 894E35335B;
	Sun, 13 Dec 2026 08:34:32 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:25 +0530
Subject: [PATCH 02/11] dt-bindings: power: supply: Add MediaTek MT6375 fuel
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
Message-Id: <20261213-aries-mt6375-v1-2-ec9d2d66f980@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150863; l=3681;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=p2CNoXgIDnMB/O8BZ+yNvcz1TQjhTDGyMFtnx8DlT2U=;
 b=DlluXeFMcpXACMsANoZLmat9KBldsCbkkrKdV8oc8f0obzlsie3chulqWI+k99KK0A+Zo3CTL
 vQ+bd1uLwAwC97kgQSKf/CLlZOzXri5HG9mibKqLjb+huORrXtpZgxZ
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the binding of the fuel gauge of the MediaTek MT6375 SubPMIC.

It counts the battery charge through a shunt resistor, and reads the
battery voltage and NTC thermistor with the MT6375 ADC. Boards can
calibrate the current measurement, and describe the NTC with its bias
resistors and its resistance curve, as the vendor does.

The state of charge can be kept in an NVMEM cell across reboots, as the
gauge only knows the charge that flowed since it was last cleared.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../power/supply/mediatek,mt6375-gauge.yaml        | 93 ++++++++++++++++++++++
 1 file changed, 93 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/supply/mediatek,mt6375-gauge.yaml b/Documentation/devicetree/bindings/power/supply/mediatek,mt6375-gauge.yaml
new file mode 100644
index 000000000000..8e854c116d9a
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/supply/mediatek,mt6375-gauge.yaml
@@ -0,0 +1,93 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/power/supply/mediatek,mt6375-gauge.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6375 fuel gauge
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  Coulomb counter fuel gauge of the MediaTek MT6375 SubPMIC. It measures
+  the battery current through a shunt resistor, and the battery voltage and
+  NTC thermistor with the MT6375 ADC.
+
+allOf:
+  - $ref: power-supply.yaml#
+
+properties:
+  compatible:
+    const: mediatek,mt6375-gauge
+
+  io-channels:
+    items:
+      - description: battery voltage
+      - description: battery NTC thermistor voltage
+      - description: reference voltage of the battery NTC thermistor
+
+  io-channel-names:
+    items:
+      - const: vbat
+      - const: baton
+      - const: bif-vref
+
+  monitored-battery: true
+
+  shunt-resistor-micro-ohms:
+    description: Resistance of the battery current sense resistor.
+
+  mediatek,current-calibration-permille:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description:
+      Board specific scaling of the measured battery current, in units of
+      1/1000.
+    minimum: 500
+    maximum: 1500
+    default: 1000
+
+  pullup-ohm:
+    description: Pull-up resistor from the reference voltage to the NTC.
+
+  pulldown-ohm:
+    description: Resistor in parallel with the NTC.
+
+  mediatek,thermistor-ground-micro-ohms:
+    description:
+      Resistance of the ground return between the NTC and the gauge, which
+      the gauge subtracts from the measured NTC resistance.
+
+  mediatek,thermistor-resistance-table:
+    $ref: /schemas/types.yaml#/definitions/int32-matrix
+    description:
+      Battery NTC resistance curve, as pairs of a temperature in 1/10 degree
+      Celsius and the NTC resistance in ohms at that temperature, in
+      ascending order of temperature.
+    minItems: 2
+    items:
+      items:
+        - description: temperature in 1/10 degree Celsius
+        - description: resistance in ohms
+          minimum: 1
+
+  nvmem-cells:
+    maxItems: 1
+    description:
+      Battery state of charge in percent, kept across reboots in memory that
+      survives them.
+
+  nvmem-cell-names:
+    const: state-of-charge
+
+required:
+  - compatible
+  - io-channels
+  - io-channel-names
+  - monitored-battery
+  - shunt-resistor-micro-ohms
+
+dependentRequired:
+  mediatek,thermistor-resistance-table: [ pullup-ohm ]
+
+unevaluatedProperties: false

-- 
2.56.1


