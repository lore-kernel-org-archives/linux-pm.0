Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253324;
	b=mwodSJbPmL/xzqQB8tnvItQA9COA4FlYMLW0dbvo7rGLptjOaB5EAlq/3dXoepBo+C+v
	 m5K9BpZbOPCcZc2n6JlaUw/FMMO+5cJEwH+HjnWAqyr0gikxhs0ocCGgojMm7mcENpmlf
	 +HuNaHd3hsCeFZjt6qiZ0Lw/uS2RkcQ2Psku6W5XW3DEgJBn+lw6TgD1EO9GT6Rpx81I9
	 EChfr5RRsFP1QZUhN8P1A63bV2HF5xziGQ5us3YYw7tmxxuOslqXQDcJuO6vpqBzrzBT4
	 9jjIZ3rL/VoU+8XTrZ7U4YhPbVH2wVDQvTImq0R14PigdIaFuXlcAaja4un7pqt7Bew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253324;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=u/1lSZM5eAhK0VSqt8bexWz7hJuk76HAJibJ6ZUWNaw=;
	b=g9QxXs5oKUi/8kJth/zElvt2aPW1zj8XVYtu/MWZeYjWWapRjAJvp8VrAtQCNAD3f5Va
	 JYgqv5ofcXK4sXUPIFAf8g4TTNOgN4NPw7S4yv4iFFLBzFh1dgEwRZZZXNuP568BrR8Yj
	 FJoBlpFpRu/RcFHJ7iMhQ/sXBpIepTlGrqVEL0LOhHgct4OYBKjJCxyY77LxA9cjojaNL
	 Awj5IkyS1ERpjdcpICQPSg2397rdpfvUYvspQVXn1oSL+44IoEwn2zBohLVQsCvIxLKlB
	 qTx4eFdrw170pF48bu/DIcruhM9KtWmxZfJJm9RtHZ5h8FG9WJOH687V3w6aD/KdjEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cBFMs1Om;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SE/fq1Rk";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9510606A336
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 13:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9510606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cBFMs1Om;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SE/fq1Rk
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHSa23307806
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 13:02:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u/1lSZM5eAhK0VSqt8bexWz7hJuk76HAJibJ6ZUWNaw=; b=cBFMs1Om/eyhyXYs
	ZmsAWotPEUT9ARxjmAn4Wp0Q4R9AKrDm7VpkeRRHEwxNAaFTRB2Ex2sr/4XUQhcL
	L9/OdAL4jU6rd1XebcAnnEgmTCbRkAexI8nruqLZZ1mnpgeJ7ZU+/hCJaP1QxHIe
	JfWwkUhKxnawJV0GqdYwzoVHqqQx8wJYJrLAoIKj77DiO2/NHgTrItGCTMBzwF4P
	xFw++RCCrNF0/nFmrX7kOR7VFIsLOpyh75jlPjDYKjJs5APEa7m4Iw3eAbIhBvot
	jZbNrgcLOVXHl6NGcTtmw5vEA1OEhNBYxAFV4mf8TNUx0IQJ3AdTqUsUzSsQSst5
	7q4nYw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98vua-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 13:02:03 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdd97f89731so1568030a12.1
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 05:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253322; x=1797858122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u/1lSZM5eAhK0VSqt8bexWz7hJuk76HAJibJ6ZUWNaw=;
        b=SE/fq1Rk31rXjYicCtj9ZEwtiCDYlCgTb9JBdD0nvO3qwb9rveX97z/w4hy6L0AWYt
         xWfhS/cfVUYU7emLi5g4mdzN0/OoGzwUDF5JZe453zXxEWOqVhMd2YFKSWwM4fbyxos1
         sM7vnAuHqplKgqQx773dNKg4eJh8fbHT5bZNIAqnlA06U5lNpPVzXz3Jk/4Hgb+LCZ/X
         U3ZQtAQPBqY/Lh2DsDSO92C4oWXVGnhpTy/CLzT1JdSEhuITW8Jeei93S2sAUtBimM9f
         TnE5YaYx+LdMGvapJnOtUc4JpdDCxzg/ItKnE2iUs7Vga1TYtsfyixoyvOGHI0QTD0PF
         4G1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253322; x=1797858122;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u/1lSZM5eAhK0VSqt8bexWz7hJuk76HAJibJ6ZUWNaw=;
        b=NVWxu8dsI8T52238nniNkdawd5z5QoM5EGP6UhDSF/fDsCoTbI6ISUKuSh/MzAbPSD
         9t0gO19elzam5a6WSKv8qjV92KIyeY31KB4V0PeY7sZGFhVOoWiNp7japDDXsDKUPBpE
         GpWOdr72xptO6qp1mRJVBQYqT1EzFUUY750JBDvVOhQvuzEUgKWjMKNej7UawCazvPs0
         mJjPmhvIXssQCLFYJAyXoq5qFVPuXFMRPz+KQykPFN5AqXYJgbiQfRDmraszNPm2Zmgv
         qkGNme0YffzalI/c6shTuzHsahdd8ywlLNBXaHhjmVq0YSGAePwajvhuNc4fR0+YWFb3
         sANQ==
