Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670351;
	b=P4vgO66pi+AKdBonB5N9+KNWmaBBCn9jVf3nWa8IE3Wp8tGng0E12k+0HBvUz73qbA+I
	 Zmc6zZvfe8Szg3PRUwwNZNTzDco0mQVHPX/nyosQUXKAvFvnHF/OUgWzS00Jr00zUcNbs
	 5/SuTvmZe2X7wT1GaKXCgIM91sjMogZWk8k+KR0pHzvmWAPPMtvpwcUYoBSGryTgNjIU9
	 1TUt8yoppEIVfWH14W4o0xpEB+qm7+DW8+rV7ej3V450mhj5Yih/Wbg/StFq44HPTtNUc
	 +IiG67PL7flmvEnW3xSeYA+NWLA0K9ARHu3mRGFQyOQspl1SrdwjceJGU4r9ojj53Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=yRbRzyD7GvuHoyIgpYUhbPWne3meGpteOEtRQ/pz6cQ=;
	b=Aj3VfOeL9txTe12naA60A6Pa77nrPJ4CcnxrMOJf7tF0jOu15xuf6EgEtn2PvP+wKJDN
	 gA0IVzt45gk1BTe7cQOl26Yv9I3nJ0LfDaYDf8r7gA8qSGi8ePvGD00ZteAYjeZ5oqXSh
	 paJZdiw9Q+24WMVIae950bnfw2iHUxdFKTBnGNUmYunnLi8X8W1Yp8CrMjSMIUKFexjFF
	 DRDro3ya5fvxl1hlNvSqyk/lZ4DZ5+ce5ViG9LyDnUNH4EuEmtFUoZDt2lf0oAC+7wTbf
	 UhErVYG5p0Ab9956VBPeAnWOBExZDGSWCRF9l77QA2liOxceBkjWj1jhJPpdPXUUOwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rvyvYzju;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83219606A32D
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 19:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83219606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rvyvYzju
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso3075194f8f.3
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 11:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796670350; x=1797275150; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yRbRzyD7GvuHoyIgpYUhbPWne3meGpteOEtRQ/pz6cQ=;
        b=rvyvYzjum4l6wFPrz+Zbr9wPThzvp1bCdNJnL5Ljmi0j/fJlG3bhDGbCNs6/RJcfss
         gXl1HTYOYyQu+RI+eBKKBVejMF7XWaOiua233lQqlswK400s68n3SUygECr6j4Z1sAg4
         oU4cvDEgFVKs6RK8TPinFxcVwVrkNZZiIrqOXm95W57tMM/7xRH4BgBk8k4gTMbPeiSe
         wCT09Y8J2sOintKl6zjazsrF9T3Cg0TB8Kv437Tue+8zQyeSs4mFD2XrR0iTD9pVIPJJ
         XxY0fBp9Q2KO88PboEqD3XTSDCMcX+0SptGmK53qN6j+KXboM23T6OSOLNZYpSm78vGy
         Eq/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670350; x=1797275150;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yRbRzyD7GvuHoyIgpYUhbPWne3meGpteOEtRQ/pz6cQ=;
        b=tldhBo5cNnvEi+RzCqC5W3PeA8cHSlllZIHr6c6mH9GlZP34UAbIOohGitEHAxZqKt
         epllg0//zervB+T5BuKcNW9myc1U2aHvUEKysv8JLgdqreAaJSNmRha6NOwf4DkfMVmw
         83ZezF4kXuFRkA0EIqzrLJgdN0smCkjA/swLPOgRS6BftW7JeHKx/oWDrCQvGwm5e6C7
         Pzt0AMhcsTnal71thRvRyxlWXh86V5fBHTM/5Equ1b8qCFZPWGOmJ1FG0DZ9xWSIT3hZ
         ESd0idzr6yysFGyQUKyYZRYohZIpkYu4G7z8VKmt++haIUF+ztUn7f42cL2Tc8tDUaBm
         3j1A==
X-Forwarded-Encrypted: i=1; AL+hErFfjwQ7DitZzLvd3+5R5peAsX06hk6GUCLsvLdqc410jLy5PA3Rldi39VHMMtCsWIgkS+obBXUq8A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHLvWZma/Pfy04K8yxOS0tpw2c/+bGY6uED4HK2b9e379UFQ7cJ
	/dCRV+SjShD5TOLq5bkAX8FaV2XfsT+efJyz+vi8PLqqkRHGs6xqax5xXfKUZ9EWTeA=
