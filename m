Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213788;
	b=RE2eX84ovK7C1RetDA/7075SCvYDqfFn+t2wsrszp3CSqN4ODb6fndp0sw+xr4JM+B1E
	 9fiSJoodk5ifTeT1Z7BW8I4nDxKzX6DVbS125a0fNHepU3aNXuaCdteomsF7xXzwIxDX1
	 LCF30YRt7V1KUEYp2Wm4tJMZ/x5v1GGM1FVIBZGKvldpBsyAVIevNjT1Nyaq+dBRtyMkg
	 hfM+4CgvFTvnqpL5V1dM43oeuhHUzyaBUD5QaDYPVPfrC2ZmnSOVfuGxl8IN/+K9m5h6B
	 J8uqQ1PZ7992EpLi3TiCNtkq4Kgv2gtvRh3A+ld6SVNaMVnYzi+J2jmdiyqsm9t+yjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213788;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=AB8G7cboe2eaTRr9+rFdnymR6B72df4mpYHS48lfXGI=;
	b=zyoEbbeRSa+UaDQ95GxH0mOi69l1lgAdleOM4D7dbooRJIHRtrAuVVAUIsycwzavws/4
	 nXHFx1AgQFt8qCvh06wG1FDUw+Wjf7QAO88RQlzORnoiDigAP7ZGuxDsl/YElR4vjFHyV
	 TOvh/V8dVfZUF32vdFBGH6taKnf6KCvyOx2vxpdTawzXSBlYLv9WfsDbRQppX+vuoycX1
	 6qxoqLcfwp0F86OaeX4duz8keTS+itK97PfYb9+j2K8rfIMkpAoL5bRhZS9WJEap1ok8l
	 mRyllHlwr3qknIw7fCoLyr/QrqY8MX0fYvYUFyJ5p05vr99aJJ+1/re26E/4Auv2vWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=KwlIABAw;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372E5606A32F
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 12:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 372E5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=KwlIABAw
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261202121620euoutp023493d9ba23cee5eb37b211f5321a9fca~tbuqP1Zvf0662606626euoutp02Q
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 12:16:20 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261202121620euoutp023493d9ba23cee5eb37b211f5321a9fca~tbuqP1Zvf0662606626euoutp02Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796213780;
	bh=AB8G7cboe2eaTRr9+rFdnymR6B72df4mpYHS48lfXGI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=KwlIABAwW2nfg7CLdXmUdEQ3rZHh2wC0BFP5EkKbApKcFwFdZdjg9S8z3KFv6ZLun
	 HLwpPH5wTfs0QEJjYFyb7C0gDj9RBvxvtdj1Lf+FvxQn5uOxHFjqa0EVm62BciGdCn
	 w0Up+TyObHwc0no9XQ9JMClAET+B1Ux3kLid5jqc=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202121619eucas1p277135749d8dcc9815830d36b4bb686df~tbupenHer1278212782eucas1p2H;
	Wed,  2 Dec 2026 12:16:19 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202121618eusmtip259aaa107264732ecd5f38305a173de99~tbuo7Hr0g0594805948eusmtip2S;
	Wed,  2 Dec 2026 12:16:18 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, Bartlomiej Zolnierkiewicz
	<bzolnier@gmail.com>, Ingo Molnar <mingo@kernel.org>, Ulf Hansson
	<ulfh@kernel.org>, Peter Zijlstra <peterz@infradead.org>
Subject: [PATCH 1/4] ARM: exynos: Exit coherency before powering down CPU1
 in coupled AFTR
Date: Wed,  2 Dec 2026 13:14:34 +0100
Message-ID: <20261202121441.1707512-2-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261202121619eucas1p277135749d8dcc9815830d36b4bb686df
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202121619eucas1p277135749d8dcc9815830d36b4bb686df
X-EPHeader: CA
X-CMS-RootMailID: 20261202121619eucas1p277135749d8dcc9815830d36b4bb686df
References: <20261202121441.1707512-1-m.szyprowski@samsung.com>
	<CGME20261202121619eucas1p277135749d8dcc9815830d36b4bb686df@eucas1p2.samsung.com>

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
outer PL310 cache. Restore the coherency and data cache if the power down
is aborted.

Fixes: 712eddf70225 ("cpuidle: exynos: add coupled cpuidle support for exynos4210")
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 arch/arm/mach-exynos/pm.c | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-exynos/pm.c b/arch/arm/mach-exynos/pm.c
index 0019d21bff90..6806af6fcb0b 100644
--- a/arch/arm/mach-exynos/pm.c
+++ b/arch/arm/mach-exynos/pm.c
@@ -21,6 +21,7 @@
 #include <asm/smp_scu.h>
 #include <asm/suspend.h>
 #include <asm/cacheflush.h>
+#include <asm/cp15.h>
 
 #include "common.h"
 
@@ -278,10 +279,33 @@ static int exynos_cpu0_enter_aftr(void)
 
 static int exynos_wfi_finisher(unsigned long flags)
 {
+	unsigned int v;
+
+	/*
+	 * Disable D-cache and exit coherency before powering down, otherwise
+	 * dirty cache lines migrated from the other cpu might get lost.
+	 */
 	if (soc_is_exynos3250())
-		flush_cache_all();
+		v7_exit_coherency_flush(all);
+	else
+		v7_exit_coherency_flush(louis);
+
 	cpu_do_idle();
 
+	/* Power down has been aborted, restore coherency and D-cache */
+	asm volatile(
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
+	  : "cc");
+
 	return -1;
 }
 
-- 
2.43.0

