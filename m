Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797863472;
	b=tE3SszsdJMW5+Dm5BGNTieytKsi5lj9DnvrocFnFkvz0WomMvZ5MhplecDMSfshywFAT
	 xPHEKvHG+68gCHBH6Fxj4ywNFKWEHw2VBzB4JM/9Izi4lGbRBlYhn49w+bvoO2XKlqc2q
	 v8lqd4VVoodyjRr1QLfG/el+h5KCmR5HXX/jV4j4DE/i8w5lfov6SIBz91NaQFuwyKBys
	 yTIw0tpBws0sRdIV1wkEukxZHoE428daFCvLkpu5drcZE0IurHDeOFZF9T8wbVKzM5AZn
	 Ie2HxUFTQ9SW8HdLgynjDcVJfNok4+pvXe59x3FPtn60vbrg7+RA3//9YHc8Wn/C2uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1efkh0toDtyLv25PPyt9RSyT0/LipMGNy/fZDdQQ6tE=;
	b=5YYr+F+C5Gz0n/J/AhD+EYkjxykvC/kfF/B7RlZF/lBnUICGK4Dg7P6JKY2QltIqasBU
	 hXHddFWESCGA08IRcwI/UGZpnwqUf8aqdz54r8X1vkn+rpljTdj6ZqhUdYpaNFy6v7Bjo
	 I759n3jnmGb62VgIey0MdK9Do4jxB5UoY/JH6rudSdKlc0ret1DIts630oiE0Zsf4/L3v
	 uMiNFamm+st2mFeBVzz+HyHdL0BItbTMIzDZKeW8Lj601MYpog1EZrK6L3aPLEFOd7Csj
	 kZkI4dOuxb2aPIgbDvVemrHuvJ7La9HBVPvCZy9q3sL8sJ1+2z+TK7xklAWvnw9eRAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=R5g09g6X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FDC606A6A4
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 14:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64FDC606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=R5g09g6X
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-680b0717916so4184598d50.1
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 06:31:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797863471; cv=none;
        d=google.com; s=arc-20260327;
        b=NxKshraRGt7j/LnOJpFnoqz66b2ioGSu5Dh2cE66JmVQf3wk7Y8LHjG+AZDAVtoWJY
         mj40/X5UU50N5ddlVyC5u2ZteTvasE1N6o6/RFusl4Dj07NRiYjvFoF/tsXcFQ/ihM2e
         h60T3wLy1TUnwN55qqLkqukmVOQgFQNUsnAdA8IqbwHEvbSKjD29v4PGSPQ7Bf4YIsBY
         Wfd/T93PSTftH9WaSsWUN15MVvxSraWRbkmKCKsI+w2sWa1zHOQ8cQETpW9b3nJGgX4+
         Y/psLyqEtHoxCgooyNMBIRNwcLFdzD5LFYIkY6p/8URNsRbtXBzXQPCPfwBG4nr0/hkv
         0xdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1efkh0toDtyLv25PPyt9RSyT0/LipMGNy/fZDdQQ6tE=;
        fh=ICKumdeijVyhxRVxD575HITv4zev1DBuKXCaCeo01MM=;
        b=CjIi08QRqQie7jIl2zok9icY9qe+fc1wZUIsX83ycmznsE4EbmtPQ2kX73PbOQBIvT
         +m0F1yVFZHuPyc1uFCaPxdpxEq0pvPTdYaS3YaWKSQ08FCnxfgcKxJoo6+Vyg6Er4zn0
         Kwg2XOrC6V+bQuuS7BjLYj/2znZLjZl+2jmCAu3y6QDHvTpNIlHjxuVifnBlNNWc5xDX
         ASOMO6SwsmVctt3H9JF3BSfsVu/hf5TW/LkiaxKUOIiAhOp/Be5yxuu0VNDaII5nv30U
         VgmzOrxmtUNXKnIpS2KmhHXh1Of9mJjjGUdd6tVbv6my4v2Pn17j+z0M0LFMTUyrTmIJ
         FwIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797863471; x=1798468271; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1efkh0toDtyLv25PPyt9RSyT0/LipMGNy/fZDdQQ6tE=;
        b=R5g09g6XOvZMoHdg/ry8RHMPXhHgu7gSIIQQkAT/U+yzF+E/iMwTzIH7OW00AbExNI
         JI7i9X+1HESj4h/ERQ04lRi7A2nSv2IHv0s24mP/J9VVPT5Beq1IGPQdN5Iuf+h+ULtV
         PavtYF1GAAcOOjXg7InbXS67rnnMMcUxuRgTM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863471; x=1798468271;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1efkh0toDtyLv25PPyt9RSyT0/LipMGNy/fZDdQQ6tE=;
        b=lXVV4UudSgXkCzW2p0LWGRSOKMuJquuHaNHLCh5WSzxN3YihDsSBLyhoEmpLTXgRnp
         rrAy3Ye84Em+oZCBjFJFZouzy0HroFxROXcIRqgX1NIokDoAr+DUoay9CFO4eJRe/51b
         6N1qU36n4cHJ8v0rwFq2zXOlchNLYOMy1RwdTpKoVXPw66Y1+/Y60IBhzAU+TyJFgmgs
         nHbNjJtYFgGbLk1BrjsWL1JDlqVLQLmrmpqW6bAWjNfw5i6fMRAIuFXsIef1V3GBBhb9
         u2RcA1pKg1gVlw5VbuA/lHhQWHgvnRdkudcJGgaXY785kxNPqgkd3cJTiqxhjq/UglKF
         eAjQ==
