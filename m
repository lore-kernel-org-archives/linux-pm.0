Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273754;
	b=G2EOM264NllyDCMaA5JFjP3ygclWjEXCMSTmrsn7Pl7YvJTLKFEP7EWZmA8OrYBeyNaS
	 20ay6VJoEtwY4koQcAHOh/ybXfkcMb7YAOYf8VkBDkOGfaXNqrvtJwqTOhyhqCsRbiy/0
	 XLMVS1GF8zjxNuUa+FaUaY31hUXMn+cT59WsW+4GPFZsMzEv/V1CoYnWfBjQf6Pq9uGWz
	 jKp/7Dj9UK36Dl50XGbukTiOxDFWoTZXITUb+k3qk8bdZl1vmAg9J8n3h8U31yigdQewy
	 VSIWW72gK2LchoY8drkjCRTZilYvXqHU/zuTcvNKFD0EF4/antioeJbWxTyJUJu0y9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GIWPJlmN8YFUjaPGhVap560gbyM0TtkDWcN3RyUPnBA=;
	b=0Yz40LRUEmm9aowXoStQb20RAK0F7Un/Ma5TTBNyGNdzBLEb5yvnNxy9vDZMJvU8umjG
	 9BVdnlhL4JBmw7kHGpIVwDkcD6EuhlMNioDjq0zSTK3Wt6ZnLt/shzBFXw8dsvSwmkW3x
	 ScSrm7ptd2GQ/eXyK4/W2pXUTKNJ1JTbxsr1YPBfU9F7m7QBxORuGJXlxGBuXGNkgBgxO
	 WumgeQRhlckA5Ep8xM/NVyejFbjm8thXZViSY3n1qHWZB2sZnS4D3mEasj/6jjMIs1NJd
	 fVOZPh+kZRIPlgHjdS0qp2lx2gM4p5jvUOj5yVppnlpu0zpP/y/ZRWDebkJJTh0DfaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FMg9R95F;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704A6606A327
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 08:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 704A6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FMg9R95F
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d2903075dbso3381875a12.3
        for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 00:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273752; x=1798878552; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GIWPJlmN8YFUjaPGhVap560gbyM0TtkDWcN3RyUPnBA=;
        b=FMg9R95FWCvWopuRjcp1tam67uw3C3DXPnLdOsJ5GlQhdUp0QrXFV3SEYldh4hhgXX
         168KqtZzcC0EAJ3GFqRmmdEQGhrOTRf9IhPede84krXZoYOd5BgrDo7i6Dz+2X8sC7Dz
         /+JIw3mJXdUGXyPujCrNqgvTOdHROUhaM+qxaBQixNjs8OxPUEGN7vfY5oYCDRr05cfU
         zMmI/n3BMskC27HkxELC4yZfr2W10i9RkLF8lxmvzAFTE5uwX2EOGnXbxb7rPO6tdBjh
         0FoE6wAe/1+wuxnwcwnjviJKJpvpDQC/b/K8rUNwZ/nPcfcmNQXeCPwu0LLo5mN4MWWl
         VRBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273752; x=1798878552;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GIWPJlmN8YFUjaPGhVap560gbyM0TtkDWcN3RyUPnBA=;
        b=qcDHXlF0mHJHQlURe9bDHHLuOEsLKb1+kx7Cp6wlYX5SqZy4pwh1Yww6IkBPL/Bz45
         yRpMUA/lqEt0O9d+Ndp77BUC44Ls5OUDevyRiDTEdxdMVQE4kNCygz4nIhNXsSMx2wOe
         PyolHubZepQuQC5rkwvjnbenIlwR2TuPx2NcFcVC1wHPR9iAVmPiNfxQ2yOkTmmLa5o2
         5SoBbZNQV41imUXm/fi7lbIf5+qlGpRVlp0bWUhyJ+W9J2R0v3CFNASpDg6nN6Zf/HsF
         WjC2iHabpNqQ7+7o84ZC5/cTYnggPrbGOkcHHVd8StLHQqz1OOpFMCGq2f2klrc1lT7n
         NVMg==
X-Forwarded-Encrypted: i=1; AL+hErFXxVXrJD7ryT1in+ibxMXqpblXN57fn2hkUjVrwEU0sJKNCOGqqHqMlggYgw8d0O6GjR+76mQNOg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGtkZJz5z2kQrvd0YK/aBjbbgu9S2iWY9VbC6RMUODTUUFy0Iu4
	V5/a/CZ8EphuloGl0QMZzeve+N2lJ6Nd1zdMXv+r42tmqiBlCIfCpnjM7Q/xmXn+jR3o3x3mi/1
	lpi9RNt8=
