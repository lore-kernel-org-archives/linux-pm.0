Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797003463;
	b=EEcoobKz5KFpmDExd0Da2+OV+1IZ3Z6EsGQKdIlHjZcII3QL4slACYJMxGUMLIbV4oy9
	 TD7wB+lRhN7MI54Vt/pKIWniaaUYzRURPJWXgf/Wne/UYiyTeo15TKVLrR/WKeGA94g1W
	 Y/Xqol9vHBGCh1vIZLklpJayD2jIx/XF0Wa9qtXpWJiaYyACHsMa99mrLQNfuyS48E9P8
	 Nd9as9Mtgg9whO9dFBNG3viCZ0YeK9X3FgmRgNWYzG4MJHSLj3gRvtTUiRl0U3gwjFfgW
	 /58BTndoa8T7FEPu4GkvSClecPunpV2Y4ZwBLb+SQhCoWPOk32AVI4KMCvDPgmPHxBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003463;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
	b=gcdCmM/WtpKekpqQRWxgamXGWXOOHLyPbEwCGn5K/p+mWMHBO1UvcoPvIKZ85x2HtKWB
	 YIcAefHtpte2DUkkBK/wjQ/WQkmiOv2l+TVgFqA/oa4vH4MXspAq440eXYtOYXIOAQYUz
	 tz3V0QZIiPm+DVcFV74GrxlWLWQc5jwr6khZm1qckgf+Fg6vkK4wXGLbXJozqssvQENn4
	 7ZCSgq/0hlzk/E9xg1FwkvXg5PxPLFYJInQRQZMLg18n9GZPbYS3cFPjtDKrgEcBUP+T1
	 EnrCLFKvJYrMVH96RQ6+ps+lh7sZ/a8yM+RrKlTUIos1BOJKechlIMa+eduXt9UUfIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpyPWq6O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LVjBWHR3;
	arc=fail smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43329606A329
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43329606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpyPWq6O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LVjBWHR3
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvWAC511407
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:37:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=; b=cpyPWq6OzRocmPHm
	f8dOW0E6nnRaKjFfCVBCXNM0qD/lhmjpE+obxToGeLYSIiZTqQqmhK7RD65dlptF
	WC/BonX+duqKDVXil3HzBkFYGX/78utTEZQCAvrRa87YNmtPL6OEmL1MtnvnZVBM
	JX4KYdaYSReq+ngPWM1Iuy9/9EpP4r7WiZgdlIXD0rCjYOIfL9zoyQ/3gQFC/s9Z
	Lh4I9mLVwVNq4NkLhbrse3RISmMJbaB3EsrcI2r7mvYdNWXYbabQhr6oSPUA3PjG
	t7H//+phanLXf2zGGSc+o2S2U/dx1j6AmhCViLSRZFzJxYw15pngLACee3vV6MRf
	9skjew==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1yax-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:37:42 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso885394a91.3
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 07:37:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003462; cv=none;
        d=google.com; s=arc-20260327;
        b=TuqmiBX5//LkJMRBwbn9Rw+HLSrqqTfGXq/pF9JRQdIDQgNWiUKS+Z9JWXxhDCwfnh
         AwbZqab5NqHgQjEBI/Ngj97kHfKHeU+3Pr8RYaQn1NMI7x9I2onoXHBml28ltf+cFd/P
         8gjhW/+3KM6qR3QSPGQ2qoPi/2JPRcn5VQDRUe2EH+ecy7IW2WlpGsZoU1Um8HBecjSi
         yBUYtOc1riIWOP/ewgxA5AmV6HBMqzpYJk4SiVT1QzFzFv4D8YB6Qv8WVkCUPgy0sE+o
         sWxZvpNP2Lvsw7+Fw1eNWzziut9HEg8waX0DF4uJmkCrFx6e7hdkR3pWBYiB2etUYTuc
         8gEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
        fh=2sB1WPxbJLGjOy3oPHf3pAr8wEEPu+/JuFAD/A4Kk6M=;
        b=eytWET+/UVmQcv1ROmLUCEic6qMQKqjfwYzD/TJMtZwOyMnh/cXhLKIfzukhJ3Bbu/
         NcfcEtzexI8ekHLIcqTsGy4SVlPsKw5oS35nhQr5nhCdlcuCeZ5PWumroBg/FwLsvaHg
         rjjVa+vE+XPTnEBU5oPLQ/gVLHK6achtBHGmikeNXmgXKTITdf1c8ONNrbipBFXHk18l
         JsfXEvI9UQmT4bS8YiUnMTQY6212Y8KKCX0ubPP4mP/XtoSsh4T6v7m6X/9NCM6ucrGF
         cf4QS0sKVDOUr0TlRIStCOdYpmXeWCYSB+kdNAeonvjDQER9nn6pNo6WOzpRIWSxqmgK
         Ltqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003462; x=1797608262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
        b=LVjBWHR3KV0/umvJuMzdj/K98J9eQvuVv+2KQltJKPFeR/bzzFPv56wm6a938KcjXB
         izdi17k3U34KQEDIh+2/vf4zuF+mUpdmI7f6ul9WwZewn2sy+hQr/tfBa+yFDM37dGvk
         LuGwVmMaigPzAtIH5u/8qRueXH7WJKbfHZDutpI8HRwm62FPn8OPmz40mcWxCTVdjd/P
         7LReTyaTHzkdyDTiLuFJO6NxQkbKL7N1+sXzL79hfJfSg2GwcsPE2I4X4TPd5nrDbrZb
         GuHBhjbUNXTQ6mZiEcFbXlcXB14pYqKEyyGdnzFTzcrxZC7Ibw06OO3WwoADommL3Vhz
         hKTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003462; x=1797608262;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZbWllYd8K5FoONZmRdSdTJKZDBJjaFSMs/sWz9QAec=;
        b=1zrlHUpLVWsCEHyTM4i85/UEE9QTuhIya1x4FB4QF2vvHsNzlJWqZICTPnJaOXsIwV
         KcSkbYqiulf/7/9yanziCAPd4X5AkJv2fcOhsfSfjDxI168ULwCU+GTVwU5sN8SGdAQY
         cKeoSHSFdBwR/qun7WA23IBuc4yjnZAVEe2oI8dcepTkkWDO6jbnSJodxavffhVMt+R1
         Kyjs3AjJHcBMmHSEI62Y82Mcc7X0Cdo22Kz1Z3gRaQZrCmu718K5TBGW9eyRPLC/Nkv+
         T7hs4cqQptO3ei4q/wD2FgfVAN5bquQOJ8TICBxDpKTo+UqEG9P+sW7va5/1GlOrvRd0
         c18w==