X-Gm-Message-State: AB4q+uHuvIONixsrB7X+guKY0A3vlYjS7FSGYQyZMwDkLsyArUFhGB4S
	tF578dshsKWYsYeOX3Bpgu/N3FGUkRzFeLuncNXdcXWk2lOQURZWnHCHnKJ4WFE4a6Npy8cR8VK
	NxmvCWG5y4tyTUZRA5IaaIcEN5agn4U6SgRjoc0bnL8cUdGLeSDVP4Tu5Rpl9/w==
X-Gm-Gg: AZFdTZdLPpou6aQDtiydXr61riKTad/W3qXlmBqLX/34Y9ekfJ1nHO73moheYLdj13V
	m4x+hdThkTCLYzWjT03Kzm8vNgkLppIXWpcMiDzz/Sg1Y/MfiXKWtDzwDwahJoCzr/6tRwCGS6U
	29CvE89jNkobVpBz/n4DJSnuBPrb1V6VOlAHdYlFpmZ6fHUXQBBoXSglxxBVuSfUmLut04WzioL
	Vnv+ueb1Vv8/Nc4w1zBtpLU8dWZaWO7FUIPkNPxrxDjVdbaBd2AlpLH8Jqqq16qriBp6VyZ2JBN
	J9eKxKfo3hRocXrO3S39fepgqI0yIvEBtRYbYcLAURZyKZITguXvlSbZMKl9usL5Rn8xBz0C2CH
	D1NUsq69hSiK5gLkL05vz/xDJvi4kUVziI6YLT+ozFQsUyrXXIkN9AqFqPYRf8wKPLNi7gvffoF
	Sd1P39ToAvcYVz7Xv+IFWdBsOrBRuYa14=
X-Received: by 2002:a17:90b:4c8f:b0:3b5:2790:e0ee with SMTP id 98e67ed59e1d1-3b8dd499788mr4314788a91.51.1797253322327;
        Mon, 14 Dec 2026 05:02:02 -0800 (PST)
X-Received: by 2002:a17:90b:4c8f:b0:3b5:2790:e0ee with SMTP id 98e67ed59e1d1-3b8dd499788mr4314718a91.51.1797253321642;
        Mon, 14 Dec 2026 05:02:01 -0800 (PST)
Received: from [10.133.33.45] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbf116bsm3798865a12.23.2026.12.14.05.01.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:02:01 -0800 (PST)
Message-ID: <3c628151-b794-4077-9ff5-20f9f121b611@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 21:01:56 +0800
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
Subject: Re: [PATCH v2 1/3] opp: Use the first clock for multi-clock frequency
 lookup
To: Chuan Liu <chuan.liu@amlogic.com>, Viresh Kumar <vireshk@kernel.org>,
        Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261210-opp_core-v2-0-ee08f482ac24@amlogic.com>
 <20261210-opp_core-v2-1-ee08f482ac24@amlogic.com>
 <def3cb80-7bfc-4011-96ac-ea1bf2239582@oss.qualcomm.com>
 <f6b8951e-3629-4a5a-9141-91b2a7a67c3c@amlogic.com>
 <dabaa604-5375-43a5-add4-3f66c2d5b6ee@oss.qualcomm.com>
 <c80baa1b-362d-4617-8a23-1e39204c7430@amlogic.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <c80baa1b-362d-4617-8a23-1e39204c7430@amlogic.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fe8cb cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=_EeEMxcBAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BY5PBP3jAAAA:8
 a=g6vCjoi3sCm5fcvPCnkA:9 a=PRpDppDLrCsA:10 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22 a=gQW0MTutLl7eKD3OLfcZ:22
