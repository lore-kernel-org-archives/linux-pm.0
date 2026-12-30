Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627574;
	b=WejvnbxrLE+09yE6FESrBeP/x6pgJs8iUbZS87NUuTfeIA2Au3qhtKGECFu5MlQelA77
	 s3Hpq+MxlRJiNC05jQlRl/vDW4jT5u8CSP8oGJZBmkvlkZOBS4aZu/opw1iIo8mEtgfNx
	 1qrxBl3Choqc8eU228+KsY0VjPpoCgE/rGcgm9S14Z/TZUsNmjtzaAvLMvdWjMfPJd25H
	 +fcfJMTW8nPHUOm3BAyek+wJhiqqbADw3BT4aIB1LRyGQB7S68FNtelriqrl93h5HrgHq
	 7t2dOGsJGVMttBMCtl90uzpq11hl4t75Hyzjp+7Bg2QggNg7eZYnv5Ls6oMkh4b3jXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GL0fl8uJr9QPa0iFk13bHxcSDT8WOTx+W9M4sfj47AM=;
	b=BqMszFg1shsYLaYrUtcHXsNYzagUKsFMhfxGdjuPRhhjv92CkxVrY5TRk1JaUK/4hSOF
	 3/y8izjJLCqBdQhKVetmQk39XC5A367TeCze3J14vKWBwI1oNSw/m/8W8T8ryg8OxL18J
	 5UobW0jBgGOAkw5odDMMn0lbrUC9TqDtL/GdY3FeM7SSynzQSiLAsSKifPuqbEPRjtKFf
	 0Rrdc8KXBPvsBxfYxryHd5chOKYgHWstCXuBBJYjYc5PZgVWHkbappjjhVGvl8LC31TBd
	 83QMA6xfJQ5IRtjwTLaNgPXneWp8rTh6Hg9WqxrogWqNXW9ApAjPjoR7pew4vwBWsEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fea6GR2x;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F36AE606A69B
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 10:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F36AE606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fea6GR2x
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so9845598a12.2
        for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 02:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627572; x=1799232372; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GL0fl8uJr9QPa0iFk13bHxcSDT8WOTx+W9M4sfj47AM=;
        b=fea6GR2xBxauaupdlDhl2nqOQ2K9Ifv2ilD5L50T/yrj4gq5Uo1zGBsNWQukxHw+GO
         ev/z50S8VLjVMD3SHX4Xn5MenPQnnHcAQ5MlGIIoRFndTK7L/mS2Jlxo6UmxU6WrpvpM
         5X6V6zX1GAJrgaib6QJNKl4sGKX/rz6EMAww5+wTGT1cmq9Uv8QRImyk1zjICh5lwm5o
         VyhPoKtDtbkPEsAh63O8bNi4Rj+P7h9ARqR665u3KKSCYS0iLB0+tYAspO64SQNvvIEE
         iI9PeBN0OF7/DHwKla/V2RQrGr4Nhj5t2VjvgRZ0gILdbZfIpKU0THymyArj1iwYqaKb
         t8fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627572; x=1799232372;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GL0fl8uJr9QPa0iFk13bHxcSDT8WOTx+W9M4sfj47AM=;
        b=Twbf4hAxIPdqYu8N+mpIOTAQ5zbKnBY1Lp0UtoRQFN+r+h4RZre9Am7wroU+RZaa+4
         fFJ8hCXUU7LJm8AD9lANWF3kltYgIpKZjOSCPTdKMA58aPe6oqZuv92g+bw9kQqcqgk9
         qH707gWeRsmKXRwdndPiAsm2UG/zLP1AIYWzEXImCbgoHS6EMxyLKX3dkK5DdARBWzFy
         70x30EeboY/ghhUDv2Vk5dltgzaj/lIsjSm+JCfCoGiz0dZ0eunUf0v69MrRTzCY1cxB
         I6hWb9icAMALvPs5Gq6Uq+ClZyEdFBBEKyPOpOaMJ8644OhKEH9ml3N8AIpNPpElUilV
         I+Zw==
X-Forwarded-Encrypted: i=1; AL+hErEfuMPCEA6JWMLqjkEPSPC1QSr3Vsy+ccxATJMB5OULLz9RpUvzz2mD7TdixF6LARlqgH+U8oqFqA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFAJMc6nZqtUDUZc8Y6G0X4ibFetGM5qho7xJWXGfT5IE9GkT69
	36ikKm9U4z8HyBTrV72X8z9+QQL/iXLzqY40dcuhoQPhVhHXGHh8cWQHjC/HZ579dKI=
