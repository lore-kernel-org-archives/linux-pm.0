Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215981;
	b=dyRT4sCOHPc2yxi43AMORUtBfqvZ/vFB7s1gzpJEx/6uh5P8iJTUGDpDXqR485xUxW/c
	 RKbV18YINins9eoDqICpiKfJdPs563f7Q5dpX3mBg0T/HzTLF8GhDGhJtR2XvOSFHtgwC
	 0rWWmX2xv00oFIdgiqYagb3KVRvgQ9nPwyjXJqlhlEl7nn7eJa5ch529rCXHMiIJy+G23
	 JFTS7fP7Vxa4njZTwV/fhNf18l5rGtnjIjjloKv2k9Fkvc9FDW22mIYCONK0E1dib5QP6
	 tQ0vbkMgVVuG+9xN64SLhxjT+Tn1bvy3YAwukpq4BQ9hXMLgKuMv07vkTH+vdhqC9tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215981;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=S9yUK/qdwgTitdHV75B3HcriocVG+zu7zWrR+NycW8g=;
	b=vgE4hPvmB7mQRYAoNAVTxrnHqT+1j9pT1QdmO+Gs4RajI3zRZGowRiHRtKXNHz73Bxez
	 L50kLq0+/V+wMUpBcmsE1gK/ftaZ4sWBDPGBj1IHSLvx5tdxxpQw/dS85ViB5rBB3V1IC
	 iDufw+82gpWlArDkjK57RmSUA5WbFvkC+W8WOLOxmrPGp6gjktwlHgAjK1zL5CAZYbvDJ
	 BogjDDHJmLG7FUnNex5+UXpahs8EvujKLfrXhNkVfzb9zF50swwtvPuX5zkcEbcIIIDTv
	 v7myFAC6wWFzjjhQn7flBgm3UWVzmB48lYPAeLarID8TJAbGxVAp4PZZo0dsQ/U0yRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=L9Ku+b1G;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6427A606A330;
	Wed,  2 Dec 2026 12:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6427A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=L9Ku+b1G
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56d68c4ab;
	Wed, 2 Dec 2026 20:52:51 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: ulfh@kernel.org
Cc: viresh.kumar@linaro.org,
	swboyd@chromium.org,
	quic_rjendra@quicinc.com,
	robh@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH] pmdomain: qcom: rpmpd: Unregister the OF provider on removal
Date: Wed,  2 Dec 2026 20:52:50 +0800
Message-Id: <20261202125250.183022-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa236d09ccd03a2kunmded6a68e4c6764
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHR1IVkNISEwaSBpITUsfHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=L9Ku+b1GcrYIbctCYX5LM6HdeuMCcZKuh9vciYlJ40I6Jh55sA4PIX0steKCqDXTMQs5FLgLR7XQXr8jMAdZfFhAgnUCcK2XBza3Ys+H8wsTSOj+QyIcX9qHjDHOCIhrTbjIYLYQkWgECEpN1/IyHgMFRzyR9R2H09OsNRa/yok=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=S9yUK/qdwgTitdHV75B3HcriocVG+zu7zWrR+NycW8g=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

The SMD RPM parent depopulates the RPMPD child when it is removed.
The child's devres-managed onecell table is then freed while the OF
provider still refers to it.

Register a managed cleanup action after allocating the lookup table
and before registering the domains, so a failure to allocate the
action can abort probe before any domains are registered. If OF
provider registration fails, discard the action and return the error.

On device removal the action unregisters the provider before devres
frees the lookup table.

Fixes: bbe3a66c3f5a ("soc: qcom: rpmpd: Add a Power domain driver to model corners")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
Codex helped analyze devres ordering and revise the cleanup and commit
message.

 drivers/pmdomain/qcom/rpmpd.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/qcom/rpmpd.c b/drivers/pmdomain/qcom/rpmpd.c
index 1a952cd..bdc8635 100644
--- a/drivers/pmdomain/qcom/rpmpd.c
+++ b/drivers/pmdomain/qcom/rpmpd.c
@@ -1082,9 +1082,15 @@ static int rpmpd_set_performance(struct generic_pm_domain *domain,
 	return rpmpd_aggregate_corner(pd);
 }
 
+static void rpmpd_del_provider(void *data)
+{
+	of_genpd_del_provider(data);
+}
+
 static int rpmpd_probe(struct platform_device *pdev)
 {
-	int i;
+	struct device_node *np = pdev->dev.of_node;
+	int i, ret;
 	size_t num;
 	struct genpd_onecell_data *data;
 	struct rpmpd **rpmpds;
@@ -1113,6 +1119,11 @@ static int rpmpd_probe(struct platform_device *pdev)
 
 	data->num_domains = num;
 
+	/* Allocate the cleanup action before registering any domains. */
+	ret = devm_add_action(&pdev->dev, rpmpd_del_provider, np);
+	if (ret)
+		return ret;
+
 	for (i = 0; i < num; i++) {
 		if (!rpmpds[i]) {
 			dev_warn(&pdev->dev, "rpmpds[] with empty entry at index=%d\n",
@@ -1139,7 +1150,11 @@ static int rpmpd_probe(struct platform_device *pdev)
 			pm_genpd_add_subdomain(rpmpds[i]->parent, &rpmpds[i]->pd);
 	}
 
-	return of_genpd_add_provider_onecell(pdev->dev.of_node, data);
+	ret = of_genpd_add_provider_onecell(np, data);
+	if (ret)
+		devm_remove_action(&pdev->dev, rpmpd_del_provider, np);
+
+	return ret;
 }
 
 static void rpmpd_sync_state(struct device *dev)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
