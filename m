Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797175586;
	b=GlDuROlGrUEY9Xm8xNC3C6eT60w1mGbn3bPG5GC+vX3Sur8W8KwcYm78RmKhwfxp3QLc
	 jLCzJVjEUbHwrgkXuNBeDSkj2Yy6PqaACN7vBBYTXxlAPmFGkn+f8SCAaCcYu5gFtqQJN
	 ia6qx5/foUSpefSuzw8RkEs/NLjIQHgdA1qEt+dm103x/S+Wr7TqUvgBu7rZJHF56Psmh
	 /EN8FZcFCwtZzWEQFklEgZFKMUb/j2qT02k9wP/t93sGhqUqddcxOPRdMRG2TlOY5vjJU
	 IjP6Szef/CCekRbfXfHpYg48+uRMj+6Agx7su3aX5mjG2KJDwHdKptrhGS7j0wA6j5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175586;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XZL2j6wdDteeCNGYeJZuGMUPfS0vFtAKu/68/GtgwW8=;
	b=edbyCYvuhI7CdxGBaztC7BV3O0EV0UtWIMmQtP5Him/PfCseS0eZzN3ALpFsrC7eKoTL
	 6UEUpLO2ov9U0nHBuDDxiNpFuyUys3oj7VOvhzupJDT4rCJU4z15Wu9JwS3Emv8eJfk0z
	 7XJZRpraomKK6W+OaN7ikbNltiMYveI2DUBtEY7EKDyQIFCV+cBsGiRWst5CAYnMRkqMb
	 miSs3Vl87jOakPcu40rrEvZH6wdF1iSh2ZD6vrIANkaa9Z4FZl0VMPqYqzfoFuRbo/IeP
	 rb1/Lot1cQIfsqIlz9q1KtsNBiHky5STT6PMtXYQoTDKiZM66/96znAcUNxluemlhLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InZ5z2fE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3739A606A32F;
	Sun, 13 Dec 2026 15:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InZ5z2fE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797175586;
	b=GptwbZs1o5aMwbZLAyZZ9FqO6kryuy2DaT7r0mJK5sx7ePsYBxT+1GnoPNMYvwhvZ8GF
	 XuaZiLIksmajQp4k8c9H3HPbdDJDhv9spcmOIuHzCiSnnmLU/3uuAS6wsNhQf14vojdyn
	 VqrEEcUv0Cr4dlHm3R5iQk4fvq53zGlnanTJSaaOo+DC3wXF/Zw/P2H9+Vj9RECIvE2Py
	 VtL2foAkvBgVugFP3bChlAjO75ePB4PmwmknjjeSt1pzW9bxbACCyFUhLB+C6gXRrdDh7
	 AKMiG53IqKBQJu+TfpiQZ8pvTRP8L5zv3j1rqI58cvkPdzKeyWLfPcehd1Hlp1QJXAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797175586;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XZL2j6wdDteeCNGYeJZuGMUPfS0vFtAKu/68/GtgwW8=;
	b=nj/aQN67Jt61DGgbMdQKrE9OO/Muk7sd4c0JuRSlPjpVeRPiDFk8e3aWK7CvgiqhD70l
	 w17PlD5y4RxmZ1c29JivMOqLL2Yxa4JUKiJqHyeUX6ua2opwByW+bb2fOYKfeZzSVsAy6
	 XTBRsnUNIVa0S0rYNOjakRknabBTl1ylZ/7+0FM2XSxM9Ru177dhW02vIsqrmQ75Cad9X
	 IOsLDA5hAPQp2HfychIGwpPYznQMIg3P7AQ0a6FwveT2d3U6NK+l4lFMAEkb8aeAStMRY
	 WxYzs4+DcksWButRMCZVxOuOid9uNY20WstmIR4aDUdFAMrO7nNgjWQf+Wkvbv4W0BA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4E7491F01565;
	Sun, 13 Dec 2026 15:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797175585;
	bh=XZL2j6wdDteeCNGYeJZuGMUPfS0vFtAKu/68/GtgwW8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=InZ5z2fEcwF5nyCHD41+mzL4HgV6mXiZS8u5ysDB68NUzH6wttEZCegfSY7MfhHCR
	 zoiFW6w+r9zfl9hSqYk88zrussjXxb07d/XM8OTFd0mV3U3EMGyy8Jkrif0Lc3AQGJ
	 D1Zo7zyaLgQgGw/zAhp0y7pDqNDvZHkVqULPYX/ZY6VmluP0p9F0NByARaBt4PB/sm
	 OZ/bwo8Z1xmDwoeVdJh3nBLMmThUKp9i8bKHSe9t9xy5t2o8GDbP5w3wKIi3wsS6hM
	 tVbhCbRwDpnoTlWI4THCvKk4qOQIs2pcRcBcXF+OU9VgGZcNT8EJHFx+OGygUjdRXE
	 BE5maLVfeNYsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D2A1853543;
	Sun, 13 Dec 2026 15:26:24 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Sun, 13 Dec 2026 15:26:10 +0000
