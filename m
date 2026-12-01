Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133743;
	b=og2K7ILc3UZvvPlFNQzGuPs1tnPzBiDRdmBi+vUB8fKiTd6+dywxfMucxrJn+v10/+Zm
	 PjWHSnhhVkm28JVU/nTn9v76isyNhf84sGTb7V9TPQhEsnpCZ5eatsRAvtKqhK77Gey9m
	 sY4Q+tpKFu0eTtHrif/FpZMlfQIFjLb90Z2XsajKJl3Bonq9QwWJCOuEkeRbh8DZafjdr
	 ktRRs3FxLlxxM3ac3ZcTe/8vUbUXPwGXZTYYBhLaqLCuB7XsAliX89fRISkllGNonEg4O
	 klj2xHuZmnhaLMENJeteB+7DJIsO+9w/8m7T28r5HTOrUiQK2ZYJ1yPpUDKqODS4aig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133743;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=pPQlB25JTnupxsc+V9HmNyIuB7pV/x/zHXdiWMVUKE0=;
	b=Kvruoxt8Z9K877jmNCOPLksUvjvaqMSqhB9eKr1Q+NIkLlPE+sB+eKgLYuEUJuZ1xCXt
	 PPGnwBV7dWdd5F8B+GuYQCnCAxb51Lxhct1BP5klbqSIGK3f4GgBb8IKpdtg+TA4PxpM4
	 uwZk5SsABiyUOVppmC6MqUEZMQ8BDus7CBddvb58hL+d9/PPxhfpG0lcBzJ4xV2tNsWIS
	 IMUmYFcVZW1ugPLb9vyda4LOAHrwiu7YornYhHcIjz3fcpkdu5GsOnI20yXxmhvi0DAIc
	 fxI6p5z94u1ddWPCJIkoypX9A0B8I6x276W/EIJSmmh1ezcaeSVzTpG8e+Ut5QCesbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=fCk+wzF6;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EC8606A331
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 14:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24EC8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=fCk+wzF6
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56b0815fd;
	Tue, 1 Dec 2026 22:02:18 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: walker.chen@starfivetech.com,
	changhuang.liang@starfivetech.com,
	ulfh@kernel.org
Cc: conor.dooley@microchip.com,
	heiko@sntech.de,
	linux-pm@vger.kernel.org
Subject: [PATCH] pmdomain: starfive: Fix potential stale domains on probe failure
Date: Tue,  1 Dec 2026 22:02:17 +0800
Message-Id: <20261201140217.3318442-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa231e9d7bc03a2kunm7ae6c267487c03
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDH0xJVk5KHx1KHhkZSR5PGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=fCk+wzF6AUMzEjnBs/5uOA/ZMeFyZyIheZ0li4v7emrIS+kMEosRLQGr65p1fXNpkwnUr1g6aTgTfKWrFmSgx1P8GaWbmf1/NIaJxzcnOhl7LNbzcpwF1MTZxWZO9YP5Xb6i/7sEC2GdJ1ykyWWJyxRMMdGOQs8yja+7T5I+qqU=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=pPQlB25JTnupxsc+V9HmNyIuB7pV/x/zHXdiWMVUKE0=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

If initializing a later domain or registering the provider fails, probe
cleanup frees domains already linked into the generic power-domain list.
A later domain-list traversal can then access freed memory.

Check domain initialization errors and remove successfully initialized
domains before returning a probe error.

Fixes: 08b9a94e8654 ("soc: starfive: Add StarFive JH71XX pmu driver")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pmdomain/starfive/jh71xx-pmu.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/starfive/jh71xx-pmu.c b/drivers/pmdomain/starfive/jh71xx-pmu.c
index c48fadfd412a..78fd33a4dc92 100644
--- a/drivers/pmdomain/starfive/jh71xx-pmu.c
+++ b/drivers/pmdomain/starfive/jh71xx-pmu.c
@@ -309,7 +309,9 @@ static int jh71xx_pmu_init_domain(struct jh71xx_pmu *pmu, int index)
 
 	pmd->genpd.power_on = jh71xx_pmu_on;
 	pmd->genpd.power_off = jh71xx_pmu_off;
-	pm_genpd_init(&pmd->genpd, NULL, !is_on);
+	ret = pm_genpd_init(&pmd->genpd, NULL, !is_on);
+	if (ret)
+		return ret;
 
 	pmu->genpd_data.domains[index] = &pmd->genpd;
 
@@ -361,19 +363,24 @@ static int jh71xx_pmu_probe(struct platform_device *pdev)
 		ret = jh71xx_pmu_init_domain(pmu, i);
 		if (ret) {
 			dev_err(dev, "failed to initialize power domain\n");
-			return ret;
+			goto remove_domains;
 		}
 	}
 
 	ret = of_genpd_add_provider_onecell(np, &pmu->genpd_data);
 	if (ret) {
 		dev_err(dev, "failed to register genpd driver: %d\n", ret);
-		return ret;
+		goto remove_domains;
 	}
 
 	dev_dbg(dev, "registered %u power domains\n", i);
 
 	return 0;
+
+remove_domains:
+	while (i--)
+		pm_genpd_remove(pmu->genpd_data.domains[i]);
+	return ret;
 }
 
 static const struct jh71xx_domain_info jh7110_power_domains[] = {

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
