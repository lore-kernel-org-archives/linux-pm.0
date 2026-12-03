Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299420;
	b=JWdnUwlW59kbDBQcpYJaFhrk4Ruxc8dJNR2pM8HV58/ukGUDZS10dG8qxanc/kZIR6jj
	 fVJemQzkLEPO5zfbLl1YHbShYw4+80b7LK6Wm60u101Lr3Y0AE6q6RRbh5w3uW76r/BOI
	 +ZWUNDJ9NzWXxE37BB39f/mH+6SEfKrfhNqz0dYlyYFZqzhQFeaUEz1sIVZ0lT4OiFYWY
	 2TfWFemGTVByEzrwLqV8s5ZdtfdJHlnnVre6s2ssac2BWlXananBlsAvumcoBnmxmRBOO
	 0lPEDAplYypdV3QvIz1qr9+xgVmuxtIqwzA0kiiM4A4lDqF1KOtUYfJOMS9lYRm4DcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299420;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=1Ap+svRU+01GwyfpNXcj9HBLlyy5WUNxlxJdGRIcFhw=;
	b=nZeiw5eLxnD6lE+ZW/+A4TxD7/WxH69DsKtHCSsvSMokiVR3o+cawWuPP/H6drrFPKsA
	 31Lri0fPyRKShDld5FDKa87tvV7oqCeskvmDsgWN3Pq0u9Eyik0R8KHfR5lNd7t/OxAgo
	 sp2H8+M3m9XCcyBr2cOcgOixtzRAsRdJD8QQIzyDO4N2nuCPSL22BwM6+zdwZYcCsOtD9
	 3X2UT4/WJCf8PDklVTPzMIu+EdWZVg6a5xRvomdIVt3gQI1Dd74kEmVpLhVyVt+OAGs24
	 yeceHqyQ0Kj6+Y9PqEgDfuo/tflqZANrRVzPbJ2KfP+KtQprXruyH39fj6QP2IfALFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjNDsWez;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9696606A68F;
	Thu,  3 Dec 2026 12:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjNDsWez
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796299420;
	b=2i894WS41VwfzZOptlM4yIztV43X5rBl9l3FB1zPbJ4kGJeNhEGi3YW07V2i59lUD0bT
	 Ypp8OxmtLQ0pn+Zu21sWg5cFmaLTUY7fw4RxhaAnzhrpeBYB9zwwArM4fgt1ur/Dc4mrb
	 DIfzTYViLMRZYdjrKHsn58MnAe48av7Zrg66LnCPh3u+sTP9F+qfBzOOnnLfWD7ZUh75V
	 QCth7ErtTWQg3AMQnD3HnTZEocyWsvkf6Z+Fwz1UbscFz41b/MLmr0HqS8/QE7CLydn4o
	 EoOuLcEA5AIjjlZvA18H4egKNAKWnkN5vEL+tDO2NaDQNdCCrtaOZdf32UdGI1Xe+Dg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796299420;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=1Ap+svRU+01GwyfpNXcj9HBLlyy5WUNxlxJdGRIcFhw=;
	b=Jj5BkKwJfpNZLXaxo/5hmihuy8uIJjaHDPc+Ao9a5xXSkvOyRuZb/caFx/QcC1i22sdQ
	 fGozslcNM7sKlFD9adIxMbT7jUASSHJLNIgYliPltGQegBihHg/hJUxk5FXx/lPfWsAbw
	 9AwRW8WPw63Q/HH4bRttlPYj7u1nsvVJVSO6wLDApXF/M0COne/90HAyJqsKt/Tw9UrWU
	 TcC61wwU6PsKz5mK+dnRBxea2e7FLLwffDBXhbNLhwsMXCRIV+9q7eFa56YY/ZrGXLKc2
	 3JwIOOktumZn9Yus471EBsXi6FUhUbWIg43jZR/0pW+mCbjUYnMBobz5uDyuDT3r5zQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EB88E1F00899;
	Thu,  3 Dec 2026 12:03:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796299420;
	bh=1Ap+svRU+01GwyfpNXcj9HBLlyy5WUNxlxJdGRIcFhw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IjNDsWezaEjr132D6uotKYKigQeE0Dgka9BwiDtoJ8WSDdtCVxZ5qpFtr1W7Fag71
	 2Lpk7z7F7diXOh/eLulqogK4FJ0x/N9puocM3cOiAspmlSYVfpvXH73jlGEAhLXm9e
	 UZnWyd7RL5LIoJ9oPdB+DdPNxFMsgqxfnbqHnn6k2plKEZYIJkm7v0QbsNKeSZ8tzl
	 SVZ3MU76kGm9W3uWNJwpqhA74Gq7J/6Ssikz3MKneYnvYT86/Jl25YXlRRRrdq3waU
	 aLQkWYHFZ4aj7dS20TdeJrSvG/yPQMR7H/CGE8T1qXURYU+unXxOW+6booPeLXBeXD
	 sazNes9YGw6Mw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 789404F964;
	Thu,  3 Dec 2026 12:03:38 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Thu, 03 Dec 2026 12:03:26 +0000
Subject: [PATCH 3/4] dt-bindings: thermal: mediatek,thermal: Add MT6797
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
Message-Id: <20261203-mt6797-thermal-support-v1-3-19595fe11814@protonmail.ch>
References: <20261203-mt6797-thermal-support-v1-0-19595fe11814@protonmail.ch>
In-Reply-To: <20261203-mt6797-thermal-support-v1-0-19595fe11814@protonmail.ch>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>
Cc: Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796299417; l=885;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=SXkGpfqus55aOb1UqSNBpYNN8GSa2EUojXpyUybQlt4=;
 b=7TgxEuzxihDNKNC+1KUMkVmyByqhhSPRj8dvkw9j7L4cAVbXXcMh79qhPlIdXF6fBYManAQMK
 6wYacTB9exBCxa4HOOoBkeEV/yaOCcAzeND2IwC+dU0VJaJAF66oh6U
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
2.56.0


