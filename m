Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897197;
	b=GzJWuQQPxePEL2oCXBk5uoJ2DmRJo4Tc1b94hA76iMEbDuHc36+iQwcK0Kq+iSCHZlaV
	 NhnDV3mUroQo4C2zGe1T2aRajl3jQtVatGEb9RlBmuiRE4kpPL2Cv9dXU8lXjbw4GMUOV
	 UlAOgYyUl7of8rx73QlMzRW7zpnZuwSv6yFaWpBAjBk+a+WPlFTaiCv014yaRzOytNHpp
	 cGtfQ/FPVDOw5DnZ3RoKIeGkEfFcVtK6utLNdZS7QWyQ5vcDXthEsM/LGehaUVWU7l3wV
	 pqUy7vg8bxB8XEAubVM5nycCI1Ll5fL8xDWSr5KCVgZJ5rc2NhVDlmzCOL0rFY1RYSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897197;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pMKfi1EXWbMo+p8zgmDvi7IGF9o07Ede5r0P7x3mPg8=;
	b=z8Xw65C56m28qAz0QjAjiM7sKJI5/pD0nzr8HCUy5RLgJWovhZ/rYj0XmNIoILsV7fKL
	 66Z+g5Y5JcI91ZbRL1DSiRPb79vCPx1HF8/qjbZ0i4mS2trUZJqTz0ZTimAVA/6IIqdke
	 f/8n4hhjnVbhZRWJFbkYsgDOdoAUHzKxvSlyC4bEjoziyEOV3szXM7ZDm6FnMSRZLQhb9
	 n087VgsvsOGHgJb9CbXhEUuNXvHX5XSPjbn0n8XsVPJSpVk8bKQdhSjcJERruC6akQGVT
	 YRd/kMnZ+gk5NqtlrGkoGhmBcQSBga4BTh9JNKGtg4R+wA5EMznAu0QzjZhW8V2hNcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TMfEgR+f;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C54D9606A6AA;
	Thu, 10 Dec 2026 10:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C54D9606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TMfEgR+f
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5DA361476;
	Thu, 10 Dec 2026 02:06:32 -0800 (PST)
Received: from [10.57.18.105] (unknown [10.57.18.105])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D83B53F632;
	Thu, 10 Dec 2026 02:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796897195; bh=pMKfi1EXWbMo+p8zgmDvi7IGF9o07Ede5r0P7x3mPg8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=TMfEgR+fbVuexu1zLsdEyH/eAnwvHcvs8Qk1Ihpj2lnZ0QD6f5I0mx1R2szaQcKP5
	 gI89yEk48860LjUHkp2WhXVisMGNdyUqwCWkuM9bkpznYsOoQp9m7XLak03WuclRiK
	 /SxVJKLmfuCVoT9/MsOzBSwCCIx3iT8QRXALrjIU=
Message-ID: <90d4d1f1-ec42-42a6-99f8-9ad6d42a9e2a@arm.com>
Date: Thu, 10 Dec 2026 10:07:07 +0000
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
 <1aeb3696-49cf-4ad4-b94c-c3cb9cd57576@arm.com>
 <c6dd0b4d-555b-4ef5-8ebc-9f4ed5df4cce@samsung.com>
Content-Language: en-US
From: Lukasz Luba <lukasz.luba@arm.com>
In-Reply-To: <c6dd0b4d-555b-4ef5-8ebc-9f4ed5df4cce@samsung.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/10/26 09:55, Marek Szyprowski wrote:
> On 10.12.2026 10:11, Lukasz Luba wrote:
>> On 12/9/26 11:52, Marek Szyprowski wrote:
>>> I had some spare LLM tokens to burn, so I decided to investigate the
>>> long-standing issues in the legacy Exynos CPU-idle code. This patchset
>>> is a result of that. Most issues were related to the Exynos AFTR (ARM
>>> Off, Top Running) handling. They lead to random memory corruption,
>>> crashes and RCU warnings on Exynos3250, Exynos4210, Exynos4212/4412 and
>>> Exynos5250 based boards. They show up mainly in CPU-idle stress tests,
>>> in CPU hotplug tests and after a system suspend/resume cycle.

[snip]

>>
>> Would that also fix my Exynos5422 devboard or that SoC is not affected?
>> I would give it a try in such case.
> Exynos5422 (with big-LITTLE cores) uses different code paths and is not
> affected by any change in exynos-cpuidle, which is used on legacy SoCs
> with uniform cores.

Cool, thanks for the info.
