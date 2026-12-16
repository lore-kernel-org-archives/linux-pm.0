Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436068;
	b=sre5jgIU/5wSc6a62/UWfZIJfUky2A/6IvHHWYR+/5kL+XOqeje2650VubiYISAbjRJk
	 VbfgaNdQsArQb4P9+Id+4GPMojnsqE8Q5SS/TN8go5jwg9Cj/mABD2tZF3vV8ZQmNTTFI
	 BbN68CkeP5zP3aimR66UKvx1/6G1qOvN+5EqZZw2tvhDwGw4SL3NdGIRmypNp3iWf2W58
	 OCP2S0knquvW0RHGmVrEO1xLgwTJc0WoXC4+l9QusGegVNyCht1APCxiFRXzL66eSOcbL
	 oz5tdqcQVTXb8QZ4r0cLobJnX5w/+e6mYTVfUKES7bUTSfliy0p24ohE43so3CwwHiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=z3t2ILzzVb1mWA7nBzK2g62PfpTvi3XJkbKpxY1DPUA=;
	b=eBe+7KMaS/JKCmFBcb9qVjOcWK+5NuqU5fcVViuxPq2NPtcHmZkls5GF9PM6u40C9mfp
	 1hVPxrI+vk+flD5J+Lcuou8UxAJr/T1jxESRfIkbfc+bhWhTUeON222EH37NNJBQR1xPU
	 hyqgjbLBuR/aznA0GZ4Qym30l3R7/OVWqOZsxuoSSQEXVmc1tRf4lUB11L/no4OnMaKWu
	 uuXwR4lxFOZsj8s27yULk1khVQfAtxdaX+nppCoeIPj+Y256blWdc5jFByY1h/FalndQT
	 aSw5dXLedp5imGYkezZ7FjdnWLq+C4l2KC/UmESPFt0c3xG1OyNXLQS/DT5+XfGJXrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ie7Jez3x;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD48606A332
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 15:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD48606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ie7Jez3x
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1702020f8f.1
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 07:47:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797436065; x=1798040865; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z3t2ILzzVb1mWA7nBzK2g62PfpTvi3XJkbKpxY1DPUA=;
        b=Ie7Jez3xV9eCrl3ipDvXmn4qsg5mQ80FcpioJ2mBgiVjGhe/rxZ5sgIZ/ANfTDc9D5
         3t4UiFMfl6kQHNlG0QpbBoG1ukOEiWHaFdXwmIsSEoPLlk6ceq/HsF5PuRh7D1u3UBYn
         5fcypnrQ0EJeN1o2Y8k8n3hvbaeg7lbZJpB6qv3qkc2JtHreLVmByaUNhHFNEsHUw2TS
         CyCTFGBudcjU7o5520A3Y/UKEsgXhJqkiiYfzg5bPWw6DUuBAH+CcTvImMWimLmlmK88
         UnuZHrwQ3xM8K2ACaAguT+hM05q86uwsAOhxiSG9zxGSzHJxmdQ8CqoBSAanZkCzYYOD
         Dhrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436065; x=1798040865;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z3t2ILzzVb1mWA7nBzK2g62PfpTvi3XJkbKpxY1DPUA=;
        b=WQlEukkRScMZ4h/ppbcil1L672QzS8X+k8obcKPYJmjr25F+U4QpqI6GjK5IZEIyA1
         ER7QFPaWU+1+Akok1Qz16JJzjwQCUS9EFc4QnojA7EGHDFENzKJ+i35V0TIawprQ6lDp
         4dlFDlr6Zg/KfYDNJuL++1kHSOynnyCBgKAH91vB5KsuyE1qkcry/4BD1Smi2rnuiFoO
         ZbrE9OxI1WdH4feCT7r65oF3vNyJL/yodWZ8BfRVzFLYyrvCGdcRZFnnpW3tjFkO6eEJ
         05AoInUtpH2xUGeXtpvdfIrSi6coBHHR+/9PghUsxkBxrYKQ03USqVFPTWvpn7sAlp5z
         j6NA==
