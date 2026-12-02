Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796212602;
	b=mpznnPWCqOjDQ/kYOlLGvvORvkxbR13KgWIF0isL3aGSyX+XmG8+mmWs5IuaCTsr90qB
	 rCfXNPWgkr88vAzCZkaQpWpvPQjkPFY0VSpXadMfhXBxrCvexldMBbocwXQx+fzj0l/uz
	 9yiV3i+2hToG2DhDqPg3hYBTtT3GbTYpxgATP1tGc923TrxoqfqbBtqYQJTBJizgQGk1V
	 4kdJyyRxotkgSDF7TzYzthG30RsWGbHE5Um/Z9rXQ57D1RDeYhLE4H6HmkRt7WKHXHZHd
	 epj9PbeDeSKxQv9Bf0tsTaoN9Ql2Mbo81HeHGDGYv5SYaHpGgrkVUdhm8v9S+GRV1Pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212602;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dftKm73RqrGB7t0XRsKOyO/E3ZbxALYcTyeGbriqLN0=;
	b=5CTCrrVVeS1UmVJYs3E4uV5NwpRUDs1wUBNHOlgcuzJ9qGZbYA3cD60TuK9RPaktAret
	 ux4Psf6K/yD+99ehpgnx8tccZEqIr6Gr1EH5whst6Ba5PCOP7AnpbVoZB5p0/Advm3ct4
	 ticiLckBuW0yxWWpv0LQMN/CTq4XuvMvVWp0jmhacxQLB8Vtj8ds90yNxTOtE6AIEpuCG
	 Uv/KIyEjAacbgmjCT6bxKnRddKgv/MAb68Ybis/pMUmqFm5OFdx28bu6VOmnsp+js/dvC
	 0FGcP70p2khauna9fvp0B4iKRCFIekwLDfMA351DsRHZGnSH61/xrHXo0Hp+cEWJWIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QmIi1SeK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwjIblnK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B8D2606A323
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 11:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B8D2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QmIi1SeK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwjIblnK
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B5BEW2144150
	for <linux-pm@vger.kernel.org>; Wed, 2 Dec 2026 11:56:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dftKm73RqrGB7t0XRsKOyO/E3ZbxALYcTyeGbriqLN0=; b=QmIi1SeKoQ3tKITw
	1KMX1zV0gWzSBAylvi2BFbrcKmnav9qHlPjVCxrhPgqRQ1Ej3qe2CNhahdIsUlq9
	IbdeyyoNIo7Oeu5Xx8G3eVXzC3Y2aTrk3oYhDhRSugYjHav9JbqT0OVpnYCFvf2E
	OXAF9TVsAwpTiA79K5VpN8Xzb5GJEV27Fv7FXdu7GRMRULHq1jSih0v4RhztdGjf
	8MJNBlsqFUHCEWylBoYpMm+P2CbBKPt63H24nfyuqg1zoiI/fx6GImVPTZlOm1mz
	7lXASnihAbLKvAwoijFEHJ67RAHy0KVBH5HOg7u4ta9JMdTobANZYniHqutqL0Ol
	r0tYaA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56g5en-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 11:56:39 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso6253722a91.2
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 03:56:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796212599; cv=none;
        d=google.com; s=arc-20260327;
        b=kaBpKD25Xnc1KrwwlfIc0pgZENCxxfEgmTi9/K84qUysEDBi3rEcymBhbsefcjedZt
         p4PQk0wgti8w+zyuZN8Fvf60HcRxR6+lBszMKzJpa1EKJ1N2U2b3TcWfBulbcA+ZzcqB
         a1OA4Q8kS2HbpaGkvNYb+fZNgNdpsoaHuA3csXceCnwnMhWF7xAXjev7FC6j8gQWWH2y
         6Nb1UXfb42jeXNV3xJbrqdkEGIFmNsXWJ9nljKGPKa0bbArO24xCEimmuBBSY434Foja
         kTKNQV3zGcyOly6qed2L3KJRXOAWxe/rukOudYZro1e/482sSbqQ2wPqLIWO2htmsLlt
         Jp8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dftKm73RqrGB7t0XRsKOyO/E3ZbxALYcTyeGbriqLN0=;
        fh=Izi2ry0etmv5Ae16rN0Dsztsg5pX/JHo80utcgWnryk=;
        b=ctUmZn61G4vu6VmHM1lI+8f0cibVx5ocAPRDjpNqx27oaMhA9iWcZu+9utlla1nRbr
         XnV5I6kHQlaHMSiEX2TlZppWJgJZOgkP7jIWqs3tb2LPQUjxtS7tQmHPnFLu86OKoHCU
         8+evKK2MtU+zNCWa+BhSM6gSDWsIZfCB+malCoxy9sf2gyi9LWQe9WdCABg9nCKy67tK
         yNIetqKjojxi6bL895xehet/TDNLyjKSehPrasdN3T0w57//ylFnffbC17kREPziO4r2
         98WUWPnd1wmVHyG1p8/Xq1uimfX15R8jClYE2F/RRS1aNucJMQ/ofeN+/DAFpHCsjkpj
         QQ7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796212599; x=1796817399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dftKm73RqrGB7t0XRsKOyO/E3ZbxALYcTyeGbriqLN0=;
        b=LwjIblnKNwtuAu6N7GLOXlG7fnl1yIO8zBoKhsADRVMW18sPxflgqwGBZH7hANL3x4
         3ioe7T2fTfTBb+jUkP0Bdz/KVQlnNfNjMmGtbI66w/rG+hC6Gnqka0BRHsDFPc8ckb70
         Z9XC6haLeCZPkODt6hrVdFDvNw4iitN2rzrveJ9UKTyy0wUgx7Htn5ZfV4VvYkDX4AO3
         hhYY0ChnHG2kKfwQIljW1lMvRLcSd++QxBFd5OJUO/ga8/aeB1b22YKgWQJ2xFZyVnRf
         f3C7jQy4hrqzzDWLAymGxvrGL+wREmbHz9na13FbQ5oE0/gmsCm9wVb/Keseij8OSu+M
         5ltg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212599; x=1796817399;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dftKm73RqrGB7t0XRsKOyO/E3ZbxALYcTyeGbriqLN0=;
        b=Kn31hr7+xHDiuvDNNrkm77ndrK3iGUunpi9/miIxr5d5Sk/ohxPdjsvpMtW4v0yxVt
         fgftA5MrTpcwm5bV6rhHvr3Q41UQlLPvLBpjdFwZwPJ7fPMqMucMOU/vWBB+VLmSdSPm
         4ia1JMbB69QCuqG2TwYDgaJFgN8U7TIBTBegJpHKQFTpiC0cepOI+xgK/2VmZAHqjZ2/
         MlLm77q1w7/r60kpSSW3b6dsbxy4BsXElWyb+dbtz/bZ4J03qLCRKjnRPKr2YPUOZW5a
         ekdSGzGlEqIVBsuxqX7AbDlh3xoZuKVbfDAWXLUYjXX065ApSlvtiv7GNOXQtKR4wmag
         gvkg==
X-Forwarded-Encrypted: i=1; AL+hErHdpH5soTczNRhqTZtBifs0bLXVSdevkmmlQbWbzgmEDPt3IW8dgC194FqA8sZom/yZtzLRjeWGvw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8GWZdXotVzcq9MThxIRgd56Kha0G9Uodcy5J1fy6E4hXI+3av/
	jPr6mfq8Q6+NUcWJui6kNYvRqsAw5hGMP0H/NCdA8/kQKoBteY3BhunJm9s3HS67jaGsTGeQDst
	kABjgPX8gg4SEOonsIPEV6xVeIR5skUbcLWgxDeDiMvclZ3vdJInx1a/WkNL3mCHHO0Jb1XLiFf
	Vcb6Ht2ktZHrbLrzpIiILSOlqhgylHR10MKaDE
