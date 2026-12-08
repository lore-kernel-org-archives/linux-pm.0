Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796752324;
	b=OITPQ4MdlHcb6wJzRzJ2mSfxGsCVYVDPdeSmUNUMK42uqBr7TpyRZbHQ5sgvHlhU4dzk
	 WmqTyYLGaFDZX+HBLsDpPjoFoq+QMhZmg/NTNYSZQpOZ5lUp5Vd2lf77otXJJfr9khXBw
	 9RCUk8/55MO7DpD5EBmp4YoC9yHQKIqDm8uME16VsA9/A/OtSGEY2XTjmblvdYEekKza1
	 EBt3p7GOyOBqXwcqks3+eQ+/WG4aPr5hzTUBRNY9yhiS2vjEpB8l0X69z6OF7FeaHwMnf
	 AmJjXD8UePuUsQ1pytywqla5qL051eBOpCsCjBLLll5LOSV1MI7UUTG8ky0ImFNULVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752324;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BiY/MLHc4wdF6P8mbhr6LprUmHiPvoSYLVaBOKtmY/0=;
	b=LRWblprWlwl3wMaTMvUOG/qjD1HXtmL9KVXqI4yT/iba7FdJIm3U1YL68Fde8sUTcg0m
	 O/IOdIFgOiapG6YthxAWueZ3JbaU4IV/KIO2hJ52ftZK0ZEyJmWxYQPrO0UMNxoSEH+UJ
	 PGX4J7e9Z6He+QXIeDanzyjF3njFQT9ipuqkTwOJDigCNbTvrrDXlNA49qbBwu1TRGzvz
	 mI2TxtVvtsrCIbkOdiDF7MZ1tvRtu9se0NRfeSouUtisgfjRLp44oEvOXHbMAdPrqdxc+
	 T+CMZSckGj2IYRV/wlruoTEJlyqOOprrryJaN9PUDMqdXEM4oK9HTMFe2rU6fc4Y7RA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fYM6BY0Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K+bQaWNt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BCC0606A334
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 17:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BCC0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fYM6BY0Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K+bQaWNt
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HLhc53394987
	for <linux-pm@vger.kernel.org>; Tue, 8 Dec 2026 17:52:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BiY/MLHc4wdF6P8mbhr6LprUmHiPvoSYLVaBOKtmY/0=; b=fYM6BY0QzgVfkjYk
	sAaNnzI+kF7aJTus3rByERN2u1YD3zKH4xwrNKooa1kS1wJPz1QlGf3RNXvMTdDc
	5Y2rVKAjBYEUb8CE1k45JV8JnG0knKjI//aNw4G68Pp9Fx83ADpFN7ixaaWE++hj
	6vaY9/BXUaZJHdIM28ppKjF3t55nbrPIm8mQ2jo/qqg1aIl9hJgZ3KK6Q/BpVPVW
	CCoUfAXjI5KRyzaWP3Yt+g+bAFwq3H/szdPcGg5cELj8sXt1R5607EP0WhdEybVV
	HUveJvmjiYarNEB7Rn5bkVrj3WFXhAqBx0b1Mw2v5sJP83Cx4TP05tH4PjkwxLHJ
	DwJ+MQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcvfgf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 17:52:02 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so45328a91.2
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 09:52:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752322; cv=none;
        d=google.com; s=arc-20260327;
        b=FNqjQhYjYJ1us82r9SKzK9bsiATNxo4zC0Wbm0OCmFUnlFRzyc1bB0lk0V34Z4Nwr+
         QAydjdYl9kMrvFci+HPSMPEyofSWCVl7uzk2icDTc6R43jFACiC9uWWzSKlDFvTanN0K
         ZO3jVXsjdwihAvah/97Ghj593Bzo9xFqKMafE8+6BhLAeN8X/vcLV4kzcIdaW3R63GtE
         gmAh3KvQ3Ix4N5Zjb8GfMVFxbOqxSo64E9OO99G3xi7Je53c95n7BR5ArXgolDnfrein
         ztjk243fvpLyJ99ZwqrhhXlbZ4daAXXdASEIVEXCoNK7tdRrdYn41gq5YWxYAspeecwy
         aSiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BiY/MLHc4wdF6P8mbhr6LprUmHiPvoSYLVaBOKtmY/0=;
        fh=xrFEPlj3uMxx7YK47lqF0GG6SzSlEcGqmCW+xHzT27E=;
        b=GSeJa9OGQlF/0LOJuVKfjGhn+o9cyWZgTqZh/lx0tC+mg5DmQauLqJpEAPeoFFAbiy
         I44MoEiT3uV7pjpV/aV9d41N7KFFEHaQn59Bq5GFODR8CRnG4yPyqfdITgXLzZ2yDuH8
         +h/VKEij+CcMk/hcISDDB5CF4+DJiSv5HugEaAQrOQ0HKDNJHjpwl4RQQ44joca9sAvG
         Le41kbByvsFWI1c14Q6PCDyT9i/yhQMpcr4VY/nqQaIRLYyz9giCMI+UtU2TcnBIdJF/
         kJeg0IjI1fROMNcE6kn6JKf4RpqdEhMwJidWiG1W1pYEymAK0NhV6ppK2IpIDI9FWvM0
         u+6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796752322; x=1797357122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BiY/MLHc4wdF6P8mbhr6LprUmHiPvoSYLVaBOKtmY/0=;
        b=K+bQaWNtYSeluDIVRP/Bvgj+KJSEQOHjEWrW7z0/DWtTZf2Q9xkiBaGsrzzb4Ja1WG
         kkWrWuab7pI0EhQOuA+B4oO8Ntau2SLv2KMlkgeC2CgrGjNt5MmwGWKyjHGegGHyTGwV
         fbRHidat2iRvbCGQLoXYL4LxJ5H3sFJsk3EIWN57PRubZVqVVNXDLSZAjfbr2CeTemLU
         Xn042r2i8PeUsUDsLwivY/mjh8pVV4jcMLTUgrfaF/yXVBIxn2+VBoBo82SdI+7HpqeY
         bu+f8Z/oIoQlJDmzHW0xOe20b9JoVw4H0dGR4fTy9pVFLIGu2fYGGOZT8qNWK9dVmwQv
         VaEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752322; x=1797357122;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BiY/MLHc4wdF6P8mbhr6LprUmHiPvoSYLVaBOKtmY/0=;
        b=Lt26zZ4aiy/J1WSh5GUQTh6NfXZXfv9lbcz2UQz4+QUgN4alOUwkN0BnCjqo4LNHtw
         eijqPtc3C5e8XtX4D61vKMhQRcQ4UgjVuQtVijziyDhEu+zaAI1oKdApF5/ZzzgkgqGG
         6TrFmkDYhju74qFL86xg1cwH1EHM8oPoOzFzY12wvgS4fXk0wwol8sbFXSpHLaCdPOvv
         nYDvvkKNtkcWnqaxjf3C2uXC6W5gDT8sLo/1Fd/WsgYu1vfxpY7E5ibj+yFJUzieHbJJ
         /6p6zxXUijguGuCj6mFVf63eft8uGAfvwBDZVgNs1ucij1Aqeu0TxUegEsquGhMlXMNH
         7csw==
