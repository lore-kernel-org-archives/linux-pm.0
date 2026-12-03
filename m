Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312499;
	b=i3URpPRrpiwgrbuasNOTAe7AlV0ykX/tKH97mN/PJKWgs8p77DOx69u9eT9DhAObnp8d
	 ClAD2eP3Wf/q7uMMqU6A7hB8F30R/1vXJ9AoyT6hc1XIsKEgFX4ZOAaWsEKuqC4V5oK4Q
	 OrMWbzZj6P1+Z+yBpYAluMn6aEhGk46WIlcEYMsDfR+HnDIUkgCxcC4BwRqsdXzXT5XLb
	 8YbcqcAQe2l6cdGjbnqooZYqvGeOsl5qT6pCwzTW/L2X903aX9X5rpnOh9r3hI7QJULjx
	 Pd+M0xAbl5dwrJqBhbhEuI0VfywQ3FGHlYwQWbJ+PmPHH94fHWn5/vbOOPsoYERn0PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312499;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=I6XlN/tsE23bn9nixqL0DGiogsbi1MEnSviRuo7E1go=;
	b=HB6Q3SgeBQ4m5qCo3EP8L7Jd1wkBscNSScruizgTUCQ/vsoqSFRx3ag7nXl8AIdrXr3G
	 DvKkIPVHBuuXgYWMT2ULPBrT91ABmFjJFuPm5/7AbdLrTVDwiuQdkGjL78/BU+Wxj9frF
	 gvXE/lEstgK3C/hp84prSw+ug3pJFyjn68/u+k0k3Mgzqkc1wXO/w2SSZ4MBpmxX4tuT6
	 Y67RqyKteBGQjx9uu5rfdxrWPNVTXbv03AcRrKMJdjBcrGRDgDoiJ18HHSZLwgICZVwyL
	 6VOI3XY1WGwgs1/AQOOiELE4WGUTlKvJOjnbpVnZrTfAmWTAUZEz/OkqH7j9Fl/8LrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MIplv8So;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21001606A335
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 15:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21001606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MIplv8So
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=I6
	XlN/tsE23bn9nixqL0DGiogsbi1MEnSviRuo7E1go=; b=MIplv8SoUMg7QuSZ1H
	7/QqFArwNjNYWiVlcKHiSdxOondTnlDuRNqnHGhUNH7cLduo95wYlam//ufUcoaW
	GBDcu57UU6fNVo9o4mB/m2aARI2SKE2JroDdgRfFWlEzc4NpYO4sUQkZ4oC6a2wP
	TUiXN+7mLlXVVSamsub038/Zc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3XxxJjRFr8hCIMA--.39451S4;
	Thu, 03 Dec 2026 23:39:56 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: zhongqiu.han@oss.qualcomm.com,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	ego@linux.vnet.ibm.com,
	shilpa.bhat@linux.vnet.ibm.com
Cc: linux-pm@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH v2 2/2] cpufreq: powernv: Free the P-state reverse map on init failure and exit
Date: Thu,  3 Dec 2026 23:39:43 +0800
Message-Id: <20261203153943.1001030-3-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203153943.1001030-1-haoxiang_li2024@163.com>
References: <20261203153943.1001030-1-haoxiang_li2024@163.com>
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
X-CM-TRANSID:_____wD3XxxJjRFr8hCIMA--.39451S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7trWUCr43KF4UGrWkXFW7XFb_yoW8CrWrpF
	Wku3y5Kay8tas7ta1aqF48uFy5uF1ku343G34fKw1SvFnxCFySga4kGFyjqrWYkrs5uF1S
	y3Wrtw17Gw4DGw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zEqg4DUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7QyVBGsRjUxNVwAA3R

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