X-Proofpoint-GUID: A0LEYIBF3PdsrXH6U7EjmWd_SkgLktZC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX8z8AYQ3EwGxV
 eI1SL5Yy4Rc/sknInScT04EwBv2UEo/A3DOkp6kKBbSjRrgRekjOUpg7GGeQc9nSdoU2FhsOlJb
 oNqNV8F2AJ2bLGSir1zz/3jY3lqt7ZIKlpSxgnPtjKbtU2erlj/NVHyVKpcZQAjWcd1jpnyYukh
 D/Bnc0+wQwCeLvYXpxtpZq6tgY9Gu30MGx1Am2VEIwgvBc2yiMSRrznvFEJ+lR49OceQWorjcNL
 jxQdcaiVkRfCuQrBNHNyXYthFGa75RfE8zy2i/T7eo2Wq9cxo3T3ttbCf2HmVN0ZgKHBMt5VDG8
 N0Gy5//C09t65gSFdMDbRUdzfWxN0r1Nvm8J4jItHlhlZnwsPB4Fu3tKt/JVB2z5O9dckyIA5jQ
 kBqn1h/ILWIkduL2Lf1tkeJ/ZzRn7dUbpM+6RNywpeT/qqbVGjzdJsvJBFCxOumW6nMImOqyZn0
 bPkyS68/dD0mdimttvg==
X-Proofpoint-ORIG-GUID: A0LEYIBF3PdsrXH6U7EjmWd_SkgLktZC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX6nA2H/RYVkyh
 R8UtfNfi8ufLi6zLSlOpBQpXAoY7bsuMOA7+Hoayy28z2EB0OnsvuTTZxIPkU6b407ZS4Ms7nJj
 sceTwpdyAPxkEnSw1p37NhlNu8tHAjo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On 12/11/2026 5:16 PM, Chuan Liu wrote:
> Hi Zhongqiu,
> 
> On 12/11/2026 4:48 PM, Zhongqiu Han wrote:
>> [ EXTERNAL EMAIL ]
>>
>> On 12/11/2026 4:27 PM, Chuan Liu wrote:
>>> Hi Zhongqiu,
>>>
>>> On 12/11/2026 3:34 PM, Zhongqiu Han wrote:
>>>> [你通常不会收到来自 zhongqiu.han@oss.qualcomm.com 的电子邮件。请访问
>>>> https://aka.ms/LearnAboutSenderIdentification，以了解这一点为什么很 
>>>> 重要]
>>>>
>>>> [ EXTERNAL EMAIL ]
>>>>
>>>> Hi Chuan,
>>>>
>>>> On 12/10/2026 11:00 PM, Chuan Liu via B4 Relay wrote:
>>>>> From: Chuan Liu <chuan.liu@amlogic.com>
>>>>>
>>>>> The OPP core supports configuring multiple clocks through the
>>>>> config_clks callback. However, frequency-based OPP lookup and
>>>>> initial current OPP detection still assume a single clock in
>>>>> some paths.
>>>>>
>>>>> For multi-clock OPP tables, use the first clock as the primary
>>>>> clock for frequency-based OPP lookup. Keep the single-clock-specific
>>>>> helpers unchanged, and use indexed lookup for initial current OPP
>>>>> detection.
>>>>>
>>>>> Also allow dev_pm_opp_find_freq_ceil() to use clock index 0.
>>>>> This is needed by users such as CPUFreq table initialization
>>>>> and Energy Model registration, which use this API without an
>>>>> explicit clock index.
>>>>>
>>>>> The primary clock is used only to identify the target OPP.
>>>>> The OPP configuration callback remains responsible for applying
>>>>> all clocks associated with the selected OPP.
>>>>>
>>>>> Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
>>>>> ---
>>>>>   drivers/opp/core.c | 18 +++++++++++++++---
>>>>>   drivers/opp/opp.h  |  3 ++-
>>>>>   2 files changed, 17 insertions(+), 4 deletions(-)
>>>>>
>>>>> diff --git a/drivers/opp/core.c b/drivers/opp/core.c
>>>>> index 4ccce7b6afcb..69a872522da4 100644
>>>>> --- a/drivers/opp/core.c
>>>>> +++ b/drivers/opp/core.c
>>>>> @@ -769,13 +769,22 @@ static noinline struct dev_pm_opp
>>>>> *_find_freq_ceil(struct opp_table *opp_table,
>>>>>                                       assert_single_clk);
>>>>>   }
>>>>>
>>>>> +static noinline struct dev_pm_opp *
>>>>> +_find_freq_ceil_indexed(struct opp_table *opp_table, unsigned long
>>>>> *freq,
>>>>> +                     u32 index)
>>>>> +{
>>>>> +     return _opp_table_find_key_ceil(opp_table, freq, index, true,
>>>>> _read_freq,
>>>>> +                                     assert_clk_index);
>>>>> +}
>>>>> +
>>>>>   /**
>>>>>    * dev_pm_opp_find_freq_ceil() - Search for an rounded ceil freq
>>>>>    * @dev:    device for which we do this operation
>>>>>    * @freq:   Start frequency
>>>>>    *
>>>>>    * Search for the matching ceil *available* OPP from a starting freq
>>>>> - * for a device.
>>>>> + * for a device. For multi-clock OPP tables, the primary clock is 
>>>>> used
>>>>> + * for frequency-based lookup.
>>>>>    *
>>>>>    * Return: matching *opp and refreshes *freq accordingly, else 
>>>>> returns
>>>>>    * ERR_PTR in case of error and should be handled using IS_ERR.
>>>>> Error return
>>>>> @@ -790,7 +799,7 @@ static noinline struct dev_pm_opp
>>>>> *_find_freq_ceil(struct opp_table *opp_table,
>>>>>   struct dev_pm_opp *dev_pm_opp_find_freq_ceil(struct device *dev,
>>>>>                                            unsigned long *freq)
>>>>>   {
>>>>> -     return _find_key_ceil(dev, freq, 0, true, _read_freq,
>>>>> assert_single_clk);
>>>>> +     return _find_key_ceil(dev, freq, 0, true, _read_freq,
>>>>> assert_clk_index);
>>>>
>>>> With only this patch applied, a platform that sets up a multi-clock CPU
>>>> table via dev_pm_opp_set_config() now gets past cpufreq-dt probe, but
>>>> set_target() still calls dev_pm_opp_set_rate(), which passes ERR_PTR(
>>>> ENODEV) to clk_round_rate() and then oops, until patch 3/3 switches
>>>> set_target() to dev_pm_opp_set_opp() for such tables.
>>>
>>> Are you suggesting that replacing assert_single_clk() with
>>> assert_clk_index() could trigger the oops related to clk_round_rate()?
>>
>> Yes, but only if this patch is applied first, alone. Probe would
>> succeed, but the existing set_target() -> dev_pm_opp_set_rate() path
>> would then oops until patch 3/3 is applied, right?
> 
> Not exactly. The oops is not caused by replacing assert_single_clk() 
> with assert_clk_index().
> 
> Even without this patch, calling set_target() -> dev_pm_opp_set_rate() 
> for a multi-clock OPP table would hit the same issue. The root cause is 
> that opp_table->clk is not initialized for multi-clock tables; their 
> clock handles are stored in opp_table->clks instead. However, 
> dev_pm_opp_set_rate() still relies on opp_table->clk and eventually 
> passes the error pointer to clk_round_rate().
> 

Agreed, the root cause is in dev_pm_opp_set_rate(): it passes
opp_table->clk to clk_round_rate() before its own assert_single_clk()
check in _find_freq_ceil().

But without this patch that path can't be reached, because cpufreq-dt
fails cleanly in probe (dev_pm_opp_init_cpufreq_table() ->
dev_pm_opp_find_freq_ceil() -> assert_single_clk()), right?

So how about reordering the series so that this patch comes last,
i.e. the current 2/3 becomes 1/3, 3/3 becomes 2/3, and this patch
becomes 3/3?


>>
>>>
>>> I don't think these two are related. In fact, the oops you mentioned is
>>> one of the issues I am trying to address with this series. When cpufreq-
>>> dt is extended to support multi-clock OPP tables, registering the Energy
>>> Model can hit the existing single-clock restriction in this lookup path.
>>> This change allows the lookup to use clock index 0, which is the primary
>>> clock, and avoids that failure.
>>>
>>> Viresh also reviewed this change earlier and considered the risk
>>> relatively low [1] (PS: If my understanding is correct).

OK, makes sense. Just FYI, floor() and exact() still WARN on multi-clock
tables, while ceil() now works. Not sure if they should be converted
too.

>>>
>>> As mentioned in the cover-letter, I was not particularly keen on
>>> modifying this part of the OPP core either. However, without this
>>> change, cpufreq cannot register the Energy Model for multi-clock OPP
>>> tables. I therefore decided to make this targeted change rather than let
>>> the issue spread into more places in the OPP core.
>>>
>>> [1] https://lore.kernel.org/all/awgLGFpH73_fcnbC@vireshk-B250M-D3H/
>>>
>>>>
>>>> Documentation/process/submitting-patches.rst asks that "the kernel
>>>> builds and runs properly after each patch in the series".
>>>
>>> Thanks for the reminder.
>>>
>>>>
>>>>
>>>>>   }
>>>>>   EXPORT_SYMBOL_GPL(dev_pm_opp_find_freq_ceil);
>>>>>
>>>>> @@ -1242,7 +1251,10 @@ static void _find_current_opp(struct device
>>>>> *dev, struct opp_table *opp_table)
>>>>>       struct dev_pm_opp *opp = ERR_PTR(-ENODEV);
>>>>>       unsigned long freq;
>>>>>
>>>>> -     if (!IS_ERR(opp_table->clk)) {
>>>>> +     if (opp_table->clk_count > 1) {
>>>>> +             freq = clk_get_rate(opp_table->clks[0]);
>>>>> +             opp = _find_freq_ceil_indexed(opp_table, &freq, 0);
>>>>> +     } else if (!IS_ERR(opp_table->clk)) {
>>>>>               freq = clk_get_rate(opp_table->clk);
>>>>>               opp = _find_freq_ceil(opp_table, &freq);
>>>>>       }

Without the _find_current_opp() change, the initial OPP of a
multi-clock table is always taken as the lowest one, so the first
switch down is treated as scaling up and the voltage is lowered
before the clocks. The device then briefly runs at a high frequency
with a low voltage, which may cause random crashes or data
corruption.

Maybe it should be a separate patch.

>>>>> diff --git a/drivers/opp/opp.h b/drivers/opp/opp.h
>>>>> index 9eba63e01a9e..59f6df40e2de 100644
>>>>> --- a/drivers/opp/opp.h
>>>>> +++ b/drivers/opp/opp.h
>>>>> @@ -182,7 +182,8 @@ enum opp_table_access {
>>>>>    * @supported_hw_count: Number of elements in supported_hw array.
>>>>>    * @prop_name: A name to postfix to many DT properties, while
>>>>> parsing them.
>>>>>    * @config_clks: Platform specific config_clks() callback.
>>>>> - * @clks: Device's clock handles, for multiple clocks.
>>>>> + * @clks: Device's clock handles, for multiple clocks. The first
>>>>> clock is
>>>>> + *        used as the primary clock for frequency-based OPP lookup

Nit: maybe explain "primary clock" as "the first clock (index 0)",
since it isn't defined in the OPP core. Also a missing period here.


>>>>>    * @clk: Device's clock handle, for single clock.
>>>>>    * @clk_count: Number of clocks.
>>>>>    * @config_regulators: Platform specific config_regulators() 
>>>>> callback.
>>>>>
>>>>
>>>>
>>>> -- 
>>>> Thx and BRs,
>>>> Zhongqiu Han
>>>
>>
>>
>> -- 
>> Thx and BRs,
>> Zhongqiu Han
> 


-- 
Thx and BRs,
Zhongqiu Han
