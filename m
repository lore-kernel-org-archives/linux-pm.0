Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627573;
	b=rS5H/8Ifqw6kvrqOgT8QlhhRT3qi+Y2YqwxD1GEabP3ENgi986JU1QwWj6ba1FBnFB9k
	 GJzw1q0VVN4joNF+j0Q1nsAUzOSMBfMoPAcl5BfcnvyjlXd03T60hcNsTZe5lt183jy4X
	 KHmCm8ERBVBkY05Qf7t2Aq3ERLJ49HK9ZsJuIA4kuaHnFefiOw6+ht+C1CP97rz2RBYhL
	 fHrkNL/WuGdaHv6pyPRBlzQig8roWK6G+HUbyN4VUna0/o1B5ih41S5IXn8DPKGNE0qyk
	 RgsmQw/wLv56ve6rN1pxuypXFa0rW9IoBv8LHg9vvJDYs9YM9hSmNRn1hjBwoKNqopw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6THuSMMw1W1jW5VbQLYQ9IYZgbxX0tyZ5b4NBBbBO9A=;
	b=keTiZoEWe/d2cPlre0JTTX3qKhFa1tigSNb7gl9LJd48MClzNVH7rxJCX1kzyB9wfAIi
	 qP3y2uQM+IWhWC9H2h427MUIq+DMsdxlPn7/NKG1vPGjIXhi/rKevI32ZtEjHohZUCoRm
	 VPYXmyyvPQ7rK2D1mtjEhPfaprGKt2EboZK8p0FuclQqM00F32eIqYexF06y7nLadBE2o
	 aR1htcFGddBa7s50sSKP9kUINTaeVKM7fwsnFE3mBYA8nvOsggKoZz8S6yulm1WWwbw8I
	 qOPq1yhM5040PqRPszRUiZz+E/5na57opkn9AyRN8jvGRtMzMXE7bGAq6RKHENf3mUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tpl1EJNM;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C028F606A69E
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 10:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C028F606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tpl1EJNM
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ceed5105cbso8659316a12.1
        for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 02:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627571; x=1799232371; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6THuSMMw1W1jW5VbQLYQ9IYZgbxX0tyZ5b4NBBbBO9A=;
        b=tpl1EJNMYmLM9X/c6Gn6MlKH6vaZPE6FdmMhsW2dZQQqDlJQL3DggyGVZbpUjS3Kq7
         vG58uDS77WHIT/PxKlR7i3KIldmTZZkiKsX3fnWlSxTEbHi0X0SfrYLhdXY2aE1c3dll
         dAdSJ7KLP0v4XfeiyjemwXv/zrFUpoQjU98WDh8yYCbRMmbuZlliSMWPIoFL8M5e6WuY
         PuxWehoidDmHjCAwSP2lac3fPKhT7e7bbRR17WBty1gqodXxIQIMBCVng//vN2tyP2HH
         TU4Yhvh+bQIuIBCfiVVatYtAoc8sHMwEqQTs0r/Hx+g3FAcJfm8SbNcO1+imdyYNFZdB
         2p6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627571; x=1799232371;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6THuSMMw1W1jW5VbQLYQ9IYZgbxX0tyZ5b4NBBbBO9A=;
        b=ZvFwC02yzIjbKvnm5U+3ZJWrf+lLyG2Xhy7Zrk8y6L1Y0An0k/TAYkkT+2UCpoMPdE
         A6ycG9SjXL+TiIe+TudQJV0ut3b6M98lgO8tnns+kZr5Mj6TUO4K1iVuXHqI4j16M4tf
         QPphPFjoOuAgjoFJnVjdVQYQw4GuuISfLlIdvL/CajkXFRrUXRpE6FH9Gr963DpiD0xO
         GHyThyDAuPEHxq17JY1C4P6m4g65Rlb+pkV8HR0OZfKzR5JEhgT4r2nWelKvrumPIIe4
         U81U3X3TwNvmso3BsAAK2d6ksBp+zICssdN2wy4Q6tw9PkxVaZo32CkrvrwaaEcRcJZM
         4Oqw==
X-Forwarded-Encrypted: i=1; AL+hErG2mygLlzRf58SCGcqw83zql7uU9ctcSW1WSzTpZF1xSP9BktDq+uAmdpHyH+jwQHXz47+a8QqvfA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZbD1cRBk7cjvZp5u1tgElVTzs1F7JRJGJCSH9CCTbYeE0nlxw
	7rBWfM8x1Ta4+E0lw0BAzp6PZ2EuccbfZgqy5TFgJrvXZf2qFv/JHMv8XZUEOF8b4iJsSNkNiO2
	HWAQ2/PE=
X-Gm-Gg: AZFdTZeNFGDcJrRu/wIatIzn1sg4KBYedhkH04QJzc3a/kgTOP1MOmrqnbIi2gcG1so
	qIcKqMmfNnHWzAjZeIG7USXxmFPXGLDl25rLt3VdGq2mMuPqUkq+CBlzhF6x5fSMKPesHjFnLtO
	NziDUbJ9Kfkq1R/g2kKwMv8Rlu5OzTBfjqtam5yhRxNHG0hrvuUcUGTGpKrfP/aruH8UgYlO0NF
	tQeuuSipTkB2MOera5/ooRvJh6EscSnBqokJMmbTc+4l5zQMufPY06Tcx/o1OGuKxMMuC6WboMT
	OvTWaTenKSdKBtqP76Na+CTY/jKbzmTZgushRguWoZX0i5c8ryURFGosFHP7fuFbhiRb1P7JRzg
	H8wfy/bsF2RfhMQwxkzlj9+Mh0sUR87mMELy6qKOG72sbkqx48t0duEdyz9gu9Q9j/19mfHCKRu
	OJOyb/XhHnxDrZ93IOCVzZ2/grKI6g27fI/6zgDm+5IaI/cgo50JfSEkxMTHjxMQVnqiuat6+3l
	XdoL0Ryd65YBGslOxDLszGjUqHLsRVzHGC7g8XFjvKWh1vsXE2NO4iX+M3BjRg8VTC3tmClXvkJ
	RwdMsYSdqmgMTq8sVBJRvMRoU8msUZA2WLShgxqYtoD8qu8ry/JOYuO8TefbQg51ZTbXeWy9mmx
	9dHeeCxSUaHtBtxv+Ueje93+RkfCMclzmYcwyISU=
X-Received: by 2002:a05:6402:2423:b0:6b4:2960:d38e with SMTP id 4fb4d7f45d1cf-6d30083aff9mr12973143a12.26.1798627571222;
        Wed, 30 Dec 2026 02:46:11 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:10 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:08 +0000
Subject: [PATCH v10 7/9] pmdomain: samsung: implement SMC to save / restore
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
Message-Id: <20261230-gs101-pd-v10-7-634993bf6c3e@linaro.org>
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
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

