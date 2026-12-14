Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275157;
	b=3xPa0Z+Pfanpoj+PVZKPdA9tq0JB/FgiGR9UvgtEVEBhcM/Yl7GOdeaG8eI105fwc/yO
	 Do7N86w7xsLucJSrAPyB4/pvyA9ABL16l50AOO6v7IJVAFlrdSUbeydBQIc2DtYskUokJ
	 KeKP6PQzS66R8Rpv5C9Zs5HbgtWP16JRUW/Qu1bpPfDo89+sgT21kL2iKaYsLzNajBEEf
	 ydvBbg1pzloO72BtJiDj52xd5Reqjp+1YFj6wHLTaDrcBlPONLAXAewSXBnUjTL9Qv/GJ
	 llSIt06AO8DHlKS9cPvaJNTfo/8UzBdPZShBmdVL+5aiaw4Cd5gzA6FKdeDFjkoVoOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jsxMgrtXOTGCxH4oN0TyqFnDK8vboNKRlljkfkZNAHY=;
	b=LRQdZ9yRrAwzeNPkPfV3Y2vK+lY5C81VkLtII66/npCkJXOSDHLLEuVTeDf9nhmbcVUY
	 FHigS7NITL0lhG4ZDojmLo9OryQZf9VQmKYxUkg3jQOnZO+jNESwBJdY6KMPkF+NOGHn4
	 qjroLaqJQlLtbTV5ppTUvRG3US0GqcFFyu+J9SuldwXAZNUGU9uq1JmxHysqchB1wDB1K
	 2BVZa7u5VBEibiQI5yxJ/YHhcUXu7VlE0xklgE4lgpqaIG3b65l9/YExzccYFmDr72nsc
	 /KiKHH0GGz4WU64r1Gt6Fg5uHTbEvVgsuxI0q3g/Gzdkq6iqtvC4Ol8pP+0kFkRcAdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJyJsC8p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A71606A32E
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 19:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A71606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJyJsC8p
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-923e49b8d97so25018276d6.3
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 11:05:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797275156; cv=none;
        d=google.com; s=arc-20260327;
        b=WXAz87exF4BscBPqAYWFNen03fR0J+LWSbRIGE8uhVc+6yYepF5r4EK73axoRqHnr6
         nDNN77PKXtHG91PfphdAMG8Zbw1Rsk8bo0zDElKsEvLCcm+kJyBZmT6UwOrX+7nHDpJt
         Eqms4E/9jR/VOWoYxKSr3exThvBe21WZhM6QsT2ed4bQvljdHdsXhUrN1O49W5L6WNq5
         JDkdfBvGeYgK/x+LwTKhbFTbjejasOBpOy6JICoqbbSAKLJaDmXaHX6J0FirYpf6WJ0I
         5X7kLMybqLrgj/pUIi7+bnHN7sg4qs3wdDTTNRo16KECBY1GGMHf2mynmNzM1EuMt84Q
         Tr+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jsxMgrtXOTGCxH4oN0TyqFnDK8vboNKRlljkfkZNAHY=;
        fh=h7I11W1dio1qxh3cEINus7Pz1WwNnkD/2T4RELTc+os=;
        b=rTVSN/1lSeHGSOSLHgQKtRc6nfwKIMjXp+sf1oBSgD3oa865lo7N3s7wCgkUH1vSQu
         tfSxUlGD8BBRoRUF7buU9xHEiJSHFOY7QFKEDKADVJho7T2tNl27mgyNUo/oowhrIota
         UNMCNR+lDx2GoCdbwqifO+zEIpR6fhZ4qI455DbFYlxpq6jfaZEOPHKU5itZs025ZTus
         QwLnKhOlT4grrWJBn0pV3duSLF45LyDxg2tNkx1JJP/kzBTvwyaH16ApS0NwnGUJjGPm
         fWrEaFPPnwdjbs9PHo3Etcs4o3sMy3PruGV6Xe66cFIZncg+SNz3M27gzrUv2ManS5cZ
         o6bQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275156; x=1797879956; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jsxMgrtXOTGCxH4oN0TyqFnDK8vboNKRlljkfkZNAHY=;
        b=DJyJsC8pKyaG9aHjKtVvkJdgtWx0l0OMRxKmcUrZjMVjlYJO/qVt0WUGyPKOUjTtv/
         Jl8dhfCoE2yMfRVYY49zUj7oQCTc7LmG/qTWpScMkt+IQ9r+6ppICQjxYDvj6dZ/yMlM
         6V+heEs/w3G7RYryMEKmkNsd6V+i4+cWHdIFcIxAtNHTG58rqvkByHB4tT8vxf5LmiUy
         6OaHyZMmuW/hKFthoTLABYwuSplVnjx2/K3O9te1UY5r3w1WvTt89GPE64pSvN06eJu0
         pOt8Iiz6lNsz2N/HYHnkGscmZPmA42Wsvkc+QJJD6Dbq+JsFEIuvg8amTsLNeiqad5nA
         HGtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275156; x=1797879956;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jsxMgrtXOTGCxH4oN0TyqFnDK8vboNKRlljkfkZNAHY=;
        b=0W1Ayb6EZq1UZW4wiH+1ICAoN/Rqf3a3zmbuUSZUVLRV9yahs/Xsal2HVbq35iiASy
         wUWR27e5vcXMR6boKWPLFqm0IE78sITA2zey3zu3dMHm5KvfRYpF4V2z9AbZ3ldETSl1
         EkDj9MllvASjlO2D2ml+E84LZ2PI3AXwmtU7uru9ZiVy/e4f6OMgoqAnnY/VQZzo5CBV
         zEby+20MHiIeJ7Co7abB1mlXaS7igiKCNvytYCnU57AY1aRTz1+ZS4V8kvft7A7aKTxM
         AxEXFz/lfqwEaqRaA1pd0H1QFSUnQVMlxbH7p18TmACzQAeVBY/1QNHaklGlOLi3ISAK
         57tA==