X-Forwarded-Encrypted: i=1; AL+hErHSt2jfq57MCWANm3unqsmYbTVaX1KHZiGiSYZxouRTk70nP0N7IC6wjxmy6F0kptrslwdi8HhetQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEmf+6EHM/nRrhQHR5GHfppKinSfrpyT01KcDq5+MXQQEXFZio4
	rb6oe94B2mQObqAsDpruA/W83LvkFPelY4YZq9QrFC+X1+BrABJf0xhBaWK5Y7tlgJ0qqET2U9W
	8OIKjoiHqzf3kR5DDIInZ0eU0AN25Rs2qUzmDPKEjWw==
X-Gm-Gg: AZFdTZfaULXzJ8GX9uOVAKW8z7L9zRr3ljxt5gp879Bv4umMBhD5Wwx93c1XsVfXSVk
	j6qWjKg2fIh/q9FVq40sw6+GMoXdeBpki77qxQ9+o2sA/HIWLsJlxe6hNY8IST0oj1XHw6S4oHV
	sRdbiMdUmnMacx/w6SpI25Wf+SHQjbi/mLChvNU/zUMOvBzK1MgNPU4tYAIrQja+JfqV6kvoQ/C
	jdkDJn1u48HH47mg5wnoHnbC0UoabDd1IgLyclm2UdXJx4olVJBFaAJjUNrzyubOfbMlqidaQCW
	tV4n7kDME55+olQxoRBJA60fKe/uDzosHZuGUqpkT4YlpQS8OoP5459qaUGxXhhUj5c/hYFXK2/
	SLJ7kTtF93cGY989guVFFDq8z0Y08THVmG95fFIYTshzLzVw8CGzC9EOCo+taIrHyODXMQcLKvP
	I+9dJkVL5WhXFZsg==
X-Received: by 2002:a05:690e:4853:b0:67d:994d:3923 with SMTP id
 956f58d0204a3-681da78b007mr1020258d50.70.1797863471561; Mon, 21 Dec 2026
 06:31:11 -0800 (PST)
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
In-Reply-To: <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon, 21 Dec 2026 15:31:00 +0100
X-Gm-Features: Aa3M54oe_JbbocIUchO2pWyuHxoBEtu4XINVJ0bVUSGam47wW0JrqHLALYopYC8
Message-ID: <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com>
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

On Mon, Dec 21, 2026 at 3:00=E2=80=AFPM Sudeep Holla <sudeep.holla@kernel.o=
rg> wrote:
>
> On Mon, Dec 21, 2026 at 11:59:57AM +0000, Leo Yan wrote:
> > On Mon, Dec 21, 2026 at 11:33:54AM +0000, Sudeep Holla wrote:
> >
> > [...]
> >
> > > > The change below uses a CPU hotplug callback to read the ID on that
> > > > CPU, either at device registration or when the CPU comes online.
> > > > Could you confirm if it can fix the issue?
> > > >
> > >
> > > Well that is still not complete solution as we may need to take care =
of
> > > the same in CPU suspend/resume path ?
> >
> > If the CPU is already online, cpuhp_state_add_instance() runs the
> > callback on that CPU. If the CPU is idle, it has to wake up to read
> > the ID. So I don't see how the local read could race with CPU
> > suspend or resume. Am I missing anything?
> >
>
> OK, if it is always local read, then it should be fine. I was thinking if
> there is any sysfs entry that can be force read on any CPUs.

On this SoC a local read does not seem to be enough. A read of the etm1
registers done on CPU1 blocks while CPU0 is in cpu-pd-wait, until CPU0
wakes up. With CPU0 offline it never returns. CPU1 powered down does no
harm to a read done on CPU0.

So here the access depends on the power of CPU0, whatever CPU the ETM
belongs to. I asked Frank and Peng about it in the notes of the patch.

>
> > > Just disable coresight on this
> > > platform or don't do power management. Looks like both are mutually
> > > exclusive features on this platform(either because of h/w or f/w limi=
tations)
> >
> > It's common to enable both CoreSight and CPU PM.
> >
>
> Understood, I was referring only this platform.
>
> > The ETMv4 driver already reads the ETM registers on the local CPUs.
> > CoreSight also has callbacks to save and restore context across CPU
> > suspend and resume.
> >
>
> Agreed.
>
> > I think we can keep both features enabled if the AMBA bus driver
> > also reads the ID on the associated CPU.
> >
>
> Ideally, it should be just power domain needs to be turned on to read
> those registers.

That matches what I see. The ETM nodes of imx8mp.dtsi have no
power-domains property today.

Thanks and regards,
Dario
> We can't may AMBA peripheral ID register reads CPU
> specific, that may need some new binding. As Suzuki points out, the cpu
> property doesn't explicitly call this out today and (re)using that may
> cause issues as it was never intended for that and we may break
> compatibility if we try to use it now.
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