X-Gm-Gg: AZFdTZdt76WDpA3TfI5eVYoAs7wSEWhmOPlxORIm9B8zaH8PQAb3ntQb5YGGhNd/k3d
	nKxNb2ZF9meQ0lsPnlGj5sZJFwYGjsRzAgLq9dDay/vpr2pl1FRq9QfEHD7jfcn2U9d7qbapQdL
	rAiMfhRdIsw7vJsTn8nflKLgFBVgK3T2C6IsXeBsz6jS2sncUNpxn63jR0tvgCKc6Dt1i2eteUs
	9AIRcQRsf5fk0uQwKKkM2SCZe9SlY9QYb8N1PBhpGHpg0CU9v8H4h18tRt0pIBqUMr9WYzS7K8x
	NcKKIRwnV8+QoBcaM/MW1BY7jUtXdgHJCERMgrOBVLbJkFPJyMq5+AU1vZH4DNlMlVF1uF9V2uh
	x8zKNNePmsHssz7r37NM5zkzdewPeWnIt5cEkKMJ8vMbWtfH/Tg6XkNMEWKXBgkXfsNwsUeHFgc
	iegnNF050mLWZxUKaUKOsOKIlUJ15qF6wlxVxfzes75t3yr6fhAeafItJKzJupcjAQXh6w7X5q8
	aMlFO0YPLxQvuqAGqxL/s8mCSwunt4epSo4jUmrzTTlR5iX+xHhhYcD9qLE/sl5cjV642SH/wnb
	gPke+ug4T1prA7UkzZynWinTrpmrJ9Gjl3AfYmW7h1y68IylQcXl0M0TxsqAPEgRBML/0Vk6P91
	luauehbklcb90ApGvfelida2zTyQxj7PP5kyNuQ4=
X-Received: by 2002:a05:6402:5c9:b0:6d2:1dbf:49eb with SMTP id 4fb4d7f45d1cf-6d2ffabd5f0mr7128889a12.23.1798273751775;
        Sat, 26 Dec 2026 00:29:11 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:10 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:29:00 +0000
Subject: [PATCH v9 7/9] pmdomain: samsung: implement SMC to save / restore
 TZ config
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
Message-Id: <20261226-gs101-pd-v9-7-82aed26e3e52@linaro.org>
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

Newer Exynos platforms have a Distributed TrustZone Protection Control
(DTZPC) linked to each power domain. It controls access permissions to
various registers from secure and non-secure world. An SMC call is
required to instruct the firmware that the power domain is about to be
turned off and again once it has been turned on, so the firmware can
save and restore the DTZPC configuration. Without this, register access
after a power cycle causes an SError because the PoR configuration does
not allow non-secure access.

Neither the requirement for the SMC call nor its arguments are specific
to GS101 (Exynos850 uses the same interface [1]), so prefix the new
macros with EXYNOS_.

On GS101, this SMC call is not implemented for all power domains (for
example HSI2 / UFS). Parse and validate the DTZPC resource during probe,
then probe the save SMC when the domain is already powered on and mark
the domain always-on if the firmware reports the SMC or domain as
unsupported (-ENOENT or SMCCC_RET_NOT_SUPPORTED).

Split exynos_pd_power_on() and exynos_pd_power_off() around
exynos_pd_set_power() so error rollback handles each direction safely.
In exynos_pd_power_off(), read the hardware status register first and
skip both the EL3 save SMC and the power-off write if the domain is
already physically off (for example after a failed noirq resume or
failed rollback).

On power-off failure, attempt to restore the domain on before invoking
the EL3 restore SMC, and skip the SMC if restoring on fails so EL3 does
not access a potentially unpowered block. On power-on or restore-SMC
failure, attempt to restore the domain off so the configuration
register is not left asserted. This power-on and power-off rollback
also applies to failure paths on existing samsung,exynos4210-pd and
samsung,exynos5433-pd domains. Call exynos_pd_set_power() directly on
the legacy exynos4210-pd splash-screen reset path, and add a
to_exynos_pd() helper to avoid repeating container_of().

Link: https://lore.kernel.org/all/20230308233822.31180-4-semen.protsenko@linaro.org/ [1]
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 192 +++++++++++++++++++++++++--
 1 file changed, 178 insertions(+), 14 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index a0e42943624c..2aa3ad6cb3fe 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -9,6 +9,8 @@
 // conjunction with runtime-pm. Support for both device-tree and non-device-tree
 // based power domain support is included.
 
+#include <linux/arm-smccc.h>
+#include <linux/container_of.h>
 #include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/io.h>
@@ -17,15 +19,24 @@
 #include <linux/mfd/syscon.h>
 #include <linux/minmax.h>
 #include <linux/of.h>
+#include <linux/of_address.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
 #include <linux/regmap.h>
 #include <linux/slab.h>
 
