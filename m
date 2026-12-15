Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327822;
	b=icdu3detuIgkRMn8STGa84xWdajDt74aEbpWkSi3h3UKaWK6OKQCXX9pjsfeIZpC6b1E
	 dhzcogZce3DJ9bLxYoA64YxQ3Zbkfvsz2bKp2XnrSglyd1t2hnkOLAYecKkcaaRveahAS
	 mOdWqdmvfN9HWNuSUec3lrHUEv/XjMvevg1C/CaUHwON2n+MT3hDxf4+76zQ1waYdoILx
	 OvsyBqcEPnA6YPayje0tMn1/GITfWmnlF3u1yf/dUZQgPkUKtvp0Ewobb+oUHKRCrHy9b
	 CeZhv/VA/DXarmmRPi1lOV3n4lZ8xkmK+9l7hpB8vvBSLFTlcnAxRoBtLzkynBw4ieA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327822;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=b4dMT1qrH4rb7QTuJdIJCw0MdqqfrJ0AAluLzanMcqE=;
	b=KIoRmS2oYuysDdo3LLQdlCLbciCAbKBXV/tHB2bBNk6mWu9B9YgzL7iibWWGqWZFHKT0
	 VxIOXfdOJjmmmt7XXHhQ/WtH1V1A0z6HVrnmaXiT3hWAk/D+TRLNF6QWzVwj4oKKW68kZ
	 vbX8DFybBBW1rwQcbscBHF9MpQlBSnnUaylFDR7k0qhpjSrZmLZXyzzTe9hxpDDVM64ih
	 8SxgUWIJG31MaUMUizh3uvAHY9Rd/6VPuztSS+Lh9Te244wd4nE4C02bP8/gnveKKLx5x
	 nOJMWV9NUs38kaCtgdxK2f5PfQ2wiYZ68pCeEnRnycO4ZJiXwpYqwUQqPXNgNl1nm/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="Ru6S/coe";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3FC40606A324;
	Tue, 15 Dec 2026 09:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC40606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ru6S/coe
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A72B3143D;
	Tue, 15 Dec 2026 01:43:38 -0800 (PST)
Received: from [10.57.67.63] (unknown [10.57.67.63])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E4EF43F632;
	Tue, 15 Dec 2026 01:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797327821; bh=65CGjn+M4kxSvpJnMaRU2stnagrMaTugX2pbGL4K3y0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Ru6S/coenMIeNx2r3w3iBlElzR/+TpPreQW4bucN3FP8ucvDFGfkO81e3IiJ9dMLw
	 UkMCQ6a/oYpBxUDMtjGL/E0IBzFpcqHlHr5/HLq+CAyal5/3xPWLi0SgDguHClzHpw
	 VBhIWiiyh+32Adjg+Q5WXthaCKW3bzWQZ8HpBH5o=
Message-ID: <7f4e7774-9b9f-43b1-8060-d6623ec6330f@arm.com>
Date: Tue, 15 Dec 2026 09:43:37 +0000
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
Subject: Re: [PATCH] ACPI: CPPC: Tolerate a zero Guaranteed Performance value
To: Pengjie Zhang <zhangpengjie2@huawei.com>, rafael@kernel.org,
 lenb@kernel.org
Cc: linux-acpi@vger.kernel.org, linux-pm@vger.kernel.org,
 linuxarm@huawei.com, zhanjie9@hisilicon.com, prime.zeng@hisilicon.com,
 wanghuiqiang@huawei.com, xuwei5@huawei.com, zhenglifeng1@huawei.com,
 yubowen8@huawei.com, wangzhi12@huawei.com, mojunjun4@huawei.com
References: <20261214130401.2124360-1-zhangpengjie2@huawei.com>
 <c334dede-f70f-476b-b7ec-6fdf6398a2ac@arm.com>
 <80267d5a-7229-438a-922a-532fee78625c@huawei.com>
From: Christian Loehle <christian.loehle@arm.com>
Content-Language: en-US
In-Reply-To: <80267d5a-7229-438a-922a-532fee78625c@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/15/26 00:59, Pengjie Zhang wrote:
> |Hi Christian,|
> 
> On 12/14/2026 10:17 PM, Christian Loehle wrote:
>> On 12/14/26 13:04, Pengjie Zhang wrote:
>>> Commit 32299b29a887 ("ACPI: CPPC: Validate _CPC entry and control
>>> semantics") added a range check for Guaranteed Performance when the
>>> corresponding register is present.
>>>
>>> However, on some systems, _CPC provides a non-NULL descriptor for
>>> the Guaranteed Performance register, but the register reads as zero.
>>> This causes cppc_get_perf_caps() to return -EFAULT and prevents the
>>> cppc_cpufreq driver from initializing.
>> It would be nice to know which platforms these are then for future
>> reference.
> 
> |We've seen this across Huawei's Kunpeng server family. On these systems, firmware provides a non-NULL SystemMemory descriptor for Guaranteed Performance in _CPC but leaves the register uninitialized, so it reads as zero. Thanks, Pengjie|

Thanks, care to fold something like that into the commit message?

> 
>>> Since cppc_get_perf_caps() already reports zero for Guaranteed
>>> Performance when the register is absent, treat a zero readback the
>>> same way and only validate nonzero values.
>>>
>>> Fixes: 32299b29a887 ("ACPI: CPPC: Validate _CPC entry and control semantics")
>>> Signed-off-by: Pengjie Zhang <zhangpengjie2@huawei.com>
>>> ---
>>>   drivers/acpi/cppc_acpi.c | 3 +--
>>>   1 file changed, 1 insertion(+), 2 deletions(-)
>>>
>>> diff --git a/drivers/acpi/cppc_acpi.c b/drivers/acpi/cppc_acpi.c
>>> index f6b457c21b25..d2395023bbf9 100644
>>> --- a/drivers/acpi/cppc_acpi.c
>>> +++ b/drivers/acpi/cppc_acpi.c
>>> @@ -2963,8 +2963,7 @@ int cppc_get_perf_caps(int cpunum, struct cppc_perf_caps *perf_caps)
>>>           high > U32_MAX || low > U32_MAX || guaranteed > U32_MAX ||
>>>           nom > U32_MAX || ref > U32_MAX || min_nonlinear > U32_MAX ||
>>>           high < min_nonlinear || min_nonlinear < low ||
>>> -        (CPC_SUPPORTED(guaranteed_reg) &&
>>> -         (guaranteed < low || guaranteed > high))) {
>>> +        (guaranteed && (guaranteed < low || guaranteed > high))) {
>>>           ret = -EFAULT;
>>>           goto out_err;
>>>       }
>>
>> FWIW I guess this is fine.
>> Alternative would be to add a quirk never reading these registers on such
>> platforms anyway, but I think I prefer tolerating a 0 value.
>>
>>
> 