X-Forwarded-Encrypted: i=1; AL+hErG4wd7YpnP/Zaf+kRvyOZZikZQL89Ca14hMN3jiw8AHD8hc5YghfvMV/2Od9YrDexrgwlEIfe9iEw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF3IAhKn4SR4BvlzFg7u3WckX1m+kqNu9NW1DAuTNjbZCm5NHIw
	77h1Yfq51BzdvHRQjAJMYudIEGCsMUG8s132nmXY1/xTdabLxAIwT6r35lLvNZ9W+J+nBj63VCC
	s6fsB9ihmGupNGruISpXglt4RNXjfhg/N7Lfnp6Npzp0uY267x9zUJ4r3hudvw345p0c4Jy6mD8
	FPSjUZTsPqXyMnkQ1VB6pQIwApC+13yYd1UMh3
X-Gm-Gg: AZFdTZcDCNrnkIJCk/RNjRiBzwgOAojUqBbw5s2LeMHDNJLEdCDwqeesTtLR5prUlYc
	Eu86epeb99GX/LPobdkteKkKkjXpTkVOS2yeVVPs3ogrfQhs1sZR4ne+jqZE0bP2cIoISBUIwhm
	TykuSUWoe6hmEpyrm3Y6BCQBLFBTLOILWU8QDhM4mdvs+yy/dmwi+0ETY29VFspUOViEPE
X-Received: by 2002:a17:90b:58f0:b0:3ac:9176:e837 with SMTP id 98e67ed59e1d1-3b8ba8527efmr2584130a91.50.1797003461701;
        Fri, 11 Dec 2026 07:37:41 -0800 (PST)
X-Received: by 2002:a17:90b:58f0:b0:3ac:9176:e837 with SMTP id
 98e67ed59e1d1-3b8ba8527efmr2584096a91.50.1797003461242; Fri, 11 Dec 2026
 07:37:41 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
 <20261211090722.GH49569@kernel.org> <CAPx+jO_QBusehuKJ8WJHxBZwHLW-ev+41SQkUTToF-UsbfTBgQ@mail.gmail.com>
 <CAD++jLkAAPt5Zjc8FjaFrKwVXmo-GfsK_5gJpT0PeUPwMqs5DA@mail.gmail.com>
