Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627575;
	b=OFkzePYx3Ig3Kxujypvndh+0wZBEniRqh5wRdHckMuBUMrdpczFWYHvNKSAJJmXBuHbq
	 MAQt+ut1u9Xd305NVGLHIwLuJIe71YohIVomOVxZ6XOHqtOUdFfttPw6q/Yy/yqfe1T6p
	 /c9hvqwAyRZYQCSEm9sBOEFxScdyrzY9Av9xHSvqVmtyLflbyHria52FHJuScOSYsACm/
	 tlbEgFDJMRIBL26ac4Oo5gx5CT4LGv3VKf6/9grlpbYCiHcmdXlRNFSIZ5DMIOKFNEaFc
	 jinibU8ObmASBX+TjXyfGHoYxlF4OXnNP7BLM1MCrGYc9Cf+kpSFe2WSsdJpCS3C1mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=W2WXHEGmrhyR8GghDMU++Jbi8lxzBlPZJ/KkLmvgooc=;
	b=ouBpgozfvs3ip2JEqBB0EKTi+/4GvWA9xdVgsEUU5MNp+HNkdubs59gPO3/7UxBKn3ta
	 PiFb6dguCEBIcfeoBzr6bESDhOxF+s9zVQZcRTLP47/XmCxsGaDMZU3gtuQ+DNKc9ID3x
	 nGpOQ/Z4kJZD6nhJRoI4a/hxzitH4punfXU++oLKYQ/KyY/yZ94HAAuKLyQVpSypNfBZY
	 Y8RoECrJT9mhg4ERorGE98XtwXzxoe3gtmFOLOvWK4ifk+wNpEuyaplBmwHVfph721Ius
	 x/52JfaE7i/69ttxPk9k8/oyx4rKToGpYpEn3dAjB4bVu7Of02RJlJ2sJrKRu+B0LrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w8G4nQy8;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203FA606A69E
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 10:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 203FA606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w8G4nQy8
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c4d28f75d62so897606866b.0
        for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 02:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627573; x=1799232373; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2WXHEGmrhyR8GghDMU++Jbi8lxzBlPZJ/KkLmvgooc=;
        b=w8G4nQy8Wrj6QHNsbqafUreOX/5MpaYt/nFDxVq0lNO+fl2RgBFVn4FdZ4vdr6bO0a
         Jo/5qPdgr2uJInDl5r11CjeJlii18OB9zHs/aGILt2cyvotCm8z7nyRIjUTWNodkqd5B
         w2LmKgu0y0VwsRnqkc1BW5uvuOvmPti2QjYiN0cXLsM9BlqNGpfk/7LOhKFn2dUwg4Pu
         N+HYk8CqK7DpXFbAfUM9vf/9afN+pw7XqMOzg9A+J8UDwRHt105QmfNx6F9iDvA1b6Aq
         5PhMmLlj0E10jp4Tl5mNz2ZOf5Pf7LghR25BXyigDI+79u2H1MiCNQk1kW4FGrUcA11+
         v5rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627573; x=1799232373;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2WXHEGmrhyR8GghDMU++Jbi8lxzBlPZJ/KkLmvgooc=;
        b=qJyWpKOo+vTik08a8j13Hj3ZPHWBsciFdsOdyCs2tZ3edCC0IjeCscZXVc9Kv8sVg5
         AtaAx9kj3PBRKZQFydh26CPN4aoK5XKUuUISiRWpc+wZHmMp1o5FLU3mTMqDYDNq0Zin
         NzAkb6PAjf4/t9pAq07AL2IK3irxGzzvZXCsFlU9nPsuX28GPubDKVpxya8Hz5054DJG
         b+V6xT+CtxSDx5PP3vj7cAZpZ2jNT0iIzYrfHC5iFVNmvKswgzffBGEHoGFGRo0dBsRs
         j9dkqS8AJhkF1Rs676r6XFbJvQqDfOJw21365+v/K7RaSKvqI4nno2iJgoUJ2Hn4bJHn
         gIZw==
