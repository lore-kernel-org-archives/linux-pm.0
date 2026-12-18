Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629942;
	b=RVa/IsSb2AfvJBpLr6oeTvWQyiGc2CT6D+18HZ/fEcTA3or05dkS6YVTxcGtPmyiew0Z
	 flQTFQtFav86A3CeRV7H3mhUz1bfOFblEEA/xaxUcqaaVgnmB3ovk8cEmwZSR/P43FmWs
	 WddrqL82dqi8yqHXrNUyjLlBa6CihNIp2cO5+iGzgol6NTHEzbZS5xE4A5mOaYGcgxe/U
	 SriI3sC9AdgTrs/WV+1as5Yq4XsZRzJnGetZ9StteTlcEuztO0HeFQrrm+ydKE7lQo+Cv
	 oStJtHsmrCpJaUamUtzx3NmfH19q7x9F5PlZjtQcaHAnWps3oex5DODjIpfPXvJQu3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629942;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=g+5m79BmrVdLYtdaO4TA26fUupNl5RzpSV1HALTg958=;
	b=LxmukjYal/3R7EdsW8CmQVwX3tOqy+ppP3aMxEH+/k1uOMpzIsHQA3/hr9AmWOVE2nVE
	 DKaE0ccgiJrRJa/k/dWDOxs5DASuSX5oJNZD/kYRNJcyg4iem3Xx4BwrjwY7OzeAteRK+
	 C8yO/o0AO16yZ4Z0tUCt8eKVX4owZXN9SdaNuTr5+kTXUnATftni4p9Xf7ADfaunG8hlS
	 1aluWDx2mgf13KYLSbcq1y9dLcwluwI1HQ8PHFNHFo5Z3ZP1PpJv2omj3aW2mZGRALr2y
	 cLakM8EZ81QOgD8ThNwD8j3O34vhpRC+l27bGC/xs9JLyq0Xi3MbpHkjADseE8AEowQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nzcX8OrQ;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC0CE606A686;
	Fri, 18 Dec 2026 21:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC0CE606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nzcX8OrQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797629942; x=1829165942;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=g+5m79BmrVdLYtdaO4TA26fUupNl5RzpSV1HALTg958=;
  b=nzcX8OrQZ6H23rkn4rcRRD2uLAgR9GyKoAj2VA545GPchReO38xN4dC8
   7jN06JtnmRDhun5kcI50CHX66wLnJ0HcwhXiyYmmym3v8Y2gwe/hTOnEM
   OPAva1v5FVP/lybaNabZXgmPEBYKBYch6BBQdXCeP7mqHzFZ22w0cZxJi
   +xwi7wRBXSjNmYpMi1vx1kAOYX/ryUoHaGtpb8SiFWiekJMgWHQkbku7L
   G8gy2E4fEEQ7lyWB8uudjPSagQ0x/32YcOg1aXltQkhUVVrjTGA2Q43HZ
   NQuKciGd60L7CisGd/ssfNzXhiFVg1B3B0jihrjGCuowy3sAzmrtRzCd9
   w==;
X-CSE-ConnectionGUID: oa6yDTIQTKCxBe7QRP1iHg==
X-CSE-MsgGUID: 0yfaSVYnSGa3K6xr5Nv2WA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6684594"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6684594"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:39:01 -0800
X-CSE-ConnectionGUID: 5sZ3/NmsQS+WoqIqISKBmg==
X-CSE-MsgGUID: 1Bsl3HY4R6mcwXk7VxLg5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18856224"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:38:58 -0800
Date: Fri, 18 Dec 2026 23:38:55 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Augusto Caringi <acaringi@redhat.com>, linux-acpi@vger.kernel.org,
	christian.poetzsch@kernkonzept.com, mika.westerberg@linux.intel.com,
	sashal@kernel.org, linux-pm@vger.kernel.org,
	linux-i2c@vger.kernel.org, stable@vger.kernel.org,
	regressions@lists.linux.dev,
	Brian Norris <briannorris@chromium.org>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
