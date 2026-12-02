Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796227801;
	b=wLvLE4Sb1o5X2kormuel30OjKy/mOp1MaWtkpIVNUG6xU2DbJNZ1aCIVbHEgFUwRgrAx
	 4n65ltLgvMJeo49s7VkO2mtCPvRCvd6eBLH9E5GDeAlAYKrkCuvUFvDyygEiX3mMKuOON
	 BdAY7buYimk5Gksu33LGBpDNfpL+ftOUEKRylHhjE8Da8wRilDb6kHRZnU86SKpUJ4SKW
	 mLRmRIV3yb4449CK8KI+H8o9Lkxp5Uxxl6T3F0EhZ/2yaRCnoCtMSRIpEgozPljOhsEGl
	 q5emY99l6mUZydKJIk+T9zWhXg1DyWzK12gxqHzposspI7FrVDLCWxmZVwQtNxGcJEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227801;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1AGv1lmgPc6hmaHq/ZW0A2yRYR7QckGBtBZIjf+rkPo=;
	b=tfksgs9IHbJtGowR3UCFgJZIgfk/fNms1RHSYXDU5RVXv1YLyHxCG+e+cbbE+OvOIO/F
	 owo2P5oSjlu3ZgJ+EHhRUSB72CEeypjHMc5K4h1S6ovf+wNVUC2LBIGR60kHfiyI3ScJ4
	 7ygs5f2UDBskFHRzFLvXP/u8fDQOUgWu5Eh6slusPgld1gOH7JlJF2ByuPx4Q9DKIfDWi
	 gMueINIyNdMXn5Faj0PmG5EsCaeSU7Cs9zPL4UU9a37BOJZxWKsmGWJ0qjMgKCmJz3Dgg
	 rvyRdX4MXjNfBIIAgCKVDu+X3qPQEOLzY9oyI4NZxGmlCokRRh7JnI4gcdGjCPzP2fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWD1rVv6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AkQEIizr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D7BB606A322
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 16:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D7BB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWD1rVv6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AkQEIizr
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQCFY038649
	for <linux-pm@vger.kernel.org>; Wed, 2 Dec 2026 16:09:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1AGv1lmgPc6hmaHq/ZW0A2yRYR7QckGBtBZIjf+rkPo=; b=NWD1rVv6P/oRBUyV
	cTKe4t+awjHDsPxRdwAIrxUs6OoBVpnMAvtGVHvhPXuXB0Lctyk7RmNpAU0VCC7A
	MkGd22U9tqAxIm/ccnWTW6l/Ls7B5CVOmfpghf9SRjiTfIZK6fMF0Ja1Dypjdrw0
	w7ICTWDGbbLZn9KL8vxJaR/tydReEJ12B/BMcaYEKZ9A3DRfbRHv8F64IOE8mIy2
	8gvTDzFfYV1gm4/5efWF4DaQEk2M1PUrubGERwIWNYNhPSYlJxXv5CjZ7hTFLmvJ
	dS6c/8h509EKjz+phN9kkRfucna7pyLbgO/ifQ8oh15Zi51agASAak7qMN0Vv/Yk
	vLNMhg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx1fk5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 16:09:58 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso11357299a91.2
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 08:09:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796227797; cv=none;
        d=google.com; s=arc-20260327;
        b=iIordLmXYjMK6mncAOa7UgRSbYII7apbVIboumL5wrz3iscFlWZ7pcSyg/lbcp4t38
         a2r8+q06n7/Ch41jcFc0TRHXQcGlvIAHXN60rRQnYrrqp+Z6DgIkfel67z7Lwz3Ro6aG
         vgnYuUUAMJ/gZfeYt8qg8IiiVnBJa3fxFHI1/e7SdTyetn0q1Hobr0lyHvs9kKYFpcdL
         gXY7UgYKCH3wYQqSoMpCuubyWiWGy4NADNlbCoDg1+szUi/W20uytXNhggjtrxPPIMCh
         hnDZMURBUM4SISAkX6H6m/orXQJXTwVQoelzghhJRZu46wghOmwDQ46x62hgU6SB9X0I
         narA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1AGv1lmgPc6hmaHq/ZW0A2yRYR7QckGBtBZIjf+rkPo=;
        fh=FUhrKyp5zb9Bg9YWzAqpt0A0ApSQDmXCU2RsyTorBHc=;
        b=eKpzfnVhGE1QYfjFi+a9SGT2XdyXeuS1AMS10eoPy4ejsUoTHtaf9pQPv3TvkNQGfS
         SbHRNzTx0mhAHihR/44mECi3tYwOJ9cXGej0bMy0vMYFRYXXThUU86Ry1phekn5DOu/0
         ORtDOtSqzQC2GmCsslnGQ6wBJSxrTuxpVtTbb4wIebE/0td0N5Rk4i3AeDK5UNVpIcNX
         bt2CwC/eTCfPaHixWLk8cafEnvZla4ayLJYyyz0/+BUxNV/rtGNHLnlEJoso6Tl/s++p
         VqqAusDq9tE8edl3kklmXcpc4YmP0IOGNXebVgTDGTVhEEm4tRXnwaDDJZBK8fJMylFj
         R9/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796227797; x=1796832597; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1AGv1lmgPc6hmaHq/ZW0A2yRYR7QckGBtBZIjf+rkPo=;
        b=AkQEIizrP02QImnNQwH8JN1OIjiDuqpVlR6GFi71Dec2mu2Aiycv7wkJ/dqLcPgQl2
         /263OtuJ5Xa74WL4qm6TNxOh+extLP5jLifdeUz3OX45m0JO9qB5wks9UrfpdH1XB2cQ
         Tut9PYv39zVd7EmJciqs7NMime3b3MgjB6TgF+GKdvizt1FTi/A9PQKG/hJ5aidPECEl
         vMRtfC7jpREVwGv8vUnq5QQq2H/F36VdnpZ0R0LvTkR+gebsJ2TajAAKH78nqpOtcxn0
         PFccE6y6cfjCY7t4A8FRQ1BJNcawtJMkhprKZEU4exnUZ+iH3etc79B3bGLXdgJYCE5P
         WXSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227797; x=1796832597;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1AGv1lmgPc6hmaHq/ZW0A2yRYR7QckGBtBZIjf+rkPo=;
        b=N5ceZxalhKYXqjj4TIMYnquoMpn+bYNm21EdelJ/4aFmwgb8eUf8bS2Nm/ijWc5g83
         Rz5PVto8Q6k03sniakOlvC3uBcy96C4+mz7aoADdq0GHzUAqE+g39jemt/eU5jRD5UW2
         8sZ3lfnj9RcbaSvJ1tyFsoQ+VQfJwGLEWjlPCDGFQZeuY69sMDeDzp4NZDJY+AgpoxQR
         6xKzzbQQ0ZNhsfQgWqjdx05CKr+Qu8vXX0UgBK0cT+EnBIVaSm3i9tNszD9pi6/Qzzda
         RmuNtR9NeCLv+5kntxJPP1Om0xSkBJxQSxqKe0hpmVzsBYloaXdLYs/15egTJhjwoG94
         rI3w==