X-Forwarded-Encrypted: i=1; AL+hErFUFYY7Bbr2JpVECazmFdkxRhioxBIO+AOZwgxZlrTUv/7KOg/VxNAkwCMLBUjVEBILnl7cvYON7Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uH9U+NkQyCEPP3MFcWvm7IhnARABrdqvVe7T/VtzA6mYEWa4Oe3
	ZfHF+R08n81klblsuYFRu+lO9/HFcNpzzT/XoAI9i78j9rX0fQKdvWNEFoYQwPIH8vI=
X-Gm-Gg: AZFdTZeQtRM3PXPKsPRvYFTHTEjFnzZ2dMY7u7ugYmmyH/bJ3hRKDZNeEICBI0p3Sws
	Kve3ehKD/ownuid1m/wpzXh6/PLm2pfIWJcsR8g3anHQb8CUZUBfbY2RNvGgIs8ORY0t31eVteQ
	/FOph/9gA9VV1ky48FldLxCdyPlq2AV7tliJvInvtPonT0aEKhE+XXcEJd4y6VL+IT7PQAXEhoh
	STYuqnay0vgKXVlJ/0cevBcQPALw+z08gfvNu2pAOY6WWb2ylyDoVW/NxDDAD70VTjwYCTv1SCI
	SQTo4ibHZf+T1OeZyLCKRlf6VH3gWN7hQaKXkMfSxbdnY5KKvgvyUDCvLU9ZKabn7Uf6KBx7i5S
	lzuP9Dkc6b7PtnFVvnSbpLN6z8TnTQUtzO+921rZR1uF+H11t/cisP3RqOAlsRfdycq2slK0PiB
	Iw++gkqs9ksU5FIF/gLxdM7xE5b85HDAEddqj0uOr3CD5jXlsuHGdXjkpYHGZfbeaUpEvOMQqJv
	l/jPVKh8A8jU+EeHNk5A4ick9x16/daZxApNVdfogaxbEY0GA7gCoU2WkzgU1TMPiV6hSkhwLcw
	KHNZxS6ZyL04EglB5wCHIviRxC5uTsyvbAa2GtgBSiBao3u2n517s+mMOG5ujqaIgixMsDSp4GH
	V/Q==
X-Received: by 2002:a05:6000:268a:b0:48f:bcdf:6f7d with SMTP id ffacd0b85a97d-4ea5c7f1da4mr5820636f8f.34.1797436065410;
        Wed, 16 Dec 2026 07:47:45 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm6529341f8f.49.2026.12.16.07.47.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:47:44 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Wed, 16 Dec 2026 15:47:39 +0000
Subject: [PATCH v3 2/3] pmdomain: mediatek: mfg: Expose GPU temperature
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
Message-Id: <20261216-mtk-mfg-thermal-v3-2-46e033a34aa2@baylibre.com>
References: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
In-Reply-To: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.16.0

The GPUEB reports the GPU temperature in the shared memory that
mtk-mfg maps, but mtk-mfg does not read it, so no thermal zone can
use it.

Create an auxiliary device for a thermal driver, and export to it
a function that returns the temperature reported by the GPUEB.

Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 drivers/pmdomain/mediatek/Kconfig            |  1 +
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 35 ++++++++++++++++++++++++++++
 include/linux/soc/mediatek/mtk-mfg.h         | 13 +++++++++++
 3 files changed, 49 insertions(+)

diff --git a/drivers/pmdomain/mediatek/Kconfig b/drivers/pmdomain/mediatek/Kconfig
index a2eb704a773c..b7c0fa40b9cf 100644
--- a/drivers/pmdomain/mediatek/Kconfig
+++ b/drivers/pmdomain/mediatek/Kconfig
@@ -32,6 +32,7 @@ config MTK_MFG_PM_DOMAIN
 	depends on PM
 	depends on OF
 	depends on COMMON_CLK
+	select AUXILIARY_BUS
 	select MAILBOX
 	select PM_GENERIC_DOMAINS
 	imply MTK_GPUEB_MBOX
diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
index 1417ffc22b3e..13037ba0e2ec 100644
--- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
+++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
@@ -5,6 +5,7 @@
  * Copyright (C) 2025, Collabora Ltd.
  */
 
