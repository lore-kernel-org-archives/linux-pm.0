Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999318;
	b=QmJQ3l6JWoWN0EM+fYhSyTY2xFkl3feNV1tI+EYTqkJWdr6qzMxzl7HKQj2sJHY3B/3c
	 PoJsuJkjN5F1PHFWZkk/G2xqMArVipCPleYkd7yZRJ5G47iVmNdamP/MwN+TJcC5EZb3T
	 M8m0baADRIydmYwYgQD1fSwfq2JGujRb5OD1l498uokNz1oyyqAds+W052sq9BNf/PHdS
	 6NmDKOXuykuRxg1OtLBtigXDyi9Is6BaDR31x34qLEeiVYc+sdvThJXyjaAJDY00Ke5Lx
	 gfy4ohV3WaIQbqvZEICc9uGkWJwQrzlex1bEnssyQyEIEBRfFLxwlEL6F62CY65OgPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999318;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QKexCJVx4oPJvzDFbi8jTVYDpgEEndOlvk3SjsZdlLA=;
	b=F57sCw/379JrIWy+byba0t0vabNK9ih32uwXhDwQW9yaJHeiTeoUl75KWskqjZa7BjkJ
	 +pL4t5AqzWFUXjkf7tKGy7vQCFh9dZvWJU/AVltuIBXWHzcWlKIc9/a+gC/Kztc2uxi7N
	 G8yp+e2UrobjmH+pAOERopRSgAKrABGg3KHIqQut45ZPKuI0aZgqsIMb+R2G5yfE1lZvx
	 kUHp1HKbtlEgLofX3xJt5LYIujTGpn3ka+xYHhMhz/Fv1MHfW/EUdUGD3sJcxnqWjID99
	 vEvfdcohWtx58Nr38M+m3ZImVmTEW/eAyEu47IUUR9J/a5H9GEZw/T37bAtkhB189QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E++sT9AF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MdFNMhgw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE60606A31A
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 04:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE60606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E++sT9AF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MdFNMhgw
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41M3a355547
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 04:15:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QKexCJVx4oPJvzDFbi8jTVYDpgEEndOlvk3SjsZdlLA=; b=E++sT9AFfuSKZxlY
	8oA2HUrtLckCIroIgRL0OyqAytB60ICrAXbOo4h1yCyYgUKdRPc6ZtF33h5xJMrC
	GKLSPNXN0mjsTpYMBQ0RVRGQw4kxga6SxwWurxTskE3jw1vDvm74mYomoyXPQLvr
	RIlz7zJoZ/VKugMmG0B3QpPrkJifi66BKHVFatWSvC+30df/LMEv2zv0HRGUv698
	to+9kngBJZF4rJgK6MDk0r54H70ClJj/ryyuZOE0nbyvFmX8AbgVk05SuRWPc8fw
	gM+JDUiD1DZU1GteAxp6bFBau6YsfMepThmivuLpCrc2U4XgI6090vVJfoyXcluK
	5ake3w==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj2ft1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 04:15:17 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbcb19c339so1213230a91.0
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 20:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797999316; x=1798604116; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QKexCJVx4oPJvzDFbi8jTVYDpgEEndOlvk3SjsZdlLA=;
        b=MdFNMhgwRMKZrVhgzs4BH3RPBj6ohsAabaGgpx8j7kB0fZzudKi73tUaa364whrlny
         nkqgRiI+TMwbd7e8mf5IPhgGod+YrmJNhGncsY/yRkjdjRoDHe2HjphjcwvWa1f2a1ev
         voc7wR3K8PivSMJSXqtKUyg1iOBIO/pwrQ6lktAr0d7CnKy1WseWLud8HAWHmoPWNUQ7
         SuztWdmjemBNNIy8E42J8p8ULQm+fFUxChc+WFtNnaF3NWrOKHXHOhwMRXF75AMIziKY
         uuhBgc3D7hxygTwibces49S45WAqIiYUaX51DA7LjNL8ayA1KZtMxihikkScetTKFiXA
         cCqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797999316; x=1798604116;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QKexCJVx4oPJvzDFbi8jTVYDpgEEndOlvk3SjsZdlLA=;
        b=Aq7naSFJvpm0MPwfQFD0Se3qLKggHy8KDNsiA3rPab11HKnw86+HdF9Mu2EqPzHM8q
         0pZwcKstPdTEhLxBNTroUtqVf1SZd2UGlZNIXar9h+ahCmyRBi7Sk7sQBVBMjnod+Bd3
         LLRokfAIn/0X2uPHsL+lIu3Wac+YxSYSX5sisURfxiGZGyi+dZ5YfUK3LECFZ89kJSu9
         b4u4zMs0u75y6kBQFzl5u46zY/bX+FoPKdmgaHkmpybhDc3UQWdiQ0NUXnH/NQQiEx6G
         vmYtxcWXynmuzT2sCHr0+cO8svm3kW0GKhprvM2c00bfpb0BUFg8BAA3495wQgVVPMSb
         t2RA==