X-Forwarded-Encrypted: i=1; AL+hErElEjqmRzEycyzjCyETRvHSEJeEiul2I2Mnst/3s2OeSDuHGXreyCyeIYHUELMxOwA7xFfqVFwLgA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8zDk+HGxV1I9PGmfV8uVkobfNJOT8hj9m2ksjljA+ZGog3Y2ck
	U9FR92x7JEaN3pbd/lRLNtyZEUJsX/AzKy6nez3MuwLC4Z3VSnu1YYPPuZq4ekiLmlFKUsuetDw
	4go9bWuQ84V/5q0IhTaxsRW+RLl1vg/v/jnzAyDET+WcXZ517DzZ7BSgt3CdZgidxqrbhhqRnz1
	C46S01Y3iZWVO5xrrqJONDPxZmtvSXISOxln8egZSVb868
X-Gm-Gg: AZFdTZfrfaczgur09wwpyRZyzn9JEKQ0n8GDc28nkgACY+Bw2/amaT32golfeSdVVCp
	S+alRTO+Sar3OqbL14BupBo6FGY4vRHu6x+js2ATdwUyOI1hP64AJXVRU2Q1Ra518kLiaOAtGIo
	p7cb9QjBBFU4fZBRnHBIlxGcoVK29g0ZGV7b2xp05G/TVYlVhPJSubwM08fA==
X-Received: by 2002:a17:90b:3890:b0:3aa:548f:eb77 with SMTP id 98e67ed59e1d1-3b41c97deecmr42090812a91.56.1796227796586;
        Wed, 02 Dec 2026 08:09:56 -0800 (PST)
