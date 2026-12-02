Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213790;
	b=ruRT5C4VB58LPbn4ggZU6NNq2hO55IUzrylq44+hVVvopLb+b43pguZVrpzF2RhUmC/2
	 zr7LEW5puyKVYdF1VuPg7RB5WZ43iVanu4wG4GsQfia4zG2ZYkxq7tCsYKCM9/1MH9LhA
	 3ad8yQN0igHeAz7yYn8SbvJ+3FQXa80siTT+86ZKhWFHs4bBwQv+TU4MRQSue6A6TnqDV
	 A6ttNr/wTitO8ZQF8Pk27mMc9HEv34zFTZJrwFe3EuOS0KFtms6MMl0+uCx+DDiROlJLH
	 oTicnBP4SAIXwZ415CcR5ODJj4a2xYKIOyV9GBqQvPPludTaZ6yuMFgMTl/FLMiIEYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213790;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=DsN1TjRMonPIe7ECsFsMkl+dP6cz7fZoUVaqUubuteI=;
	b=2fDqt2PTtbhIRGsnl0zerHJ/5KiFALa6/gTzIrfvvsmdmQsJn+LcXwwgJCq4gA4OWIT9
	 QAGrjnrgEbT1RcLYagu2H+BbCISqK8OCxBEFqmh+KJfx5JG+Z8JoQlf8dpGTDoyLCltD8
	 bmciBpXVyq4dpF/DNORRYKekjrXJVh6jU6WtU4okBWKeAbk9LR+BY3iwwsurSdW+4WB2G
	 Ff6vzOnq5cZBhhHyGxqsjp38TCqzUCW8bEqke9r8ofT1H6elgTDubNgIrxCSTQo+ydZaF
	 tUB3ihlyQng8hMe6sc/wK8RYrxpM9QfbQTVmSOkiMUpT7evwRGEqZJBpfeDm4mUEF9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=U3U4U8pG;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2E2606A322
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 12:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E2E2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=U3U4U8pG
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261202121621euoutp02f208995991e9bef4433a2d79fb59fc64~tbursz0f90694806948euoutp02I
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 12:16:21 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261202121621euoutp02f208995991e9bef4433a2d79fb59fc64~tbursz0f90694806948euoutp02I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796213781;
	bh=DsN1TjRMonPIe7ECsFsMkl+dP6cz7fZoUVaqUubuteI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=U3U4U8pG+60ZgrCgIf1/CcYWF5iIGzyirm/7r05wynNEEqZZlqnTgWeb5N9lugL6/
	 nBh1xnbp1kV+S3+GAyG+3ILPPX5CBej/qLSSwX/O0DTlInOSH0RbdkJDKdxE/L/bSy
	 uG/vDHXIfKDL/kaRlmE706he4YrW4nOBNVmPIeUY=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202121620eucas1p2c27daa17645e6c6007197b065e2ba445~tbuqvekzq0982809828eucas1p2X;
	Wed,  2 Dec 2026 12:16:20 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202121620eusmtip26ac51bd3cf49e274275f228cac883f76~tbuqMH5kH2856128561eusmtip2e;
	Wed,  2 Dec 2026 12:16:19 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, Bartlomiej Zolnierkiewicz
	<bzolnier@gmail.com>, Ingo Molnar <mingo@kernel.org>, Ulf Hansson
	<ulfh@kernel.org>, Peter Zijlstra <peterz@infradead.org>
Subject: [PATCH 3/4] ARM: exynos: Enter AFTR only when other cores are
 powered down
Date: Wed,  2 Dec 2026 13:14:36 +0100
Message-ID: <20261202121441.1707512-4-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261202121620eucas1p2c27daa17645e6c6007197b065e2ba445
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202121620eucas1p2c27daa17645e6c6007197b065e2ba445
X-EPHeader: CA
X-CMS-RootMailID: 20261202121620eucas1p2c27daa17645e6c6007197b065e2ba445
References: <20261202121441.1707512-1-m.szyprowski@samsung.com>
	<CGME20261202121620eucas1p2c27daa17645e6c6007197b065e2ba445@eucas1p2.samsung.com>

The non-coupled Exynos cpuidle driver (used on Exynos4212, Exynos4412 and
Exynos5250) lets CPU0 enter AFTR mode when num_online_cpus() == 1. This
is not enough to ensure that the other cores are really powered down:

- during CPU hotplug-in, exynos_boot_secondary() returns as soon as the
  secondary core leaves the holding pen, long before it marks itself
  online, so CPU0 goes idle in __cpu_up() and enters AFTR while the
  secondary core is already running with caches enabled,

- during CPU hotplug-out, the core is marked offline long before it
  reaches WFI in exynos_cpu_die() and there is no .cpu_kill callback to
  wait for it, so CPU0 can enter AFTR while the dying core is still
  flushing its caches.

This leads to memory corruption or bus errors, like the following crash
observed on Exynos4412-based Trats2 board with multi_v7_defconfig (with
PL310_ERRATA_769419 enabled, arch_cpu_idle_enter() accesses the L2 cache
controller) during the CPU hotplug test:

