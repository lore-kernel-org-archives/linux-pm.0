Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439748;
	b=u/md9w9lxeRD7zgAZd0jwwW9dS5FV1jHSB8dVpQfZk2B9kQwNGdO6AC912R/v+RIl10N
	 bev6CRwyYwX69cYPSr/Dk7eRICMrrz4D4Q/EG2DJ7CnG4E4B4v31jl3/huNE7ejZ7szrm
	 2+96w6M9MAu0Src/AGqv+E1VxXBkuNyE7HO2sBWaTQzVVLoJmx6D9m7bpOD2eDr00l9WK
	 97BhkESoD/pJ3TnrZTlGMZOhIYI2HYJSIicvdNGDIWZ7pmvqLLqtiiriH9Q2IH1CLG684
	 pLgBfM7uw0E1Ndq93lqB5vSlC3/qM8I4Ir3h2lQ5Ukj925bKN8Y/bakvS62Dzee9C1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439748;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=a/PWw4RBa6DDY8gWb63ryS3YJ6EdnWZT7fZ9lYO0JI0=;
	b=v5lq11SdFShMI33jx1QQys0KzY0e8zhWqI4fBiq29pwhAlc8Hn8zr8V6z86Xow8aBbyq
	 tegdbP51NsMKembUPi0MsIdW9q0PTmpCMBH4RkYsfcjDyIKpw86z60lfo2jV6dg5MKh1v
	 DUp8GIHTt0WXXJidcugufi4w2neWhez5NaC0F1e19+imRfwKrmlnxiFKJUIvqb9Ho8Tif
	 vCDJyWKSVzfpmSmSt9MKcrwU5e4PtUP+B6MfrXv52K6R1kZby+MQYMTUeyfikwVB12Xii
	 ph31VTicoepsdgurEUpXPMGMU0x2dt03tSbj+4MbXRWuzUdEplcuY19r8Dk+u4Qa8AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URiH28MH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A3F6606A32C
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 16:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URiH28MH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5684C1F01566
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 16:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439748;
	bh=a/PWw4RBa6DDY8gWb63ryS3YJ6EdnWZT7fZ9lYO0JI0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=URiH28MHPNVsOmlpXeeuGnCaC+/qSPy+RJFvu3ajAPgNNu57ltgiEc4UzhXaTCd6W
	 v/xPx2dH7oXlaFW7/DXYtMeNbpW8y7ZGjXv6NN8unwTCDqFsKOHy42qYhc1DQIzMuc
	 MzB0T7w6XyrdI+PoQUEmkHD3Ib8/RpJMawObrfdePvO0iLmx4RHQHCC3oGxDSqpnun
	 rYP6GIDcIuJqWmue5WAL9PzNHNUhJyeAXcPDOvMmb2u0vhOK10F8qIT92AQtcIJf3F
	 LwkDIHs2UW4r8okdDIUvHbZ8eGtrifKJFC/fFNt22Y7628gWA5x9w7yHUJ29cNVAW3
	 rNAtw1m/Bkeew==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso2107634e87.2
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 08:49:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFaHSZ0CPa82BNN7wMaltn6VwEC9IFRP2v5F0l/PR1TBCG7R0tP1voEZN5TkkUj84whfmFrSY0XwA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ77Rj9pgoP2lkTaO2CvHIOodKnKWlAeKH+xU3qoNBuzLoqMv/
	XveHBaTXHEP6bI1BFJSC0/QMngZuMq7eAHyym/jwz5yOjlItuBIV5G/XChHReuy5h8R2TXghky0
	heEN7jYfEyKR95l+NWOJtVfBTSA0jStk=
X-Received: by 2002:a05:6512:31d5:b0:5bf:fd1e:1677 with SMTP id
 2adb3069b0e04-5c54bff6ed4mr947851e87.63.1797439746806; Wed, 16 Dec 2026
 08:49:06 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJZ5v0htQdbmWBXgVsNeH3urtDsirtYVXxcn8CWxysz_0B+96Q@mail.gmail.com>
 <20261214035628.2306816-1-acaringi@redhat.com> <CAJZ5v0g5sZ9kL=k-QU2rJw6o=QM_WXE82mkopN=A0dYmOc88Gg@mail.gmail.com>
In-Reply-To: <CAJZ5v0g5sZ9kL=k-QU2rJw6o=QM_WXE82mkopN=A0dYmOc88Gg@mail.gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 16 Dec 2026 17:48:54 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com>
X-Gm-Features: Aa3M54oBpclhVGRjF9OhVUpm-kTqj6AfhbMiV6lH5FxRV3iCA8_9742XyHRQJv8
Message-ID: <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: Augusto Caringi <acaringi@redhat.com>
Cc: linux-acpi@vger.kernel.org, christian.poetzsch@kernkonzept.com, 
	mika.westerberg@linux.intel.com, sashal@kernel.org, linux-pm@vger.kernel.org, 
	linux-i2c@vger.kernel.org, stable@vger.kernel.org, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 1:56=E2=80=AFPM Rafael J. Wysocki (Intel)
<rafael@kernel.org> wrote:
>
> On Mon, Dec 14, 2026 at 4:56=E2=80=AFAM Augusto Caringi <acaringi@redhat.=
com> wrote:
> >
> > On Mon, Dec 08, 2026, Rafael J. Wysocki wrote:
> > > Can you please ask the reporter to simply revert 29f3bb41bb31 and ret=
est?
> >
> > Following up on the SYNA3602 touchpad regression (BZ#2592640):
> >
> > The revert of 29f3bb41bb31 did not fix the issue as you expected.
> > Further testing identified the actual culprit:
> >
> >   bb77d679bdf6 PM: runtime: Update last_busy in rpm_resume() for active=
 devices
> >                [ Upstream commit 55b2b8af704f ]
> >
> > A revert of this commit on 7.3.8 was tested by the reporter across
> > 4 consecutive boots, with the touchpad working correctly every time and
> > no "irq 27: nobody cared" events in any of the logs.
> >
> > Our analysis suggests the i2c_designware controller (LPSS I2C0) goes
> > through a D3cold transition during initialization after this commit,
> > at a point where i2c_dw_isr is already registered.
>
> So have you figured out why it did not happen before commit 55b2b8af704f?
>
> It is unclear to me why updating last_busy would cause an unwanted
> suspend to occur.
>
> > The D3cold=E2=86=92D0 resume appears to generate a spurious interrupt t=
hat the driver cannot
> > handle,
>
> Which indicates a driver problem.
>
> > resulting in IRQ 27 being permanently disabled and the
> > subsequent touchpad probe failing with -ETIMEDOUT. The 1000ms
> > autosuspend delay set by the driver and the ~1 second gap observed
> > between LPSS initialization and the "nobody cared" event in the boot
> > logs are consistent with this theory.

Is the i2c_designware controller a platform device or a PCI device?
