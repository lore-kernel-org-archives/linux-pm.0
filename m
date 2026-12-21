Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797855227;
	b=BGFj0X8q/eQPe3QkWUsnsUjEzbaKuvmnOvkxF/XDpUq6cJgRdFRSzMrbVbRQo8ANrbpw
	 ntNYLOlakSms70dxx4ASwjFL2L1lgLNqMHkR++cdQuZGVT+rZnbpwth/t49PViQMCyQSZ
	 0TrpbI9H4cciFqGlPvFbRQ0C+/E6XA3WMTbEmGRXyjUfItZQc/w/bdZ5tkK+GXvo25/PL
	 8czJmHY7dP1iW5UsKMNw3/+jK9s3O0kHL4p0yn2fPPNGZgGMrOGYxzOMIFyRhN5YkmOIl
	 fymxdNItDBIbc6EEBxl/mVaJ07GCII294LgrmBsu+Tj4p1Vqqt1+flwUa8uYzRmtLlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855227;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=JGrf7JFmwyxJ3dg9NHa5/hlH0w7o1LLEdyEqapRgcvk=;
	b=0DEru7/lliPJx8G/qt/SQjxrXLXXzhLBpGfEnO1IQICPfUKeNu5XiGiJztrGfe3RBepo
	 XuUVVadmJ0ApNh1S+jvyOybaT0UddZGCcjrvoZLjG7Ub4P3T++I/K9XZBakPYZlpXOc6t
	 /k9a/oZRfIX9OeUDbQBV9DcOb73dpHVsaGJVt9SP6MvV6niFNIVJDpfnLv16FGuWOAfN9
	 5/Zs7EMCCzdtHvTwAqAldVNQipp+ZcKj8P15jXk2OM+auzOvoic2TiCuezKi9hqGWpF2U
	 0j9pQORo6P1GPK7T0p5Q/IRaoFEFRgUwJIXPX72fXGYKbPrnqTIzL1rZcBhJDp19WrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OkdphRrm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEFC606A692;
	Mon, 21 Dec 2026 12:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OkdphRrm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797855226;
	b=AZNzEFPJbRhJGPkLQTHpQ3w2dnY6IepkePDASDTBCsPTFoBoRv2d6d/JaUhR4SizRbHn
	 g4+qMpEjozC4OiCKHSc99ARXWFKEoq+m4LyjtFO783G4Ah8vN8Grn6IhfIn2TcMhkMLND
	 6PKv5C1rGB/4xqxsOi4QHrpL/2McYOiqE7z9SqkCsC72E7LnzlKW5NCEzKCPpbkS2fG2n
	 BUYRs9tR/VkQynaWEAkalBuYp/bYs0DieJ0BOCMrZs+Jtia8yRn6TEHs09v57d1jFjd3I
	 cupbct/ZcCII03hgpB1JmqgnwIEJ1xGrMUcLJJNziOpi5pOHynLMcH5WY1RixEbLYtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797855226;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=JGrf7JFmwyxJ3dg9NHa5/hlH0w7o1LLEdyEqapRgcvk=;
	b=O8AXpri9GIckCLHWNjLsmqPIKYPH4+eOzzjmITXlNKAA/Td13XFCyOuotWaGM5z+rKw1
	 8t01DI9Zzn6jHgwTsj7nPgecFl+Id4wJwWGNrFl/vxgLlCDRi8o16t8PPjYpq8HDc9Fa4
	 BLNq5X0bjKz/BuQmXFRSnHEKa984yJDO801EE7m2LRBpOP8YVfkQ+XHbcsGZ8IYkqVoHc
	 HHS9veyH8iXHrq4h7LcSMPfoGTY1mP6SVbR42AvVYxjZVnvfogaklMXVd0ojl8m+ITGT4
	 iDYsLGQB1+3NQ78iGNAhDlvxTJYcbXGFPCx5H6Wk8MtCR+YKyNucMJQWgZHjuzOTABg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD2D01F008B3;
	Mon, 21 Dec 2026 12:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797855226;
	bh=JGrf7JFmwyxJ3dg9NHa5/hlH0w7o1LLEdyEqapRgcvk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OkdphRrmy1xqUExUWsXLdAH+U1A7y5qTKbXHs4RYImWGuqvOnPOCfrStM54wigdWz
	 jl8/Z0HiJ5DcXnphO7JzmifhdqbEYYew0Ps7TRnzQ510CSvG34RdNxXhRH/if0sB2z
	 DBuEEs9Ot1ORylJhOoS+yFNUZgT9md2RUiDlt9HonE99xVYlTURPUAL4qmywguX3kh
	 a6pWaCAzY42vtOmsFt1P41FgeZqvjjHZyTBRSS13oQRd6UDDZHZsxorg4/f2E8msqg
	 y4on/Y6mw76/rLaSxV1RmeFriIARIoFRZouZakBZiWr5ybdqZ3XAxVCUfdt9PufqQa
	 miERt/jwnW0jw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 359D256236;
	Mon, 21 Dec 2026 12:13:45 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Mon, 21 Dec 2026 12:13:37 +0000
Subject: [PATCH v2 4/5] dt-bindings: thermal: mediatek,thermal: Add MT6797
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-mt6797-thermal-support-v2-4-3ba853f2f264@protonmail.ch>
References: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
In-Reply-To: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Henry Yen <henry.yen@mediatek.com>
Cc: Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797855223; l=885;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=4BTHy/f39B/pyrHXHQFI4shBkDlGab3YCAYlcBm/tdk=;
 b=J2WjqYMShxlm0nWH73znMz3/Exsv0uaqcVJO4fMT0WGHNNG+tBhBJ6YRqCvnXZEapVDBX6vaU
 Hdkk6QrJZRiBgZAdLcqXfAPJNYLXLSigQukfiWPvIgdM81mQ1sSqAiB
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
Reply-To: bengris32@protonmail.ch

From: Roman Vivchar <rva333@protonmail.com>

Add a compatible string for the mt6797 SoC.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml b/Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml
index 7bd0955e6d04..9f85d37d925a 100644
--- a/Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml
@@ -24,6 +24,7 @@ properties:
       - enum:
           - mediatek,mt2701-thermal
           - mediatek,mt2712-thermal
+          - mediatek,mt6797-thermal
           - mediatek,mt7622-thermal
           - mediatek,mt7986-thermal
           - mediatek,mt8173-thermal

-- 
2.56.1


