Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323518;
	b=ktW8sgHpp23/nV7E82xaEH150WXCpJi8vi7EVt404iamTGeB0NQn9jKb5NnZwKrG+xJT
	 1J+FiawMnUdA8vjujSsqlhSh2rkP8Vi9rL3Zx9BjK0H2JKgbe57bAqZb79xD2nLIw8CkR
	 V236HpRCen+7Qqar+k6YsBZycn9FIE1VHFurJvfzJAMJyxPoMwtotGLVGa3KzrfCS0bYO
	 +mb+539dDiohFiDzn2JBa+PAb2v7ykFwjtSs7eXOWG4pmXmDl68J46NXq0juUJZciAXpb
	 yD7IgOhY7GBYG7DPM92JdBqBMxwMSyZ33pPTeDhde7BHSzur+bbvuAc2ABpvXF0rqyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323518;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=PPO9gItCcjO2ynjuy/e2djnos9+GCHSKcmvA6MqRq1M=;
	b=fMpDF6ZOFKwNRsPizfuQms2mYZixaxce/TNWTd+9FkOwbEodPt8oMlfm+RbwAAbZkxIw
	 56vy4Wq0pDUeYsro5WPhTr0vHfhVUdXwUC0JTSs9m+U8yrUIlODe2fr9RP9aOSDxVZgMt
	 AjU8gkGrNcfoHX4FoYJOFAtJc9jjNGTrGXmNlNRS9kQPbgXg1+PvzE33FiogQKDCfr1Yf
	 k0MF0/3SUiKGuuMg+IDkRvlooVht3wz1C5gN1GgFybLtAPDGqRh+h5BDxEa5U2iZH5f9Q
	 uN7t+h9Iij/lhpwyrT3A7YRvUox++GABZtAXYQnGqpnzTVObECZ+EHaxfkSc6FwHDNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=WuOOFxTJ;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DAF6606A333
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 18:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DAF6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=WuOOFxTJ
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261203184514euoutp02ddc6cc3be3683b0d017abb289ee7010c~t0rgYrz3m1399113991euoutp02B
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 18:45:14 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261203184514euoutp02ddc6cc3be3683b0d017abb289ee7010c~t0rgYrz3m1399113991euoutp02B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796323514;
	bh=PPO9gItCcjO2ynjuy/e2djnos9+GCHSKcmvA6MqRq1M=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=WuOOFxTJT42uYMmu0hKH4jMr3pfyKdW1+5dJ64P4UYdf4mJmksR5GEIXdF/0SFsrC
	 oF4MiFCL5o04ak2aEF1RuD0Dshd7yLoC+62XA6iql3nSvN16eWzSZ2jkUCaErlVcbE
	 x9CqLcl6gaf3rAZIEH/9i4VyUZ2SfnE4xfny2lVE=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261203184514eucas1p113643e184154391c39542c4e74fc1961~t0rgGeyod0965609656eucas1p1p;
	Thu,  3 Dec 2026 18:45:14 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203184513eusmtip171fedabf0f019ef77e3a31c651cc74c9~t0rfdZC6K1421214212eusmtip1i;
	Thu,  3 Dec 2026 18:45:13 +0000 (GMT)
Message-ID: <90028113-6fd6-4418-89e8-0bf31f52bfeb@samsung.com>
Date: Thu, 3 Dec 2026 19:45:12 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 0/4] Fix long-standing issues in legacy exynos-cpuidle
 driver
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org, Peter
	Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>, "Rafael J. Wysocki"
	<rafael@kernel.org>, Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, Ingo
	Molnar <mingo@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <179631088120.143244.7683291099266424970.b4-review@b4>
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261203184514eucas1p113643e184154391c39542c4e74fc1961
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202121618eucas1p2d1f36e8de70cfab72cea9ce1171d8939
X-EPHeader: CA
X-CMS-RootMailID: 20261202121618eucas1p2d1f36e8de70cfab72cea9ce1171d8939
References: <CGME20261202121618eucas1p2d1f36e8de70cfab72cea9ce1171d8939@eucas1p2.samsung.com>
	<20261202121441.1707512-1-m.szyprowski@samsung.com>
	<179631088120.143244.7683291099266424970.b4-review@b4>

On 03.12.2026 16:14, Krzysztof Kozlowski wrote:
>> I had some spare LLM tokens to burn, so I decided to investigate the
>> long-standing issues in the legacy Exynos CPU-idle code. This patchset
>> is a result of that. Most issues were related to the Exynos AFTR (ARM
>> Off, Top Running) handling. They lead to random memory corruption,
>> crashes and RCU warnings on Exynos3250, Exynos4210, Exynos4212/4412 and
>> Exynos5250 based boards. They show up mainly in CPU-idle stress tests,
>> in CPU hotplug tests and after a system suspend/resume cycle.
>>
>> Patch #1 fixes the coupled AFTR mode (Exynos3250 and Exynos4210). There
>> CPU1 was powered down while its data cache and SMP coherency were still
>> enabled, so dirty cache lines migrated to it were lost.
>>
>> Patch #2 restores the ARM_CORE_OPTION registers of the secondary CPUs after
>> system suspend on Exynos4210. Without this the coupled AFTR mode stops
>> working after resume.
>>
>> Patch #3 fixes the non-coupled AFTR mode (Exynos4212, Exynos4412 and
>> Exynos5250). Checking num_online_cpus() is not enough to know that the
>> other cores are really powered down during CPU hotplug, so the patch checks
>> their power state in the PMU before entering AFTR.
>>
>> Patch #4 fixes the 'RCU not watching' warnings. These have been triggered
>> since cpu_pm_enter()/cpu_pm_exit() stopped handling RCU on their own. The
>> patch marks the AFTR states with CPUIDLE_FLAG_RCU_IDLE and calls
>> ct_cpuidle_enter()/ct_cpuidle_exit() only around cpu_suspend().
>>
>> The patches are ordered to ease backporting to the stable kernels.
>> Patches #1-#3 fix issues that go back to v4.x and don't depend on the
>> RCU idle rework, so they apply to all the maintained stable trees. Patch
>> #4 fixes an issue introduced in v6.3, so it comes last and is needed
>> only in v6.3+ trees.
>>
> Unless I missed something, patch #4 is independent of the rest, so
> should not be squashed here as it will go via separate tree.
It depends on the changes from the third patch (won't apply without them).
I can rework it to be independent from it, but then there will be merge
conflict with the third patch, as they both touches almost same 2 lines.
IMHO it is much easier to apply all this together.

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