X-Forwarded-Encrypted: i=1; AL+hErHaY+ZKcAzKn8bz1E6x4R+xF+yHZkod98KD2NKCxQFK2nryAGg03WF3Eiacs/0EcaPuctAXgZEiEA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFk9Lc+oz6rk8h2lNoWvI1cjr9IEgtHJvW8vPwwR5tm2omAUcVh
	sMWKpMSAgDmQXZjNpPjnfjQyGbFqwi7hmiti3U2CHNP6E5YVrLmbodRbhwl4Sqmjkj4=
X-Gm-Gg: AZFdTZeNzZrqkAp+c/EO+AD0LXAXhLwnbMdjjIC1fW6axfsH4mjNtQRtRcdS2TZAu6w
	EgHSSUhp8yOLPNWOA1bOvM9+q4X8MDL1J2YVfnEcJRL96bgr4GOMlFzCN976ILvErEk8CWq6UPb
	aiYZ68aOdKmVrtLnsumiOBP5VTztEAtPzsdOSZBPOB5epIUkcwPGDK5vT0xcKL81e4jKGIiLXzf
	PdYYX7PT4rOmmu93LMV941DEXC9cxgRqNgnJWxElYmWSU91W+vz68VIZrDlhGUcK1eh7qrJ7N5V
	mFOXOA1XcuSd/Gm0mN0eCXB+QkW3nwQLEZ9Ld/9CGBZEoa8SRrGOaFrNOCceM6Rp3GaXWK4PgJN
	gc/RP4BOO2uBqU5z9BAEQxB6EuKzwjTVeQhLcUBBB5KWvgktepH7ZPIJG41/z+n1tdB01zGTPrS
	GZrakqyDXWQT5MUr2iUw3OWMtPjHGw6xBZzpMynR8oWvy17ti7rslJWPGL/4cKYXvDrzZpwPIBx
	XD3j1DUEaJd3q+QDQZvQ0lQ5MNOtrffqfnxq5grwaUTMAM7TKh6/wWjYElDEMEPiS1xnVHl6miU
	9yJE3m5CqawTdL0Qf4ZTSt9HFx6Lvtd1SNjvNpBZl18kwVsdZ+9GpWT+XyyGx9bSaPk9GFr1+5X
	69IclDLLPOthP+sDv4T1XJIuGRT8Qy5+0jSst2l8dtgoAKCVB0ajv+SDBpc+F
X-Received: by 2002:a17:906:478f:b0:c53:6d61:66a4 with SMTP id a640c23a62f3a-c59ea82e66fmr1570665466b.39.1798627573558;
        Wed, 30 Dec 2026 02:46:13 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:10 +0000
Subject: [PATCH v10 9/9] pmdomain: samsung: add support for google,gs101-pd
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-gs101-pd-v10-9-634993bf6c3e@linaro.org>
References: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
In-Reply-To: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
To: Ulf Hansson <ulfh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2

Now that parent-PMU regmap lookup, driver removal, DTZPC SMC
save/restore, and optional domain-supply regulator control are in
place, wire up Google GS101 power domains.

On GS101, power domain local power configuration and status use a
single bit (BIT(0)), registers are accessed via the parent PMU's
regmap, and DTZPC SMC calls use offset 0x0204 from the access
controller base address.

Add gs101_cfg and the google,gs101-pd match table entry.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 8fcabced3243..0724f14a9169 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -10,6 +10,7 @@
 // based power domain support is included.
 
 #include <linux/arm-smccc.h>
+#include <linux/bits.h>
 #include <linux/container_of.h>
 #include <linux/delay.h>
 #include <linux/err.h>
@@ -259,8 +260,17 @@ static const struct exynos_pm_domain_config exynos5433_cfg = {
 	.local_pwr_cfg		= 0xf,
 };
 
+static const struct exynos_pm_domain_config gs101_cfg = {
+	.local_pwr_cfg		= BIT(0),
+	.smc_offset		= 0x0204,
+	.use_parent_regmap	= true,
+};
+
 static const struct of_device_id exynos_pm_domain_of_match[] = {
 	{
+		.compatible = "google,gs101-pd",
+		.data = &gs101_cfg,
+	}, {
 		.compatible = "samsung,exynos4210-pd",
 		.data = &exynos4210_cfg,
 	}, {

-- 
2.98.0.rc2.307.g244b56dba8-goog