X-Gm-Gg: AZFdTZfTLYAF2zO/7JIC4oK7BF3oaIGwFArzS3Q+P3YjTSmsXqjp4rXAevQYNWm3cAu
	D4T0NoE66hY7Me9XmKP1+GgQBIMoa3J7llO1LQ5cvrD1Wt5NQanzA4bQR7WCcasLEY9ikl+wueN
	xx7bHsWDh18UZlt0aJXXtGC74royn9rocrjHO3jmSW6kpRmDs0MfBffUrVkYlLxwUeX3zNKEpbl
	xexviceUUsddO9bI2GeIjZqbzonVqwfgXT/mh46bqqZzJ5omPNFUpHYa9jXsLeYTdVa+6KSmaO4
	8q0fUX+t4qc6S2J3Oe3TR/aZtoNG07g8lQKVtCt9n6Y+VPI2s+jnr2OOFW0tFAhqmDIJb/2YKqC
	rjMjLIxwH2GMeIMIhUln/j2abHacYoNvSejJJQ8nDNvcwRrMZwhjydQ6dFdi+e+Ljsy37NKNjNZ
	JMvkVysSkBZq+q8UBeS1YY3ZmSP56Wc591WufqTqCgJKU7VUfZpdOc9hOKdFta729dAjpxT+xNW
	rblvFo4xqr/qesIRvSu0uHM2tSt6j5Ie+mHS1+dvF33MM6QJPEThX9nfbu9PXa4q/1EjQiP1YoB
	wEOfqfCnRfJlxQC/63+ABNM3qLjPQtxOY31MOvKGKwvxbbhYHTATIh0+zLTpmPM0Ae2s0hUWR9j
	EDB0Bfl+cv6ycaGPGkBk3aywxyr+TsIquXvwTZmWp5rkRw0eTDqYIVZTloXkPdEgaFaKO3wgJm0
	o/VWWiPQ==
X-Received: by 2002:adf:ea86:0:b0:48d:f996:1814 with SMTP id ffacd0b85a97d-4d1ec81dedfmr19977482f8f.57.1796670349505;
        Mon, 07 Dec 2026 11:05:49 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dd8da3e9cfsm612437f8f.32.2026.12.07.11.05.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:05:48 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 19:05:47 +0000