X-Forwarded-Encrypted: i=1; AL+hErFDFM9pm0wL2156dwnGPGw9N90KQIoUXLwmbPEYfCLxa4iP+JlQRauvbEdks6MwZ+0qhbKKbft6LQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHf72/HxjMtfkK+BV/3mgFt/z2zHu5soelDjoiJWHRnSbwaDugl
	52Ieo8zvOibXAvi+iJX2K8cg/sJx/N0yGanHNf4TZd3P/itSw6+UYh5lPM1qdDvbPQLG9tOYVVd
	5WLYu/cFf8QiTyyXKWODPvTS1j0a79KKj2MSUIgmkkVHdPjonufaVyfpkIlXaqO8nSw37UYNVUg
	Sn9fXAOPBayz5hdtkQIWDkRLYjXb030c3sKCd8
X-Gm-Gg: AZFdTZdf6p1wVUaY0fAteHH+F0KArggCq10U0e7Nd24v3hxRZoYZsL2GrUoPw/eKa4q
	ymm1BL6IBWhxVh/4Yz8OHTarDAVbDorbhr8lSBJrjvpxXU1H039JT80kVUyQIyPXfjqe9eMEmAk
	2dKwbDSUFsrX5nE750DqxnfN+UNTSUwcjAqbCnwSrkvWxwhvc6BqNgrlL/jw==
X-Received: by 2002:a17:90a:d884:b0:3a8:a1f6:3b32 with SMTP id 98e67ed59e1d1-3b86f70bda5mr302752a91.38.1796752321689;
        Tue, 08 Dec 2026 09:52:01 -0800 (PST)