X-Received: by 2002:a17:90b:3890:b0:3aa:548f:eb77 with SMTP id
 98e67ed59e1d1-3b41c97deecmr42090776a91.56.1796227796018; Wed, 02 Dec 2026
 08:09:56 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
In-Reply-To: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:09:44 +0100
X-Gm-Features: Aa3M54oBfUBoCNNPLQeGg1KuuUd7YdYJwSaY76LMikL641nMoorFyhq0I3yihsg
Message-ID: <CAPx+jO9+5r-1Qes+euXM+vJY8MhT0dMhw-vYj=Z59KONjj0f2Q@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: core: connect consumer with supplier via device link
To: Yixun Lan <dlan@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Icenowy Zheng <uwu@icenowy.me>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
        spacemit@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b1042d6 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=bC-a23v3AAAA:8 a=VwQbUJbxAAAA:8
 a=nlZyq_OYU-uaVmQewFEA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: UrxSm-VWkNTDAcvrvSNCCVZrVldq8iMH
X-Proofpoint-ORIG-GUID: UrxSm-VWkNTDAcvrvSNCCVZrVldq8iMH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NCBTYWx0ZWRfX9pe7ubywMVWH
 WOWHham+GY+0fcNGiq9IPJ17ZgNj+VEm7CuXwUrSx9FO+4JRJRKPHHsvZsIdx0mIJSrwsBvDrD4
 reWgVIdDqjJO1CDcyAZwVRuz2e8MLp8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NCBTYWx0ZWRfX28SArD5BhLJb
 hOtkkUyhtNee5mPs9M/8J0r2PznMbZjSF2jPPt478ukvr26jEpD4iHnnFxw0PR/J99PMqVC2VK5
 KToB2XqIn9K7XS0BDboIdA4J9PvBqWGpL8l6y0BhzL2L0N2HHVOn0U1aa61nQUkIe5M74itSV/e
 QLvD2sKHda5DvSEECzNjwH1fYtky73DME6r4MtoDtAmPtTXRNZNnkfs9aIA2z7ikX4kJI9avM/r
 nmEPf8iHV6u2/pvIEGEG7RmtCCqBimgXJe94hKI2jZCf03+zK3PGLNMgY21LhCl/UMIEIYOOK7t
 MBHBRlMokCx3oEkdI0ztQqV6Y7kcGGWrabLzdskSNCioBrFYyvDsYh5TMHuyeW3KBX3/8CMCkdW
 xJAwUlUChop8XyKbLWwJSCrOJDKxn5nxXTcZSMCr2/31jGhmvDb9NE0LOv3Fb/SmCfrWEYLM+04
 Yy3GliCwhA6sV838R8g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020064

On Thu, Nov 12, 2026 at 8:45=E2=80=AFAM Yixun Lan <dlan@kernel.org> wrote:
>
> Connect downstream Power Domain consumer with the supplier through
> the device link API, So when the pmdomain driver is unloaded or unbinded,
> the consumer can be automatically notified and purged gracefully.
>
> Signed-off-by: Yixun Lan <dlan@kernel.org>

Okay, it seems like there are some use cases that justify us to
continue with this patch.

However, there is a problem with the code, see below.

> ---
> The power domain drivers under pmdomain subystem suffer fom
> the problem that unable to notify the downstream consumer with
> module unload or unlink event, left with stale sysfs interface.
>  Curently, the solution is a) use builtin_platform_driver() API
> to disable the module unloading b) adding suppress_bind_attrs flag
> to disable the unlink interface, which prevent it from being
> triggered from user space.
>
> Take spacemit K3 platform [1] for example, without this patch,
> Removing spacemit_pm_domains module will trigger a failure to
> remove power domain, access pm_genpd_summary will result an
> kernel oops, See detail log below
>
> domain                          status          children        performan=
ce
>     /device                         runtime status                  manag=
ed by
> -------------------------------------------------------------------------=
-----
> lcd1                            on                              0
>     cac88000.dp                     unsupported                 0        =
   SW
> lcd0                            off-0                           0
> audio                           on                              0
> gpu                             on                              0
>     cac00000.gpu                    active                      0        =
   SW