Message-Id: <DNEQHF7AJ4YJ.33UJRY0P7MJON@linaro.org>
Cc: "Christian Loehle" <christian.loehle@arm.com>,
 <linux-samsung-soc@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-pm@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: Re: [PATCH v3 5/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, "Tudor
 Ambarus" <tudor.ambarus@linaro.org>, "Krzysztof Kozlowski"
 <krzk@kernel.org>, "Peter Griffin" <peter.griffin@linaro.org>, "Alim
 Akhtar" <alim.akhtar@samsung.com>, "Bartlomiej Zolnierkiewicz"
 <bzolnier@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, "Daniel
 Lezcano" <daniel.lezcano@kernel.org>, "Zhang Rui" <rui.zhang@intel.com>,
 "Lukasz Luba" <lukasz.luba@arm.com>, "Alexey Klimov"
 <alexey.klimov@linaro.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>
X-Mailer: aerc 0.21.0
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
 <20261207-b4-acpm-tmu-irq-storm-v3-5-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-5-cf7a288d17cb@linaro.org>

On Mon Dec 7, 2026 at 4:53 PM GMT, Andr=C3=A9 Draszik wrote:
> The driver raises a continuous stream of interrupts whenever a thermal
> zone is inside its [low, high] trip window or at or above its hot trip.
> On Pixel 6, 8 s of load on the two Cortex-X1 cores under power_allocator
> cause up to 2650 TMU interrupts, each of which makes the thermal core
> evaluate the zone again.
>
> Three properties of the hardware and the firmware cause this:
>
> 1. ACPM_TMU_INTEN enables both the rising (BIT(i)) and the falling
>    (BIT(i + 16)) comparator of each slot i in the mask, with
>    FALL[i] =3D threshold[i] - hysteresis[i] and a default hysteresis of
>    5 K. With low in slot 0 and high in slot 1, both RISE[0] (at low)
>    and FALL[1] (at high - 5 K) sit inside the window and fire
>    repeatedly while the zone operates there.
> 2. All three GS101 CPU sensor groups consist of several probes (5, 2
>    and 2). In 3315 logged ACPM_TMU_READ_TEMP replies,

>    the firmware always returned the maximum across the group's probes,

How did you find this information? Is it from ACPM spec?
Just wondering.


>    while each
>    probe has its own INTPEND register on the shared IRQ line and
>    ACPM_TMU_INTEN applies one mask to the whole group. A cooler probe
>    can therefore fire a falling interrupt at low while the reported
>    zone temperature remains above low: even in a single-slot test
>    (RISE[0] =3D high, FALL[0] =3D low), the zone read 2-10 K above low
>    (81-101 =C2=B0C) right after 32 of 35 sampled FALL[0] interrupts.
> 3. The firmware always sets BIT(8) in the interrupt enable register,
>    whatever mask is requested. BIT(8) was only seen pending around the
>    slot 7 threshold (zone readings of 98-105 =C2=B0C with the threshold a=
t
>    100 =C2=B0C), where it fires repeatedly. thermal_zone_device_update()
>    runs for any pending bit.
>
> Use slot 0 alone for the window: program RISE[0] =3D high (rounded up wit=
h
> DIV_ROUND_UP() so fractional-degree thresholds do not fire immediately
> at the truncated degree) and set hysteresis[0] =3D high via
> set_hysteresis(). The firmware then parks FALL[0] at its lowest code
> (0x0a4, roughly 10 =C2=B0C extrapolated from 30-100 =C2=B0C; behaviour wi=
th
> probes colder than ~10 =C2=B0C is untested). Give slot 7 the hot trip's
> hysteresis, and unused slots 0 K so their falling comparators do not
> wrap to the highest code. Notify the thermal core only if RISE[0]
> (BIT(0)) is pending, so that neither BIT(8) nor the parked FALL[0] wake
> it.
>
> Consequently, .set_trips() ignores low and relies on polling to detect
> cooling below low. Zones with polling-delay =3D <0> therefore need a
> passive lowest trip with non-zero polling-delay-passive (satisfied by
> gs101-tmu.dtsi), and while such a zone is not polled, the thermal core
> does not learn that it cooled below low.
> "thermal/drivers/samsung: acpm-tmu: honour low if unpolled" addresses
> that.
>
> This does not stop the BIT(8) interrupts themselves: while a zone sits
> at its hot trip, every probe still raises BIT(8) each time it rises
> above the slot 7 threshold. With the hot trip lowered to 85 =C2=B0C and b=
oth
> Cortex-X1 cores loaded, that is about 100 interrupts per second. The
> handler clears BIT(8) and notifies the thermal core only if RISE[0] is
> pending as well.
>
> Stopping the interrupts also removes the sub-poll sampling that
> step_wise relies on: with this patch alone, step_wise lets the big
> cluster run into the hot trip, where the BIT(8) interrupts take over.
> "thermal/drivers/samsung: acpm-tmu: add .get_trend()" addresses that.
>
> Pixel 6, non-debug kernel, 250 ms polling, one boot, 2 to 3 runs per
> cell. Columns are TMU interrupts, peak temperature of the big cluster
> zone and the throughput of a busy loop on the two Cortex-X1 cores in
> million iterations per second.
>
> Both Cortex-X1 cores loaded for 8 s:
>
>           step_wise                    power_allocator
>   before  22-37  99-100 =C2=B0C  1.14-1.18  312-1471 83-84 =C2=B0C 0.51-0=
.69
>   after   85-232 101-102 =C2=B0C 0.87-1.10  28       82-83 =C2=B0C 0.50-0=
.51

This is confusing. The first column should show number of IRQs and commit
title says "fix IRQ storm". The "after" line shows higher number of IRQs,
so does it make situation worse than "IRQ storm"?

Apart from that, it seems that "after" line has higher or the same
temperatures and worse throughput. The 0.87 vs 1.18 and for
the power_allocator it is 0.50 vs 0.69 -- quite huge loss of
throughput.
Therefore, the patch more bad things rather that "good" things?
At least all of that is confusing, please clarify. Maybe there is some
unclear trade-off somewhere.


> All eight cores loaded for 60 s under step_wise,
> after: 3700-4450 interrupts, 104-105 =C2=B0C, 0.64-0.66 M iter/s.

And "before"?

> Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver=
 GS101")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  drivers/thermal/samsung/acpm-tmu.c | 91 +++++++++++++++++++++++++-------=
------
>  1 file changed, 61 insertions(+), 30 deletions(-)

[..]

Best regards,
Alexey
