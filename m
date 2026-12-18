Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622792;
	b=YmkvTVWKdrK9E4FF2gGPQ7ra7awYK52is7vPXALdR2JDBJlTDk4eMKsptbq/Lsk2xCz3
	 4Gr86nnJ7yQ6mCwwPP5B0q3uhyKVInqZfun4rStPqROWovqPp8e3ypuxlTCv200WWtTvJ
	 QdxBqAu94Pf2pk6DGiM8Pp9+HJV2KZt2MoWOkzH5b8kTb8G5Dc+1H91nQ/VoTiMaOETOs
	 2JCDKXB4K670lTJBHiBrvUf6iFMcBHQscMZ/Qm8/RH9mo9db2lOP0QnmrWpVW2sjYqKSN
	 kUq5zk8SyvzoLXtQN/LxfFilOjqB4/wXEOmBoBrmGZBZrQIcIHhOoO4GNPmuPjFnxDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622792;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=frZ/4QecIfp0KuqgzmOg7FdqT3LY7nhC3HDIyNS3EcA=;
	b=x5xm6j+V/WpeQqG78CC1g1B9+xUCLZPbV5pHc1+Lohmcyqk/5KF3B+zlVjkpKIe79COh
	 mHkoOuTNL2JnEIuM9aGAoUyqo8vsRbjj6D9+9moVgBciX2tyO13Ghmv2tgnDv+7SV8e+g
	 vMIvMKRciklZyBqf7xz+ipmVFsRNP+6te8jmo8FPbwUnOAYBmDqTreXcX6ajK6N/MI64F
	 oUuA7tTBSXVEMMg8cCrKuX2rH669RZ07n3AimVwuL5hZ2UIRt+NtBAWCT5uav3Ay6xiza
	 EMxYQRhAXZz3Vcr9ejekiqad4lY0GquMGlgbQCOFZlLTi1JF1yvOJZU8VRGKD82UaxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Su3z0m3Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12C9606A332
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 19:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Su3z0m3Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4BCF1F008B0
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 19:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622791;
	bh=frZ/4QecIfp0KuqgzmOg7FdqT3LY7nhC3HDIyNS3EcA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Su3z0m3Z4QXU0Hmw9yntBROLKNdF6k4I9TXN48Eutvd62Rtu5o5BSAsWbC83+sWkT
	 WEQ9SPy/sERz1bNdJMOc2LtvE1mEpkwIMShxPzsKNnccLO2lqvdUl7qZQZlZ1POhvB
	 tN25CEJdnLA+QquHxy/yDSvAcYZ/4GQflKqFo4Ti6WNgz1zdUYPZn8w2iNhF39LqM5
	 r73kUuBifVZ2hKO48kqkjA076pYXhFujssQQGD1WDYhoQaFh77B1TLb+XBFgvjcHBO
	 3oghTdt4A7K1rHbkr4+XecoN0ATo1lphHWA3mGlzzjChmXlfkcYL+VOUGnxdSfYTK/
	 50dn8lfxtjUDg==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so23912501fa.0
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 11:39:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFzHIR09BMIICZMvizS3OY3WIdCvg/5BdLnqfZ7ZRpqDn6P9ec5ovzyXfnGQQzTXWDq6Z0XZDAWOw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE8o4SQ0MQQGjCt/YhqMpR/AUToVY2GrD8uc+dYD2jPp20GHcuf
	de1rHPjPt84C8F3JAXWkCOMUbx+pT3TuqoFn7lH06Yw6r1/oAQvByZ/TrdZebFkASL7GJxCSRD3
	9Ylx8/hefgkrM6bH3yMc0avEe1Hx/OiM=
X-Received: by 2002:a05:6512:3f28:b0:5c0:165:16c3 with SMTP id
 2adb3069b0e04-5c55af2c135mr1774645e87.64.1797622789961; Fri, 18 Dec 2026
 11:39:49 -0800 (PST)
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
 <CAJZ5v0iHf2dpEuqLMVehiXv2p6woZJ3bLsztX8RxpyZjZrL6Tg@mail.gmail.com>
 <ayQyh-CFDAVJEjTz@black.igk.intel.com> <CAJZ5v0hqW59GNk5Dk5OtJvoA_mFzm2m3rZx87akp6y-nDrgyUg@mail.gmail.com>
 <ayUqP3pmUdgm1eWk@black.igk.intel.com> <CAJZ5v0gXO3NEV7jKCDw7ztGrKMQnPhnMh0V=k8Q2Xi2Gz2JcaA@mail.gmail.com>
 <ayVYHNIcaa5gXYgH@black.igk.intel.com> <CAJZ5v0hfZ4w9mjSViHGLbWa4waBQ1jYBbXfDBVTAj1KcWpV5Vg@mail.gmail.com>