X-Gm-Gg: AZFdTZcJ7VZzN58fh8g4UT/me4NFMDoxsXlkcagl7viNoeUolFR929W5I1HwIGreOKH
	xUvdWdm0IbWazBw1hW1NwKz3CUPUZ3MgFwWmj+RmmGplmw4WqEBaZIozvwjc9NIqg9pkdOAR0SH
	oP1mLz/UOwPcwy/y4TH/c4z3j2S6drZXDngLf5LL71YDz63QKT3llGb0V8lw==
X-Received: by 2002:a17:90b:3e8a:b0:3b5:8d10:28b2 with SMTP id 98e67ed59e1d1-3b58d102a71mr7852198a91.44.1796212598491;
        Wed, 02 Dec 2026 03:56:38 -0800 (PST)
X-Received: by 2002:a17:90b:3e8a:b0:3b5:8d10:28b2 with SMTP id
 98e67ed59e1d1-3b58d102a71mr7852171a91.44.1796212597852; Wed, 02 Dec 2026
 03:56:37 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-ux500-epod-regulator-removal-v3-1-9778bff59110@kernel.org>
In-Reply-To: <20261202-ux500-epod-regulator-removal-v3-1-9778bff59110@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:56:25 +0100
X-Gm-Features: Aa3M54qBx2MQEFbL9VwtMjRn8twQ_PII-ePzaLHOzYC9LY0U-ZRPgv2qf2OmfGo
Message-ID: <CAPx+jO_gxYwqMmdWzQVYBApTzDrSsg+N80oBX-HWT7jTiGDASw@mail.gmail.com>
Subject: Re: [PATCH v3] mfd/regulator: db8500-prcmu: Remove EPOD regulators
To: Linus Walleij <linusw@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Mark Brown <broonie@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
        mfd@lists.linux.dev, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfX/Alo+UV17XgZ
 pBzdG1WZXQkBeOVTmt8eUTTC8OI0dR7iQcfYv+0a/98akh3CQfKHuAv0sEq68jllD5wsyGRsq/9
 gFcrjuFGbwvwOXZ0BUDWw6jyeS3C3j5h5614fl4QCzLKQttJU7SNHGLJbMeV/0h8ubo+gEvoKre
 ZdC/fYBG1fUvV9/SYKEORddPHJhXKCc42ARuLMoZILD4B/z97mO0DM74A9KhtkDxf1cyT12xvdu
 Kb5XIWom+bW08JhIX6R+hJgDU5j7uRePXEEAXg+KgPNRK3NFe/kL1jqk+LaxpRDEGlM6BjQjRjr
 u/8HEktb9WL0/U7xD+y753v742TsSocV/CMSbWB0R9H1pJK4zUT155c5m7oIxPhJmpVY3JvXAg+
 GWz1G8t+S8SI9gfGrSAt+vas++93R7D4nhkq5yGUB/j1B6TVtVXkcfWNKRG7c38WruxEQKCQZHn
 X3VUFEgGE8uZ8y5NJcw==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b100777 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=bC-a23v3AAAA:8 a=VwQbUJbxAAAA:8 a=THCAyMpEAAAA:8
 a=lCjIaNqyZs2VjX_mlEoA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=FO4_E8m0qiDe52t0p3_H:22 a=f-k5L-8_opSuh5aoZQdv:22
X-Proofpoint-GUID: suG0PPrENLaNt7ls3kRvDBG9Rq0V2jNm
X-Proofpoint-ORIG-GUID: suG0PPrENLaNt7ls3kRvDBG9Rq0V2jNm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfX1UcDp+Gz+043
 zRX5AHAYBnH5yyFbGMUq7/BS5icyR7LjKQoLvyzW8gUdp5HQLle66rWJNhadINAe52C6b8XUhFZ
 aPf+EgSgwdei93exEqrr24i6tzoFiMA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020047

On Wed, Dec 2, 2026 at 11:05=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:
>
> Remove the obsolete DB8500 PRCMU regulator drivers.
>
> Drop the regulator build hooks and the db8500-prcmu-regulators MFD
> cell now that EPODs are power domains.
>
> Acked-by: Mark Brown <broonie@kernel.org>
> Signed-off-by: Linus Walleij <linusw@kernel.org>

Nice!

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe

