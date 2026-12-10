Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925619;
	b=Af7jMv2e+dcW2wEwbA4hoezRR2cFcNagSTDjFIEyDtBAO49dNB+DT3kDzdd9EjN6SURu
	 K8MeWr0JQTyYSyGY3xrS2zLAxiMZYWFchvIg5i8bT/OTvCbW37hTkYxBkE2EIH1h1jkXl
	 Bhe2lXCv65IgvIblF6ef2PX9k0wtn1yOb1SVGs+TC9MgGxDc1N5YvC83ShGhAewJ72EFm
	 GPmUK2ej8WYQ+4HcZKPJEV1R1bIJPtNPTAfq1IWtjYJZoNOePRaz7KSulBwXQXoLTnDWc
	 kfEcJ0g3ascTAfj1Omc4HCrxP7fxBn1ngjD5GkdsXt7OQ9rqLMRznb/fLIeFF0nvzTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bsT56CJCAq5x1o3mCJjHm6qRtIO5Qx2KcVmKKYGi28Y=;
	b=Putmlbb2l/qbkQEvJefzhrLiLmnM0SBGXolS2qJS3Ly9aI5imjNE9uUDktY7H13nia4q
	 kZwaKjGCIPsfrJZzhfHF5CVfWbv3PQXRhYKlcAFmYfZJj3Bj4gd2hf64oh+UFnWB0jRW0
	 TvYzISd8L3DMMVYqOpdt7wjJndBAQeU+rd0x3w1UnOS2dYj6Vmkh33YXVHeVpJ8TChIAm
	 /1phkKwgTr5+LkccqBIBvyxd9DiOlx1vnY24+cVsGAwcaKlbnTP6NoTPYsZW+hszp9z2/
	 bF+563d2auPvbDiujrgOt8njRaDIXCUYM06I+u8n4Uj6y2Ts4NYkLPyBzqTaT/crM9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9rTi16e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qzgllygw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F850606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F850606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9rTi16e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qzgllygw
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAG0JcQ2667847
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bsT56CJCAq5x1o3mCJjHm6qRtIO5Qx2KcVmKKYGi28Y=; b=C9rTi16eBPfU7j7c
	L4em95VemySCiRA0OUR50TFpKax7jzkwzeKvijz3t1hMBp29A4bQ/FkqGsAdlOT3
	YmaH/Za/+8UuL3Uh6sJC15juEKAjVgAH1+zdTCBNJL1am7u4i/OizUreMPSoTekr
	6i9XIFbyc4fF71Dbl4/VB//oWCZVhfU87WGyVeYQP+zUmXEJGPx1I1ecAZV/BYJo
	QOqB97hwSJQ58mhH4HBrmhZRgb3a0pD2/CR3bTeugH0qJ25TFMysD0ogU7u5tZIu
	4uvUgtm+xC9Cq2+wJIuDod0bwk1hJTgVQ5LOb0q/UStQ0vi7iwcZlJAEhBI8OFvq
	uXqqLw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s266t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:17 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso32894a91.3
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 10:00:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925617; cv=none;
        d=google.com; s=arc-20260327;
        b=gzOvJlkco0hExOU1IjIg6n9krhXpECM6N4SCmE3VCLKceTDlMWXyiHZcx9X2rpOzt1
         Z0YS8jSTp9nIYGZdmaJbmcA4cjpXsZoOX6RAnUqZ/xPI2YnmTCZJ+gQSvKGLydSW8FkQ
         yg2y46/lawfEm5reI0+2BA+jD0d1B7YgAjY0N/at9PT4s3ofiPURwXDchOzbIUOGr5rS
         Rc9mWXekhDAcmZt0Ynpp2HvD07D1XiyL6AgwoSg1hhiAgSly5fEfH7ITKj7FwYncs/gD
         aYxgnsD8n8iwh5Frf9VNytOtWplHQCGuFGF2d8+Q3lzn35P2BI6hN0Pmby1gkP9nEAl+
         qbbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bsT56CJCAq5x1o3mCJjHm6qRtIO5Qx2KcVmKKYGi28Y=;
        fh=YXgOLLzgqNCadcHKXQYGbLe/TTI3Ac79kk9YGrZ06/g=;
        b=n0vyhDrOIrf4hlWU7i1bmB48siVBvpo4XhYSUCAPIeTkzX7i5oXUUXh9Ak/Il5Uz9g
         Q9eV/z6Pt/jSgeIIXk0G3UlKpFXatweLdYYrJnYEOdj9ek0bbQajCgwp3A5baxqjcU15
         /IC55iGdUTr00d7EYCBimy/G06+/XmV1xWBo2bY/m5KfHC/ij2ULZgxVON8UU2H2iFxI
         Qzu2xVEN6bbQrX7CIwrKcuYRF11VTG/5gS5CNgjyNtYBuxS+HMS8LPpnLPV4KXx6Ayso
         Q4I4wpCgSwpGGoJ1y2T4EJ/9fXpkuNqGaJv7/Juq8gNXTjrXFOo13+PWWyhuRvkRHn8A
         kV9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925617; x=1797530417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bsT56CJCAq5x1o3mCJjHm6qRtIO5Qx2KcVmKKYGi28Y=;
        b=QzgllygwnAnysBlMIQz2jgV2BLO6sqj8OalYTc3h76VN35+6DR5qPijUqAgEg9faNy
         RQYsCqVjamVH3u7WKEspsmJ2R6lPfgeoELhri5t2s5Ku/LfRPzUGO2MTqNkyXABjk3PP
         e67UAzoqr9FJhWlwuvSMsupnArauWBUg6LYpOlu7FwKvapiaWxF0OcfTjizKIW3ST1qY
         WTSEFgsew34AIoJlJibY45L7728ggBBVreD2MA/wrbjW/MueXHpQfbEPDaovhae0AFEI
         YOesilUjcG0+v4LGLRPsT+enC+jgrtWrQR+N2OMY7B9wkbkC4QScrVHLXZYN0jRWbet/
         HPWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925617; x=1797530417;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bsT56CJCAq5x1o3mCJjHm6qRtIO5Qx2KcVmKKYGi28Y=;
        b=U3br4rhXcjbzMR4bkT/IVUo5F+1d9wopsdrr3r6Fe0y+h3yOtCW8JfS91t4QlMx3A2
         4l+ME90MKlzPTaaciMLTQcxjTwdD3mx0tmKj/OoD5sAjkkGcnbd5Apnx9MxNgqnJnxYo
         dicOBy67WLRZgNA4PsKgN/ha9mgegvLne35jXhBtnIJNIm24XokDkpootSFmNrWEqTau
         K8J4h+pwRRKJjGzNn3lzATj3ScOuE36KMSZ4AJWjOeF4Diq+Md9OKm2q/6kYMrhCoNKh
         afPlAFruBq6lZ7+uV/eep8VfyM/EqeAKKEXh0lCwWbhxS+STopPDthXLAc1J7MPRo63u
         qTzw==