Subject: [PATCH 2/5] dt-bindings: mfd: mediatek,mt8195-scpsys: Add
 mediatek,mt6797-scpsys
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
Message-Id: <20261213-mt6797-power-domains-v1-2-2bb5854f6ed2@protonmail.ch>
References: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
In-Reply-To: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: Matthias Brugger <mbrugger@suse.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, 
 linux-pm@vger.kernel.org, Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797175583; l=2458;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=wHNICnoRRUKjSpe5dhFgFGsny5bqP+Ji1wh0xU1z1zk=;
 b=SYrnZGMXOL1vzRZnlW03o01NHnqSZj6JZGcAN6wCt2TtGqfg0l3jPcwTXTtx/fTVu/sNlF66F
 a3l3t5t2R93BkbnCjCQXWQf8kE21bOq/ni1Dx5rIs7eGsFD/nOI3aoH
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
Reply-To: bengris32@protonmail.ch
Content-Transfer-Encoding: 7bit

From: Ben Grisdale <bengris32@protonmail.ch>

Move MT6797 SCPSYS to the new power domain controller binding, where
it is a syscon with the power controller as a child node. Add its
compatible there and drop it from the mediatek,mt2701-scpsys binding,
so that it is only described by one schema.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 .../devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml |  1 +
 .../bindings/power/mediatek,mt2701-scpsys.yaml          | 17 -----------------
 2 files changed, 1 insertion(+), 17 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml b/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml
index 9f073d0c28ef..8febeafe7d6f 100644
--- a/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml
+++ b/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml
@@ -20,6 +20,7 @@ properties:
     items:
       - enum:
           - mediatek,mt6795-scpsys
+          - mediatek,mt6797-scpsys
           - mediatek,mt6893-scpsys
           - mediatek,mt8167-scpsys
           - mediatek,mt8173-scpsys
diff --git a/Documentation/devicetree/bindings/power/mediatek,mt2701-scpsys.yaml b/Documentation/devicetree/bindings/power/mediatek,mt2701-scpsys.yaml
index 75c84abc865f..1d9ffc92b554 100644
--- a/Documentation/devicetree/bindings/power/mediatek,mt2701-scpsys.yaml
+++ b/Documentation/devicetree/bindings/power/mediatek,mt2701-scpsys.yaml
@@ -20,7 +20,6 @@ description: >
   It provides the power domains defined in:
     - include/dt-bindings/power/mt2701-power.h
     - include/dt-bindings/power/mt2712-power.h
-    - include/dt-bindings/power/mt6797-power.h
     - include/dt-bindings/power/mt7622-power.h
     - include/dt-bindings/power/mt7623a-power.h
 
@@ -29,7 +28,6 @@ properties:
     oneOf:
       - enum:
           - mediatek,mt7623a-scpsys
-          - mediatek,mt6797-scpsys
       - items:
           - enum:
               - mediatek,mt2701-scpsys
@@ -152,21 +150,6 @@ allOf:
         clock-names:
           items:
             - const: hif_sel
-  - if:
-      properties:
-        compatible:
-          contains:
-            const: mediatek,mt6797-scpsys
-    then:
-      properties:
-        clocks:
-          minItems: 3
-          maxItems: 3
-        clock-names:
-          items:
-            - const: mfg
-            - const: mm
-            - const: vdec
 
 examples:
   - |

-- 
2.56.0


