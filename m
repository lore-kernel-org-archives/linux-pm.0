Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893869;
	b=aquQXALKtfp4HWwOViP4Q0GvD6Vf/INKaXvdSvJijS8KlOhSWNsDQ6NeJvYKyI2qglio
	 jRNGnfQzS2UU/KQH62nlqW+7TF1pri9vJOFEFWF2eLtXCmkhDEkBnGsqGapSXRgflg8Tn
	 yKMjdz37NS+t2XEc9WwncNl/5e1RdEui9v51CaiLPd+z8OchrPbxeqIr7gW7kN4GqtA4M
	 iOW9D/EIl1+qbs3B4qVJ5sIn3PRsipQIoXnm5zQ5IjslbvuY6S+ts7D/nYSKIXGd8Ulte
	 +YCsL66cnR2CohZnaOFvAnqJlfs440JbSlBsWVO11e8vfsNFOtPsa/oJgqNT+Iq4igA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893869;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=a+JBcNj4U9H8cix9DjfIiElwCPIB0tEPrlRqlDfz9Ag=;
	b=tPaaH9RXJdAcq8lFR6McyaQl59EGCX9X3lnKJZCXmkNPZGgGPucf/ZmmOzgLRwG/EvvD
	 dyk8hRyqpVZ2u52pRj+Udgack+sQmKzE4kasDFqJGHksLqldDidDiI6hqcdJGzOB7InNk
	 KUu34w4w1iRxaGw5ASbaAjn1xmQI082YCMkW9Y/5azh9HeGEr/+HNyK2p2+GSjVWQDLLF
	 76i88NT3rVIAEGtPa31C+mdxnZ9pV8Bmhhy1Oug9lfFzre+DbNo1WHcUU56jvcI7BjgLN
	 sG0p3zHqqdHl0fZVADfomYdOWEaGn8EQ+HWjou0BnNc4+6MCYQLNrFwH9ztu/3t4mlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tQz7honh;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 624A4606A31A;
	Thu, 10 Dec 2026 09:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 624A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tQz7honh
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 073D2143D;
	Thu, 10 Dec 2026 01:11:06 -0800 (PST)
Received: from [10.57.18.105] (unknown [10.57.18.105])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5BBDE3F86F;
	Thu, 10 Dec 2026 01:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796893868; bh=o5pyJ9/dxl7jWcB9J7WK9Nz4MjcchF6ScaZH1BGfQRg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=tQz7honh25mNQ/6Fd7DmIzf+ZiJyRa001b6QecCYUKTpspe7h49u8NUEz5VI4R9Wl
	 q5jgWSRENwjrvhYn5KxPGzzutLu3dwad4beYnVhAa6QgNdOcSN3aSrYMYkueTjA8cn
	 YCj0Dr2jSz+YkyJCELmdXMiDdZzD558691IF4uWo=
Message-ID: <1aeb3696-49cf-4ad4-b94c-c3cb9cd57576@arm.com>
Date: Thu, 10 Dec 2026 09:11:41 +0000
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/4] Fix long-standing issues in legacy exynos-cpuidle
 driver
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, linux-pm@vger.kernel.org,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>,
 Ingo Molnar <mingo@kernel.org>, Frederic Weisbecker <frederic@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 linux-samsung-soc@vger.kernel.org
References: <CGME20261209115316eucas1p17802b5930d58b3d7ed02afba3ba86aef@eucas1p1.samsung.com>
 <20261209115304.2507207-1-m.szyprowski@samsung.com>
Content-Language: en-US
From: Lukasz Luba <lukasz.luba@arm.com>
In-Reply-To: <20261209115304.2507207-1-m.szyprowski@samsung.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Marek,

On 12/9/26 11:52, Marek Szyprowski wrote:
> Hi All,
> 
> I had some spare LLM tokens to burn, so I decided to investigate the
> long-standing issues in the legacy Exynos CPU-idle code. This patchset
> is a result of that. Most issues were related to the Exynos AFTR (ARM
> Off, Top Running) handling. They lead to random memory corruption,
> crashes and RCU warnings on Exynos3250, Exynos4210, Exynos4212/4412 and
> Exynos5250 based boards. They show up mainly in CPU-idle stress tests,
> in CPU hotplug tests and after a system suspend/resume cycle.
> 
> Patch #1 fixes the coupled AFTR mode (Exynos3250 and Exynos4210). The
> CPU1 was powered down while its data cache and SMP coherency were still
> enabled, so dirty cache lines migrated to it were lost.
> 
> Patch #2 restores the ARM_CORE_OPTION registers of the secondary CPUs after
> system suspend on Exynos4210. Without this the coupled AFTR mode stops
> working after resume.
> 
> Patch #3 fixes the non-coupled AFTR mode (Exynos4212, Exynos4412 and
> Exynos5250). Checking num_online_cpus() is not enough to know that the
> other cores are really powered down during CPU hotplug, so the patch checks
> their power state in the PMU before entering AFTR.
> 
> Patch #4 fixes the 'RCU not watching' warnings. These have been triggered
> since cpu_pm_enter()/cpu_pm_exit() stopped handling RCU on their own. The
> patch marks the AFTR states with CPUIDLE_FLAG_RCU_IDLE and calls
> ct_cpuidle_enter()/ct_cpuidle_exit() only around cpu_suspend().
> 
> The patches are ordered to ease backporting to the stable kernels.
> Patches #1-#3 fix issues that go back to v4.4 and don't depend on the
> RCU idle rework, so they apply to all the maintained stable trees. Patch
> #4 fixes an issue introduced in v6.3, so it comes last and is needed
> only in v6.3+ trees.
> 
> Note: these patches have been developed with the help of an LLM-based
> coding assistant under author's supervision. All of them have been
> reviewed and tested on real hardware: Trats (Exynos4210), Trats2
> (Exynos4412), Rinato (Exynos3250) and Snow (Exynos5250).

Would that also fix my Exynos5422 devboard or that SoC is not affected?
I would give it a try in such case.

Regards,
Lukasz


