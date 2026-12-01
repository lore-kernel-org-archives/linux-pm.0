Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141346;
	b=MJGmFeRx0q2ma3UNdHfwY8Yn/Q0eno+vN7wT1kirUdEO2/A7OT/iOtKUcKUhz28mFjOo
	 bbvo/3mRmitLp1xTTH403lib8hbLF62VU+bd62iBkVLQ/qSAVnGwdhAafx/SSdjVBywsO
	 XV0/biPSq8zyr0VZwvPLus3x1xHC7WtqNmc/tgK8QDzO49qXlKIL1Y1P+YLHwNGGEC6Wx
	 WyRs9d9I01N0hrdB2Ov+QWO2+h4iW0bbL1WpnhU71JRWrylC+uOnAnUrSIVuuarKhaKb8
	 Hfo9B6NRXoD/DJ6TnlHewZwnCrgIn3YUBLR5444CLs8dDIJ8CzkGsf+w7hb8s+jMdsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141346;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=5c2Tu/bYXK1MM5Zq4zZRN8aLL+8OIi7+MPwofOdsY40=;
	b=cxfc45vHMxXM/R5IORB4L86uAhGdNGgx+L1i33FeJW+UbsPVfW65pIUC0yyv+Fg3B2P1
	 VA72ZqMe3jp1OfqLyhUppL6CCqusOVURGIIvth+yu0oDQxKVFmL8ZD5M++1yrVlkpD6Lp
	 vGLRqGVddn0I6K92esF+93805hUI7oVfy5mARxk+oKy6EXVR/KP3/IqM6PE24fDS3sr2m
	 I78gg35ogVDGDNK4xxky4U3DPgv872CNXovXLeJU1rQ5vboWC2Zy1W3Wz9fLKCjYkyFKT
	 4hpq0gG4ROztkZ2C6LYQWYnjdHYClEM9OZEcKb7z29UoZ2M5hRjAMum5BlUhfJjkJnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L5ePPUVr;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6240A606A320
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 16:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6240A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L5ePPUVr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=5c
	2Tu/bYXK1MM5Zq4zZRN8aLL+8OIi7+MPwofOdsY40=; b=L5ePPUVrRaYOCEBvNs
	x3QjaxcFkBHIEzIDQU7iXSB6KuUoMteQQjvhZYPJGpdgIve7Q+h1fQEzxYTl83li
	EvWM5+kSea3C9b43SINUpsIvmFlzsIgJKvVnsjq1xmhhqe3vGiprnS7KxGtaI7cg
	lWA6szAhKOm2fvEGiMU+3J4IY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wCnhiPG8A5rZp69Lg--.25970S2;
	Wed, 02 Dec 2026 00:07:35 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: rafael@kernel.org,
	viresh.kumar@linaro.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	ego@linux.vnet.ibm.com
Cc: linux-pm@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] cpufreq: powernv: Free the P-state reverse map on init failure and exit
Date: Wed,  2 Dec 2026 00:07:33 +0800
Message-Id: <20261201160733.3570549-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wCnhiPG8A5rZp69Lg--.25970S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7trWUCr43KF4UGrWkJryUtrb_yoW8CrWrpF
	WDu3y5K3y8tas7ta1avF48uF98uF1ku343W34fKw1SvFnxCF92ga4kGFyjqrWYkrWkuF1S
	y3Wrt347Gw4DGaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piGjg7UUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7gjMO2sO8MgS2wAA3F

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
index 9dee341b407e..b32cccd27b5c 100644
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