Message-ID: <ayWn7_bArOoex6ez@ashevche-desk.local>
References: <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com>
 <CAJZ5v0iF6e+3--mLy7xhfYQW0280cr+G-1EVB3BHYBBdMQeUwg@mail.gmail.com>
 <CAJZ5v0iHf2dpEuqLMVehiXv2p6woZJ3bLsztX8RxpyZjZrL6Tg@mail.gmail.com>
 <ayQyh-CFDAVJEjTz@black.igk.intel.com>
 <CAJZ5v0hqW59GNk5Dk5OtJvoA_mFzm2m3rZx87akp6y-nDrgyUg@mail.gmail.com>
 <ayUqP3pmUdgm1eWk@black.igk.intel.com>
 <CAJZ5v0gXO3NEV7jKCDw7ztGrKMQnPhnMh0V=k8Q2Xi2Gz2JcaA@mail.gmail.com>
 <ayVYHNIcaa5gXYgH@black.igk.intel.com>
 <CAJZ5v0hfZ4w9mjSViHGLbWa4waBQ1jYBbXfDBVTAj1KcWpV5Vg@mail.gmail.com>
 <CAJZ5v0ht-V132bM1kXhRd4WW40iAC_QTvkFks0Mr6u_a69z6+w@mail.gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAJZ5v0ht-V132bM1kXhRd4WW40iAC_QTvkFks0Mr6u_a69z6+w@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 18, 2026 at 08:39:36PM +0100, Rafael J. Wysocki (Intel) wrote:
> On Fri, Dec 18, 2026 at 7:24 PM Rafael J. Wysocki (Intel)
> <rafael@kernel.org> wrote:
> > On Fri, Dec 18, 2026 at 4:58 PM Heikki Krogerus
> > <heikki.krogerus@linux.intel.com> wrote:
> > >
> > > On Fri, Dec 18, 2026 at 02:22:39PM +0100, Rafael J. Wysocki (Intel) wrote:
> > > > On Fri, Dec 18, 2026 at 1:42 PM Heikki Krogerus
> > > > <heikki.krogerus@linux.intel.com> wrote:
> > > > >
> > > > > > > I only started looking at this issue, so no answers yet, but git-blame
> > > > > > > gives me a problematic commit beec6b0a30da ("i2c: designware: Use
> > > > > > > PM_RUNTIME_ACQUIRE()/PM_RUNTIME_ACQUIRE_ERR()").
> > > > > > >
> > > > > > > I don't yet know if it has any effect to this issue, maybe not, but it
> > > > > > > changes the behaviour, and IMO should be just reverted.
> > > > > >
> > > > > > Indeed, reverting commit beec6b0a30da would address the observed
> > > > > > symptom if I'm not mistaken, although replacing it with
> > > > > >
> > > > > > guard(pm_runtime_noresume)(dev->dev);
> > > > > >
> > > > > > would be even better.
> > > > >
> > > > > I agree.
> > > >
> > > > OK, do you want me to send a patch doing that?
> > >
> > > Hold on. I'm still not sure I understand everything. :)
> > >
> > > That hack was originally introduced in commit cd998ded5c12 ("i2c:
> > > designware: Prevent runtime suspend during adapter registration"), and
> > > it appears to be just an optimisation. So do we need it at all,
> > > especially if it hides issues like this?
> >
> > I'd say not necessarily if the suspend vs interrupts issue is addressed.
> >
> > It is also a questionable optimization because it may cause a
> > controller that is never in use to never suspend.
> >
> > I think that commit beec6b0a30da ("i2c: designware: Use
> > PM_RUNTIME_ACQUIRE()/PM_RUNTIME_ACQUIRE_ERR()") was an improvement in
> > that respect, but by allowing the controller to autosuspend after
> > probe it uncovered the suspend vs interrupts issue.
> >
> > > > > > However, it would not address the general interrupt handler vs runtime
> > > > > > suspend callback synchronization issue, which might still occur if
> > > > > > events did not line up properly.
> > > > >
> > > > > I'm not sure I understand? The interrupts are enabled only when there
> > > > > is a transfer after the PM counter has been incremented. When the
> > > > > transfer completes, the interrupts are disabled, and the PM counter
> > > > > should get decremented.
> > > >
> > > > OK, I missed that part.
> > > >
> > > > However, it looks like the probe leaves interrupts enabled.  Otherwise
> > > > the issue at hand (dropping an interrupt on the floor after probe)
> > > > would not have been observed.
> > >
> > > No, the driver is unconditionally masking all the interrupts in
> > > probe. If the interrupt is still firing, it's because a i2c child
> > > device driver has started a transfer, or it's a spurious interrupt.
> >
> > I think it is because an i2c child device driver has started a
> > transfer, but I'm not sure what the exact sequence of events is.
> >
> > Suspend disables the controller AFAICS, so what happens when a
> > transfer is started while it is suspended?
> >
> > > > > i2c_dw_xfer()
> > > > >         # Increment the PM counter
> > > > >         PM_RUNTIME_ACQUIRE_AUTOSUSPEND()
> > > > >
> > > > >         # Enable interrupts
> > > > >         __i2c_dw_write_irq_mask(DW_IC_INTR_MASTER_MASK)
> > > > >
> > > > >                 # Process interrupts
> > > > >                 i2c_dw_isr_master()
> > > > >                 ...
> > > > >                 i2c_dw_isr_master
> > > > >                 ...
> > > > >
> > > > >         # Disable interrupts
> > > > >         __i2c_dw_write_irq_mask(0)
> > > > >
> > > > >         # Done, the PM counter is decremented
> > > > >
> > > > > The pm_runtime_suspended() call in i2c_dw_isr_master() seems to be
> > > > > there to cover shared interrupts, but I'm not sure it works like that,
> > > > > so that probable needs to be fixed. However, the normal flow looks
> > > > > correct to me. Maybe I'm missing something?
> > > >
> > > > The pm_runtime_suspended() call in i2c_dw_isr_master() most likely
> > > > causes an interrupt is dropped, for example in
> > > >
> > > > https://bugzilla-attachments.redhat.com/attachment.cgi?id=2165085
> > > >
> > > > Dec 08 16:35:38 kernel: irq 27: nobody cared (try booting with the
> > > > "irqpoll" option)
> > > >
> > > > as the following messages:
> > > >
> > > > Dec 08 16:35:38 kernel: ACPI: \_SB_.PC00.I2C0: Power state change: D3hot -> D0
> > > > Dec 08 16:35:38 kernel: ACPI: \_SB_.PC00.I2C0: Power state changed to D0
> > > >
> > > > indicate a transition of the controller to D0 and it previously went to D3hot:
> > > >
> > > > Dec 08 16:35:37 kernel: ACPI: \_SB_.PC00.I2C0: Power state changed to D3hot
> > > >
> > > > So it looks like an interrupt triggers more or less at resume time,
> > > > but before pm_runtime_suspended() in i2c_dw_isr_master() can see the
> > > > change of the runtime PM status, so IRQ_NONE is returned.
> > >
> > > I would like to get a confirmation that a transfer has really been
> > > started when this happens. Otherwise there should be no interrupts
> > > coming to the driver.
> >
> > Let me paste the relevant log snippet without the call trace:
> 
> But the call trace really is interesting:
> 
> Dec 08 16:35:38 kernel:  ? arch_exit_to_user_mode_prepare.isra.0+0x84/0xa0
> Dec 08 16:35:38 kernel:  ? do_syscall_64+0xff/0x4a0
> Dec 08 16:35:38 kernel:  ? move_addr_to_user+0xd6/0x120
> Dec 08 16:35:38 kernel:  ? ____sys_recvmsg+0x10e/0x200
> Dec 08 16:35:38 kernel:  ? ___sys_recvmsg+0xd8/0x110
> Dec 08 16:35:38 kernel:  ? __sys_recvmsg+0xa1/0x100
> 
> So it looks like i2c_dw_isr_master() didn't even reach the
> pm_runtime_suspended() check.  It returned IRQ_NONE after the
> regmap_read() calls which may very well be because the device was in a
> low-power state at that point.
> 
> Dec 08 16:35:38 kernel:  ? _regmap_read+0x60/0x140
> Dec 08 16:35:38 kernel:  ? regmap_read+0x59/0x80
> Dec 08 16:35:38 kernel:  ? i2c_dw_isr_master+0x54/0x120
> Dec 08 16:35:38 kernel:  ? eoi_ioapic_pin+0x29/0x140
> Dec 08 16:35:38 kernel:  ? sched_clock+0x11/0x30
> Dec 08 16:35:38 kernel:  ? sched_clock_cpu+0xf/0x230
> Dec 08 16:35:38 kernel:  ? handle_fasteoi_irq+0xea/0x1f0
> Dec 08 16:35:38 kernel:  ? sched_clock_cpu+0xf/0x230
> Dec 08 16:35:38 kernel:  ? irqentry_exit+0x45/0x740
> Dec 08 16:35:38 kernel:  ? do_syscall_64+0x37/0x4a0
> Dec 08 16:35:38 kernel:  entry_SYSCALL_64_after_hwframe+0x76/0x7e
> 
> So it looks like the interrupt occurred when the controller was really
> off with interrupts masked, so it really looks spurious to me.
> 
> But this means that the controller generates those spurious interrupts
> when it is runtime-suspended after probe in 3 boots out of 4.
> 
> What can we do about that?

Many of the symptoms ring a bell of a misconfigured PAD (firmware bug),
here is the thread about it (with the last few messages showing the root cause.

https://lore.kernel.org/r/51388859-bf5f-484c-9937-8f6883393b4d@app.fastmail.com

Can owner of the problematic HW try to revert
9140ce47872b ("idma64: Don't try to serve interrupts when device is powered off")
and see if it helps.

-- 
With Best Regards,
Andy Shevchenko


