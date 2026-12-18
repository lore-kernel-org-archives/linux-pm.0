Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797623993;
	b=yjGwgSwrboUQmQDjXFxFZJ1CJFycRRPMhgicvjLIBTlOBK78yVBrPvYeFJdbqbdXhiLl
	 FvoZLQwH2bcKFy60k3Jwp7D2H64IxIBor6razPwcLKQnyYp3QnaRAvM7OhaFl2WrIDAuJ
	 xjP7RULmNXiLOhHKoyNjMBKDO/9XmIJiDsBBsXg181fTR+d1I6mdvVfH+hueGtsLtJ5Gp
	 OxYapj6IxFUTn7Da/nWAN/4rZxbSCMIIpgi6SsYNckGJ2DeONR1M3fs06/6k7et7UeLzD
	 dLkBR8JUdw5QhdtZbmjJKPF/K445e5MVBAdoyJFos+Ad9X5Ovb26/+t6GwUBMmfIL6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=q1Sz4pwHBrCmmrIauib05ECQBHlLIGxGsEdh5AhBuec=;
	b=Njg8c+X3vGsYo8Vc85ldTjVAarD2pepzSs0vJQbbAq/2W16qAy4d9lF9Hcm5XY1/dr8y
	 YeWklZca9RPtCv5iE+Os8ySrgUMXiblYxw382cJYtdBb1D3pnmMOqcUGs4v1h8kAe3u6U
	 SC4o20Yjc9+gboQD4ITDR+DyFcWp5ePHBQ1mVu/UV/SD1JC8gz/fTa3zX2Nck45IeCmeg
	 aFQLr2nAW21JfIv07QvaGLGdwSseEkpA+BZngvm6NkP1I+TSli6qLOyEzNrT8e0IMgwcc
	 16P5FeGaPxZaP8tTe/InFe8rBnYOQ9+r/95GUBMf20vgls2VQscbrBGNTheVJLnF9gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="OIGr+/hu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9DF606A337
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 19:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B9DF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=OIGr+/hu
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-680b1c496b6so2378118d50.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 11:59:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797623992; cv=none;
        d=google.com; s=arc-20260327;
        b=RTyzXEUYxK6rFhGSyX8L3jdMs5oXShl/P425rAMFiuzzjOBVwzifnNCGlStn5qmki6
         rkIYz4C1sOX5SpAFz44tKak7QFFeaofCZ9ycBcQ0+oPVKpf58E0cjHUYcQw971MCGw14
         kmbE8iBHcuKh56NBF4sZ213oqWdlRxAmJ8Tm8HK4uz3iZsyGRvYRS6aEYdNK1WY+NX98
         OQvVjhA+QP5baEhnStARd5btLRiSYHAUvclgBvwmn8ClKR9Bvl4MXXRzNbLeGK+hU7aV
         e1a81CFvF4vMNLvpEjVihQc3QXNdh3lfWpvaSW8pxFjdDW7Zzj6rifZLLK1qtzX5U0ke
         Tc3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q1Sz4pwHBrCmmrIauib05ECQBHlLIGxGsEdh5AhBuec=;
        fh=ot6wKRrTeJBaxsOrkLK2OiJYN+JFz38DRUYBwumYg+A=;
        b=MQEx7knxu0vRc86UNRzwbCkF86tI5ewc9h/zgfyAVvlrPltM2SRAf9GeJPFu3rhuky
         PS6b7LwIk7jHjCsDLZrYrSkosvE+OcHbCsPMv/BiUk4f5oILmbhfbtHNpWZhPeGEKQY+
         BAC/s6rmK1DVmLCtIeinEGIdZYfGCGFUbZd4e2aO/Fpw2PF0HsHHyLuOqJC9f8bIn4vO
         eVZiiMBZJcyTtmbPTFJ1qvsNgK7wNetFMdEmX3cbi2rk9yrH8+2sq+GmA2oBxsQsO7Re
         DljV9LtabZ8Fs8C4dPXMF8cxQ5qRb1aG2iUNGIK8NSImlej/jN+q58G963SjTZc9rBPh
         av/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797623992; x=1798228792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q1Sz4pwHBrCmmrIauib05ECQBHlLIGxGsEdh5AhBuec=;
        b=OIGr+/hu1FFRkpIJeUlbqs1YTPimN6X5JyzL2VbLZLDUJk2ckeSVxDMW4P8KgDyt6C
         SXwNiCNCXXNrZ7JN/oJHTib9eGyL/E2zPbb3sMJxJqMWlnvN0FzZZAcfy48N5MoklHFz
         Rq7zCMvk1QmOA87mxl3P5PR5yL1UWIrZSMFhc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623992; x=1798228792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q1Sz4pwHBrCmmrIauib05ECQBHlLIGxGsEdh5AhBuec=;
        b=IBUd9/7nGOeLAhhY178gbEgBbKVl36fG0ni7yNquS2gu6XP4+FPE3A4yrgzuPCQvnp
         3nHrjT6Wrp3GJEMQl2QXIYx/niUyNRILJBNtWDnpTCyHceyH2HNli2qWZxq0rFl/RsGg
         4+GdvWhvguuLjL3wE251d/xsVMTyN7GhzxgMhG490A+msoKXVcnVkH7bG5OLX4MFimsB
         qkRquSnfrwm5wd/a9/52XHBr0oKaBAJ6EXRAGxRs5vutyDd/WsgcryLDH4OTojOy7IPg
         MjJc9t4pkpkPvYaghEJbYAlG3aBDlG/q0sduXsCPiDRvTxv/5Xmq/6Yiu9kMGmU09wYH
         9gTA==
