Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798094421;
	b=4aoveqWV6h8gyMYpsn+5oxBuW1RwwL03sJ/L9GPwaKgvtG4EVEd6cyblGWkW6Xk+BjV9
	 ysKt84lNUI0yyLTKZRbTEO3vtdT8jpbSCZsyB9s42smQelJxkwyE8psA7GBR/vsGFp5Q1
	 BFuX3rIZvXK9Bs6W1kdVws417JFKJAXdYofJPeUVVx8DRaktZl/fkjdxx4/jo40Pk6whJ
	 MnpA8+OL33lOkPrN4YXNVK8u97Qb1QsLX0WO0eofbnZU1ABpXhwjcvgWEWuxautwD2wx6
	 mZj2OaMdSbG0JkfvaDSkIwbr7yaVsyoP3LCHa6nbRh6CVB4GSqtyZwlWcIrkezBHLfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094421;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UYZ7DWG22uSvUZD4soQau+tkHy5WI2TDITSnCiI+jCo=;
	b=k9zDt2OmsY7EByE3DZAxbrCjT236Hqi7IAwh73K3hRXGij9bAP85zWb0WNBKta3NceXm
	 CArRRqBvz8zXUQxwN6gOkb0WUB4t703q6CjWosaBLtnBmpoU6Vs35PlswXARJjS0xDSIc
	 UpICdj0Ujn0KijPdHalmZB2WhlSPH6zQRnK6EsbdPjaZ/A1gNXPe3Lqzx24LX59OEuWFm
	 osXDPe7/2MwEeAph+khBvlUsgmIB6tVTeGH+G/BVHNW/OYq2AJ4JoYFZyzdnJsOD2VE21
	 8ljeItebloaPOxH369w+/y/OToOP5KTWKtogJMgpKLcR/Edz6fjyhcGKFtyZvtTYFIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbuuhbFp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0765C606A31A;
	Thu, 24 Dec 2026 06:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbuuhbFp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798094420;
	b=KOlpXVZ113fL7y24A6Ts1virUOAonrhmgiXVbADUspPp9hDkLNnOxqc61SNmQgAbGzuc
	 TcqyCKmXYXcLh5nKVbBMXluZFk357bS9NX5CXtFCJ0DTOqs2rQIMbSwoVNjkVkThmgnj/
	 FyUnXRqJ6+uqKa6tLHjq76OqZ1n2Y0xeVjdci1Rm3DsFHDSQczGSBut9fztUZm82svQwf
	 cI1u1w0fnNl12XGntC2zqt9SMXwB+xNtUCZXAw/Q1FW+PCsf4c88MDNrmHFpPIdB1DqyM
	 0IjLQbDw8/pBjEJeSYmIjRZxEzgd16+4R+BxwaUG4PavfWqW5TU6y0C1ajMAlwuq18w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798094420;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UYZ7DWG22uSvUZD4soQau+tkHy5WI2TDITSnCiI+jCo=;
	b=N//88R0Bg4Qbp9KuDCJqbusdseox8XgI4EMZyrCX58ZpN3nTxIgZ02vJjx2zZdtcuSFd
	 aq8Ut9CiEclQQTCvy2/K83CFDDQ++2y/rUEa7iMJSUwFvUhaLZedlxapoYvUpjc+E151j
	 lFO3kHIVCcD5RHZV1PNyLUA73Dn6k1qcPPHEWbGi2SaW30MLgnwVM27GCQHBtMAdPGjmo
	 BKA+eKusI84fPPFrC2PGrzZR/IyXoOR2Y2wcm6rzzXAM0SXblhjb9ZSTj5m5RPUqegCyu
	 9SohR5PVBfFx0skVzP4vbwP0nRJBJEYIci6GtNsrXA7WdgXL6VV55T8RZSraUFoE8gQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 334CB1F000DA;
	Thu, 24 Dec 2026 06:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798094420;
	bh=UYZ7DWG22uSvUZD4soQau+tkHy5WI2TDITSnCiI+jCo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FbuuhbFp3eGD04Ysn424R8F7Se996njS7nwuPT7SxgNeX0WtvQycejgC+b6BgnQgh
	 ceoJ61UvFBdedV58jW8mTiOBQkIkv4flwFaNo7qn/AnwSH4ycISZR5boGpKBG99m9g
	 RNdJiV/O+vvakuV4oL+3+si2W0ngZwmUJHgYeHZRpQC0DfyWG4nR4rUwVBuBIg+mWi
	 xzV/yiMoX51RBBEuYh33G6ssAj5RvVM3GY4FsAC3p0bPcvM92gbo4r167U6otJ/zbn
	 LwHf25CtuBEPThr5INT7iJL0vvtKwuhy04RohQb/Yn+EQ42drcaTU05dVoSVJDNgU+
	 5SIHZMLPRPL0g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B77FB57384;
	Thu, 24 Dec 2026 06:40:19 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Thu, 24 Dec 2026 06:40:05 +0000
Subject: [PATCH v8 1/2] dt-bindings: thermal: amlogic: Add A9 thermal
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
Message-Id: <20261224-a9-thermal-v8-1-a29f54d8c6b9@amlogic.com>
References: <20261224-a9-thermal-v8-0-a29f54d8c6b9@amlogic.com>
In-Reply-To: <20261224-a9-thermal-v8-0-a29f54d8c6b9@amlogic.com>
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798094415; l=1125;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=GjrKob31FA8QVoReKyvXs6DrTJSlzRoquIYpPrA3DFs=;
 b=Rrj5WwVlE4C4GuO9I19uPAzjeu2rVcR4RUp+5ufle5/Dd+rcxSCfxjFZj6nmg3XaGB8Mk6fHX
 La8J3IuCRf+DXYqBiFyJH46oLyjRobh+hYOXrabcAm9Ie2FUm/FYiFg
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com
Content-Transfer-Encoding: 7bit

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Document the thermal controller compatibles for the Amlogic A9 SoC.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
index d125e92742a0..5d443e5ce6dd 100644
--- a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
@@ -27,6 +27,7 @@ properties:
           - const: amlogic,t7-thermal
       - enum:
           - amlogic,a1-cpu-thermal
+          - amlogic,a9-thermal
           - amlogic,t7-thermal
 
   reg:
@@ -88,7 +89,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: amlogic,t7-thermal
+            enum:
+              - amlogic,a9-thermal
+              - amlogic,t7-thermal
     then:
       properties:
         clocks:

-- 
2.52.0


