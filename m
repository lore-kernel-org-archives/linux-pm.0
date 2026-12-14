Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236951;
	b=SN1Ww4u3vFWkPDZ41/9gB+d5B/DMCKCxF2gEyPDMe3jqCDMIGdfwlbSOCTltpz4dIG3J
	 3uuzGalxzv68lH0TMrPQu+2KYNvR0hXySEh1+TCWmHiusIORptdCAMzZY0aR4JpScIzWb
	 LtyZo3sTpKPtJE/Vp9cGroj6ew04mERZml2Vq5Fk8Nw4uk2XPNIEs/goKGYfT4NoLYVZ8
	 xYs8AUvA/+HWnWGlLQQc52HwtrZ/HNGnLH/4GPIRkQraH1T7+pP9misE2THfeGva0Kd3q
	 91s1c1Nwyl88vjyF9JrzwKSftrFwCh/kvmo1Phtki1CMttKEOAc+tMRv+f7shAL9edg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236951;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=ttfeuRUXT1SGo2ezO9Z+4lm5Vpb69FqizA1HKMs02qI=;
	b=tMV20yTNqV7+uhW6QPSTB43A5eHnn2xgpguXTghSTbCsGrz/kTRqPa9ftW6K1pS0mGAB
	 kcWa5LKoDIVLudW3HIfqH8cB7yqJRyzXsR2VddKHoqDeIiNufHvy6SqDrb2rTkEZ8tE/u
	 Oq7uJN6bnPBY5YWoe08oSRH5q+eMpxJIHzg4mH+mcDRLBm0SWa0cxW9y+ful6Nym9AqWE
	 QEnsdqeTv0NYXPZK8xQ3TOtweRjXJ8u11fP3tB4svrFTbjhD6iSiAmIdwBPOHQtHhRnTM
	 DFV0s8VAepd+D7jnrquOBhhJ/x4pNG8lYrI7rgQ2hcvF9c/zVoiTlvQ5xg/j/RZwcBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=SzEEBrC0;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C72606A32E;
	Mon, 14 Dec 2026 08:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1C72606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=SzEEBrC0
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d383f94;
	Mon, 14 Dec 2026 16:29:06 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Lukasz Luba <lukasz.luba@arm.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] memory: exynos5422-dmc: set up devfreq before requesting IRQs
Date: Mon, 14 Dec 2026 16:29:06 +0800
Message-ID: <20261214082906.2496971-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa273ab77a103a1kunm92d7e29719022c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTUIfVk0YGBlKS0MZThpDSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=SzEEBrC0fAzqVIV8DejznhriUpm6N3B2/FQ91Hvs/DsmX+Ja09tCpYGnBaQ030bklaOW7W8wrkm+8/bJGzVoVHgP3CPca98QpAfL5S/jPCrONGlV3E1F/VjPuIhZFyGcWFQnwzqmKMgjdkdO+8/dsXyDHPKglk/gSKOvS1O1xNE=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=ttfeuRUXT1SGo2ezO9Z+4lm5Vpb69FqizA1HKMs02qI=;
	h=date:mime-version:subject:message-id:from;

In the interrupt mode enabled by the irqmode module parameter,
exynos5_dmc_probe() registers dmc_irq_thread() with
devm_request_threaded_irq() before devm_devfreq_add_device() assigns
dmc->df, and probe neither masks DREX_INTENC_PPC nor clears
DREX_FLAG_PPC first.  A DREX interrupt left pending by the bootloader
or a kexec boot wakes the thread, which takes &dmc->df->lock on a
NULL pointer and crashes.

Register the IRQs after the devfreq device has been set up.

Fixes: bbf918863e18 ("memory: samsung: exynos5422-dmc: Add support for interrupt from performance counters")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Compile-tested on x86_64 (v7.3 tree with PM_DEVFREQ enabled, gcc 11.4)
in default and W=1 configurations; the patched object builds without
warnings, and the patch applies cleanly to v7.4-rc6 (292ac9b693fa).
Runtime testing on Exynos5422 hardware was not possible.  checkpatch
--strict is clean.

 drivers/memory/samsung/exynos5422-dmc.c | 34 +++++++++++++------------
 1 file changed, 18 insertions(+), 16 deletions(-)

diff --git a/drivers/memory/samsung/exynos5422-dmc.c b/drivers/memory/samsung/exynos5422-dmc.c
index 788d49c688b1..4f6b74aa9636 100644
--- a/drivers/memory/samsung/exynos5422-dmc.c
+++ b/drivers/memory/samsung/exynos5422-dmc.c
@@ -1471,22 +1471,6 @@ static int exynos5_dmc_probe(struct platform_device *pdev)
 	irq[0] = platform_get_irq_byname(pdev, "drex_0");
 	irq[1] = platform_get_irq_byname(pdev, "drex_1");
 	if (irq[0] > 0 && irq[1] > 0 && irqmode) {
-		ret = devm_request_threaded_irq(dev, irq[0], NULL,
-						dmc_irq_thread, IRQF_ONESHOT,
-						dev_name(dev), dmc);
-		if (ret) {
-			dev_err(dev, "couldn't grab IRQ\n");
-			goto remove_clocks;
-		}
-
-		ret = devm_request_threaded_irq(dev, irq[1], NULL,
-						dmc_irq_thread, IRQF_ONESHOT,
-						dev_name(dev), dmc);
-		if (ret) {
-			dev_err(dev, "couldn't grab IRQ\n");
-			goto remove_clocks;
-		}
-
 		/*
 		 * Setup default thresholds for the devfreq governor.
 		 * The values are chosen based on experiments.
@@ -1523,6 +1507,24 @@ static int exynos5_dmc_probe(struct platform_device *pdev)
 		goto err_devfreq_add;
 	}
 
+	if (dmc->in_irq_mode) {
+		ret = devm_request_threaded_irq(dev, irq[0], NULL,
+						dmc_irq_thread, IRQF_ONESHOT,
+						dev_name(dev), dmc);
+		if (ret) {
+			dev_err(dev, "couldn't grab IRQ\n");
+			goto err_devfreq_add;
+		}
+
+		ret = devm_request_threaded_irq(dev, irq[1], NULL,
+						dmc_irq_thread, IRQF_ONESHOT,
+						dev_name(dev), dmc);
+		if (ret) {
+			dev_err(dev, "couldn't grab IRQ\n");
+			goto err_devfreq_add;
+		}
+	}
+
 	if (dmc->in_irq_mode)
 		exynos5_dmc_start_perf_events(dmc, PERF_COUNTER_START_VALUE);
 
-- 
2.43.0

