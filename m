Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627572;
	b=oY0rJugarA6EoopNUMCPvSklDGUSciUF7w94EJPA40l3ybaDA1E1a3R5rTBoflrZyzP8
	 i6WnLqOltjCNFKtH1nQAbSSoadg5yhMyvsJ/vYwi9tQMA3msef7iBb2Vqq5VA/crN6cXe
	 zTzh7blXzwwN+RjN3fmY3MykJMgPJ6Zjfy4pukA1MQflSupzmtFt2EpA2VXz7BSkE1hjQ
	 idk4ajZ9IlspNLcZmWfVzow8NM7clttUOaSenCRa9LGJV18Hb31c1yPxuOhwf7EAegi2I
	 QYo5YnqmCTr2s4/NrpAmgi6yIdfkVDekU2/D0rlHYYNkKL87hFqRAtKUTy4Qab3ZhPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=aSKXRZqxcLiLu7Y6UDWxJLlMMyHFIPU2W6YQwBe1xts=;
	b=SdTSnG6iGTXaEF8m3hYyTZcLd9xQFf29/9p6pnpZbyC71Sh0bfhnD2ON/qc7IZyg8OQf
	 ZrnsPoP8zh0QC489KWh2u7JlGs9r75GcSP1C4JKW2DxxJnrqNy7ZmM0s7e/gkKplbhEY3
	 te5pqals9XsHRcofM4nWJ3CP0Oe0NjMrwuVslbbGzm7TzUU1NWke9w1XFuWX8ecD1305d
	 r36MrK4SZUte71SIIFgqdYyQdP5ni3ogJZim4VfWl1YvpicbNcXBndajKMp1BMCDvzNPT
	 OSIopT4tYQETSHFPsTEFHB2XqUC4x/LoqOlfa/196LHA8AQaFtk/7LK6bDmZseMbWZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kdpRrlUr;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1601606A693
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 10:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1601606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kdpRrlUr
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so9224361a12.3
        for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 02:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627570; x=1799232370; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aSKXRZqxcLiLu7Y6UDWxJLlMMyHFIPU2W6YQwBe1xts=;
        b=kdpRrlUrR3htjT7KKRy0e7I+XtaCOsogONLGKlceiPPUgX1888hNrO2qCaNxnaMSBa
         hs0B5l9QGgbycojfoGyadLvi5XSOzyJm56rVHSJsm+NA446MlSXdn0Sw1Ggk4LT5GHcu
         idzpuqftvSI3AZyuIXyPr2d3oPf0EV5S+PMHv8qK8c+2y2HQFhroVjZbl/RiX2lSHdC+
         uNVaVlE90zWVxKkF4Vm7ult43m/HqK1ZqwbL3UTUhfUEkbEX7SRxcMkIu7YA4YSdCzJa
         WW/KstRhALPGFxhS1cHUCgdbX4rXUwuFhL44QVM/rhWGonLFBuFK6KO0GY6qhEHaa70g
         gVIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627570; x=1799232370;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aSKXRZqxcLiLu7Y6UDWxJLlMMyHFIPU2W6YQwBe1xts=;
        b=TFAca3zP59SdL8dDfRbbyqwHhXswMOssonN8EPLpFHuZePKCg7jfbtVRe6WPSlZAAF
         rjJU3/86YvGIOAoTraxOyt7CtiIciCKWyfW3rCEy1IgewSGauPtXYPyTL0zZGLmqtMAR
         fA+J38XtX+AGTYW55qCpX5iqAxLJazgKeXnsOMThxg5vPswhmW6lUayjfyp3O+EkQSS+
         VlJZzt8iSTiiLIO31KNZWalHYFsax5RDfQK9dD7atlfluR1t8Mk36IXPuUFPcYHyPeMf
         jy1wdTIW8GJmH5pkwJXbF5Uue0hqFhCyvcCf7tUajdIJz3NURDT58wiuInEULuZieyvH
         V4mg==
X-Forwarded-Encrypted: i=1; AL+hErGvpP5LXvSbS/Eia3pIEZ7c4qGVO4ivEjBpmZ9bliy46VB9avl8zcOwQigHYY3G3D14gEXQcrFAdg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF3OHbwHYQQW88Ih24YcQyWWDFPtrFzZPvV16btiFp9296mTsFo
	guIkO/tFlKBwLTBIOpJtjZfJxQEP0Qxunls0bji0JxDIZaGOi+X7x5TnmKrIwVTETH4=
