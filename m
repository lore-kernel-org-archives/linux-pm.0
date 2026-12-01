Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140040;
	b=kB5IevV0SITQUjN4uurdAR8Px3QEWIN/L3247rMaf8nyd2/mtaM3dJxsP0KyXFzRsRVy
	 6eH5V0ovjZANkVNiPgE/7e1n3Mt96yKvXvaajDVoMgVLlEhjrZYILvXg2nS0UmymKiTa9
	 uzpgc67Ow3nus1IK9FkMM47V3+Y83gFmeaMbqxQBZ9DFPcfZEyB2kHf7Yhh7gd7+OGmXY
	 MPRyFAlYvrW4L0In6fdNuEK6O6OVHhdjpeP6/DpkrP/NMq3Yo5yG4LNym43uRkg1LKV8v
	 z5oDJFB+q1ecyP7mK6M3z/DGACMA2Jy5ip71mHjl0I1gDZqoidx0yq6NUsKTV+QUZjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140040;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=tSY6AhVfoAgZiXPsXhnm5UIK5v93jdnROtdbJ8SgUq8=;
	b=v0yID/UMnQnGQgqllf+lj38XSIGArabYCZvWAGWbZkp2s7z6Jja1b+XKOni+B40roKcG
	 XWS54OREr9Vp44U68x4VUYjZJbck3ysesL3DBVeaIqgKyMReQjhMUqa98h0nnLtGfyjkV
	 I1qWySyQXjFfwxJ9c0uCqFblJG3qDQga5YrtbYXdVLBRgpHcvUure9+Atym4+rZtbIMKt
	 DiKIzZvh3wotynqcP2BrBkB9XUAHArXBE1hCVXtMMIUIQtOb/9GIetJr61YfmVplIgxPJ
	 JqMQWO4wpVThqQBwoIqcTvj5z+nvRgynh2Pkyv4dPCVpQsEJjv6tsXyzv+n6F6bwTrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Lsv6E6Mj;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97089606A31A
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 15:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97089606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Lsv6E6Mj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=tS
	Y6AhVfoAgZiXPsXhnm5UIK5v93jdnROtdbJ8SgUq8=; b=Lsv6E6MjPpkd5UMEHs
	+XE2vcgfV7cMTlRNkYPX3NJh2gh6+F5orBpmK4SKQnBxGhAYF8PS6GsSMESwsCg4
	9SYE3/+z423HOhKuId0fOgU51EmQ/1o+JJyEhTChGqhnr5YHZdp7UhHie9YR9y8F
	0MnWcAO9YfE3gA4TTlqDFFIJM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wCXDqLn6w5r_JtyLQ--.12312S2;
	Tue, 01 Dec 2026 23:46:48 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: rafael@kernel.org,
	viresh.kumar@linaro.org
Cc: linux-pm@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] cpufreq: gx-suspmod: Drop the PCI device reference on init failure
Date: Tue,  1 Dec 2026 23:46:46 +0800
Message-Id: <20261201154646.3553617-1-haoxiang_li2024@163.com>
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
X-CM-TRANSID:_____wCXDqLn6w5r_JtyLQ--.12312S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KrW5JF18WFWkWFyfuFykZrb_yoW8GFy8pa
	ykW3yYyr18tws5Ca13ur48Was0yan2qr429ry7GwnYvrnxJFyFq3W5KFyYgFs8G395Jr42
	yFs8tw4SkF4jyrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRna93UUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7QiTAmsO6+h1xgAA3h

gx_detect_chipset() returns a referenced PCI device. If allocating
the driver parameters or registering the cpufreq driver fails,
cpufreq_gx_init() returns without dropping that reference. Put the
PCI device on both error paths.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/cpufreq/gx-suspmod.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/cpufreq/gx-suspmod.c b/drivers/cpufreq/gx-suspmod.c
index d40c9e0bbb74..308ef312883d 100644
--- a/drivers/cpufreq/gx-suspmod.c
+++ b/drivers/cpufreq/gx-suspmod.c
@@ -459,8 +459,10 @@ static int __init cpufreq_gx_init(void)
 	pr_debug("geode suspend modulation available.\n");
 
 	params = kzalloc_obj(*params);
-	if (params == NULL)
-		return -ENOMEM;
+	if (params == NULL) {
+		ret = -ENOMEM;
+		goto err_put_pci;
+	}
 
 	params->cs55x0 = gx_pci;
 	gx_params = params;
@@ -474,12 +476,16 @@ static int __init cpufreq_gx_init(void)
 			&(params->off_duration));
 
 	ret = cpufreq_register_driver(&gx_suspmod_driver);
-	if (ret) {
-		kfree(params);
-		return ret;                   /* register error! */
-	}
+	if (ret)
+		goto err_free_params;               /* register error! */
 
 	return 0;
+
+err_free_params:
+	kfree(params);
+err_put_pci:
+	pci_dev_put(gx_pci);
+	return ret;
 }
 
 static void __exit cpufreq_gx_exit(void)
-- 
2.25.1

