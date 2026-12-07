Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613990;
	b=jnWyH7332Jk87qe8xQJpZ+xL/+W98cfUhlDDmgiPo6mi2KmS/4GUQhp4/vGQPs9BIPEc
	 DjO74BfJyTPwrJ2aV587QJkqka0cu8rhMwfrpzB5A7PY8P9JeH3AnW7nm3qqfhPLMf963
	 WMshFjypPqvt6rmuJOD28dMBsd7NG1Df0/QGdNs6EwqmJtUwJ5KHKriX1QAjQaoSmfucA
	 XMZkbSieevg+ohX/sqw23ZLKaKR+JpMbJFRauPpR+z0WaJ94Ph7xbj3cFIE/lPCc7Aaod
	 1D4kRBZD1upT6JL/JSorCxJEpnU/pO/8/0LIht9J+2opbL+lZ7rQ5O2vxWGeSPdmKwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613990;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6bZMaQtOdPjR0dNmo9ToHShiwEBDoIFX00C9kzIkpjw=;
	b=AK4Ld1exQASnBM00BPEslOjPpeOWsGh2VONvwmllZgWQZRXCPDtpg4XULb6+Eg1FbdvD
	 alcTuc1a9ALwiPT0Toy9TEKlLRGa2nmjyf0NGjhopkzjJVckWmva/1ip02oMf9I5JBMaw
	 Ey032qNFS60cyoKr65u4nLEgZMdNy0CXQ/t/OGXaydiLon5r6cXqy0czLxSqYDwFErSRJ
	 mU2/qKXY5AN0iWXbbQ6yvTwE3uzTyX9/yS6jHxoR0fhPkYWVxtvuL97w2snWpGl7i/qJE
	 dq/HQw05RNULopxtoekfo7doa1CfmQX+MpefbUuOix6udS7VDWoSYjpM1LHrHG5Z4Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mfvdDbwC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MbD0gTuO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5726B606A31D
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 03:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5726B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mfvdDbwC;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MbD0gTuO
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B707Gg93648226
	for <linux-pm@vger.kernel.org>; Mon, 7 Dec 2026 03:26:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6bZMaQtOdPjR0dNmo9ToHShiwEBDoIFX00C9kzIkpjw=; b=mfvdDbwCTbwOzS9R
	vP5YhReIXmLcFi/lUh6nB90HfE01Zmfnp2XEVO9+dcTzRlxzpvD88sPqJldfTWum
	H+xCmWdVEnS97iYTxsZKYMg1yqHujxJVVzaHjNvoLlYDWHDV9qnUvKcKtDbaHvf+
	QomP/dJ+VSgVfU+iDA/+noNsEkjXjdxcBYx96ImY2ZiNCiFPK0VtLoTuJkKICl6t
	jCRRw4TygwpO11oSTd2aBndCH6ffkjjVGZNyw/5zRC9435pKmm6gjGK5XvaECSbf
	oXHR+NA89T4tic4I+YzkwIknJ4GXdEDHKFagmV/rfNhP2kzhy8cCEtZGzN3hJ58S
	Mq4S+A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr57pt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 03:26:28 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0f5721453so29962125ad.0
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 19:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796613988; x=1797218788; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6bZMaQtOdPjR0dNmo9ToHShiwEBDoIFX00C9kzIkpjw=;
        b=MbD0gTuOc6tL4FScHPQ8+GD3ZJFdkplmgeQ5aPH545vuPZp8i+BZ/lkKDmVjnfq0P8
         oYwY0DKWoENxW8v8MMm8gsXBuINW708uvzbfj22xHlMH+8g+0iosk/Hb395bjret+BPW
         X7qOsDmsmxLrRiaga0PjwjF/8FC5QclZ1Vctt8nJ0PUgZBxO09Sr5LV3feKKIuXsGPWL
         jWPTa5MZpbsMmMS4gIxE6lScXr+4Wb/TENiLBxA20Bm0uOzKjtZNPUMcNfLUmZPRr+lh
         /5Nb3N233LA4/mKUMjgoAjkIg7Ql0XmgPGknznoxgH9HbtvPuErWOzKUHMUrSE0mq+Jc
         g8DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613988; x=1797218788;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6bZMaQtOdPjR0dNmo9ToHShiwEBDoIFX00C9kzIkpjw=;
        b=AjT3nR9MQ59o5YEDQs6Y4ltsQwuoc93+5tuYh1z52inFc+ziLLe9MpCFar9hCWkKnA
         uPrKYxxIl5PK+zBH9pod/5m/Y1BmjHHVfkBp7ifYUYrd7bdMU7g1VYU8JWnuev4h/+4Q
         fI2AbsRLQr/gR9uDDAJmT++hDo2tyojoGW4IVbkbFecoOgpa4r/VaopJT4m9RQJAM+On
         OWvFUn8bcUy0kcaO4Zxy3S6fvk0qRRL32dez7+bk2BnlbdjiMVhSKyEyHKmiu9cehTmo
         r/FLz+W4PAhl5ssfXgQxm7NIEJOX7ErB9FPh69HDn3Rlnwwaqlq8roMAnmXHrPe0IGuJ
         08tw==
X-Gm-Message-State: AB4q+uG+yMB5k/d57WehcXk3lgnjUKrulYb1sTjFfDhy7JKg3HIEmc6Q
	p7YeLuI9xobIp0JDgAFwFIRN+xvywB/8b25nmTuLBh962vOsPSeqJ1xtGN/xqYtlCzGZElYNkEU
	AisZ1/2gC7X0ERST+aFhr/1AjfKSK3ZLuE9MakXP7Z6iSvDsziUpiLbtHFUbVuA==
