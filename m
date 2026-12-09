Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817200;
	b=vw462hAuLlZ38iG2ukJPYZA1IOf4rXqvO+o+7Ek71u6nJTeMbepIW99FsE2LYjxI/rU6
	 wsZLYItBt4zho79xXQ+eHxF+In2DNJzli1Vfj9QKuUwhIJlR0G3bxuxkFenMuNUHjmRSF
	 KEbQl7o9y0gZfpcKGConJkGWyOl1trO+ad1TwohcFTWuj1QH8YYQs4YU/4np5zD5cPXHW
	 MXel8HdEVhan8f4XAMXCxDWMoa0UNwhSBUgtAKZv2wSaw8FfutWrVRKxaRfN1sE9G9v56
	 Y8uaC4FRvOD9+RPmP7py3QMICfy9QXRxwO1raUR719BUpmtFfGATNwCw4PtWjc23XEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817200;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=Jw/Z8vWcYFtpMpFy5PN1/VPRqSTZq02Rhf07cI+9U8Y=;
	b=QFIwWn4IxQMoL185f2JW/OmvKlrz3YahdHmtlPL2vV3dAr3Mf1212A8XZdgqsFvNjOJy
	 HJNV2B1fhbTzBJF37t6BT5tCKDNNgmGOCgIwxEmSosgcMRL1G+EgoBZEaX9PDFHKNOZGP
	 9aUNiDIumv087HUGBpwzOdoKHxbVHZeNrcNVfcdNfAK73g7TGRThSZePLNLlIkBJmqGvX
	 S8h7MlLEaDRFPutkObBVWF3CSwYZ1SCv8+z5YnevyrWfPy9NnI/nQEWGBPkZx7mvy9fWh
	 VD4RLd1tUsk126Kwpr1xPor4adeHUKo8wljyXUzp23ZFOUv5eKjqZ17gxL04s2QKLwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=RP0qlbCm;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C12606A32D
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 11:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90C12606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=RP0qlbCm
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261209115316euoutp0255de379d7e97c3434a037e737308fe7f~vk7hu5eU21287812878euoutp02y
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 11:53:16 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261209115316euoutp0255de379d7e97c3434a037e737308fe7f~vk7hu5eU21287812878euoutp02y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796817196;
	bh=Jw/Z8vWcYFtpMpFy5PN1/VPRqSTZq02Rhf07cI+9U8Y=;
	h=From:To:Cc:Subject:Date:References:From;
	b=RP0qlbCmsKVX1qgnD/wkxmcwIMSEiEWo7pLWeYXrbMrB91hzpCdfEOoFDnPW9sbSi
	 O/G/eOAmdVWbCdDZ3bGIJ9ZcKNayA/cv6SUzLFJtzrh3UrgIIqeL9Ifv/LwI9HGcAV
	 AtEb5Btf4TWIaJYvl33rtcnfrhq3VI9lt3xeNPgo=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261209115316eucas1p17802b5930d58b3d7ed02afba3ba86aef~vk7hcd43q2259422594eucas1p1a;
	Wed,  9 Dec 2026 11:53:16 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261209115315eusmtip1d0fb9325a9d67beb23010f80ec1eb1a7~vk7guseNm2713927139eusmtip1J;
	Wed,  9 Dec 2026 11:53:15 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, Bartlomiej Zolnierkiewicz
	<bzolnier@gmail.com>, Ingo Molnar <mingo@kernel.org>, Frederic Weisbecker
	<frederic@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>
Subject: [PATCH v4 0/4] Fix long-standing issues in legacy exynos-cpuidle
 driver
Date: Wed,  9 Dec 2026 12:52:58 +0100
Message-ID: <20261209115304.2507207-1-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261209115316eucas1p17802b5930d58b3d7ed02afba3ba86aef
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261209115316eucas1p17802b5930d58b3d7ed02afba3ba86aef
X-EPHeader: CA
X-CMS-RootMailID: 20261209115316eucas1p17802b5930d58b3d7ed02afba3ba86aef
References: <CGME20261209115316eucas1p17802b5930d58b3d7ed02afba3ba86aef@eucas1p1.samsung.com>

Hi All,

I had some spare LLM tokens to burn, so I decided to investigate the
long-standing issues in the legacy Exynos CPU-idle code. This patchset
is a result of that. Most issues were related to the Exynos AFTR (ARM
Off, Top Running) handling. They lead to random memory corruption,
crashes and RCU warnings on Exynos3250, Exynos4210, Exynos4212/4412 and
Exynos5250 based boards. They show up mainly in CPU-idle stress tests,
in CPU hotplug tests and after a system suspend/resume cycle.

Patch #1 fixes the coupled AFTR mode (Exynos3250 and Exynos4210). The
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
Patches #1-#3 fix issues that go back to v4.4 and don't depend on the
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
v4:
- patch #1: also mark exynos_wfi_finisher() with __cpuidle, so it is not
  instrumented (KCOV/GCOV/ftrace) while the D-cache is disabled (sashiko)
- patch #4: mark exynos_enter_coupled_lowpower() with __cpuidle, as it
  now switches off RCU on its own (sashiko)
- added Cc: stable tags

v3: https://lore.kernel.org/all/20261204111722.1354682-1-m.szyprowski@samsung.com/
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
 arch/arm/mach-exynos/pm.c        | 84 ++++++++++++++++++++++++++++++++++++----
 arch/arm/mach-exynos/suspend.c   | 29 ++++++++++++
 drivers/cpuidle/cpuidle-exynos.c | 37 ++++++++++++------
 4 files changed, 132 insertions(+), 20 deletions(-)

-- 
2.43.0