X-Forwarded-Encrypted: i=1; AL+hErH7Iqh0FLvS0ZpoVjSOY00vY3rsSSoYiC76Hy1Gf9uK+A857RaQ9F6AcElxNpqnBQmrOpdRLaV/6A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFjGUkSfrm4TVRGB1F2ThIO/KqAGRFy9eiy5+uXKIPLhw6NLpcT
	ZXmpry//zQRPb5Aq2YR0waehMF1sd2WChysi/OptBFJjkmxXnMa0Dd81u9OmtzxUGLaoLXGKIGJ
	bzXg9Nosnq5QnKip+9JBvM1b44nFcUHdlow==
X-Gm-Gg: AZFdTZetw6znAtP75tTxlxl4xznOPyPkxxSeiM6n3gB7oR5eWkANanzXN+RFDv4wDwy
	/aQL0dPbycOU3KHOo9/Mc82QkUpyibX/bnDcssyKK6KsJOt2jEocpwQAlT49WsAVIBqjbiGZUF7
	5nk5f4XbRlC0vjqk/jqX0hTLVBmE7MHV3h2Mzu9qgMiQlzLUgKCuVXZquwgya1foxQMh86o5+mP
	B2fijQEGPXgiG5ahSpvVng6LwnwCa1BHoyizJltgkzhNC5tehCSbl4OkHLBeIyGo9EK1kAersm1
	uu6lY6iC14ZX2BPiMAPd8nXECcO1sFjyxi+WS24Ga91c41tcWzTfpPBrI3KQCgvK8dk6nrwLOGS
	PmTHqkPdxD9ptRQqhen+A4AKp2fQ8qgZfuKiw2VQCUi+Di3BtjVDCrDIc+8s6vhOsxw5VaA==
X-Received: by 2002:a05:6214:628a:10b0:924:e3c:b202 with SMTP id
 6a1803df08f44-9240e3cb26bmr58491016d6.26.1797275156191; Mon, 14 Dec 2026
 11:05:56 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <194df922f197e738bf19e86be4e4ecd25c141f74.camel@linux.intel.com>
 <CABoscTJgNio4fR60EBOONzxDrq5Ve+8NhqUVa5Z=Nh-DJ=JOxA@mail.gmail.com>
 <20261213133305.14439-1-bretttegart@gmail.com> <CABoscT+f=sumYO9meVX4b0R6+DO0L6AhQ9OR0jdBUcsAqFtwGA@mail.gmail.com>
 <20261214025753.142999-1-bretttegart@gmail.com>
