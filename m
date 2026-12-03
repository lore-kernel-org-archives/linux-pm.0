Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303228;
	b=gR2abpufAJZxGJA2BuWhPOJOtRyvLxDfQ3fZoZFfhP3Q9HpqpWf827pPjZm8w/+S+CWG
	 f0uPvRAMs7saGjdHadZj05BBydEbVxFjCvJG2Jdes2IZho54rFHd/b3LGRRbEHxBD6WnK
	 0jrAD75riN3nJXvMEFkpaucEhAQeF/DBsmqZSyB9ywlhv+DjDKtWdCbqXHJDUvemtAora
	 gR+HGS9o/ntz/Racr94lWFsg+A7Ceu8NPelhk7NoiwnZPFkJdDmfPZsk2dmIfMggcKVsl
	 NJWgH9KwnpVaL4yf3a90InBDdM+l9cz99RKzMuMKrpDb9UFRSK4VoXVEebdaUSgIK7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303228;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=6JnVr75QsLjD2SGV/m6oWbiZpthiIq+UjPgr5MEhGSs=;
	b=o/maBTR57adJtoVOaYPgB+LDnNInCwmNBfTkAX1HHrt6g7+PaEJqNjEFLLmyQ6Xk2j9A
	 mcsH9hGBl1HL7ky88f4L/9WHl6uw6NBTFyXlQ9H3LndUB8V0KPuUK0DZ/8HYFoj2bQ0z+
	 KuP0LUNfwa3boo0JGhp+/kbOwZA/4gFmeS4xIYz2qxyOi4XYswTk3It75Q+RGv14LRfr5
	 Fp0Z1WHCvCm+sezek08gwdkVrn2hKMsi+e9SAuTaFEj6mk38evvIjHBhhzAoBkyGtW3Iz
	 /MCKLaCCP5skIUCj+1840s8CD5wSBhFMH87qB+FHoaCJPUWKu6Eg+1T2tEDR8K0vPMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=XO2IMgXS;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8960E606A322;
	Thu,  3 Dec 2026 13:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8960E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=XO2IMgXS
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56fd5068b;
	Thu, 3 Dec 2026 21:06:56 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: viresh.kumar@linaro.org,
	rafael@kernel.org
Cc: krzk@kernel.org,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	zhongqiu.han@oss.qualcomm.com,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH] cpufreq: s5pv210: Release clock references on policy exit
Date: Thu,  3 Dec 2026 21:06:50 +0800
Message-Id: <20261203130650.836555-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa23c03e01503a2kunmfa28975b72c8
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZH0pIVkoaHk5JT0oeQhhLTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	1LSlVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=XO2IMgXSJ2x40cCW1fwO0yYVr13c5cCpbNEPHQLtc5JpxqIWzAWMef5LW+cTtUoh9Fqy/bgFmH7H+5PZBiwOnEVtD2MPQHnYIxlCxT1o4PirTLJaab4hcFGuS78xk+HciyEmkVk7V4IRF1ThuFyhtleejf4ZDAQUaK2qN7wu7FE=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=6JnVr75QsLjD2SGV/m6oWbiZpthiIq+UjPgr5MEhGSs=;
	h=date:mime-version:subject:message-id:from;

s5pv210_cpu_init() acquires references to armclk, sclk_dmc0 and
hclk_msys, and releases them if initialization fails. If initialization
succeeds but cpufreq_add_dev_interface() then fails, the core tears down
the policy. The driver has no .exit callback, so the clock references
are left behind.

Add a policy exit callback to release the three clock references in
reverse order when the core tears down the initialized policy.

Fixes: 83efc7432f88 ("ARM: S5PV210: Add support CPUFREQ")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
This standalone patch keeps the policy clock cleanup discussed in the
earlier S5PV210/SPEAr series:
https://lore.kernel.org/r/20261130082751.2183908-1-202300460064@mail.sdu.edu.cn

A coding assistant helped extract the clock cleanup from the earlier
patch and draft the commit message.

Cross-compiled the S5PV210 cpufreq object with s5pv210_defconfig,
Clang 21.1.8 and W=1.

 drivers/cpufreq/s5pv210-cpufreq.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/cpufreq/s5pv210-cpufreq.c b/drivers/cpufreq/s5pv210-cpufreq.c
index 29b1c5d..9d00c36 100644
--- a/drivers/cpufreq/s5pv210-cpufreq.c
+++ b/drivers/cpufreq/s5pv210-cpufreq.c
@@ -553,6 +553,13 @@ out_dmc0:
 	return ret;
 }
 
+static void s5pv210_cpu_exit(struct cpufreq_policy *policy)
+{
+	clk_put(dmc1_clk);
+	clk_put(dmc0_clk);
+	clk_put(policy->clk);
+}
+
 static int s5pv210_cpufreq_reboot_notifier_event(struct notifier_block *this,
 						 unsigned long event, void *ptr)
 {
@@ -579,6 +586,7 @@ static struct cpufreq_driver s5pv210_driver = {
 	.target_index	= s5pv210_target,
 	.get		= cpufreq_generic_get,
 	.init		= s5pv210_cpu_init,
+	.exit		= s5pv210_cpu_exit,
 	.name		= "s5pv210",
 	.suspend	= cpufreq_generic_suspend,
 	.resume		= cpufreq_generic_suspend, /* We need to set SLEEP FREQ again */

base-commit: ad6e0770a9243e916ade0207931108e5a2d7f487
