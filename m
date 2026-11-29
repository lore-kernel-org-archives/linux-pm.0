Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945667;
	b=rIjzBM2cLl/tqJr9lQNLVNpyh6kBMz91desZ1AiMeDJlfrS85rlIUjEzdFNiljHwGFsw
	 QTKrHUBqq7b6VQT9kquLs2oESjr+CWzLUbaEANHkSPc8EcviYwbzgtAtTgENdoXSgXUUA
	 sjJB1rTbihssJnURYIaUenEZYzloecnVFHLSs8OJpkhK0LoXRYXJ93PxXKH2HSWoFee78
	 mo2FFBOrz0nxCWCWbr7znrxxvzMugKeP2KTEt/9R+SIAhD5+OgWd2Rrk/lTL5dFty4Y/m
	 +CnCp/k78w6n9rMmpiXnZamOXYEYM/pbBN9YWqoyYzvBSTaZgOHAE1w0JXw9H/GcP+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945667;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=E6xMlHX35cl0w+BChMdRXOwzofuUEIcZMxln9/cp9kY=;
	b=nRWb1TDzGmRJorY4F2YhwBX3AUa4ZkUK7bYx21OnZ0IFptE3+YKqRFf3QNM9dda0txSl
	 AIHFMS7jypwP/ihwhkyoPYIYVvNU6gNZLmLnavn9C8SYGU2FZmTRTPI8v7FGirmmqcJWh
	 bEUgwuHq+Odv+jH13u3Ml0KQ6EMSsTJdftr2KyQigyQ7CDAmvCPib6Nw66p8Ai7ydacY6
	 odAS7UU2bv0FI/3or7BT4kLL/KX2MfhoI/wiWfE/2FvBgIJnKlEjmucLP6QvtfhBIiw+I
	 ebMcV9hxH0dE22dw3a/HZjt/Fz8/PO3Mo7pEcqWh4mIiiNMyrU4aN8bATTVT4W+fl/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=eC4dTcPJ;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6094606A31C
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 09:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6094606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=eC4dTcPJ
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 566121f92;
	Sun, 29 Nov 2026 17:47:35 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: nm@ti.com,
	kristo@kernel.org,
	ssantosh@kernel.org,
	ulfh@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	liguangshuo@mail.sdu.edu.cn
Subject: [PATCH] pmdomain: ti: Unregister TI SCI power domains on removal
Date: Sun, 29 Nov 2026 17:47:34 +0800
Message-Id: <20261129094734.1691703-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa226b3edda03a2kunm12e85a763ff25e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTkIeVk5NGEhKSxlOTEhJHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=eC4dTcPJlfJYrszE6PCZPyhTix1ywbxC6ulF9d0OsadSzrIT4q0zD0Nj8Y0X9qnpWIspWceXMR/bL/0wGd+oR/tw9/nhldudMzBiy0+dDCuYLxfFsDrIBouUFfeDm/RL8/LbmDN1us/ZS4anLSFesP7NnsDi5dQASoca3shGpSg=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=E6xMlHX35cl0w+BChMdRXOwzofuUEIcZMxln9/cp9kY=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

The TI SCI OF provider and power domains outlive their managed storage
on removal. Remove the provider first and pair each successful domain
initialization with a cleanup action that also runs on probe failure.

This issue was found by our static analysis tool under development.

Fixes: efa5c01cd7ee ("soc: ti: ti_sci_pm_domains: switch to use multiple genpds instead of one")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pmdomain/ti/ti_sci_pm_domains.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/ti/ti_sci_pm_domains.c b/drivers/pmdomain/ti/ti_sci_pm_domains.c
index 50898dc43310..efff66bf6917 100644
--- a/drivers/pmdomain/ti/ti_sci_pm_domains.c
+++ b/drivers/pmdomain/ti/ti_sci_pm_domains.c
@@ -218,6 +218,16 @@ static bool ti_sci_pm_pd_is_on(struct ti_sci_genpd_provider *pd_provider,
 	return is_on;
 }
 
+static void ti_sci_pm_remove_domain(void *data)
+{
+	pm_genpd_remove(data);
+}
+
+static void ti_sci_pm_domain_remove(struct platform_device *pdev)
+{
+	of_genpd_del_provider(pdev->dev.of_node);
+}
+
 static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -226,7 +236,7 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 	struct device_node *np __free(device_node) = NULL;
 	struct of_phandle_args args;
 	u32 max_id = 0;
-	int index;
+	int index, ret;
 
 	pd_provider = devm_kzalloc_obj(dev, *pd_provider);
 	if (!pd_provider)
@@ -287,7 +297,14 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 				is_on = ti_sci_pm_pd_is_on(pd_provider,
 							   pd->idx);
 
-				pm_genpd_init(&pd->pd, NULL, !is_on);
+				ret = pm_genpd_init(&pd->pd, NULL, !is_on);
+				if (ret)
+					return ret;
+
+				ret = devm_add_action_or_reset(dev, ti_sci_pm_remove_domain,
+							       &pd->pd);
+				if (ret)
+					return ret;
 
 				list_add(&pd->node, &pd_provider->pd_list);
 			} else {
@@ -314,6 +331,7 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 
 static struct platform_driver ti_sci_pm_domains_driver = {
 	.probe = ti_sci_pm_domain_probe,
+	.remove = ti_sci_pm_domain_remove,
 	.driver = {
 		.name = "ti_sci_pm_domains",
 		.of_match_table = ti_sci_pm_domain_matches,

base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
-- 
2.43.0

