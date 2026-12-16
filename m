Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797453092;
	b=z2ajzpAwu/wW7WfGFkupdR/Zr263MN4CXmlyylSKQ/nTJ0w1mMqaS7uF/1k4GLSCXeYr
	 2gy1fMV81YAt0A8hn1EFDRkTCAcHM7ygnu/lEOwPwrJ6wy3sImPDYwUYlj6fn+sSdA+q4
	 LlOEiKWCxC/fRkM00GgUNnM5IvoOgYvkxl989Y+5ofMat7L//6iBi0twfITrMPKKKWpqU
	 B2WSanhR5vqu1fhnTiwc5dROJKXhn8JnMPSuylPMKNrzO1tKyqDFfPZikBs1InRJ4eluq
	 2vZIZ8sMev6q1/4tbco2KTftkj093n75bdlsdfu2xlnfRGVnfXh5G23NpaZX7GDtgUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453092;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EG1jXRW0TWRYzEwDg6KOBfsPXlZujbND/jqxPhpHTkQ=;
	b=qFrx64cvpdPB8c2x3ZoF9QuSzmZKztRqgVUx1Akl3ajn/INM6jMAu0QXnjkMaDuVPtRZ
	 n+/OyUJQabKihLw0DJgFh2D8NFC2MwrvKgHZpF0nSsFTsVaIUdWzKshZBBag92Q07HR4M
	 uzuWO1rqjY73Ktfo65Ncj8q66VOifyE1y9At61Vw6Cq1DtAKLZ26Kc9gOsBweMBqU5sKi
	 LFLqMrr2BrI8tk9+K0ixdcJMOibzDsL2dMQALCTzT1GFD3C3hKXDiwhS04gVslItOP9PO
	 bqdIrqC5RcrcpqBPfgHqJ6D4asmKDqO+o98DAnNruY9lc+iks2C/oyQGerOiREM1zsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=An0HWNJk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF40B606A33E;
	Wed, 16 Dec 2026 20:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=An0HWNJk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797453092;
	b=aJ6qTtEut0Fa9LT1Msr1oIfvgNRNmPWN+icsmoR5NF7iRLwdu8MBszJNHpQ4/FaIng07
	 g5THzFMVbOwZ62L4bZ+iP2BVLo7YK2yVvcO9X2zwZq0qmK8IzBtRtSPaaND1TOPWN+4NQ
	 cD9vMlpZpL8aqZa+R4wcYIoyAp8J3KJ2eNmB6+4khOyEPK044t5SC9JQMRVGhuY3pGU4e
	 jHT8YMdLliXlfFgFX79GkgKJWX8NbpZoBfo+BMU50ZIDDSzxtdsXcE9YckEP4Oh7f0trN
	 eloOgwFCBze2DHZRvgyDcKUPowH7iN+a3kb+8GqlFIX9zR9yqHPyOsLBN/PPaWBX40w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797453092;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EG1jXRW0TWRYzEwDg6KOBfsPXlZujbND/jqxPhpHTkQ=;
	b=1XI3Lja+LJpXYW8viKNyjnrZNBYMjjo/kNJd2XeI+3bC0ca9T4TrsXFTJcxZ1x8NYpIA
	 E9vfQLjKS1lr85xrzQTHp5d7N+yC0r/T5DJw31QkyfAJDMMK4r14Pk0hDjBCJ/DWrvo/2
	 see/7gE40ua9jatjqkYaCKsCzhNiavDrGlilnxL7qyX0pJY/ujT8xnd0DLzYxfQoj383t
	 3zpIzOt7H/qQEM9xsvviY5N67sQsXmvdDlneGs9viu+GG5lp6VBy1tmKD/CexzlB7r1G9
	 og4N5vbC5yDn9XJuQ0MEQpXXoR7ENn7FbsXd2E+PLcqHADxotVR0/dZEejp9+EzHb0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 281BA1F01567;
	Wed, 16 Dec 2026 20:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453092;
	bh=EG1jXRW0TWRYzEwDg6KOBfsPXlZujbND/jqxPhpHTkQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=An0HWNJkXryVAlisr29lXmNOr/HB/x/vWiYx1y0GYjE637J/ddO3UF9ctxu8GzJTw
	 /e5UzwvyXcWGpCACe5uNQP9GM8LQwiD4UVjw2aGCvVvZhjy9pNNz2bCamGstDQJimH
	 urQ89qjr74ihsngRVb30Cn0jAyn2A/mEMxY2/LwuWtVJCHFAJ0DatMSbflKXREmojL
	 RCrsRRWUW8EHsjRQrQk2kr0ib1H/9OjFIwhdceBbAfa26EbLV7IqUQpTxg2EvHNq67
	 dZEF3Q6OiPt34amYtc1XzBRr/jwCxmZTkgGOlV4+jMdLe5KVtMzlN9bmeAlxuP/dIi
	 ARlg1jOj4QsZg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A71B6548DF;
	Wed, 16 Dec 2026 20:31:31 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Wed, 16 Dec 2026 22:31:12 +0200
Subject: [PATCH 1/3] dt-bindings: mfd: mediatek,mt8195-scpsys: add mt6768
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
Message-Id: <20261216-6768-pd-v1-1-290fc3556bfb@protonmail.com>
References: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
In-Reply-To: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Matthias Brugger <mbrugger@suse.com>, 
 linux-pm@vger.kernel.org, Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797453089; l=789;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=VNUXTb2zQQpa31fAV80eMHUGXyHl7Yek5FfsOQ36Rc4=;
 b=viPZbvfZEiXpu9daNvyfvsMEkUZWK2CpJsPxBLCqFxVxwCQtinJb4vNJvtj3DattrriGqt0NM
 JTBnTC9z9YmDjnhBwM5bzHC9G9MKyuz5Ex//6w+fSQOgua8O8XHiqrF
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
Reply-To: rva333@protonmail.com
Content-Transfer-Encoding: 7bit

From: Roman Vivchar <rva333@protonmail.com>

Add a compatible string for the mt6768 SoC.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
 Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml b/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml
index 9f073d0c28ef..1b0305feaa76 100644
--- a/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml
+++ b/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml
@@ -19,6 +19,7 @@ properties:
   compatible:
     items:
       - enum:
+          - mediatek,mt6768-scpsys
           - mediatek,mt6795-scpsys
           - mediatek,mt6893-scpsys
           - mediatek,mt8167-scpsys

-- 
2.56.1


