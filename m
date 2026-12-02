Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213790;
	b=ispVOizsTp2N2xpeL4hVZYlxQ8Ap3v4/Sk/i1kMw0Adr07e5Pk2rEDWu5VUUSPy3WABf
	 a37JXKCZnawqj0PMF5DGCcv1S2bS/na9KYyK/f1ZQF6l7zgSWWO56/NlakBPpJLplM12S
	 5+TX+EOGwpc9aqPxtrpdqQ8a14LA4TdkKgbVsKPqL1wWbwujlxTAHMA2HP5yXqPfk7yb9
	 /exuosSWSSbznnYMEI47co4wELX/2XkhNyJ6ukNk6EQKOyPXzazzia7aTv8keAAgqxkQO
	 XLsVkarxVEdzVAWCVxWAQ85z1K9gD3PZ3PDxHcAzkEmHlC26QJtVbWnuDwOxWvSJY1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213790;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=+c7G95NH9q9x2WzIDyzUcgHNG/KspfkZimXLmf36bn4=;
	b=qp/zRTiVlojUh3JPInc5RFhIuBwszntPTXo1CxYmY7yk7uzOjljW2+/kDc3XfGjMa1qZ
	 eEfVqNyBWo+rw6gIFyxUIfmksh39cQMNIPkq9Mq+LlVd3dJdz5rjTnO/K0IrKzYcC8tSB
	 Wr19645TnLpIZltDlOBDky62zv4/mzMovjDRdQ6Hb+jjoklaFXLubuNwpfV3WcIbV5+ny
	 +7/iYzKb/ksVxmFYyV/mO1sXdkrQNyNnG16vzdX0X5e3erxQZivxJGTMcRucZN5WHybe3
	 yc+cwiuH3KLRkvukicsHWvdGb7AG75GRk4B/lK/2WtU/jKK2a4m3+hxeQygP5t2DtIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=kpxV1IOl;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E3F8606A32A
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 12:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E3F8606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=kpxV1IOl
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261202121622euoutp025cb2623a7639ec4da3849ba748289f76~tbusOq1WZ0694406944euoutp02c
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 12:16:22 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261202121622euoutp025cb2623a7639ec4da3849ba748289f76~tbusOq1WZ0694406944euoutp02c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796213782;
	bh=+c7G95NH9q9x2WzIDyzUcgHNG/KspfkZimXLmf36bn4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kpxV1IOlUbImAfxbf9/Gp4MSQqB16AbHkc7qdXPxMlmLmbE9YlYoy5o9CX+geIrGi
	 g+TfdPoz1SqNbxdWHrzrENFoK9mrwyhR04gx+evTKaW+mC/xyD/XR20DmP+5YhaDBd
	 NyEY+tdeGTV6hto8/5dK18aNHq4i+vHV2IHXUHFo=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202121621eucas1p24de16990194a135d3171dd2b08d2ccf4~tburXweV60904909049eucas1p2Z;
	Wed,  2 Dec 2026 12:16:21 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202121620eusmtip2043de4a7c4bc51af095b7c1d6ecf7d7f~tbuq0hFht0595305953eusmtip2O;
	Wed,  2 Dec 2026 12:16:20 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, Bartlomiej Zolnierkiewicz
	<bzolnier@gmail.com>, Ingo Molnar <mingo@kernel.org>, Ulf Hansson
	<ulfh@kernel.org>, Peter Zijlstra <peterz@infradead.org>
Subject: [PATCH 4/4] cpuidle: exynos: Let AFTR state handle RCU idle itself
Date: Wed,  2 Dec 2026 13:14:37 +0100
Message-ID: <20261202121441.1707512-5-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202121441.1707512-1-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261202121621eucas1p24de16990194a135d3171dd2b08d2ccf4
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202121621eucas1p24de16990194a135d3171dd2b08d2ccf4
X-EPHeader: CA
X-CMS-RootMailID: 20261202121621eucas1p24de16990194a135d3171dd2b08d2ccf4
References: <20261202121441.1707512-1-m.szyprowski@samsung.com>
	<CGME20261202121621eucas1p24de16990194a135d3171dd2b08d2ccf4@eucas1p2.samsung.com>

The cpuidle core calls ct_cpuidle_enter() before invoking the idle state
enter() callback, unless the state sets CPUIDLE_FLAG_RCU_IDLE. Exynos AFTR
callbacks call cpu_pm_enter()/cpu_pm_exit(), which take a lock and run the
CPU PM notifier chain, so they end up being called with RCU not watching.
This triggers the following warnings after offlining CPU1:

WARNING: ./include/trace/events/lock.h:23 at lock_acquire+0x2c4/0x3d8, CPU#0: swapper/0/0
RCU not watching for tracepoint
...
 lock_acquire from _raw_spin_lock_irqsave+0x4c/0x68
 _raw_spin_lock_irqsave from cpu_pm_enter+0xc/0x50
 cpu_pm_enter from exynos_enter_aftr+0x18/0x150
 exynos_enter_aftr from exynos_enter_lowpower+0x34/0x60
 exynos_enter_lowpower from cpuidle_enter_state+0xa8/0x4ec
 cpuidle_enter_state from cpuidle_enter+0x50/0x54
 cpuidle_enter from do_idle+0x164/0x374
 ...

