Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507445;
	b=Nxq5MkHWOqC9qsLamYm/Y3RneQVKJ/T1ssMMi6gxb/mzzLv8WduN7qRexEDcCHPWkFhv
	 WTAA4uHHtMslPglsmcp5PDnk45YogVVVY20BFsFR3A5AGCxFZJOND7UY63wXd73C0OIEn
	 vGSIHW1Z3AfDDiBMxYmWzK0Zf9bxYYTLFZJmBwmwCZ3cW+5Sw2LiNo9MuI0IXJLtUBsiX
	 B2AvtYBfRmWk8toKM3FT/uoWr8mk3VLSwOEF0OCzB/p8jWVSYeC10lMV5HHl4/mOOxAOE
	 rGTJ3Eh41J8Jq5EfiU3TY/OXAjbV2GeC3g8QiRkJq+U//BGvFe+rlD5q53EK/bTQ5FQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507445;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=89JdkHl4nafxhfEZE7+VK0BjSMraZDV2WFO6GkpKkLg=;
	b=v4gy2SL3HwOp41jdaboqwWXaT/jXuTnRG/ZBgpz6jX4555zSs9OYY/l7rytnKn3msdyb
	 Ke7L+mvWDXeiWJTD8dmNZlDjOh0oN0H43BMVESbU/iZxgVQhHB/Dxgv2MBaqsVI/QU3KQ
	 gHtQo9FzGrCNO92URvCNVS8JUOJ95a0P+KjSwHKVPCarJu70O1TakIX79zuuN8iI5+ddL
	 YD30G3+Bia+30C4Aap9gD5g9lSbKhyCQUf4mQ/q68HkIWaOaP92cOiOg/1nltRz0ew69Q
	 G4fwZXzYn2+Qi9/5Gv7SBRQkv9LmMHpKe+pqvkerrTZyl0eDNf6mTGPM8pDuWAO4KAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ARnu1cjD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QWU9ZtDi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5879B606A336
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5879B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ARnu1cjD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QWU9ZtDi
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQeb31937824
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:37:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	89JdkHl4nafxhfEZE7+VK0BjSMraZDV2WFO6GkpKkLg=; b=ARnu1cjD2NGMpHMb
	Bq51UykTTTR+OFeNU/BAYTcaQ96Iuy0VGGA5pLCq6/CnHA6FNnVOb9z5RTngSXdC
	I87yVKNZ3Xhy4TkWZfhKp6wvWTzoWrpTLmZUtG9ZBhncmSVGsLxT4oZgP9IcPObP
	vU9nS0Rj5pXfgt39p2BwVzY6JaqJimc9k9Umm5sqn1Jv82WeJ1C+m9Rc+Zi6wBBp
	ocYtx4d7tPt46+aVro5nzjPTjyJHKkG6fYzwoKIXZqV1d3+kyb+f/9C8BASQqT9A
	k0FCHYnw1hQk7qo1Q4ZIWE/0WRgwTYi1pX6/eVQVglpNV2Nv3+Smlf+X0ZCBjGJ9
	ZCYxIg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxsd2w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:37:24 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce0f6cf2a01so543110a12.1
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:37:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797507443; cv=none;
        d=google.com; s=arc-20260327;
        b=YzsseRwsIFyj2f2fDwvv+1/gY0ThiDcbI/7g1qNqvkd9g9ErUWAin4/QZYI/D4rjsq
         mbf3QQGQtiw8IssC7lur8O44qS8LgN+RxFGcf5nhT3QW1cEBbJwteIJ84N9/BzXIHhWe
         bdQgeCA2b4NFKz8B0vO9AB55lkR0haZj+cEIqlOpvQlDwUY8Nuf5WkBXNPLJlYHNcICK
         1TPSEwRAeLBkKTX8lzI1XTxZffzojZxdARb95Cs/CsSQlOSLjrbhEhq+wPaSHDpe3MYC
         PzmgRBAhXbH1riLg88rEMkC+RFRuPcXt6erlAKwOSpP8Efynnlch7pMw5U5M0ChkEcvC
         3f6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=89JdkHl4nafxhfEZE7+VK0BjSMraZDV2WFO6GkpKkLg=;
        fh=moGi/bcaRbI0gjbayO5QX2PBlsk6+p8UYGeIMcB6Svw=;
        b=MBqSgaiSiM9sdWE0+bSnDz9Avj3u7sqDrqpTBH4NBIzpiv4365d3VC/XqRaHL38Li7
         njDaWlIH8Dnjhy7UIGDxqDKhm/d5PULMdn07qqd1ar1OAJsk73RQG6NO85FUcatJbOFs
         m+e+/9UsGoAsW12+FzJx8KSF4oUEe649IFwjP8+4UW+rB6AlSb8wdcea1vuVDXH2qOlh
         INWwkG6f+pY02/94Iy71Ghz4dM3aFGK896lLMJPbLnwG40uvY7IZkys2KNrxFXAdNN5I
         3KsheSZ/wkCTL29DlWfjTIowdU2N2ubaJ8aJB3rvYTWFAya44BRSG/AVbXk65rCgC6MM
         +rHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797507443; x=1798112243; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=89JdkHl4nafxhfEZE7+VK0BjSMraZDV2WFO6GkpKkLg=;
        b=QWU9ZtDirr4EzbD/tZDXc6KylujSJ+YRi/fLU1qbHVGEVNlFaTbtT/zs0oa8D3NQ6B
         ERXijo2S5ZZvgwMQwpB6u8gkfdDRG4Ge8cFqtBKRc8z0rMV/e6N4y4SE4/4f1b8oDU3w
         QrJLM8s9YmJSw0+Ov4KceNNPdBsLCN0ETE+SlumwcowjwTqgKQCpT3QCCPrVBaxV8x2s
         EK7mGtSTOECulAMtomiooN91A3yJfKF/w00tCc+GpeCvK7wScypzOZHYvc34UVI78ITg
         Lrr7aL+8b07gGVATE3veDNyyeXh2Y1rzXx6HIiaBkPTQQ/oDa0a6BNtYUcmLh7LJsjMH
         Vhkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507443; x=1798112243;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=89JdkHl4nafxhfEZE7+VK0BjSMraZDV2WFO6GkpKkLg=;
        b=EwjH7JOdjerU/KaytGV1rGqCballmk9KTOYN7fp15dS6zkK5TMI6FnVApYMBLRmKNt
         198/1QbTiBBw9bfwgoAUvEDQi9PNql7WVhNs8784lL8/D2MLrcMKv3m5wfakA5BqK/RA
         0B+sgg9O6tT5jzkXzv3y4AykK8mEGnds+CDw/KTxHfVldzAxc3GwdcpyWxPJaSDjdUc+
         IetVLLVxg0am9VRfGfKmcPbGheU41bRXm+/YE9y+JpwIfOLKBxIPSqlIdZs5sqt99Sgs
         4XEV8EaT3oYKBVfgsbYSwxUc3tWo4IN7astarX6NoVOWTJ9bgRF8pJL/cmyK/xwKuhgq
         yRLA==
