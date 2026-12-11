Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980811;
	b=t+QWeiFz87QU/rZnQS/c3kFwTOKIKvm47gKcgCsGfHjF9xzYUW2d9Qq0pMaSxWCqaNG2
	 Q5lL8QQejbdBjn4ya4snuNkxdFTeHE7ioWpJag79jF7r3P3F0zX8dMJgVVObAE5qmDddG
	 Pwc+blzEKO5/256mgmUWvE9RtOcwh/YcEcHI6zzIEHe5rM5l9KKn+Yxysjad+VHRzFJHt
	 OAjDqDvKTb8a+PDFRXX/4cWDsAKkX3Xz89k+rNkVB7vdXxmUMZLKmMZ0g4oJNdcmsqX/n
	 qUNP8omoREL5ouKZlEIe/C0yjD996EXhtS63ZIGIQJF1FplyrVWMfbrq1Cr4KzcKGrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980811;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=c52xDrqESUJ9PSNEInHAA3g9qVJ9tnmYoyTp+4IG6U4=;
	b=uyYpSeTnA6J36lcEQIgdls4ZXV0maV4eF6rSkEV5QabApCclHAN9jEVhS7t++WleVskf
	 D67GOOlt6TYEzM3PxHB0jB+9MSAfqF9xSgmz9sTGwtg3NeXnovblqOsWXEFhT/lLC2qfg
	 5TVZpLmSvXrORZ/7JlRP8S3GlkO1/i9nPJfYeJfQJVGfALjcidO4YSAesDg9pVQiOM2vt
	 loasHgoUNx1WysP1nnddcz+S9XLMkBlKGdhmashwAY4+WUkW29yjuxaE5Ps4uRzTUc5CI
	 ILdZZaX7NvKxMJVg/sbiOquingNPD24VQRt4XAKwNjYMeaneTKVR/2v8BvQl/rakNoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Ts51XI9n;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0EE9606A327
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 09:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0EE9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Ts51XI9n
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70965a2b7;
	Fri, 11 Dec 2026 17:20:07 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: ulfh@kernel.org
Cc: fustini@kernel.org,
	guoren@kernel.org,
	wefu@redhat.com,
	linux-riscv@lists.infradead.org,
	linux-pm@vger.kernel.org
Subject: [PATCH] pmdomain: thead: Unregister TH1520 power domains on removal
Date: Fri, 11 Dec 2026 17:20:06 +0800
Message-Id: <20261211092006.1139287-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2646717b403a2kunme3c49137b61d9
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCThhNVkxDHhoeGE5MH08eTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=Ts51XI9nRrJLe/PgTOmNALC9kJjz8e/+i3EGSM9Jvnp8YmnYDcwJVEqOZYb7oCO//RYac7D71uIVJRQrsaUiSlRjNL95KGABBmslkjJA6hXwvTC6HvBNjWna5yIeNQ7UaGCrA+O2Dy+mJyyo2vZxAVbvhdfpU2ZfydYAfNnDzxo=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=c52xDrqESUJ9PSNEInHAA3g9qVJ9tnmYoyTp+4IG6U4=;
	h=date:mime-version:subject:message-id:from;

The managed power domains are freed on unbind while the OF provider and
domains are still registered. Pair the mailbox channel, domains and
provider with cleanup actions so the auxiliary children are removed
before the domains and the channel they use.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: dc9a897dbb03 ("pmdomain: thead: Add power-domain driver for TH1520")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pmdomain/thead/th1520-pm-domains.c | 63 ++++++++++++----------
 1 file changed, 34 insertions(+), 29 deletions(-)

diff --git a/drivers/pmdomain/thead/th1520-pm-domains.c b/drivers/pmdomain/thead/th1520-pm-domains.c
index 3d1a959f59f3..40b844f95689 100644
--- a/drivers/pmdomain/thead/th1520-pm-domains.c
+++ b/drivers/pmdomain/thead/th1520-pm-domains.c
@@ -85,6 +85,11 @@ static struct generic_pm_domain *th1520_pd_xlate(const struct of_phandle_args *s
 	return domain;
 }
 
