Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796986533;
	b=G8t0okMc7uq/+KgdMCygijNM88riZn8GuNIfHuzPJTXt5KNQj4q/rufae654afCkJzTp
	 JDm3bzSM8sSzBVPOeu5juHgLNiMmoH4MwUQEtpX0gO8UlqfJXY2XZFqBRkdJ/lUo8Zm59
	 Hf+E49MnIeayzaMpSRAr/lKN9oEiUSALSE5Zvvq1gKVfmzK3EfT5JExNG7CxocefJaX0T
	 V/lkmfOnsBLPD5tGPDJZAp2XdoZXXIvCtuNDbCKUBs35aqkzzDpjDWT6SZ99+kBq6UWyq
	 /c+j6iHpsH6D2qr4dzQjpTeIoW3sm0wFjS8iSGntORNYTq5rq1GSyMIg99S3sBgpB6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RiBHLq1dAkUXoeM6NGUO8OlW8sstwZuFwbKbULixLbg=;
	b=5FfqMfHNZMdJMknfYpK6uk5xvpwwMq5SYI8kTAl1JQzK+AjyZEcNH+w4fi3e39GPPp9h
	 JEHBrG6o4DgByYH293R0IQDlC2ey5Xd/ty/8lSNYAFZiEKv/wbXp4wyABTv/Ry3B6l6on
	 N52GIXvxnzStab+feSKjJWvg6ZuwjHi5g7v52y+rDlI8DADKqgMNRKa8PmQ3JH7vAq8WB
	 t8OnG+lt5R8eVaWcF5TKzCgtB5kjjZpqw2RPlk6a8GlUpftxMMsAhuwLzzDSqw+oMwuld
	 lxolFVj23H319xav5lZfxXPKnQIi9LEyXtVB/30Di9eU5kwmuPHYw4e6d8Pwj/D2b8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N0m1g8F5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WIph2gaI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6184E606A31D
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 10:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6184E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N0m1g8F5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WIph2gaI
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qGF43115512
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 10:55:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RiBHLq1dAkUXoeM6NGUO8OlW8sstwZuFwbKbULixLbg=; b=N0m1g8F5phBc6nMp
	ajOP1/Gu+TB2FJOhPMBeerDMvr77s2tkkGJOYWLgZFqUN+393FewQElt9/TMgOp4
	NY8V4n64tOuKTAG4ckYV6lSk820Jh2pHdypc98Db4QZSP/w7+9gx5Fs9jQQoemts
	rJVtRTerVMgJqJlOAa20LVusqdZlVItv7sECDKREVvbgMkaRJED6tLJ42f1M2Hse
	KGaXg6FuWf45I2W5Wyx2fm7ejIm45K+LqGlXPI48x5tC8b1DOKwsbUS8jVaWoaMm
	wzps/NwNg/5Pco/0knnJY7EP/X3/FrIVpDEpfYTLgR3+d6nN+TEXEChUXQ7ODmwG
	duGAIA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjpnv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 10:55:32 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f398eed127so11108855ad.1
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 02:55:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796986531; cv=none;
        d=google.com; s=arc-20260327;
        b=IaI8TLps11UDu8wOjdN+wuOHyfBJg2YhvJA6FBRmR6JWLvsYNFn2drFtvKniZ/8UHt
         qnACL0mW+F705lb5x9avFBudmQ6h2uIzDuFCrKQkxa2f9q1hiOyO1qCbP9JbLpeQAPQY
         VP/Qdf/YvceiCi9pzP/d2Epq+vYk+KAx7df8WU/48ZpCQNfRuxJRW2vx+zj/TBmdf4qm
         MhTBCoyp5SoqdepKVChH8UkJHsd3+8H5EFIwxFalqRaB73U3MxOPNEjWoRu5r71dVcKG
         uSHpdFi81mLBcAo777i4yBA+WURD2XtfqTjXAhErIkdfScu4V/39WGtsv5Gh8SSfhr4T
         X3RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RiBHLq1dAkUXoeM6NGUO8OlW8sstwZuFwbKbULixLbg=;
        fh=a6qPuZMExPt7RF+9U8PEkWGwEaPAPK51FUc83D+J3Go=;
        b=mAw8lr8CSl+LRkPYhzjKLC1eMIaoX/3SaGiF0MIeLcY08Xxxsod+bY62PoKAbIYVhZ
         R7zQ/7MS5t498WWFQCj0yXmCU5pG3iHaAyoRHljWgAhVnKeFPuUqkMuKktq0zrHMJcDz
         tWR0U2cVcaTwHBrZ8oyz+qVVEw5Ucvn28ebsa/CIDj6fVB79J9/Q66gvfBzfKzg7aV+O
         doSxtTpi13aYlvCeGgQYYfqpbgQP/XjRXaiZqxwUSmusuuxEA2Ju1KwusOOLIOEHXTEY
         COnPuKsxezrP+o97GKlyzrK2NknLKFQ9QuSJ/F3JzdVxeqffawg8TAufR25QShbChthz
         zA0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986531; x=1797591331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RiBHLq1dAkUXoeM6NGUO8OlW8sstwZuFwbKbULixLbg=;
        b=WIph2gaICBfbgA+Ggk4nKTMr2GAIZ55VG01DbUvmHNhy++kt1O48aFjHyaxNcYJALW
         82e8dTo9HAtm+2wjGjUXpqUU6o3Tq76e/r64MjKRkbw1zU//MHW7Xl7nut4wSTiIbdcb
         xfqPxPAbAtNv7taAkKwxRPfWIL3Siihvn3eWU6OCclb4vqRBWly5iXcTxMW/ZsopDLfg
         Xc4bSVDxRueeO2OyVlx34kz0jnwo6+jsecLRrKntBVdIWt8ZY+5xqFlf1RjCHlNm0pKH
         k/l5ckiSW/M4kOI5UZLtO6Kif1bZJDtbqIFDd1NC7LNOC847PKQaX8j2Nzyzq+3I9XoE
         vHSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986531; x=1797591331;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RiBHLq1dAkUXoeM6NGUO8OlW8sstwZuFwbKbULixLbg=;
        b=rnF5E2xlaCen7WNf8BQ4WUAnhBu3lhcbL9m3aecNDrohECm8a2eisHg8sMS6P7gxwC
         KoGxIkpkzUTs2g9RHzhl/uXt3ODCocWCR6YCWYjrAVduXeDHTqkIv+tmeWGRmwn6C/X6
         Okk6BWAZ/8KB81IIGNCqj25xvyrJbCoESF/8W+bXGDHJf96OyzIxw3WhP4HFpslowOkU
         TJgI4pQf/+6SZWX9yJcubwDivdz4+kleuPyARuIhW8Ni+nKWDbsF9WvMVTyCR8Uwot19
         dKV9Z+9s5XHLbIktQEjOsm+xMRIJZCMTQEqZZW8c7NOlzesaKcCUrNPlXuTsNQA5GU0u
         mSBw==
