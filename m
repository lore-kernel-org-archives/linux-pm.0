Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797855226;
	b=mwYS3ViFomigZTNyXjv0cJ8kdig4Wp/Rjt4mMMGSbPAUby7SIFPw4UREcrKfEUoTyasB
	 7WDrhoQUsh5WK18e7mFCpCvsh44Hl1BUX0BZABliDNKALVtLOGa/CKvB07GDbNsq57wnl
	 FkZK6W6OvC7LcI7hP/Ny3H1VSnX61kCntnDHF7T16SJohee8UUFwJCl91yw6+saYpApYj
	 mewut5i2htEOkc5W8OusbifipFD5/31iKvbvRhbsMbwzxMfng3piXESvNfK3Z/hPS52tF
	 IY0rL/XWdS0zUL8tLHXVOnMSppUiTF1wTl2XhrxUFasbz1oN1oGzSn9zcgWA55Z4LNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855226;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RJRpw++h8UeyCT2avK7fX/5c+NrEW3g4K7pUy3/gpDM=;
	b=HrsGwdKRABZNAYr4f4ZU7SLWFAcXXAyAMGGa1C8idsIJSNpjuRDfOO13P+n6VPFxjyR0
	 y8UL4BN5F+6P1nxCf8tv07USyOi7VfEgtCvcO0RlZWHXkEIP9r790golN1uM7h6GSapC6
	 vJtF6YeXUiJ2YGryO7rhci2iIlB/+IiNX4SPv2t+RMxvMwaHaU+lnRprFQSYfXyEZcJ7O
	 ll6mJ+tIja/C3wnFwsX6fivOSO6vZMHOIaoANpKdzdPzCFBjyCizDyfD1sf0ODPOtm650
	 FVYF0pqHDE9IzTx+AYHsx+qCb0z6+h2jbkXbSzR4yF0c9WQHTDO1UArME7W6asBuECg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YMgRLbf1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FA0606A339;
	Mon, 21 Dec 2026 12:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YMgRLbf1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797855226;
	b=MIByuGD+cbflF7vdXsUW/KGSNF7QyLU19q7kT1i88QX9vJAcSuWUNlHgQK8MmXqEBmMq
	 uQnzi6tqtKgQHERaYO9B6lEVGMAiYM1C+vvD2tKOSzfBQjBwgPAXxAh53OzLGr2Ph6eMS
	 mHY1+A+eGqH96pRXQGlC14tlqZ2QIBzBKWZ56yitWx27+MOtIgFxFhO8efWauJcIt6jyJ
	 o26p4U3cXIlUSIaYKyWkyh7+o4FJ1QyXWv7K6eF2kroillnOzohTxfg78uxkFS3HS7HmD
	 loq0dQC744VfXyaxWURphmPyg8i/D9O+av9uOkDOTFAsVPEgtsM1oAkSs2AwvegvgbQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797855226;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RJRpw++h8UeyCT2avK7fX/5c+NrEW3g4K7pUy3/gpDM=;
	b=zQznIm+oA8C1TPFmS1/+Zx+ANBdNl+iUi/bma/sIo4iLiE37VRlesuUzz37W2q0va3aH
	 yFzpRb2sM9NabRPrPJ/Nq7A9msEax5L7V1KrVcsQoH944cQE9W1a2otXz48G+8qv/2w5W
	 8USwt6g0JuUwuXSWYHk0RGcNe1uRFr3ROfkZuYnGbDT1PgZX34aVWVvMI2+w1oWLk6LBg
	 U1d3s3yG2X8JIPOTbUS6b3oUSUkjT3+0DH5DFyCItkXT7GXiUuXZ/zo4Lf51BB4LvqQ5r
	 vINXrDCRCmouevMSSYql9NgjpLjZymljlLlA2Mnsju6MsmAigXHBJmDGy/pcmFg9Atg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 001421F000DA;
	Mon, 21 Dec 2026 12:13:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797855226;
	bh=RJRpw++h8UeyCT2avK7fX/5c+NrEW3g4K7pUy3/gpDM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YMgRLbf1XYg6m6e05N0lvTNwuBVK4aJv6FXtYyhE1x2fgzRmxpepto8vVRaUok1gU
	 piVMf8a+Z2KDroNQa6+8/Sn1hWMpLUSRofTu0/fI9zqVd8IYAsHzuraQDjLmFtsCG8
	 i+A6wzcOFV7H7rix5t2YD7x0JIulpwsL6YV6WDeExFrRG/9XVWKFJQfuAV5u5fKqwW
	 f8dUbVrhZHx7cg9jl+RcKcfmZrCEKU2gAveYzKy7mR+LxEoa9acnAcXLubmXmjEdgw
	 xAAfVbPHp+Y10c1r9SVN7PRxN0vZkkx8qxfBh/ew4XLEziYgBnRpkgCpHlhtPMHb0E
	 dup96izibGlaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7DD555622A;
	Mon, 21 Dec 2026 12:13:44 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Mon, 21 Dec 2026 12:13:34 +0000
Subject: [PATCH v2 1/5] thermal/drivers/mediatek: Return invalid
 temperature for raw == 0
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
Message-Id: <20261221-mt6797-thermal-support-v2-1-3ba853f2f264@protonmail.ch>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797855223; l=1187;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=kuxh7DevnWRQ/hyOA5JJDf59SwLQ+q1i5S+TXCxTlSY=;
 b=Q5fTuUjE9QPUhu3I7YebepmrfdbmTNVpu2ydqGK4BoadxGH1DK0hTWG+j39OCxSr3+6xCGyYx
 9cEgLOpIa89BautZn2cTvOQZ7IPv2cv4qplCM/ko5rjQRJsK74n7Olr
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
Reply-To: bengris32@protonmail.ch
Content-Transfer-Encoding: 7bit

From: Ben Grisdale <bengris32@protonmail.ch>

raw_to_mcelsius_v2() returns 0 when the raw sensor value is 0, which
can happen before the first AUXADC conversion has completed after the
controller is initialised. As 0 lies within the range accepted by
mtk_thermal_temp_is_valid(), this is reported as a valid reading of
0 degrees Celsius instead of being discarded.

Return THERMAL_TEMP_INVALID instead, so that the reading is filtered
out like any other invalid value.

Fixes: 89945047b166 ("thermal: mediatek: Add tsensor support for V2 thermal system")
Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 drivers/thermal/mediatek/auxadc_thermal.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/thermal/mediatek/auxadc_thermal.c b/drivers/thermal/mediatek/auxadc_thermal.c
index 434f856c0f04..57a067dc4a94 100644
--- a/drivers/thermal/mediatek/auxadc_thermal.c
+++ b/drivers/thermal/mediatek/auxadc_thermal.c
@@ -734,7 +734,7 @@ static int raw_to_mcelsius_v2(struct mtk_thermal *mt, int sensno, s32 raw)
 	s32 tmp;
 
 	if (raw == 0)
-		return 0;
+		return THERMAL_TEMP_INVALID;
 
 	raw &= 0xfff;
 	g_gain = 10000 + (((mt->adc_ge - 512) * 10000) >> 12);

-- 
2.56.1