X-Gm-Gg: AZFdTZdFjEpvbDEzNvb7/q/XPSiktMHRLrU+5PK7jymGIws10EeweOsrG7RynR4+ywt
	OMbCPZC5J5kUChvO0eobX15bLUIPdDYcOat4anjpWMzF0BCa/HIuyAw+BA+I8LXXz6LqPFI8FFd
	0rVUHEenc7na79NWmm0B5ucn7DF5UZBpRPsGDHWX3kZ0/j5xn8RszGwv2CX364Hh2UqxhGXpK16
	fmE4eWya9NQq1rfIPmWhOYz7YK52tLAt0MRE7uAWWSqwY6GpZQvmIUWlSm+5lxIWKxfAg5244gV
	qLy5xxyHkjLAh1dCJL6pwha0S/n3bkK44JudxEV0NPmUagH6I8t/CSse3ppmhjJpsU4gDN1Xzjm
	znJKkt2Gv5P3KaSFCTxsxjDRVkB02C2zZGfoQurU47uk7YwSPonsD56Knl9fnZaHpPahKVeNrZR
	wMTx42RI6nXFOetalGutex3npv0KNGo1TUxnHiTSpbpq3dKlT813wcT8OXaL9NA8u6RYU6lOBoO
	iDI68DXeudUmZAKB4M1eijuav0Uyv/ZhBmZs6IetZTIqa2gFJ7GOOsaWqMy67ZcEdvQp6L7bULT
	zcnMvBM/0iQPjHRqFX9oQ/EDBPrQklOZHJbNw02b+d2AO+fjx106ALbGR8TbxmjymoOovOOnh9Z
	41EIEZFag/tofUPQhi2+lZSNguAyJZdx1nBgkuIot
X-Received: by 2002:a05:6402:1cc5:b0:6c5:4c04:3919 with SMTP id 4fb4d7f45d1cf-6d300559a30mr13992457a12.43.1798627572422;
        Wed, 30 Dec 2026 02:46:12 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:09 +0000
Subject: [PATCH v10 8/9] pmdomain: samsung: implement domain-supply
 regulator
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
Message-Id: <20261230-gs101-pd-v10-8-634993bf6c3e@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Some power domains on Exynos are fed by a regulator rail and need
regulator control during power domain transitions. On Google GS101,
HSI0 (USB) is one example of such a power domain.

Fetch the optional domain-supply regulator during probe and manage it
with standard reference-counted regulator_enable() and
regulator_disable() calls. Enable the supply before powering a domain
on, and disable it on power-on error rollback and after powering the
domain off.

On power-on rollback, release the supply even if restoring the domain
off fails, logging a warning, so a runtime PM retry does not add a
second enable.

System resume ignores ->power_on() errors and marks the domain on
anyway, so after such a failed rollback the next successful power-off
triggers one unbalanced regulator_disable() warning.

In exynos_pd_power_off(), leave the supply untouched if hardware already
reads off, avoiding unbalanced regulator_disable() calls after a failed
noirq resume.

Once hardware is powered off, log and ignore any regulator_disable()
error so genpd stays aligned with hardware instead of leaving the domain
marked on and skipping ->power_on() on the next resume. Both cases can
leave one enable behind, which keeps the rail on.

If a domain is already powered on at probe time, enable the supply
after parsing the DT access-controller resource and before issuing the
probe SMC. This keeps the regulator reference count balanced across
regulator_late_cleanup() and the first power-off without toggling the
rail on DT validation errors, and probe unwinds it on later failures.

On driver removal after pm_genpd_remove() succeeds, power off a
non-always-on domain whose genpd status is still GENPD_STATE_ON before
devm_regulator_release() calls regulator_put(), so the supply is
disabled cleanly without cutting the rail under a live block.

GENPD_FLAG_ALWAYS_ON domains, domains whose power-off fails, and
domains where pm_genpd_remove() fails leave the rail enabled on remove.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 93 +++++++++++++++++++++++++---
 1 file changed, 85 insertions(+), 8 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 2aa3ad6cb3fe..8fcabced3243 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -24,6 +24,7 @@
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
 #include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
 #include <linux/slab.h>
 
 #define EXYNOS_SMC_CMD_PREPARE_PD_ONOFF		0x82000410