X-Forwarded-Encrypted: i=1; AL+hErGH8a/5bJ4IHTdF2tOPzG7txJcfHWdf0WyUwTH151pno97HbIdftUp5pdvbrbLh9bC/QoicWXKtJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHIeWvYR/wX8zO0SPslJNAkVc/bJ4vz9RlDIj13iHWncOxAyq+m
	2arlBM5xXgA53t9BSc4pKLBpBxSeYGqp6Fnbr6Mn7vydkEKCkiyllR5ceRoYg/PVFTrRpr1fuNO
	y9DCBu9I13la8dyHip8gRhks/OMRCMonAm1+EolcymvWZnR/uT10o9hepVgIYWA==
X-Gm-Gg: AZFdTZcl0T/+mSbsYYRJGy2N/4F2iUPXvbz753sqvy7/Fw/9zDMPfw9xDjPwA//YoGR
	rfGbdlh8934j7HYdf8JsZ8iCAA7kXv5KK/kJMUhNqxOe/2I/xivxST2MaTSj+56gK8Q6id5NjMQ
	ULFE9kJBOYyHIcX16+2GE8+XiD8NVDgupXQdNYTXGPhsXOch57+n6hUuKxcyWXdhJiL/OS4cwO+
	M8jJR6l4Pf3tWF4aFKg2+opZTFgsFLfs2Od5cV0DsRHbOOzANqZmPaJ4AVNn+5uub1jza38LZC9
	vs/f4tzyMhSOBIpYYmhVX15yTzR+YgQS+7fwnSj+pzmA9akqfbVpEAJjKFuFMLG0/wsQbX9Moqo
	jBkXApwiFQIByCUIcZoMsUmFAjW91Z+ojnDIbItoxTrBXVwNYwjvhrn8NBv9wIdmoj20EAOzHOT
	OaG8XXjfcrMSa247cl+M4AppcwuQs0ryeMlzsPY5SX+LnQVeIw4YzDrw==
X-Received: by 2002:a17:90b:5906:b0:3bb:a74e:4ada with SMTP id 98e67ed59e1d1-3bbbb48b574mr3252198a91.18.1797999315923;
        Tue, 22 Dec 2026 20:15:15 -0800 (PST)
X-Received: by 2002:a17:90b:5906:b0:3bb:a74e:4ada with SMTP id 98e67ed59e1d1-3bbbb48b574mr3252171a91.18.1797999315304;
        Tue, 22 Dec 2026 20:15:15 -0800 (PST)
Received: from [10.133.33.197] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm3767305a91.13.2026.12.22.20.15.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 20:15:14 -0800 (PST)
Message-ID: <7d740b6c-702e-4bac-ab8c-d18cb8b56bb3@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 12:15:10 +0800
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
Subject: Re: [PATCH] cpufreq: qcom-hw: Fix reported frequency when not
 throttled
To: alexandre@rapaille.org, "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261222-cpufreq-lmh-limit-v1-1-d9702a795417@rapaille.org>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261222-cpufreq-lmh-limit-v1-1-d9702a795417@rapaille.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b4ad5 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=c92rfblmAAAA:8 a=MgSI7-dfAAAA:8
 a=i9GH1Hl0U41x7Qz8WR0A:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=GvGzcOZaWPEFPQC_NcjD:22 a=NSBXpYc5yPYJEfE4eNgD:22
X-Proofpoint-GUID: 3WpIYqio_7DLqY7V-EEEw3jZ-w1JuRHH
X-Proofpoint-ORIG-GUID: 3WpIYqio_7DLqY7V-EEEw3jZ-w1JuRHH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxNCBTYWx0ZWRfX/Empu4fiLyOy
 V12ljLneP8prEHpsBeGFrp7Wh2Jv50osq/miSDJ4GdIupBVDCjObbUMgqE/qWaoXKzQ8NkARt6l
 M0Z81SuoVtAMSojnLRw+BpPylW9Zi4s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxNCBTYWx0ZWRfX1A+fQxO2gS9H
 wVvg5gIU5NVdq+sHxS+hjc/9w6HzL76d4ZUjsuoqQRb4zJkaj9AoS65BVNFxGRK6LZiRN82axZu
 nvamV4SlE8mh9Ccblcm3McAD5Ga6yuECXrBjS1UOL9YmWcbLbQuTKAVC+kzf+2i/Msz8Cnjv0Td
 9XJhXtflhNd5qOGHNni4V3vQs3/ZLucuGE85+pvon1C/FfYYIBrduI2clgDfdWD56eA43FasB2v
 P9oSqP88ySDG04hfPjdahLMHol5ifNzzEDd0ETZnhDFCJS9wZLKIShHjSX4i9RiQc6ve6YOYkiH
 TdJCBrQoq/NNmJN9VsoWkhLcAteNmQn7d6D+YAf1K4L7E146SJlXVuU5UW3iMVjpvPQDHA2oF2r
 EbCxIMch/49vsmy+fUU+RiyiICL2t1bQvS/tDTh/zyN/tA4vJywD60zDKVSBZ7XGYAug/CU8b8V
 VB1q13bfUM1XCWrNfKA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230014

