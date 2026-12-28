Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463884;
	b=EmF2kej6OoLUR4sPTSYBjfF99qAfCLO7te2OHSlZEQf41Y1DH2l3JYfCDy0iwVmjdU7k
	 2GWUFm5oejqzkVC0USi1ZxC6ydSP+fR154+nOwzPbVk1q1whowBUk1HwUnW61kH9iVjcr
	 xvG2HtgJCnWJbyHkyQrpfJh3s0LzFLnSDANcMTCEVif5dc30isWYT58rm2r91PLDSIV42
	 zZ9XlLYU2eMXBTYZluIRxFHUDZt9e+d5l0eUnaE267qSo/MC3eF3sBgearFcWQkUfd//7
	 zbs57uxHv+FcoRCxIbSEI9KgajmZ6LROadKmhuuZvUk9mz4luBxwmxXwmW6e2Uqt5VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463884;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JFhUPWXI6aLFr2sBZLcix+bBTFcqwsQdSk1i1PgSelI=;
	b=0zu1XvBL/dRBBFCjS5Z7bMtApTK307Q2tGP+fMsXzO+ATgZGg3mj0VGgT8UDslEljRKd
	 8BCDvXdJUf0hSS+Ahiisyby61wNqmOrbkT9JzlQQmdkNEIdZhtGPSGPfy7wmbjZhNVmOD
	 FLKqBHYNgyt7I+hKE8puQxEMg/HUPd0QC6TIwGiK/VlsByBzD8chPmIV2gUvOXy4yeFjv
	 ci3+eXrO4Jwo+5YZyGPWGeeCqwAFodJr8VMyEh84fRS9Lw40xxk+puOAHzT2WlFDgK3iS
	 zxRO3fh9lj1+navq0ttRchkMv6k61LcuE3sSUWx+UxhQakmS17UK+VQD59hS7b+C3eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lP1gc3CT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aIMhekZr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC44C606A31F
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 13:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC44C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lP1gc3CT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aIMhekZr
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBph3b910053
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 13:18:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JFhUPWXI6aLFr2sBZLcix+bBTFcqwsQdSk1i1PgSelI=; b=lP1gc3CT/aoA266V
	wX3Cx7bjPgUiii1gBYfGy0Ovv/ApvljDEUWL9YNuUuuJckU/ktMccRhxNKA/6i3L
	+Zt5U76tbkKEMQzYwlrVlRe5j1yrrJMFytxHVqZ1qHSkuSZkvTZIMynAhJM0IpE6
	tICJPWXZpag5swOs7ii31jny7Bp4RqlzLe455wtNzfLrMPNf6ItHqKZWuk0+y74T
	yEUge1Z1ClKsdryZeRoXuwKWTRvztq+Up31VsbG7/dfV5k+Y1haWbUm8/2Qto0Gd
	lhluPh+jyolHz1xkoYUZ1JUDaJ+iG328JatCd/DZno3t6BAM0mY8BVlSKUfPvynI
	93DJNw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns5a4d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 13:18:02 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2b36c3b16so1009159b3a.1
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 05:18:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798463882; x=1799068682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JFhUPWXI6aLFr2sBZLcix+bBTFcqwsQdSk1i1PgSelI=;
        b=aIMhekZrzGURNLgnqOPjJMmRHKa01EVZcpOMMUITZmpH7kCoYBhxVvph8uS7RDTE+E
         yPXGKKcUW72Ghb97XghheStky6WlWZ8C/tC2/CtNZmoUuPtsoeTpgI2tim31bZgoYfue
         Pynan1yqctXERsNPxPUO2Kvind87FhqYaxJGT0fKvFjPhgaBPDLwK3HDySBu6Yp+gFqV
         ZTUsHrCKf+XHGKhPuHw/vj001yZhGuKin4qamk1eT18/fjzKAOIGGahTUENKYepzuY/O
         lrGGAIIBsjuX59vexhSp224jvAOfYVuT26QbRH6pr/MVGxh0/8DUp+043EMxCbVUHqt7
         khRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463882; x=1799068682;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFhUPWXI6aLFr2sBZLcix+bBTFcqwsQdSk1i1PgSelI=;
        b=Wlz2yTWi2eRX+1L+DR0hB/HIhoA4y5rFO+3G+cV511u/fxiJLHE7a2CqUh04rayUdM
         gDZBqDvUMocv5xhCSdHGB/9sftnRKrsUjnZf0g1NAykEZUBno/17oD3ZoziMKpleO1GU
         P58DaDFhvE7VtQKN1I2/A9P0fthcQ/e/ieHygT+fB/3VLTOJW93d8cOnA4BFRMEydGU5
         n4Snlj7sEdTmYwiNnpgWgwFXyQI7sQrctk7ldhB2FmcfS38hjwN5ebk4iH5KJyT8Tkmm
         MqezP1hc3f8tVHJLHa9jW9nbi+98V0g0IfMVyqkjXzRtovUaKOdri9qVeEd9DgnLmiyp
         4SMA==
