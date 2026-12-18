Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600175;
	b=RoV0fwA7ZDcSA+KbZArjVPDYb1ptdVogbkvli1VNX5mBHhA4Tu/PK7C9O4XQ8NEQ04jU
	 fcUvOfGPeLsp36nPZYTKEDZbTQlcHBnOkoPbpcbjBhkDxxcUOMhOn5LpBmQq63CTTMiL2
	 45a114zzHshAcsB22/TT2bkoc4t64XDU8d6js0KWwGKmXFvNfYNtRKNHpgioFXVJ8Jj7f
	 V3TEYrYhTdmqbYIIMstLDwI9pHtaxCfyjFzFRTwFasUykH4uZ1PG7rG50RujqKMS25qne
	 bBJO8mnOUDptxTgKc7i7w5ZSQTLrvqBTSYx/TeYsX1eYtDhOTCuX65qylDtUaVeF6pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600175;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V4DqPNQK8L6e53NAVHJiY7Zxgx0Ih86DNwoelwbMHWc=;
	b=puZ/TpRInUeIOc2MX9SiTK+BcAISRf6Gcd/czNQ0j5LK4D5gKQSGOyA74cM7rJ+qH43q
	 0LAEQvf3iAcXwGs7UpFIm2aq5osO3XvFuWCXzzT7DZzkUWmgc0t9hzroO3fKsQe1YJTA+
	 r8jf+EvSX0Z19aU2zfBNqgi3mickat7/gIhH9YOrWhYhd+IZGMWrNmxYbpAfz23S8UqbA
	 UFnOVm7MF4JjakketnWvFC/hxjH7jNrXtmFJa6l4zYNg34zy7vgA0cshYeLeLsTrW7e7Y
	 PfcD8yXOwCAu+411ohLVJrsSfjJIVQ+XYoW2x2h0HfHxazqeaA34NvwAJDI/oNVspVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVE+D09k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BA2606A333
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 13:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVE+D09k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B222A1F008B0
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 13:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600174;
	bh=V4DqPNQK8L6e53NAVHJiY7Zxgx0Ih86DNwoelwbMHWc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OVE+D09knRNNjo2EKvj0eNEUkD7w5gDXHINkbgJEA5ZsEfkqmOhqnEqZD8jyAXCe1
	 r7AppW3VsFs8Kkadbm97jc+lh1WX7r30FD4/Wz7zZfrK6Mo78kqGY00zaFeCruyXp+
	 lu5iFHQ7/UqYPkjSlvhkrlaEEXS9asSj/XL9n12/2tw0JmbsRR8zD9HLLQ01dfiNrb
	 eXLE9QfCM066ErUelbnkGUrzclyT8m7/GcEF5dpCNjknZSXrLQ1v8uYBtppvF3CJVp
	 5fomigER0MPMM9QD45TYTB7O8Osg91fJY8BhCUU3cwQap5OrWgYA29SF5r/xmUx8nh
	 hFavnBoPqckpQ==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3aff917a861so16269741fa.2
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 05:22:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFFPuD0bIgiKKmTdcRJbK0jj+XyuwrVhhiuUHj/T6n/OVwtTzZF0+40pZ2q6LA8gewbXArHO1U+4w==@vger.kernel.org
X-Gm-Message-State: AB4q+uH062NEAb83pa5acLDOyIjX37OPcGkYKnA1TI6G6jiv8Gmr7VUb
	0zTxsiiNsxBkZzgNd1x5ra0BplLPl81UiPi57o7ptDrcxgQS9dJz2AXi2zJI4IJJ/Y9TYY/wpAh
	SaoXlNrbab1s4LzNcH1kQs/cM7Ba+xRk=
X-Received: by 2002:a05:651c:1b06:b0:3b0:205e:f42c with SMTP id
 38308e7fff4ca-3bcde2fe46dmr6044521fa.5.1797600173129; Fri, 18 Dec 2026
 05:22:53 -0800 (PST)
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
 <ayUqP3pmUdgm1eWk@black.igk.intel.com>
