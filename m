Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535474;
	b=Dekg+zpiwvw3gBz2lmdWqHAdOJ3d+ScejY2r6WANTGgof/a5TZFrSZhubrTTMs9o2vDi
	 B+ZiDrGFjZaZ+8IotW/SVLsQVlDtFL7ZFeVGpGt0Vs/R06Gj90KM+ry6EY1NKRuZIvzys
	 EGqWWqJvpAFM+tgcRnpe0hBPnTkYYc0rDJuUD5lOWJkt2NsUYceEz2Qpnx5HkiCXT6vya
	 ryILR6WYLQRjmjJCfMSBRHSmvkxSnUdLAFYpHP09fRpR4u00Y9cY4a+ikHoJ2pFKEMNvu
	 USXOHHxG6XauguXENJsqwHtRvpHYK7aGz0y77kKEfdjkX2oI+5AVOzd5IL6kY7BV1yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535474;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IjujnWmP00qF51NvF4yMOCBKrb+3TKn5XcgptVBc3lQ=;
	b=fQx/0asOd/1CVJ0jSUqdlfWmD/dF4aZKN8rDQKbFgvpYzC/+NVqUC3z/ZH9L85oiVJHY
	 5ksxopgaPrbcRWjBz/EoIKFOiZ/QFYiDLPrKTaMt90LshwnlvcVSYq62azHcaZ2RsPwhb
	 EmWlFge7grl/LHnfVBJgK7/rtSa1EeWd4BXPfTOahNi9aFPMle2hUyQMwuA8WKDO/Lj9L
	 5HXr4IU78/flQYhHpe16uHsWA7ma2RcLmBu/rAlfR1I46bE85r9Wah5KnlGUL+rjwy56D
	 dNrDvyPsc5SYhnjSuxX2VV85Gyy7NAmT5df2gp2GmYBpGS0is3t9uAps6W3ZC8FlNHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITFqOeeO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C784F606A32C
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 19:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITFqOeeO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56ABA1F000DC
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 19:24:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535474;
	bh=IjujnWmP00qF51NvF4yMOCBKrb+3TKn5XcgptVBc3lQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ITFqOeeOLFm6gZZf9j6zMlVOS2Didj64vy7jPZyiiom+3aFwIlPsw2Sj7xMQeOwDA
	 EnkiS7oivW1dt/QvEnGiZAgm1Oag3NKHtL/Wz1DlYNiao4PspFCjNN92DvyoJI8GBd
	 vfinthZGg7ucSCuS6Y07ix3ZcXw3w3QIgRt5f5kBHITEQJqc7/8kExVcsb61arBwUW
	 04zFkVtqr0EGZMzA5i8r39jwcQlGGx9/BTUOlMoiOPNj+RCNcpNDot8WLe55qeQn/A
	 w0GuP+5eqjSm/uLEO/mKZOgof/dYoxrt2dLSMLu7JwMbQmyBwoshIDoepgioDkCp6U
	 /TI9wki5Lt6QQ==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so10651681fa.0
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:24:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEL40dKkXfmZExmNeWGoIQbN3GLmTsVTwWiVsecZyemOsD78+AkTTTYOb258cLhdLPn3Tp4x8eDwA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHy3Nxk4FV8FWVy2BEwWiV8ndWIeZLEDQRuxP4UB2bNptFttTau
	AMCB/QFx2mUYc5wW+0LaaImXTeILkCqQyfZKS1xOPetRmeMkOv4sblTp02222Ds5UoND3J81nbw
	gBzVOentbaCbWG6xobQObLAq4WHTkEYM=
X-Received: by 2002:a05:6512:31cf:b0:5c5:5249:1807 with SMTP id
 2adb3069b0e04-5c55af17aafmr739682e87.38.1797535472793; Thu, 17 Dec 2026
 11:24:32 -0800 (PST)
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
 <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com>
 <CAJZ5v0iF6e+3--mLy7xhfYQW0280cr+G-1EVB3BHYBBdMQeUwg@mail.gmail.com>
 <CAJZ5v0iHf2dpEuqLMVehiXv2p6woZJ3bLsztX8RxpyZjZrL6Tg@mail.gmail.com> <ayQyh-CFDAVJEjTz@black.igk.intel.com>
In-Reply-To: <ayQyh-CFDAVJEjTz@black.igk.intel.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Thu, 17 Dec 2026 20:24:20 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hqW59GNk5Dk5OtJvoA_mFzm2m3rZx87akp6y-nDrgyUg@mail.gmail.com>
X-Gm-Features: Aa3M54rDJpNnQZ0uqhfyVI2PxkKillcFJtkFtrrx_ZpAmuZnBSbshFCDwRO9Hl8
Message-ID: <CAJZ5v0hqW59GNk5Dk5OtJvoA_mFzm2m3rZx87akp6y-nDrgyUg@mail.gmail.com>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, Augusto Caringi <acaringi@redhat.com>, linux-acpi@vger.kernel.org, 
	christian.poetzsch@kernkonzept.com, mika.westerberg@linux.intel.com, 
	sashal@kernel.org, linux-pm@vger.kernel.org, linux-i2c@vger.kernel.org, 
	stable@vger.kernel.org, regressions@lists.linux.dev, 
	Brian Norris <briannorris@chromium.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Andi Shyti <andi.shyti@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 8:05=E2=80=AFPM Heikki Krogerus
