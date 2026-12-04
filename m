Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383053;
	b=GwZrFKyJXJ14V6FCC/v2mE/lLMi4I79jKO8NhAmsoKP4E10mPBDeO9JamF3B2HBhMasw
	 1CSv/5wdmo+s4cph8Q33I+xCBo5GrJ6Zi11MJNV+6R1UJwlkl5NApQdRwOA/s4NA4XL2x
	 IKApeJZcVszP10jkBi0NWtsD4GUBRFipCXCQYruvzywnm5FcWZmFgp0O0DG7P8qXr+MKc
	 MdcSKxAc09NAFDVBEXWDwYqGsl1VZSdvDDqA2ak6PMxpBQi4LLCHRnwhrdb1px04Wkeaq
	 ue2a/od2EYOiMCSAQ0nzZsu4Q2v0vwQ2GG/M3Fvr15uSnOvQxYa7tA9ii8Na+0zY5/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383053;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=FdV5cqr1KzRzch2qD8vObU4IMA4NyuL+3RR16T2E0Ec=;
	b=muNDyEnsTOK7nqd0DDUX7G07kV7XQJoP32UzjowkZP9nW5zrfR6Q1gh9/u7Ltk4bSbny
	 syKSsMqQEX2KfSi4LyGci/Pcbhcim0icYYwdgfXwueFjnfqRzwAeGWS/GICAXJ1qs5iZR
	 eP24m6000IO2ZgGWglwnKCXg5Ml0NRKJ5ekryLaCg84Kv7IER2nggFGx8g82ceIB1j65R
	 JJJXZYqQSVRh+HRglue1yo5+hwnpqXJzHog76oA58znkGf0+5yIxq/sOMKBJGgB9bg6ub
	 9mMrmQHGFSapmqavM0coq7ggnfnoLGhvYHeHEeyxxAMmd75gUWV0OeoDKhNcxrCFCRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Moay9FFa;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06367606A336
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 11:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06367606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Moay9FFa
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261204111729euoutp014583ffe92e41855d4645f836f2c6a371~uCN29KvIP0639106391euoutp01m
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 11:17:29 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261204111729euoutp014583ffe92e41855d4645f836f2c6a371~uCN29KvIP0639106391euoutp01m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796383049;
	bh=FdV5cqr1KzRzch2qD8vObU4IMA4NyuL+3RR16T2E0Ec=;
	h=From:To:Cc:Subject:Date:References:From;
	b=Moay9FFaPP++iAfH6m578gZ09VZ/yUnpKaAwDseyLeQ9hXqM8ImR1bqSFsYNYStQp
	 o/tIuxuJA/V+CJogAVqIGnwGXRJXie5aIuGNug2eu7M9Lw53ht0glncIUml12cT46v
	 +ygX4nra+7I5ECa4OkTSofUnpJvqd1Mn5Mo86No0=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261204111729eucas1p280d3416d214b00af58fe79fd45a4184b~uCN2i9nYJ1491314913eucas1p2K;
	Fri,  4 Dec 2026 11:17:29 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261204111728eusmtip2e26aa6676a8ea53cd3bc78268a1a99f6~uCN1oF8H51200112001eusmtip2L;
	Fri,  4 Dec 2026 11:17:28 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, Bartlomiej Zolnierkiewicz
	<bzolnier@gmail.com>, Ingo Molnar <mingo@kernel.org>, Frederic Weisbecker
	<frederic@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>
Subject: [PATCH v3 0/4] Fix long-standing issues in legacy exynos-cpuidle
 driver
Date: Fri,  4 Dec 2026 12:17:17 +0100
Message-ID: <20261204111722.1354682-1-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261204111729eucas1p280d3416d214b00af58fe79fd45a4184b
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261204111729eucas1p280d3416d214b00af58fe79fd45a4184b
X-EPHeader: CA
X-CMS-RootMailID: 20261204111729eucas1p280d3416d214b00af58fe79fd45a4184b
References: <CGME20261204111729eucas1p280d3416d214b00af58fe79fd45a4184b@eucas1p2.samsung.com>