X-Gm-Gg: AZFdTZe/0VeSguscNZstd2UEEVsyA8Iqz987xpCvoegBMF1bBUkvB5ay7mX0rLX5Rme
	Nhcbmc4T4qgnxOH+foLd5+oNGKQiqIcApmVXOTnxtiVY7r0DC+9Osnfpix7nOGAu6w7d9zRM7Ol
	TDqJj9Z+xKotgeMsPrCWFLmPRzhvYmIJAGbXkOPTFeQBNdU3mNQhJKXxbgl5qRjR7ul93TIDuM1
	vuC8us4H0E63A3HfXPfFO+YA/UtooGLe903rc0yrzgD+qu39I2sTrXnA9oPC0x1tFMrMHAGK4cI
	exyvFzbxHavLf7rgQj8Y6w9e8DuxnNvaFoQWPCzUs8pBgBWsH4YZcORKtkmOPJCqMad+AubD1He
	YtQlXe7T/cBDMzuV/0JRohpnc2DoexabZaMHBvOaTkKAvUx+HXFL85fDEyb7sm0e+/xzRzPCdUs
	PZmJ1CTrh0SUL8aYNL3AH0/inxlpI3oKsTajxHuTfLFUcCRmo6n6hUVRZC8VwLxGtIcLrIDRH1q
	+VpVyBkQDViJcEnoV0jmeKZ/2hB/QWvSYk3UIEzH8OWHwqGs++8ehwq/MJulVIbuwFc1uBNDSVV
	dh9Rapj9roSR/Pfo37IyZhSCfT+DnoXx8ZHLQ/6I4jezgUnyDk8D4t2hEN/0swVRzuRDQUKhtFP
	nuJ6tYd9azXk4M9xTnWO/F1/PCuVgLL+Ga5Ko51A=
X-Received: by 2002:a05:6402:440d:b0:6d5:f25d:411a with SMTP id 4fb4d7f45d1cf-6d5f25d44f4mr9426761a12.41.1798627570210;
        Wed, 30 Dec 2026 02:46:10 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:06 +0000
Subject: [PATCH v10 5/9] pmdomain: samsung: implement remove callback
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
Message-Id: <20261230-gs101-pd-v10-5-634993bf6c3e@linaro.org>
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

Exynos power-domain devices have no platform driver remove callback.
Existing samsung,exynos4210-pd and samsung,exynos5433-pd nodes sit
directly under soc, so they are never removed through a parent driver.
In preparation for Google GS101, where power-domain nodes are populated
as children of the exynos-pmu device via devm_of_platform_populate(),
unbinding that parent device removes its children and releases
devm-managed struct exynos_pm_domain while its generic_pm_domain, OF
provider, and subdomain link stay registered, causing a use-after-free.

Although exynos-pd sets suppress_bind_attrs, that only blocks direct
sysfs unbind of the power-domain device and does not prevent removal
when a parent device is unbound.

Implement a platform driver remove callback that disables runtime PM,
removes any registered subdomain link and releases the parent node
reference, deletes the OF genpd provider, and removes the genpd. Keep
devm_kzalloc_obj() for struct exynos_pm_domain and log an error if
pm_genpd_remove() fails, matching the standard pmdomain teardown
pattern. With the default enforcing fw_devlink, consumers are unbound
first so pm_genpd_remove() succeeds (this does not hold under
fw_devlink=off or fw_devlink=permissive, or with unmanaged consumers,
where parent- or devm-owned resources are still freed on unbind).

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 41 ++++++++++++++++++++++++++--
 1 file changed, 38 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 1487f3021b86..7c0237aae31c 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -34,6 +34,7 @@ struct exynos_pm_domain {
 	struct regmap *regmap;
 	struct device *dev;
 	struct generic_pm_domain pd;
+	struct of_phandle_args parent;
 	u32 local_pwr_cfg;
 	u32 configuration_reg;
 	u32 status_reg;
@@ -227,21 +228,55 @@ static int exynos_pd_probe(struct platform_device *pdev)
 		child.np = np;
 		child.args_count = 0;
 
-		if (of_genpd_add_subdomain(&parent, &child))
+		if (of_genpd_add_subdomain(&parent, &child)) {
 			pr_warn("%pOF failed to add subdomain: %pOF\n",
 				parent.np, child.np);
-		else
+			of_node_put(parent.np);
+		} else {
 			pr_info("%pOF has as child subdomain: %pOF.\n",
 				parent.np, child.np);
-		of_node_put(parent.np);
+			pd->parent = parent;
+		}
 	}
 
+	platform_set_drvdata(pdev, pd);
 	pm_runtime_enable(dev);
 	return 0;
 }
 
+static void exynos_pd_remove(struct platform_device *pdev)
+{
+	struct exynos_pm_domain *pd = platform_get_drvdata(pdev);
+	struct device_node *np = pdev->dev.of_node;
+	struct device *dev = &pdev->dev;
+	int ret;
+
+	pm_runtime_disable(dev);
+
+	if (pd->parent.np) {
+		struct of_phandle_args child = {
+			.np = np,
+			.args_count = 0,
+		};
+
+		ret = of_genpd_remove_subdomain(&pd->parent, &child);
+		if (ret)
+			dev_warn(dev, "failed to remove subdomain %s: %d\n",
+				 pd->pd.name, ret);
+		of_node_put(pd->parent.np);
+	}
+
+	of_genpd_del_provider(np);
+
+	ret = pm_genpd_remove(&pd->pd);
+	if (ret)
+		dev_err(dev, "failed to remove power domain %s: %d\n",
+			pd->pd.name, ret);
+}
+
 static struct platform_driver exynos_pd_driver = {
 	.probe	= exynos_pd_probe,
+	.remove	= exynos_pd_remove,
 	.driver	= {
 		.name		= "exynos-pd",
 		.of_match_table	= exynos_pm_domain_of_match,

-- 
2.98.0.rc2.307.g244b56dba8-goog

