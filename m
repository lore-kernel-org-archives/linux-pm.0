Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133741;
	b=flRmF6BmEI/Dqz/IYc6C2fJIIKHxljqhrNQABKv2gsyCCsp+QP1yecA9q8EEK2eUaql6
	 WdpgeevnAOb46BGXuLktlxmW1mT3YXbUOt/AmSy/JMcigQ68RAqU6ISwdmvEpPt0JtM2G
	 Bht/JAoHLshn6ak71y0VTydTNxcQYA9gJFpss/qmpDwY5ya+6GqpoSibCnT8BNuunYDsQ
	 /IVnboyETov0LuRptuOScJwm5NLDvBACMAnIM60I16yzFokjIqFChpLwt4kZRK4YHf6Zj
	 ndlUDWrG5ramBOIb0QIPyjavCSUoR0NLN+TiMJMHupCGgB+By9PyNIW9grb73RZ2eeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133741;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Cf1uvR/Wu35OIrny2Ucga3OEiXShh/aT8WdAzwSH9Nk=;
	b=xJzrzcQdqv3YQYFZFyiO9voh0erbcgN44CFUBJf6HF1ztTANdFpuDZN7OBHHi8Rldo2W
	 uQrZ+BS6kRIgeV6mzXr8uhCo14NpVcrUr7EgNL5RnIs7Ruo3ZmaEUzW91cTxzKd6kvtxC
	 BedxCP5NRiXLag6wcxN4rHJD5/uaJLw9CPrNg/HY4DVHgWXSWiLqZqMqEDKdUZELU0VVn
	 FHttw3wGzd8Fy3IqKamx2LsHe8pe8xIESeV39m4S70JyvtsclfJf0W6L3UmFTY9FQTeqD
	 oJB9s4l6SzHH1gWmys12ZCyYehr6MGDHD8fE535qf7fx3Hed2JfNKcEJ1Fcq3j6LfoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=KEe2NZhi;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F17606A327
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 14:02:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06F17606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=KEe2NZhi
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56b0815fa;
	Tue, 1 Dec 2026 22:02:16 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: ulfh@kernel.org,
	afaerber@suse.de,
	mani@kernel.org
Cc: linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-actions@lists.infradead.org
Subject: [PATCH] pmdomain: actions: Fix potential stale domains on probe failure
Date: Tue,  1 Dec 2026 22:02:16 +0800
Message-Id: <20261201140216.3318420-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa231e9d1ee03a2kunm67b06599487bfd
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTEIeVhkYTxlCGRpISUpPTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=KEe2NZhi7oLR13568A/VUGgNIIR+/Now8BvtJdn/kD+lLkqQ2gD8nAIKVgqs8/smYV//Vgdyx9f+Iaho/Reu4wRJo0KOhQ6n1H36uYiAL65TRRGieuIm86f4fDtqTIpUGkmmnpys8YcJob8oS3QIwl/yNFAQcAU9kklP7dLrEsM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=Cf1uvR/Wu35OIrny2Ucga3OEiXShh/aT8WdAzwSH9Nk=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

If initializing a later domain or registering the provider fails, probe
cleanup frees domains already linked into the generic power-domain list.
A later domain-list traversal can then access freed memory.

Check domain initialization errors and remove successfully initialized
domains before returning a probe error.

Fixes: aa9f800ded78 ("soc: actions: Add Owl SPS")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pmdomain/actions/owl-sps.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/actions/owl-sps.c b/drivers/pmdomain/actions/owl-sps.c
index 793c63f30635..48d32c114804 100644
--- a/drivers/pmdomain/actions/owl-sps.c
+++ b/drivers/pmdomain/actions/owl-sps.c
@@ -76,6 +76,7 @@ static int owl_sps_power_off(struct generic_pm_domain *domain)
 static int owl_sps_init_domain(struct owl_sps *sps, int index)
 {
 	struct owl_sps_domain *pd;
+	int ret;
 
 	pd = devm_kzalloc_obj(sps->dev, *pd);
 	if (!pd)
@@ -88,7 +89,9 @@ static int owl_sps_init_domain(struct owl_sps *sps, int index)
 	pd->genpd.power_on = owl_sps_power_on;
 	pd->genpd.power_off = owl_sps_power_off;
 	pd->genpd.flags = pd->info->genpd_flags;
-	pm_genpd_init(&pd->genpd, NULL, false);
+	ret = pm_genpd_init(&pd->genpd, NULL, false);
+	if (ret)
+		return ret;
 
 	sps->genpd_data.domains[index] = &pd->genpd;
 
@@ -126,16 +129,21 @@ static int owl_sps_probe(struct platform_device *pdev)
 	for (i = 0; i < sps_info->num_domains; i++) {
 		ret = owl_sps_init_domain(sps, i);
 		if (ret)
-			return ret;
+			goto remove_domains;
 	}
 
 	ret = of_genpd_add_provider_onecell(pdev->dev.of_node, &sps->genpd_data);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to add provider (%d)", ret);
-		return ret;
+		goto remove_domains;
 	}
 
 	return 0;
+
+remove_domains:
+	while (i--)
+		pm_genpd_remove(sps->genpd_data.domains[i]);
+	return ret;
 }
 
 static const struct owl_sps_domain_info s500_sps_domains[] = {

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