On 12/22/2026 4:29 PM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <alexandre@rapaille.org>
> 
> On OSM, qcom_lmh_get_throttle_freq() returns the LMh limit. Without
> throttling that is above the highest OPP: QCM2290 always reports
> 2995200 kHz, with a maximum of 2016000.
> 
> Report the lower of the limit and the requested frequency. This reads
> freq_table, so set data->policy, used by the CPU clock, after it.
> 
> Fixes: c72cf0cb1d77 ("cpufreq: qcom-hw: Fix the frequency returned by cpufreq_driver->get()")
> Signed-off-by: Alexandre Rapaille <alexandre@rapaille.org>
> ---
> Tested on Arduino UNO Q (QCM2290): the reported frequency matches all 9
> OPPs. With lowered LMh thresholds and all CPUs busy it still drops, to
> 1574400. EPSS is unchanged and untested.
> 
> SDM712 reads the same 2995200:
> https://lore.kernel.org/r/20261213223553.616046-1-gabin278@gmail.com
> ---
>   drivers/cpufreq/qcom-cpufreq-hw.c | 17 +++++++++++++----
>   1 file changed, 13 insertions(+), 4 deletions(-)


Could you please check whether your patch conflicts with the following
tree?

https://git.kernel.org/pub/scm/linux/kernel/git/vireshk/pm.git/log/?h=cpufreq/arm/linux-next:

error: patch failed: drivers/cpufreq/qcom-cpufreq-hw.c:166
error: drivers/cpufreq/qcom-cpufreq-hw.c: patch does not apply



> 
> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
> index 2f731ec31774..d2aead3e1a40 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
> @@ -166,16 +166,23 @@ static unsigned int qcom_cpufreq_get_freq(struct cpufreq_policy *policy)
>   static unsigned int __qcom_cpufreq_hw_get(struct cpufreq_policy *policy)
>   {
>   	struct qcom_cpufreq_data *data;
> +	unsigned int freq;
>   
>   	if (!policy)
>   		return 0;
>   
>   	data = policy->driver_data;
>   
> -	if (data->throttle_irq >= 0)
> -		return qcom_lmh_get_throttle_freq(data) / HZ_PER_KHZ;
> +	if (data->throttle_irq < 0)
> +		return qcom_cpufreq_get_freq(policy);
> +
> +	freq = qcom_lmh_get_throttle_freq(data) / HZ_PER_KHZ;
> +
> +	/* The OSM vote is a limit, above the highest OPP when not throttled */
> +	if (qcom_cpufreq.soc_data->reg_current_vote)
> +		freq = min(freq, qcom_cpufreq_get_freq(policy));

qcom_cpufreq_get_freq() only clamps the index to lut_max_entries - 1, so
if firmware leaves perf_state past CPUFREQ_TABLE_END the first ->get()
would return min(limit, 0) = 0 and cpufreq_online() would fail; would
min_not_zero() be worth using here, or is a valid index always
guaranteed at handoff?

>   
> -	return qcom_cpufreq_get_freq(policy);
> +	return freq;
>   }
>   
>   static unsigned int qcom_cpufreq_hw_get(unsigned int cpu)
> @@ -572,7 +579,6 @@ static int qcom_cpufreq_hw_cpu_init(struct cpufreq_policy *policy)
>   
>   	policy->driver_data = data;
>   	policy->dvfs_possible_from_any_cpu = true;
> -	data->policy = policy;
>   
>   	ret = qcom_cpufreq_hw_read_lut(cpu_dev, policy);
>   	if (ret) {
> @@ -580,6 +586,9 @@ static int qcom_cpufreq_hw_cpu_init(struct cpufreq_policy *policy)
>   		return ret;
>   	}
>   
> +	/* The CPU clock reads freq_table through this */
> +	data->policy = policy;

Is the data->policy move to avoid a NULL freq_table dereference from a
concurrent clk_get_rate() during ->init()? If so, could you add those
details to the changelog?

> +
>   	ret = dev_pm_opp_get_opp_count(cpu_dev);
>   	if (ret <= 0) {
>   		dev_err(cpu_dev, "Failed to add OPPs\n");
> 

Sashiko reported a memory ordering issue. Could you please check whether
this patch increases the risk of hitting it?

https://sashiko.dev/#/patchset/20261222-cpufreq-lmh-limit-v1-1-d9702a795417%40rapaille.org

> ---
> base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
> change-id: 20261222-cpufreq-lmh-limit-d15093a22f8d
> 
> Best regards,
> --
> Alexandre Rapaille <alexandre@rapaille.org>
> 
> 


-- 
Thx and BRs,
Zhongqiu Han