> ---
> Let's just merge this, it is ACKed and prerequisites are in place
> in the powerdomain subsystem.
> ---
> Changes in v3:
> - Rebased on for-mfd-next.
> - Drop the stale REGULATOR_DB8500_PRCMU select from the Ux500 Kconfig.
> - Link to v2: https://patch.msgid.link/20261127-ux500-epod-regulator-remo=
val-v2-1-0ccab0f430fd@kernel.org
>
> Changes in v2:
> - Rebased on for-mfd-next.
> - Link to v1: https://patch.msgid.link/20261115-ux500-epod-regulator-remo=
val-v1-1-f550c95dfa9c@kernel.org
> ---
>  arch/arm/mach-ux500/Kconfig            |   1 -
>  drivers/mfd/db8500-prcmu.c             | 239 ----------------
>  drivers/regulator/Kconfig              |  11 -
>  drivers/regulator/Makefile             |   2 -
>  drivers/regulator/db8500-prcmu.c       | 501 ---------------------------=
------
>  drivers/regulator/dbx500-prcmu.c       | 155 ----------
>  drivers/regulator/dbx500-prcmu.h       |  55 ----
>  include/linux/regulator/db8500-prcmu.h |  38 ---
>  8 files changed, 1002 deletions(-)
>
> diff --git a/arch/arm/mach-ux500/Kconfig b/arch/arm/mach-ux500/Kconfig
> index c18def269137..fa3b0992d1a1 100644
> --- a/arch/arm/mach-ux500/Kconfig
> +++ b/arch/arm/mach-ux500/Kconfig
> @@ -26,7 +26,6 @@ menuconfig ARCH_U8500
>         select PL310_ERRATA_753970 if CACHE_L2X0
>         select PM_GENERIC_DOMAINS if PM
>         select REGULATOR
> -       select REGULATOR_DB8500_PRCMU
>         select REGULATOR_FIXED_VOLTAGE
>         select SOC_BUS
>         select RESET_CONTROLLER
> diff --git a/drivers/mfd/db8500-prcmu.c b/drivers/mfd/db8500-prcmu.c
> index cdfcbeb2a88c..f85901f47a97 100644
> --- a/drivers/mfd/db8500-prcmu.c
> +++ b/drivers/mfd/db8500-prcmu.c
> @@ -34,8 +34,6 @@
>  #include <linux/mfd/core.h>
>  #include <linux/mfd/db8500-prcmu.h>
>  #include <linux/mfd/abx500/ab8500.h>
> -#include <linux/regulator/db8500-prcmu.h>
> -#include <linux/regulator/machine.h>
>  #include "db8500-prcmu-regs.h"
>
>  /* Index of different voltages to be used when accessing AVSData */
> @@ -2704,249 +2702,12 @@ static void init_prcm_registers(void)
>         writel(val, (PRCM_A9PL_FORCE_CLKEN));
>  }
>
> -/*
> - * Power domain switches (ePODs) modeled as regulators for the DB8500 So=
C
> - */
> -static struct regulator_consumer_supply db8500_vape_consumers[] =3D {
> -       REGULATOR_SUPPLY("v-ape", NULL),
> -       REGULATOR_SUPPLY("v-i2c", "nmk-i2c.0"),
> -       REGULATOR_SUPPLY("v-i2c", "nmk-i2c.1"),
> -       REGULATOR_SUPPLY("v-i2c", "nmk-i2c.2"),
> -       REGULATOR_SUPPLY("v-i2c", "nmk-i2c.3"),
> -       REGULATOR_SUPPLY("v-i2c", "nmk-i2c.4"),
> -       /* "v-mmc" changed to "vcore" in the mainline kernel */
> -       REGULATOR_SUPPLY("vcore", "sdi0"),
> -       REGULATOR_SUPPLY("vcore", "sdi1"),
> -       REGULATOR_SUPPLY("vcore", "sdi2"),
> -       REGULATOR_SUPPLY("vcore", "sdi3"),
> -       REGULATOR_SUPPLY("vcore", "sdi4"),
> -       REGULATOR_SUPPLY("v-dma", "dma40.0"),
> -       REGULATOR_SUPPLY("v-ape", "ab8500-usb.0"),
> -       /* "v-uart" changed to "vcore" in the mainline kernel */
> -       REGULATOR_SUPPLY("vcore", "uart0"),
> -       REGULATOR_SUPPLY("vcore", "uart1"),
> -       REGULATOR_SUPPLY("vcore", "uart2"),
> -       REGULATOR_SUPPLY("v-ape", "nmk-ske-keypad.0"),
> -       REGULATOR_SUPPLY("v-hsi", "ste_hsi.0"),
> -       REGULATOR_SUPPLY("vddvario", "smsc911x.0"),
> -};
> -
> -static struct regulator_consumer_supply db8500_vsmps2_consumers[] =3D {
> -       REGULATOR_SUPPLY("musb_1v8", "ab8500-usb.0"),
> -       /* AV8100 regulator */
> -       REGULATOR_SUPPLY("hdmi_1v8", "0-0070"),
> -};
> -
> -static struct regulator_consumer_supply db8500_b2r2_mcde_consumers[] =3D=
 {
> -       REGULATOR_SUPPLY("vsupply", "b2r2_bus"),
> -       REGULATOR_SUPPLY("vsupply", "mcde"),
> -};
> -
> -/* SVA MMDSP regulator switch */
> -static struct regulator_consumer_supply db8500_svammdsp_consumers[] =3D =
{
> -       REGULATOR_SUPPLY("sva-mmdsp", "cm_control"),
> -};
> -
> -/* SVA pipe regulator switch */
> -static struct regulator_consumer_supply db8500_svapipe_consumers[] =3D {
> -       REGULATOR_SUPPLY("sva-pipe", "cm_control"),
> -};
> -
> -/* SIA MMDSP regulator switch */
> -static struct regulator_consumer_supply db8500_siammdsp_consumers[] =3D =
{
> -       REGULATOR_SUPPLY("sia-mmdsp", "cm_control"),
> -};
> -
> -/* SIA pipe regulator switch */
> -static struct regulator_consumer_supply db8500_siapipe_consumers[] =3D {
> -       REGULATOR_SUPPLY("sia-pipe", "cm_control"),
> -};
> -
> -static struct regulator_consumer_supply db8500_sga_consumers[] =3D {
> -       REGULATOR_SUPPLY("v-mali", NULL),
> -};
> -
> -/* ESRAM1 and 2 regulator switch */
> -static struct regulator_consumer_supply db8500_esram12_consumers[] =3D {
> -       REGULATOR_SUPPLY("esram12", "cm_control"),
> -};
> -
> -/* ESRAM3 and 4 regulator switch */
> -static struct regulator_consumer_supply db8500_esram34_consumers[] =3D {
> -       REGULATOR_SUPPLY("v-esram34", "mcde"),
> -       REGULATOR_SUPPLY("esram34", "cm_control"),
> -       REGULATOR_SUPPLY("lcla_esram", "dma40.0"),
> -};
> -
> -static struct regulator_init_data db8500_regulators[DB8500_NUM_REGULATOR=
S] =3D {
> -       [DB8500_REGULATOR_VAPE] =3D {
> -               .constraints =3D {
> -                       .name =3D "db8500-vape",
> -                       .valid_ops_mask =3D REGULATOR_CHANGE_STATUS,
> -                       .always_on =3D true,
> -               },
> -               .consumer_supplies =3D db8500_vape_consumers,
> -               .num_consumer_supplies =3D ARRAY_SIZE(db8500_vape_consume=
rs),
> -       },
> -       [DB8500_REGULATOR_VARM] =3D {
> -               .constraints =3D {
> -                       .name =3D "db8500-varm",
> -                       .valid_ops_mask =3D REGULATOR_CHANGE_STATUS,
> -               },
> -       },
> -       [DB8500_REGULATOR_VMODEM] =3D {
> -               .constraints =3D {
> -                       .name =3D "db8500-vmodem",
> -                       .valid_ops_mask =3D REGULATOR_CHANGE_STATUS,
> -               },
> -       },
> -       [DB8500_REGULATOR_VPLL] =3D {
> -               .constraints =3D {
> -                       .name =3D "db8500-vpll",
> -                       .valid_ops_mask =3D REGULATOR_CHANGE_STATUS,
> -               },
> -       },
> -       [DB8500_REGULATOR_VSMPS1] =3D {
> -               .constraints =3D {
> -                       .name =3D "db8500-vsmps1",
> -                       .valid_ops_mask =3D REGULATOR_CHANGE_STATUS,
> -               },
> -       },
> -       [DB8500_REGULATOR_VSMPS2] =3D {
> -               .constraints =3D {
> -                       .name =3D "db8500-vsmps2",
> -                       .valid_ops_mask =3D REGULATOR_CHANGE_STATUS,
> -               },
> -               .consumer_supplies =3D db8500_vsmps2_consumers,
> -               .num_consumer_supplies =3D ARRAY_SIZE(db8500_vsmps2_consu=
mers),
> -       },
> -       [DB8500_REGULATOR_VSMPS3] =3D {
> -               .constraints =3D {
> -                       .name =3D "db8500-vsmps3",
> -                       .valid_ops_mask =3D REGULATOR_CHANGE_STATUS,
> -               },
> -       },
> -       [DB8500_REGULATOR_VRF1] =3D {
> -               .constraints =3D {
> -                       .name =3D "db8500-vrf1",
> -                       .valid_ops_mask =3D REGULATOR_CHANGE_STATUS,
> -               },
> -       },
> -       [DB8500_REGULATOR_SWITCH_SVAMMDSP] =3D {
> -               /* dependency to u8500-vape is handled outside regulator =
framework */
> -               .constraints =3D {
> -                       .name =3D "db8500-sva-mmdsp",
> -                       .valid_ops_mask =3D REGULATOR_CHANGE_STATUS,
> -               },
> -               .consumer_supplies =3D db8500_svammdsp_consumers,
> -               .num_consumer_supplies =3D ARRAY_SIZE(db8500_svammdsp_con=
sumers),
> -       },
> -       [DB8500_REGULATOR_SWITCH_SVAMMDSPRET] =3D {
> -               .constraints =3D {
> -                       /* "ret" means "retention" */
> -                       .name =3D "db8500-sva-mmdsp-ret",
> -                       .valid_ops_mask =3D REGULATOR_CHANGE_STATUS,
> -               },
> -       },
> -       [DB8500_REGULATOR_SWITCH_SVAPIPE] =3D {
> -               /* dependency to u8500-vape is handled outside regulator =
framework */
> -               .constraints =3D {
> -                       .name =3D "db8500-sva-pipe",
> -                       .valid_ops_mask =3D REGULATOR_CHANGE_STATUS,
> -               },
> -               .consumer_supplies =3D db8500_svapipe_consumers,
> -               .num_consumer_supplies =3D ARRAY_SIZE(db8500_svapipe_cons=
umers),
> -       },
> -       [DB8500_REGULATOR_SWITCH_SIAMMDSP] =3D {
> -               /* dependency to u8500-vape is handled outside regulator =
framework */
> -               .constraints =3D {
> -                       .name =3D "db8500-sia-mmdsp",
> -                       .valid_ops_mask =3D REGULATOR_CHANGE_STATUS,
> -               },
> -               .consumer_supplies =3D db8500_siammdsp_consumers,
> -               .num_consumer_supplies =3D ARRAY_SIZE(db8500_siammdsp_con=
sumers),
> -       },
> -       [DB8500_REGULATOR_SWITCH_SIAMMDSPRET] =3D {
> -               .constraints =3D {
> -                       .name =3D "db8500-sia-mmdsp-ret",
> -                       .valid_ops_mask =3D REGULATOR_CHANGE_STATUS,
> -               },
> -       },
> -       [DB8500_REGULATOR_SWITCH_SIAPIPE] =3D {
> -               /* dependency to u8500-vape is handled outside regulator =
framework */
> -               .constraints =3D {
> -                       .name =3D "db8500-sia-pipe",
> -                       .valid_ops_mask =3D REGULATOR_CHANGE_STATUS,
> -               },
> -               .consumer_supplies =3D db8500_siapipe_consumers,
> -               .num_consumer_supplies =3D ARRAY_SIZE(db8500_siapipe_cons=
umers),
> -       },
> -       [DB8500_REGULATOR_SWITCH_SGA] =3D {
> -               .supply_regulator =3D "db8500-vape",
> -               .constraints =3D {
> -                       .name =3D "db8500-sga",
> -                       .valid_ops_mask =3D REGULATOR_CHANGE_STATUS,
> -               },
> -               .consumer_supplies =3D db8500_sga_consumers,
> -               .num_consumer_supplies =3D ARRAY_SIZE(db8500_sga_consumer=
s),
> -
> -       },
> -       [DB8500_REGULATOR_SWITCH_B2R2_MCDE] =3D {
> -               .supply_regulator =3D "db8500-vape",
> -               .constraints =3D {
> -                       .name =3D "db8500-b2r2-mcde",
> -                       .valid_ops_mask =3D REGULATOR_CHANGE_STATUS,
> -               },
> -               .consumer_supplies =3D db8500_b2r2_mcde_consumers,
> -               .num_consumer_supplies =3D ARRAY_SIZE(db8500_b2r2_mcde_co=
nsumers),
> -       },
> -       [DB8500_REGULATOR_SWITCH_ESRAM12] =3D {
> -               /*
> -                * esram12 is set in retention and supplied by Vsafe when=
 Vape is off,
> -                * no need to hold Vape
> -                */
> -               .constraints =3D {
> -                       .name =3D "db8500-esram12",
> -                       .valid_ops_mask =3D REGULATOR_CHANGE_STATUS,
> -               },
> -               .consumer_supplies =3D db8500_esram12_consumers,
> -               .num_consumer_supplies =3D ARRAY_SIZE(db8500_esram12_cons=
umers),
> -       },
> -       [DB8500_REGULATOR_SWITCH_ESRAM12RET] =3D {
> -               .constraints =3D {
> -                       .name =3D "db8500-esram12-ret",
> -                       .valid_ops_mask =3D REGULATOR_CHANGE_STATUS,
> -               },
> -       },
> -       [DB8500_REGULATOR_SWITCH_ESRAM34] =3D {
> -               /*
> -                * esram34 is set in retention and supplied by Vsafe when=
 Vape is off,
> -                * no need to hold Vape
> -                */
> -               .constraints =3D {
> -                       .name =3D "db8500-esram34",
> -                       .valid_ops_mask =3D REGULATOR_CHANGE_STATUS,
> -               },
> -               .consumer_supplies =3D db8500_esram34_consumers,
> -               .num_consumer_supplies =3D ARRAY_SIZE(db8500_esram34_cons=
umers),
> -       },
> -       [DB8500_REGULATOR_SWITCH_ESRAM34RET] =3D {
> -               .constraints =3D {
> -                       .name =3D "db8500-esram34-ret",
> -                       .valid_ops_mask =3D REGULATOR_CHANGE_STATUS,
> -               },
> -       },
> -};
> -
>  static const struct mfd_cell common_prcmu_devs[] =3D {
>         MFD_CELL_NAME("db8500_wdt"),
>         MFD_CELL_NAME("db8500-cpuidle"),
>  };
>
>  static const struct mfd_cell db8500_prcmu_devs[] =3D {
> -       MFD_CELL_OF("db8500-prcmu-regulators", NULL,
> -                   &db8500_regulators, sizeof(db8500_regulators), 0,
> -                   "stericsson,db8500-prcmu-regulator"),
>         MFD_CELL_OF("db8500-thermal",
>                     NULL, NULL, 0, 0, "stericsson,db8500-thermal"),
>  };
> diff --git a/drivers/regulator/Kconfig b/drivers/regulator/Kconfig
> index 83a76b78e58c..5de063ef7abe 100644
> --- a/drivers/regulator/Kconfig
> +++ b/drivers/regulator/Kconfig
> @@ -408,17 +408,6 @@ config REGULATOR_DA9211
>           step down converter 12A or 16A DC-DC Buck controlled through an=
 I2C