Hi All,

I had some spare LLM tokens to burn, so I decided to investigate the
long-standing issues in the legacy Exynos CPU-idle code. This patchset
is a result of that. Most issues were related to the Exynos AFTR (ARM
Off, Top Running) handling. They lead to random memory corruption,
crashes and RCU warnings on Exynos3250, Exynos4210, Exynos4212/4412 and
Exynos5250 based boards. They show up mainly in CPU-idle stress tests,
in CPU hotplug tests and after a system suspend/resume cycle.

Patch #1 fixes the coupled AFTR mode (Exynos3250 and Exynos4210). There
CPU1 was powered down while its data cache and SMP coherency were still
enabled, so dirty cache lines migrated to it were lost.

Patch #2 restores the ARM_CORE_OPTION registers of the secondary CPUs after
system suspend on Exynos4210. Without this the coupled AFTR mode stops
working after resume.

Patch #3 fixes the non-coupled AFTR mode (Exynos4212, Exynos4412 and
Exynos5250). Checking num_online_cpus() is not enough to know that the
other cores are really powered down during CPU hotplug, so the patch checks
their power state in the PMU before entering AFTR.

Patch #4 fixes the 'RCU not watching' warnings. These have been triggered
since cpu_pm_enter()/cpu_pm_exit() stopped handling RCU on their own. The
patch marks the AFTR states with CPUIDLE_FLAG_RCU_IDLE and calls
ct_cpuidle_enter()/ct_cpuidle_exit() only around cpu_suspend().

The patches are ordered to ease backporting to the stable kernels.
Patches #1-#3 fix issues that go back to v4.x and don't depend on the
RCU idle rework, so they apply to all the maintained stable trees. Patch
#4 fixes an issue introduced in v6.3, so it comes last and is needed
only in v6.3+ trees.

Note: these patches have been developed with the help of an LLM-based
coding assistant under author's supervision. All of them have been
reviewed and tested on real hardware: Trats (Exynos4210), Trats2
(Exynos4412), Rinato (Exynos3250) and Snow (Exynos5250).

Best regards
Marek Szyprowski


Changelog:
v3:
- fixed more issues pointed by sashiko review bot:
  patch #1: enter WFI directly instead of cpu_do_idle(), which accesses
  memory (cpu_vtable) while the D-cache is disabled, added '.arch armv7-a'
  directive to fix build with mixed ARMv6/ARMv7 configs and a 'memory'
  clobber to the inline asm restoring the D-cache
  patch #3: fall back to WFI in the coupled driver when AFTR is rejected
  to avoid busy-looping in the idle loop, fixed Fixes tags
  patch #4: switch off RCU around the new WFI fallback in the coupled
  driver

v2: https://lore.kernel.org/all/20261203225013.4186872-1-m.szyprowski@samsung.com/
- patch #3: propagate the result of exynos_enter_aftr() in
  exynos_cpu0_enter_aftr() (coupled cpuidle driver), so the AFTR entry
  rejected because CPU1 is still powered is no longer reported to the
  cpuidle core as a successful C1 state transition (issue found by the
  sashiko review bot), extended the commit message accordingly

v1: https://lore.kernel.org/all/20261202121441.1707512-1-m.szyprowski@samsung.com/


Patch summary:

Marek Szyprowski (4):
  ARM: exynos: Exit coherency before powering down CPU1 in coupled AFTR
  ARM: exynos: Preserve ARM core options across suspend
  ARM: exynos: Enter AFTR only when other cores are powered down
  cpuidle: exynos: Let AFTR state handle RCU idle itself

 arch/arm/mach-exynos/common.h    |  2 +-
 arch/arm/mach-exynos/pm.c        | 81 +++++++++++++++++++++++++++++---
 arch/arm/mach-exynos/suspend.c   | 29 ++++++++++++
 drivers/cpuidle/cpuidle-exynos.c | 31 ++++++++----
 4 files changed, 127 insertions(+), 16 deletions(-)

-- 
2.43.0

