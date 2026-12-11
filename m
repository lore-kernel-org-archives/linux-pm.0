Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980810;
	b=0VogA9rouVfLhIGSqNDUAJKux7y4ZRzYHbA6YJ/61CocoHvki26rsgxajIikcgy+bKH6
	 X6vbVTJWPmpgVbIKh1e4X8efYDMMdzLjOzCl+Dc2CIO63+Iu17uhBgs/tvnwUPWokkOzH
	 uESinb5njkxLFKQyKayYnIG4DDlGYD1xHEmfIQ1ZIlXq6POFwFRZ87dE+z7++hkhNSZGG
	 3t312j5aHAxgMvtULDHhefjMPdQp8gfXgA+PSUVrMCdCiM3BBPoaOpAFFfRWm9AvvAJ+r
	 6OadkCYfw9R3Joyq4TAlQbX7J9yt6FO3LtvN++zo5mGnOEyJEknb/5gwt+Zfta8gKHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980810;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=0hLN1jX73jCWJjcsgNG5zExGgR/8TXrn10udiaYMy2k=;
	b=U8gxPTTfy3r638d5YEeNbDRzAC6+K+2PDaCnhOInnYDV5LHkyeals5rLwWkYgwFs2/nZ
	 Hd2hNWxS586yy3Nndt0XjsGjy59L3bFVBH4tbQ7xT7/O7IYZk/mloHEq69tsjNUWnFBWY
	 saJtHxPeZH/cqqQbu90vHdEWso+Kl7qCtxLvMMYG0WABAratcovrD90Pn5ltsArO7OGYM
	 794VNFXHWyJ4vav+IoGD/8vtzufXEqFe207cht/xL1DAfNiGe5TPWmvcBhMS+1Xh9RW3+
	 PxNvX7VtxiDyyvJrrKeasBumn54UU5MX4UHfaPff+0C/UFXZBMYQY/XIqYw4SVw+vkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=c0o3xJX7;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A591F606A327
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 09:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A591F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=c0o3xJX7
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70965a461;
	Fri, 11 Dec 2026 17:20:05 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: ulfh@kernel.org
Cc: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH 2/2] pmdomain: sunxi: Unregister PCK-600 domains on driver removal
Date: Fri, 11 Dec 2026 17:20:03 +0800
Message-Id: <20261211092003.1138803-3-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211092003.1138803-1-202300460064@mail.sdu.edu.cn>
References: <20261211092003.1138803-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa26467111603a2kunm21f51c61b61d2
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHUJDVhkYTkhKTxhLHh5DSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=c0o3xJX7ofJ9Et/cUL8m/JAVZaTNCfMtjBn7IsfGetjoWLh48Q/iWtguSUxW7WOuf7CQMbj5e3+y/OwOy8xif7bXAiHJNWKH18Vp9QQ7ZDAqAdOMuf2m3+RrfOqLpY9GMvz+pHYU8+k9vDh6o65P3tHAEIlYj6kHA8bmX1lFEBs=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=0hLN1jX73jCWJjcsgNG5zExGgR/8TXrn10udiaYMy2k=;
	h=date:mime-version:subject:message-id:from;

The PCK-600 driver leaves its OF provider and power domains registered
on module unload. Delete the provider and remove the domains before
their managed storage is released.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: 76e4310115ca ("pmdomain: sunxi: add driver for Allwinner A523's PCK-600 power controller")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pmdomain/sunxi/sun55i-pck600.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/pmdomain/sunxi/sun55i-pck600.c b/drivers/pmdomain/sunxi/sun55i-pck600.c
index 81c3b18a38a4..781ed91369c6 100644
--- a/drivers/pmdomain/sunxi/sun55i-pck600.c
+++ b/drivers/pmdomain/sunxi/sun55i-pck600.c
@@ -202,6 +202,17 @@ static int sunxi_pck600_probe(struct platform_device *pdev)
 	return ret;
 }
 
+static void sunxi_pck600_remove(struct platform_device *pdev)
+{
+	struct sunxi_pck600 *pck = platform_get_drvdata(pdev);
+	struct genpd_onecell_data *genpds = &pck->genpd_data;
+	int i;
+
+	of_genpd_del_provider(pdev->dev.of_node);
+	for (i = genpds->num_domains - 1; i >= 0; i--)
+		pm_genpd_remove(genpds->domains[i]);
+}
+
 static const struct sunxi_pck600_pd_desc sun55i_a523_pck600_pds[] = {
 	{ "VE", }, { "GPU", }, { "VI", }, { "VO0", }, { "VO1", },
 	{ "DE", }, { "NAND", }, { "PCIE", },
@@ -256,6 +267,7 @@ MODULE_DEVICE_TABLE(of, sunxi_pck600_of_match);
 
 static struct platform_driver sunxi_pck600_driver = {
 	.probe = sunxi_pck600_probe,
+	.remove = sunxi_pck600_remove,
 	.driver = {
 		.name   = "sunxi-pck-600",
 		.of_match_table = sunxi_pck600_of_match,
