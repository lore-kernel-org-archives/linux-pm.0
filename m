Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796484518;
	b=qGYFo9IQUBrSfNrPs2tzvHC1cfFuhbG33qVw+2snAKiISMZbq28EPRn/Z75Pk+ZQHjyN
	 dT1+OsondPHaOEdt9EfuFE3Ufz2g9Bm1kfLNxk3dtD2duwXQXZTcXc/Whb0AqR8juQSnD
	 QEPDPfD9jzFWOtsR/KRVhwCLsxWP5eff0aWiLddjI89ClEZ8VqbeMocs2syfXEZ0/cjBz
	 4PVOWuiVWqU1RlCMxqmw1MhLj5NGWy6y+bFX7eK4yQ9ZZhw2jBzfd0j5oyyhUUbiBvRca
	 n8zPXIoxnJqFI9fqIZ5m3W1d6UssdOK2eWzDVks2uzxPdIjm6yq1qzZ//u4hdoHqBfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796484518;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=I6XlN/tsE23bn9nixqL0DGiogsbi1MEnSviRuo7E1go=;
	b=5q9Ep6L8hXtQjTPuHfBhHOzeJ7sDaMdl4JsAxCiqdPoLBza2RSMcZki0NvVGRkS6d3rU
	 IOFbEPpALAcaMYpaeHTtNRGyMaATWGFl21L/ggPo3H6Y9T3s5/QEoJ7kBDkAcM91L+78O
	 aknTN9QyWNGvkVCLLRKRzYMqYQn04KErtyEZns9RtB5XU7L7E+dcCdrSY9GhIka/qUpxb
	 UezBCcut+pjwESWZU3CFLyyTDsS7FMu/9bP4YJ2eozTEIHtGUoXXa3jPdIIB2kkhVUqKa
	 Ky4q3mVLz2HcMzufato+oNkKcl5Hb1j2ib8NQ86aqXQ2Ex3m4kiY25wReBjYZ/AAc8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lo49NRwr;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC7E606A322
	for <linux-pm@vger.kernel.org>; Sat,  5 Dec 2026 15:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FC7E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lo49NRwr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=I6
	XlN/tsE23bn9nixqL0DGiogsbi1MEnSviRuo7E1go=; b=lo49NRwr34VbeZkKOm
	cYoF2WSmBHXtVdj3/dlJA/ZxAd/k8t9HqERWw1VqIPBSpcsa8S9VuQON1/LxCC2J
	/DRcMM+dJ7ML15N/KxVOxB+rUi3AgJrC8C/8qw9V6xt1Jltkq3px+Gc9uE/M5p3b
	eCU+wQqWwaBTO1oW0Vbi5L1m4=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3H5tSLRRr4n4vMw--.8298S4;
	Sat, 05 Dec 2026 23:27:19 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: rafael@kernel.org,
	viresh.kumar@linaro.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	ego@linux.vnet.ibm.com,
	zhongqiu.han@oss.qualcomm.com
Cc: linux-pm@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH v3 2/2] cpufreq: powernv: Free the P-state reverse map on init failure and exit
Date: Sat,  5 Dec 2026 23:26:53 +0800
Message-Id: <20261205152653.2722808-3-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261205152653.2722808-1-haoxiang_li2024@163.com>
References: <20261205152653.2722808-1-haoxiang_li2024@163.com>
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
X-CM-TRANSID:_____wD3H5tSLRRr4n4vMw--.8298S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7trWUCr43KF4UGrWkXFW7XFb_yoW8CrWrpF
	Wku3y5Kay8tas7ta1aqF48uFy5uF1ku343G34fKw1SvFnxCFySga4kGFyjqrWYkrs5uF1S
	y3Wrtw17Gw4DGw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zZg4U5UUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7hhBr2sULVg3dgAA3T

init_powernv_pstates() allocates hash entries to build the P-state
reverse map. These entries are leaked if allocation fails partway
through initialization, if subsequent chip initialization or cpufreq
driver registration fails, or when the module is unloaded.

Add a helper to free the reverse map and call it on all relevant
initialization failure paths and during module exit.

Fixes: 332f0a01f0dd ("powernv-cpufreq: Fix pstate_to_idx() to handle non-continguous pstates")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/cpufreq/powernv-cpufreq.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/cpufreq/powernv-cpufreq.c b/drivers/cpufreq/powernv-cpufreq.c
index 42ff23e14095..7015beec3f9d 100644
--- a/drivers/cpufreq/powernv-cpufreq.c
+++ b/drivers/cpufreq/powernv-cpufreq.c
@@ -1108,6 +1108,18 @@ static inline void unregister_all_notifiers(void)
 	unregister_reboot_notifier(&powernv_cpufreq_reboot_nb);
 }
 
+static void free_pstate_revmap(void)
+{
+	struct pstate_idx_revmap_data *entry;
+	struct hlist_node *tmp;
+	unsigned int bucket;
+
+	hash_for_each_safe(pstate_revmap, bucket, tmp, entry, hentry) {
+		hash_del(&entry->hentry);
+		kfree(entry);
+	}
+}
+
 static int __init powernv_cpufreq_init(void)
 {
 	int rc = 0;
@@ -1142,6 +1154,7 @@ static int __init powernv_cpufreq_init(void)
 cleanup:
 	clean_chip_info();
 out:
+	free_pstate_revmap();
 	pr_info("Platform driver disabled. System does not support PState control\n");
 	return rc;
 }
@@ -1152,6 +1165,7 @@ static void __exit powernv_cpufreq_exit(void)
 	cpufreq_unregister_driver(&powernv_cpufreq_driver);
 	unregister_all_notifiers();
 	clean_chip_info();
+	free_pstate_revmap();
 }
 module_exit(powernv_cpufreq_exit);
 
-- 
2.25.1