In-Reply-To: <ayUqP3pmUdgm1eWk@black.igk.intel.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 18 Dec 2026 14:22:39 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gXO3NEV7jKCDw7ztGrKMQnPhnMh0V=k8Q2Xi2Gz2JcaA@mail.gmail.com>
X-Gm-Features: Aa3M54qt3SyksAfEnUTrmaw1sxJ6XP0-jmqibn4Ghrtj4YgI8TK4PI13QoXH_dI
Message-ID: <CAJZ5v0gXO3NEV7jKCDw7ztGrKMQnPhnMh0V=k8Q2Xi2Gz2JcaA@mail.gmail.com>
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

On Fri, Dec 18, 2026 at 1:42=E2=80=AFPM Heikki Krogerus
<heikki.krogerus@linux.intel.com> wrote:
>
> > > I only started looking at this issue, so no answers yet, but git-blam=
e
> > > gives me a problematic commit beec6b0a30da ("i2c: designware: Use
> > > PM_RUNTIME_ACQUIRE()/PM_RUNTIME_ACQUIRE_ERR()").
> > >
> > > I don't yet know if it has any effect to this issue, maybe not, but i=
t
> > > changes the behaviour, and IMO should be just reverted.
> >
> > Indeed, reverting commit beec6b0a30da would address the observed
> > symptom if I'm not mistaken, although replacing it with
> >
> > guard(pm_runtime_noresume)(dev->dev);
> >
> > would be even better.
>
> I agree.

OK, do you want me to send a patch doing that?

> > However, it would not address the general interrupt handler vs runtime
> > suspend callback synchronization issue, which might still occur if
> > events did not line up properly.
>
> I'm not sure I understand? The interrupts are enabled only when there
> is a transfer after the PM counter has been incremented. When the
> transfer completes, the interrupts are disabled, and the PM counter
> should get decremented.

OK, I missed that part.

However, it looks like the probe leaves interrupts enabled.  Otherwise
the issue at hand (dropping an interrupt on the floor after probe)
would not have been observed.

> i2c_dw_xfer()
>         # Increment the PM counter
>         PM_RUNTIME_ACQUIRE_AUTOSUSPEND()
>
>         # Enable interrupts
>         __i2c_dw_write_irq_mask(DW_IC_INTR_MASTER_MASK)
>
>                 # Process interrupts
>                 i2c_dw_isr_master()
>                 ...
>                 i2c_dw_isr_master
>                 ...
>
>         # Disable interrupts
>         __i2c_dw_write_irq_mask(0)
>
>         # Done, the PM counter is decremented
>
> The pm_runtime_suspended() call in i2c_dw_isr_master() seems to be
> there to cover shared interrupts, but I'm not sure it works like that,
> so that probable needs to be fixed. However, the normal flow looks
> correct to me. Maybe I'm missing something?

The pm_runtime_suspended() call in i2c_dw_isr_master() most likely
causes an interrupt is dropped, for example in

https://bugzilla-attachments.redhat.com/attachment.cgi?id=3D2165085

Dec 08 16:35:38 kernel: irq 27: nobody cared (try booting with the
"irqpoll" option)

as the following messages:

Dec 08 16:35:38 kernel: ACPI: \_SB_.PC00.I2C0: Power state change: D3hot ->=
 D0
Dec 08 16:35:38 kernel: ACPI: \_SB_.PC00.I2C0: Power state changed to D0

indicate a transition of the controller to D0 and it previously went to D3h=
ot:

Dec 08 16:35:37 kernel: ACPI: \_SB_.PC00.I2C0: Power state changed to D3hot

So it looks like an interrupt triggers more or less at resume time,
but before pm_runtime_suspended() in i2c_dw_isr_master() can see the
change of the runtime PM status, so IRQ_NONE is returned.

Reverting commit beec6b0a30da will effectively case the controller to
remain in D0 until i2c_dw_xfer() runs for the first time, which
prevents the above from happening, but only so long as user space
doesn't play with power/control in sysfs for the controller in the
meantime.
