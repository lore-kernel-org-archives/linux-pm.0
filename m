Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925661;
	b=YZvThQ0JiCm6zFr7wb1/ihS0w3fkxbF9P9LzYOiWCUxQ8FLcIsBzLrRa7ytugvDL0SFh
	 awjAoKJdAgJimDLOB/kmKKu10YG0BC4givjy6fyy1IcwPyzgpYNV18XPDy37YLbyN28QS
	 mCzmonRuWGrJbVJc1B3bBBzkLyw2uLqciflOlCJ/qIZPUjDg1Rm/6hjEZcsA4XLOov3jd
	 tPQUKm2LpLqyw698Cz4TVCxzOQuQwGreqhzHvxG+nYb+5ws4PExBmdOJrphYs7VcEqsrY
	 zy298axAW+GcS99BezMs11YJuQVBu7l3sUmtrCGQAzvqEhtJjvNKkey5PIcf036C9Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925661;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=beKPb8jY6v0cW25EzZsxrwUMhzdEraH7N+0fKkDSO3o=;
	b=hdaZd5zAz3oaaxFouFGHVXDH8DaAGQ6kQvNhFKDB9gupGdSyQ4JNbbOrj3PkCIOkgKxF
	 VuztsBrkQB867ri5KKmhzOxF19tluK9Yz43F7i2cKLAXpiHmCZuTYDZAtJVT9MURAhIlq
	 fTwZL+xKx1vwRP/lToTrfN9eW383Wjhxlvj149Qa53BC8MJlrZ9KbkmhS/PYotxgZ/QOd
	 uGBIJOMf3V4C/71uW+nHViXuFCbn3uVD7mhveP2f74yVtYi7Wx8XFMGSTzv5tAEZ0jZM1
	 +9wbLjYXabo/PZntHheqC3A5MQ9+bt6DyZga/d24ekCNBdnY69wieaC6uu6JyeTWR4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T9K26iBu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d2dyCRIO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D890606A32E
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D890606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T9K26iBu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d2dyCRIO
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADU8k31282577
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	beKPb8jY6v0cW25EzZsxrwUMhzdEraH7N+0fKkDSO3o=; b=T9K26iBuYDU8RTYh
	JR2jrlLvDrJjSyoa/qVTmWyGdCbcXVts7r40jeqKTbLguSmf1/6w1+7vETTKFixR
	oQH7ciuU30HvyR1GzhwO2g7PUsthFx3DNlU7XxSK5KSZ0s5dsWuxcqAWN7wUPH2C
	MOlli/bfmANhqMTGm5mHbGe2bl5hh9TWOBFdA+stAXl+cmXC14KsE2kd0bNRAHxa
	F9kfPx9HE1gHutyTqR8mDYdNlHoUPQWTghr4NcyBN9W4/DRF1onpU0ipd2K2Fxr0
	LIaf28riEdYPhGiE/8XcFqdv9kfPYrKZztO150xnus6N3YFPKqOuPpVkRdR8hmW7
	4bDInw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw169gn5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:58 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e386028a0bso122533b3a.2
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 10:00:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925658; cv=none;
        d=google.com; s=arc-20260327;
        b=XK/NjKY9eHUG0rq021fEkypoxVsYg6v9nYw5jmhvlVK8+j1XzUvO1wgWS95a/LbpJy
         sBgl1NSlu7Uf8mM87uW3de9t4KBRyX/tfghJlfblFzMSb0DyH0VZcjYmt9Obp62NAV6n
         8+hov+0F059k8pZkUFrpoxCgQqIZbhn0YncK5Rsnooaf5HOH8avFlZRm7pgRQwdG43Cg
         ZvIbhJn9n01HO/zRoCxm7iLYQD8B8y01m1EQ0K6lMNOvJxvcO+Nb9WR/C9o9gDO/ucDB
         4HrjPIdoMXtlHpPE8fLT3gwfEbvcbUdDxxqyafU9LIoqseAQvGfG4Mt87IaDumdgeTM5
         DKWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=beKPb8jY6v0cW25EzZsxrwUMhzdEraH7N+0fKkDSO3o=;
        fh=YHMl4CnxkMRCtaerWJjyochIYjpIBVbgYuZQJul6V0M=;
        b=nAzXArzqr1jPznPXkM3nLdRDcjKT5DLW8whHzifc5UiUliZFcGGTLzq7oX2d2VcqW9
         CJAXTq+TiQcr2JcbDtCZIRwDDJfd6Bju7j3E9FDtCm/T9v1oDRFz3uEyGcH7Ou3FO4Yg
         8Vwx9WLcdRoAx+piAri9e5myQwVlx2t0f2qfBCypyWK3d+Ug1fhJsrNCjDiqIyo7HGit
         LtXAHNR3LiwNyzqT1iTLApUZseh5KT2NyeqAkuoIn2HsziQl27yTR3Bca70iJPkLrYYE
         jfDpNVYj5ntm7iNcEBXzFDiJZ+PD26BXTE+TCCHqXw4iilRe7v+qxf3p0hzvGb751iXD
         +26A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925658; x=1797530458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=beKPb8jY6v0cW25EzZsxrwUMhzdEraH7N+0fKkDSO3o=;
        b=d2dyCRIOBMX/YVzABThVELxAKsVeqQfVzz8OB9nCxf38+mSNNjtYBVb7yx5tF/NMIN
         EvHzMejByMo2PLAbDG1oxq19oGvYlBL9xCvukgvGra4FnxuSAvBUydSdO71uKY5K4Z8Q
         T6uvzNinFwkcwI68HjkYJOd03HzGRR3uVO1EbfLin6E0zlueQ0d/DoGH+OStVMMyh3qN
         /6uUEEQ5nArRp1t4tfBIt/h7nNQGoodpSt5D/HMvclfiAzbnj7BlizXWQXe15LB90BIv
         /S1lR6oGek8L4gQ87whCCy3yxjmjo2HEgXMGvF6/8TIRWeXVDnyjHrUWwKX7TV1tOfIP
         S4qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925658; x=1797530458;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=beKPb8jY6v0cW25EzZsxrwUMhzdEraH7N+0fKkDSO3o=;
        b=Iyj861WajryMZlpY74vRbkDXV+NjKWbU7cZ+smcvsRKpSzftyRhmySX4z7O02Ao265
         xbU0TXzRPiKSdFIfopS/YQE/M2VqCzPaCB4t0OfvGDWZU2BNNaWpXYjYSR7JYoNf4WOP
         ZwLNHOKnN7l3qRATzw8jqjBVeoixT+LS4wQpMLvMoeLh2YHRYt8SrMOf2wFX05KM/2mr
         EIi9VIOiVQHvt//0JRsqK329pRPrB0Fin6TkiB2i/XC7lM0N0wFWXV0BLcFAqk48rbOG
         fHVqQmwBoF7AermWZ2ZM3V+P+xPvxVAjbRkpl13PhN/YTOE1rBB+0fggf/rDCaMa6+2B
         Nvnw==
