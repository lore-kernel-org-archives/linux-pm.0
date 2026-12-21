Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871191;
	b=EpTnVm/AQtE+vXby7HfelXSzQrXJt8Mc2bsnX5NZFC/h3Kwg6WQD6sFJBOkgcIPNNPj5
	 gN+Y2iaNCNlppMC+G0vHRLjtdszB5n8vDzLXSBsodAXfM9Q4jAktOaU4D3cZeUxqeOUGE
	 KD7NnlE7551PL9Ig6VD5wgg2ymXZq0joEtRHroiQ3EObK/rHXkQ0ZAFfl3lKmdXyfkSbR
	 gSIe1pqirXww8BhQ/1x1JqJiIo1YU/QJTbXqf4NoPNQ860o1Er8Y69dsn1n8j6ii1fgVa
	 c/QODEsrjCnR1iVdaMrAL4pkwBtlqjhl30JO1nmFn1/PoCGNeu7xAWHd9znOofSQ4Qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e1nzZ+i2IcgB1TanvtASmUyjp7NfEknOFmTlXJtQEK8=;
	b=PpoL+sjKxLk6tFFwtareswo+JflgHTTIsU7wV4kWwCZwOSB222AE5UJplBlbF8ENhrn3
	 KpLIA6Mnwz+hQTKTOaQyQzMoxBJeKkwe38pJGkp+o0yLhPeoxSOYb8H4OURYbt7nJAxQm
	 +LEEMYRfFepZKpnhqpGNHppQ48HfR4rF4dkE2lDt70mLkESm4t4IppKb2oXhXx13STjA6
	 cUITam8rsNyafnKrW4PS7MhbLotZ3JZ0Qh5KiZG9T49zsOzkLa8R2Hiqm2LgFiK96fdjq
	 T3J1vYMDnjpKBFs9UhatrZqmu6OZQw68myOmy4HMbddfrMAliuszwqMF1YtbULzNvEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Gs2lWkvu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A708606A334
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 16:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A708606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Gs2lWkvu
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b90f99dfb4so5595607b3.1
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 08:39:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797871190; cv=none;
        d=google.com; s=arc-20260327;
        b=TV8yU4k+g/jt+NuU4wfXch6XHVs2QnWYIV2Yze4NvBwZ0K6zxWzwA2x1WekwigRYXh
         S2m3fYGWQks5DqtDRSeXH7XgMrTj920ZXObGrwI4psXo2Lm7JirUnCoS+rBZxoIdaqi2
         +7a9ZQ8X4RMZNDHKFT58l68baCe58uw/YbvownZLrplMDQ5YMfhc7p6iZMnVHfYx9Zrs
         /j+CyfK9zaCH52n4pzkIrtpV/LsgS12ekWSfPseoSuPk40EornmwRCQLSWha//K4PCkd
         I9filwp4dMY9kCBTAHosT5K8j+dHmH23N9oAer0EgUxmZTPw75qwhC+wTDgSU3+Di/we
         qc3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e1nzZ+i2IcgB1TanvtASmUyjp7NfEknOFmTlXJtQEK8=;
        fh=IbMTnzk63NKbLpMhOHI8jBstJSTwIWbUiQn8bEo4KNA=;
        b=W3oUlp7aHbG1eJdVmpW9fGIqUdVwfNRpZYMKqyeXn9q59OeCbCnzy2euhHGhoCIIEq
         hapa0+bQrQ87q26NnDLKDaS0d4VBfReRZA3k9DLH46+nSNiqvvnc0YFxpkZcPEULeGom
         ztVLrdiLjn74Tsx0tsyeL6l8IWq3ZZCziKeC7bzZC8v9WE4q+D81TI/ZKsFdnDQgYsxq
         yqbm3oB+N6FMLRg/ams4HrFIl8ErOhrJkS+zMHJMKPXO46oGV/z9V0rjXPtUOCMp3xH8
         XwlCxil+p2rNQBsamEYOibzj9kRfc0FIDE5d0V+JVQg/yhrQoY2J2tvRUugckgHItiHV
         xsGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797871190; x=1798475990; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e1nzZ+i2IcgB1TanvtASmUyjp7NfEknOFmTlXJtQEK8=;
        b=Gs2lWkvu44ya/+EySyWrGuvsWBxCnSeNgzQUEbPPLia4ta+DF7SP5bP0M/si7pxySb
         tMSLDH5miXg9ngTXoNHTL/UIJUCkguxfcnGokoKK11k27DYK3nXE+1vpUgZeZ93Hk2eP
         mL8MuevQEtI57bIIhYlFcMyounS4OPLp/0Ox8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871190; x=1798475990;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1nzZ+i2IcgB1TanvtASmUyjp7NfEknOFmTlXJtQEK8=;
        b=HqOFv8jigjjNBZYPAoPLSHdFHBdb6F/AQdETudWXO33TU/Jdhp3c80XrwZYopG4jeZ
         SQSkVQ5bNSLBI8lXXqshvlEWlHx+/gKM89nQBXfs22/G8Mi3MgGDUSMNagVz8+ipAAPz
         089AZxTW2L13qGLK7JL/MY+PwKIopKDeHOcw97u5RaeDAZlXcpeE1Ybvm+s2vm2W3U64
         RdqI8D5mjZ/Y/tF2K2IhlompalFMlSJqyDV5m/CZtOo7aePa0tKwIeqdOEDiOSzWMRy4
         cX4GpshVvb4AYh4CdjNfNiu/Gn9YQXo3y/ffpRHoZw45VI+e9nXDmCd+yJkH6s1CLTDn
         N4fA==