X-Forwarded-Encrypted: i=1; AL+hErH8OAXNZvEmFyDnvWGbCTLYCjgSod6dac1A00cg4kaFWKUwARHyBLo19PIgTm5615/uhTqpU1oFkg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG7OknvTUbtoR3M/nR4zUR3ZdGb/OxZzQW/oAVwQb+pGDsElNoJ
	vRI6LHdCAwPcrbxaHdXPa3ZRaixqDexSvL78Vzal6I87a77FbSjeAQD1KMwYXfw0AFD6X2KzJEI
	rgx8eeA7ZXJGvTuhOHi0n24gOv6gAqwgUE5PYulqHHQ==
X-Gm-Gg: AZFdTZcpbdybaVUS83gimw7Dh1Xgl8q7XeLL7Ur8iPGPOosWBsdwISO+7KezzodBln0
	723vQBS7+MvebVVVuJeQev3pWY7P9Yhjon8u5C55+5EqJanu0JvvC91ai1HxEbL6u5O6EPm6ZHV
	48YKlDIamHcKzk+1vq+1A7Q2MEANpmuvuEq4XvWVbhUs1/i3u+GkauJ/zFIZ6f7mZTYzyLPOjT/
	NzAjTrjt6CSkGzwe4BUu/3VpzmRHJPNwHD9nL8iFxrw6tkwDF9/COA2CJPeNSax1ZjVUPZxf1Ob
	WsT8O26pCeeksiwKKJMRJvWaJvZgiLLP2hE2szuyFfCTfkFetdlygISPphrH49YzNsTnfRuuQPS
	hewat3S9wDnoxjp85JIfZv9BXT48eLTB9eKMcD3t3Ew8HKNffl4tOlH+z4CfrcalaCqJyJgghdU
	pyboHhKRx0BvQ=
X-Received: by 2002:a05:690e:d53:b0:680:6002:1846 with SMTP id
 956f58d0204a3-680bd37aecdmr2060932d50.14.1797623992312; Fri, 18 Dec 2026
 11:59:52 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261030171910.2822677-1-dario.binacchi@amarulasolutions.com>
 <f5ddf27a-9771-4967-a9d0-13c09f588402@leemhuis.info> <CABGWkvor=2AWC06iRvONAAPu6b8SS-JnJYmeALCYg_r4bh3wtQ@mail.gmail.com>
