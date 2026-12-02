Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796210942;
	b=K0c2k+8zAKErqf6ZlahXjJICnfuS01F6iYSlkBooaGi2xDT0aosIBJe6Xi2PMU0J4aaB
	 vGQUlkecKmrZy3PVuni/2ovLtsFqES3s7MyZ6bCO+alMRBjp/TDn/ShoFfrqvrBjyqJcC
	 QjhHRJOTYCJfXJeVXvkc3cKt+U353GrUifPG/aj5wvkRB4yFx1WXAVA+FvKcdB4Y8V9rf
	 SsRGp0ocXDeNdygShAeSTL3Tg3hbsTqPM6P8R9AaFi+slxnHNlzWTzYfxCXSlg5JqjLpL
	 tEwXfr5Mr0A/dXl6z6j/BIQgrS6PeL4jg2zgN+iH0IGjx+HeSnTbAPAR+Vn0eHnqiNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=K7SaUXgVBnrgRma9gdZnyf8hzpI3vr5R3YB13l4SDuU=;
	b=VpB/M++idfMwvY75lx2oojtuc8CuRvg6Dc1KgL579uYBYqUDtJj5F+OR1Ag9173qFxmc
	 oZJ9GjW2VaAz4Vmjiu9FGWwIZQoqV2A/1Oe5Ai56HmbQazFtJy4bWGx9N1I4dPGsnFmnF
	 AKLnuq2fOayArFMj4YMgRhQuRWqwEFTlqR2mdBYDjUlIuxlJPQOng4fQFLwXdQcMPCnbX
	 wlXrIm+t8P86vQpjArRIKJYH/G04xhaxlApqsmj2gOQY6/eYVKwaru8MUcvlxi6EafQPB
	 Tedhoo7IEeVWyDH941hheUXwwvY+EZyB1ITjQcpBQsYK15Em00iYjTWDiGNRJyKuMDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RAph8sC5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 220CF606A325
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 11:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 220CF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RAph8sC5
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db8985419so3050200d50.1
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 03:29:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796210941; cv=none;
        d=google.com; s=arc-20260327;
        b=doWZUUsuFAGTGEzXen1Cv7CdMj+4y15QHqN9lYPNCsF+6gVNnVPQHqJK2fd4NRFPqh
         +4DPTiGWwytXNbPvvBKN8zCJ+zz5nxd/VnVTeB7lVZZMHzVRT/FtDPhDK1m8k7Tpwybm
         OQPOOSLRR97oRlMtdl3/gM76z03haRlv1zp2KSUu6lvs7NH7dwUtXobckxYT50h6f5f/
         vd3s95THQ1wfYDYb3/zDsH21yrdmZ1OOIKhCWLwVgzky2IaHuN2JdEE/vyRuR/c19N4k
         nFdOb0+dcak977DB0DwnUgPkO8fa9Uiv4DKHY4a/6GR1D3RjqczPROA7RjeaYuLuWUnQ
         VSiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=K7SaUXgVBnrgRma9gdZnyf8hzpI3vr5R3YB13l4SDuU=;
        fh=A5+QognXSicRz6CSaar1blCLp3ODfWZvRslqkcyN6ZQ=;
        b=pv5GTtbYlcqbam4fk9gBF/9KcgHt2J6yoBicrjfSk3J7+f0gsll54RITwm+zo+yGf0
         e7Quu0lvtoPuOf4VPeFEKjIkQzDb7Pb8p3A3oE9SL1TR09oG8aDgIZOMrPQpnEku5+Zo
         Ne39fd9ElrDUcVY4X9fN2Q2pit0JHMs/ht7EURKeBvx4Ckpoi/OYkH5fjAe2AITJ9kTh
         Th8dh0CVccqEnEEUEMxqTgKKmlJhcxU5EDdxDYq6WNbM2+2bHEdqGZGN7mG8t1oQeB4N
         YYJMI1Vv7JCGtthYGdIeaG9JH7yjtBw8/LNvVNrndTsbwGL53jXu+Bk/5EM3McKLyIY2
         OpMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796210941; x=1796815741; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K7SaUXgVBnrgRma9gdZnyf8hzpI3vr5R3YB13l4SDuU=;
        b=RAph8sC5tJdwEalm24eon0y92DL8fVLmE8jN9bDUQ7OkxU6xtJxjhDTT0d6rY7sLYR
         lpR4FWytBcaXcDOIvxe+dcTwBvj7r4Ap8+FAnjW8MGDmYcXYdg6+iEJ+NOD1CrSM4fdB
         rCqHdt5LZl3+jg2095G9WS3ecsbbdVxcNfcuU3jHsYxqopDi1utE6buPBE1GiBiyvPXS
         t0TlSrusi67Rcuka1bIbYxo6m3O1FmnotUstq4t2jVUgiy85fErtOpfLfWRPoeaP9LE/
         pDESagWcSYU/tKR8hrmUpVfv/RQSt5V2BKsBZGBQM0u0c07rgfeJSPqItIDO5KOKMaNn
         BRmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210941; x=1796815741;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K7SaUXgVBnrgRma9gdZnyf8hzpI3vr5R3YB13l4SDuU=;
        b=CePnSKZK5UOQ7LWIYsOPnBuVofCfbRK1I85q2hxu1jkk/auJv54UAR71gZ/+YD3Cqb
         4sHCA1uAmII9ojLOe2Blb9lGFOqZaTb1cY7C1yCfgPX73dTK1j6HHl0P7qATfgMicOzj
         B4zehO1U7GY3i3a6hQDyOr242jYPfS9t5yfOtMizmSAADtaI/U3PaawC45HpPquoSvJ9
         A8RUuBi3k+gKmQI8P29G3LTFZOImUMvZZ0J462NNlVJ+ffgogYtvfxIv3IsWHEOc4eaU
         eadxiuH4AsnM0QaKS8Bl0OcpstHM/nGVGotJuc4Ap8lOBWOsWI9yafVuzShAtItlADB4
         kB6Q==
