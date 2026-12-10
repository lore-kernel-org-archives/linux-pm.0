Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796919776;
	b=PKHEy+ijK5N/L+cjT13TQWSY2eD+1uQlVI6GenzJ5wVZL+4CGZ0UkRoHl2h/My5s/t7s
	 a0FKmlLbvv4XTHY9pX3L4UYqPnidMD2NESfuEWEFPv23xDEOJ+tmjFgjDwaRg257QsYYJ
	 zJ/+JVzCY7X6D0KCf+KFgT5HZhxh8wtil7z5ApaFxjMZ6ikyrOEJSaAN9WT79HVo8bTdT
	 KaPTpTmGWjPa5+dd5ukqONuoe0hgLMVBS7XcCupxnVVfZfi0LFHH3MuN1i3+QlfepgL8L
	 r1lUVkrhEEEVPyahclGFUJEzRQL/d4gCeJC4yWTNPUfiZ6GNjQNS4NigO1KHw/ZYugA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919776;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FN02ueSYwYgtWt5q1sYRqlkEg4uFD5KfZmB535ZCabU=;
	b=Er/cWjm4Uct5afPJpAMRKnST7Rp7H70umJKRZU2jzxrYWag1pOKJ/n+A0s8SQ+2PKmKM
	 K6O8wXLoQwkEfjj7UsHwYLH9PkM/Uv8AJfhhivYkZnMPIV4wThEOe4/GldeeSP4JZLoP4
	 DGeeS+FVv8HDYqNlGOvtonKJ0jpOcbHCAq6KCxLjuSNBK4D3MnbVh3S3E/gcyb1El/Xh0
	 CoQh47TMA4QaHoD4xpFlUKqsOlip5CfyZMbUFO/K2pWRJgndNcZDOy+jrb1tgBfeHrF9y
	 59ibLpcDPt+9jmmlTyutD6ELydZs2DGWjoZs8YLWVGKyLEVFAU8gR9EnoHuE+gvi6DQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NxEt+WvL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fJ9NcwVS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A25606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A25606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NxEt+WvL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fJ9NcwVS
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUepO2509808
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:22:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FN02ueSYwYgtWt5q1sYRqlkEg4uFD5KfZmB535ZCabU=; b=NxEt+WvLD2Rdk3KJ
	CXKEGSbQC+deiVXkidZYWNCVV2Qvf5Fxl0k0bLVLPWrgI2XcocScLGFBb4uC/n/r
	aaxQf920JioviuPccilqKtjG8gs6/+aUlM0J1cE45JoPGK+QnnW1Lc0wEPoBPu32
	OCdH7DbAJQOgWQcofZHhtYt6tNDZAdP+kkfkje7nKbk0jy5c3EQqGPxe3HgIYAVl
	2IereHfWQkTXmBwdfFQOjxbd7WmOe5Ryd3h1ScSSnhjs/v5oeJtJRoTZ4qndE/rf
	6NaPtYX/Jd29Cu5enqKDVF+7+FgZO7VXI/uk6sbAtw/gQEa8m/BGHQbGFhRlTjiH
	XM7LIg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1egv45-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:22:54 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b84b20cb30so2145246a91.0
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 08:22:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796919774; cv=none;
        d=google.com; s=arc-20260327;
        b=M1qrHSk65KU3DxotUQYWxwDRiMfYbsEbHj6m0w9FQVGplXYOjOH+gFKL7xAJS59Hf4
         VRjotEMvDgub3wWUsXUAXE37lH5ydZaVT7nUlWieTmTCe8K9RGAp7Y8bvMHbnJcTzdAR
         g2P7y4eyE6LTZl82XPRdlwXJnhIdmZKTqRm36Cd0+8cz1+hb6/m8xgT6xEsgude4jvSn
         rBtVdFUSTP4cjT5BOV7ZgHfKoaEdrttvbQE37KTV4PtDeYTdA6BrOXYg5+7/oD95GGaW
         QnCE6pBIDKs75XSqL2XS1lKT4NqBHCGfGjNvZTWh/HesNo7DjeKHLuas0IxStsUPXLHD
         5yzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FN02ueSYwYgtWt5q1sYRqlkEg4uFD5KfZmB535ZCabU=;
        fh=sciAyoKsF3ON4Q505x7ToQYrnkH+B4nSUig+y4bw+c0=;
        b=b9RI8+RrZhVg9uWUWusB8NjG1A0reEw6SNCCiByxesETn1i5okWrJN8OUs25KvuiNI
         cwoUshIH5rootAnUXUE+3yIDbz+JeygsefD8M31FHucrL9clcnLKE28BogXJ2F/UlygC
         XSsxf0qXPKdZUQ03veacCaG6WktLyA6Tg7gHwd9RuKkkhoNOkEhrAh5NNLmpO/pxPIRk
         0EryzqeWE+UqP/b77RnsKGX/PULNl0Xuah1ZsENJwOf1W2IT3Ml17ZPc9WceEKBt9qNL
         Yg9QsI2lcZky3Ei0Lebt9lMBZBXem16n8pf7w2s1mgDQJHyFxiyfkVFhSy0ZbYBJAezq
         mwDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796919774; x=1797524574; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FN02ueSYwYgtWt5q1sYRqlkEg4uFD5KfZmB535ZCabU=;
        b=fJ9NcwVSgc3i4UsqfJYjTxzzhyKLtuHFyOA+Zz2GLNmYaYfvO7e1bX3mhuNmOGAORv
         IA+hQIOQbMsyY0fFxo8e4LW+Pqgi9PDHX7dUApNkvTHPvy9Hmuy6JolwF9BupX8IKUqh
         bOdQRRaGXilVjbb1FfSXUGtx/o7ItpatGpOncyXTAdWHTj7PXLo0IJE++OSY1PNunQ4Z
         1qsxI5Ob/ZzKP38HrVFkhcxLZE2pODi3HwXFpe3FYIMj6Y+pwz7SVTz5ARgDUjcn+caP
         izefYwcYSnlcrhKvrH32wxrO7KjvEeqluycSht0/UEfwfN8nvvyNrkm1QlSUGn6P/MZg
         u5nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919774; x=1797524574;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FN02ueSYwYgtWt5q1sYRqlkEg4uFD5KfZmB535ZCabU=;
        b=pXElGpnq+Uq0OIlHH77BVeoudiVnx72gaO5lIoQ1HNMfBQYZ3LaYxhoPey320kpjWT
         ZLyfT0/+x/udy2nIp2l41YRsePu7kNi9z3zcM3o+XQr0NXdn58pZhP9DII1ZEljANxlf
         Sh/RMIX03mJ2y1Ch2cWSKORnxHSOQE+1QK8SVe+wOSsb2qjam1LjEW1IiCnkLg2FD76g
         8sxg53FKNCxD4hB3pO1TkVmqJMrmJggHS6rPrBljOYPrM/Jjwu8eBWbF62AgPjqOHuzX
         IejYwwT8tXRCoZKnAiqRgoOFqNmsTwfrBswC5dCGLemDiCeqSrEMHlIjBJ+4I6dV6UW/
         O4lw==
