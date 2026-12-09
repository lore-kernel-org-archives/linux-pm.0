Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817201;
	b=gRzGnRjIohJdPAR4d8rrw5RHc9k0k/gp8n6Yh8tImxaPjeMNuuetol+M6S2aVAjL+/JE
	 nmojn/ffPX89gog5xhUZNWT/4PU1MCWFUq+tTgdM3LGXWklmPBn35XMfK9vZB5M+j1/AB
	 YachGiZf/xjGn6TzMY2lalf2dkleSnuTS9aFc9Qeepgs6aaYHnbQH31CA1xuGKzZG9hQ0
	 knLG1hxGvhvNZSrihJ5YbZBWa1kl5BK4MHq5w285BcS/3pkOntxfXpE75qQZ3Qk4JHlHo
	 hSRzeynHSB09BClpuJ4DifiX2W0gVxwNpLa3TzuzEbg2IrffJ0TFL0P2Ruzxr7g9AYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817201;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=d0rDXwkUlgiUojgbuSBtvJNB92gTcQTN1tZ6zLS8r9o=;
	b=3dV+To7JrWqg0/ghn64i8H9zFFP1CBikZdHTe8DEP6LPbOMb2yL57LYetkV+5BR8dNoS
	 nqpWki8GaaFq07jdYfeB5q0tAyH0MuKSlyUlNDQ0wmRCwl0cjh9a846HPxCTNz4QRdcr1
	 U9r1Fn903RCX3LRLRvfe3GvMftt2qeUQ6akrJ6s8oH6dvwkt23BjQyGevL/n6IlHK3iKg
	 W/TxL0npsngXXB3r5gRQ1i4mgYFop12i5ma3OgzL/iy1T7g5kMTHosPbbP4MZ/GsiFdQ6
	 b1oZ1AgFvVPgpfgJ2Yw4OjdVsWL/jzaRBtXYaLJJ2Sz993tKlQ0cPJzwEnINSaULwdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=D6ykBegD;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F5F606A682
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 11:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F5F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=D6ykBegD
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261209115319euoutp01d0a4b1d1273c02aa7227edb4fd359d24~vk7kkp1fk2606226062euoutp01I
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 11:53:19 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261209115319euoutp01d0a4b1d1273c02aa7227edb4fd359d24~vk7kkp1fk2606226062euoutp01I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796817199;
	bh=d0rDXwkUlgiUojgbuSBtvJNB92gTcQTN1tZ6zLS8r9o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=D6ykBegD+6TXa9Ad7Npn5gqWcKr9v9acLxXA10WujwL85RFl7KLma/59cNDWCc8R+
	 1Mbq/lUAiM03G+wGhFwgw8C+JKJBKCaPLK722FXW5yfnbfjX7+ekJd8Z13kMCKTyTV
	 Do/vFLZBViTwR7jBAcSF3nlbx3TSAnc5W3jOSXVs=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261209115319eucas1p29c7733f2687ad14682e828d8cf4e3017~vk7kXuQZB2291122911eucas1p2i;
	Wed,  9 Dec 2026 11:53:19 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261209115318eusmtip19e34e743e0b1730852993e55a00c687a~vk7jtNNpK2743227432eusmtip1B;
	Wed,  9 Dec 2026 11:53:18 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, Bartlomiej Zolnierkiewicz
	<bzolnier@gmail.com>, Ingo Molnar <mingo@kernel.org>, Frederic Weisbecker
	<frederic@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>
Subject: [PATCH v4 4/4] cpuidle: exynos: Let AFTR state handle RCU idle
 itself
Date: Wed,  9 Dec 2026 12:53:02 +0100
Message-ID: <20261209115304.2507207-5-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209115304.2507207-1-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261209115319eucas1p29c7733f2687ad14682e828d8cf4e3017
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261209115319eucas1p29c7733f2687ad14682e828d8cf4e3017
X-EPHeader: CA
X-CMS-RootMailID: 20261209115319eucas1p29c7733f2687ad14682e828d8cf4e3017
References: <20261209115304.2507207-1-m.szyprowski@samsung.com>
	<CGME20261209115319eucas1p29c7733f2687ad14682e828d8cf4e3017@eucas1p2.samsung.com>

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
their own. Mark exynos_enter_coupled_lowpower() with __cpuidle as well,
so it is not instrumented while RCU is not watching.

Fixes: 924aed1646bf ("cpuidle, cpu_pm: Remove RCU fiddling from cpu_pm_{enter,exit}()")
Cc: stable@vger.kernel.org # 6.3+
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 arch/arm/mach-exynos/pm.c        |  9 +++++++--
 drivers/cpuidle/cpuidle-exynos.c | 20 +++++++++++++-------
 2 files changed, 20 insertions(+), 9 deletions(-)

diff --git a/arch/arm/mach-exynos/pm.c b/arch/arm/mach-exynos/pm.c
index 2ebf830db1f3..3837ed37681b 100644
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
@@ -350,7 +353,7 @@ static int __cpuidle exynos_wfi_finisher(unsigned long flags)
 	return -1;
 }
 
-static int exynos_cpu1_powerdown(void)
+static __cpuidle int exynos_cpu1_powerdown(void)
 {
 	int ret = -1;
 
@@ -368,7 +371,9 @@ static int exynos_cpu1_powerdown(void)
 	if (soc_is_exynos3250())
 		pmu_raw_writel(0, S5P_PMU_SPARE2);
 
+	ct_cpuidle_enter();
 	ret = cpu_suspend(0, exynos_wfi_finisher);
+	ct_cpuidle_exit();
 
 	cpu_pm_exit();
 
diff --git a/drivers/cpuidle/cpuidle-exynos.c b/drivers/cpuidle/cpuidle-exynos.c
index 3ee142ced666..53244c0cb3e3 100644
--- a/drivers/cpuidle/cpuidle-exynos.c
+++ b/drivers/cpuidle/cpuidle-exynos.c
@@ -24,9 +24,9 @@ static atomic_t exynos_idle_barrier;
 static struct cpuidle_exynos_data *exynos_cpuidle_pdata;
 static int (*exynos_enter_aftr)(void);
 
-static int exynos_enter_coupled_lowpower(struct cpuidle_device *dev,
-					 struct cpuidle_driver *drv,
-					 int index)
+static __cpuidle int exynos_enter_coupled_lowpower(struct cpuidle_device *dev,
+						   struct cpuidle_driver *drv,
+						   int index)
 {
 	int ret;
 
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