X-Forwarded-Encrypted: i=1; AL+hErFdMWJUBDVwTj0a4QtsOuyEOzv43vtPW6QI9+ej0fId+UfyLeTN0u6yGOBjn6ovBAWvqNe33ER3kQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFx0fJZcnD7aSnD56/zC5DPDfOJglS6dzATaBeUV0x8RFL3nKTS
	oenybRZZtoUvozcKenPsr8rigO3heWh9HH0CgMciX79B+JsEM3sQ3Jej3Q7Mm9/b+YkAfKxXRqb
	QLakZn7m2Di5S7/C3hwSkwtkj6p5j/0x12FWVvEFva5v+7MXa63nlviYz8JFCJJV3R13iOFv9J4
	bp+40oKl3mWvv1Du1+ONOdzw/A6cvR+i7WuoiwqVUXf1m7
X-Gm-Gg: AZFdTZd3FFFvotYPFbuMdMBGzRJTaSgJffI2lbrkp5AIJUvWNECtbmTqtWBv+oPpFJe
	UVEokOxPtKQ3GHzuBoaM2Ndf1BNPWDcR6hCPO3I0zskmVIOayhHNMhZVLbNh2nuFVVS+eJsZhQR
	KnNDOivoJngyY8EOc4IXPbMKSxWYyVmt9ddM9lEwFikpx58TEdfsOJ9zw5ZA==
X-Received: by 2002:a17:903:f8d:b0:2f1:950d:f7de with SMTP id d9443c01a7336-2f47b58ad0fmr1902155ad.3.1796925658276;
        Thu, 10 Dec 2026 10:00:58 -0800 (PST)
