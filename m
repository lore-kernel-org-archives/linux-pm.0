Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903793;
	b=pYw7+dZyZlZv+BmszckjVUnWW5UzYlCrarxLHRl2yBBUwgeVVXCwkUtl085d02d9mr9h
	 oBuzWG6PJ5UmRX7RxAnB6P998Nnu3ixvyQr6QWBWKTuYBN7ZpsLaugU5t0SIhl2UW8UH6
	 zvsK597CcVbsblek9Trd5DhRz76dOmhV4f9I6954UB58V9GD2PAXeC20sRKkbrsbYC0C9
	 SoHH3CROyO2ECZg0sBDPLHCnk/+KVj6XKt9D6OpOlCgHlWCCGVLsqLJ44HwDYP8qic23Z
	 +8qkC030NJ1VQktwBqroR5Fj/uUHAHf0idQ9GFoZJxQ4ixo27+d+SqV+j9CQaQ1r6iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903793;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=6fY//0wSzz2t9b5OYTQmuQoGmIveGdiIlo7RdoyXSMI=;
	b=zWqCznnTh9hStkxlxgvGvlGUTBPcHOQlUsVgTTt2IFX3V+Z2v8tUnJbjegN0BMAL2GdL
	 PseZy/ubwxxXpw+Fpgrkqlb7H+QhrfIF8PXfpMxW5vRi31dZufvs2ZIVW6pV4vgUWRDwR
	 CifJlfDCZN/urGG1ln8eA+6zq/M8YZXDL7oYtInxAuP9TyNx707/+rixA6wvILKJb7MBg
	 fxs9ipFmrVuhKk0SuJzEinIcqbkCtt8skl499QTgdXj/pz6I6+zxtSqgCRvsJmOA2r36t
	 4tuV9L8r1PA3E+zNRg5W0JjGhIIQrf23Hh1vsfWwZ7LivCF7qmqmSHej2Wh6Klyf1lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=GpBggr1N;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607B0606A680
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 607B0606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=GpBggr1N
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70758dd34;
	Thu, 10 Dec 2026 19:56:28 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: ulfh@kernel.org
Cc: sven@kernel.org,
	j@jannau.net,
	neal@gompa.dev,
	florian.fainelli@broadcom.com,
	ray.jui@broadcom.com,
	scott.branden@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	duje@dujemihanovic.xyz,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org
Subject: [PATCH 2/3] pmdomain: bcm: Unregister BCM2835 power domains on removal
Date: Thu, 10 Dec 2026 19:56:19 +0800
Message-Id: <20261210115620.123676-3-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210115620.123676-2-202300460064@mail.sdu.edu.cn>
References: <20261210115620.123676-2-202300460064@mail.sdu.edu.cn>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25fcfe16403a2kunm8cd6c27a80843
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZH0oZVkxOShgfT01PHh8dTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=GpBggr1Na9LxL4RcUVP8JUmTdGoWHBDKjXoLmemMnEeoiF8vmZlfQaPmPSC2IFgDS+T+MNIfcWsm+uaLgd9zKpRp0vq0doiELas16o2SjYpgblsmuuk5SMSLrfApcCDUyNfkhd6S+vXnlqHsVEa3ziqDuUp9O51GGTmv+5PZie0=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=6fY//0wSzz2t9b5OYTQmuQoGmIveGdiIlo7RdoyXSMI=;
	h=date:mime-version:subject:message-id:from;

The OF provider refers to the power controller after its managed storage
is released. Remove the provider on its parent node, then remove
initialized domains in reverse order so children are detached before
their parents. Use the same ordering when probe fails.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: 670c672608a1 ("soc: bcm: bcm2835-pm: Add support for power domains under a new binding.")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pmdomain/bcm/bcm2835-power.c | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/drivers/pmdomain/bcm/bcm2835-power.c b/drivers/pmdomain/bcm/bcm2835-power.c
index 6fd48e34a68d..1e121d1b63b2 100644
--- a/drivers/pmdomain/bcm/bcm2835-power.c
+++ b/drivers/pmdomain/bcm/bcm2835-power.c
@@ -501,6 +501,7 @@ bcm2835_init_power_domain(struct bcm2835_power *power,
 {
 	struct device *dev = power->dev;
 	struct bcm2835_power_domain *dom = &power->domains[pd_xlate_index];
+	int ret;
 
 	dom->clk = devm_clk_get_optional(dev->parent, name);
 	if (IS_ERR(dom->clk))
@@ -516,7 +517,9 @@ bcm2835_init_power_domain(struct bcm2835_power *power,
 	dom->power = power;
 
 	/* XXX: on/off at boot? */
-	pm_genpd_init(&dom->base, NULL, true);
+	ret = pm_genpd_init(&dom->base, NULL, true);
+	if (ret)
+		return ret;
 
 	power->pd_xlate.domains[pd_xlate_index] = &dom->base;
 
@@ -602,6 +605,21 @@ static const char *const power_domain_names[] = {
 	[BCM2835_POWER_DOMAIN_HDMI] = "hdmi",
 };
 
+static void bcm2835_power_remove_domains(struct bcm2835_power *power)
+{
+	int i;
+
+	for (i = power->pd_xlate.num_domains - 1; i >= 0; i--)
+		if (power->pd_xlate.domains[i])
+			pm_genpd_remove(power->pd_xlate.domains[i]);
+}
+
+static void bcm2835_power_remove(struct platform_device *pdev)
+{
+	of_genpd_del_provider(pdev->dev.parent->of_node);
+	bcm2835_power_remove_domains(platform_get_drvdata(pdev));
+}
+
 static int bcm2835_power_probe(struct platform_device *pdev)
 {
 	struct bcm2835_pm *pm = dev_get_drvdata(pdev->dev.parent);
@@ -687,17 +705,13 @@ static int bcm2835_power_probe(struct platform_device *pdev)
 	return 0;
 
 fail:
-	for (i = 0; i < ARRAY_SIZE(power_domain_names); i++) {
-		struct generic_pm_domain *dom = &power->domains[i].base;
-
-		if (dom->name)
-			pm_genpd_remove(dom);
-	}
+	bcm2835_power_remove_domains(power);
 	return ret;
 }
 
 static struct platform_driver bcm2835_power_driver = {
 	.probe		= bcm2835_power_probe,
+	.remove		= bcm2835_power_remove,
 	.driver = {
 		.name =	"bcm2835-power",
 	},