<heikki.krogerus@linux.intel.com> wrote:
>
> On Thu, Dec 17, 2026 at 04:21:55PM +0100, Rafael J. Wysocki (Intel) wrote=
:
> > On Wed, Dec 16, 2026 at 8:33=E2=80=AFPM Rafael J. Wysocki (Intel)
> > <rafael@kernel.org> wrote:
> > >
> > > On Wed, Dec 16, 2026 at 5:48=E2=80=AFPM Rafael J. Wysocki (Intel)
> > > <rafael@kernel.org> wrote:
> > > >
> > > > On Mon, Dec 14, 2026 at 1:56=E2=80=AFPM Rafael J. Wysocki (Intel)
> > > > <rafael@kernel.org> wrote:
> > > > >
> > > > > On Mon, Dec 14, 2026 at 4:56=E2=80=AFAM Augusto Caringi <acaringi=
@redhat.com> wrote:
> > > > > >
> > > > > > On Mon, Dec 08, 2026, Rafael J. Wysocki wrote:
> > > > > > > Can you please ask the reporter to simply revert 29f3bb41bb31=
 and retest?
> > > > > >
> > > > > > Following up on the SYNA3602 touchpad regression (BZ#2592640):
> > > > > >
> > > > > > The revert of 29f3bb41bb31 did not fix the issue as you expecte=
d.
> > > > > > Further testing identified the actual culprit:
> > > > > >
> > > > > >   bb77d679bdf6 PM: runtime: Update last_busy in rpm_resume() fo=
r active devices
> > > > > >                [ Upstream commit 55b2b8af704f ]
> > > > > >
> > > > > > A revert of this commit on 7.3.8 was tested by the reporter acr=
oss
> > > > > > 4 consecutive boots, with the touchpad working correctly every =
time and
> > > > > > no "irq 27: nobody cared" events in any of the logs.
> > > > > >
> > > > > > Our analysis suggests the i2c_designware controller (LPSS I2C0)=
 goes
> > > > > > through a D3cold transition during initialization after this co=
mmit,
> > > > > > at a point where i2c_dw_isr is already registered.
> > > > >
> > > > > So have you figured out why it did not happen before commit 55b2b=
8af704f?
> > > > >
> > > > > It is unclear to me why updating last_busy would cause an unwante=
d
> > > > > suspend to occur.
> > > > >
> > > > > > The D3cold=E2=86=92D0 resume appears to generate a spurious int=
errupt that the driver cannot
> > > > > > handle,
> > > > >
> > > > > Which indicates a driver problem.
> > > > >
> > > > > > resulting in IRQ 27 being permanently disabled and the
> > > > > > subsequent touchpad probe failing with -ETIMEDOUT. The 1000ms
> > > > > > autosuspend delay set by the driver and the ~1 second gap obser=
ved
> > > > > > between LPSS initialization and the "nobody cared" event in the=
 boot
> > > > > > logs are consistent with this theory.
> > > >
> > > > Is the i2c_designware controller a platform device or a PCI device?
> > >
> > > I gather from the logs attached to
> > > https://bugzilla.redhat.com/show_bug.cgi?id=3D2592640 that it is a
> > > platform device.
> > >
> > > In that case, the reason why it works without commit bb77d679bdf6 is
> > > probably because dw_i2c_plat_probe() doesn't update last_busy (and th=
e
> > > driver never updates last_busy directly at all AFAICS).  Since
> > > last_busy is zero and the device is active to start with, the
> > > PM_RUNTIME_ACQUIRE() in i2c_dw_probe() doesn't cause an autosuspend
> > > timer to be started and the device remains active till the first
> > > transfer.
> > >
> > > With that commit in place, PM_RUNTIME_ACQUIRE() itself updates
> > > last_busy which allows an autosuspend timer to start, so the device
> > > gets suspended and receives an interrupt while suspended.
> > >
> > > If I'm not mistaken, the attached (untested) patch should make the
> > > symptom go away.
> > >
> > > The expectation in the driver seems to be that the device will not be
> > > suspended if it was active to start with and last_busy was never
> > > updated, but if user space flips power/control auto -> on -> auto in
> > > the meantime, it will cause the device to suspend, so the expectation
> > > has never been actually correct.
> > >
> > > If the driver wants the device to never suspend before the first
> > > transfer, it needs to ensure that explicitly.
> >
> > AFAICS, there's no proper synchronization between i2c_dw_isr_master()
> > (in particular) and i2c_dw_runtime_suspend().  The
> > pm_runtime_suspended() check in i2c_dw_isr_master() is racy and the
> > driver uses autosuspend, which means that an autosuspend timer may
> > trigger when interrupt processing is in progress.
> >
> > I think that i2c_dw_probe() should just leave the device's runtime PM
> > counter at 1 until the above is addressed properly.
>
> I only started looking at this issue, so no answers yet, but git-blame
> gives me a problematic commit beec6b0a30da ("i2c: designware: Use
> PM_RUNTIME_ACQUIRE()/PM_RUNTIME_ACQUIRE_ERR()").
>
> I don't yet know if it has any effect to this issue, maybe not, but it
> changes the behaviour, and IMO should be just reverted.

Indeed, reverting commit beec6b0a30da would address the observed
symptom if I'm not mistaken, although replacing it with

guard(pm_runtime_noresume)(dev->dev);

would be even better.

However, it would not address the general interrupt handler vs runtime
suspend callback synchronization issue, which might still occur if
events did not line up properly.
