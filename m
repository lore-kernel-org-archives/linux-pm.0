Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180657;
	b=bhruxMItwv6RdTULtksjamZ+1maPekFQH7ozST4N+GniusbC+sdUh5TI7ot6NMStcYE0
	 45lWkK5Dz0k3FDTFLp+Pt71jI66LAqqsSjThYN7yGOz3guH2CeZdtxvANWCY50FcBIynZ
	 mRrCcNDGrH11KGpsjX9d3euCl8arLXAtluysYRGi+OtfNxmvHlFLumN7zT0ryrFW7vjdj
	 XK+2BCMPiUWQyoQTcyvXxDLW2HgyGhw17EwUU9sJmNLxiiGgXQ6zcaSEkoZgw+CnAcK7B
	 z7u/7tu1iS37K80laeUUKZVJ2VEAGXGaesN4Y9rwvhhlpAekLZqQ62tfoHz/CsQ6XRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180657;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tNLcWmIwX5ktMtbudti5kOJFu8bfHLf95xUFssAuTX8=;
	b=SvxUDiLAS5NWrK3an2Dqg2TyBoMshACpysgpt4ERV98oADo39dpz6htoW956NAl8TiNt
	 szt1KjRvdkN9BB9tcBJgPwFN2EkSTVQArgDAVi2H0mzgep3RdV6ajF1WhUZqAqctL5iF/
	 UI7CaSrymi81i//9clLB+83joOO/r7jLEvFyCGSXl9fppXcAEkwPyFLrMxaMp60pppglN
	 3m7oOyyfZaNsa9sKMt5vpGV2giACEk1T0V1zHoUalfGob3IgjOpt3UQz2AWdCEJQxnG/4
	 BltcAyxlatt1EtxYAqHUqMIi+W/JFqPEgzQ05TNHbclfQHLeTCVCyyZpIB4jHR/7m3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dG8dUCNq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8B2606A33A;
	Sun, 13 Dec 2026 16:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dG8dUCNq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180657;
	b=z7BsQhgwybBptVSlpWwlj5MsJDzoF5nCbfUp+3OhEp1QlD59At4unlR7QT21l2eXzOsI
	 n9LwuCeNT0LSUytF8vXWW16cwAOQDcu4s8tq98d+wzL7YMb/mxt5BhJZzgBmi/5BUFXeD
	 UjQwgwQSBxnTcWhcpz45mj86NIExhAUAuUuESaWqcJTR6t/6SQlYZyYSCOv3om5QLw2Tm
	 XRGwzAH3xG+h9iy3cqbLCvQ86UKn+9NH+TZDpx8SllZZTCvLhDATGyBUZPl8Bs8s7wCrS
	 xUNlSAgYkUGXN/SGaHA3Fj8VCsRfNB6bX3HqEAjh/MlbOSCW3P/yy76018k4nTuCufg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180657;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tNLcWmIwX5ktMtbudti5kOJFu8bfHLf95xUFssAuTX8=;
	b=vqMKZPuc/OTrnZ5W+mSSiEZ9SovWm7xNraIXS3UaktbjlYHCxCvJw8RbOJv4fX6knBB0
	 5uP/aW/upgtd8Q0NqSwV9qH+YRmnAuMnoPam52zPQrByHBIr1fp3IPyGrXnbp8wCzrZO4
	 fxSbi7gOg8gCw7EFz5QWqqLbo5p8sTyw03Jtx5aZrpFCz9K9jRI9B23ia4rxggiRmNYB1
	 E7J7j+jMsOBdPCZxyxMHQcD/MNuSumWVyG/M51VI/z+OKKlvdskhRPngWn+fptkoynPkS
	 bxP3t2zzYQu48guO1ao2528utHI5YnwmuGDpbdIKc7RCBaKkwYqabKWexPWXW95ko4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8386A1F01565;
	Sun, 13 Dec 2026 16:50:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180657;
	bh=tNLcWmIwX5ktMtbudti5kOJFu8bfHLf95xUFssAuTX8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dG8dUCNqNIuYKItg0ocriSG8gUPtVfYMu9vXxtSPtX8SfKZ8gwl78/stMTACt0s3Y
	 JhpsBDeBS9rM6DkBdiWidlfXtTmQU/dTVbJLr5fxgn82XMyxGBep/S8FIw9LKEpBMi
	 dGcyh0k6Hz9ZEQwx9ODK8UHl4v0GTJOVKozQpJ2jZVTfk1lyxiTmwg5JyqkpCxcyR/
	 5VU0lUhIAQzGJ/2sIaPyv+nj3EfnHPbGBvThy/KrjRBnsHkn7dHi+FRHASDnpLoAiy
	 Pkb0txvIFHlSep5ibGUiQ4p1RetHBq3LB9Un97iykMpAmXIA+61aOVA5tli79LTEpk
	 S1pnt5myesvyg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 134DD535C5;
	Sun, 13 Dec 2026 16:50:55 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:52 +0530
Subject: [PATCH v2 01/12] dt-bindings: power: supply: Add MediaTek MT6375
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
Message-Id: <20261213-aries-mt6375-v2-1-622da5156ad6@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180652; l=1795;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=ZRvLOM9kHPOVVeB+3mz1OqsAzz189axSfcRCA5LlsAw=;
 b=01Ywyujv89RwJ4t/ggaCl/UWWGwL1aQuTNNQ9t1/nrRuuUhfIRyU4vKOeCOd3GAOIWhvGj1lF
 WL14IAcGW9sCqSTxjJbZ+CL+kktliT3pvA3SOg56f8ainOhROpU3SJb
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