In-Reply-To: <CABGWkvor=2AWC06iRvONAAPu6b8SS-JnJYmeALCYg_r4bh3wtQ@mail.gmail.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 18 Dec 2026 20:59:40 +0100
X-Gm-Features: Aa3M54rPGcL9tYSf7UVDBvmTbEdk8WNVikvOyIehReqAFA3kz6PIkCCdhlo2_yI
Message-ID: <CABGWkvoLVbO=e=YAsaf9TO0pO7L7Wk09ZsTHySb6XuFJmRpcPg@mail.gmail.com>
Subject: Re: [REGRESSION] cpuidle: psci: boot stall/hang on i.MX8MP
To: Thorsten Leemhuis <regressions@leemhuis.info>, Ulf Hansson <ulfh@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Christian Loehle <christian.loehle@arm.com>, Russell King <linux@armlinux.org.uk>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, linux-pm@vger.kernel.org, 
	coresight@lists.linaro.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev, 
	linux-amarula <linux-amarula@amarulasolutions.com>, 
	Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Thorsten, Ulf,

it showed up again and this time I found the cause. Commit
65705b18162b is not wrong, it only exposes the problem.

On the i.MX8MP a read of the peripheral ID registers of the ETMs
blocks while CPU0 is powered down. With that commit cpuidle starts
before the AMBA bus reads them, so the read may find CPU0 in cpu-pd-wait.

This device tree patch avoids the read at boot.

https://lore.kernel.org/all/20261218195611.3026387-1-dario.binacchi@amarula=
solutions.com/

Thanks and regards,
Dario

On Wed, Nov 11, 2026 at 8:15=E2=80=AFAM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> Hi Thorsten,
>
> On Tue, Nov 10, 2026 at 10:12=E2=80=AFAM Thorsten Leemhuis
> <regressions@leemhuis.info> wrote:
> >
> > On 10/30/26 18:19, Dario Binacchi wrote:
> > > Hi Ulf,
> > >
> > > on an i.MX8M Plus Dual board (Engicam i.Core MX8M Plus), mainline
> > > c339f4010dea sometimes stalls for ~0.9 s at boot, or hangs until the
> > > watchdog resets the board, right after:
> > >
> > >   [    0.806123] ledtrig-cpu: registered to indicate activity on CPUs
> > >
> > > On a good boot the next message comes ~11 ms later.
> > >
> > > About 1 boot out of 3 stalls or hangs. With cpuidle.off=3D1, or
> > > with commit 65705b18162b ("cpuidle: psci: Move initialization a bit
> > > earlier in the boot sequence") reverted, 10 out of 10 boots are fine.
> >
> > Hmmm, nothing happened here. Might have fallen through the cracks, so
> > maybe this mail will get thing rolling. If not, I'd suggest you submit =
a
> > revert.
> >
> > Or was there progress or even a fix and I just missed it?
>
> Sorry for not following up. I can't reproduce it anymore with
> current mainline (b3dfbde62cf1, v7.4-rc2+) on my current setup, and
> I'm not sure what changed. I'll keep an eye on it in my next tests
> and report back if it shows up again.
>
> #regzbot inconclusive: can't reproduce anymore
>
> Grazie e ciao,
> Dario
>
> >
> > Ciao, Thorsten
> >
> > > I haven't dug into it much. The stall seems to be in
> > > pl330_driver_init(), so my guess is that it is related to the AMBA bu=
s
> > > reading the ID registers of the CoreSight ETMs while a CPU is already
> > > in cpu_pd_wait, but I may well be wrong.
> > >
> > > Any idea?
> > >
> > > #regzbot introduced: 65705b18162b
> > >
> > > Thanks,
> > > Dario
> >
>
>
> --
> Dario Binacchi
> Senior Embedded Software Engineer
> M. +39 328 0625246
> dario.binacchi@amarulasolutions.com
> =E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
> Amarula Solutions SRL
>  Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
> info@amarulasolutions.com
> www.amarulasolutions.com



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