X-Forwarded-Encrypted: i=1; AL+hErEQVyEK17LQJK02N8X8qbhLHmk/Imqm98v6RJiFVDn+rlBqtxFyIIGtcs5wu993ldGfLu+JXOjAyg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGu6NCTK76SCmtRf8sbsqEi0N6jk2I1YVf0VW/nNvCd9A0xiJXA
	cvgqflBpKfgcQudsIDlqndRAaMsUa+8LphSINzea7TLHGxboQoyptnNPEtqSt7qbjbX7cJwpAC7
	s0fOUaRF8Sd7aO+fPnf0J/1iUrH+LMlV0R11BRr0X7gcThtOfyBt+6tOMOdmt5MCrWNK9dIGJ5s
	zebntPFMc4JRYkQbJxACSdVlMBRz20UX9NLbuK
X-Gm-Gg: AZFdTZdA8JLR+0qPd8p6K/SVw4Srb0wcHLwtcnUMtP2p9uMcbsQWhumgTw1ylwmsSgj
	f8OBCALEHrrfJo2cRbAJhxkM41gE82DozEcP5z5vOT1YEWutAhTsKIEjxKVS1ArL19kqAs9KxxP
	4bC9L6vQWmeq3avxv4GMRy41oQdX9Ux16ey7A/OFWf/s6uonngs/3KzyNdRw==