@@ -46,6 +47,7 @@ struct exynos_pm_domain_config {
 struct exynos_pm_domain {
 	struct regmap *regmap;
 	struct device *dev;
+	struct regulator *supply;
 	struct generic_pm_domain pd;
 	struct of_phandle_args parent;
 	const struct exynos_pm_domain_config *cfg;
@@ -134,11 +136,41 @@ static int exynos_pd_set_power(struct exynos_pm_domain *pd, bool power_on)
 	return err;
 }
 
+static int exynos_pd_regulator_enable(struct exynos_pm_domain *pd)
+{
+	if (!pd->supply)
+		return 0;
+
+	return regulator_enable(pd->supply);
+}
+
+static void exynos_pd_regulator_disable(struct exynos_pm_domain *pd)
+{
+	int ret;
+
+	if (!pd->supply)
+		return;
+
+	ret = regulator_disable(pd->supply);
+	if (ret)
+		dev_warn(pd->dev,
+			 "failed to disable supply for power domain %s: %d\n",
+			 pd->pd.name, ret);
+}
+
 static int exynos_pd_power_on(struct generic_pm_domain *domain)
 {
 	struct exynos_pm_domain *pd = to_exynos_pd(domain);
 	int err;
 
+	err = exynos_pd_regulator_enable(pd);
+	if (err) {
+		dev_err(pd->dev,
+			"failed to enable supply for power domain %s: %d\n",
+			domain->name, err);
+		return err;
+	}
+
 	err = exynos_pd_set_power(pd, true);
 	if (err)
 		goto err_power_off;
@@ -154,7 +186,12 @@ static int exynos_pd_power_on(struct generic_pm_domain *domain)
 	return 0;
 
 err_power_off:
-	exynos_pd_set_power(pd, false);
+	if (exynos_pd_set_power(pd, false) && pd->supply)
+		dev_warn(pd->dev,
+			 "disabling supply for power domain %s after failed rollback\n",
+			 domain->name);
+	exynos_pd_regulator_disable(pd);
+
 	return err;
 }
 
@@ -173,9 +210,10 @@ static int exynos_pd_power_off(struct generic_pm_domain *domain)
 	}
 
 	/*
-	 * Skip the EL3 save SMC and power-off write if the domain is already
-	 * physically off (for example after a failed noirq resume or failed
-	 * rollback), as EL3 must not access an unpowered block.
+	 * Skip the EL3 save SMC, power-off write, and supply disable if the
+	 * domain is already physically off (for example after a failed noirq
+	 * resume or failed rollback). EL3 must not access an unpowered block,
+	 * and a failed power-on no longer holds domain-supply.
 	 */
 	if (!(val & pd->cfg->local_pwr_cfg))
 		return 0;
@@ -202,6 +240,14 @@ static int exynos_pd_power_off(struct generic_pm_domain *domain)
 		return err;
 	}
 
+	/*
+	 * The domain is powered off at this point, so log and ignore
+	 * regulator_disable() errors. Returning an error here would leave
+	 * genpd marking the domain on and cause it to skip ->power_on() on the
+	 * next resume.
+	 */
+	exynos_pd_regulator_disable(pd);
+
 	return 0;
 }
 
@@ -395,6 +441,15 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	pd->supply = devm_regulator_get_optional(dev, "domain");
+	if (IS_ERR(pd->supply)) {
+		if (PTR_ERR(pd->supply) != -ENODEV)
+			return dev_err_probe(dev, PTR_ERR(pd->supply),
+					     "failed to get domain supply\n");
+
+		pd->supply = NULL;
+	}
+
 	/*
 	 * Some Samsung platforms with bootloaders turning on the splash-screen
 	 * and handing it over to the kernel, requires the power-domains to be
@@ -409,17 +464,23 @@ static int exynos_pd_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "failed to read status\n");
 
 	on = val & pd->cfg->local_pwr_cfg;
-	if (on)
+	if (on) {
+		ret = exynos_pd_regulator_enable(pd);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "failed to enable domain supply\n");
+
 		exynos_pd_probe_access_controller(pd);
+	}
 
 	ret = pm_genpd_init(&pd->pd, NULL, !on);
 	if (ret)
-		return ret;
+		goto disable_supply;
 
 	ret = of_genpd_add_provider_simple(np, &pd->pd);
 	if (ret) {
 		pm_genpd_remove(&pd->pd);
-		return ret;
+		goto disable_supply;
 	}
 
 	if (of_parse_phandle_with_args(np, "power-domains",
@@ -441,6 +502,11 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, pd);
 	pm_runtime_enable(dev);
 	return 0;
+
+disable_supply:
+	if (on)
+		exynos_pd_regulator_disable(pd);
+	return ret;
 }
 
 static void exynos_pd_remove(struct platform_device *pdev)
@@ -468,9 +534,20 @@ static void exynos_pd_remove(struct platform_device *pdev)
 	of_genpd_del_provider(np);
 
 	ret = pm_genpd_remove(&pd->pd);
-	if (ret)
+	if (ret) {
 		dev_err(dev, "failed to remove power domain %s: %d\n",
 			pd->pd.name, ret);
+		return;
+	}
+
+	/*
+	 * pm_genpd_remove() cancels power_off_work without powering the domain
+	 * off. Power off a non-always-on domain before dropping its supply so
+	 * the rail is not cut under a live block.
+	 */
+	if (pd->supply && pd->pd.status == GENPD_STATE_ON &&
+	    !(pd->pd.flags & GENPD_FLAG_ALWAYS_ON))
+		exynos_pd_power_off(&pd->pd);
 }
 
 static struct platform_driver exynos_pd_driver = {

-- 
2.98.0.rc2.307.g244b56dba8-goog

