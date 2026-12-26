Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273757;
	b=xdgN3Auxk2dqgVxabPuPnGvVNLyE7GPDCumJ5mUiZMLlQ6o8tjV+Ge+v3HKRitXrksFA
	 dIxsamO+jEKSkEmrxZmSQLRziqKTTwlfxMvSJ26KrhizLdP55bArinj/QEBELZfv2/P7a
	 Q993nf9oDpkLBG7bjdK4lZbR9zhBMO1MR+T/cV2En79zi0qiuHKJmaNBZU1JpvRaGhrxG
	 svzF+c0eGr7xYKruvjr95YXFc0qgmMk2jCSGAGMeGWmzh50RTfLMl8S+BfwQdj4ohGxA/
	 YFbCQJrPrRh57vPi7PVkcvll2xys/8nD1swcVHXIjItRH4/mZ6wAtV8y3Lnl/ong7ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZbReEeCiz1a7mESAS4S8NlFq4tKE/B/3sF8HQuXT1fA=;
	b=uJIWbyNaLDoOrgnb2H2qHWXg86LNaZ2OoJmp7nTcPRc/lwaeEab2hBz19dCm/MWoKE4+
	 uahq2ks/7J8YDVKzjGZp1o0qXA0r5RoLTnp6hCJErJl0ajV6nQisC3rivY0AHZpJ/XYAQ
	 7UxK5dMSCwVWhlShtPvTMRIeU8fLa0Kuzc/KyAw+Psoswau1gAGmTMY1M5vqzoRG962do
	 PbOdbI+y6314+cCJ6TadC2HRM0fqzFm3+N+XV2ZnBOvQhWqGvCyqb6bqIOfmJsdkColWd
	 Ke33kdf5d1vN30ZLCc2PNGKo2rwBpJMal27aQnCIxbIfcg1pHGHqCX50+YayDbMyhQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pFzQjycv;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEA48606A69C
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 08:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEA48606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pFzQjycv
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so447287a12.0
        for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 00:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273755; x=1798878555; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZbReEeCiz1a7mESAS4S8NlFq4tKE/B/3sF8HQuXT1fA=;
        b=pFzQjycvlx20Wv6fOWO3kCb2nTayUHKFKvt7jPulDj0krvvuPWXn2CfTPrESB3fhFv
         uqQJkW9dLIg1Mk8wAPUg9bJ4nQVyEom+zfa0KhV/MtMU0jNDYFORTRsIFG6lUAKTYrnD
         Ta0iiPyQYnazaqwajCyu5FG9glAh1UOhEs2aR1AsPrGWDwR/FgsGvG2gOdcUEB+5wkqB
         t7M+wFq734SRNX5iqRkTyU0nZ+9DnS1B9DnD+Bfot8rD/uPBwZxYTqZd0OJCLcoUF1EZ
         K0nxfkuMvniYQOHOyzoxONwkPQBL/tVxyRi51mVYGvJZ1cL1omyqyGyTDusIodc/OBJE
         8GGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273755; x=1798878555;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZbReEeCiz1a7mESAS4S8NlFq4tKE/B/3sF8HQuXT1fA=;
        b=uJo1Q47XiqT+aUpomTTkzPqEr7wJkzHnXy0AuXdr6YLCodOmbLVHAM6Ej9oOo6wyP4
         D+RhViUqs3NUb7OBiJMIdoBAw7XfW6bbTdZPgvdG5FW+YRnJ3f0okypTuD/lqHMzbtdr
         aMLeJk5RhdtCt15utw+qzaNnNgPgnq/rauGKe++kRYbZnR4G3YTQkPdvx4UjVuVb1WXu
         jBfjdtnxcP4RmwEDzpqa2k2Z5Qyqzl9GR5ib51zst4OEqIskbg2uDXn9GSjDog5qAV5X
         LAsZRvi0CyS4P3sewVFYQxHOM1gbnoNy1Be7cFpTBITfR1F4ytVgEz4z3k9deWH/ERvj
         AUSg==
