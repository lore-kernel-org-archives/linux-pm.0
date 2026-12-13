Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150874;
	b=btxiJs4aomMbU2Z00Gia9JJSYgyLKWJigkOgwJX7zn07LCo3glzlkQ6ZMDBt17N2zkFY
	 /QNYRkxOtS8BrfG8BdNoxlVYwSLLbds8Bf6ltUoidQSF3cithekxIU9BTPdtbEs/2Kifp
	 by4Qwb5946EB1idsAIxNA9OnNnxSk960niOzHQPJ5swaetIZj9mtrzhig/ZZqTH+9Skeu
	 fwZf/FTA+cYRd95FFEQeJmhhgVxaaQMnYeHnM+Y3x/xpXYTeLmX+AkPoF0JinCNM+cz7f
	 S0UwyiN0N/eCuPYwzdaT9u1SWB1htocOGx64VsmVFrYEEoxSbLochmYnRaKLzQX/yRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150874;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tNLcWmIwX5ktMtbudti5kOJFu8bfHLf95xUFssAuTX8=;
	b=IMqHPgIlyOD4ojlj0vo++ZGj/u15xV+q4gaNCuUJ6lptAuX0Mro0ivyOM5AmkPAqlF0K
	 gkhWJqMZc+jEUfeHCQbP+QO4Qz3VTjZ0upw3qGEpCgzDy9MgxYaAbFppJ0dPP+TQPLV7z
	 fTUFsPUoQd3jM5rnjesgyzrsSqTJOef1+BWoP1bcb/qxWkzcVvK67WzPLycy3S0TTg9Ok
	 zOxuCPzFzbLZbHUrzAFEpMujnB8SeoRIXhcqBxoG0Dcf25fihmg4qkiFwg5MQZHzdQQK+
	 4L/IAcARaIVGtB3F27oVj2CHTlq9TFUtU1k2iUa+w0beX2wb9ZsMiFctTYFfHZ7FAhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SiJHvLvP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B0DB606A6BF;
	Sun, 13 Dec 2026 08:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SiJHvLvP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150874;
	b=h79pWH1uAlYq65hTZbDTf4LAPU3Uq02g2pIHAvPVDq14zOe350JQS9an5jRI7LQf5vgt
	 MNW+lRxpjTnJ+DeLrd2tcyKDJlIuf7MKkJAqpKDhmHSI4HzmKbJC/CPqFucVmiX4PPDUl
	 XUuHNbziFHu9N8pa4z2+qWbTsZJQwN5HP2tocGZCpZXNNDkCCP8t6wGE8gkJnzAtVlK3L
	 2G20blF16w1HJ8ay6A1SQzUK1HC9E8rQ7oaguVDBlJkbjdR1aXU+6iNYYXTJKCK4IRdrS
	 IGbVAG0BJOkyBI5VUkkq07neXU9AWEqdus178ot+Rfb1UM9jy8yF9x7HFtXT+NFRW7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150874;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tNLcWmIwX5ktMtbudti5kOJFu8bfHLf95xUFssAuTX8=;
	b=agFj6YDexP+zyIZAgsCqeqYvadc8XtH/B1bjeXnOPW1Aj3CM9qQmAw7anKBMj5g/L8w4
	 fr5uxeJPOjFPxGeTSvYELaQZIV6pQXIXVZbK+SZhSvaGvOlw/L6eBdv1PTCzZ/uNzwn8T
	 twbpp1PBoJVIpHoMeI8Uit1MxINvyTgy7pgXD2tbA5Fmxr1qQaW0uufXD5PWEaamUNN5e
	 84tDnICXlYphxqFdAgcpV8iEH3d+tQ1zsICSIO7WXTExpx3tN7PGYHPZ/KfhCMAB9fKym
	 Pjvirq9f3/GNwdU31mtKrSykZUoFMcCbK0Y6c9zpLMd50d1DfjZcw1TttXHwIBkyckg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D1D541F01566;
	Sun, 13 Dec 2026 08:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150874;
	bh=tNLcWmIwX5ktMtbudti5kOJFu8bfHLf95xUFssAuTX8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SiJHvLvPsl1AlvnWdQswdXj8mGOKZgTcC0nT76oELf/fkxXvtUXSWc8cF0u/3DBc6
	 2/rMQFNMqElWFDz626yphD1/RP6bwWpZqEIVh9AAxvINtM5TMWIel4XynxXFw+754y
	 DwG9i7NZNDOThy8GOXNQmQahwJ1msSLuqs/poKbUdJUsuLOZMpWzKfhpx5btpuBBzz
	 jLd6QVvLJfO419+m8JHUEN972LpxoHG/T9CAkX11LHm+/RlDXUffZRrI+LkXdXpImQ
	 bmM0wyhmUtWp41+Xs4k2aTGdxIw/oY/kLyTUXfdPTjSnZCRlBaiZUVEh+TcgT/wgl9
	 Sre23qjSgb3Uw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5D4E85335F;
	Sun, 13 Dec 2026 08:34:32 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:24 +0530
Subject: [PATCH 01/11] dt-bindings: power: supply: Add MediaTek MT6375
 charger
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
Message-Id: <20261213-aries-mt6375-v1-1-ec9d2d66f980@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150863; l=1795;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=ZRvLOM9kHPOVVeB+3mz1OqsAzz189axSfcRCA5LlsAw=;
 b=ropdtbpnv6G0E/NLt+bTIRplDxR8U+WnESP8eoBR9OtO/WFIUJcvz55nTWVfqESvg6H0rY9IR
 fpCiNyd46X5C1+CApbxfhNU+62Xwm7SZkx5LOGJjFekpV9ZNCkCtXUn
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the binding of the switching battery charger of the MediaTek MT6375
SubPMIC, which also provides the USB OTG VBUS boost.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../power/supply/mediatek,mt6375-charger.yaml      | 47 ++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/supply/mediatek,mt6375-charger.yaml b/Documentation/devicetree/bindings/power/supply/mediatek,mt6375-charger.yaml
new file mode 100644
index 000000000000..cd192c587efd
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/supply/mediatek,mt6375-charger.yaml
@@ -0,0 +1,47 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/power/supply/mediatek,mt6375-charger.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6375 battery charger
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  Switching battery charger of the MediaTek MT6375 SubPMIC, with a boost
+  supplying VBUS for USB OTG.
+
+allOf:
+  - $ref: power-supply.yaml#
+
+properties:
+  compatible:
+    const: mediatek,mt6375-charger
+
+  interrupts:
+    items:
+      - description: charger input power good
+      - description: charger input detached
+
+  interrupt-names:
+    items:
+      - const: pwr-rdy
+      - const: detach
+
+  monitored-battery: true
+
+  usb-otg-vbus-regulator:
+    type: object
+    description: OTG boost regulator supplying VBUS.
+    $ref: /schemas/regulator/regulator.yaml#
+    unevaluatedProperties: false
+
+required:
+  - compatible
+  - interrupts
+  - interrupt-names
+  - monitored-battery
+
+unevaluatedProperties: false

-- 
2.56.1


