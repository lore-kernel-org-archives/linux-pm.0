Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338235;
	b=ShWrWYZmRRqfgzqQ/iMgr8S6vkaTB9poyOA7LTBFOZMIWp5UwmESZy3eWGUy7RkCcQEy
	 +qs5jigSgCtB747np/TCHNiRxZPHbYEkwZV5zJlK/Sms4BLEy6sUmXzdA6P9XYVZe8zv2
	 gCQALo6f1AshHaQGU77GicKnFDFbJCu1CwpMc2t4v998kvQCfEK2R6woUEPHlLzKpvE9Y
	 X52tz82yqhedHJg4Zz3sMAvfJTnRbMKRY7Dr6B2sm1v/pu2nXxE+6pX6HaVqxDUf/qYrO
	 wIyOsdu7DEbKdU689gv0pbKhn48vq6ufWcuMcqR/QwZdpVyBguvodibwFRiicpWpMmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338235;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=kEUfMWVnOk3P/oE+V012p1KvxzrCB5poOGnuVnXNy+k=;
	b=FZtsJGvAjG4Btop/uqtu/8AkpgijwrYPK+qX8/VDT2y1P8O0ds1vmjXRxa4CJ9k+s/Wy
	 odgAt8slslN9OZ+ecEo2iVdjM2dqT6iOyQAbuviArxYghDTbabO8uHfw4PBz8rbwOcveu
	 VgVaZ3TN8xgb+Wjr7cVslVOuNzrc+Er6DJ2dWuJ1a7kI3H0RH7JBglfBfc848Xutd4wRy
	 gy43gNwF3cy7TY/1FujXEP7vWW7PbzVNnyywiqH3Kvar8VrZoeWQRooZx4cql5OoVgV1F
	 p/T9bRqEo/6AVYUeGex7uQJQvpv50sQbjfsXEIxIOWGBlYq3A3fae4T/8EVvPtV/YnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=pEjf3526;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868FE606A332
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 22:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868FE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=pEjf3526
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261203225032euoutp02ea37ce2d43e619618c780414ff55aa6e~t4BsB0Nkh1582215822euoutp02C
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 22:50:32 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261203225032euoutp02ea37ce2d43e619618c780414ff55aa6e~t4BsB0Nkh1582215822euoutp02C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796338233;
	bh=kEUfMWVnOk3P/oE+V012p1KvxzrCB5poOGnuVnXNy+k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pEjf3526uH2AEvZJ/yU8gEsokuSNJGOtKRMGuhct6d8/NovzY/7X7hdWA0RXTJtJ0
	 IahyJvnsKpbiZux/6u079Gb9d3yHomADX4jFYrVy2GVd/0Fpsw0f0Jz0nBw8BZ+07n
	 iyDFXhOXi09bO8YgF8cCz5Z2BTKRJXmL0GBak1jc=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261203225031eucas1p26c7694be9e1b7593f00be5b7e1d287db~t4Bq-1w5O3157531575eucas1p2D;
	Thu,  3 Dec 2026 22:50:31 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203225031eusmtip107de69a977598a36632b70381f339746~t4BqY9UK83226132261eusmtip1A;
	Thu,  3 Dec 2026 22:50:31 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, Bartlomiej Zolnierkiewicz
	<bzolnier@gmail.com>, Ingo Molnar <mingo@kernel.org>, Frederic Weisbecker
	<frederic@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>
Subject: [PATCH v2 4/4] cpuidle: exynos: Let AFTR state handle RCU idle
 itself
Date: Thu,  3 Dec 2026 23:50:11 +0100
Message-ID: <20261203225013.4186872-5-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203225013.4186872-1-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261203225031eucas1p26c7694be9e1b7593f00be5b7e1d287db
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261203225031eucas1p26c7694be9e1b7593f00be5b7e1d287db
X-EPHeader: CA
X-CMS-RootMailID: 20261203225031eucas1p26c7694be9e1b7593f00be5b7e1d287db
References: <20261203225013.4186872-1-m.szyprowski@samsung.com>
	<CGME20261203225031eucas1p26c7694be9e1b7593f00be5b7e1d287db@eucas1p2.samsung.com>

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
index 2cf692003030..8c699439dbd3 100644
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
@@ -343,7 +346,7 @@ static int exynos_wfi_finisher(unsigned long flags)
 	return -1;
 }
 
-static int exynos_cpu1_powerdown(void)
+static __cpuidle int exynos_cpu1_powerdown(void)
 {
 	int ret = -1;
 
@@ -361,7 +364,9 @@ static int exynos_cpu1_powerdown(void)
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