X-Forwarded-Encrypted: i=1; AL+hErEL6rl+6Y+22kcc5oE0iBVabsuHzmTA2H8Mlc/OAXWnhSzanZa/uNuEtTEniFKLtjSwHFamG1JkgA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGir6oEDshnXd80Xh17Eb8AZjffRE52ZU/ItRkwAlSgIwoB8fv5
	SHowb3+vVVrIKGDYsww4QtLtHnFWbD7CRSrKcOj4YdBZWX9+SmeuDXW/b+SGHQ7jVIEbwjD+RPW
	DvVE5mBPiq7RzjmNm5byoBugcAsHJI/njAl53rghEe9ohd5a29gApsgvb6FvprKt3fgk/VWgbG/
	O56GwbmjfpjTuBy8uA4/3XiBcpJoLiMDsxIi/c
X-Gm-Gg: AZFdTZdMx5Nw9crC1as82Sihg2myDb3ePDi5Dbfdpgl+EJADOrtZACPqvf4VmB3y/cD
	+znqK1gJ5E42+xUOUDL6bWIO4q3XDDdG2zD5t3TMNfRaV7C4DFi/h0uTt7Y1zfHgDmT0FQwLa6l
	f4SJ7nahjefStev9bwGxszQjn7Zx5aZf0b4uyWEzQB/5ulvKYSdJuvDX1bsg==
