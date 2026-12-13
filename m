Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180661;
	b=wSQ5xCrpLmGbmjjE3yywyV+IWZTEFep4b3D7CYdQuJJhTvCa1EXzjZt/ZYUfJ907vjBw
	 xsQ/X7e16lxFPtM10U1a1e/qKHtJWgrhMAGzpm14P0uksnL5l7yastZlozzI0gkcmKZ1q
	 QiuehoncIj6c4yJEZdXht2jNckfteFrifDCXBF1mnNeDpX+hwO3aYWm7SGyK+VatiArgB
	 mF+U04tMsYH92z/G0omVtv51Ve08BY8HWWSL757KpPqkUti4oASh4G0IwXxNJ9s9u4bas
	 9wayxeqqjVkzV08tI/34ZY04dT/e+XGtlmAIyUDm2Tuv6i19YXrI38LvCaMEWuoAGnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180661;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I43ihZVyM6M+2Hptr0teehfILDspE9LzU2zb+9LjLcw=;
	b=Kwb8mKfcFchIDx9CnYy4Q9EtqLdCwEY/yE0twpeETMEvQ4GROSddO7zgEWLZCl/16Hyk
	 RS8Sw3sOGQaZld5t3eFAXCY3FWRT3ne5Kfnd6QcfzZSzbZmvAG8EvEaQ4X+KvMAy0mkR+
	 Pn4hXe6IGh6fBkHdQk4Xgg0svIcPhWbGHClgOCdJ66cc2kS7mqJ7xnN6fEHUbH2IT/Ou8
	 ESBdB1eWEsu4LItptt1a1CblQj1gJ5cBD9o7pSh9ZwniZswdj2AP6NUR2w25bCG2xGe+x
	 FH0subdTfyOYkTya+C/y4LzKkWwYArScqanG8LUvNTUXjqJb4jBd8V2ICaP4MrXKmyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k+L6cc/+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 732B160A2609;
	Sun, 13 Dec 2026 16:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+L6cc/+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180661;
	b=aGuQDQKg6Xt9Cyj5orWk6UICMwZnBO1lFm+AqTiWfcOETFvDiJ/O2wZaLyqa+ibhdWi3
	 fKeBo+WkG0X2mtu0jevtV4Lx2ejtgOFqlzg3DhtF1i1dg0rTSm+RHuaYEYMAsNTqZ2DQD
	 SXiN5/H0xiMRGHqMXDVJhupEmh6bHw4C6yr0Qn51v0QDfwmr/5iHxeQY0wAHKTx1lbGxE
	 C0EYyQn+cR//B7UbJgWjAA9pSjTzUjVAS88WF87A/j5mGxAVgo2s/8vDddMt6N7d3ZYpS
	 TzkX4QxkdMGPnWufC8vBUe7eVB01hklPs130cXorIThgGDgOO3tAr1r+SFW5Dgrw/Ow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180661;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I43ihZVyM6M+2Hptr0teehfILDspE9LzU2zb+9LjLcw=;
	b=2V8JK7s9bVP7M4SJl527JbdUPBBZJWH2i19cMvsyD9R8ysIMipbceAZijSORdHf6EBaf
	 YAcPTANfFFHD3NnFCOWcrE5y8YlJuZEEhG/scTsUF1Nk21GoVl7o0g96Cc//IFdNg4Rzg
	 xNFHHBKNzDfp/fqflb6hObpefNjEJkqRcK4nG9xVhpbuOimKVTVNYdoPLOnYp3SA/VFmr
	 1C74NO6GWoLdN+bn5GWJtZhGy8sp7rVka5RSgnIesEMtXKvCcxfXIItRwZwceOonzJq9f
	 K/80CsMKwD29c2dDd3N4wqbI0FW/JL3qf6FZnNWABKoTDsS3J35flDDrPXclnxMA8Og==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BD7821F0157D;
	Sun, 13 Dec 2026 16:50:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180661;
	bh=I43ihZVyM6M+2Hptr0teehfILDspE9LzU2zb+9LjLcw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=k+L6cc/+8m0NgOuw/ogP4EXUKhbatwNEIX72MhCnzeAyiEreP0C5UtSBbOWfNfkS9
	 /as/czbqUutahdRTPOI9Pp1wAO9CILjN33uQSH0ja5WcFN6Y86ddHzXESilsEFkmkg
	 bayX2VC4KaEIW8hOymTyHPEtI3CK9cdMT/LxR6DRc9pbBZArFuktrCEemfRnU+gdAS
	 j2KzeQi+TA9wOyT0CQcKSkYS1MDDL/2HrKUsxZRpJmA3P388BzvGvEbgh7b4fp/ZCG
	 7ZLjvfb0e1d0GVksDQxAj1sSRvi8rJlFasQe7IVU8mR/tWMDXaseeU42MbLKxn1c/K
	 oOferTQfxpUXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C4E0535C1;
	Sun, 13 Dec 2026 16:50:55 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:53 +0530
Subject: [PATCH v2 02/12] dt-bindings: power: supply: Add MediaTek MT6375
 fuel gauge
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
Message-Id: <20261213-aries-mt6375-v2-2-622da5156ad6@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180652; l=4154;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=up5BJvftLAm5nRIdlRQc3eZK0VdggovVyms096Ko2y8=;
 b=RpzJp1kXJbcOF00WRL70uVFd6ENRHZuOfaznw9eA0a71ZcaVXT3gTf8xP4Y1FcjsYZ1Zi66ar
 P2UEXlQZyRiBGkuTtEMpUq9busl1UB5lTa7z+kR0bvcUFt0gtL1RBmQ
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
 .../power/supply/mediatek,mt6375-gauge.yaml        | 106 +++++++++++++++++++++
 1 file changed, 106 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/supply/mediatek,mt6375-gauge.yaml b/Documentation/devicetree/bindings/power/supply/mediatek,mt6375-gauge.yaml
new file mode 100644
index 000000000000..b7f2f1adea7a
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/supply/mediatek,mt6375-gauge.yaml
@@ -0,0 +1,106 @@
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
+    description:
+      Resistance of the battery current sense resistor, when it differs from
+      the one the bootloader set the gauge gain for.
+    maximum: 100000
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
+  nvmem-cells:
+    maxItems: 1
+    description:
+      Battery state of charge in percent, kept across reboots in memory that
+      survives them.
+
+  nvmem-cell-names:
+    const: state-of-charge
+
+  mediatek,thermistor-pullup-ohms:
+    description: Pull-up resistor from the reference voltage to the NTC.
+    minimum: 1
+
+  mediatek,thermistor-parallel-ohms:
+    description: Resistor in parallel with the NTC.
+    minimum: 1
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
+required:
+  - compatible
+  - io-channels
+  - io-channel-names
+  - monitored-battery
+
+dependentRequired:
+  nvmem-cells:
+    - nvmem-cell-names
+  mediatek,thermistor-resistance-table:
+    - mediatek,thermistor-pullup-ohms
+  mediatek,thermistor-pullup-ohms:
+    - mediatek,thermistor-resistance-table
+  mediatek,thermistor-parallel-ohms:
+    - mediatek,thermistor-resistance-table
+  mediatek,thermistor-ground-micro-ohms:
+    - mediatek,thermistor-resistance-table
+
+unevaluatedProperties: false

-- 
2.56.1