>           interface.
>
> -config REGULATOR_DBX500_PRCMU
> -       bool
> -
> -config REGULATOR_DB8500_PRCMU
> -       bool "ST-Ericsson DB8500 Voltage Domain Regulators"
> -       depends on MFD_DB8500_PRCMU
> -       select REGULATOR_DBX500_PRCMU
> -       help
> -         This driver supports the voltage domain regulators controlled b=
y the
> -         DB8500 PRCMU
> -
>  config REGULATOR_FAN53555
>         tristate "Fairchild FAN53555 Regulator"
>         depends on I2C
> diff --git a/drivers/regulator/Makefile b/drivers/regulator/Makefile
> index 6aabcc54382a..025a5ac55f8b 100644
> --- a/drivers/regulator/Makefile
> +++ b/drivers/regulator/Makefile
> @@ -48,8 +48,6 @@ obj-$(CONFIG_REGULATOR_DA9063)        +=3D da9063-regul=
ator.o
>  obj-$(CONFIG_REGULATOR_DA9121) +=3D da9121-regulator.o
>  obj-$(CONFIG_REGULATOR_DA9210) +=3D da9210-regulator.o
>  obj-$(CONFIG_REGULATOR_DA9211) +=3D da9211-regulator.o
> -obj-$(CONFIG_REGULATOR_DBX500_PRCMU) +=3D dbx500-prcmu.o
> -obj-$(CONFIG_REGULATOR_DB8500_PRCMU) +=3D db8500-prcmu.o
>  obj-$(CONFIG_REGULATOR_FAN53555) +=3D fan53555.o
>  obj-$(CONFIG_REGULATOR_FAN53880) +=3D fan53880.o
>  obj-$(CONFIG_REGULATOR_GPIO) +=3D gpio-regulator.o
> diff --git a/drivers/regulator/db8500-prcmu.c b/drivers/regulator/db8500-=
prcmu.c
> deleted file mode 100644
> index 751fe36580fa..000000000000
> --- a/drivers/regulator/db8500-prcmu.c
> +++ /dev/null
> @@ -1,501 +0,0 @@
> -// SPDX-License-Identifier: GPL-2.0-only
> -/*
> - * Copyright (C) ST-Ericsson SA 2010
> - *
> - * Authors: Sundar Iyer <sundar.iyer@stericsson.com> for ST-Ericsson
> - *          Bengt Jonsson <bengt.g.jonsson@stericsson.com> for ST-Ericss=
on
> - *
> - * Power domain regulators on DB8500
> - */
> -
> -#include <linux/kernel.h>
> -#include <linux/init.h>
> -#include <linux/err.h>
> -#include <linux/spinlock.h>
> -#include <linux/platform_device.h>
> -#include <linux/mfd/db8500-prcmu.h>
> -#include <linux/regulator/driver.h>
> -#include <linux/regulator/machine.h>
> -#include <linux/regulator/db8500-prcmu.h>
> -#include <linux/regulator/of_regulator.h>
> -#include <linux/of.h>
> -#include <linux/module.h>
> -#include "dbx500-prcmu.h"
> -
> -static int db8500_regulator_enable(struct regulator_dev *rdev)
> -{
> -       struct dbx500_regulator_info *info =3D rdev_get_drvdata(rdev);
> -
> -       if (info =3D=3D NULL)
> -               return -EINVAL;
> -
> -       dev_vdbg(rdev_get_dev(rdev), "regulator-%s-enable\n",
> -               info->desc.name);
> -
> -       if (!info->is_enabled) {
> -               info->is_enabled =3D true;
> -               if (!info->exclude_from_power_state)
> -                       power_state_active_enable();
> -       }
> -
> -       return 0;
> -}
> -
> -static int db8500_regulator_disable(struct regulator_dev *rdev)
> -{
> -       struct dbx500_regulator_info *info =3D rdev_get_drvdata(rdev);
> -       int ret =3D 0;
> -
> -       if (info =3D=3D NULL)
> -               return -EINVAL;
> -
> -       dev_vdbg(rdev_get_dev(rdev), "regulator-%s-disable\n",
> -               info->desc.name);
> -
> -       if (info->is_enabled) {
> -               info->is_enabled =3D false;
> -               if (!info->exclude_from_power_state)
> -                       ret =3D power_state_active_disable();
> -       }
> -
> -       return ret;
> -}
> -
> -static int db8500_regulator_is_enabled(struct regulator_dev *rdev)
> -{
> -       struct dbx500_regulator_info *info =3D rdev_get_drvdata(rdev);
> -
> -       if (info =3D=3D NULL)
> -               return -EINVAL;
> -
> -       dev_vdbg(rdev_get_dev(rdev), "regulator-%s-is_enabled (is_enabled=
):"
> -               " %i\n", info->desc.name, info->is_enabled);
> -
> -       return info->is_enabled;
> -}
> -
> -/* db8500 regulator operations */
> -static const struct regulator_ops db8500_regulator_ops =3D {
> -       .enable                 =3D db8500_regulator_enable,
> -       .disable                =3D db8500_regulator_disable,
> -       .is_enabled             =3D db8500_regulator_is_enabled,
> -};
> -
> -/*
> - * EPOD control
> - */
> -static bool epod_on[NUM_EPOD_ID];
> -static bool epod_ramret[NUM_EPOD_ID];
> -
> -static int enable_epod(u16 epod_id, bool ramret)
> -{
> -       int ret;
> -
> -       if (ramret) {
> -               if (!epod_on[epod_id]) {
> -                       ret =3D db8500_prcmu_set_epod(epod_id, EPOD_STATE=
_RAMRET);
> -                       if (ret < 0)
> -                               return ret;
> -               }
> -               epod_ramret[epod_id] =3D true;
> -       } else {
> -               ret =3D db8500_prcmu_set_epod(epod_id, EPOD_STATE_ON);
> -               if (ret < 0)
> -                       return ret;
> -               epod_on[epod_id] =3D true;
> -       }
> -
> -       return 0;
> -}
> -
> -static int disable_epod(u16 epod_id, bool ramret)
> -{
> -       int ret;
> -
> -       if (ramret) {
> -               if (!epod_on[epod_id]) {
> -                       ret =3D db8500_prcmu_set_epod(epod_id, EPOD_STATE=
_OFF);
> -                       if (ret < 0)
> -                               return ret;
> -               }
> -               epod_ramret[epod_id] =3D false;
> -       } else {
> -               if (epod_ramret[epod_id]) {
> -                       ret =3D db8500_prcmu_set_epod(epod_id, EPOD_STATE=
_RAMRET);
> -                       if (ret < 0)
> -                               return ret;
> -               } else {
> -                       ret =3D db8500_prcmu_set_epod(epod_id, EPOD_STATE=
_OFF);
> -                       if (ret < 0)
> -                               return ret;
> -               }
> -               epod_on[epod_id] =3D false;
> -       }
> -
> -       return 0;
> -}
> -
> -/*
> - * Regulator switch
> - */
> -static int db8500_regulator_switch_enable(struct regulator_dev *rdev)
> -{
> -       struct dbx500_regulator_info *info =3D rdev_get_drvdata(rdev);
> -       int ret;
> -
> -       if (info =3D=3D NULL)
> -               return -EINVAL;
> -
> -       dev_vdbg(rdev_get_dev(rdev), "regulator-switch-%s-enable\n",
> -               info->desc.name);
> -
> -       ret =3D enable_epod(info->epod_id, info->is_ramret);
> -       if (ret < 0) {
> -               dev_err(rdev_get_dev(rdev),
> -                       "regulator-switch-%s-enable: prcmu call failed\n"=
,
> -                       info->desc.name);
> -               goto out;
> -       }
> -
> -       info->is_enabled =3D true;
> -out:
> -       return ret;
> -}
> -
> -static int db8500_regulator_switch_disable(struct regulator_dev *rdev)
> -{
> -       struct dbx500_regulator_info *info =3D rdev_get_drvdata(rdev);
> -       int ret;
> -
> -       if (info =3D=3D NULL)
> -               return -EINVAL;
> -
> -       dev_vdbg(rdev_get_dev(rdev), "regulator-switch-%s-disable\n",
> -               info->desc.name);
> -
> -       ret =3D disable_epod(info->epod_id, info->is_ramret);
> -       if (ret < 0) {
> -               dev_err(rdev_get_dev(rdev),
> -                       "regulator_switch-%s-disable: prcmu call failed\n=
",
> -                       info->desc.name);
> -               goto out;
> -       }
> -
> -       info->is_enabled =3D false;
> -out:
> -       return ret;
> -}
> -
> -static int db8500_regulator_switch_is_enabled(struct regulator_dev *rdev=
)
> -{
> -       struct dbx500_regulator_info *info =3D rdev_get_drvdata(rdev);
> -
> -       if (info =3D=3D NULL)
> -               return -EINVAL;
> -
> -       dev_vdbg(rdev_get_dev(rdev),
> -               "regulator-switch-%s-is_enabled (is_enabled): %i\n",
> -               info->desc.name, info->is_enabled);
> -
> -       return info->is_enabled;
> -}
> -
> -static const struct regulator_ops db8500_regulator_switch_ops =3D {
> -       .enable                 =3D db8500_regulator_switch_enable,
> -       .disable                =3D db8500_regulator_switch_disable,
> -       .is_enabled             =3D db8500_regulator_switch_is_enabled,
> -};
> -
> -/*
> - * Regulator information
> - */
> -static struct dbx500_regulator_info
> -dbx500_regulator_info[DB8500_NUM_REGULATORS] =3D {
> -       [DB8500_REGULATOR_VAPE] =3D {
> -               .desc =3D {
> -                       .name   =3D "db8500-vape",
> -                       .of_match =3D of_match_ptr("db8500_vape"),
> -                       .id     =3D DB8500_REGULATOR_VAPE,
> -                       .ops    =3D &db8500_regulator_ops,
> -                       .type   =3D REGULATOR_VOLTAGE,
> -                       .owner  =3D THIS_MODULE,
> -               },
> -       },
> -       [DB8500_REGULATOR_VARM] =3D {
> -               .desc =3D {
> -                       .name   =3D "db8500-varm",
> -                       .of_match =3D of_match_ptr("db8500_varm"),
> -                       .id     =3D DB8500_REGULATOR_VARM,
> -                       .ops    =3D &db8500_regulator_ops,
> -                       .type   =3D REGULATOR_VOLTAGE,
> -                       .owner  =3D THIS_MODULE,
> -               },
> -       },
> -       [DB8500_REGULATOR_VMODEM] =3D {
> -               .desc =3D {
> -                       .name   =3D "db8500-vmodem",
> -                       .of_match =3D of_match_ptr("db8500_vmodem"),
> -                       .id     =3D DB8500_REGULATOR_VMODEM,
> -                       .ops    =3D &db8500_regulator_ops,
> -                       .type   =3D REGULATOR_VOLTAGE,
> -                       .owner  =3D THIS_MODULE,
> -               },
> -       },
> -       [DB8500_REGULATOR_VPLL] =3D {
> -               .desc =3D {
> -                       .name   =3D "db8500-vpll",
> -                       .of_match =3D of_match_ptr("db8500_vpll"),
> -                       .id     =3D DB8500_REGULATOR_VPLL,
> -                       .ops    =3D &db8500_regulator_ops,
> -                       .type   =3D REGULATOR_VOLTAGE,
> -                       .owner  =3D THIS_MODULE,
> -               },
> -       },
> -       [DB8500_REGULATOR_VSMPS1] =3D {
> -               .desc =3D {
> -                       .name   =3D "db8500-vsmps1",
> -                       .of_match =3D of_match_ptr("db8500_vsmps1"),
> -                       .id     =3D DB8500_REGULATOR_VSMPS1,
> -                       .ops    =3D &db8500_regulator_ops,
> -                       .type   =3D REGULATOR_VOLTAGE,
> -                       .owner  =3D THIS_MODULE,
> -               },
> -       },
> -       [DB8500_REGULATOR_VSMPS2] =3D {
> -               .desc =3D {
> -                       .name   =3D "db8500-vsmps2",
> -                       .of_match =3D of_match_ptr("db8500_vsmps2"),
> -                       .id     =3D DB8500_REGULATOR_VSMPS2,
> -                       .ops    =3D &db8500_regulator_ops,
> -                       .type   =3D REGULATOR_VOLTAGE,
> -                       .owner  =3D THIS_MODULE,
> -                       .fixed_uV =3D 1800000,
> -                       .n_voltages =3D 1,
> -               },
> -               .exclude_from_power_state =3D true,
> -       },
> -       [DB8500_REGULATOR_VSMPS3] =3D {
> -               .desc =3D {
> -                       .name   =3D "db8500-vsmps3",
> -                       .of_match =3D of_match_ptr("db8500_vsmps3"),
> -                       .id     =3D DB8500_REGULATOR_VSMPS3,
> -                       .ops    =3D &db8500_regulator_ops,
> -                       .type   =3D REGULATOR_VOLTAGE,
> -                       .owner  =3D THIS_MODULE,
> -               },
> -       },
> -       [DB8500_REGULATOR_VRF1] =3D {
> -               .desc =3D {
> -                       .name   =3D "db8500-vrf1",
> -                       .of_match =3D of_match_ptr("db8500_vrf1"),
> -                       .id     =3D DB8500_REGULATOR_VRF1,
> -                       .ops    =3D &db8500_regulator_ops,
> -                       .type   =3D REGULATOR_VOLTAGE,
> -                       .owner  =3D THIS_MODULE,
> -               },
> -       },
> -       [DB8500_REGULATOR_SWITCH_SVAMMDSP] =3D {
> -               .desc =3D {
> -                       .name   =3D "db8500-sva-mmdsp",
> -                       .of_match =3D of_match_ptr("db8500_sva_mmdsp"),
> -                       .id     =3D DB8500_REGULATOR_SWITCH_SVAMMDSP,
> -                       .ops    =3D &db8500_regulator_switch_ops,
> -                       .type   =3D REGULATOR_VOLTAGE,
> -                       .owner  =3D THIS_MODULE,
> -               },
> -               .epod_id =3D EPOD_ID_SVAMMDSP,
> -       },
> -       [DB8500_REGULATOR_SWITCH_SVAMMDSPRET] =3D {
> -               .desc =3D {
> -                       .name   =3D "db8500-sva-mmdsp-ret",
> -                       .of_match =3D of_match_ptr("db8500_sva_mmdsp_ret"=
),
> -                       .id     =3D DB8500_REGULATOR_SWITCH_SVAMMDSPRET,
> -                       .ops    =3D &db8500_regulator_switch_ops,
> -                       .type   =3D REGULATOR_VOLTAGE,
> -                       .owner  =3D THIS_MODULE,
> -               },
> -               .epod_id =3D EPOD_ID_SVAMMDSP,
> -               .is_ramret =3D true,
> -       },
> -       [DB8500_REGULATOR_SWITCH_SVAPIPE] =3D {
> -               .desc =3D {
> -                       .name   =3D "db8500-sva-pipe",
> -                       .of_match =3D of_match_ptr("db8500_sva_pipe"),
> -                       .id     =3D DB8500_REGULATOR_SWITCH_SVAPIPE,
> -                       .ops    =3D &db8500_regulator_switch_ops,
> -                       .type   =3D REGULATOR_VOLTAGE,
> -                       .owner  =3D THIS_MODULE,
> -               },
> -               .epod_id =3D EPOD_ID_SVAPIPE,
> -       },
> -       [DB8500_REGULATOR_SWITCH_SIAMMDSP] =3D {
> -               .desc =3D {
> -                       .name   =3D "db8500-sia-mmdsp",
> -                       .of_match =3D of_match_ptr("db8500_sia_mmdsp"),
> -                       .id     =3D DB8500_REGULATOR_SWITCH_SIAMMDSP,
> -                       .ops    =3D &db8500_regulator_switch_ops,
> -                       .type   =3D REGULATOR_VOLTAGE,
> -                       .owner  =3D THIS_MODULE,
> -               },
> -               .epod_id =3D EPOD_ID_SIAMMDSP,
> -       },
> -       [DB8500_REGULATOR_SWITCH_SIAMMDSPRET] =3D {
> -               .desc =3D {
> -                       .name   =3D "db8500-sia-mmdsp-ret",
> -                       .of_match =3D of_match_ptr("db8500_sia_mmdsp_ret"=
),
> -                       .id     =3D DB8500_REGULATOR_SWITCH_SIAMMDSPRET,
> -                       .ops    =3D &db8500_regulator_switch_ops,
> -                       .type   =3D REGULATOR_VOLTAGE,
> -                       .owner  =3D THIS_MODULE,
> -               },
> -               .epod_id =3D EPOD_ID_SIAMMDSP,
> -               .is_ramret =3D true,
> -       },
> -       [DB8500_REGULATOR_SWITCH_SIAPIPE] =3D {
> -               .desc =3D {
> -                       .name   =3D "db8500-sia-pipe",
> -                       .of_match =3D of_match_ptr("db8500_sia_pipe"),
> -                       .id     =3D DB8500_REGULATOR_SWITCH_SIAPIPE,
> -                       .ops    =3D &db8500_regulator_switch_ops,
> -                       .type   =3D REGULATOR_VOLTAGE,
> -                       .owner  =3D THIS_MODULE,
> -               },
> -               .epod_id =3D EPOD_ID_SIAPIPE,
> -       },
> -       [DB8500_REGULATOR_SWITCH_SGA] =3D {
> -               .desc =3D {
> -                       .name   =3D "db8500-sga",
> -                       .of_match =3D of_match_ptr("db8500_sga"),
> -                       .id     =3D DB8500_REGULATOR_SWITCH_SGA,
> -                       .ops    =3D &db8500_regulator_switch_ops,
> -                       .type   =3D REGULATOR_VOLTAGE,
> -                       .owner  =3D THIS_MODULE,
> -               },
> -               .epod_id =3D EPOD_ID_SGA,
> -       },
> -       [DB8500_REGULATOR_SWITCH_B2R2_MCDE] =3D {
> -               .desc =3D {
> -                       .name   =3D "db8500-b2r2-mcde",
> -                       .of_match =3D of_match_ptr("db8500_b2r2_mcde"),
> -                       .id     =3D DB8500_REGULATOR_SWITCH_B2R2_MCDE,
> -                       .ops    =3D &db8500_regulator_switch_ops,
> -                       .type   =3D REGULATOR_VOLTAGE,
> -                       .owner  =3D THIS_MODULE,
> -               },
> -               .epod_id =3D EPOD_ID_B2R2_MCDE,
> -       },
> -       [DB8500_REGULATOR_SWITCH_ESRAM12] =3D {
> -               .desc =3D {
> -                       .name   =3D "db8500-esram12",
> -                       .of_match =3D of_match_ptr("db8500_esram12"),
> -                       .id     =3D DB8500_REGULATOR_SWITCH_ESRAM12,
> -                       .ops    =3D &db8500_regulator_switch_ops,
> -                       .type   =3D REGULATOR_VOLTAGE,
> -                       .owner  =3D THIS_MODULE,
> -               },
> -               .epod_id        =3D EPOD_ID_ESRAM12,
> -               .is_enabled     =3D true,
> -       },
> -       [DB8500_REGULATOR_SWITCH_ESRAM12RET] =3D {
> -               .desc =3D {
> -                       .name   =3D "db8500-esram12-ret",
> -                       .of_match =3D of_match_ptr("db8500_esram12_ret"),
> -                       .id     =3D DB8500_REGULATOR_SWITCH_ESRAM12RET,
> -                       .ops    =3D &db8500_regulator_switch_ops,
> -                       .type   =3D REGULATOR_VOLTAGE,
> -                       .owner  =3D THIS_MODULE,
> -               },
> -               .epod_id =3D EPOD_ID_ESRAM12,
> -               .is_ramret =3D true,
> -       },
> -       [DB8500_REGULATOR_SWITCH_ESRAM34] =3D {
> -               .desc =3D {
> -                       .name   =3D "db8500-esram34",
> -                       .of_match =3D of_match_ptr("db8500_esram34"),
> -                       .id     =3D DB8500_REGULATOR_SWITCH_ESRAM34,
> -                       .ops    =3D &db8500_regulator_switch_ops,
> -                       .type   =3D REGULATOR_VOLTAGE,
> -                       .owner  =3D THIS_MODULE,
> -               },
> -               .epod_id        =3D EPOD_ID_ESRAM34,
> -               .is_enabled     =3D true,
> -       },
> -       [DB8500_REGULATOR_SWITCH_ESRAM34RET] =3D {
> -               .desc =3D {
> -                       .name   =3D "db8500-esram34-ret",
> -                       .of_match =3D of_match_ptr("db8500_esram34_ret"),
> -                       .id     =3D DB8500_REGULATOR_SWITCH_ESRAM34RET,
> -                       .ops    =3D &db8500_regulator_switch_ops,
> -                       .type   =3D REGULATOR_VOLTAGE,
> -                       .owner  =3D THIS_MODULE,
> -               },
> -               .epod_id =3D EPOD_ID_ESRAM34,
> -               .is_ramret =3D true,
> -       },
> -};
> -
> -static int db8500_regulator_probe(struct platform_device *pdev)
> -{
> -       struct regulator_init_data *db8500_init_data;
> -       struct dbx500_regulator_info *info;
> -       struct regulator_config config =3D { };
> -       struct regulator_dev *rdev;
> -       int err, i;
> -
> -       db8500_init_data =3D dev_get_platdata(&pdev->dev);
> -
> -       for (i =3D 0; i < ARRAY_SIZE(dbx500_regulator_info); i++) {
> -               /* assign per-regulator data */
> -               info =3D &dbx500_regulator_info[i];
> -
> -               config.driver_data =3D info;
> -               config.dev =3D &pdev->dev;
> -               if (db8500_init_data)
> -                       config.init_data =3D &db8500_init_data[i];
> -
> -               rdev =3D devm_regulator_register(&pdev->dev, &info->desc,
> -                                              &config);
> -               if (IS_ERR(rdev)) {
> -                       err =3D PTR_ERR(rdev);
> -                       dev_err(&pdev->dev, "failed to register %s: err %=
i\n",
> -                               info->desc.name, err);
> -                       return err;
> -               }
> -               dev_dbg(&pdev->dev, "regulator-%s-probed\n", info->desc.n=
ame);
> -       }
> -
> -       ux500_regulator_debug_init(pdev, dbx500_regulator_info,
> -                                  ARRAY_SIZE(dbx500_regulator_info));
> -       return 0;
> -}
> -
> -static void db8500_regulator_remove(struct platform_device *pdev)
> -{
> -       ux500_regulator_debug_exit();
> -}
> -
> -static struct platform_driver db8500_regulator_driver =3D {
> -       .driver =3D {
> -               .name =3D "db8500-prcmu-regulators",
> -               .probe_type =3D PROBE_PREFER_ASYNCHRONOUS,
> -       },
> -       .probe =3D db8500_regulator_probe,
> -       .remove =3D db8500_regulator_remove,
> -};
> -
> -static int __init db8500_regulator_init(void)
> -{
> -       return platform_driver_register(&db8500_regulator_driver);
> -}
> -
> -static void __exit db8500_regulator_exit(void)
> -{
> -       platform_driver_unregister(&db8500_regulator_driver);
> -}
> -
> -arch_initcall(db8500_regulator_init);
> -module_exit(db8500_regulator_exit);
> -
> -MODULE_AUTHOR("STMicroelectronics/ST-Ericsson");
> -MODULE_DESCRIPTION("DB8500 regulator driver");
> -MODULE_LICENSE("GPL v2");
> diff --git a/drivers/regulator/dbx500-prcmu.c b/drivers/regulator/dbx500-=
prcmu.c
> deleted file mode 100644
> index a45c1e1ac7ef..000000000000
> --- a/drivers/regulator/dbx500-prcmu.c
> +++ /dev/null
> @@ -1,155 +0,0 @@
> -// SPDX-License-Identifier: GPL-2.0-only
> -/*
> - * Copyright (C) ST-Ericsson SA 2010
> - *
> - * Authors: Sundar Iyer <sundar.iyer@stericsson.com> for ST-Ericsson
> - *          Bengt Jonsson <bengt.g.jonsson@stericsson.com> for ST-Ericss=
on
> - *
> - * UX500 common part of Power domain regulators
> - */
> -
> -#include <linux/kernel.h>
> -#include <linux/err.h>
> -#include <linux/regulator/driver.h>
> -#include <linux/debugfs.h>
> -#include <linux/seq_file.h>
> -#include <linux/slab.h>
> -#include <linux/module.h>
> -
> -#include "dbx500-prcmu.h"
> -
> -/*
> - * power state reference count
> - */
> -static int power_state_active_cnt; /* will initialize to zero */
> -static DEFINE_SPINLOCK(power_state_active_lock);
> -
> -void power_state_active_enable(void)
> -{
> -       unsigned long flags;
> -
> -       spin_lock_irqsave(&power_state_active_lock, flags);
> -       power_state_active_cnt++;
> -       spin_unlock_irqrestore(&power_state_active_lock, flags);
> -}
> -
> -int power_state_active_disable(void)
> -{
> -       int ret =3D 0;
> -       unsigned long flags;
> -
> -       spin_lock_irqsave(&power_state_active_lock, flags);
> -       if (power_state_active_cnt <=3D 0) {
> -               pr_err("power state: unbalanced enable/disable calls\n");
> -               ret =3D -EINVAL;
> -               goto out;
> -       }
> -
> -       power_state_active_cnt--;
> -out:
> -       spin_unlock_irqrestore(&power_state_active_lock, flags);
> -       return ret;
> -}
> -
> -#ifdef CONFIG_REGULATOR_DEBUG
> -
> -static int power_state_active_get(void)
> -{
> -       unsigned long flags;
> -       int cnt;
> -
> -       spin_lock_irqsave(&power_state_active_lock, flags);
> -       cnt =3D power_state_active_cnt;
> -       spin_unlock_irqrestore(&power_state_active_lock, flags);
> -
> -       return cnt;
> -}
> -
> -static struct ux500_regulator_debug {
> -       struct dentry *dir;
> -       struct dbx500_regulator_info *regulator_array;
> -       int num_regulators;
> -       u8 *state_before_suspend;
> -       u8 *state_after_suspend;
> -} rdebug;
> -
> -static int ux500_regulator_power_state_cnt_show(struct seq_file *s, void=
 *p)
