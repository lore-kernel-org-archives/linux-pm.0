Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357737;
	b=rDWzKqkkNCfKh5fLM9HqoRxPayi73lSvTc80cXHlpf/bgH2UqJxAXaNBESE5ARPvJgsw
	 XqYW6yT9M8fr5e0uc0Y+D/xywxJ5XgZ234zd7ixQU9y75szhSeKNRYvwSZM2Mw4N9zS5f
	 x+1pWmTDwZdd8r0wNSncgyiK2kFFecdnf9n9/1XhWN1mu5VkSLQoJiLX+WMDOzJsB92gd
	 Gjv+MwFruwb3hEp1/rtWw4Vj3dzKu/BjqlVCR1Jylp3/bxWweX0p07TfJ8ckzmIjyGR4r
	 b3jj/OKtkO9p+oG55kuSVGL5JsqCW2FTO2JfmXO+kMkeRgscsU+cQdG8UgO4lKPMH/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357737;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qAyjfXh40SXG7gwpGDZEsGd0nMY78zDd2eaNBF1bOfI=;
	b=VVPQ2ADLQhDmnq+K+ckpljBeb6h8b1a0H5b32dJxX8p+sXv22CgPLpGQ9VLYfTMVvMnC
	 dyoeCiySFWLxhu5nQPDrIbL45ogoN8tmbZiPdLdrA91ZXHlMNSQs0wcSuFIouCRMISC6+
	 K520kjiTaCXl1Dqwi85YSG2wOYLCsmiFxrEPW43C1tzY6aoVFNElMET2dWwSl7bB8TC3h
	 ToWJlv0KGq+gS7UjqEVpzocaRSy4vk4lZKcN1VIqp4tJJHfeuFY/bxK1BBwSdfLChDAAJ
	 6I4grGaCQw3mwPFR944jLA6v5lrJOuEUU2dbxho9j/6/bWfNeGGETGU3gdD9u7i3RCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="F/6buP1C";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QR1e7KrA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCB3606A33F
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 04:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBCB3606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F/6buP1C;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QR1e7KrA
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B40kBxF1488515
	for <linux-pm@vger.kernel.org>; Fri, 4 Dec 2026 04:15:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qAyjfXh40SXG7gwpGDZEsGd0nMY78zDd2eaNBF1bOfI=; b=F/6buP1CrI3la3LV
	ac+ozpN28jCtmIiEMxsQ13YCvTYsclDpSBkukxH8NDue4ue74EBkQg9SdoIH7vzQ
	Rh3mDRlSZWmgtbJglfkzqDprCzw1MhLKlz2FSW+Xw+yoZQ8yAGagiMPEh9r1v22e
	ZbUUOXIsk/NJoCgCACZ2C5Mo/qcE8FgyVuF/FnepQ+nRh/7yGur/3TmqSA5GAol4
	fgp71zg4YxAYknW0byKtbztb4fcp9KlWr+tYKMYpD/0gmx7vO7VFS/aUU4eQgw8Q
	kUdIHHGTuXoGPybHoY5adbQo5h9yrssofUDc0XMwsnNylmKbhe55Pn0fYiwVf/LW
	gG/OEA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg20se3e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 04:15:35 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso479511a91.1
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 20:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796357735; x=1796962535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qAyjfXh40SXG7gwpGDZEsGd0nMY78zDd2eaNBF1bOfI=;
        b=QR1e7KrALFNeJ8y4brk8ghjoOHVTEih7aCW9CeFeW743M18f6DDF8wt0zgRte5frXP
         yGo+XtTWjqTEkEr2FshXWdkvxZODYFtNjzRFo5mkm4Ol0nA3gdyfNuwS+L3/NA8XeThf
         VvU+7rMStv+Nz9oK1c7yCwPEnh4QDUNZKzjLD8JCmVg8UrlXutwUZOa4/JxPC8R6PqpZ
         bIpKCufJd//3RXzlr8mRB7/I+2KT5JGwf/+9yc8UuvQ4gvXdtYUASPzBHIr9DV2oD1Yd
         x0dvkAEj+Yif2g3cnCm+Do3IPPJXhhC93f6lFkVO793S/KgZdu7AxS/cPDgRq3Jl43DS
         5AyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796357735; x=1796962535;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qAyjfXh40SXG7gwpGDZEsGd0nMY78zDd2eaNBF1bOfI=;
        b=Yqbz5EUARdzSw7U09UXSco7AZXqLaSmjI+7GA6FQAMm8gT1tX3LdZSjI/UREjnDclE
         D3uvcRrWxqpNgMGk5IlLgKWd0msLsgU5a8OCedzBeT/refC5WNi+zknYDel2nZCLf8xn
         2ZMcGfQtJiQzujVTM9HIxJxMnuXW2H8zntKJmnsjwd/PDgsBOHWg3k7tsSVCbuGq7fqh
         NFARpH6BMNgboVJO30zLoIDjqpNstz1Xb4JdSkYu2CzBBHKdNecZ1CNnoHkHWGGcIRMa
         xX3HP+StUEYEC8rBuSKNyIkwiFYPEmVsM7yTaTRlR9fjbrrU9UDtBRghmKQ+x1CzdQWk
         gxuA==