X-Forwarded-Encrypted: i=1; AL+hErFjEAMFMNcGhv7MW/IIzMlxyNqEZoBHbzb5jR5YrVPeKSj9jLUk7RAUt8WG1d2bcUxcBb1DErzHJA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGLYhi3ucR4eCM3ltO+7PsUU25kMT6ajoCmXqOBBoOy4Hr2bwpY
	aI1gn/s1SJmf+aRkx39b03BjFEeqMdCvodBjGVCovhsyL079e+TlqGdY+bbQW2XKCtumeykKojR
	vbQUN07i2wFP/jz9gZgieoL6zzS6iEPClYqx6mXBMBA==
X-Gm-Gg: AZFdTZfBEw4Sw8xG0KKPrElkiX6fkNrVVczJ9OiGi+v4Z5Kwow22cxulQ3alrZ4qUCl
	3RsqIWl09/0K7tbdZRcQMH71LpYyhNJrqNJxfGlnj5P46vkPn9+d39i9FIcrCDPQ9BLHyD5TaXK
	8KfdLmmjuTxpleIKouJlgKR6jurQ07cM1qiDlzaCETOtzc7xuw2jPM623OBybTGJyeX1PxfpXIX
	dnvEPX+NEABmmr0uJ1qjkpQwJ7y0MoOX/H7ory2FM9z7Uop0YdnSnblsQSXnTvC89YGxu1yjE6b
	07JOpkn2m8q7wsFdgnsqHt9Xf3OIh4SuNuyKd5izcZwS3U8W8zGuQpayjOrqZrIFVp7sQToQ1Bv
	1noTKfnOUgkcScsnFeFauNkxOyky1Lkk+n0gJb6I5eQdz/U56thW8cqraXlOMndfJJKfZNuV+gE
	DptEapNzFHFk7P7w==
X-Received: by 2002:a05:690e:4396:b0:680:b23c:6eae with SMTP id
 956f58d0204a3-681da78997cmr1037481d50.68.1797871190398; Mon, 21 Dec 2026
 08:39:50 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com> <20261221-new-sage-elephant-bdcd20@sudeepholla>
 <20261221115957.GQ7232@e132581.arm.com> <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
 <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com> <20261221-dragon-of-splendid-renovation-dee2d8@sudeepholla>