X-Received: by 2002:a17:90a:d884:b0:3a8:a1f6:3b32 with SMTP id
 98e67ed59e1d1-3b86f70bda5mr302714a91.38.1796752320936; Tue, 08 Dec 2026
 09:52:00 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208131828.68566-1-ulf.hansson@oss.qualcomm.com> <f6c68205-8d12-4175-b516-e43667ab7538@app.fastmail.com>
In-Reply-To: <f6c68205-8d12-4175-b516-e43667ab7538@app.fastmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 18:51:48 +0100
X-Gm-Features: Aa3M54p6by5-1iJB1OPnWyw_y9dDNx5nEmcpE4Hlid440_A9WUe3V8gu5s8x730
Message-ID: <CAPx+jO-uXEgMr7LsyKgZJCBdZJUs6_yV0T5Edtj5A5kTxXR31Q@mail.gmail.com>
Subject: Re: [PATCH v2] driver core: fw_devlink: Print supplier's fwnode for a
 pending sync_state
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Geert Uytterhoeven <geert@kernel.org>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b1843c2 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=iGE4LVcldBFdBkTZIm8A:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: Zh4Qg4WICTIaf42IEeqC-8Tn7ATiTXyU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NCBTYWx0ZWRfX24PC6eHAgUsN
 UDVbCdkHUNEsPwB4Jh0S+P4jr7bwrMCc8O+Xih+zGHLyRIudcSaeg/l9avcai1gw3IQdYxSxR7g
 G6K4Tb6PZl1ZObO8EWRQn2AVCO4z/46XokPaIDBzQDWXMDeyTNhryooLw6tEv6xrQuaHpsIxMdX
 Qq78QRRjxXqU2f4QPr1MVu8DrfkPxP8MtPQ9BF0X0/z/lE5OJjzmj0aTXUU1LH6LTBQVIsx4pXL
 djUFpLvJhMc6r5GDGUBmq1jShmc2FDxwaKxfor1FkVxEWp59v8+JqMcKy/5tmL+jWGRCAAKWQr7
 X4J7vKLczdyR0lfDqjYmRqzy+QBHmYT6n66YsOUqsQhyMm8NjIhlXPvEgVZMeTJ82edK0p4z/gp
 T7PWfWZUUrq9FoJrHTm9rpjD61aNKfOlI2XMIYufreXXgTFn28c5SBVMwEgiBdaus+Z0rSkcBKL
 wsAu4r8Z8XFLMSulLMw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NCBTYWx0ZWRfX+dRzukKavfXc
 GiSGnZaWAq1W7zJbm2xKAStLYcHvBDtmTYHtVeUIupjBIvGHpjfhHw3twSD+bZZv/zJ65kwaFIj
 dj6Pzg6BlRfuLM7sWRpiXPJEujbpud8=
X-Proofpoint-GUID: Zh4Qg4WICTIaf42IEeqC-8Tn7ATiTXyU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_02,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080064

On Tue, Dec 8, 2026 at 3:22=E2=80=AFPM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> Hi Ulf,
>
> Thanks for the update!
>
> On Tue, Dec 8, 2026, at 14:18, Ulf Hansson wrote:
> > The message that is printed when a supplier is waiting for a pending
> > consumer may in some cases be misleading. More precisely, when a suppli=
er
> > represents multiple providers that share the same OF node, one expects =
that
> > it's the provider's device name that is printed, rather than the suppli=
er's
>
> ... the actual provider's device name ...?
>
> > device name.
>
> ... than the first provider's device name?

It doesn't necessarily need to be the "first provider" that becomes
the supplier, as that depends on how the framework decides to assign
the corresponding fwnode that is used for sync_state tracking.

That's why I decided to use the supplier/provider terminology. In any
case, I leave this to be amended by Danilo (or whomever is going to
pick this up) when applying. I am fine with either wording.

>
> > Unfortunately fixing this accordingly isn't straightforward, as we don'=
t
> > know the provider's device at this point. Instead, let's improve the
> > situation by printing the supplier's fwnode, this should at least avoid=
 the
> > confusion.
> >
> > Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> > Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
> > ---
> >
> > Changes in v2:
> >       - Moved to fwnode instead. - Saravana.
> >       - Updated commit message and added Saravana's reviewed-by.
> >
> > Geert, I didn't pick up your tested-by as the patch is now using fwnode=
 instead
> > of the the OF node. If possible, please re-test.
>
> Same result as v1:
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>

Thank you!

Kind regards
Uffe