In-Reply-To: <CAJZ5v0hfZ4w9mjSViHGLbWa4waBQ1jYBbXfDBVTAj1KcWpV5Vg@mail.gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 18 Dec 2026 20:39:36 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0ht-V132bM1kXhRd4WW40iAC_QTvkFks0Mr6u_a69z6+w@mail.gmail.com>
X-Gm-Features: Aa3M54rq7lgLhlMXG29LRrXvOGkzKVW2hj13Ca6npdaDqQRp-uf7gsR_h8bypH0
Message-ID: <CAJZ5v0ht-V132bM1kXhRd4WW40iAC_QTvkFks0Mr6u_a69z6+w@mail.gmail.com>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Augusto Caringi <acaringi@redhat.com>, linux-acpi@vger.kernel.org, 
	christian.poetzsch@kernkonzept.com, mika.westerberg@linux.intel.com, 
	sashal@kernel.org, linux-pm@vger.kernel.org, linux-i2c@vger.kernel.org, 
	stable@vger.kernel.org, regressions@lists.linux.dev, 
	Brian Norris <briannorris@chromium.org>, Andi Shyti <andi.shyti@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 7:24=E2=80=AFPM Rafael J. Wysocki (Intel)
<rafael@kernel.org> wrote:
>
> On Fri, Dec 18, 2026 at 4:58=E2=80=AFPM Heikki Krogerus
> <heikki.krogerus@linux.intel.com> wrote:
> >
> > On Fri, Dec 18, 2026 at 02:22:39PM +0100, Rafael J. Wysocki (Intel) wro=
te:
> > > On Fri, Dec 18, 2026 at 1:42=E2=80=AFPM Heikki Krogerus
> > > <heikki.krogerus@linux.intel.com> wrote:
> > > >
> > > > > > I only started looking at this issue, so no answers yet, but gi=
t-blame
> > > > > > gives me a problematic commit beec6b0a30da ("i2c: designware: U=
se
> > > > > > PM_RUNTIME_ACQUIRE()/PM_RUNTIME_ACQUIRE_ERR()").
> > > > > >
> > > > > > I don't yet know if it has any effect to this issue, maybe not,=
 but it
> > > > > > changes the behaviour, and IMO should be just reverted.
> > > > >
> > > > > Indeed, reverting commit beec6b0a30da would address the observed
> > > > > symptom if I'm not mistaken, although replacing it with
> > > > >
> > > > > guard(pm_runtime_noresume)(dev->dev);
> > > > >
> > > > > would be even better.
> > > >
> > > > I agree.
> > >
> > > OK, do you want me to send a patch doing that?
> >
> > Hold on. I'm still not sure I understand everything. :)
> >
> > That hack was originally introduced in commit cd998ded5c12 ("i2c:
> > designware: Prevent runtime suspend during adapter registration"), and
> > it appears to be just an optimisation. So do we need it at all,
> > especially if it hides issues like this?
>
> I'd say not necessarily if the suspend vs interrupts issue is addressed.
>
> It is also a questionable optimization because it may cause a
> controller that is never in use to never suspend.
>
> I think that commit beec6b0a30da ("i2c: designware: Use
> PM_RUNTIME_ACQUIRE()/PM_RUNTIME_ACQUIRE_ERR()") was an improvement in
> that respect, but by allowing the controller to autosuspend after
> probe it uncovered the suspend vs interrupts issue.
>
> > > > > However, it would not address the general interrupt handler vs ru=
ntime
> > > > > suspend callback synchronization issue, which might still occur i=
f
> > > > > events did not line up properly.
> > > >
> > > > I'm not sure I understand? The interrupts are enabled only when the=
re
> > > > is a transfer after the PM counter has been incremented. When the
> > > > transfer completes, the interrupts are disabled, and the PM counter
> > > > should get decremented.
> > >
> > > OK, I missed that part.
> > >
> > > However, it looks like the probe leaves interrupts enabled.  Otherwis=
e
> > > the issue at hand (dropping an interrupt on the floor after probe)
> > > would not have been observed.
> >
> > No, the driver is unconditionally masking all the interrupts in
> > probe. If the interrupt is still firing, it's because a i2c child
> > device driver has started a transfer, or it's a spurious interrupt.
>
> I think it is because an i2c child device driver has started a
> transfer, but I'm not sure what the exact sequence of events is.
>
> Suspend disables the controller AFAICS, so what happens when a
> transfer is started while it is suspended?
>
> > > > i2c_dw_xfer()
> > > >         # Increment the PM counter
> > > >         PM_RUNTIME_ACQUIRE_AUTOSUSPEND()
> > > >
> > > >         # Enable interrupts
> > > >         __i2c_dw_write_irq_mask(DW_IC_INTR_MASTER_MASK)
> > > >
> > > >                 # Process interrupts
> > > >                 i2c_dw_isr_master()
> > > >                 ...
> > > >                 i2c_dw_isr_master
> > > >                 ...
> > > >
> > > >         # Disable interrupts
> > > >         __i2c_dw_write_irq_mask(0)
> > > >
> > > >         # Done, the PM counter is decremented
> > > >
> > > > The pm_runtime_suspended() call in i2c_dw_isr_master() seems to be
> > > > there to cover shared interrupts, but I'm not sure it works like th=
at,
> > > > so that probable needs to be fixed. However, the normal flow looks
> > > > correct to me. Maybe I'm missing something?
> > >
> > > The pm_runtime_suspended() call in i2c_dw_isr_master() most likely
> > > causes an interrupt is dropped, for example in
> > >
> > > https://bugzilla-attachments.redhat.com/attachment.cgi?id=3D2165085
> > >
> > > Dec 08 16:35:38 kernel: irq 27: nobody cared (try booting with the
> > > "irqpoll" option)
> > >
> > > as the following messages:
> > >
> > > Dec 08 16:35:38 kernel: ACPI: \_SB_.PC00.I2C0: Power state change: D3=
hot -> D0
> > > Dec 08 16:35:38 kernel: ACPI: \_SB_.PC00.I2C0: Power state changed to=
 D0
> > >
> > > indicate a transition of the controller to D0 and it previously went =
to D3hot:
> > >
> > > Dec 08 16:35:37 kernel: ACPI: \_SB_.PC00.I2C0: Power state changed to=
 D3hot
> > >
> > > So it looks like an interrupt triggers more or less at resume time,
> > > but before pm_runtime_suspended() in i2c_dw_isr_master() can see the
> > > change of the runtime PM status, so IRQ_NONE is returned.
> >
> > I would like to get a confirmation that a transfer has really been
> > started when this happens. Otherwise there should be no interrupts
> > coming to the driver.
>
> Let me paste the relevant log snippet without the call trace:

But the call trace really is interesting:

Dec 08 16:35:38 kernel:  ? arch_exit_to_user_mode_prepare.isra.0+0x84/0xa0
Dec 08 16:35:38 kernel:  ? do_syscall_64+0xff/0x4a0
Dec 08 16:35:38 kernel:  ? move_addr_to_user+0xd6/0x120
Dec 08 16:35:38 kernel:  ? ____sys_recvmsg+0x10e/0x200
Dec 08 16:35:38 kernel:  ? ___sys_recvmsg+0xd8/0x110
Dec 08 16:35:38 kernel:  ? __sys_recvmsg+0xa1/0x100

So it looks like i2c_dw_isr_master() didn't even reach the
pm_runtime_suspended() check.  It returned IRQ_NONE after the
regmap_read() calls which may very well be because the device was in a
low-power state at that point.

Dec 08 16:35:38 kernel:  ? _regmap_read+0x60/0x140
Dec 08 16:35:38 kernel:  ? regmap_read+0x59/0x80
Dec 08 16:35:38 kernel:  ? i2c_dw_isr_master+0x54/0x120
Dec 08 16:35:38 kernel:  ? eoi_ioapic_pin+0x29/0x140
Dec 08 16:35:38 kernel:  ? sched_clock+0x11/0x30
Dec 08 16:35:38 kernel:  ? sched_clock_cpu+0xf/0x230
Dec 08 16:35:38 kernel:  ? handle_fasteoi_irq+0xea/0x1f0
Dec 08 16:35:38 kernel:  ? sched_clock_cpu+0xf/0x230
Dec 08 16:35:38 kernel:  ? irqentry_exit+0x45/0x740
Dec 08 16:35:38 kernel:  ? do_syscall_64+0x37/0x4a0
Dec 08 16:35:38 kernel:  entry_SYSCALL_64_after_hwframe+0x76/0x7e

So it looks like the interrupt occurred when the controller was really
off with interrupts masked, so it really looks spurious to me.

But this means that the controller generates those spurious interrupts
when it is runtime-suspended after probe in 3 boots out of 4.

What can we do about that?
