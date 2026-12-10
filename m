Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903794;
	b=SNkIAGifZHyiZNJVA5QVImcrbiWsNRhQAKVGuQn6XgeA0glF5o0NXhws4CAvbK+dO6mY
	 mKkkufxknEDKoebZMfB9LRl1hyUeKWqiE1wgON/pGGLASm3JsdujbnrntJEfRbRnoCO7l
	 SsOoBTVyNdmCh4GJOG8wT6vPaE9yd+letZ+iIGS+IRwXeSWpDcm98KIVHQcp5Dgewd8Tu
	 CaQtKyhligBzRHuskJ+Qpd1jRFWvnUQZAmXSrdwfU/rumoqzeIG53zTJA3gRcO5xkIIwx
	 EpkwTGHho+tYBNCxK7ZYTccoPEn1UuseIOoZfmYxL9oV8f5b0wpXwjptChM9pbOE3mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903794;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=TWtlvr4zDjoTBAf3EFdYAElBaIUumvPClnRxh8mCNaA=;
	b=pPmW8vkpaMnbWhr1W4Ey20G3NgtlZ+5NzYf7O1Xm+ihG/8CjVAlFCo6d7OzAyInQRtYY
	 a3egN45aGKLNEd4+3D6fM7G2tc6j4S7Wm0zjtNymEvrgWXst/lJaMYrEXTsTWW8J46bwE
	 UbAdtLTbWDBt0T1Oebsf721/OHC/aJiWAuSx2+q3xmm9oKJj3FXJmGupa+NZUUXFIFCly
	 DjvCOXNqN7M52K/GEJoWTk8r/oFjW/crFH3yHmyEwCv756jl6cdDDWgaqfC6cE0l2veWb
	 y9/bfSRuu6YBkMzLN86JuCrrqZ4pgAU+DoSDlgbzBqhpaMMqidXxMl83oS3yQ3j7jYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=d+EtJiBP;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0905B606A330
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0905B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=d+EtJiBP
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70758e825;
	Thu, 10 Dec 2026 19:56:30 +0800 (GMT+08:00)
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
Subject: [PATCH 3/3] pmdomain: marvell: Unregister the PXA1908 provider on removal
Date: Thu, 10 Dec 2026 19:56:20 +0800
Message-Id: <20261210115620.123676-4-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa25fcfe8c303a2kunm8cd6c27a8084c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTk8dVkNNHkpKHUlNS00aSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=d+EtJiBP5Z3S3mHDtFPAj8zv3Co/rfmZtxwkut6mTk1aQt+/NehcTpjhphJCw/3gnOOX8jYIvCciYuA0jn5tRtO0sCVUCtXNj9lNhdEwPENsqHRrmO8KeCfvKpxs2YGryT2pl4MgWe0IMMRR/7wD8xjTWGAzLe9JYZYzvmqsvUM=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=TWtlvr4zDjoTBAf3EFdYAElBaIUumvPClnRxh8mCNaA=;
	h=date:mime-version:subject:message-id:from;

The provider keeps a pointer into the auxiliary device's managed data
and prevents pm_genpd_remove() from removing the domains. Delete the
provider before tearing down the domains. Also unwind initialized
domains when provider registration fails and clear their initialization
flags after removal.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: 6f51a04551d1 ("pmdomain: marvell: Add PXA1908 power domains")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 .../pmdomain/marvell/pxa1908-power-controller.c  | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/marvell/pxa1908-power-controller.c b/drivers/pmdomain/marvell/pxa1908-power-controller.c
index a156541803d8..d35e595f90c6 100644
--- a/drivers/pmdomain/marvell/pxa1908-power-controller.c
+++ b/drivers/pmdomain/marvell/pxa1908-power-controller.c
@@ -191,7 +191,7 @@ static struct pxa1908_pd domains[NR_DOMAINS] = {
 	},
 };
 
-static void pxa1908_pd_remove(struct auxiliary_device *auxdev)
+static void pxa1908_pd_remove_domains(struct auxiliary_device *auxdev)
 {
 	struct pxa1908_pd *pd;
 	int ret;
@@ -209,9 +209,17 @@ static void pxa1908_pd_remove(struct auxiliary_device *auxdev)
 		if (ret)
 			dev_err(&auxdev->dev, "failed to remove domain '%s': %d\n",
 				pd->genpd.name, ret);
+		else
+			pd->initialized = false;
 	}
 }
 
+static void pxa1908_pd_remove(struct auxiliary_device *auxdev)
+{
+	of_genpd_del_provider(auxdev->dev.parent->of_node);
+	pxa1908_pd_remove_domains(auxdev);
+}
+
 static int
 pxa1908_pd_init(struct pxa1908_pd_ctrl *ctrl, int id, struct device *dev)
 {
@@ -279,10 +287,12 @@ pxa1908_pd_probe(struct auxiliary_device *auxdev, const struct auxiliary_device_
 			goto err;
 	}
 
-	return of_genpd_add_provider_onecell(dev->parent->of_node, &ctrl->onecell_data);
+	ret = of_genpd_add_provider_onecell(dev->parent->of_node, &ctrl->onecell_data);
+	if (!ret)
+		return 0;
 
 err:
-	pxa1908_pd_remove(auxdev);
+	pxa1908_pd_remove_domains(auxdev);
 	return ret;
 }
 