X-Forwarded-Encrypted: i=1; AL+hErE8vbyPGGPB303Ll0QqPVcSL2Zx2fqO5m6NEe0KUr+qrD5u+NU+cwRVBrquSNuVwS3vFnCX8sQ8yw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGWy8HW2V5eWkyjn4sloj3hoUzc4Tr7R5hE0oAX5qUQrUVYnyHp
	2rvqe4tqAsFNrnlctq/11xV2nrY/wVdFWet9FP3d4vvKBQBYQiq4TTkwzYNnWgqDqURftY5GNr9
	fRhoHTLap0V6Yzs4RXrV9Z4Er4hxtz5bJwAXLr+y8ziV82m+WEHfm/kTPfwctK7VnIvuw/EYwhA
	ylydoc+Un9r10RiagOo3FsRdIAkgoRQVbulZ9o
X-Gm-Gg: AZFdTZc2VPjsCKTwfZM0a8ffuL+VeIaEblhQo5jkQ/YPNiJ2XKpebRER7SueqG8oB5r
	u2PnCR5c0jxVKwWoi7dCO6DNCFWrMgcZafR5OUfPokHjeRpGGyTtsI1FGvzAvIOwA4yPD4LZHYj
	hG2Foe8o+JqYO04vmwWrggD+Wv4cL6Pf9uxO5SUyZU2dnaFFYB8dm1x7sG5T8cw5R4L7TK
X-Received: by 2002:a05:6a20:748b:b0:41f:3785:659e with SMTP id adf61e73a8af0-429e8d9b208mr1883270637.20.1797507443394;
        Thu, 17 Dec 2026 03:37:23 -0800 (PST)
X-Received: by 2002:a05:6a20:748b:b0:41f:3785:659e with SMTP id
 adf61e73a8af0-429e8d9b208mr1883247637.20.1797507442910; Thu, 17 Dec 2026
 03:37:22 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_69A770EE44BA7F15E94255F0D968242DA608@qq.com>