X-Forwarded-Encrypted: i=1; AL+hErHGgQAXKs8x0jp654pMdDpT0HjQQHzHP/adDhhXf87qLGwRI9+ERjpYOe1gNmLnNGetQtbnR9Y3jw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0YJPtGYXrX7DNnrIqXeaA+4KgOo2ZCQXDEb1RuQKIBEj00Qob
	e6bhbrG2kZ2UcmIvF73VKvzIEg6vJ6r8zIgmwz/nsDWGAd32aRnoHdNQBD79KhOJWLdKc6dqsyL
	nI9r+5AdfzQr/EGnfn2kH/lKpu05+WTwyOxVz+ohmK4X+r9VpopkX6mEGi0IDm6O0wOcVPVb7jP
	KKgY/HeNLdzaK+WTlm/8Zd2lZzA4fEb2zdrd8m
X-Gm-Gg: AZFdTZdNCdpO91pP/RINZFj5ROUAm4XPTWNOXNLrE/sLSdTnIxdaD8kdkpNGHca6LVI
	fXa4RwdxxUDUqx5ht9ant0mFiEH8m2zyySk46cppTVNaSGRMkQ/VpwOOHOx32b/Fe/YuZfm2/ch
	eHWMTmHnnTVpCP7+Q9muf6pgzMzReUWscDkIUNf2RhAMCwnEsSJ+EP96M+A6kRyW6B0zM7
X-Received: by 2002:a17:902:d4c3:b0:2f0:9d08:7add with SMTP id d9443c01a7336-2f47bb1e15bmr25088585ad.58.1796986531144;
        Fri, 11 Dec 2026 02:55:31 -0800 (PST)