X-Forwarded-Encrypted: i=1; AL+hErFoKUUwFuHaKYxjRp+LWeHk3p0uXJIKsMokLz17/gcP3LONa0OZwS96CrLqw6266kC44GGJ5ia3iA==@vger.kernel.org
X-Gm-Message-State: APuU4Z91k3qqu+xhQSn6FfeDOTnYK6R4BcvzgLeccb2mTkL1eMMDuclk
	U5lU6eMhct2wAiE/kAh9/L1pQOv8WT2EI8UlsgWmZY8Q2ghpBtiUH99HOz8Q1tyUiBgHb58+zln
	qtaTYejUxxWoAkbj5f6o0wjBBk1U7a/Q=
X-Gm-Gg: AZFdTZdL+gdFHjm/upWwps2gBdnQRqruU61T+6OUz6QpU0Im1EdnmjKFhkqbJ3cGerV
	eiZqrz49Oaovujhf61AethlYSTXOM8//VxAwJHxNd7dQ79GITbGklSEcHG9Q7vvyY4hfWV+OWUI
	BtzrRglj4p4jnAdaGXWfvQPY5H2ywa9gmgwdi0San51FeRN/1DJeEKJ4rpbTGqxwYm8kNN6HPn0
	ktXmGii9UZ0UNkzYq3f1Dhfkj9FsHhiKPuKOo++Gf76hldHbLks6gl9GoZRbCdWnjyCwbpERD2H
	sm50cAHR72zspgvucijJaqajaV7rtxhIODBwCEFOw9lm9nADvbIcymujiCyqIQM3IxYJ1P6jO4v
	YjNMQQ3Kvu/zlSksENQKfn42BWAOu0Fhi6840si3pjjiTGtcMEZohkdenZ7Z40hxYyaxlN/dMTr
	oTgXv+Jnwx5UTzH8Z5RBL3O8ZO09no09dhpVNC1LtXUgYNcEabAoIi
X-Received: by 2002:a05:690e:1187:b0:67d:b7ed:26cb with SMTP id
 956f58d0204a3-67df44c5c8amr20042737d50.84.1796210941008; Wed, 02 Dec 2026
 03:29:01 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201213534.343361-1-robimarko@gmail.com> <20261201213534.343361-4-robimarko@gmail.com>
 <b20bc8cf-3e9a-4de8-95c4-28e2d78a36a0@kernel.org>
In-Reply-To: <b20bc8cf-3e9a-4de8-95c4-28e2d78a36a0@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Wed, 2 Dec 2026 12:28:49 +0100
X-Gm-Features: Aa3M54oDz4TCF9JQLW0aoC4trF4aMS0ugg-ZzINV5lG-9SvVYdPmoVRHrTnBFbs
Message-ID: <CAOX2RU5jVu1zge0UtE_pmVoTY=HTSXoWDZC5HeoA02OxcR4iPg@mail.gmail.com>
Subject: Re: [PATCH 3/7] pmdomain: qcom: cpr4: add IPQ8074 APSS support
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, 
	ilia.lin@kernel.org, rafael@kernel.org, viresh.kumar@linaro.org, 
	ulfh@kernel.org, lgirdwood@gmail.com, broonie@kernel.org, 
	angelogioacchino.delregno@somainline.org, devicetree@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 2 Dec 2026 at 12:19, Krzysztof Kozlowski <krzk@kernel.org> wrote:
>
> On 01/12/2026 22:34, Robert Marko wrote:
> > Add IPQ8074 APSS fuse corner data, ring oscillator scaling factors,
> > and voltage limits to the CPRv4 driver. Select AC or HK CPU OPPs from
> > the SoC ID and provide the IPQ8074 array power mux operations needed
> > when the supply crosses its voltage threshold.
> >
> > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > ---
> >  drivers/pmdomain/qcom/Kconfig |   5 +-
> >  drivers/pmdomain/qcom/cpr4.c  | 120 ++++++++++++++++++++++++++++++++++
> >  2 files changed, 123 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/pmdomain/qcom/Kconfig b/drivers/pmdomain/qcom/Kconfig
> > index 7a38fca694e6..37cb042add1d 100644
> > --- a/drivers/pmdomain/qcom/Kconfig
> > +++ b/drivers/pmdomain/qcom/Kconfig
> > @@ -25,12 +25,13 @@ config QCOM_CPR4
> >       depends on PM
> >       depends on NVMEM
> >       depends on REGULATOR
> > +     depends on QCOM_SMEM
> >       select REGMAP
> >       select PM_OPP
> >       select PM_GENERIC_DOMAINS
> >       help
> > -       Say Y here to enable CPRv4 voltage control on supported
> > -       Qualcomm SoCs. The controller uses ring oscillator measurements to
>
> I do not understand this change. You just added these lines.
>
> ...
>
> >  static const struct of_device_id cpr4_match_table[] = {
> > +     { .compatible = "qcom,ipq8074-cpr4", .data = &ipq8074_cpr_desc },
> >       { }
>
> Neither this. So previous patch had empty table? What is the point of an
> empty table? How previous commit could be a functional solution?

Yes, the CPRv4 driver commit itself is not functional.
Initially, the CPRv4 commit and IPQ8074 were one commit, but I wanted
to preserve AngeloGioacchino-s authorship
so I split them.

Though now I see how its confusing, I am open to any ideas on how to
handle this.

Regards,
Robert
>
>
> Best regards,
> Krzysztof