In-Reply-To: <20261214025753.142999-1-bretttegart@gmail.com>
From: Karan Shukla <karzshukla@gmail.com>
Date: Mon, 14 Dec 2026 14:05:45 -0500
X-Gm-Features: Aa3M54oo2FDFms1FW_JMWR5Z408lYMRCCgAvEOfN_nKy3EPU-vZU8fbeGgec7XY
Message-ID: <CABoscTJdtjNBW_NvaGf-jwta2brMAhGhdXuuLPCZB4+jXfxdZQ@mail.gmail.com>
Subject: Re: [PATCH] intel_idle: Add a C-states table for Wildcat Lake
To: Brett Tegart <bretttegart@gmail.com>
Cc: Artem Bityutskiy <artem.bityutskiy@linux.intel.com>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Brett,

Thanks for the heads up. I'm not available to test over the next few
weeks due to personal commitments but I may be available in the new
year to help push this forward :)

Karan

On Sun, 13 Dec 2026 at 21:58, Brett Tegart <bretttegart@gmail.com> wrote:
>
> Hi Karan,
>
> Thank you for the new measurements. Your updated BIOS (1.6.0) shows the s=
ame _CST values as our unit. Your P-core results also agree with our measur=
ements: most C10 requests reach a deep state, and CC7 counts most of that t=
ime.
>
> We tested your two explanations on one LP E-core (CPU4) of our unit. We u=
sed the same method as the patch: enable one cpuidle state at a time, use h=
rt delayed events, and force launch distances beyond the target residency o=
f the tested state.
>
> Result for 0x60 only (n=3D6,928 deep entries):
>
>   - Wake latency: p50 60.3 us, p99 76.4 us, maximum 122.7 us.
>   - Only 0.6 percent of the wakes were below 5 us.
>   - Median CC6% of the deep entries: 99.3.
>
> Result for 0x21 only (n=3D7,073):
>
>   - Wake latency: p50 58.5 us, p99 84.7 us, maximum 128.3 us.
>   - Only 2.0 percent of the wakes were below 5 us.
>   - Median CC6% of the deep entries: 96.1.
>
> These results show that neither explanation is correct:
>
>   - The deep requests on the E-cores do reach a deep state. The wake late=
ncy is in the tens of microseconds, as on the P-cores.
>   - The residency does accumulate. On the E-cores, this time appears in t=
he CC6 counter for both hints. In our CPU4 data, the CC7 column does not ap=
pear at all. On the P-cores, the relation is inverted: C10 time appears in =
CC7 (mean 99.1 percent; CC6 about 0).
>
> Your turbostat results fit this attribution difference. The reading "%c7 =
=3D 0.00 with partial %c6 (15-40%)" is what real depth in CC6 looks like wh=
en the reader expects CC7. Please re-examine your natural-operation E-core =
numbers with this split in mind. The remaining difference from the ~90 perc=
ent requested may come from interruptions outside the controlled test windo=
ws. We cannot confirm this from our data.
>
> The P-core result raises another question. On CPU0, 94 percent of the 0x2=
1 requests woke in less than 5 us, with CC6 near 0. On CPU4, about 90 perce=
nt of the same-hint requests reached a deep state. The behavior therefore d=
epends on the core type. The kernel currently uses one state table for all =
cores, so this one table must describe two behaviors. The maintainers shoul=
d decide how to handle this.
>
> We can run any configuration on this unit. The probe script is ready to s=
hare. You offered in August to run configurations on your unit; we can send=
 you the method.
>
> We must also correct two statements in our patch changelog. The new data =
shows both statements need qualification:
>
> 1. The changelog says that package-side counters cannot be read on this p=
latform. This statement is too strong. In quieter test windows, the PC10 co=
unter did accumulate (median about 51 percent across the CPU4 C3 deep entri=
es). The zeros in the main runs happened because desktop activity kept the =
package from going idle. Direct MSR reads work. Only turbostat's WCL suppor=
t is defective. We apologize for the incorrect statement.
>
> 2. The maximum E-core 0x21 wake (128.3 us) is higher than the published C=
6S exit_latency of 90 us. We derived 90 us from CPU0 samples only, and we d=
isclosed this limitation. The rounding rule of the patch gives 130 us for t=
he combined worst case. We therefore plan a follow-up patch that changes C6=
S from 90 to 130. If the maintainers want to discuss per-core-type tables f=
irst, we can wait for that discussion. The C10 value of 160 still covers bo=
th cores (maxima 152.8 us and 122.7 us).
>
> Thank you also for the "above" counter baseline. About three quarters of =
the C10 entries end before the target residency. The pbe follow-up will sel=
ect residencies from break-even measurements, not from ratios.
>
> Thank you again,
> Brett