X-Gm-Message-State: APuU4Z+eRpE/Ut2K1MDMmKgSYdhzkS24lBM2cltDAcodSXyKymvlX5zI
	S6mM/G+ZPAjGarrcJjUelwqQCU5XqOs022ZRViGfNTWnuW5NG2rrn8QdiKMnCMJo3kLVQHYnIRL
	gHyEIuagC16vhaf4g0QBC8/kkdEn10x5v44jC/MAfANmXeNnNHeVS+r1DkvimgQ==
X-Gm-Gg: AZFdTZe+nc4VH1gaL+azy0eqeyXt6o0TigeeJNvswYNyQnlO11RuaY0Srqy1ZoP2qLg
	UwNrpRT/iKavX4FIITG4gWOwI1Vg2VUM6pywerdFl5JtsIon/nuk1Jm03M03gWawayKj91y0XoL
	yuAhbGplRUx+Pm6gNHLPaTMcUrGehC1LPr4MsOmaYBF4Z3qXtYQEIeJcJSdUPn6h3/p4g5a/Uq2
	bHYr4XQ0fkS3EpKzsZNaYajYXqHqW5cjQ3/fTWqHPnZDScr26tMh6O2RdKe5iIiK2/1KRBuiKvJ
	vja3DTWc5bj4g06s41ZBumwlQysD5kGwKpWVowhiHtvTn3RzyJwMIF3xN3AYKgKbW3EtkhfWFyr
	eR49FHmeHCUJ2iE58EyaMQ9Lct/YFkZ34hV4FQTzOkgvf2fo6XmA1jra7bYtsz31JATuUKhOv/S
	N8B2diosBSEFy/PJNaFX7k7Q071fZ3TRq1uewOLDShtw==
X-Received: by 2002:a17:90b:3808:b0:39e:6a7e:ee18 with SMTP id 98e67ed59e1d1-3b5e06a9360mr566735a91.36.1796357734650;
        Thu, 03 Dec 2026 20:15:34 -0800 (PST)
X-Received: by 2002:a17:90b:3808:b0:39e:6a7e:ee18 with SMTP id 98e67ed59e1d1-3b5e06a9360mr566717a91.36.1796357734150;
        Thu, 03 Dec 2026 20:15:34 -0800 (PST)
Received: from [10.133.33.37] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d78d88sm7415073a91.13.2026.12.03.20.15.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 20:15:33 -0800 (PST)
Message-ID: <3b694d8e-b4c7-4e88-887d-15b9b5364213@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 12:15:27 +0800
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
Subject: Re: [PATCH v2 1/2] cpufreq: powernv: Fix use-after-free in throttle
 check
To: Haoxiang Li <haoxiang_li2024@163.com>, rafael@kernel.org,
        viresh.kumar@linaro.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, ego@linux.vnet.ibm.com,
        shilpa.bhat@linux.vnet.ibm.com