In-Reply-To: <20261221-dragon-of-splendid-renovation-dee2d8@sudeepholla>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon, 21 Dec 2026 17:39:39 +0100
X-Gm-Features: Aa3M54p5Mht9gzLUKu8cWFKCNBZBDHz97KFlijMhsKmPNTxeNRR5xSJPWfBlLEw
Message-ID: <CABGWkvo9TmHUO2q14eioNNaMWGcjzJR8xdLhZ95hezX-WwVOWg@mail.gmail.com>
Subject: Re: [PATCH v2] arm64: dts: imx8mp: Set arm,primecell-periphid in the
 ETM nodes
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Leo Yan <leo.yan@arm.com>, Frank Li <Frank.Li@nxp.com>, coresight@lists.linaro.org, 
	regressions@lists.linux.dev, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, James Clark <james.clark@linaro.org>, linux-pm@vger.kernel.org, 
	Mike Leach <mike.leach@arm.com>, Christian Loehle <christian.loehle@arm.com>, 
	linux-amarula@amarulasolutions.com, Peng Fan <peng.fan@nxp.com>, 
	michael@amarulasolutions.com, Conor Dooley <conor+dt@kernel.org>, 
	Fabio Estevam <festevam@gmail.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Shawn Guo <shawnguo@kernel.org>, devicetree@vger.kernel.org, 
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sudeep,

On Mon, Dec 21, 2026 at 5:33=E2=80=AFPM Sudeep Holla <sudeep.holla@kernel.o=
rg> wrote:
>
> On Mon, Dec 21, 2026 at 03:31:00PM +0100, Dario Binacchi wrote:
> > Hi Sudeep,
> >
> > On Mon, Dec 21, 2026 at 3:00=E2=80=AFPM Sudeep Holla <sudeep.holla@kern=
el.org> wrote:
> > >
> > > On Mon, Dec 21, 2026 at 11:59:57AM +0000, Leo Yan wrote:
> > > > On Mon, Dec 21, 2026 at 11:33:54AM +0000, Sudeep Holla wrote:
> > > >
> > > > [...]
> > > >
> > > > > > The change below uses a CPU hotplug callback to read the ID on =
that
> > > > > > CPU, either at device registration or when the CPU comes online=
.
> > > > > > Could you confirm if it can fix the issue?
> > > > > >
> > > > >
> > > > > Well that is still not complete solution as we may need to take c=
are of
> > > > > the same in CPU suspend/resume path ?
> > > >
> > > > If the CPU is already online, cpuhp_state_add_instance() runs the
> > > > callback on that CPU. If the CPU is idle, it has to wake up to read
> > > > the ID. So I don't see how the local read could race with CPU
> > > > suspend or resume. Am I missing anything?
> > > >
> > >
> > > OK, if it is always local read, then it should be fine. I was thinkin=
g if
> > > there is any sysfs entry that can be force read on any CPUs.
> >
> > On this SoC a local read does not seem to be enough. A read of the etm1
> > registers done on CPU1 blocks while CPU0 is in cpu-pd-wait, until CPU0
> > wakes up. With CPU0 offline it never returns. CPU1 powered down does no
> > harm to a read done on CPU0.
> >
> > So here the access depends on the power of CPU0, whatever CPU the ETM
> > belongs to. I asked Frank and Peng about it in the notes of the patch.
> >
>
> It is clear from the DT, the cpus can independently enter cpu-pd-wait,
> but if CPU1 is running and shares some power-domain with CPU0, then the
> platform firmware is expected to keep it on even if CPU0 enters deeper
> idle state where that shared power domain is powered off. The platform
> firmware will retain CPU0 at shallower state though the requested state
> is deeper. This sounds like a platform firmware bug and it just seem to
> be showing up now but I still wonder how this hasn't happened before the
> commit that moves idle driver initialisation early.

The commit changed the order at boot. The AMBA bus reads the IDs of
the ETMs in pl330_driver_init. With initcall_debug:

  v7.3       pl330_driver_init 0.837 s, psci_idle_init 1.092 s
  v7.4-rc2   psci_idle_init 0.609 s, pl330_driver_init 0.972 s

On v7.3 the IDs are read before the idle driver starts, so CPU0 cannot
be in cpu-pd-wait yet. On v7.4 they are read after it.

The problem is not new. On v7.3, once the system is up and CPU0 is in
cpu-pd-wait, the same read from CPU1 blocks.

About the firmware, I tried a TF-A that does the whole power down
sequence of core 0 except the final power cut in the PGC. With it the
read from CPU1 works. So it is the power cut of core 0 that blocks the
access.

Thanks and regards,
Dario

>
> --
> Regards,
> Sudeep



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
