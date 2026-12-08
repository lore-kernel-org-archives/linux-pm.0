Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744210;
	b=QnCkk6MQgZysKDZvQN0ThnE8sHl3+qnzr+C2oS0d6BOgcOp0/w6GDwj6asohGemI4SZe
	 zoFfcWttwiquaDglbFtZh2WP/OUjb2UHweivRCjVlv2q4IAhvjwbXi8yXabv3PVJETz6O
	 +RVUeoJKwp60FsQcgPIgzrQpLQjRM4YYAvbfapWcuZQ/FdP90GLGbF1iBVKa1tk4K08k3
	 5uoy7LUzBN5FXT8D5b56O3FnzyqL4xGd1Bws4JZ4sd5EVjLbVGEJ4hD5UdrTe0/9VVNKJ
	 6+Trx4H6ecbe7MnDWrTdj5TTFDN9fsIr/r+bKqvdrFZM8nRzgEcnuaExuG5U3GX1Thw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744210;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kVta6BrUEH7f7yOwoJROg7f0ldwz5iXX8UXuol/knJQ=;
	b=nSIuR4r5DEUwWi3agKhp/fy7z/Amic/z1CbjihuMF6iK3ByZlbOsJwN6ilC4QZmlCQWg
	 xAPTa5N2dqDDvh1ZvpAy5nyRpzy8fgZu02RwS8lIxasjYaPkyq9npMgOSPr7pfW2PuAyf
	 mO6wqCfc+RA+N0HH44pbSOi1YGJDNOFppfPxmwBe6WWkZkS2TVzAqSIU6fjbSWudqKsjA
	 W5DqGebgI4W5KTAAMnqpNofgIOChv+56lqu5CIUiS1exlwdoTHbYBvRbqtmzImoSlHM7k
	 pdBebB2dZuAT03vPc06zZjweguTZ0ZhzrTykNqKp7Ci/qjqhNd8uz14iBv+pwGTxBFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dAd7tsz6;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E69B1606A31D;
	Tue,  8 Dec 2026 15:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E69B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dAd7tsz6
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 522811476;
	Tue,  8 Dec 2026 07:36:46 -0800 (PST)
Received: from [10.0.130.226] (e127648.arm.com [10.0.130.226])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A28DE3F632;
	Tue,  8 Dec 2026 07:36:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796744209; bh=hKtuRkR85msnssyVIYKVYNQUFL2muNoT5civ5X3gifc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=dAd7tsz6RPHHbgV2iyQKUMGwQZwEXZsyf1zf0iN5Cni5vHjVF65Hli3N1y369Kkqx
	 TDS6SUUJGt7SB5rM02RnlbDhdJjPrrQLMBSoaxPTHqnvGDX5SCubT/z+Uu0Dx9OaCd
	 HCDo59fZs93/+rHw4A9RW+lVMEQTxNAgD/xUrxyk=
Message-ID: <d5dc9289-12fd-4827-8d94-59e97b338f41@arm.com>
Date: Tue, 8 Dec 2026 15:36:44 +0000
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
Subject: Re: [PATCHv3] thermal/drivers/samsung/acpm-tmu: Fix spurious CPU
 throttling
To: Tudor Ambarus <tudor.ambarus@linaro.org>,
 Alexey Klimov <alexey.klimov@linaro.org>
Cc: bzolnier@gmail.com, krzk@kernel.org, rafael@kernel.org,
 daniel.lezcano@kernel.org, lukasz.luba@arm.com,
 linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 linux-pm@vger.kernel.org, =?UTF-8?Q?Andr=C3=A9_Draszik?=
 <andre.draszik@linaro.org>, Peter Griffin <peter.griffin@linaro.org>,
 Juan Yescas <jyescas@google.com>
References: <20261125173959.2198116-1-christian.loehle@arm.com>
 <CANgGJDp02H7-wLv6DoaPMeiy4UvDUC2nvSR=+mngEZ+Z4Hqgog@mail.gmail.com>
 <2162b02c-642a-446c-973e-ca80607da294@arm.com>
 <CANgGJDrnH7R9aTXhH-nj710OjwNcUTfpxE7eWGSP=9a3eoUnug@mail.gmail.com>
 <4adc1712-3608-4fd7-9eba-79b129c67b77@linaro.org>
From: Christian Loehle <christian.loehle@arm.com>
Content-Language: en-US
In-Reply-To: <4adc1712-3608-4fd7-9eba-79b129c67b77@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 11/26/26 14:43, Tudor Ambarus wrote:
> 
> 
> On 11/26/26 1:51 PM, Alexey Klimov wrote:
>> On Thu, 26 Nov 2026 at 10:50, Christian Loehle <christian.loehle@arm.com> wrote:
>>>
>>> On 11/26/26 09:16, Alexey Klimov wrote:
>>>> Hi Christian, Tudor,
>>>>
>>>> On Wed, 25 Nov 2026 at 17:40, Christian Loehle <christian.loehle@arm.com> wrote:
>>>>>
>>>>> acpm_tmu_set_trips() supplies two thresholds, but the ACPM command writes
>>>>> all eight slots, zero-filling the rest. On GS101, slot 7 limits CPU clocks
>>>>> independently of its interrupt mask. Setting it to 0 C limits all three
>>>>> clusters to about 200 MHz while cpufreq reports the requested frequencies.
>>>>> This was found through trial and error while tracking EAS regressions.
>>>>
>>>> Cpufreq reports the requested frequencies — are these cached values
>>>> being reported?
>>>> Or is this what the kernel gets via the ACPM call?
>>>
>>> Requested frequencies are reported. The 200MHz I only deduced from PMU counters.
>>
>> Tudor, your thoughts?
>> Is ACPM reporting an incorrect rate or are those cached values?
> 
> Both. I checked with debug prints in cpufreq:
> 
> - scaling_cur_freq returns the cached policy->cur.
> - cpuinfo_cur_freq gets the freq via ACPM call. The value always matched
>   policy->cur
> 
> So ACPM reports the DVFS level it was asked to set, not the throttled
> clock. With the hot trip lowered via sysfs so that the slot 7 throttle
> engages, on the X1 (cpu6):
> 
>       zone     cycles/s (perf)   scaling_cur_freq   cpuinfo_cur_freq
>       68 C     0.85-1.21 GHz     2802000            2802000
> 
> Without throttling, the three agree (e.g. 2.19 GHz measured, 2188000
> reported).
> 
> It would be good to specify in the commit message that the governors
> don't see the throttle. Something like:
> 
> Program slot 7 from the lowest hot trip. Above that temperature the
> firmware throttles the CPU clusters on its own, without cpufreq or the
> thermal governors noticing, so the hot trip must stay above the range
> where the governors regulate. This matches the downstream setup.
> 

Do you want me to amend this? Or is fine as-is?
FWIW the commit already reads:
"Setting it to 0 C limits all three clusters to about 200 MHz while cpufreq
reports the requested frequencies.