+static void th1520_remove_pm_domain(void *data)
+{
+	pm_genpd_remove(data);
+}
+
 static struct th1520_power_domain *
 th1520_add_pm_domain(struct device *dev, const struct th1520_power_info *pi)
 {
@@ -101,6 +106,9 @@ th1520_add_pm_domain(struct device *dev, const struct th1520_power_info *pi)
 	pd->genpd.name = pi->name;
 
 	ret = pm_genpd_init(&pd->genpd, NULL, true);
+	if (ret)
+		return ERR_PTR(ret);
+	ret = devm_add_action_or_reset(dev, th1520_remove_pm_domain, &pd->genpd);
 	if (ret)
 		return ERR_PTR(ret);
 
@@ -185,6 +193,16 @@ static int th1520_pd_reboot_init(struct device *dev,
 	return 0;
 }
 
+static void th1520_pd_remove_provider(void *data)
+{
+	of_genpd_del_provider(data);
+}
+
+static void th1520_pd_release_aon(void *data)
+{
+	th1520_aon_deinit(data);
+}
+
 static int th1520_pd_probe(struct platform_device *pdev)
 {
 	struct generic_pm_domain **domains;
@@ -198,17 +216,17 @@ static int th1520_pd_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(aon_chan),
 				     "Failed to get AON channel\n");
 
+	ret = devm_add_action_or_reset(dev, th1520_pd_release_aon, aon_chan);
+	if (ret)
+		return ret;
+
 	domains = devm_kzalloc_objs(dev, *domains, ARRAY_SIZE(th1520_pd_ranges));
-	if (!domains) {
-		ret = -ENOMEM;
-		goto err_clean_aon;
-	}
+	if (!domains)
+		return -ENOMEM;
 
 	pd_data = devm_kzalloc_obj(dev, *pd_data);
-	if (!pd_data) {
-		ret = -ENOMEM;
-		goto err_clean_aon;
-	}
+	if (!pd_data)
+		return -ENOMEM;
 
 	for (i = 0; i < ARRAY_SIZE(th1520_pd_ranges); i++) {
 		struct th1520_power_domain *pd;
@@ -217,10 +235,8 @@ static int th1520_pd_probe(struct platform_device *pdev)
 			continue;
 
 		pd = th1520_add_pm_domain(dev, &th1520_pd_ranges[i]);
-		if (IS_ERR(pd)) {
-			ret = PTR_ERR(pd);
-			goto err_clean_genpd;
-		}
+		if (IS_ERR(pd))
+			return PTR_ERR(pd);
 
 		pd->aon_chan = aon_chan;
 		domains[i] = &pd->genpd;
@@ -240,27 +256,16 @@ static int th1520_pd_probe(struct platform_device *pdev)
 
 	ret = of_genpd_add_provider_onecell(dev->of_node, pd_data);
 	if (ret)
-		goto err_clean_genpd;
-
-	ret = th1520_pd_pwrseq_gpu_init(dev);
+		return ret;
+	ret = devm_add_action_or_reset(dev, th1520_pd_remove_provider, dev->of_node);
 	if (ret)
-		goto err_clean_provider;
+		return ret;
 
-	ret = th1520_pd_reboot_init(dev, aon_chan);
+	ret = th1520_pd_pwrseq_gpu_init(dev);
 	if (ret)
-		goto err_clean_provider;
-
-	return 0;
-
-err_clean_provider:
-	of_genpd_del_provider(dev->of_node);
-err_clean_genpd:
-	for (i--; i >= 0; i--)
-		pm_genpd_remove(domains[i]);
-err_clean_aon:
-	th1520_aon_deinit(aon_chan);
+		return ret;
 
-	return ret;
+	return th1520_pd_reboot_init(dev, aon_chan);
 }
 
 static const struct of_device_id th1520_pd_match[] = {

base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