In-Reply-To: <tencent_69A770EE44BA7F15E94255F0D968242DA608@qq.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:37:10 +0100
X-Gm-Features: Aa3M54ow1wE72I5Zt0p4lrsi20a7DphG7LXFq4Hk92LlVHGrh15GBTr3MQnxJ0g
Message-ID: <CAPx+jO-q58M6GcfwHgCmu1pE+TZpBtBUm8p_7cM7-BkrM99snQ@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: qcom: cpr: avoid 32-bit overflow in cpr_interpolate()
To: Jingyi Sun <1045704958@qq.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-pm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23c974 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=dZbOZ2KzAAAA:8 a=VwQbUJbxAAAA:8
 a=YXFUVzDM3ZxDuwo9ByUA:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: SE1pp1ZtWRqycceqw_BLR-NONQqeD_jD
X-Proofpoint-GUID: SE1pp1ZtWRqycceqw_BLR-NONQqeD_jD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfXwERX9nYMvebE
 bpGP5Oh+NbGDju3UasKUES1eoiEa4vG4ws/nGfCJc5JoLPGEmLWBKG/J6/1oKXvA47zmLx1cgbk
 zhavjVUE8Lr38CycT9v9xhqdUEIkIWk0HAbduuuOml42bfabAgTLbTKf6lLkPFRnUcPznuT/YZ8
 3ia/kCN3zArWUnC3la7anZ717DiK/XvIZnCZEkeqyAS4eCcUhzdHIY4MzJCZnMSGqiduudEWwWP
 /brCQpS20xBmxGdJSKqVVTvHNwMIn7fZF55x88vTLhxUocNg4VLHpSL1aw4E+ekm3CeHNA0+ZAT
 Sfu2IQFPQmrw5LmWobMWt8OiCH6q6yodSWEiWNUabDn/Ai1lpgpWzlxQA0Q42A4P3Io4KUh3VLo
 92EkU5jUa2CCwl7Z0GttJcYIi572ZE9DDDNL7E0IIVVtyvt8yp++4jGmo5vA3w4VW3V+0YkFUG7
 7SI+5Iq3BaFWGQpQSFQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX+p3xXIcp3OeC
 N8r82KcYXU786oJ8+oxZOHlLX9TNL+kVflX6ELdpIs3u/c6mHc+urDgu5t+KcSmoCK5sUeUebEX
 scjuqKOvsKI0HXejJjm/8vVLpuNBUbQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170046

On Mon, Dec 14, 2026 at 11:15=E2=80=AFAM Jingyi Sun <1045704958@qq.com> wro=
te:
>
> In cpr_interpolate(), temp and temp_limit are declared as u64 and
> divided via div64_ul() and do_div(), but f_diff is unsigned long (in
> Hz) and both (uV_high - uV_low) and fdata->max_volt_scale are int.
>
> On 32-bit architectures where unsigned long is 32 bits, both products
> are evaluated in 32-bit arithmetic before widening to u64 and overflow
> whenever f_diff exceeds ~2.15 MHz (e.g. with f_diff =3D 100 MHz,
> uV_high - uV_low =3D 100,000 uV, and max_volt_scale =3D 2,000 uV/MHz,
> temp wraps to 4 uV instead of 33,967 uV and temp_limit wraps to
> 2,431 uV instead of 200,000 uV).
>
> Cast f_diff to u64 before multiplying so both intermediate products
> are computed in 64-bit arithmetic.
>
> Fixes: bf6910abf548 ("power: avs: Add support for CPR (Core Power Reducti=
on)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/qcom/cpr.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pmdomain/qcom/cpr.c b/drivers/pmdomain/qcom/cpr.c
> index 4e86ffc85a5b..a8aa3d889979 100644
> --- a/drivers/pmdomain/qcom/cpr.c
> +++ b/drivers/pmdomain/qcom/cpr.c
> @@ -1005,14 +1005,14 @@ static int cpr_interpolate(const struct corner *c=
orner, int step_volt,
>         if (f_high <=3D f_low || uV_high <=3D uV_low || f_high <=3D corne=
r->freq)
>                 return corner->uV;
>
> -       temp =3D f_diff * (uV_high - uV_low);
> +       temp =3D (u64)f_diff * (uV_high - uV_low);
>         temp =3D div64_ul(temp, f_high - f_low);
>
>         /*
>          * max_volt_scale has units of uV/MHz while freq values
>          * have units of Hz.  Divide by 1000000 to convert to.
>          */
> -       temp_limit =3D f_diff * fdata->max_volt_scale;
> +       temp_limit =3D (u64)f_diff * fdata->max_volt_scale;
>         do_div(temp_limit, 1000000);
>
>         uV =3D uV_high - min(temp, temp_limit);
> --
> 2.43.0
>
