Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383056;
	b=w7CjQbgb9r60D6M0/qERoaR3/qubBqY565Hx6Fny4xFrl+2DTv9bCAdMGPiB078di5kf
	 4z4WhEL9vrxWwPi2CYmVymuKx140UsdvQU4CzmInzc3lW0ebwVwTCEyk3EScMtK8lNTDZ
	 +shswItw+tMB7GuTpxPMDrNFZUcYNCf7O3z2OXuc6EeyKEbjJxJQsapirjHRf0LdK+mwC
	 l6lqfB9AqtOPG3GegzGZ9FaJaRd/5iOgYuuKDNqsjIKi819DW3NfOfJDdGvtn/Ks4BsVK
	 f0MFkOKFI14c0g+H6x94wqsn6M24AfwHWboe8oYqmBspBarkb26M5ChLFzll16UeJTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383056;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=LbBNn86feNDoUh7SpKP9SDV0BKuFobxMLQiP9PdxScs=;
	b=PRJsXtZrzZlIXiVW0i5ucfFyIVBCVxkv5EWqvPhr55AWE61hYaUSDpIbn0eRZcFy2Ico
	 Sog1f67fnESeF8GLcMxx6VWuEjew1lgRwhwd+r/LpQqvYGMKkA6UaiuOP4O3qmaO5k3/b
	 bSFnAl7JFDhvN4Iv62z0HQEpNZkAb7aNXsfX/o0u4U9znGTPSHepvK9Jz4RxtMlMGqomE
	 NVUOKxLhW4OR1newUnXl1ACd46AIL4oPZ8kR8VDjvlKnV3dAXSgT8XPTbuqOcrRR7EG3q
	 tjvhvED3EC0sDqgdWqw0BfHdTBLyvxLCWPSd5YTDvCuEUlt9bLLZFRkGZYVJkO6iwDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=GEO2eSHv;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0187606A690
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 11:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0187606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=GEO2eSHv
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261204111734euoutp0222bc1cfdf7cb56335fd69b7193f09975~uCN7FvO3d2413524135euoutp02L
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 11:17:34 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261204111734euoutp0222bc1cfdf7cb56335fd69b7193f09975~uCN7FvO3d2413524135euoutp02L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796383054;
	bh=LbBNn86feNDoUh7SpKP9SDV0BKuFobxMLQiP9PdxScs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GEO2eSHvugNno4PByfQjpt18WCzb4LD0w0XMjXDFN+TyJ6nKNOQiXf5IHLN7LYEu3
	 jRKpXV6BzPCkn3UJPfLMJzWz3XzJkYWo00pX93hhVBlh4xvGpl1pR6QnZF3e5dASSG
	 PZF3TnF2JroTZ1jkHKPd00ZAbGZcuAIfkxCMxz3E=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261204111733eucas1p18a4beeaf745bc2e1bbb8c86ebcc4bbc4~uCN6l7kzN2976729767eucas1p1m;
	Fri,  4 Dec 2026 11:17:33 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261204111732eusmtip278766fd6bf948bc98a247020cd9dd0bd~uCN5qY0mD1200112001eusmtip2M;
	Fri,  4 Dec 2026 11:17:32 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, Bartlomiej Zolnierkiewicz
	<bzolnier@gmail.com>, Ingo Molnar <mingo@kernel.org>, Frederic Weisbecker
	<frederic@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>
Subject: [PATCH v3 4/4] cpuidle: exynos: Let AFTR state handle RCU idle
 itself
Date: Fri,  4 Dec 2026 12:17:21 +0100
Message-ID: <20261204111722.1354682-5-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204111722.1354682-1-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261204111733eucas1p18a4beeaf745bc2e1bbb8c86ebcc4bbc4
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261204111733eucas1p18a4beeaf745bc2e1bbb8c86ebcc4bbc4
X-EPHeader: CA
X-CMS-RootMailID: 20261204111733eucas1p18a4beeaf745bc2e1bbb8c86ebcc4bbc4
References: <20261204111722.1354682-1-m.szyprowski@samsung.com>
	<CGME20261204111733eucas1p18a4beeaf745bc2e1bbb8c86ebcc4bbc4@eucas1p1.samsung.com>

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
does. Also handle the WFI fallbacks in exynos_enter_lowpower() and
exynos_enter_coupled_lowpower(), which now have to switch off RCU on
their own.

Fixes: 924aed1646bf ("cpuidle, cpu_pm: Remove RCU fiddling from cpu_pm_{enter,exit}()")
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 arch/arm/mach-exynos/pm.c        |  9 +++++++--
 drivers/cpuidle/cpuidle-exynos.c | 14 ++++++++++----
 2 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/arch/arm/mach-exynos/pm.c b/arch/arm/mach-exynos/pm.c
index 745e875c5aa1..ed951c574e7a 100644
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
@@ -349,7 +352,7 @@ static int exynos_wfi_finisher(unsigned long flags)
 	return -1;
 }
 
-static int exynos_cpu1_powerdown(void)
+static __cpuidle int exynos_cpu1_powerdown(void)
 {
 	int ret = -1;
 
@@ -367,7 +370,9 @@ static int exynos_cpu1_powerdown(void)
 	if (soc_is_exynos3250())
 		pmu_raw_writel(0, S5P_PMU_SPARE2);
 
+	ct_cpuidle_enter();
 	ret = cpu_suspend(0, exynos_wfi_finisher);
+	ct_cpuidle_exit();
 
 	cpu_pm_exit();
 
diff --git a/drivers/cpuidle/cpuidle-exynos.c b/drivers/cpuidle/cpuidle-exynos.c
index 3ee142ced666..89894bebba18 100644
--- a/drivers/cpuidle/cpuidle-exynos.c
+++ b/drivers/cpuidle/cpuidle-exynos.c
@@ -45,7 +45,9 @@ static int exynos_enter_coupled_lowpower(struct cpuidle_device *dev,
 	if (ret == -EBUSY) {
 		/* CPU1 is offline, but not yet powered down, fall back to WFI */
 		index = drv->safe_state_index;
+		ct_cpuidle_enter();
 		arm_cpuidle_simple_enter(dev, drv, index);
+		ct_cpuidle_exit();
 	} else if (ret) {
 		index = ret;
 	}
@@ -60,9 +62,9 @@ static int exynos_enter_coupled_lowpower(struct cpuidle_device *dev,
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
 
@@ -75,7 +77,9 @@ static int exynos_enter_lowpower(struct cpuidle_device *dev,
 		return new_index;
 
 	new_index = drv->safe_state_index;
+	ct_cpuidle_enter();
 	arm_cpuidle_simple_enter(dev, drv, new_index);
+	ct_cpuidle_exit();
 
 	return new_index;
 }
@@ -89,6 +93,7 @@ static struct cpuidle_driver exynos_idle_driver = {
 			.enter			= exynos_enter_lowpower,
 			.exit_latency		= 300,
 			.target_residency	= 10000,
+			.flags			= CPUIDLE_FLAG_RCU_IDLE,
 			.name			= "C1",
 			.desc			= "ARM power down",
 		},
@@ -107,7 +112,8 @@ static struct cpuidle_driver exynos_coupled_idle_driver = {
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