> -{
> -       /* print power state count */
> -       seq_printf(s, "ux500-regulator power state count: %i\n",
> -                  power_state_active_get());
> -
> -       return 0;
> -}
> -DEFINE_SHOW_ATTRIBUTE(ux500_regulator_power_state_cnt);
> -
> -static int ux500_regulator_status_show(struct seq_file *s, void *p)
> -{
> -       int i;
> -
> -       /* print dump header */
> -       seq_puts(s, "ux500-regulator status:\n");
> -       seq_printf(s, "%31s : %8s : %8s\n", "current", "before", "after")=
;
> -
> -       for (i =3D 0; i < rdebug.num_regulators; i++) {
> -               struct dbx500_regulator_info *info;
> -               /* Access per-regulator data */
> -               info =3D &rdebug.regulator_array[i];
> -
> -               /* print status */
> -               seq_printf(s, "%20s : %8s : %8s : %8s\n",
> -                          info->desc.name,
> -                          info->is_enabled ? "enabled" : "disabled",
> -                          rdebug.state_before_suspend[i] ? "enabled" : "=
disabled",
> -                          rdebug.state_after_suspend[i] ? "enabled" : "d=
isabled");
> -       }
> -
> -       return 0;
> -}
> -DEFINE_SHOW_ATTRIBUTE(ux500_regulator_status);
> -
> -int
> -ux500_regulator_debug_init(struct platform_device *pdev,
> -       struct dbx500_regulator_info *regulator_info,
> -       int num_regulators)
> -{
> -       /* create directory */
> -       rdebug.dir =3D debugfs_create_dir("ux500-regulator", NULL);
> -
> -       /* create "status" file */
> -       debugfs_create_file("status", 0444, rdebug.dir, &pdev->dev,
> -                           &ux500_regulator_status_fops);
> -
> -       /* create "power-state-count" file */
> -       debugfs_create_file("power-state-count", 0444, rdebug.dir,
> -                           &pdev->dev, &ux500_regulator_power_state_cnt_=
fops);
> -
> -       rdebug.regulator_array =3D regulator_info;
> -       rdebug.num_regulators =3D num_regulators;
> -
> -       rdebug.state_before_suspend =3D kzalloc(num_regulators, GFP_KERNE=
L);
> -       if (!rdebug.state_before_suspend)
> -               goto exit_destroy_power_state;
> -
> -       rdebug.state_after_suspend =3D kzalloc(num_regulators, GFP_KERNEL=
);
> -       if (!rdebug.state_after_suspend)
> -               goto exit_free;
> -
> -       return 0;
> -
> -exit_free:
> -       kfree(rdebug.state_before_suspend);
> -exit_destroy_power_state:
> -       debugfs_remove_recursive(rdebug.dir);
> -       return -ENOMEM;
> -}
> -
> -int ux500_regulator_debug_exit(void)
> -{
> -       debugfs_remove_recursive(rdebug.dir);
> -       kfree(rdebug.state_after_suspend);
> -       kfree(rdebug.state_before_suspend);
> -
> -       return 0;
> -}
> -#endif
> diff --git a/drivers/regulator/dbx500-prcmu.h b/drivers/regulator/dbx500-=
prcmu.h
> deleted file mode 100644
> index 2fb3aaef9dbb..000000000000
> --- a/drivers/regulator/dbx500-prcmu.h
> +++ /dev/null
> @@ -1,55 +0,0 @@
> -/* SPDX-License-Identifier: GPL-2.0-only */
> -/*
> - * Copyright (C) ST-Ericsson SA 2010
> - *
> - * Author: Bengt Jonsson <bengt.jonsson@stericsson.com> for ST-Ericsson,
> - *        Jonas Aaberg <jonas.aberg@stericsson.com> for ST-Ericsson
> - */
> -
> -#ifndef DBX500_REGULATOR_H
> -#define DBX500_REGULATOR_H
> -
> -#include <linux/platform_device.h>
> -
> -/**
> - * struct dbx500_regulator_info - dbx500 regulator information
> - * @desc: regulator description
> - * @is_enabled: status of the regulator
> - * @epod_id: id for EPOD (power domain)
> - * @is_ramret: RAM retention switch for EPOD (power domain)
> - *
> - */
> -struct dbx500_regulator_info {
> -       struct regulator_desc desc;
> -       bool is_enabled;
> -       u16 epod_id;
> -       bool is_ramret;
> -       bool exclude_from_power_state;
> -};
> -
> -void power_state_active_enable(void);
> -int power_state_active_disable(void);
> -
> -
> -#ifdef CONFIG_REGULATOR_DEBUG
> -int ux500_regulator_debug_init(struct platform_device *pdev,
> -                              struct dbx500_regulator_info *regulator_in=
fo,
> -                              int num_regulators);
> -
> -int ux500_regulator_debug_exit(void);
> -#else
> -
> -static inline int ux500_regulator_debug_init(struct platform_device *pde=
v,
> -                            struct dbx500_regulator_info *regulator_info=
,
> -                            int num_regulators)
> -{
> -       return 0;
> -}
> -
> -static inline int ux500_regulator_debug_exit(void)
> -{
> -       return 0;
> -}
> -
> -#endif
> -#endif
> diff --git a/include/linux/regulator/db8500-prcmu.h b/include/linux/regul=
ator/db8500-prcmu.h
> deleted file mode 100644
> index d58ff273157e..000000000000
> --- a/include/linux/regulator/db8500-prcmu.h
> +++ /dev/null
> @@ -1,38 +0,0 @@
> -/* SPDX-License-Identifier: GPL-2.0-only */
> -/*
> - * Copyright (C) ST-Ericsson SA 2010
> - *
> - * Author: Bengt Jonsson <bengt.g.jonsson@stericsson.com> for ST-Ericsso=
n
> - *
> - * Interface to power domain regulators on DB8500
> - */
> -
> -#ifndef __REGULATOR_H__
> -#define __REGULATOR_H__
> -
> -/* Number of DB8500 regulators and regulator enumeration */
> -enum db8500_regulator_id {
> -       DB8500_REGULATOR_VAPE,
> -       DB8500_REGULATOR_VARM,
> -       DB8500_REGULATOR_VMODEM,
> -       DB8500_REGULATOR_VPLL,
> -       DB8500_REGULATOR_VSMPS1,
> -       DB8500_REGULATOR_VSMPS2,
> -       DB8500_REGULATOR_VSMPS3,
> -       DB8500_REGULATOR_VRF1,
> -       DB8500_REGULATOR_SWITCH_SVAMMDSP,
> -       DB8500_REGULATOR_SWITCH_SVAMMDSPRET,
> -       DB8500_REGULATOR_SWITCH_SVAPIPE,
> -       DB8500_REGULATOR_SWITCH_SIAMMDSP,
> -       DB8500_REGULATOR_SWITCH_SIAMMDSPRET,
> -       DB8500_REGULATOR_SWITCH_SIAPIPE,
> -       DB8500_REGULATOR_SWITCH_SGA,
> -       DB8500_REGULATOR_SWITCH_B2R2_MCDE,
> -       DB8500_REGULATOR_SWITCH_ESRAM12,
> -       DB8500_REGULATOR_SWITCH_ESRAM12RET,
> -       DB8500_REGULATOR_SWITCH_ESRAM34,
> -       DB8500_REGULATOR_SWITCH_ESRAM34RET,
> -       DB8500_NUM_REGULATORS
> -};
> -
> -#endif
>
> ---
> base-commit: c787bea172f881c6589d61671840bafee8738488
> change-id: 20261115-ux500-epod-regulator-removal-1f0a0263ce02
>
> Best regards,
> --
> Linus Walleij <linusw@kernel.org>
>