X-Received: by 2002:a17:903:f8d:b0:2f1:950d:f7de with SMTP id
 d9443c01a7336-2f47b58ad0fmr1901755ad.3.1796925657808; Thu, 10 Dec 2026
 10:00:57 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127080625.1982574-1-alastair@d-silva.org>
In-Reply-To: <20261127080625.1982574-1-alastair@d-silva.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:44 +0100
X-Gm-Features: Aa3M54opNR8rRFclvGpDPY31RguyvdGmHak88vjL3SNaxm09OybMAZp87xvJYxM
Message-ID: <CAPx+jO-0WPKJdSdvXGcn_9vCtCnNXE7aCACyGGcSKQzua+SQFw@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: sunxi: pck600: Initialize pd->pck in probe
To: "Alastair D'Silva" <alastair@d-silva.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfXxISNeWxedAVM
 u82KYyVJtnPQNmjUK3hyohQi+NnVjEKc55h7fTftlKdGLtDcwr+fg/bUA3N1RX5DsZacGnL2ewC
 2Eh5YaixkZTHvl09WGzNCUT8WePjaF8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX3KrHxPSRvlbr
 C0eAi3MsvAa2z5GULNgu/3mLTnlXABFugRhsLu+DQ8VOt7sA6jqogN1YN+Cas/y8Aa7febJzTy8
 n2gPGaQuJQXiTov7Kmn0BA5UC1+G3MhlheelloNtCxI2WBG9JRldRGA6rMbnMpPqciEHWbUHqWI
 t8x4wr2QomLPdezAxynlJ50HNIbcx4T9Qs3OHQecpeHIFT4OBnhI9Z7nsS6yZD6t4dUxGC1GEZU
 Mu+ZNmLzczeOrtBU7lo9pSpK1of78niqeLhuW3WGWDoi5iX/Ks+B5N4rYMfzAEPo42iJixwx2WX
 4r7k01YOqlNeyyNWy0kI31pu0bS1qp2jtCneEru3JVhqoC+2xzT6a+0zNFabib7bQvZiHoTY7e3
 oW2b7tqcEchHwsCagYCB08oz3H0S9pwjN7dh2gCM4FkhFBOWSNOXPPyqxqHnk4OH/k/tvbZTQgd
 PdeAeKw3EIro8oWmEFg==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1ae8da cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=kA6JbDqgAAAA:8 a=6-Wdi-41rgYYN34n_oMA:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=bBOWYmWi5BjVhS_kLNXU:22
X-Proofpoint-GUID: PH0YE3Je_gNFYTNyJb7DpVtX8y7hOEtV
X-Proofpoint-ORIG-GUID: PH0YE3Je_gNFYTNyJb7DpVtX8y7hOEtV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Fri, Nov 27, 2026 at 9:06=E2=80=AFAM Alastair D'Silva <alastair@d-silva.=
org> wrote:
>
> sunxi_pck600_pd_set_power() dereferences pd->pck->dev on timeout.
> sunxi_pck600_probe() never sets pd->pck, causing a NULL dereference.
>
> Assign pd->pck =3D pck during probe.
>
> Fixes: 76e4310115ca ("pmdomain: sunxi: add driver for Allwinner A523's PC=
K-600 power controller")
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/sunxi/sun55i-pck600.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/pmdomain/sunxi/sun55i-pck600.c b/drivers/pmdomain/su=
nxi/sun55i-pck600.c
> index 81c3b18a38a4..46632278b8f4 100644
> --- a/drivers/pmdomain/sunxi/sun55i-pck600.c
> +++ b/drivers/pmdomain/sunxi/sun55i-pck600.c
> @@ -175,6 +175,7 @@ static int sunxi_pck600_probe(struct platform_device =
*pdev)
>                 pd->genpd.power_off =3D sunxi_pck600_power_off;
>                 pd->genpd.power_on =3D sunxi_pck600_power_on;
>                 pd->genpd.flags =3D pd_desc->flags;
> +               pd->pck =3D pck;
>                 pd->base =3D base + PPU_REG_SIZE * i;
>
>                 sunxi_pck600_pd_setup(pd, desc);
> --
> 2.53.0
>
