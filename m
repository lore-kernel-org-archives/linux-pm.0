Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602192;
	b=ah4k6qzlWcSS6S4Z1pUCgt953GYSlvMyD1/IVvIX3APgLhzogzLdTtOSV2MUhnWEaNJl
	 d1gtqGhClJ7sJStLXaXR2iXWnasGwJ7dO6b2aoMkTcntji5+RPv8g8RH5O19R+THnVJwR
	 nAwNXyPNErykNHzYu8ZGi7ita8G683EmkAI1f3kqn7FuHe7m0ztl6ewNZUanwuIU1DuIx
	 AkNZ5Vm0AnB4aZVc75CRyODVi5HJA0/Xfq+3gdJXypSdOlXicrtK4WKoYrMMX1Llzt5CK
	 qqdqSu39RNzBQH1WLhwfao5YxsGNevrPEEcEsckNT/gSH9uN/eB9qnFrD10pRFgmPZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=/UXkZPhh3icCSvBJdZ6M7TpYiarZmDPJfkbz+cQdQpM=;
	b=Tcmj1TZHwoD8QiWXpBpXd5ynF91VYJfhmy5B+rGlBQsGzvZpc2Wx9RWoRVsXCH1UtGmc
	 bRSQcv4SSibfE+szFyvTGjoBvA2EV7+4OMppQlcjBCQIsaPxA/tNREULN3xUo9ioDOXGP
	 SIb90uiRErkS3PPQA28YlgyCJ82HCWj/jzh5OjwohNtuLLwfht9SucfySN5HTqdPiuFAY
	 Gs/i99dQxcaTNKKIh1V3TeI34xWmXkzXYEoAIdCIkBP/QQ5NINfE/XQVbAHE4lNMefQyC
	 P4icpCc0x5PFM8jVTx3gIBzsCqJmBZGqv6BCK94BbudNgWpdXVV2zclh6XiL2TlbqnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NDgI+iWh;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B6F8606A32D
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 13:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B6F8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NDgI+iWh
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so12073775e9.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 05:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797602190; x=1798206990; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/UXkZPhh3icCSvBJdZ6M7TpYiarZmDPJfkbz+cQdQpM=;
        b=NDgI+iWhlIVcf9fu/vfFiDHN2v00UxvKD5TvDUKctqBuDOoL1hZKdKa5GJR4mrtvFf
         nxvvBI5JUlpsVsaDJ4EMSjQE8lXX5wW06RsFqJyR0Gr1Qx1M7I1r4GVhhX2h8KGWNr3X
         hhpsBJR0B8hUQr+4C9Di7WgsFKp10iTWAOKnXlSzlfCKfqC9LEZQ82+M45zYEy84TqZO
         fker3gk0t5554WtjF7mYiIbqzTmpBgnOpxsw7XhvyiekJGDDBftNouVSPpm11pijP8hv
         uOUEoyCsPmu+4lkSzFvGrjGQMLq17ZWvfVqMeg8gFyn0MtjHeYH7/GG9rH7AFGEIKSDw
         KYjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602190; x=1798206990;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/UXkZPhh3icCSvBJdZ6M7TpYiarZmDPJfkbz+cQdQpM=;
        b=knA/cMMy7MT/ZCg7JfKsC6P6QEp8gTADRz6DqCd9GrtiRIYm2+J3aLQT7OMGV4WlEW
         Vo0d+DDSoiEG+CiVeWHUcBEtkxsaYHho9coI2iYYtqkQfhMAuwNWtLgTnamRQjNXTfT5
         +EkwPxXeJWADEJve6V82nG09leXTaUdnQzgEzni9iqajOHCBdonkt/esJrkSx2F9Q0Br
         VdamjSu/aoyZH5Rzc8lMrXGUDSdBasJsvf1p38isQ1lPAx5XKuE7iIb6upbn0/yCctmS
         IUczv56lWsO4KBIaSPXyqv4K1U9xj93AFzsbE0x8Dcdk8jHdmEGcSGttPi8cvg5XMIDi
         slhA==
X-Forwarded-Encrypted: i=1; AL+hErE0FNHCVkS7EP/YQ8oaWcYflxGo7KNt7LGjP5gbpWURs/qifa7dgsJjLO8tXQtB478vdwNOmCO3Bg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH6Z4Q2bKXLOzkvXtZdMAad+s7EXPYByQ6NJ6svrfrOPWmpPYHM
	WQJ5PDJvtLWCGKV+mECsOjmbG5YtOCvAjpiBN1/kQWhXkJr9+3vOBHcC4glNuO1R0iUdbkfBUcU
	wmVuMVeIerA==
