Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658394;
	b=s3AnEedzEb16Jm+S1Ve+4hNWzAPlIXeI8nu1bTTULeC0/bGUwAYb2L2fAqBYDp1FVVqH
	 KdD+ChDBGtmj+vNX4SZhzlrHaj/9uxtt65oo/EP6ko8g++9F4wE9aVTPh0oRi2DrGoIVm
	 Oz/M9hnVNygDvFHB4uSYPUBYbj6/8/ggeN5wvWNElmqKRK6BE1F4ViUjQxG1A6rbufT1L
	 g5+5MNvko/NjSuAI1H6CkL9G1kD5Jj466zN/Wtyg0x5TGTm+M2UPtvWoo7iVs3bQ7EKoQ
	 p5EQIxz51gjESdqddFdFQDGtXm1cAGADOidwPw+6qnB4tiZ9oevX3R+yd7CIkkJWXVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fjureq0/S9Mjc6o9KFCmV/KGmOKiayHaO5NxqhnV6K8=;
	b=gqMCXl29kHqJIS2HrucM+qJVnrDtkTYR+ISLZQNaeoSYlabtYNYU27KCch4Yw8X5MV1p
	 r65WRpmPRFY9D6fYTva3qwO6kGdgixvg6YE7m19NWs2pb9vN0zC7CBW2tjUxQ6SBhllOm
	 m9BE8u2TYY0FQyfIOhBrI8f7QQABulXvZKjynt0pjYt/k4HY/ooxj0oVO6WzyYClTjcO1
	 4dXDi3/3V5FDBhrY5pm8VwQL2aGhlVk+M06Q7MFbFg2CJMfgoPGlTa1r3N/dHP0S6pmNz
	 Hb5SuaY6rtgoTgTNt96Vv51FeTXNwqf8HNXDuqcgjFtOwlSwBcF4dJfqqbEA5/J15sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SAujIrt6;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EF8606A686
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 15:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3EF8606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SAujIrt6
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so22130115e9.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 07:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796658392; x=1797263192; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fjureq0/S9Mjc6o9KFCmV/KGmOKiayHaO5NxqhnV6K8=;
        b=SAujIrt66Bh0m49ubCrgiprV726REaEnWXTfpFlQB9/IcVIut6++kDPCz48DOccCgY
         lpDK2WMyiKp/o8NxptlCzeu7GvdHHf9DXbxzUm/SBHYLmbfnRqmFPkcT6a/0AY//r4zZ
         nVPneKGpsAsXQRIAKJI50lHq8VZ5XiTj4YMob5uoSjwRT+0Dby816CkF1mBDQzn0Tcpb
         FrSmWZBd9o0s3G2ihLKshj4lriba0ArZ0n/Hv4+FVlvdP+5qmxeOMtVf63N0sYI2bJqo
         LBgzZFAwUYh5pphLEsROUikjfT0DIsq4C94+E/AFDsIv6sbvd9AXwsMM3rJcZ5zMb9Lr
         q80w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658392; x=1797263192;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fjureq0/S9Mjc6o9KFCmV/KGmOKiayHaO5NxqhnV6K8=;
        b=bVaMaZ27NEh2Uvj6eRfR4F/Zbp77jP94wscI6mKhErHZCTLg+D1swzzSmftydj+GQM
         h3IfxlHhMB1fX7MRr4YUfIWC85hHvvmkkS2/LxmUiKB2P91fqCB1pYFhf6FOHNf588+3
         TW/wk9Yz0maNUQ8/vw5QJyYDWcmiTP6Jii8uQ85jT+iN1CUTLIqfSajUY+liOHNwXvov
         8Y0jgdcinEsy1LHtRANUIKvwHm2gnemdABtI4WQeV9TO9ks/G4for3DJ1ps4/5AtORc0
         1diPV8mzyiEY+LMKyHLDYBg3ZG1E9TwnNMxG/qKTjKBkJSyFS1SKMVtYJigSWCs/jvht
         HBqg==
X-Forwarded-Encrypted: i=1; AL+hErGy4Sn3FhUld9EcnHHEdWEAjnUad4DpVsDdeeWjzIcelM6hMkQMa8tb1/eKLM1aWKHKjKeGGyLsvA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8xW3StXDTlvqPox6r+P7rZ3QT5DCwWJ3fTaK7o5lGH9xcQmuwT
	BJWGrJn/W3gZeLAD78ZqrwhZTgv6JbhzE2/NwMSsO3HFQ+TTs9DvpjZPO6Q0wKc36qg=
X-Gm-Gg: AZFdTZepCq5woX14I2i/J1YlRXEOPYQFXju5xAY8YwoPZ2L3VnYgVDRNkNR64SpmUqL
	wLmHp/pC6O+SwtCW+SbwjfY8p/7e/sKideCulz2A4CtkmfAnvChG03lIhAKUbCC3cYFOxGKlLLN
	nliW09QNtZDb//kGbcbMcNdyGzWsdqdwN83A8ZhVrozOatQm3+6xyvjIr0/MctKKJkfRqEeU+3i
	9WCvQO4yYjGozoKhEjsPxVcDa7Fe+qTY6/a5SjKrRc5RpSpcEy7my6uF42qJYG7ZO1WZ+3Qyhpl
	GqkaGu95+vNeZ0cf7gSPKFFyMrvQPBhdEPP23qgNpmKyfnBhp+p0BMANZJbl7PxuqL/VUh3UDxi
	S3Y7tCRboLlG2Y5rUDL3S641jm7q0QedH2w+AcBqCwgk0i4y9xWRidRpuL4BPRJlCRIq1A2XcbF
	nMr5FCOo2tIVUtkE/PSCezb/GQZ+LypaskmZiG1ZcG2VOqPNGnlib1vconG3Sm6C9oDy0C2y0Af
	98PKUQtIIvdwK9BW/GHOp6BqSsD348xUIJa4Kv2JKpyzgFEYp/oAGXsir1XRmhAt61mOC/lpexW
	npL8hh66MkGQv0v81R6V14BKC9voe3GUm3IGqDaQRw==
X-Received: by 2002:a05:600c:1f92:b0:4a2:c2b:a91b with SMTP id 5b1f17b1804b1-4bbeb850f9cmr225314135e9.10.1796658392151;
        Mon, 07 Dec 2026 07:46:32 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm306915845e9.11.2026.12.07.07.46.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:46:31 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 07 Dec 2026 15:46:21 +0000
Subject: [PATCH v2 2/3] pmdomain: mediatek: mfg: Expose GPU temperature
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
Message-Id: <20261207-mtk-mfg-thermal-v2-2-794816882aa8@baylibre.com>
References: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
In-Reply-To: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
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
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 29 ++++++++++++++++++++++++++++
 include/linux/soc/mediatek/mtk-mfg.h         | 13 +++++++++++++
 3 files changed, 43 insertions(+)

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
index 1417ffc22b3e..28f6d84a2774 100644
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
@@ -908,6 +910,28 @@ static int mtk_mfg_init_nvmem_provider(struct mtk_mfg *mfg)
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
+	if (READ_ONCE(mfg->pd.status) != GENPD_STATE_ON)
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
@@ -1024,6 +1048,11 @@ static int mtk_mfg_probe(struct platform_device *pdev)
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

