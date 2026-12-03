Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338233;
	b=S6lhqlUNH93Oid/194z/LNGJJPZ3ZmEHDPQKBHJlLxBFMQU/sxQ2iOxhOru5aF8djGr0
	 ZfYDuO64VBfRhdribe2GHgPPxQ0IsIA3zGVqzUdhvXgBeKSuYeanrWJWoUTpOKNB7o86E
	 L84HWuXKD7OChBUpYw4N6K23R2XgzJAq2ggr3PUvuIrvxZsfjpgdDy8uL1Q1krVJlFCDl
	 zJuPatjl1R3MU+I/aFY3kOk6FvFErErgYIiSv3nGwGBDXOoqNnKYFwb0j1S314Z56w4L9
	 0Rg+swtt12g9ZvZHgsgj8Gyo1JaIP/cEh9U+xgeU/BudDN8u1ecVWHabRfwtSogtX0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338233;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=ykpuAvNbQwS4ymb8wSK0KiM7mYjYnOIB1OLl9dYm/7c=;
	b=ZX5/pe3M6qUiM+4aUj+h66wHqUVL9uHZP2ftvjCw1I9rpsyztE3v8HXg62DXSumYXQgH
	 hQHJJO+q+JK75U4DNIMqeR8sPXw11pXiWE75mVvtpEam7DSv8GjnwW/Mft29BJBChykQZ
	 Kv1yp1riCgYn/hhtj6dmHpM6juhLt3nKpOhQvzzMCMUUpyqkuT0Osb0pwEmnuU6IM+rsv
	 7kii1HBqpZ0whFo7dRH8PNMxPqxL1X3D0dHrpTYtj0Lfp0BXaj4zBSXWg2HI8MWKA5or3
	 mXPFfY3AGaMyYcW4ARhQVmL6vDzDtS2xzmhLosLFKgzXu+wONERIehoSXntMq7JphbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Qe3mdmL6;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D62606A32D
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 22:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2D62606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Qe3mdmL6
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261203225029euoutp01315a4a93fb14c996c38e1000e5fd4ad9~t4BpD65E32846628466euoutp01H
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 22:50:29 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261203225029euoutp01315a4a93fb14c996c38e1000e5fd4ad9~t4BpD65E32846628466euoutp01H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796338229;
	bh=ykpuAvNbQwS4ymb8wSK0KiM7mYjYnOIB1OLl9dYm/7c=;
	h=From:To:Cc:Subject:Date:References:From;
	b=Qe3mdmL6lY1MCNRmw0m1GNJ2F2y+76tlyL7qD7OkITXqSy8gCPw2zwGUuykiLo3L8
	 uw+AnypnDUTN4B7tSLj4zV1GVdUa5FrHM2cASu8glW417uUhjY8Zpd/gQ4eAkR7FTC
	 7tW7qS+f8lW3iQaed8OG6SbIWo8Ulhr8CbS6dbT4=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261203225028eucas1p2ad24ece9045ced1992d0b69fe1eed162~t4BoPxHL93157931579eucas1p27;
	Thu,  3 Dec 2026 22:50:28 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203225028eusmtip17e4f736441e84e11ebcb5e9ff187f496~t4BnqAKuA3228232282eusmtip18;
	Thu,  3 Dec 2026 22:50:28 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, Bartlomiej Zolnierkiewicz
	<bzolnier@gmail.com>, Ingo Molnar <mingo@kernel.org>, Frederic Weisbecker
	<frederic@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>
Subject: [PATCH v2 0/4] Fix long-standing issues in legacy exynos-cpuidle
 driver
Date: Thu,  3 Dec 2026 23:50:07 +0100
Message-ID: <20261203225013.4186872-1-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261203225028eucas1p2ad24ece9045ced1992d0b69fe1eed162
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261203225028eucas1p2ad24ece9045ced1992d0b69fe1eed162
X-EPHeader: CA
X-CMS-RootMailID: 20261203225028eucas1p2ad24ece9045ced1992d0b69fe1eed162
References: <CGME20261203225028eucas1p2ad24ece9045ced1992d0b69fe1eed162@eucas1p2.samsung.com>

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
v2:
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
 arch/arm/mach-exynos/pm.c        | 73 +++++++++++++++++++++++++++++---
 arch/arm/mach-exynos/suspend.c   | 29 +++++++++++++
 drivers/cpuidle/cpuidle-exynos.c | 22 ++++++----
 4 files changed, 112 insertions(+), 14 deletions(-)

-- 
2.43.0