X-Received: by 2002:a17:90b:224e:b0:3b4:7cf:5e5b with SMTP id 98e67ed59e1d1-3b86f3cba7emr6121525a91.31.1796919773767;
        Thu, 10 Dec 2026 08:22:53 -0800 (PST)
X-Received: by 2002:a17:90b:224e:b0:3b4:7cf:5e5b with SMTP id
 98e67ed59e1d1-3b86f3cba7emr6121501a91.31.1796919773210; Thu, 10 Dec 2026
 08:22:53 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126132755.4091008-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261126132755.4091008-1-202300460064@mail.sdu.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:22:40 +0100
X-Gm-Features: Aa3M54qonLNigGjIFCvpbTSLKJ9seGv5eeYEdEOVSiWUdcqVaOBMnQaxbqi_5LI
Message-ID: <CAPx+jO9mJ7SrOPZ_cvQDfvqP4bLVJFW9DHVCM34=-GGeD-2G+Q@mail.gmail.com>
Subject: Re: [PATCH 0/3] pmdomain: bcm: Unregister power domains on removal
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: rafal@milecki.pl, florian.fainelli@broadcom.com, ulfh@kernel.org,
        noltari@gmail.com, alex.aring@gmail.com, eric@anholt.net,
        khilman@linaro.org, bcm-kernel-feedback-list@broadcom.com,
        linux-pm@vger.kernel.org, linux-mips@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, liguangshuo@mail.sdu.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1ad1de cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=Xvs16jVrlpJC5HsTT6UA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX6inByGJXYM5x
 oyKeGEh9XZ6OTLqrTq+4x7CyJK0zS61wBDZ6rT63WlHhp1UgZjnwSRifbfy5VVhmiLj+W/UZOxV
 F/c0TAKAf+GQABa/2LNWSpUnDFAFwlM=
X-Proofpoint-ORIG-GUID: f10IDshjKfx7iwpcY_5PGAXGrMUMv2jL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX2gEclQmDyzD7
 otRgCGNKUi5s1tEoQvGPZntmAoWt4ppyV/J90H/+M1H9MmgWOt9qVu8wpY7t9pjypN9rXNajAil
 8prYREEJugiqBAfFEwwi+m+zjFa+wyiSX54tEKVfLQlVBb65mh6f6qfPYgYj51X+qjTgX7WluP+
 q9c5OqFQQP2sW8YFXLLypl6e/UG2+JnwiMq9Lesi255zeFtw+pnq+AgLRxYtlZ1DtwHxK2A5wXG
 EJIAw8OXa2aHksCZ/mKg2Dz2LY2tGKLcck3RtUYwnjQbLDz8Lq2hmjfMWOH3pS4j3BfatbVuTlw
 VQtON6JBufRqU4gKbuFEVVRmSY5SWQQi7LxomHPHT+LwFXPnhtsjVY/3wV9S/hZWQ0Zntc+5Q2i
 VTnRONtT/kqH62fgWzLOwKrGGx3rrJFYeKLU1RQk3y9FwnMu2KeemLKeGfgLLRgcAqKWKqkg1HI
 HWrKu80GG5hCR0q06pQ==
X-Proofpoint-GUID: f10IDshjKfx7iwpcY_5PGAXGrMUMv2jL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

On Thu, Nov 26, 2026 at 2:28=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:
>
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> Tear down the registered power domains in the PMB, BCM63xx and Raspberry
> Pi drivers.
>
> Tian Xuechen (3):
>   pmdomain: bcm: Unregister PMB power domains on unbind
>   pmdomain: bcm: Unregister BCM63xx power domains on unbind
>   pmdomain: bcm: Unregister Raspberry Pi power domains on unbind
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5

Looks like these drivers are not tristate but bool in the Kconfig.

It's probably better to convert them all into
builtin_platform_driver() and to set suppress_bind_attrs =3D true for
each driver.

Kind regards
Uffe