Unhandled fault: imprecise external abort (0x1c06) at 0x00018000
[00018000] *pgd=00000000
Internal error: : 1c06 [#1] SMP ARM
...
PC is at cpuidle_get_cpu_driver+0x0/0x28
LR is at do_idle+0xc4/0x340
...
 cpuidle_get_cpu_driver from do_idle+0xc4/0x340
 do_idle from cpu_startup_entry+0x28/0x2c
 cpu_startup_entry from secondary_start_kernel+0x114/0x11c
 secondary_start_kernel from 0x4031d0a4

Fix this by checking the power state of the other cores in the PMU before
entering AFTR mode and falling back to WFI if any of them is still
powered. Only the current CPU can power up a secondary core when it is
the only online one, so the check is not racy.

Fixes: 118f5c1d5518 ("ARM: EXYNOS: cpuidle: fix AFTR mode check")
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 arch/arm/mach-exynos/common.h    |  2 +-
 arch/arm/mach-exynos/pm.c        | 32 +++++++++++++++++++++++++++++++-
 drivers/cpuidle/cpuidle-exynos.c | 10 ++++++----
 3 files changed, 38 insertions(+), 6 deletions(-)

diff --git a/arch/arm/mach-exynos/common.h b/arch/arm/mach-exynos/common.h
index f4c0d33a29e2..30787e23b066 100644
--- a/arch/arm/mach-exynos/common.h
+++ b/arch/arm/mach-exynos/common.h
@@ -144,7 +144,7 @@ extern void exynos_cpu_save_register(void);
 extern void exynos_cpu_restore_register(void);
 extern void exynos_pm_central_suspend(void);
 extern int exynos_pm_central_resume(void);
-extern void exynos_enter_aftr(void);
+extern int exynos_enter_aftr(void);
 #ifdef CONFIG_SMP
 extern void exynos_scu_enable(void);
 #else
diff --git a/arch/arm/mach-exynos/pm.c b/arch/arm/mach-exynos/pm.c
index 6806af6fcb0b..020da7bce932 100644
--- a/arch/arm/mach-exynos/pm.c
+++ b/arch/arm/mach-exynos/pm.c
@@ -18,6 +18,7 @@
 #include <linux/soc/samsung/exynos-pmu.h>
 
 #include <asm/firmware.h>
+#include <asm/smp_plat.h>
 #include <asm/smp_scu.h>
 #include <asm/suspend.h>
 #include <asm/cacheflush.h>
@@ -151,10 +152,37 @@ static int exynos_aftr_finisher(unsigned long flags)
 	return 1;
 }
 
-void exynos_enter_aftr(void)
+/*
+ * AFTR mode can be entered only when all other cores are powered down.
+ * Checking the cpu online mask is not enough for that: a secondary core is
+ * already running for a while before it is marked online (the boot cpu
+ * waits for it in idle) and it is still running for a while after it has
+ * been marked offline (until it reaches WFI in exynos_cpu_die()).
+ */
+static bool exynos_other_cores_powered(void)
+{
+	unsigned int cpu, this_cpu = smp_processor_id();
+
+	if (!IS_ENABLED(CONFIG_SMP))
+		return false;
+
+	for_each_possible_cpu(cpu) {
+		u32 core_id = MPIDR_AFFINITY_LEVEL(cpu_logical_map(cpu), 0);
+
+		if (cpu != this_cpu && exynos_cpu_power_state(core_id))
+			return true;
+	}
+
+	return false;
+}
+
+int exynos_enter_aftr(void)
 {
 	unsigned int cpuid = smp_processor_id();
 
+	if (exynos_other_cores_powered())
+		return -EBUSY;
+
 	cpu_pm_enter();
 
 	if (soc_is_exynos3250())
@@ -182,6 +210,8 @@ void exynos_enter_aftr(void)
 		exynos_clear_boot_flag(cpuid, C2_STATE);
 
 	cpu_pm_exit();
+
+	return 0;
 }
 
 #if defined(CONFIG_SMP) && defined(CONFIG_ARM_EXYNOS_CPUIDLE)
diff --git a/drivers/cpuidle/cpuidle-exynos.c b/drivers/cpuidle/cpuidle-exynos.c
index b2b5666e0515..65fb2d9ce952 100644
--- a/drivers/cpuidle/cpuidle-exynos.c
+++ b/drivers/cpuidle/cpuidle-exynos.c
@@ -22,7 +22,7 @@
 static atomic_t exynos_idle_barrier;
 
 static struct cpuidle_exynos_data *exynos_cpuidle_pdata;
-static void (*exynos_enter_aftr)(void);
+static int (*exynos_enter_aftr)(void);
 
 static int exynos_enter_coupled_lowpower(struct cpuidle_device *dev,
 					 struct cpuidle_driver *drv,
@@ -65,10 +65,12 @@ static int exynos_enter_lowpower(struct cpuidle_device *dev,
 	if (num_online_cpus() > 1 || dev->cpu != 0)
 		new_index = drv->safe_state_index;
 
-	if (new_index == 0)
-		return arm_cpuidle_simple_enter(dev, drv, new_index);
+	/* Fall back to WFI if other cores have not been powered down yet */
+	if (new_index != 0 && !exynos_enter_aftr())
+		return new_index;
 
-	exynos_enter_aftr();
+	new_index = drv->safe_state_index;
+	arm_cpuidle_simple_enter(dev, drv, new_index);
 
 	return new_index;
 }
-- 
2.43.0

