Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903792;
	b=0SD0SL/g0VE4xu3EUFpWKCGyXPKXG2Jwo4diCwf3CTtMnPzIi+1JcAcomNe48iY9DYkT
	 phtJQVy/5rVcF4rghzxBOU+n2uDpC82g8AEYYQxNGwYqUu8GgnR9UU9K9AoMkbWClza4+
	 AWGNoJL0M0JeCKV5pTx7aRu+Ct2iaJTfv3VqzbI5zZjasvleBl7+7Tit9N+ylaOEFrvJC
	 6QlJgYpl6DJQ9DaXOr/FStg32zsJR4zr0DMNzuttteWBh6uRZIqXIJMg+ERz6s/LIAxC6
	 JVH+1rGZAOilQXAL6WD2gqH5JIyq5+cmDOqkI04zLF2wSoKMqxnpByqIYl4AiJmUnHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903792;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=GWlT0/5lT01QIro/vtrc8wwtJ41rrTArg8XI/otXfNY=;
	b=MZ2VzHcFnFZX3JUPeQ9T2n9zb7NJjjWBxyoC8WsIOrWkERVnfvX9WMISYQ9m42iMIJz5
	 3/7TQRxdontUWR/3K/G/zSGtcNxw2aVKyX1oGGHyLc7vx/ThJBdEIijsfM4SyfYdDvmmL
	 idet66QTySeDOHSGIxJ76XqxNUpfTZCNkPY6tNDgQ9oNkAyIj8BREJK/D05yOV5oLkmwh
	 xGJqlLrbyHge6r/XYJG4raYqpZsK98XkyfWVzqWWi6O15Xj1VcLbIna2CuxRM8MEoRezi
	 vQhhovnGOaMkUvXBQfBo/4+Mqt5WX38SEM+fAu2QVhkvfBgzXINhr1p9SVCFG03r3Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=IG8CcgCl;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC590606A33A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC590606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=IG8CcgCl
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70758dcf4;
	Thu, 10 Dec 2026 19:56:26 +0800 (GMT+08:00)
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
Subject: [PATCH 1/3] pmdomain: apple: Unregister the PMGR power domain on unbind
Date: Thu, 10 Dec 2026 19:56:18 +0800
Message-Id: <20261210115620.123676-2-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa25fcfd8ae03a2kunm8cd6c27a8083c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGR5NVhgaTUtNSUweQhlOS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=IG8CcgCl2i9b+cV6u7EeyZ6/aQgRIvhfFhqGzGMqEXRvTjKybz8AAajwCfxXzyJNxaBCq+MPrv6Qm8QZt4oSpr5sx1bGERII7tjXOmkGFSSC+xV5Xh5WDnt1Wev4d6dMgCO8CAFrxEehcCnX/jQKAjsNB2Ct+YkN8VN8qwYZp+0=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=GWlT0/5lT01QIro/vtrc8wwtJ41rrTArg8XI/otXfNY=;
	h=date:mime-version:subject:message-id:from;

The OF provider and its domain survive unbind even though the driver
releases the storage backing both. Install a cleanup action after
registering the provider so teardown follows the reset controller
cleanup. Also undo domain initialization if provider registration fails.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: 6df9d38f9146 ("soc: apple: Add driver for Apple PMGR power state controls")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pmdomain/apple/pmgr-pwrstate.c | 27 +++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/drivers/pmdomain/apple/pmgr-pwrstate.c b/drivers/pmdomain/apple/pmgr-pwrstate.c
index 1f6c88481152..abb03b3c0b8b 100644
--- a/drivers/pmdomain/apple/pmgr-pwrstate.c
+++ b/drivers/pmdomain/apple/pmgr-pwrstate.c
@@ -190,6 +190,14 @@ static int apple_pmgr_reset_xlate(struct reset_controller_dev *rcdev,
 	return 0;
 }
 
+static void apple_pmgr_ps_remove_domain(void *data)
+{
+	struct apple_pmgr_ps *ps = data;
+
+	of_genpd_del_provider(ps->dev->of_node);
+	pm_genpd_remove(&ps->genpd);
+}
+
 static int apple_pmgr_ps_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -258,9 +266,14 @@ static int apple_pmgr_ps_probe(struct platform_device *pdev)
 	ret = of_genpd_add_provider_simple(node, &ps->genpd);
 	if (ret < 0) {
 		dev_err(dev, "of_genpd_add_provider_simple failed\n");
+		pm_genpd_remove(&ps->genpd);
 		return ret;
 	}
 
+	ret = devm_add_action_or_reset(dev, apple_pmgr_ps_remove_domain, ps);
+	if (ret)
+		return ret;
+
 	of_for_each_phandle(&it, ret, node, "power-domains", "#power-domain-cells", -1) {
 		struct of_phandle_args parent, child;
 
@@ -272,12 +285,12 @@ static int apple_pmgr_ps_probe(struct platform_device *pdev)
 
 		if (ret == -EPROBE_DEFER) {
 			of_node_put(parent.np);
-			goto err_remove;
+			return ret;
 		} else if (ret < 0) {
 			dev_err(dev, "failed to add to parent domain: %d (%s -> %s)\n",
 				ret, it.node->name, node->name);
 			of_node_put(parent.np);
-			goto err_remove;
+			return ret;
 		}
 	}
 
@@ -294,15 +307,7 @@ static int apple_pmgr_ps_probe(struct platform_device *pdev)
 	ps->rcdev.of_reset_n_cells = 0;
 	ps->rcdev.of_xlate = apple_pmgr_reset_xlate;
 
-	ret = devm_reset_controller_register(dev, &ps->rcdev);
-	if (ret < 0)
-		goto err_remove;
-
-	return 0;
-err_remove:
-	of_genpd_del_provider(node);
-	pm_genpd_remove(&ps->genpd);
-	return ret;
+	return devm_reset_controller_register(dev, &ps->rcdev);
 }
 
 static const struct of_device_id apple_pmgr_ps_of_match[] = {