X-Received: by 2002:a17:902:d4c3:b0:2f0:9d08:7add with SMTP id
 d9443c01a7336-2f47bb1e15bmr25088395ad.58.1796986530657; Fri, 11 Dec 2026
 02:55:30 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125000349.3385325-1-briannorris@chromium.org>
 <20261124160343.v2.3.I42273470eab028b2ae2e128d338783b5bdcb4e55@changeid>
 <CAPx+jO_Pjjqu3usy1XczyvMOH-Q+tgkZZF5xfTBpxFDJsAAgiA@mail.gmail.com> <axsFEJe0WMpfkRtH@google.com>
In-Reply-To: <axsFEJe0WMpfkRtH@google.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:55:19 +0100
X-Gm-Features: Aa3M54oLVNcUKyEZcbqrCIF-gI-kDrw8SdVkZltS2RlPe6WwkpsVnE2aMb_BOh8
Message-ID: <CAPx+jO_n4JfHynP982fyUNq32m=HFnzo-6biweDZtCnkPWqc8w@mail.gmail.com>
Subject: Re: [PATCH v2 3/9] pmdomain: google: Add CPM power-domain driver
To: Brian Norris <briannorris@chromium.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Peter Griffin <peter.griffin@linaro.org>,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Radu Rendec <radu@rendec.net>,
        =?UTF-8?Q?Jakub_G=C5=82owacki?= <jglow@google.com>,
        linux-clk@vger.kernel.org, Douglas Anderson <dianders@chromium.org>,
        devicetree@vger.kernel.org, linux-pm@vger.kernel.org,
        Mariano Marciello <mmarciello@google.com>, google-soc@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXxXMKGmqNFfhA
 n1ztv3jvdORGnhuxw4tMNmBcHjL3m/51qFLGLurEz0ETnSqlvl9XWSldQjJC/gS7zflv7sScuK1
 NmHb3wqthgaxHMxs6ZtQO4Ru5JITKvjeD2sODNXxM79qeQH9pzKD1TXMIi96GvVvXKS1Is/cpUR
 /P4VzlvRl6y28F+y76r4RUGA7TwROr2vjCYOvXa0lr6kvlhX46Zy6E17299dy1YgTlijNKhA6F0
 vdhVah1YrtOFlnVF0UYCa20dtZziSmGP/aLG/IfqeQ3mGUt1e6eeYD3i9iXfsnEm3OJnDQFFJ7u
 CRYNI4n/uZu31jl/g7hFKM6vWx3pROxnF59Jlp18rt8E6lo4H0FzkwWnasB0UsVLC23xPFltGvZ
 ShQfcwBa9is6CoeCrLdHM6BNbpbCB/1qHQDUuNVrX93Q8iEntlSiE3KEzvUkVkJXQgsvfTmSlBR
 hKQD6WVvsX3wWatJM4w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX6Li99ohgq2uA
 H0J8WPg0cN4Wg0BFyud8xYA/OvhKNEfe/oF1u8PUgiqF4a55JYoWAKo2ZApRmS1Qf+M7GdEtcD1
 I2v9hC2mZlbaFXszKRW1fkI8ZwWoqHc=
X-Proofpoint-ORIG-GUID: h5wHI5XXb80iA6Q-98d7eN8y4_6YoaaN
X-Proofpoint-GUID: h5wHI5XXb80iA6Q-98d7eN8y4_6YoaaN
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bd6a4 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=cm27Pg_UAAAA:8 a=fzzUT357UHJ9MZPZUBsA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On Thu, Dec 10, 2026 at 9:01=E2=80=AFPM Brian Norris <briannorris@chromium.=
org> wrote:
>
> Hi Ulf,
>
> On Thu, Dec 10, 2026 at 03:58:20PM +0100, Ulf Hansson wrote:
> > On Wed, Nov 25, 2026 at 1:07=E2=80=AFAM Brian Norris <briannorris@chrom=
ium.org> wrote:
> > >
> > > The Central Power Manager (CPM) is a co-processor on the Google Tenso=
r
> > > SoCs, as used on Pixel phones. Among other features, CPM manages most=
 of