X-Gm-Gg: AZFdTZei0n0v3c7uLAXGP+PDaQiTD4RpdGeWPhZfh6EHaqXW4s62DXRIZOg6AoGfbG2
	tk0vME78DIbEjYm1gah3N8iLZM9/PWk2k/DHppW2HP/anJky9B6MT3nZNSvxHld3n3kXmoXfiVX
	9bGw1t5+uX1Q5id1rCLjY3BWEN2wnSYBAP6c4CvEHul7tr0mgjAUD7cYg4U3r8LAwc/K4Tyhnty
	BmvacXKIZtBRUqFHuxRpDx/N2afuLhikDw6thqgoDxlbIJ6K4VRKBDItbdNcrv6FBfjMV1yuaLZ
	ESCA1uZhmFTdSyDK3NAjuk/EgroBag90IBDiu9dxY5aigcrv/u66r6+helf7UIiNYw/8D3NFyuy
	E8uEhzpnQYrcKYh73n/u3SFg/DmOBL5Eo1/fIiDo+JTz8FD9iTfR+AMiyWm9K5i2amB99pBApRy
	bCleCWTWoqiL7RQtmVWDK6w3+rZo6JqM7S1gB6yFvZAl4=
X-Received: by 2002:a17:902:e847:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f1ba1f1085mr113850925ad.46.1796613987810;
        Sun, 06 Dec 2026 19:26:27 -0800 (PST)
X-Received: by 2002:a17:902:e847:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f1ba1f1085mr113850695ad.46.1796613987220;
        Sun, 06 Dec 2026 19:26:27 -0800 (PST)
Received: from [10.133.33.84] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b798ec40sm41839725ad.72.2026.12.06.19.26.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 19:26:26 -0800 (PST)
Message-ID: <d79b74b3-8c02-4414-8b32-4fc297a26499@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:26:22 +0800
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
Subject: Re: [PATCH v3 1/2] cpufreq: powernv: Fix use-after-free in throttle
 check
To: Haoxiang Li <haoxiang_li2024@163.com>, rafael@kernel.org,
        viresh.kumar@linaro.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, ego@linux.vnet.ibm.com
Cc: linux-pm@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261205152653.2722808-1-haoxiang_li2024@163.com>
 <20261205152653.2722808-2-haoxiang_li2024@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261205152653.2722808-2-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 0N3gLCubsVO7OV7ur2Xbx5GXYAKPknFU
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b162764 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=bpQLtI_20f4e2qf2YcwA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwNyBTYWx0ZWRfX+VL801sXft1J
 PgZ1LkSpIk5ozszdXYf8xLk2EeIZnc3iilHc/UzNar6twBaUxiwsy37HjFF3MbU/DTSrTR4tjdE
 GLsKt5H3QZB2NNn+WIrt3006BPYMCJbBjU8ZTs3PqiHdlQG76N5kBAjfzQ5l6/y2KsXTLwe0ZD8
 hneXz6Tqp4RRMUq4ABrv4+vYrSE0RaZCNwbbAuvYzn0c20tRxwbWseaf/U9DK82BTarHELfLrA8
 O8ouDakYZO1YZ4MaZUEgJIXQKz0rAkeMxgecdE4RO9QjTRrINxaLA/gbm75LqZpR3lXt9YhN+E+
 5PBmBMzir7UrOt9IvCye/s3zzEeKkNBLItMnytdhxDJ+D8OJb9asl/3hgKaaDOTxlDyEHiRVxV9
 TTOGXx+B+PnGwGvSSY+tsLPYz8dbOBpaypGd0FQ4Fx83pvwnbYqDN6knpHx7EJv0qyAiN+KgdSa
 UopVxW9/rsFKKyIc92g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwNyBTYWx0ZWRfX6+fjh2bZJtSw
 L7xxvheouERdA4sbxKeo6HVUXvhBDGlAWOIAU8yvdz4v2EGIKgmUR83qcykpaFQtDUQuKRF49qD
 YvjV6ZrPofdQjd9wX38Y2synU29gwnE=
X-Proofpoint-GUID: 0N3gLCubsVO7OV7ur2Xbx5GXYAKPknFU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070007

On 12/5/2026 11:26 PM, Haoxiang Li wrote:
> The throttle work can send an asynchronous IPI. Its callback can
> still run after cancel_work_sync() returns and the driver frees
> the chip data.
> 
> Make the IPI synchronous so cancel_work_sync() also waits for the
> check. The worker runs with interrupts enabled and holds the CPU
> hotplug read lock to keep the target CPU online. The check does
> not sleep or take that lock.
> 
> If the check runs on another CPU, the worker waits for the IPI to
> arrive and for the check to finish. Only On-Chip Controller (OCC)
> throttle events queue this work, including thermal and power-cap
> events and recovery after an OCC reset.
> 
> Fixes: 86622cb8c57a ("cpufreq: powernv: Free 'chips' on module exit")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

Just a note:
The work item runs in process context with interrupts enabled, and its
restore path already sends a synchronous IPI to the same chip's CPUs
under the same cpus_read_lock(). The extra wait is short, and the work
is only queued on OCC events, so the added latency for the worker (and
for anything waiting on the hotplug lock) should be negligible.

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