Fix this by marking the AFTR states (both regular and coupled) with
CPUIDLE_FLAG_RCU_IDLE and calling ct_cpuidle_enter()/ct_cpuidle_exit()
only around the cpu_suspend() calls, like the big.LITTLE cpuidle driver
does. Also handle the WFI fallback in exynos_enter_lowpower(), which now
has to switch off RCU on its own.

Fixes: 924aed1646bf ("cpuidle, cpu_pm: Remove RCU fiddling from cpu_pm_{enter,exit}()")
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 arch/arm/mach-exynos/pm.c        |  9 +++++++--
 drivers/cpuidle/cpuidle-exynos.c | 12 ++++++++----
 2 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/arch/arm/mach-exynos/pm.c b/arch/arm/mach-exynos/pm.c
index 020da7bce932..959041fb172d 100644
--- a/arch/arm/mach-exynos/pm.c
+++ b/arch/arm/mach-exynos/pm.c
@@ -12,6 +12,7 @@
 #include <linux/init.h>
 #include <linux/suspend.h>
 #include <linux/cpu_pm.h>
+#include <linux/cpuidle.h>
 #include <linux/io.h>
 #include <linux/of.h>
 #include <linux/soc/samsung/exynos-regs-pmu.h>
@@ -176,7 +177,7 @@ static bool exynos_other_cores_powered(void)
 	return false;
 }
 
-int exynos_enter_aftr(void)
+int __cpuidle exynos_enter_aftr(void)
 {
 	unsigned int cpuid = smp_processor_id();
 
@@ -196,7 +197,9 @@ int exynos_enter_aftr(void)
 			       S5P_CENTRAL_SEQ_OPTION);
 	}
 
+	ct_cpuidle_enter();
 	cpu_suspend(0, exynos_aftr_finisher);
+	ct_cpuidle_exit();
 
 	if (read_cpuid_part() == ARM_CPU_PART_CORTEX_A9) {
 		exynos_scu_enable();
@@ -339,7 +342,7 @@ static int exynos_wfi_finisher(unsigned long flags)
 	return -1;
 }
 
-static int exynos_cpu1_powerdown(void)
+static __cpuidle int exynos_cpu1_powerdown(void)
 {
 	int ret = -1;
 
@@ -357,7 +360,9 @@ static int exynos_cpu1_powerdown(void)
 	if (soc_is_exynos3250())
 		pmu_raw_writel(0, S5P_PMU_SPARE2);
 
+	ct_cpuidle_enter();
 	ret = cpu_suspend(0, exynos_wfi_finisher);
+	ct_cpuidle_exit();
 
 	cpu_pm_exit();
 
diff --git a/drivers/cpuidle/cpuidle-exynos.c b/drivers/cpuidle/cpuidle-exynos.c
index 65fb2d9ce952..d30c569be2ed 100644
--- a/drivers/cpuidle/cpuidle-exynos.c
+++ b/drivers/cpuidle/cpuidle-exynos.c
@@ -55,9 +55,9 @@ static int exynos_enter_coupled_lowpower(struct cpuidle_device *dev,
 	return index;
 }
 
-static int exynos_enter_lowpower(struct cpuidle_device *dev,
-				struct cpuidle_driver *drv,
-				int index)
+static __cpuidle int exynos_enter_lowpower(struct cpuidle_device *dev,
+					   struct cpuidle_driver *drv,
+					   int index)
 {
 	int new_index = index;
 
@@ -70,7 +70,9 @@ static int exynos_enter_lowpower(struct cpuidle_device *dev,
 		return new_index;
 
 	new_index = drv->safe_state_index;
+	ct_cpuidle_enter();
 	arm_cpuidle_simple_enter(dev, drv, new_index);
+	ct_cpuidle_exit();
 
 	return new_index;
 }
@@ -84,6 +86,7 @@ static struct cpuidle_driver exynos_idle_driver = {
 			.enter			= exynos_enter_lowpower,
 			.exit_latency		= 300,
 			.target_residency	= 10000,
+			.flags			= CPUIDLE_FLAG_RCU_IDLE,
 			.name			= "C1",
 			.desc			= "ARM power down",
 		},
@@ -102,7 +105,8 @@ static struct cpuidle_driver exynos_coupled_idle_driver = {
 			.exit_latency		= 5000,
 			.target_residency	= 10000,
 			.flags			= CPUIDLE_FLAG_COUPLED |
-						  CPUIDLE_FLAG_TIMER_STOP,
+						  CPUIDLE_FLAG_TIMER_STOP |
+						  CPUIDLE_FLAG_RCU_IDLE,
 			.name			= "C1",
 			.desc			= "ARM power down",
 		},
-- 
2.43.0