X-Forwarded-Encrypted: i=1; AL+hErHdPIMWYzP+nmf+QzM0uQftJpXMbS6rkov/9kvjQaA0SRN5jHaBBor1vy0bypXIF6see6tCUh05mw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4zYgqW8HU4ue24OaCN8Vp85PXpP+wqXuI4SlT781F4AkEzKGw
	nhku9pjKqAnDd26df59KEhH6dspmMGQFjw364YRdOoKoGzznMpOz5oCC5vXFV+c43UUJhVH+ibc
	/GoWSMfzg5POFEp4bySAGAX1euscPUmwfutzk4mZzdLYiVcG8pZ2J34Wcn8d6Bg==
X-Gm-Gg: AZFdTZeVDAYZj7HktLN5X64CycaQKwv/YrteK0I/oQC/Il6FHNUh7yQ2Vznsi29VCRS
	AN0I3Z1WmTeliiEtCfoNjv+VXZFfQcG2P2iSNSxgGzV+jUEK3cPXQoloVsEkmtZbV/J2LCEVpc3
	OUDemJeTrDTYxPZwZbZuELbp2H/Lewi5cQleJ9iL9Ebh03XXSX+I6uerQH6IMqnm/GL4ngZPnWZ
	wQ39+zBWJAklxvo6E2fwzkf9Rny6aMCOX4nTQ5GApZJ0QmFQVWOG0fM1u/NXEeXfM5wEbByb0Zy
	REgSwDc3h+cVTc3RDKzqQhTz+V0kTPvBzIF1AnrDe8AKE7cToMXftBnb7GqKSqsGuEgk+/dquO5
	yA56lEEaHqOR1jUCR8ircdjr7NemelNeYaDbu4URWvkPkKqPAbmiRRsXGPRc+JjHC0E87l98xXC
	UMZHQwvKC5HjOizHnlzgNNavAhLQwGC/REqGRhYEoq6Nnlj9+5ozy1
X-Received: by 2002:a05:6a00:331a:b0:8f2:2852:75e5 with SMTP id d2e1a72fcca58-8f274b9dbf9mr13195891b3a.6.1798463881702;
        Mon, 28 Dec 2026 05:18:01 -0800 (PST)
X-Received: by 2002:a05:6a00:331a:b0:8f2:2852:75e5 with SMTP id d2e1a72fcca58-8f274b9dbf9mr13195874b3a.6.1798463881167;
        Mon, 28 Dec 2026 05:18:01 -0800 (PST)
Received: from [10.133.33.27] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm20220041b3a.30.2026.12.28.05.17.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 05:18:00 -0800 (PST)
Message-ID: <528a8272-27a2-4af7-8b26-1f64a8127728@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 21:17:54 +0800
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
Subject: Re: [PATCH 01/14] cpufreq: qcom-cpufreq-hw: clear hw pressure when
 throttling ends
To: dmitry.baryshkov@oss.qualcomm.com,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Vivek Aknurwar
 <vivek.aknurwar@oss.qualcomm.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-1-5ac11efbcc23@oss.qualcomm.com>
 <3c8fa6b5-b92a-4cf7-8b99-2dd12c6dd77e@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <3c8fa6b5-b92a-4cf7-8b99-2dd12c6dd77e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1MSBTYWx0ZWRfX4Bt+pi2Nd5Xm
 UzFh4QzoZ9UPmSnAstAxwdmMh0YIAaZk4InRTzsww6NAKJpO/yY8XZZDWiFheNSu8vsp31kUyf2
 DJv2KhaTscJaglfNjVxVsSir2RCgVY8=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b32618a cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=_KkHUdeVJZvP9sD4_NYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: bMSL4AJfkFrVkxubq-OSnfnt8lw6EuIP
