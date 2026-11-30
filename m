Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004691;
	b=SHZ6e5mX7bK4fPAJvD3pFtA2Zv3fsnyDrZHqiWCiyiXfpghbfw4zRKGO/zh2XsxoyTKE
	 vAAK9y7PglD+KC1iQhD00ZvBODfzO4VEo21EC+a7ZuRezLMEHeyaxS1Squ6xX2dEu4rhd
	 xgTf3lLWpFZ5FWtKsbWHC5XlMdtliAJ/UUW02ztu8XaJRG5EmGca1j5S6ANUnmtHtIK+g
	 5zrUlcx9W3CPvhXZRGHKYfOl/J5taji6f49aEIb7Zg3ITWAXkrscE3bYKjyX9qhPoO98z
	 pw1Ie+9YeP6zM1bEhB9AUyO9mllpMwtOPoLAtruCwIvRRlKg4ajzWttF2IqjBVijFVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004691;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=0A44O4Lli61Z+HgnmNR6brweC+vuXuktrtKO7iLtNXs=;
	b=n0Ox9Jvv0OSAh2yzbAaHBeRZBm1NX/PpC3iTthbucoFctE5EsVp9AGbjPnc004lauMw5
	 +06O7KaFTSSUmov10aZPrm8ZQ+alQ2Nq/YeGDGTpK9TaK4ZWXA9pTszWUwsifdylQPYUi
	 DuykQJQ9iVUNjStonUr643ggkSnTT3/ZU5qv9lTg3LEj7U8Yg84AAZQSYBnNsisAPXMqM
	 BJPqCl2j3IfqfXmWVMcCt1TxF5BFPogQxfKDQieTNCUat3lvPkN6Tb+bwNeFTEFv6c8+o
	 lkGGAxDwzo5KNRM666KLkvg/2YeIYvoj4ks15+ME+nFBIUls5XUn3S5a251KVN3KmCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jguuYDe+;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 122FC606A31C
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 02:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 122FC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jguuYDe+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=0A
	44O4Lli61Z+HgnmNR6brweC+vuXuktrtKO7iLtNXs=; b=jguuYDe+ajorUpS5F+
	ozW2kLJdgTh9GJtAa/HS4oAXQCafgkRh/smGHenFuK7P3VcLgSggIji4wMyDCZkW
	bsSSw5PgBsyo/rjQsdmJXlh6yNpZc9NOM2hUbdT2jHRLZuNKls6zNaoEJmOP36a/
	S3jzQ67aYVrjCK0wmyI2qFhLU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3v9Ql2wxrRiXXKw--.35347S2;
	Mon, 30 Nov 2026 10:10:46 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: rafael@kernel.org,
	viresh.kumar@linaro.org,
	malattia@linux.it,
	davej@redhat.com,
	linux@dominikbrodowski.net,
	zhongqiu.han@oss.qualcomm.com
Cc: linux-pm@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH v2] cpufreq: speedstep: Drop the chipset device reference on failure
Date: Mon, 30 Nov 2026 10:10:43 +0800
Message-Id: <20261130021043.2112758-1-haoxiang_li2024@163.com>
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
X-CM-TRANSID:_____wD3v9Ql2wxrRiXXKw--.35347S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFyDZr1rtF1rZF1fuFyfJFb_yoW8AF17pa
	y7W3yrtr18trs7ZrW7JF4UZa45W3WfA3yUuFyxK3Z3ZrnrGF1avw1jkFy5WFyjgrZ5Z34Y
	yr4UJ3Wxu3W7ZaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEJ5rnUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7gfdTGsM2ydygwAA3S

speedstep_detect_chipset() leaves a reference in speedstep_chipset_dev.
Drop it if speedstep_find_register() or cpufreq_register_driver() fails
as already done when speedstep_activate() fails. Add a goto error path
to unify the error handling.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: 9a7d82a89a8b ("[CPUFREQ] Move PMBASE reading away and do it only once at initialization time")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
Changes in v2:
 - Also drop the reference if cpufreq_register_driver() fails. Thanks, Zhongqiu!
 - Change the commit message and Fixes tag.
---
 drivers/cpufreq/speedstep-ich.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/cpufreq/speedstep-ich.c b/drivers/cpufreq/speedstep-ich.c
index 262cfbde9ca7..d327e6b26074 100644
--- a/drivers/cpufreq/speedstep-ich.c
+++ b/drivers/cpufreq/speedstep-ich.c
@@ -333,6 +333,8 @@ static const struct x86_cpu_id ss_smi_ids[] = {
  */
 static int __init speedstep_init(void)
 {
+	int ret;
+
 	if (!x86_match_cpu(ss_smi_ids))
 		return -ENODEV;
 
@@ -352,15 +354,23 @@ static int __init speedstep_init(void)
 	}
 
 	/* activate speedstep support */
-	if (speedstep_activate()) {
-		pci_dev_put(speedstep_chipset_dev);
-		return -EINVAL;
-	}
+	ret = speedstep_activate();
+	if (ret)
+		goto err_put;
 
-	if (speedstep_find_register())
-		return -ENODEV;
+	ret = speedstep_find_register();
+	if (ret)
+		goto err_put;
 
-	return cpufreq_register_driver(&speedstep_driver);
+	ret = cpufreq_register_driver(&speedstep_driver);
+	if (ret)
+		goto err_put;
+
+	return 0;
+
+err_put:
+	pci_dev_put(speedstep_chipset_dev);
+	return ret;
 }
 
 
-- 
2.25.1

