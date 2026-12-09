Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817200;
	b=YxmMQjjiO4NoolKZiiPAhrlqVIAyEv39xtRUfZsnrw7ZkOuJ7F++2ocUkzvRFmzuiKSK
	 m3pLX5rVlrIKH7/WkEThteofgeR3+TcAkIilJ3yu3P83J/bkdxlIC2Yh+rOH+TXXornVk
	 pcy7JYKDZH1q8Q/cP7NfvnGd6K+TI0FGFTPJx+SFUqJqrxNIWpggBEF7+G8RaWHLQX0so
	 PBcav+GHOel9O74HCQVTSrWmeYwy0jNtbpLT6KPhs/Y88aW5AfLyaaGW+uzjGdz2me94J
	 Onx0GLnXz3U4KDH40rUITshvk6838/GowVw+N60z/e3BeNp6CCj+HriRgEQO06pbXpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817200;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=lmhk93IRYMqVgkBe0UvMzHLnn6PkWVR6LVDYO9AZGNE=;
	b=lKyFfrKVVuv254oQRQSan5XG34C//VjJvbo734gmj3rq73yFJYQngqX9B3D2AUyQ3ycl
	 /k6Mh74HkUVvdqa3Q0b0w40VFLaXLYQQ/Qxz+jHvxeksrHXppFhatJHeH3kXWG8MNdaeK
	 JCDy2VpupHGANLCf69QKnHwDUrR08bI1QNA9ibJH/aXkCl2Kql3Kg657QvWAoCIbjnNOe
	 rh8q/aVN3mUZoFpyMLwNx3MYl3JOSHS5xfU4ILEhqZky47IEkJggjbphHMVpwtZLfKgvS
	 gl3VzzYUI5K6trUOnSxiKPeuKIyYbWfbAYw321a6YzWyYeBvAzExqHiTzqjc7IVZB1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=lux0ujJy;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00248606A330
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 11:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00248606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=lux0ujJy
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261209115317euoutp02fc2dcba5a498f5fb88674e5a11816e56~vk7il2mdD1615316153euoutp02I
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 11:53:17 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261209115317euoutp02fc2dcba5a498f5fb88674e5a11816e56~vk7il2mdD1615316153euoutp02I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796817197;
	bh=lmhk93IRYMqVgkBe0UvMzHLnn6PkWVR6LVDYO9AZGNE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=lux0ujJyzwbF/CyDgVN1ATn/L1ed/k+IR7yuTr0hqTrPwX6V9LzphzETKc72+iHGH
	 CwviGLM/O3fspu+yTf61l6yV6VVCrOauzHj064q77w47OhFlJSOPsKecbsRAt4I/E2
	 XqY9uTKfO423goJW7Kh9k6Dt5eg2Go1iuXhsYX9E=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261209115317eucas1p2af30ee2a0043dd6f23a5d8a8bb4a5730~vk7iK64Pq1084710847eucas1p2t;
	Wed,  9 Dec 2026 11:53:17 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261209115316eusmtip1e7daf692073b7e7a7094a38d339c14e2~vk7hjHzNS2404824048eusmtip1z;
	Wed,  9 Dec 2026 11:53:16 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, Bartlomiej Zolnierkiewicz
	<bzolnier@gmail.com>, Ingo Molnar <mingo@kernel.org>, Frederic Weisbecker
	<frederic@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>
Subject: [PATCH v4 1/4] ARM: exynos: Exit coherency before powering down
 CPU1 in coupled AFTR
Date: Wed,  9 Dec 2026 12:52:59 +0100
Message-ID: <20261209115304.2507207-2-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261209115317eucas1p2af30ee2a0043dd6f23a5d8a8bb4a5730
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261209115317eucas1p2af30ee2a0043dd6f23a5d8a8bb4a5730
X-EPHeader: CA
X-CMS-RootMailID: 20261209115317eucas1p2af30ee2a0043dd6f23a5d8a8bb4a5730
References: <20261209115304.2507207-1-m.szyprowski@samsung.com>
	<CGME20261209115317eucas1p2af30ee2a0043dd6f23a5d8a8bb4a5730@eucas1p2.samsung.com>