Cc: linux-pm@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261203153943.1001030-1-haoxiang_li2024@163.com>
 <20261203153943.1001030-2-haoxiang_li2024@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261203153943.1001030-2-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=YYIodARf c=1 sm=1 tr=0 ts=6b123e67 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=-AnA3wpcnkTWPmqygngA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: HbPtb-y0K3T2O1q9dVAbQxPFeLEGs08d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAxNiBTYWx0ZWRfXyoupIvLzjRXz
 pGau+NkKQ8OYx8f7V+FQbfjgbfuWh6nkBiR7HK80hQibSYJNd4/ti4wvzrmkku6yiYHV2cmYf3a
 cr4/f4HUw8BvLiXuFZsxDMvrkct+lbw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAxNiBTYWx0ZWRfXx4Cfa2xJvHcf
 Kw7E4OLvUnniGO8XBz/ip2xnMtB3r8JWKH3tNQUo3v2S0ysz5RhkEPMKPOOc3n9ORPL9w3mY4+n
 Bxku2hHdyx2UiNXkMZ2jc56LmkDs5TN34xCTAtMYJkcVHYHTXLAjEI1SOY49OKuxgfuZFn3vL6o
 Q8OcvGfmpE32KDoEmAE9D2kljsubz69Pi0PJpKIoNpsxy5+kw/QdGdczCBVr1l0Zuv3mKY5IK0r
 8l2JhVS8k506uMLZ4Fw1ZhIbMZTeCAIgCylYyLcHIyh6lmlV53znV+uMhCy14Ts6un3LHoULPYT
 GX4JNgHLfi0woU0q8Mbbg54qhicNOQF8zRCd39wOOLlVfDdYStnRgfCNB7lK5wA5LknUQNDCIdX
 sw9PUMIN0hH8iVKvV3WQZmp/x1pM9EnMYTt0c3PItoaJoMwq4wq5jzOsVQiggLift6HuVFVVDuV
 g++vMLXWuOZMa26RbCw==
X-Proofpoint-ORIG-GUID: HbPtb-y0K3T2O1q9dVAbQxPFeLEGs08d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 lowpriorityscore=0 spamscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612040016

On 12/3/2026 11:39 PM, Haoxiang Li wrote:
> powernv_cpufreq_work_fn() invokes powernv_cpufreq_throttle_check()
> through an asynchronous IPI. The callback may still be pending or
> running after cancel_work_sync() returns in clean_chip_info(), allowing
> it to access chips after they have been freed.
> 
> Make the IPI synchronous so that the throttle check completes before
> the work function returns. This ensures that cancel_work_sync() also
> waits for the IPI callback to finish before freeing chips.
> 
> Fixes: 86622cb8c57a ("cpufreq: powernv: Free 'chips' on module exit")

Your Signed-off-by is missing, please add it.

Also, since this makes the IPI synchronous, please explain in the
changelog why waiting is safe here and what the impact is, i.e. the
extra time the work now spends waiting for the remote CPU. The work is
only queued on OCC throttle events, e.g. thermal or power cap throttle
messages and OCC reset recovery.

> ---
>   drivers/cpufreq/powernv-cpufreq.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/cpufreq/powernv-cpufreq.c b/drivers/cpufreq/powernv-cpufreq.c
> index 9dee341b407e..42ff23e14095 100644
> --- a/drivers/cpufreq/powernv-cpufreq.c
> +++ b/drivers/cpufreq/powernv-cpufreq.c
> @@ -920,7 +920,7 @@ static void powernv_cpufreq_work_fn(struct work_struct *work)
>   	cpus_read_lock();
>   	cpumask_and(&mask, &chip->mask, cpu_online_mask);
>   	smp_call_function_any(&mask,
> -			      powernv_cpufreq_throttle_check, NULL, 0);
> +			      powernv_cpufreq_throttle_check, NULL, 1);
>   
>   	if (!chip->restore)
>   		goto out;


-- 
Thx and BRs,
Zhongqiu Han
