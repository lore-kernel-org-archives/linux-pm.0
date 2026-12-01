Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133742;
	b=xDv+exm3Nc6GZVXNe3gsAynb5nP2R1GMRY9ChkV71aA5+cff+seH3Gcavzz28huXJmsg
	 DNaBGqa4WxfCrY4T5qGx43AaLJxY+JmgU90/ffC5ZWzuPFoPSUeMIgP9b9rdS+HgTQU0v
	 rePbXDiwDxa6NkwOVRNco5xhw6CxPngOfEJfn+PVedzscaY8JSl4GygvnV1rZa2iPhgNp
	 2W23Kdx5bRc+EvM0QRGbTSHBcI7cTNDDgd2mxiBo9eE0NAEoUxJ/nnJ2VqetR2EJH568+
	 X/ti/82+o/BZbF/WPvjEFdZEORrHKlc0otwiwJmhnYvCgAgegngjy8hDPfxB31EUYvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133742;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=HktehUYz9Hwxf4PpnBwS4Ai9Lw9q/UJ39WEeLGlCaZc=;
	b=X5pdkjww/+TPLv5I1TwC+Tqp64LDKH8p4vhhhnLcgHNtaT5jvcPrmHCTZpiM+OLkbTue
	 D38FoT8TqMKOraq2VYb+aiVHtSG6Ws52DCsuoXE5FGcGWrsEoUmt78wyzldaREOqQbbb2
	 oe1dlIQ9a2Yu03Go3y6rxY7wubJYmddu0qEwqURl3QNAxKnn2h/v8i+93jAc78jajMBJM
	 NzrrwVbwB4SMzQ+RmKzvOJQJX65cSnA8kXmZCREHhPjSJX+0icJ5GqWs4aHwgaAB15nyX
	 0lENquawX5xAwguIJUT9N3BCuaMfJRAnAAcO+dOBrTPu6JiepVNQxRk/ZMAIjdPes/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=GHKpuOBV;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06EDE606A320;
	Tue,  1 Dec 2026 14:02:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06EDE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=GHKpuOBV
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56b0815f9;
	Tue, 1 Dec 2026 22:02:15 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: ulfh@kernel.org,
	krzk@kernel.org,
	peter.griffin@linaro.org
Cc: alim.akhtar@samsung.com,
	m.szyprowski@samsung.com,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH] pmdomain: samsung: Fix potential stale domain on probe failure
Date: Tue,  1 Dec 2026 22:02:14 +0800
Message-Id: <20261201140214.3318398-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa231e9cc0d03a2kunm757488fa487bfb
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSE9NVkNNQhhIQkxLH0pLGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=GHKpuOBVadj0kES1KNaT5SDa8tz3o78nm3vE+1fd+ZLJURHWKFcytwfZXzcDF3NhE3tHo3TZQM+2859MltjS2tY4IYX+FRNN3Umuuc4z90QOCl4fKeEVbND7TxJJNr8hKUKLeLctONoq5lKKAjRjoC6buqrmJruhe/+kF7R5lak=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=HktehUYz9Hwxf4PpnBwS4Ai9Lw9q/UJ39WEeLGlCaZc=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

A provider-registration failure releases the managed domain while
leaving it on the generic power-domain list. Subsequent list traversal
can access freed memory.

Remove the domain on that error path and unmap its registers. Also
handle domain initialization failure before attempting to publish the
provider.

Fixes: c09a3e6c97f0 ("soc: samsung: pm_domains: Convert to regular platform driver")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index c8c2ea06e990..07294a12107c 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -139,11 +139,18 @@ static int exynos_pd_probe(struct platform_device *pdev)
 
 	on = readl_relaxed(pd->base + 0x4) & pd->local_pwr_cfg;
 
-	pm_genpd_init(&pd->pd, NULL, !on);
+	ret = pm_genpd_init(&pd->pd, NULL, !on);
+	if (ret)
+		goto unmap;
+
 	ret = of_genpd_add_provider_simple(np, &pd->pd);
+	if (ret) {
+		pm_genpd_remove(&pd->pd);
+		goto unmap;
+	}
 
-	if (ret == 0 && of_parse_phandle_with_args(np, "power-domains",
-				      "#power-domain-cells", 0, &parent) == 0) {
+	if (of_parse_phandle_with_args(np, "power-domains",
+				       "#power-domain-cells", 0, &parent) == 0) {
 		child.np = np;
 		child.args_count = 0;
 
@@ -156,6 +163,10 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	}
 
 	pm_runtime_enable(dev);
+	return 0;
+
+unmap:
+	iounmap(pd->base);
 	return ret;
 }
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