X-Received: by 2002:a17:90a:1c0f:b0:3b8:7038:f234 with SMTP id 98e67ed59e1d1-3b87038f5a3mr4412732a91.2.1796925617024;
        Thu, 10 Dec 2026 10:00:17 -0800 (PST)
X-Received: by 2002:a17:90a:1c0f:b0:3b8:7038:f234 with SMTP id
 98e67ed59e1d1-3b87038f5a3mr4412716a91.2.1796925616531; Thu, 10 Dec 2026
 10:00:16 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122205136.138173-1-dario.binacchi@amarulasolutions.com>
 <CAPx+jO9kioaEq14zdqVRp--eqvwS87MG7j6Ztg30Xs91wdOEHw@mail.gmail.com> <CABGWkvqv3HEL+=-bd7XkWvW=05JjNmK7sZqt5vMtyPD-iUXYug@mail.gmail.com>
In-Reply-To: <CABGWkvqv3HEL+=-bd7XkWvW=05JjNmK7sZqt5vMtyPD-iUXYug@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:05 +0100
X-Gm-Features: Aa3M54pqED9IBN8istJre9AkXezpCxOPWt2xpJGXu4e5Cwx7dwPf_XfhFmR7gNE
Message-ID: <CAPx+jO-q504FfVwMug3dOmPWOC_uza-LvJYA9dqOsdoYGj0prw@mail.gmail.com>
Subject: Re: [PATCH v4 0/4] pmdomain: imx: Keep the domains left on by the bootloader
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Lucas Stach <l.stach@pengutronix.de>,
        linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
        Peng Fan <peng.fan@nxp.com>, Fabio Estevam <festevam@gmail.com>,
        Frank Li <Frank.Li@nxp.com>, Jacky Bai <ping.bai@nxp.com>,
        Kees Cook <kees+treewide@kernel.org>, Marek Vasut <marex@denx.de>,
        Ming Qian <ming.qian@oss.nxp.com>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
        Sascha Hauer <s.hauer@pengutronix.de>, Shawn Guo <shawnguo@kernel.org>,
        =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
        Xu Yang <xu.yang_2@nxp.com>, bui duc phuc <phucduc.bui@gmail.com>,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX1/c0vZRcz6g1
 g4W1iIKo8rYyWjOMUhgX7innioC/lAdcYDoQYH8mPc08nvGF+eOJuZYPj7Pwzv2X82htvBzhA0Y
 6I7pevzQKrzDN5c7+q3hr5hdXGAPXGZhDY0bicnBrVDMfDbbA4g7FaalOm4vZlqWci/MzHBWohk
 Z0fqFzM10l+7ajVqssE1WlKFoN5TF23Ir8kbQL5HSH5IlC8wSr/ltyf2YSvNRyewri73KgyFFdt
 LdHTCvOIc0+kb0qRV5cJkgYAJoE/4FfsMAH4U2DwemBAyoJlOeDftm2aZ4P7r/7cXzLQi8dS0BN
 HW1/TWDBvGFj2nmt54C+1L0LCNyfdun6b/kbPWKFWztiqXnB7KRVl5dgRHM2wlmBBIq/XzkPkw0
 AwxXeuVXxkNfGObiwFXrxl9xKO09f1n1tKNxkkyUPU+8fc5WT/q/vGc5bwpnF00uFYvBjx1O7Sn
 waGVtvxtrW39hzGwsaQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfXxc5ou1Z8pRTz
 oCTQkezdhcSyqk7pODC0zqUgoqL9Bgzt++J3/NFnZqlqE9XL3EClPYinFwrkenmCtB0PktjDq4Z
 jr5NbEdPICx+KEOGVvtnWJ6ekRfUqzY=