X-Gm-Gg: AZFdTZdS7Uo7sv8uqMGGCkJMGkXXuez2F6eLqDxZcZhEtyxeMlnXMopbJwAOHFHIfOj
	YrmOC5akjHS4dIUXTIiu2bt3vYgGB03srYhwOlpidQDXdPYPpNrPmCWh9VrSbJC+D2UAYgGxMzu
	wP6JurAPLU51cz0lrOmfrwxQ0f7uyTbnSe3UOWlSbczlvKU3m13MfqU+3Ahw/0QWmAAeSUkFoPR
	MAmy0kRjVQcFMGAln5jLxBfHBcdb0cmKDvMpUsAV4870VSpjYSRsgY7PTvuzJ67BZfjbK1IGfw0
	7O/9rgViNZt+ON8J0AoVv/7AD9LSoBFcUeg6ejOXXHsXCthXtau0rjjHeQHWAfjq/tKdioVP28G
	EdvVrZUUUbDbteiRh1mG0LPOqZcx8NaMxf5DNBoAWkIfZ6S4VTJFiUBh7i7FwcH1AEl/KIOix9C
	COqCrhL7Zf2W3jz/kyWB3Ai0Za6VbkQ46ODIPhu2t9+gS+JW4fAT4qm+wp4gE8iQFQCW5HKpuJU
	rdjmpz1n0vfXF9aMjaVEpmG2WCy48XjekKYrcQrh03ue618C6buF7d1523Em4YvzuOXHWi+tv1K
	BGGsgIr1TcychQXszNKVuPkouH2EbR+MblliblwRTd4ZfAkSdcxLPEQVjIsaWQHTxKOKeiJbnmm
	/
X-Received: by 2002:a05:600c:3e19:b0:4bc:2553:87af with SMTP id 5b1f17b1804b1-4bd9e0f7d1dmr85957255e9.33.1797602190416;
        Fri, 18 Dec 2026 05:56:30 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm252567785e9.5.2026.12.18.05.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:56:30 -0800 (PST)
Message-ID: <0d7109ec56bbbdf465c28b032f89f11e22de96a3.camel@linaro.org>
Subject: Re: [PATCH v4 6/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, Krzysztof Kozlowski	
 <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar	
 <alim.akhtar@samsung.com>, Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki"	 <rafael@kernel.org>, Daniel Lezcano
 <daniel.lezcano@kernel.org>, Zhang Rui	 <rui.zhang@intel.com>, Lukasz Luba
 <lukasz.luba@arm.com>, Alexey Klimov	 <alexey.klimov@linaro.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, Juan Yescas
	 <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable+noautosel@kernel.org
Date: Fri, 18 Dec 2026 13:57:09 +0000
In-Reply-To: <a5645267-475d-4a78-886b-8d4b26f6d6a1@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-6-46402d9fa4d8@linaro.org>
	 <a5645267-475d-4a78-886b-8d4b26f6d6a1@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Tudor,

On Fri, 2026-12-18 at 11:38 +0200, Tudor Ambarus wrote:
> > Arm FALL[0] only if low >=3D 0 and the zone is not polled
> > (next.unpolled =3D !thermal_zone_is_polled(tz)). Store fall_low inside
> > struct acpm_tmu_hw_state (-INT_MAX while parked) so the rollback path i=
n
> > acpm_tmu_update_thresholds() keeps it synchronized with the programmed
> > hysteresis. Keep FALL[0] parked otherwise, which leaves behaviour under
> > load unchanged.
>
> With the rollback gone (see my reply to the previous patch), I'd
> update sensor->hw from next even when an IPC fails. The core has
> already recorded the new window by then, and the IRQ filter should
> compare against it: otherwise a failed set_interrupt_enable() after
> FALL[0] was armed leaves fall_low at -INT_MAX in the cache, and the
> cooling that FALL[0] then reports gets dropped.

Good point.

I'll update rise_high, fall_low, and unpolled unconditionally under
sensor->lock in acpm_tmu_update_thresholds() for v5.

> > - Earlier next-20261202 draft with counters added: 5 of 5 cool-downs
> >   restored the window 1 K below FALL[0], and user-space thresholds gave
> >   12-16 TMU interrupts/s while the zone stayed at 44-46 =C2=B0C (1079 o=
f
> >   1090 were dropped FALL[0]), each costing one READ_TEMP.
>
> Correctness beats silence :). It's probably acceptable. An alternative
> is to have a driver "soft poll". While unpolled with low >=3D 0, a delaye=
d
> worker calls thermal_zone_device_update() every P ms instead of arming
> FALL[0]. Do you think it is worth it?

I think keeping FALL[0] armed in this series is the better default:

- with a fixed soft poll, the TMU wakes every P ms for the entire time an
  unpolled zone has low >=3D 0 even when temperatures are far from low
  (on oriole, 250 ms polling keeps the TMU runtime-active ~25-40% of the
   time due to the 100 ms autosuspend delay and cost ~24 mA in earlier
   tests, while FALL[0] stays completely silent, resulting in 1 IRQ / 10 s,
   99% suspended, when no cooler probe is hovering right at low).

If hovering on user-space thresholds turns out to matter in practice, a
follow-up patch could temporarily back off FALL[0] to slow polling only
while a burst of dropped FALL[0] interrupts is actually happening,
leaving the quiet case interrupt-driven.

I'd like to keep patch 7 simple with FALL[0] armed for v5.

Cheers,
Andre'

