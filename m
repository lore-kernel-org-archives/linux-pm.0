Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273749;
	b=ZV5q1vyNOb/+EqlUNhSI3Fc9M8Ut7XWL9Ven7KRoblyxIXXgdFMSN56OiAR6DBsC7S1P
	 wh/tD3ChORRl3LWHCTcXl6toGhaWAsCAtasjTJzqKEN/xq+qO6PqflPVWFWUmMekp5Prx
	 B1Uxvwq53vbShCPc9Dro6Asj9qOAS3HGKPWFekOgmYZiuaEcqVXyLTGbBtT6e81Wd/9/N
	 Ds+e/w5OUvkL2kR1dleeDVenhWNkIN4idXxBtyNPMt1qOaoQyiWabL83Wd6BT6Dw+SBAj
	 tthP6XO2zD0TDumFG10w2RfoyBLMbAOMvcKkPiZhJ1Q45MxSPYaI6hOAekYZu+7i+IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JQXfTE3nc/cGsS2mBZwI25DRJrHodUNkceKig9SuVJ8=;
	b=d/NogxUsH0jWEI7cGtFGbQzoQDZWa4vKhIjS/GiOXxqfNChMDfvp6okjqtq137f0k1wI
	 1PfMjIUm5oYR3ua0XcCIzOwdI3OWh9ANQd1O22ciLIxYVIygJvYBC0h8SP4utHR8L8uVG
	 s14FiPyxBVcafokIYUMkg9J/+bwk1uOu5yil116ol8VHUgRzN8FI3YYTxygOdbbT1gOia
	 YeBNytYctvo+S1re9x4H2NuZpr6lDhnRZNkoj03WvmOAIn6iikbU9ja+8lDF6wPjh4kxn
	 LlU97HiS2P0CBOGZegcMAr7lbwuncbrZ++AbHHRRaylPm5liQ/5v4N5Q2bo+Y2Y3Ujw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eHhDKDal;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35FF606A690
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 08:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A35FF606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eHhDKDal
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso4395787a12.1
        for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 00:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273747; x=1798878547; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JQXfTE3nc/cGsS2mBZwI25DRJrHodUNkceKig9SuVJ8=;
        b=eHhDKDalTCs74KTCvUAWwUqQVhgRwK2lfFXH+0Nz+9KmcMZgHFLcODfYzhic7q3GV6
         nScQZErepy45JWeuZ7/RGWc8lbKkD9Qshfnp/ePZL3EnvgVSsYbs13W9ihkSRQ5aZgNJ
         S+7ll61SoJjja5hZqbh5BnS9jY1qDJXC3iM1zh1MKV8VEqnK2YX2EnGID4yz2MQ++Mzl
         eySYphI6pPaxHTYx4aGIi3UjKcl0p5QRaTiwC2JKr0yPfLAORT0shlIgsbs5cPtmau6J
         k7aa+eD0aGflS0IMSCnf6TGbT+MBlcuuqnsTSOXBzPLFleNcMSnzrEXy1Mlynbt+55rg
         w4fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273747; x=1798878547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JQXfTE3nc/cGsS2mBZwI25DRJrHodUNkceKig9SuVJ8=;
        b=Kjtv4ttR6lL39tOV4SAaYIhDmb4NUfN5oHOW6qGSeY8bdZiMCS25BugU2dZcDGL44N
         mOYMR6Mho0dGsCr7GZiFFkvsoCn2hpMMfHIjC7ABvzYpnTp6t4x5Osydx1agNLasph7c
         vCarwqz6varbt7/wgVyzDDjCTwqFArU+kXXA6/VaXZuJLrzg/tO4Io1e1+QQfTqiRzgC
         8rjF2sGrBHKobAZ87lR8Aq1xGRHdKRVReJ4o1fQEwxAKMkMB8fQaGtI7Nd8HAg6m/fDA
         WP4U/8lCbkbhrANExLucjA54WYxxuO3KJU2OSU5y4c+4rZ8spTMI142XihlntVXNU9iX
         VsSA==
X-Forwarded-Encrypted: i=1; AL+hErF2jHjku85ASgwHyDnKFEbup0TrVPROEN2dKKvER7oVg58DkKCKEg6myPO3O3SaWo02mh1SKpk5rg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHOAUxKGdo94EzTWGTmMMkpUiuYU6sdIHIJTfzZImSZvYRAnlcm
	Di/LALl1DCOIznNQ7ZFzSIhyiznr4/SbN/wwaWu7I71LeZBYHvEoCXpMeS/xpyZcTmri0WTGhzO
	JQW+jbXM=
X-Gm-Gg: AZFdTZfDgVmS83xNvPKZFmntPIfojbFb5CL8Gjt8gdOud/O2PZfFhOkj3RhNBGl0w19
	uOrFVMGhha61QF6CUHhBuRxzG6baPSDmv15fCQTSGfByv4i9sEhIBK2LEPeSmXMRgK/Oa/uY8dR
	HgZAnxMycQtxtYJax9uAw8sSw+zMI7b5CJpOHaPtFYFIpwkBKEypUARrs4rTKXWApq+LGppsIoC
	FXV4rX/R4xAGvO4tSIa77ldARMyYMrBOkJFICALglyMWnQ40FN+r8s11TL8xOjflgYe4Ce7tbw6
	EXgWFWvJxy91WMw10h2PHFMeTTxwG471dvvWzQJlXHBXiwU7nC/zneW3cY/3BfA+GzXjvdYHvxV
	eNojNJKznSwoh4spbBVxMG34tx+RA+r/+92bdsaQd74oKhLebbh09jpgdYxBTlQXi3NP4Hkarwc
	GNbiGgj6zw4B+Ty4gJTAFGES1Y4v1CtAguCy1obzTYW+jypF8c8T6F5+HGjNGJGKqJvmrq/ixmE
	echM4JSHlzAQADrFR7ULdwtzbjb3Da6L68dzI6DbgrsNcyRBTHeEUXMsgShzusd8GAYYTq650qt
	5ivvEvC0Zv+zIpHNzRjb5snWQfBFi56BvBTvhXsuy/u4xXhuer2MJCEKPS4/Tw9tuYRZM/K9KEm
	lDb7UwAwXhtkH8FAsjimgkzrnfMSktUAKMzNQQCE=
X-Received: by 2002:a05:6402:280d:b0:6ca:e1c7:2d46 with SMTP id 4fb4d7f45d1cf-6d2fcc619f5mr7069978a12.3.1798273747064;
        Sat, 26 Dec 2026 00:29:07 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:06 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:28:57 +0000
Subject: [PATCH v9 4/9] pmdomain: samsung: implement remove callback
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
Message-Id: <20261226-gs101-pd-v9-4-82aed26e3e52@linaro.org>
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

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 41 ++++++++++++++++++++++++++--
 1 file changed, 38 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index dabab5c9d461..3005364fc8f5 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -33,6 +33,7 @@ struct exynos_pm_domain_config {
 struct exynos_pm_domain {
 	struct regmap *regmap;
 	struct generic_pm_domain pd;
+	struct of_phandle_args parent;
 	u32 local_pwr_cfg;
 	u32 configuration_reg;
 	u32 status_reg;
@@ -223,21 +224,55 @@ static int exynos_pd_probe(struct platform_device *pdev)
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