X-Forwarded-Encrypted: i=1; AL+hErHbTULP+FUrQNfLANN2GLD4QOvubq6IgaEyGqwgXoC4swtPidYmSPz1vFuE3iXZIvkV8DvIAnmdtg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEu1ntJa9psaNGYxV+HVTYilZj8opT2fM9Mv+SY/gH66ZgfOPGv
	4b1hPoWh/DgrXs/MEj5uFmVXLcKFtKK3K2YLSSIpBPLkIYOtWj6504tFUGocYQ6c+vAMoh2sbRo
	oe/FZXLA=
X-Gm-Gg: AZFdTZfxsY0PHm/2AA56el0r6DV2h7BA5Mmq97/AxoZN9aSVkdBJufBUFj9YmsYte39
	F52RBQlmsLFNRq7ym2rqaGcYVPuVXaWcizwiz9kMFf0ZsWnJD2FOFja/+khYr5yZU+N6tsBjYSV
	ROpUWsJHC3oWXNhqmQ1ECfpCK9NcVrPqIfVfJ+Fbd7kLo3d9Pq32y/OlTfb506YjI5lQuR9PTUf
	0EMSjI2gfAJ7jXSfPrsdiSUXr2ZdOAdPqwN//eV88p++znlVV6k3HJh6en+BhV96ED5N4b45QLL
	UCPWqxqN7GkQNm0WRhV71NkFzmQqFFH1YsxB2ZefRscngKDHp72yuT1aPKXvXd4+ahHRMCaqp1j
	2pTkYt2XljRJu8/v/6so/3UOrOQZvy6XXOEzCmNOJYVc5wG4llYB5uQ60hRYWkUlyIjaiI3OQ8Z
	EqNHr9MfsNOi6f9i13QkA8OMdkHkaG2TtDBHp6YZhAtHOkhqCk/1KQ1Nr1tDm1SoWzE89Byf/zj
	IgB0amwk7IZMiCgWAXZxRnWYA4JfY7Z//3tAfK6PYKaGs+BkOYF3eAx7G2LuxAdncWnHfrFfWvG
	1cXQiisL27fyjXyvrCiWfCgbR5wpjd8lcyvgze5oBjgdUvm1zzwcPXYr18WTiuP41eMUqLQ8fNP
	FlZ4hFT2NpLcxzJ+fNHIZ3K458oeBwGfZXyCsyVQ=
X-Received: by 2002:a05:6402:4597:b0:6bb:3374:42c1 with SMTP id 4fb4d7f45d1cf-6d2ff9c68f0mr7723577a12.19.1798273755291;
        Sat, 26 Dec 2026 00:29:15 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:14 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:29:02 +0000
Subject: [PATCH v9 9/9] pmdomain: samsung: add support for google,gs101-pd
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
Message-Id: <20261226-gs101-pd-v9-9-82aed26e3e52@linaro.org>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
In-Reply-To: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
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
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Now that parent-PMU regmap lookup, driver removal, DTZPC SMC
save/restore, and optional domain-supply regulator control are in
place, wire up Google GS101 power domains.

On GS101, power domain local power configuration and status use a
single bit (BIT(0)), registers are accessed via the parent PMU's
regmap, and DTZPC SMC calls use offset 0x0204 from the access
controller base address.

Add gs101_cfg and the google,gs101-pd match table entry.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 6e42ca8f5a4d..ff9976aee88b 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -10,6 +10,7 @@
 // based power domain support is included.
 
 #include <linux/arm-smccc.h>
+#include <linux/bits.h>
 #include <linux/container_of.h>
 #include <linux/delay.h>
 #include <linux/err.h>
@@ -265,8 +266,17 @@ static const struct exynos_pm_domain_config exynos5433_cfg = {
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