+#define EXYNOS_SMC_CMD_PREPARE_PD_ONOFF		0x82000410
+#define EXYNOS_GET_IN_PD_DOWN			0
+#define EXYNOS_WAKEUP_PD_DOWN			1
+#define EXYNOS_RUNTIME_PM_TZPC_GROUP		2
+
+#define to_exynos_pd(gpd) container_of_const(gpd, struct exynos_pm_domain, pd)
+
 struct exynos_pm_domain_config {
 	/* Value for LOCAL_PWR_CFG and STATUS fields for each domain */
 	u32 local_pwr_cfg;
+	u32 smc_offset;
 	bool use_parent_regmap;
 };
 
@@ -37,25 +48,56 @@ struct exynos_pm_domain {
 	struct device *dev;
 	struct generic_pm_domain pd;
 	struct of_phandle_args parent;
-	u32 local_pwr_cfg;
+	const struct exynos_pm_domain_config *cfg;
 	u32 configuration_reg;
 	u32 status_reg;
+	phys_addr_t ac_pa;
 };
 
-static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
+static int exynos_pd_access_controller_power(struct exynos_pm_domain *pd,
+					     bool power_on)
+{
+	struct arm_smccc_res res;
+	int ret;
+
+	if (!pd->ac_pa || !pd->cfg->smc_offset)
+		return 0;
+
+	/*
+	 * DTZPC PCLK is managed by hardware auto clock gating via its
+	 * Q-channel on register access, so this driver does not need to
+	 * explicitly enable the clock before issuing the SMC.
+	 */
+	arm_smccc_smc(EXYNOS_SMC_CMD_PREPARE_PD_ONOFF,
+		      power_on ? EXYNOS_WAKEUP_PD_DOWN : EXYNOS_GET_IN_PD_DOWN,
+		      pd->ac_pa + pd->cfg->smc_offset,
+		      EXYNOS_RUNTIME_PM_TZPC_GROUP, 0, 0, 0, 0, &res);
+
+	/*
+	 * EL3 returns 32-bit errno values zero-extended in res.a0 (for
+	 * example 0xfffffffe for -ENOENT), so truncate to a 32-bit signed
+	 * int before checking error codes.
+	 */
+	ret = res.a0;
+	if (ret == SMCCC_RET_NOT_SUPPORTED)
+		return -EOPNOTSUPP;
+	if (ret > 0)
+		return -EIO;
+
+	return ret;
+}
+
+static int exynos_pd_set_power(struct exynos_pm_domain *pd, bool power_on)
 {
-	struct exynos_pm_domain *pd;
 	u32 timeout, pwr;
 	int err;
 
-	pd = container_of(domain, struct exynos_pm_domain, pd);
-
-	pwr = power_on ? pd->local_pwr_cfg : 0;
+	pwr = power_on ? pd->cfg->local_pwr_cfg : 0;
 	err = regmap_write(pd->regmap, pd->configuration_reg, pwr);
 	if (err) {
 		dev_err(pd->dev,
 			"Regmap write for power domain %s %sable failed: %d\n",
-			domain->name, power_on ? "en" : "dis", err);
+			pd->pd.name, power_on ? "en" : "dis", err);
 		return err;
 	}
 
@@ -72,7 +114,7 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 		unsigned int val;
 
 		err = regmap_read(pd->regmap, pd->status_reg, &val);
