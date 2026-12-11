Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980809;
	b=h8unEDfXv9t2GWuhYLHt4x5T0U5HLrpI8RORuRggxDh71DGeRVnuhhyZVrtc6n19T0xc
	 aX+zXiMZP3eSMzFmnC2k3HlmPQRtFWbaAZGrrx7tqLyQ+OM0B5kUDBh5QxKKApx+qFJR+
	 gUQfxIYdH6Jt6PIFs59/Tb1HpNgUTmcITFDYvAX7nb5r20XdXZEJ+nVRupAv0p9DUudWa
	 ZxCvOTeUNGNb5Hq/6ACRLXeHPy0Oabdg6fJXBi+/Y/3XYlAweFueyBu2DrSlrVNr3Mo80
	 bw8ObQk637A+Gb3SBZeeald9ySI+XO4EVDqg/4pcP5YjQnLeNKu1fV6luBzG2cX1gng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980809;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=9L7eoIIk1J+CwRS6p3OIpDDwUPalIi0XjjbUkl9aN4A=;
	b=K3Y9bI36HMKMbKcEcVNrCxRmebP94xn4MrSF3r73TzlIjs7L/rNOxmRJiy1hLNoyC6Ih
	 4aO2lN/f4XtyzlMZvnAqPbxYCBHSqPIg27nNRO1t+ULfE/Yq+3K9rV0Nq5MuMTdgXDcor
	 HjzGQ4zMhjsVJOkLHWSYrqfppCUufr4gIpDac2U2z4g4wZU7hn1xtc4uKwEKLsKK+Bkre
	 znH6Rmk7sVcOnoiHSRlOgzBbvbAvygDwTVmM5JKFRJeIpYfvCRQ+BvYmio4XJn4DpIDd5
	 E9/KxiPgHpJsT6w4q3XcRgv0QS7L72gAmi6AYNR1D6wnzgbD36xVgUZzQ8N/6F3E+sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=cmG5aHAd;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498E8606A331
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 09:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 498E8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=cmG5aHAd
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709659858;
	Fri, 11 Dec 2026 17:20:05 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: ulfh@kernel.org
Cc: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH 1/2] pmdomain: sunxi: Unregister H6 PPU domains on driver removal
Date: Fri, 11 Dec 2026 17:20:02 +0800
Message-Id: <20261211092003.1138803-2-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa264670dfc03a2kunm21f51c61b61ca
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZS0lNVh9OGE9MH0sYHR5MHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=cmG5aHAd+C7sz1KT5E3UoOcJIEpJw/arUZTW3WYpZWcYjWxv+3KoJ6cnvLQrAJXXEJjvDg2L3ur7tRZvu6EPurcHuyiFfzPoG5AeKLYHQQOlJT3FhJC2Ul+2zhxwClw6byrLm0Y/PiEcQsTALiZdyIt0MJRiPky6hPHTulhBrGo=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=9L7eoIIk1J+CwRS6p3OIpDDwUPalIi0XjjbUkl9aN4A=;
	h=date:mime-version:subject:message-id:from;

Unloading the H6 PPU driver leaves its OF provider and power domains
registered after their backing storage is freed. Delete the provider and
remove the domains before releasing the device resources.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: ca677196a91f ("pmdomain: sunxi: add H6 PRCM PPU driver")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c b/drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c
index cde5a27e0809..ed9d0fd4049c 100644
--- a/drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c
+++ b/drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c
@@ -182,6 +182,16 @@ static int sun50i_h6_ppu_probe(struct platform_device *pdev)
 	return ret;
 }
 
+static void sun50i_h6_ppu_remove(struct platform_device *pdev)
+{
+	struct genpd_onecell_data *ppu = platform_get_drvdata(pdev);
+	int i;
+
+	of_genpd_del_provider(pdev->dev.of_node);
+	for (i = ppu->num_domains - 1; i >= 0; i--)
+		pm_genpd_remove(ppu->domains[i]);
+}
+
 static const struct of_device_id sun50i_h6_ppu_of_match[] = {
 	{ .compatible	= "allwinner,sun50i-h6-prcm-ppu",
 	  .data		= &sun50i_h6_ppu_data },
@@ -193,6 +203,7 @@ MODULE_DEVICE_TABLE(of, sun50i_h6_ppu_of_match);
 
 static struct platform_driver sun50i_h6_ppu_driver = {
 	.probe	= sun50i_h6_ppu_probe,
+	.remove	= sun50i_h6_ppu_remove,
 	.driver	= {
 		.name			= "sun50i-h6-prcm-ppu",
 		.of_match_table		= sun50i_h6_ppu_of_match,