In the coupled AFTR mode, CPU1 is powered down from exynos_wfi_finisher()
with the data cache and the SMP coherency still enabled. Between the
cache flush and the actual power down, dirty cache lines might be migrated
from CPU0 to the CPU1 L1 cache by the coherency logic. Those lines are then
lost together with the CPU1 power, what leads to random memory corruption,
like the following crash observed on Exynos3250 based Rinato board during
a cpuidle stress test:

Unable to handle kernel NULL pointer dereference at virtual address 00000010 when read
...
PC is at __lock_acquire+0x4c/0x2a14
LR is at lock_acquire+0x140/0x3d8
...
 lock_acquire from _raw_spin_lock+0x38/0x48
 _raw_spin_lock from pte_offset_map_lock+0x74/0x134
 pte_offset_map_lock from filemap_map_pages+0x1d4/0xa1c
 ...

Fix this by disabling the data cache, flushing it and exiting coherency
with v7_exit_coherency_flush() before entering WFI, like it is already
done in the CPU hotplug code. Flush all cache levels on Exynos3250 like
before, while on Exynos4210 flushing L1 is enough, as its L2 is the
outer PL310 cache. Then enter WFI directly instead of calling
cpu_do_idle(), as no memory access is allowed while the data cache is
disabled. Restore the coherency and data cache if the power down is
aborted.

Mark exynos_wfi_finisher() with __cpuidle, which makes it not
instrumentable and keeps it together with the other Exynos idle
functions. Without it the compiler is free to add memory accesses
between v7_exit_coherency_flush() and WFI.

Fixes: 712eddf70225 ("cpuidle: exynos: add coupled cpuidle support for exynos4210")
Cc: stable@vger.kernel.org # 4.4+
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 arch/arm/mach-exynos/pm.c | 37 ++++++++++++++++++++++++++++++++++---
 1 file changed, 34 insertions(+), 3 deletions(-)

diff --git a/arch/arm/mach-exynos/pm.c b/arch/arm/mach-exynos/pm.c
index 0019d21bff90..7689d3350212 100644
--- a/arch/arm/mach-exynos/pm.c
+++ b/arch/arm/mach-exynos/pm.c
@@ -21,6 +21,7 @@
 #include <asm/smp_scu.h>
 #include <asm/suspend.h>
 #include <asm/cacheflush.h>
+#include <asm/cp15.h>
 
 #include "common.h"
 
@@ -276,11 +277,41 @@ static int exynos_cpu0_enter_aftr(void)
 	return ret;
 }
 
-static int exynos_wfi_finisher(unsigned long flags)
+static int __cpuidle exynos_wfi_finisher(unsigned long flags)
 {
+	unsigned int v;
+
+	/*
+	 * Disable D-cache and exit coherency before powering down, otherwise
+	 * dirty cache lines migrated from the other cpu might get lost.
+	 */
 	if (soc_is_exynos3250())
-		flush_cache_all();
-	cpu_do_idle();
+		v7_exit_coherency_flush(all);
+	else
+		v7_exit_coherency_flush(louis);
+
+	/*
+	 * No memory access is allowed until the D-cache is enabled again,
+	 * so don't use cpu_do_idle(), which goes through cpu_vtable on
+	 * CONFIG_BIG_LITTLE kernels. For the same reason this function must
+	 * not be instrumented (see __cpuidle).
+	 */
+	wfi();
+
+	/* Power down has been aborted, restore coherency and D-cache */
+	asm volatile(
+	"	.arch	armv7-a\n"
+	"	mrc	p15, 0, %0, c1, c0, 1\n"
+	"	orr	%0, %0, %2\n"
+	"	mcr	p15, 0, %0, c1, c0, 1\n"
+	"	isb\n"
+	"	mrc	p15, 0, %0, c1, c0, 0\n"
+	"	orr	%0, %0, %1\n"
+	"	mcr	p15, 0, %0, c1, c0, 0\n"
+	"	isb\n"
+	  : "=&r" (v)
+	  : "Ir" (CR_C), "Ir" (0x40)
+	  : "cc", "memory");
 
 	return -1;
 }
-- 
2.43.0