-		if (err || (val & pd->local_pwr_cfg) == pwr)
+		if (err || (val & pd->cfg->local_pwr_cfg) == pwr)
 			break;
 
 		if (!timeout) {
@@ -87,19 +129,80 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 
 	if (err)
 		dev_err(pd->dev, "Power domain %s %sable failed: %d\n",
-			domain->name, power_on ? "en" : "dis", err);
+			pd->pd.name, power_on ? "en" : "dis", err);
 
 	return err;
 }
 
 static int exynos_pd_power_on(struct generic_pm_domain *domain)
 {
-	return exynos_pd_power(domain, true);
+	struct exynos_pm_domain *pd = to_exynos_pd(domain);
+	int err;
+
+	err = exynos_pd_set_power(pd, true);
+	if (err)
+		goto err_power_off;
+
+	err = exynos_pd_access_controller_power(pd, true);
+	if (err) {
+		dev_err(pd->dev,
+			"SMC for power domain %s enable failed: %d\n",
+			domain->name, err);
+		goto err_power_off;
+	}
+
+	return 0;
+
+err_power_off:
+	exynos_pd_set_power(pd, false);
+	return err;
 }
 
 static int exynos_pd_power_off(struct generic_pm_domain *domain)
 {
-	return exynos_pd_power(domain, false);
+	struct exynos_pm_domain *pd = to_exynos_pd(domain);
+	unsigned int val;
+	int err;
+
+	err = regmap_read(pd->regmap, pd->status_reg, &val);
+	if (err) {
+		dev_err(pd->dev,
+			"failed to read status for power domain %s: %d\n",
+			domain->name, err);
+		return err;
+	}
+
+	/*
+	 * Skip the EL3 save SMC and power-off write if the domain is already
+	 * physically off (for example after a failed noirq resume or failed
+	 * rollback), as EL3 must not access an unpowered block.
+	 */
+	if (!(val & pd->cfg->local_pwr_cfg))
+		return 0;
+
+	err = exynos_pd_access_controller_power(pd, false);
+	if (err) {
+		dev_err(pd->dev,
+			"SMC for power domain %s disable failed: %d\n",
+			domain->name, err);
+		return err;
+	}
+
+	err = exynos_pd_set_power(pd, false);
+	if (err) {
+		if (!exynos_pd_set_power(pd, true)) {
+			int smc_err;
+
+			smc_err = exynos_pd_access_controller_power(pd, true);
+			if (smc_err)
+				dev_err(pd->dev,
+					"SMC rollback for power domain %s failed: %d\n",
+					domain->name, smc_err);
+		}
+		return err;
+	}
+
+	return 0;
 }
 
 static const struct exynos_pm_domain_config exynos4210_cfg = {
@@ -156,6 +259,61 @@ static struct regmap *exynos_pd_init_regmap(struct device *dev,
 	return regmap;
 }
 
+static int exynos_pd_get_access_controller(struct exynos_pm_domain *pd)
+{
+	struct device_node *ac_np;
+	struct resource ac_res;
+	int ret;
+
+	if (!pd->cfg->smc_offset)
+		return 0;
+
+	ac_np = of_parse_phandle(pd->dev->of_node, "samsung,dtzpc", 0);
+	if (!ac_np)
+		return 0;
+
+	ret = of_address_to_resource(ac_np, 0, &ac_res);
+	of_node_put(ac_np);
+	if (ret)
+		return dev_err_probe(pd->dev, ret,
+				     "failed to get access controller\n");
+
+	if (resource_size(&ac_res) < pd->cfg->smc_offset ||
+	    resource_size(&ac_res) - pd->cfg->smc_offset < sizeof(u32))
+		return dev_err_probe(pd->dev, -EINVAL,
+				     "access controller resource too small\n");
+
+	pd->ac_pa = ac_res.start;
+
+	return 0;
+}
+
+static void exynos_pd_probe_access_controller(struct exynos_pm_domain *pd)
+{
+	int ret;
+
+	if (!pd->ac_pa)
+		return;
+
+	/*
+	 * For some domains, TZ save/restore might not be implemented. Only
+	 * probe while the domain is physically powered on to avoid EL3
+	 * accessing an unpowered block (SError) and because ALWAYS_ON domains
+	 * must be powered on when registered with pm_genpd_init(). If the SMC
+	 * is unsupported, mark the domain always-on so a power cycle cannot
+	 * lose the bootloader's TZ configuration.
+	 */
+	ret = exynos_pd_access_controller_power(pd, false);
+	if (ret == -ENOENT || ret == -EOPNOTSUPP) {
+		pd->ac_pa = 0;
+		pd->pd.flags |= GENPD_FLAG_ALWAYS_ON;
+	} else if (ret) {
+		dev_warn(pd->dev,
+			 "unexpected SMC error probing access controller: %d\n",
+			 ret);
+	}
+}
+
 static int exynos_pd_probe(struct platform_device *pdev)
 {
 	const struct exynos_pm_domain_config *pm_domain_cfg;
@@ -229,10 +387,14 @@ static int exynos_pd_probe(struct platform_device *pdev)
 
 	pd->pd.power_off = exynos_pd_power_off;
 	pd->pd.power_on = exynos_pd_power_on;
-	pd->local_pwr_cfg = pm_domain_cfg->local_pwr_cfg;
+	pd->cfg = pm_domain_cfg;
 	pd->configuration_reg += 0;
 	pd->status_reg += 4;
 
+	ret = exynos_pd_get_access_controller(pd);
+	if (ret)
+		return ret;
+
 	/*
 	 * Some Samsung platforms with bootloaders turning on the splash-screen
 	 * and handing it over to the kernel, requires the power-domains to be
@@ -240,13 +402,15 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	 */
 	if (IS_ENABLED(CONFIG_ARM) &&
 	    of_device_is_compatible(np, "samsung,exynos4210-pd"))
-		exynos_pd_power_off(&pd->pd);
+		exynos_pd_set_power(pd, false);
 
 	ret = regmap_read(pd->regmap, pd->status_reg, &val);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to read status\n");
 
-	on = val & pd->local_pwr_cfg;
+	on = val & pd->cfg->local_pwr_cfg;
+	if (on)
+		exynos_pd_probe_access_controller(pd);
 
 	ret = pm_genpd_init(&pd->pd, NULL, !on);
 	if (ret)

-- 
2.98.0.rc2.307.g244b56dba8-goog