> > > the power domains on these SoCs. We talk to the CPM over a pair of
> > > mailboxes, and we hide many of these details beneath a
> > > cpm_send_message() API.
> > >
> > > Tensor SoCs consist of various regions called Subsystem Wrappers
> > > (SSWRP). SSWRPs and their sub-domains can be powered on and off by
> > > interfacing with the Local Power and Clock Manager (LPCM) associated
> > > with each SSWRP. Thus, the power-domain mapping tends to consist of a
> > > "LPCM ID" (the SSWRP) and a "subdomain ID", although the mappings are
> > > complicated enough we simply expose a single "power domain ID" in the
> > > device tree binding, and figure out the rest of the details by per-So=
C
> > > tables.
> > >
> > > Most of the complexity in this driver is in the hardware tables, and =
the
> > > mappings between domains.
> > >
> > > Because it may be useful both for reviewers familiar with the downstr=
eam
> > > Linux support for these devices, or for future developers looking at
> > > adapting/improving/adding further features later on, it's worth notin=
g
> > > some major deviations from the downstream drivers:
> > >
> > >  * Use auxiliary_bus. The whole CPM-interface structure was reworked =
for
> > >    upstream Linux, so rather than a bunch of DT nodes and platform
> > >    devices, most/all CPM services are simply instantiated as auxiliar=
y
> > >    devices from the CPM driver, and share the same CPM DT node.
> > >
> > >  * As a corollary to the DT restructuring: we eliminate the use of
> > >    per-domain DT nodes. Downstream DTs would describe each power doma=
in
> > >    as its own node (with #power-domain-cells =3D <0>), and a variety =
of
> > >    custom DT properties ("irq-safe", "always-on"). These are all enco=
ded
> > >    in the driver's per-SoC tables instead, and devices simply use a
> > >    single cell (power domain ID) to refer to which domain they use.
> > >
> > >  * Use devm more heavily
> > >
> > >  * Drop 'no-auto-resume' feature. This was a Pixel optimization to av=
oid
> > >    excessive power-on latency during system resume. It required unsou=
nd
> > >    overrides to basic genpd functionality. I assume it should be
> > >    replaced by more aggressive use of direct-complete eventually.
> > >
> > >  * Drop CPM_LGA_LSIO_S_CLI_GPIO_IRQ_SAFE_ID,
> > >    CPM_LGA_LSIO_N_CLI_GPIO_IRQ_SAFE_ID, and
> > >    CPM_LGA_LSIO_E_CLI_GPIO_IRQ_SAFE_ID. They were not actually used
> > >    downstream.
> > >
> > >  * Drop debugfs test helpers
> > >
> > >  * Replace a downstream "GENPD_FLAG_ALWAYS_ON" (but only during syste=
m
> > >    suspend) feature with simply applying GENPD_FLAG_ACTIVE_WAKEUP to =
the
> > >    SSWRP_AOC domain. This domain is for an "Always On Compute" subsys=
tem
> > >    on the SoC, but it also can be powered off temporarily for reset o=
r
> > >    similar. Any drivers for this component should simply manage its
> > >    wakeup status properly, to ensure it stays "on" in the appropriate
> > >    system suspend states.
> > >
> > > Signed-off-by: Brian Norris <briannorris@chromium.org>
> > > ---
> > >
> > > Changes in v2:
> > >  * Move pmdomain per-SoC info from .h to .c file
> > >  * Remove custom pmdomain debugfs 'state' (get/set on/off) file
> > >  * Restructure pmdomain SoC tables for simplicity and readability
> > >  * adapt to cpm_* interface changes (devm_cpm_register_rx_callback(),
> > >    ...)
>
>
> > > diff --git a/drivers/pmdomain/google/cpm-power-lga.c b/drivers/pmdoma=
in/google/cpm-power-lga.c
> > > new file mode 100644
> >
> > [...]
> >
> > > +static const struct cpm_power_domain_desc lga_pm_domains[] =3D {
> > > +       [PD_SSWRP_AOC] =3D {
> > > +               .name =3D "sswrp-aoc-pd",
> > > +               .type =3D CPM_PD_LPB,
> > > +               .lpb_id =3D LPB_ID_AOC,
> > > +               .flags =3D GENPD_FLAG_ACTIVE_WAKEUP,
> > > +               .on_at_init =3D true,
> > > +       },
> > > +       [PD_AOC_CORE] =3D {
> > > +               .name =3D "aoc-core-pd",
> > > +               .type =3D CPM_PD_LPCM,
> > > +               .lpcm_id =3D LPCM_GENPD_SSWRP_AOC,
> > > +               .subdomain_id =3D SUB_AOC_CORE,
> > > +               .on_at_init =3D true,
> > > +               .parent_id =3D PD_SSWRP_AOC,
> >
> > I think it's better to model the PM domain hierarchy properly with
> > separate PM domains/genpds.
>
> To be clear, I think I'm already doing this? See how cpm-power.c
> registers all domains (pm_genpd_init()) and then for those with
> .parent_id, locates the proper parent and calls
> pm_genpd_add_subdomain().
>
> > Moreover, we have generic power domain DT
> > bindings to use to describe parent/childs domains, I think it would be
> > better to use them rather than hard coding them here.
>
> May I ask: why? It feels like this complicates things (see below), and
> I'm not sure where it really reduces hard coding or makes things more
> flexible -- we need fairly large tables of fixed per-SoC details in
> either case, but now we need to split them across DT and driver, and
> avoid any mismatches.
>
> Is the main advantage in utilizing shared registration code (at the
> expense of a more complex DT binding)?

By describing them in DT, we can allow fw_devlink to see them and all
that comes with it.

>
> > Please see the power-domains-child-ids DT property along with the
> > genpd of helper function of_genpd_add_child_ids().
>
> I'm not sure if I understand your full suggestion, so I'd like to map
> out what I'm interpreting, and see whether the implications make sense.
>
> For the DT: it currently looks like:
>
>         cpm: power-controller {
>                 compatible =3D "google,lga-cpm";
>                 #power-domain-cells =3D <1>;
>                 #clock-cells =3D <1>;
>                 ...
>                 // potentially future additions, where CPM may control
>                 // an external PMIC or other components:
>                 pmic {
>                         ...
>                         regulators { ... };
>                         ...
>                 };
>         };
>
> I think you're essentially requesting:
>
>         cpm: system-controller {
>                 compatible =3D "google,lga-cpm";
>                 #clock-cells =3D <1>;
>                 ...
>                 cpm_pd: power-controller {
>                         // does this need its own 'compatible' ?
>
>                         #power-domain-cells =3D <1>;
>                         power-domains =3D <&cpm_pd PD_SSWRP_AOC>, /* ~21 =
more entries */ ...;
>                         power-domains-child-ids =3D <PD_AOC_CORE>, /* ~21=
 more entries */ ...;
>                 };

No, this looks awkward. The node has a cyclic dependency to itself.

Instead, the "cpm: system-controller" is probably the correct place to
specify the parent domain with a #power-domain-cells =3D <1>.

Then for the child power domains, a child node in DT should be used.
Along the lines of:

cpm_pd_child: power-controller {
      #power-domain-cells =3D <1>;
      power-domains =3D <&cpm PD_SSWRP_AOC>, /* ~21 more entries */ ...;
      power-domains-child-ids =3D <PD_AOC_CORE>, /* ~21 more entries */ ...=
;
};

>
>                 // potentially future additions, where CPM may control
>                 // an external PMIC or other components:
>                 pmic {
>                         ...
>                 };
>         };
>
> Notably, this requires a new node because I do not want 'cpm' to have
> its own 'power-domains' property -- doing so would create ambiguity for
> the other functions within this multi-device (i.e., it would appear to
> be describing domains that should also attach to the clock controller,
> reset controller, irqchip, ...).

Not sure what the problem is with that. We have plenty of cases where
a device node represents a provider of multiple types (clks,
power-domain, reset, etc).

In many of those case, it also make sense to spin of an auxiliary
device/driver per provider type from the parent platform driver.
Except that it makes sense from high level point of view, it also
allows us to put the clock driver in the clock subsystem and the
power-domain driver in pmdomain subsystem, for example. You should
probably do that here as well, if it makes sense of course.

>
> Is this structure what you're looking for?
>
> If so:
>
> This adds a little complication to clock handling. CPM clocks have a
> dependency on power domains. This is easily expressed today, where
> clocks come from the same 'cpm' node and can simply look up their known
> firmware-ID -> PD-ID mapping directly on the same node. Now, they need
> to find the 'cpm_pd' subnode for this. Doable, but would require
> teaching multiple drivers to memorize the 'power-controller' subnode
> name or some similar scheme. Is this what you'd like to see?
>
> (Or alternatives that seem worse: expose each clock as its own node,
> solely to attach 'power-domains' properties to them.)
>
> For of_genpd_add_child_ids(): because these will be self-referential /
> intra-provider children, it requires that we expose PDs
> (of_genpd_add_provider_onecell()) before linking the parents properly
> (of_genpd_add_child_ids()). That seems dangerous, and a regression from
> the current driver proposal. (We could possibly special-case
> 'parent_args.np =3D=3D np', but this gets messy if you start assuming
> genpd_xlate_onecell()... If I'm going this route, I'll see if I can fix
> this.)
>
> Let me know your thoughts, and I can try to prep v3.

See above.

Kind regards
Uffe
