Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027278;
	b=KHAg+P0NqrI2ErSNnS6jxZ+cQmX0AQDtvcuSC7O9zh6i84NfdTf0ccsa447wbUDOLHDL
	 6fBpFQOxvUb87IcB0bmcre86/yqvJooEGi4eW3GDICN7iZW5fYQFe1uccPkua26R0hnl4
	 MClsvUx/7SomOAOlwzJf11YONZ7F6lRcOrscEK7m6N8ZxWyR1PHPJE43FCMn5eYZHpVI+
	 Vh+Oq51ypG6EEYclCO6B4bh+mVQq5XMsIS+OKO1Cf6eXAoUdAhO156YwmH0S7PNkwpbxH
	 +u7rpq2lLOXad/tI7OktvJlhWl3h/uhzpWpXtMUwqLkyqs0QcHm1lvi0/d+l/b0lhgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027278;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=a4MDu9bfIB5l9GInYvkPlxe+IzClHFQblo9Ac5Xpbfo=;
	b=Nw1Nt3NJYSzaHDLR1B9kOWbUjBqnpUlbFkCuG2i/OuNdZgOH7BFA9S7RqjiZIRWnr0vz
	 wZc3L3mfxVoucNzOa0zFLL0g69mqNIzCfxK3GfDOS/i5eKMiyL1hJb6mnUOHDia8F31RA
	 8qN08kxF4RSAHxI9bByPS2P49DBeI+WtK4i5Pv/xnF3s1WYF+c1igK14dh8wq2TFAzdbh
	 ILfizsMDcxREybY678vSKj+6FNWV9naXop4Fxpt2moEcEFQucNdNjLA2GvFGD/sYe+QwU
	 3jQtjhGqww7fMGsLx5ykAdaFaqoCOlD/ffkxEZMnVQTIpyXjW/UFGI539HO0IwR29Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=EWbq2vFb;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA07606A337;
	Mon, 30 Nov 2026 08:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AA07606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=EWbq2vFb
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 567bfb2cb;
	Mon, 30 Nov 2026 16:27:52 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: rafael@kernel.org,
	viresh.kumar@linaro.org,
	krzk@kernel.org,
	peter.griffin@linaro.org,
	t.figa@samsung.com,
	kgene.kim@samsung.com
Cc: alim.akhtar@samsung.com,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	zhongqiu.han@oss.qualcomm.com
Subject: [PATCH v2 1/2] cpufreq: s5pv210: Release resources on platform removal
Date: Mon, 30 Nov 2026 16:27:50 +0800
Message-Id: <20261130082751.2183908-2-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130082751.2183908-1-202300460064@mail.sdu.edu.cn>
References: <20261130082751.2183908-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa22b914e6703a2kunm582e8b60438212
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSBkfVk0YSUpPTk0eQxhKH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=EWbq2vFbHE7ZGzCn9GcE82AKWYmk7Y6rToLOAvVLgtSfJQ9l0MER6r20bWWcVOuEG/KKIbn70MiXnIH7hrVlRbd4InFz1DmFNubLnOzLRWTUh7jrb+h/G3AH+FbKjfeOZLrMuld9N6fl+tCWhvb+3tj+itJ+D1Me5TYCzn91byA=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=a4MDu9bfIB5l9GInYvkPlxe+IzClHFQblo9Ac5Xpbfo=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Unbinding the S5PV210 platform driver leaves its reboot notifier and
cpufreq driver registered. It also retains references to the policy
clocks, the two regulators and the clock and DMC register mappings.

Unregister the reboot notifier first because its callback can use the
cpufreq policy. Then unregister the cpufreq driver and release the
register mappings and regulators. Add a policy exit callback to drop
the clock references acquired by s5pv210_cpu_init().

This issue was found by our static analysis tool under development.

Fixes: 6d4ed0f46af6 ("cpufreq: s5pv210: Make the driver multiplatform aware")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/cpufreq/s5pv210-cpufreq.c | 39 +++++++++++++++++++++++++------
 1 file changed, 32 insertions(+), 7 deletions(-)

diff --git a/drivers/cpufreq/s5pv210-cpufreq.c b/drivers/cpufreq/s5pv210-cpufreq.c
index 29b1c5d71a8b..a5b4f1342d5a 100644
--- a/drivers/cpufreq/s5pv210-cpufreq.c
+++ b/drivers/cpufreq/s5pv210-cpufreq.c
@@ -553,6 +553,13 @@ static int s5pv210_cpu_init(struct cpufreq_policy *policy)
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
@@ -588,6 +596,19 @@ static struct notifier_block s5pv210_cpufreq_reboot_notifier = {
 	.notifier_call = s5pv210_cpufreq_reboot_notifier_event,
 };
 
+static void s5pv210_unmap_registers(void)
+{
+	unsigned int id;
+
+	for (id = 0; id < ARRAY_SIZE(dmc_base); ++id)
+		if (dmc_base[id]) {
+			iounmap(dmc_base[id]);
+			dmc_base[id] = NULL;
+		}
+
+	iounmap(clk_base);
+}
+
 static int s5pv210_cpufreq_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -665,13 +686,7 @@ static int s5pv210_cpufreq_probe(struct platform_device *pdev)
 	unregister_reboot_notifier(&s5pv210_cpufreq_reboot_notifier);
 
 err_dmc:
-	for (id = 0; id < ARRAY_SIZE(dmc_base); ++id)
-		if (dmc_base[id]) {
-			iounmap(dmc_base[id]);
-			dmc_base[id] = NULL;
-		}
-
-	iounmap(clk_base);
+	s5pv210_unmap_registers();
 
 err_clock:
 	regulator_put(int_regulator);
@@ -682,10 +697,20 @@ static int s5pv210_cpufreq_probe(struct platform_device *pdev)
 	return result;
 }
 
+static void s5pv210_cpufreq_remove(struct platform_device *pdev)
+{
+	unregister_reboot_notifier(&s5pv210_cpufreq_reboot_notifier);
+	cpufreq_unregister_driver(&s5pv210_driver);
+	s5pv210_unmap_registers();
+	regulator_put(int_regulator);
+	regulator_put(arm_regulator);
+}
+
 static struct platform_driver s5pv210_cpufreq_platdrv = {
 	.driver = {
 		.name	= "s5pv210-cpufreq",
 	},
 	.probe = s5pv210_cpufreq_probe,
+	.remove = s5pv210_cpufreq_remove,
 };
 builtin_platform_driver(s5pv210_cpufreq_platdrv);