> vpu                             off-0                           0
>
> gpu  lcd1  pm_genpd_summary
>
> (gpu and lcd1 isn't clean up)
>
> [  181.353671] spacemit_pm_domains spacemit_ccu.k3-apmu-pmdomain.3: faile=
d to remove domain gpu: -16 - state may be inconsistent
> [  181.353889] PM: genpd_remove: unable to remove lcd1
> [  181.353896] spacemit_pm_domains spacemit_ccu.k3-apmu-pmdomain.3: faile=
d to remove domain lcd1: -16 - state may be inconsistent
>
> [  206.228045] CPU: 5 UID: 0 PID: 2560 Comm: cat Not tainted 7.3.0-rc12 #=
81 PREEMPTLAZY
> [  206.238002] Hardware name: SpacemiT K3 Pico-ITX (DT)
> [  206.243027] epc : summary_show+0xaa/0x308
> [  206.247081]  ra : summary_show+0x264/0x308
> [  206.251224] epc : ffffffff809f50fa ra : ffffffff809f52b4 sp : ffffffc6=
01273a80
> [  206.258542]  gp : ffffffff82333b98 tp : ffffffd601d5ec80 t0 : ffffffff=
80026b38
> [  206.265859]  t1 : ffffffd6092d3cb0 t2 : ffffffff81601810 s0 : ffffffc6=
01273b10
> [  206.273177]  s1 : ffffffd601b92470 a0 : ffffffd601b92588 a1 : 00000000=
0000000a
> [  206.280494]  a2 : ffffffd609ae8000 a3 : 0000000000000000 a4 : ffffffd6=
01d5ec80
> [  206.287811]  a5 : 0000000000000000 a6 : ffffffffffffe000 a7 : 00000000=
00000000
> [  206.295128]  s2 : ffffffd6092d3cb0 s3 : ffffffd601b92470 s4 : ffffffd6=
01b94040
> [  206.302447]  s5 : 0000000000000000 s6 : 0000000000000003 s7 : ffffffff=
8221e3a8
> [  206.309764]  s8 : 0000000000000001 s9 : ffffffff8172b8c8 s10: 00000000=
00000004
> [  206.317082]  s11: 0000000000000000 t3 : 000000000000017a t4 : 00000000=
00000002
> [  206.324399]  t5 : 0000000000000000 t6 : ffffffd609ae7178 ssp : 0000000=
000000000
> [  206.331804] status: 0000000200000120 badaddr: 0000000000000010 cause: =
000000000000000d
> [  206.339829] [<ffffffff809f50fa>] summary_show+0xaa/0x308
> [  206.345206] [<ffffffff804b67f8>] seq_read_iter+0xe0/0x390
> [  206.350671] [<ffffffff804b6b86>] seq_read+0xde/0x158
> [  206.355697] [<ffffffff8063dee4>] full_proxy_read+0x54/0x88
> [  206.361250] [<ffffffff8047a03e>] vfs_read+0xae/0x380
> [  206.366275] [<ffffffff8047adc2>] ksys_read+0x6a/0xf0
> [  206.371301] [<ffffffff8047ae68>] __riscv_sys_read+0x20/0x30
> [  206.376944] [<ffffffff8101fa6a>] do_trap_ecall_u+0x19a/0x518
> [  206.382674] [<ffffffff81033acc>] handle_exception+0x16c/0x178
> [  206.388503] Code: 0a13 c00a 4c05 4b0d 3783 540a 3823 f804 3423 f804 (6=
b9c) 8552
> [  206.396050] ---[ end trace 0000000000000000 ]---
> Segmentation fault         cat /sys/kernel/debug/pm_genpd/pm_genpd_summar=
y
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> With this patch applied, either unload the module or trigger an
> unbind operation, the downstream gpu, lcd1 will exit gracefully
>
> or
>
> domain                          status          children        performan=
ce
>     /device                         runtime status                  manag=
ed by
> -------------------------------------------------------------------------=
-----
>
> Link: https://patch.msgid.link/20261108-04-k3-pm-support-v3-0-b9dc0857039=
b@kernel.org [1]
> ---
>  drivers/pmdomain/core.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index 964e44c2f78f..870fc8083bca 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -3543,6 +3543,8 @@ static int __genpd_dev_pm_attach(struct device *dev=
, struct device *base_dev,
>                 return -EPROBE_DEFER;
>         }
>
> +       device_link_add(dev, &pd->dev, DL_FLAG_AUTOREMOVE_CONSUMER);

To properly track the consumer, we need to use base_dev instead of
dev, as dev may be the virtual device that is created when attaching
by genpd_dev_pm_attach_by_id().

> +
>         return 1;
>
>  err:
>
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261112-01-pm-device-link-9fdd0fe59a49
>
> Best regards,
> --
> Yixun Lan <dlan@kernel.org>
>

Other than the above, this looks good to me!

Kind regards
Uffe