X-Proofpoint-ORIG-GUID: bMSL4AJfkFrVkxubq-OSnfnt8lw6EuIP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1MSBTYWx0ZWRfXxiav4eJEnq3b
 4ZCyIG/eT1bx/ev7BAuOzemM2N7MINqApieMhO1fy/efNVqfIXzXQai4VdmuRLkemqfwnUEPI+R
 pLtFKBUYfbwUJHpdTsS8KKrq7UA8A2ceQFqkKyAZP1+k1qoKJG6oFMfQq2Buzo8yPaMrm2soJpZ
 ozywdrk1NIBmjd80KXk3pgHU+wg2G1R0yPgDxFquZIljwjkP9KJia4N51hZ3OnXqXsmGUb0JgOP
 JLC0WG6zMLRWWne51WN68lgdQGV2PT2LT/H6K3LOU5s95DY3B04ht2lzLpRNcwmaJjfRPHDKgp4
 vRWhB3XKi4YRwLmLLU6jcQlqDhqdesupmvis90E2w35+t8qJkCLrFbLGym7uTqOWNBEAFxRoSG6
 DQz16cuVlfp1n7pAYzy4tsox4sEonwwdCpMM1/YOFyffNRoqSWgtqX54nfEPVS4Z/V9xuWgZDqZ
 0ctyHlyUENSDdOP0q/w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280051

On 12/23/2026 9:19 PM, Zhongqiu Han wrote:
> Hi Dmitry,
> 
> On 12/23/2026 8:18 AM, Dmitry Baryshkov via B4 Relay wrote:
>> From: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
>>
>> The LMh polling loop updates the HW pressure with the throttled frequency
>> before deciding whether throttling is over. On the last iteration the
>> throttled frequency is only known to be at least the requested one, which
>> may still be below the maximum, so the loop exits leaving stale, non-zero
>> pressure behind until the next throttling event.
>>
>> Report the maximum frequency once polling stops, clearing the pressure,
>> and update it after that decision.
>>
>> Fixes: 275157b367f4 ("cpufreq: qcom-cpufreq-hw: Add dcvs interrupt 
>> support")
>> Signed-off-by: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
>> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>> ---
>>   drivers/cpufreq/qcom-cpufreq-hw.c | 12 +++++++-----
>>   1 file changed, 7 insertions(+), 5 deletions(-)
>>
>> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom- 
>> cpufreq-hw.c
>> index 2f731ec31774..8c9e5017278d 100644
>> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
>> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
>> @@ -353,9 +353,6 @@ static void qcom_lmh_dcvs_notify(struct 
>> qcom_cpufreq_data *data)
>>       throttled_freq = freq_hz / HZ_PER_KHZ;
>> -    /* Update HW pressure (the boost frequencies are accepted) */
>> -    arch_update_hw_pressure(policy->related_cpus, throttled_freq);
>> -
>>       /*
>>        * In the unlikely case policy is unregistered do not enable
>>        * polling or h/w interrupt
>> @@ -368,11 +365,16 @@ static void qcom_lmh_dcvs_notify(struct 
>> qcom_cpufreq_data *data)
>>        * If h/w throttled frequency is higher than what cpufreq has 
>> requested
>>        * for, then stop polling and switch back to interrupt mechanism.
>>        */
>> -    if (throttled_freq >= 
>> qcom_cpufreq_get_freq(cpufreq_cpu_get_raw(cpu)))
>> +    if (throttled_freq >= 
>> qcom_cpufreq_get_freq(cpufreq_cpu_get_raw(cpu))) {
>> +        throttled_freq = policy->cpuinfo.max_freq;
>>           enable_irq(data->throttle_irq);
> 
> It seems that this makes the exit branch report zero pressure, but the
> exit condition it relies on is pre-existing and broken when the first
> CPU of related_cpus is offline (cpufreq_cpu_get_raw() returns NULL ->
> requested freq reads as 0 -> always "lifted"). Before this patch that
> case still reported the real throttled value once; after it, pressure is
> always 0 while throttled. Would it make sense to use
> qcom_cpufreq_get_freq(policy) here (or address this in a preceding
> patch) so that the new behaviour does not depend on it?

Besides, on OSM 0x704 is the LMh limit itself (see patch 2), so
limit >= request doesn't mean the cap is gone. For example, with the
cap at 2 GHz and the request at 300 MHz, the pressure gets cleared
while the cap is still active.

Should OSM keep polling until 0x704 reads the max frequency again?


> 
>> -    else
>> +    } else {
>>           mod_delayed_work(system_highpri_wq, &data->throttle_work,
>>                    msecs_to_jiffies(10));
>> +    }
>> +
>> +    /* Update HW pressure (the boost frequencies are accepted) */
>> +    arch_update_hw_pressure(policy->related_cpus, throttled_freq);
>>   out:
>>       mutex_unlock(&data->throttle_lock);
>>
> 
> 


-- 
Thx and BRs,
Zhongqiu Han
