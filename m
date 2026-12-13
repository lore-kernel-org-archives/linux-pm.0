Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150876;
	b=uj75f3cA0i5ej4n/qWr1DJUlmD7JQBSXo7KmiuIMgkKIQ+Gv5gbx/WiujzYEm0ac9afv
	 uhduUXQRF9gn2PmkpWucpYiZxXw13n1/TsnV8NBJgEQWoRKM0zYLtqm8k15sXjEx4qgZP
	 CE+MtsklEo9DWspTW0apdZFUwPaK+VXvKziQnUoN9A1pj1tX2hXEYDXhVdhOOqaoUA3pd
	 gJWhnDBt8Aq94TkZBmpx+b1Z+Dt0nSNBGMAdtfDRByVgZ+gpcwLJSMiy7hFfvvQI09DDO
	 HsXX0YKtiEvlQc+uc2rfDVQXHvTCkSJbzetZbLBcPc4LaojphTft2ETMrzQM6SS7/Fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150876;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bjBJFlE3Lno7KGKOQtqTpBISXnGoBCpYBO9/TbQX3zI=;
	b=KzA6IHBhzJ05FO5uK9J076op2BjYHf5g6Ds+6CuIl3cUinAw3lWElnbz7vWw0BsXig7n
	 yzEp/os0qLtYNgqCTIj0IR5stDfl2qoJHiaytVMnD9yi804GCdfYJlXTIMkd0+z4IDWth
	 lzVLvomc+OFoKZ6y8K/CU6RYI9tSwikb/c4HgDKgfAPbSwIOiBdcVVS7cvTuDE2G/OGBv
	 0QmXAtB6wGL6mObYtWUoUaazZhstLyc3lYjpIVn4ElSFG6Z0vmDwS9IYnKcLkb6kXJLJt
	 0lj+OR4Tm6HXRxxtblWddM4D6MhlJEk8cKqr4aMIGJAnjG2L4Sy7nRtguQrqni54OEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvaHVZ8n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BED7606B542;
	Sun, 13 Dec 2026 08:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvaHVZ8n
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150875;
	b=DmcjXcIF71tajPutlcC9zpwOgMTQjfo2hC/HmixbiEc0PlUqHb+0iZzIYiko36Vv1T8x
	 3ZhEY6exOhhuRAJWYoBLIP2ZEkKvDsazy/u33GkWOqP4FsA16SM+pi/vS6X4rGJZTsyu2
	 jFcKcixT81sTYYvgwuto27FgS007NHfQ/Df+IKLJMLlkh6NJkC8/9XiBgQynqSr86MDV7
	 005OK7N32qwns/j8MOkoM7q05x+EDald/lkcG9V7uqx/vbwkztdguiiFl5kdlTC8nc+KC
	 nm7KogGObLjAYz7GDN1KOdBs+EEi8+a0Lo6j7gsJRBI2ov3ix6Qq8a+PFSm9tEOwPFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150875;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bjBJFlE3Lno7KGKOQtqTpBISXnGoBCpYBO9/TbQX3zI=;
	b=gAO4Y2WjsPZileKEdNn12TbLBq/Sxsu0EITQTlUwCgu0Fq+gjRXHOhtPwN6WMWnNtTds
	 67+EbWVvQWDEpCQL50j3UDgIWqqqHvVla2DQzf0uM9FZqi6qPXZ2hHEftp2cBTlzdTU+s
	 FNXaVbX07ZPTX0QzyvNE5pzwXfIZju6JiMCBf3exPP7B41ysWlnLZ2s4XB6Rm3/sV/OI4
	 WkHg1zy++PuyMjWhu8T6jWFT8mzxNweLwF0OYL/oKiXUGUZKo0eR2eGrp7URHZI6JaNB0
	 DSHdpLAiG8ymLx0Hnq2PkZUx5auseMAHtwJf/W93bTMo70cIYjLdSDU0r9wjhakXEJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 34D7D1F01565;
	Sun, 13 Dec 2026 08:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150875;
	bh=bjBJFlE3Lno7KGKOQtqTpBISXnGoBCpYBO9/TbQX3zI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KvaHVZ8ndq7eyo32I9X2LZXgVA8Lq0rNjdY8WKmqPF/l1PIcUufNHn3zmHq8jIVpn
	 dS7w+GImDvaij3NA1MuoW+VUv5wAJODg/W1qbH2QqVruaSbGgWG1sj83UFxbphHiom
	 ZdjqCFspYVGRYUObmoUlnzRU8cqjDq7mqz8pBdXRStmnECM0BWfvAeGGxY8kSiDXKO
	 MuS3YrPjnHPfBs7OxzlgnZ5WsRKzG8n9asSd96QIONeUNZEWyjOT0Mbl4WjrQPo92v
	 sj/fS8GpR/BxyKj/Ye6ntY1lLfcGBYVF8xUeYr5GlnsOWouxYzdvJEfYM6L+Plw+Kf
	 SnjdE499bq1bg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B4C4553363;
	Sun, 13 Dec 2026 08:34:32 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:26 +0530
Subject: [PATCH 03/11] dt-bindings: usb: Add MediaTek MT6375 Type-C port
 controller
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
Message-Id: <20261213-aries-mt6375-v1-3-ec9d2d66f980@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150863; l=2175;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=HoSHO6fRdB0dVZ5wnTjHr7dT+Y46UFcfw8Rgd++3NkE=;
 b=FHYq+FzdiwFljFnTISs4ApwraGd8QfKiCoIblhAY9TpACYcjvD78YOSVxQ0gDsVx7sJuS2LS/
 aO009rfAqdwCF+Jcl5s5AsE9Md2nDLdSR47vqPiVrZs5KiimEcasvyT
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the binding of the USB Type-C and Power Delivery port controller of
the MediaTek MT6375 SubPMIC.

Its BC1.2 charger detector shares the USB2 data lines with the USB PHY,
which has to hand them over during the detection, so the PHY is
referenced from the port controller.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/usb/mediatek,mt6375-tcpc.yaml         | 58 ++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/mediatek,mt6375-tcpc.yaml b/Documentation/devicetree/bindings/usb/mediatek,mt6375-tcpc.yaml
new file mode 100644
index 000000000000..187f8c13874c
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/mediatek,mt6375-tcpc.yaml
@@ -0,0 +1,58 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/mediatek,mt6375-tcpc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6375 USB Type-C port controller
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  TCPCI compliant USB Type-C and Power Delivery port controller of the
+  MediaTek MT6375 SubPMIC, with a BC1.2 charger detector on the USB2 data
+  lines.
+
+properties:
+  compatible:
+    const: mediatek,mt6375-tcpc
+
+  interrupts:
+    minItems: 1
+    items:
+      - description: Type-C and Power Delivery events
+      - description: BC1.2 charger detection done
+
+  interrupt-names:
+    minItems: 1
+    items:
+      - const: pd
+      - const: bc12-done
+
+  otg-vbus-supply:
+    description: Regulator sourcing VBUS when the port is a source.
+
+  phys:
+    maxItems: 1
+    description:
+      USB2 PHY, which hands the data lines over to the BC1.2 detector
+      during charger detection.
+
+  phy-names:
+    const: usb2
+
+  connector:
+    type: object
+    $ref: /schemas/connector/usb-connector.yaml#
+    unevaluatedProperties: false
+
+dependentRequired:
+  phys: [ phy-names ]
+
+required:
+  - compatible
+  - interrupts
+  - connector
+
+additionalProperties: false

-- 
2.56.1