+#include <linux/auxiliary_bus.h>
 #include <linux/completion.h>
 #include <linux/clk.h>
 #include <linux/clk-provider.h>
@@ -22,6 +23,7 @@
 #include <linux/pm_domain.h>
 #include <linux/pm_opp.h>
 #include <linux/regulator/consumer.h>
+#include <linux/soc/mediatek/mtk-mfg.h>
 #include <linux/units.h>
 
 #define GPR_LP_STATE		0x0028
@@ -275,6 +277,7 @@ struct mtk_mfg {
 	struct mtk_mfg_mbox *gf_mbox;
 	struct mtk_mfg_mbox *slp_mbox;
 	const struct mtk_mfg_variant *variant;
+	bool eb_running;
 };
 
 struct mtk_mfg_variant {
@@ -725,6 +728,8 @@ static int mtk_mfg_power_on(struct generic_pm_domain *pd)
 	if (ret)
 		goto err_eb_off;
 
+	WRITE_ONCE(mfg->eb_running, true);
+
 	/* Don't try to set a OPP in probe before OPPs have been read from EB */
 	if (mfg->gpu_opps) {
 		/* The aforementioned deferred setting of pmdomain's state */
@@ -753,8 +758,11 @@ static int mtk_mfg_power_off(struct generic_pm_domain *pd)
 	struct device *dev = &mfg->pdev->dev;
 	int ret;
 
+	WRITE_ONCE(mfg->eb_running, false);
+
 	ret = mtk_mfg_power_control(mfg, false);
 	if (ret) {
+		WRITE_ONCE(mfg->eb_running, true);
 		dev_err(dev, "power_control failed: %pe\n", ERR_PTR(ret));
 		return ret;
 	}
@@ -908,6 +916,28 @@ static int mtk_mfg_init_nvmem_provider(struct mtk_mfg *mfg)
 	return 0;
 }
 
+/**
+ * mtk_mfg_get_temp() - Get the GPU temperature reported by the GPUEB
+ * @adev: the auxiliary device created by mtk-mfg
+ * @temp: the temperature in millidegrees Celsius
+ *
+ * Return: 0 on success, -ENODATA while the GPU is off, as the GPUEB does not
+ * update the temperature then.
+ */
+int mtk_mfg_get_temp(struct auxiliary_device *adev, int *temp)
+{
+	struct mtk_mfg *mfg = dev_get_drvdata(adev->dev.parent);
+
+	if (!READ_ONCE(mfg->eb_running))
+		return -ENODATA;
+
+	*temp = (s32)readl(mfg->shared_mem + GF_REG_TEMP_RAW) *
+		MILLIDEGREE_PER_DEGREE;
+
+	return 0;
+}
+EXPORT_SYMBOL_NS_GPL(mtk_mfg_get_temp, "MTK_MFG_PM_DOMAIN");
+
 static int mtk_mfg_probe(struct platform_device *pdev)
 {
 	struct mtk_mfg *mfg;
@@ -1024,6 +1054,11 @@ static int mtk_mfg_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_power_off;
 
+	if (!devm_auxiliary_device_create(dev, "thermal", NULL)) {
+		ret = -ENODEV;
+		goto err_power_off;
+	}
+
 	ret = of_genpd_add_provider_simple(dev->of_node, &mfg->pd);
 	if (ret) {
 		dev_err_probe(dev, ret, "Failed to add pmdomain provider\n");
diff --git a/include/linux/soc/mediatek/mtk-mfg.h b/include/linux/soc/mediatek/mtk-mfg.h
new file mode 100644
index 000000000000..8ca41b7faffd
--- /dev/null
+++ b/include/linux/soc/mediatek/mtk-mfg.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 BayLibre, SAS
+ */
+
+#ifndef __MTK_MFG_H
+#define __MTK_MFG_H
+
+struct auxiliary_device;
+
+int mtk_mfg_get_temp(struct auxiliary_device *adev, int *temp);
+
+#endif /* __MTK_MFG_H */

-- 
2.43.0

