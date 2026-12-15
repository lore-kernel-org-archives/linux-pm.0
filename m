Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296360;
	b=LPAJ+ciayC98aKyQCBLCiE3mWQdqI+hkBzg+4cIr3j29NeTRN3bpbJws0jUSr4y6Z3Pn
	 VS7oosjIoLUFJVEFVPer0bdYwOVSf+AaDQIWOaME2sIcfTzm5scZKngzmJMVPMA0Yttfl
	 QSRfTl+h9au4DLgU5onaKLzTUofQ/17Sp+yr9rLsoOW7rqcIlOjWX7skhMZEzu4qqTakW
	 mHWJaV3DteMEBIWm+aN8wT28rUFSc4O3nJ5NVpCt+sb/z7UIKD0DChZMwolyWUbof57C3
	 y5bpVnXAx/7CoVQGipXvg9NmpI122qMDSMA57U/GecwFaG9UUzhyZ7sLG23i0/DmMPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296360;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ERw86aXqiOoyBR+xvV8+/qD5C2fWWmaq1H62M/87Us4=;
	b=VGYRX9hTf0kW/lXDYLQT/MT2hMd6OWYgAZbqhMdgavLw/h5GNFiMPD9RSqTt+kDJy/uy
	 A3VvAEtWmn0mzaOnCGeGrW0DM8KEZ5fEn9NNI5eFF86rrHiJZaJNRxSyeJwGARx1u6t/e
	 CDx2H5Z59cGO1daJzjnGegEFYaePoAmeRrbNUufH8JrLl0GQK3zumTlN86VpdGcQVXjt4
	 xyBdseFomce+tRCAcfWjedDc/HA+67ecES/A5M2ng9lTififn7MQrbhjEuKmNOdGEl3fd
	 rNHE6vZXdv/1OzaZ+DOwiTFJYhztdJQo5saT6JtaJjs0xBbEiu0r83+1n2ipaxigm1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kAHvoJNg;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 179F6606A31F;
	Tue, 15 Dec 2026 00:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 179F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kAHvoJNg
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=ERw86aXqiOoyBR+xvV8+/qD5C2fWWmaq1H62M/87Us4=;
	b=kAHvoJNgo2MEjQtlPSmHErW8OnoAoKdr4306MTXoBKme+EWztSp0FL3/U8uUWlKbwwC3ZUPSW
	8MGM8w49GRZRxj/zFClN7mZmh2qH0wkSXbHJek6thYKcZyiE2HSZcdOyp9KimyFHj7uHiiQcpd5
	mZmJnNDXCq4Y+x5NTp3AX/Q=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jpJYY0R1kz12LgK;
	Tue, 15 Dec 2026 08:57:37 +0800 (CST)
Received: from kwepemr200004.china.huawei.com (unknown [7.202.195.241])
	by mail.maildlp.com (Postfix) with ESMTPS id 58D474057D;
	Tue, 15 Dec 2026 08:59:15 +0800 (CST)
Received: from [10.67.121.62] (10.67.121.62) by kwepemr200004.china.huawei.com
 (7.202.195.241) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 08:59:14 +0800
Message-ID: <80267d5a-7229-438a-922a-532fee78625c@huawei.com>
Date: Tue, 15 Dec 2026 08:59:13 +0800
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
To: Christian Loehle <christian.loehle@arm.com>, <rafael@kernel.org>,
	<lenb@kernel.org>
CC: <linux-acpi@vger.kernel.org>, <linux-pm@vger.kernel.org>,
	<linuxarm@huawei.com>, <zhanjie9@hisilicon.com>, <prime.zeng@hisilicon.com>,
	<wanghuiqiang@huawei.com>, <xuwei5@huawei.com>, <zhenglifeng1@huawei.com>,
	<yubowen8@huawei.com>, <wangzhi12@huawei.com>, <mojunjun4@huawei.com>
References: <20261214130401.2124360-1-zhangpengjie2@huawei.com>
 <c334dede-f70f-476b-b7ec-6fdf6398a2ac@arm.com>
From: Pengjie Zhang <zhangpengjie2@huawei.com>
In-Reply-To: <c334dede-f70f-476b-b7ec-6fdf6398a2ac@arm.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemr200004.china.huawei.com (7.202.195.241)

|Hi Christian,|

On 12/14/2026 10:17 PM, Christian Loehle wrote:
> On 12/14/26 13:04, Pengjie Zhang wrote:
>> Commit 32299b29a887 ("ACPI: CPPC: Validate _CPC entry and control
>> semantics") added a range check for Guaranteed Performance when the
>> corresponding register is present.
>>
>> However, on some systems, _CPC provides a non-NULL descriptor for
>> the Guaranteed Performance register, but the register reads as zero.
>> This causes cppc_get_perf_caps() to return -EFAULT and prevents the
>> cppc_cpufreq driver from initializing.
> It would be nice to know which platforms these are then for future
> reference.

|We've seen this across Huawei's Kunpeng server family. On these 
systems, firmware provides a non-NULL SystemMemory descriptor for 
Guaranteed Performance in _CPC but leaves the register uninitialized, so 
it reads as zero. Thanks, Pengjie|

>> Since cppc_get_perf_caps() already reports zero for Guaranteed
>> Performance when the register is absent, treat a zero readback the
>> same way and only validate nonzero values.
>>
>> Fixes: 32299b29a887 ("ACPI: CPPC: Validate _CPC entry and control semantics")
>> Signed-off-by: Pengjie Zhang <zhangpengjie2@huawei.com>
>> ---
>>   drivers/acpi/cppc_acpi.c | 3 +--
>>   1 file changed, 1 insertion(+), 2 deletions(-)
>>
>> diff --git a/drivers/acpi/cppc_acpi.c b/drivers/acpi/cppc_acpi.c
>> index f6b457c21b25..d2395023bbf9 100644
>> --- a/drivers/acpi/cppc_acpi.c
>> +++ b/drivers/acpi/cppc_acpi.c
>> @@ -2963,8 +2963,7 @@ int cppc_get_perf_caps(int cpunum, struct cppc_perf_caps *perf_caps)
>>   	    high > U32_MAX || low > U32_MAX || guaranteed > U32_MAX ||
>>   	    nom > U32_MAX || ref > U32_MAX || min_nonlinear > U32_MAX ||
>>   	    high < min_nonlinear || min_nonlinear < low ||
>> -	    (CPC_SUPPORTED(guaranteed_reg) &&
>> -	     (guaranteed < low || guaranteed > high))) {
>> +	    (guaranteed && (guaranteed < low || guaranteed > high))) {
>>   		ret = -EFAULT;
>>   		goto out_err;
>>   	}
>
> FWIW I guess this is fine.
> Alternative would be to add a quirk never reading these registers on such
> platforms anyway, but I think I prefer tolerating a 0 value.
>
>