In-Reply-To: <CAD++jLkAAPt5Zjc8FjaFrKwVXmo-GfsK_5gJpT0PeUPwMqs5DA@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:37:29 +0100
X-Gm-Features: Aa3M54pyy00VIG7Y2cKn9TuzNCWjxpPZGp1q9qAG1GTSkrMOyi6ZdcQPE69UbO8
Message-ID: <CAPx+jO8yNPnn3CHRj-+_FeSivOk44Vd-DEzgTE9P98vAKRaxMw@mail.gmail.com>
Subject: Re: [GIT PULL] Immutable branch between MFD, Clk, HWMON, PM Domain
 and Reset due for the v7.5 merge window
To: Linus Walleij <linusw@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        William Zhang <william.zhang@broadcom.com>,
        Anand Gore <anand.gore@broadcom.com>,
        Kursad Oney <kursad.oney@broadcom.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Rafal Milecki <rafal@milecki.pl>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Guenter Roeck <linux@roeck-us.net>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
        Ulf Hansson <ulfh@kernel.org>,
        Benjamin Larsson <benjamin.larsson@genexis.eu>, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-clk@vger.kernel.org, linux-hwmon@vger.kernel.org,
        linux-pm@vger.kernel.org, Brian Masney <masneyb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: gJInn33NyJmZVnILfEQRc56ikVRAQXAT
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c18c6 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Bg_4OAC9WBOiayZL:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=YbCnAuTVVcHcSjRvd2IA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX2h9+DXFI3mi9
 eJgytVPTal6ER/GgflGu6NAsY1vtzD2FGCmc3O8MvBKbDBT/XA9kB6UKzfML+TQ5T45ySG3ZcD6
 YWc32GgiLOV8x/7zORC2Vm3CFRNEFg8NBnLbgHqA94Cn1EAgiTMTxJtinU3Od5MBgPGw8mGeppv
 hRiRE3mIOBciIGy1w9qjCnfRusGdz0zCRXbfBnvSJmImvvPFflyCxpXfhtlNf6JTuoBjw+En1nT
 vuT1UKy2Nzr6K8fgVjORSt3VBS1i5Pycul6P537QLWsR113oXI0KBP0aiSoiN9emIyfkuwEr+HH
 mk6vdDvoFombGht8Qyrm03p1OdlxDiNlFFoqR2V2rjbS6DGXgvfyS4aUsRL9RTalzuEBU0lhGG0
 IkKsPbp0gahAckB3SWUfIjC8uka2Ed0Qc+ClWFIasjATwXdWYBKiG1toGx7og1iHa5XhiJ3TclZ
 5QpOhZULpkj+DhPx9nw==
X-Proofpoint-ORIG-GUID: gJInn33NyJmZVnILfEQRc56ikVRAQXAT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MiBTYWx0ZWRfX0uj8OpXLf/Wo
 sMCPQ/j/s+ANNmDJD96ED0PqEc3nVbzmNGvue4BozNxB7iFeWWqdgyG99OdoLG8SZ2O6xW81pDY
 iuaeYHMbyiT36UBUapqpNx8lWFNQCGE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110062

On Fri, Dec 11, 2026 at 2:16=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Fri, Dec 11, 2026 at 12:29=E2=80=AFPM Ulf Hansson
> <ulf.hansson@oss.qualcomm.com> wrote:
>
> > Alright, so it looks like you decided to pick up the bcm pmdomain
> > changes as well. I still don't have anything queued for that, so this
> > should be fine as is.
> >
> > Rather than pulling this, I will just defer to queue anything for the
> > bcm pmdomain until the next release cycle, to make sure we prevent
> > conflicts.
>
> The driver is pretty simplistic so I don't foresee any urgent fixes
> for it this year.

With AI, I'm sure one can find something. :-)

>
> Maybe this was the first MFD driver with a power domain cell?

We have more I think, but usually it's better suited to use an
auxiliary device/bus, at least if it's the same device node that is
being shared.

>
> I'm kind of used to Lee's large-ish immutable branches since there
> are often GPIO and pin control in the MFDs. If I see conflicts or
> new development I just take a deep breath and pull it all in and
> put some fixes on top.

To me it is case by case, depending on how much there is going on for
the driver in question. If much, it's better to get an immutable
branch with only the minimal dependent parts.

>
> The only problem is that all the other commits from that branch
> end up in my shortlog in the pull request to Torvalds, but I usually
> just write that in my pull request letter and that's fine.
>
> Yours,
> Linus Walleij

Kind regards
Uffe