X-Proofpoint-ORIG-GUID: nSWaecfj4wrZAlLcM6lRziIQapkKWGAK
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1ae8b1 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=r4OjQRZgDwFT0wjx:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=iP-xVBlJAAAA:8
 a=EUspDBNiAAAA:8 a=KD1g33ze4SQHK4YAthYA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=lHLH-nfn2y1bM_0xSXwp:22
X-Proofpoint-GUID: nSWaecfj4wrZAlLcM6lRziIQapkKWGAK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Fri, Dec 4, 2026 at 5:00=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> Hi Ulf,
>
> On Thu, Nov 26, 2026 at 2:32=E2=80=AFPM Ulf Hansson
> <ulf.hansson@oss.qualcomm.com> wrote:
> >
> > On Sun, Nov 22, 2026 at 9:51=E2=80=AFPM Dario Binacchi
> > <dario.binacchi@amarulasolutions.com> wrote:
> > >
> > > The i.MX8M power domain drivers register all their domains as off.
> > > A domain left on by the bootloader, e.g. to show a splash screen, is
> > > then powered up again by its first consumer, which on the i.MX8MN
> > > turns the display off and hangs the system.
> > >
> > > This series reads the state of the domains from the hardware, so that
> > > the ones left on are kept on until their consumers have probed.
> > >
> > > The first patch fixes an error path of the blk-ctrl probe. The clocks
> > > held by the last patch are released at sync_state, so they stay on
> > > until all the consumers of the blk-ctrl have probed.
> > >
> > > Tested on i.MX8MN (BSH SMM S2 PRO).
> > >
> > > Changes in v4:
> > > - Register the power notifier before powering up the bus domain
> > >
> > > Changes in v3:
> > > - Add Reported-by and Closes tags
> > > - Drop the runtime PM reference synchronously in the probe error path
> > > - Keep the bus domain on while the state of the domains is read
> > > - Remove the domains before releasing their boot-on references
> > >
> > > Changes in v2:
> > > - New patch
> > > - Release the resources of the domains left on when the driver is
> > >   removed
> > > - Take the references once the probe can no longer be deferred
> > > - Clear the boot-on state when the domain is powered off
> > > - Release the references when the driver is removed
> > > - Rebase on the changes of the previous patch
> > >
> > > Dario Binacchi (4):
> > >   pmdomain: imx8m-blk-ctrl: Remove the power notifier on probe failur=
e
> > >   pmdomain: imx: gpcv2: Keep the domains left on by the bootloader
> > >   pmdomain: imx8m-blk-ctrl: Keep the domains left on by the bootloade=
r
> > >   pmdomain: imx8m-blk-ctrl: Hold boot-on domain clocks until sync_sta=
te
> > >
> > >  drivers/pmdomain/imx/gpcv2.c          |  77 ++++++++++++-
> > >  drivers/pmdomain/imx/imx8m-blk-ctrl.c | 156 ++++++++++++++++++++++++=
--
> > >  2 files changed, 223 insertions(+), 10 deletions(-)
> > >
> > > ---
> > > base-commit: d0f871bfb831705d9f55479f5b2b40f636ea7b16
> > > branch: imx-pmdomain-boot-on-v4
> > >
> > > --
> > > 2.43.0
> > >
> >
> > I started by applying patch1 for fixes and by adding a stable tag for
> > it. Deferring the remaining three to conclude on the reviews.
>
> Peng has now reviewed the remaining three patches too. Can they be
> picked up, or do you prefer a v5 with the collected tags?
>
> Thanks and regards,
> Dario

Patch 2 -> 4 applied for next, thanks!

[...]

Kind regards
Uffe
