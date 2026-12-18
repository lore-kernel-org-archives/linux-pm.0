Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612191;
	b=MOSr0Ghn69QXoGck7ZtCMO+n9ObIWpttSTzHUYpVDQKSOUYLhxO8/TeMl+JBcPBE1FxC
	 HhgPd1UMwHFsXJmKjDXdavnBLaTXISwWYklttagTLlyzW1WcpwCea5XWKOZi/Xodt8wP3
	 dALYrM+khcgEmizQ/MT+QEqfu6BThhbp13nkQm+cPHLrPY/qQn+xBG9a23qd16pQBa+Ou
	 OpVYE/fXZ7LAJfUCm8zpR35u5vaUwFMaVZnPqaVwYy8GuSk2ucmYfuoHF3WtBkmgAphCW
	 UIQ/2zhdmj+htiXZcYytWDqJWf6XnBXl0y/NCg3C6zZFl5XTmK6ubxjbwUTQHc7TDHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612191;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=ke5yKR5KSS3uVqxp+5ovIdRBX8PDp8puI/9ITOqPuJI=;
	b=lPIohnrI6u1leI68ffBmUvpzemUDjV8QXlo/D2lLKyKrWaSDYnd0fPo5frmR5BK5pW15
	 +gJctbXTQLC9hEmyWSf2bZYYkelDUrYvEbSEcfw8m7phXiaQek+l1uki3e7sgcStoY1QC
	 ZOvtE7Sa9WDsOnmGtfHLuM2oCy8xa2B5CY4VW1m2cf6NI0RBTOiSnXTGExWiPi4O4Ophb
	 lGdRkVFH9C0DNCA0rI1KJDCB7/jdjHAMmhOzdfm0X8hRgmIjN7mRPX9v9ycvNwdJxXVr1
	 SP9ScfJcYjLOShoTPBgNQkj0GgqRzcJ982O3Ldvu0jSZEpWx5FeTPokmaQcT+Os6AJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fJJj4DUC;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AAC606A680;
	Fri, 18 Dec 2026 16:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7AAC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fJJj4DUC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797612191; x=1829148191;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=ke5yKR5KSS3uVqxp+5ovIdRBX8PDp8puI/9ITOqPuJI=;
  b=fJJj4DUCahFGByMiLAEi19s82V0Jnuyvvcg62G6unpzH+72GNuw8BP55
   HvCKvCkqQ5ajfA0pHso3uhcoHEcyt+7cv9jm7iS1PpoxGfgbtsf1tKR8i
   53XBx1YZzpH34PmOJGIuFMypabGH8EUlc4cweGH8Stih8pKknZk02238f
   lGOfXCCdKx/2MST2MWflvBb2CVBY4R3DrIsEoCBhIUILDspM/lmEajjJH
   Ia+O6jTREgf2/e78AW+IL6j79eaVKf1vXRWR9MPWK2DeQSj5IdRDAXK4G
   lgNMY40D7ZcacE0UYxrj1E2HPirbZrm+DNf+LiWLhs3cAgjFF3ZrRy/A8
   A==;
X-CSE-ConnectionGUID: vWF6URK5QBiJfVgLFD6k5Q==
X-CSE-MsgGUID: /AncKYkiSPO2W6GjBPFZFA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6754657"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6754657"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 08:43:05 -0800
X-CSE-ConnectionGUID: tRd6jLE5QeCLsdjqIGjqAg==
X-CSE-MsgGUID: CiLtwOc+QV6zB08liFRdmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="20030829"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 08:43:02 -0800
Date: Fri, 18 Dec 2026 18:42:59 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>,
	Augusto Caringi <acaringi@redhat.com>, linux-acpi@vger.kernel.org,
	christian.poetzsch@kernkonzept.com, mika.westerberg@linux.intel.com,
	sashal@kernel.org, linux-pm@vger.kernel.org,
	linux-i2c@vger.kernel.org, stable@vger.kernel.org,
	regressions@lists.linux.dev,
	Brian Norris <briannorris@chromium.org>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
Message-ID: <ayVikw0h460W2zfH@ashevche-desk.local>
References: <20261214035628.2306816-1-acaringi@redhat.com>
 <CAJZ5v0g5sZ9kL=k-QU2rJw6o=QM_WXE82mkopN=A0dYmOc88Gg@mail.gmail.com>
 <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com>
 <CAJZ5v0iF6e+3--mLy7xhfYQW0280cr+G-1EVB3BHYBBdMQeUwg@mail.gmail.com>
 <CAJZ5v0iHf2dpEuqLMVehiXv2p6woZJ3bLsztX8RxpyZjZrL6Tg@mail.gmail.com>
 <ayQyh-CFDAVJEjTz@black.igk.intel.com>
 <CAJZ5v0hqW59GNk5Dk5OtJvoA_mFzm2m3rZx87akp6y-nDrgyUg@mail.gmail.com>
 <ayUqP3pmUdgm1eWk@black.igk.intel.com>
 <CAJZ5v0gXO3NEV7jKCDw7ztGrKMQnPhnMh0V=k8Q2Xi2Gz2JcaA@mail.gmail.com>
 <ayVYHNIcaa5gXYgH@black.igk.intel.com>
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
In-Reply-To: <ayVYHNIcaa5gXYgH@black.igk.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 18, 2026 at 04:58:20PM +0100, Heikki Krogerus wrote:
> On Fri, Dec 18, 2026 at 02:22:39PM +0100, Rafael J. Wysocki (Intel) wrote:
> > On Fri, Dec 18, 2026 at 1:42 PM Heikki Krogerus
> > <heikki.krogerus@linux.intel.com> wrote:
> > >
> > > > > I only started looking at this issue, so no answers yet, but git-blame
> > > > > gives me a problematic commit beec6b0a30da ("i2c: designware: Use
> > > > > PM_RUNTIME_ACQUIRE()/PM_RUNTIME_ACQUIRE_ERR()").
> > > > >
> > > > > I don't yet know if it has any effect to this issue, maybe not, but it
> > > > > changes the behaviour, and IMO should be just reverted.
> > > >
> > > > Indeed, reverting commit beec6b0a30da would address the observed
> > > > symptom if I'm not mistaken, although replacing it with
> > > >
> > > > guard(pm_runtime_noresume)(dev->dev);
> > > >
> > > > would be even better.
> > >
> > > I agree.
> > 
> > OK, do you want me to send a patch doing that?
> 
> Hold on. I'm still not sure I understand everything. :)
> 
> That hack was originally introduced in commit cd998ded5c12 ("i2c:
> designware: Prevent runtime suspend during adapter registration"), and
> it appears to be just an optimisation. So do we need it at all,
> especially if it hides issues like this?

Not sure about this one, but in the past (a few years ago) I have a problem
in that area when I tried to clean up the PM handling. AMD complained that
my attempt broke the boot on their platforms.

https://lore.kernel.org/linux-i2c/20231229120820.GCZY62tM7z4v2XmOAZ@fat_crate.local/

> > > > However, it would not address the general interrupt handler vs runtime
> > > > suspend callback synchronization issue, which might still occur if
> > > > events did not line up properly.
> > >
> > > I'm not sure I understand? The interrupts are enabled only when there
> > > is a transfer after the PM counter has been incremented. When the
> > > transfer completes, the interrupts are disabled, and the PM counter
> > > should get decremented.
> > 
> > OK, I missed that part.
> > 
> > However, it looks like the probe leaves interrupts enabled.  Otherwise
> > the issue at hand (dropping an interrupt on the floor after probe)
> > would not have been observed.
> 
> No, the driver is unconditionally masking all the interrupts in
> probe. If the interrupt is still firing, it's because a i2c child
> device driver has started a transfer, or it's a spurious interrupt.

In some other drivers we use pm_runtime_get_if_active() to check if the
device was powered on or off and do nothing if not. It is suitable for
interrupt handlers.

> > > i2c_dw_xfer()
> > >         # Increment the PM counter
> > >         PM_RUNTIME_ACQUIRE_AUTOSUSPEND()
> > >
> > >         # Enable interrupts
> > >         __i2c_dw_write_irq_mask(DW_IC_INTR_MASTER_MASK)
> > >
> > >                 # Process interrupts
> > >                 i2c_dw_isr_master()
> > >                 ...
> > >                 i2c_dw_isr_master
> > >                 ...
> > >
> > >         # Disable interrupts
> > >         __i2c_dw_write_irq_mask(0)
> > >
> > >         # Done, the PM counter is decremented
> > >
> > > The pm_runtime_suspended() call in i2c_dw_isr_master() seems to be
> > > there to cover shared interrupts, but I'm not sure it works like that,
> > > so that probable needs to be fixed. However, the normal flow looks
> > > correct to me. Maybe I'm missing something?
> > 
> > The pm_runtime_suspended() call in i2c_dw_isr_master() most likely
> > causes an interrupt is dropped, for example in
> > 
> > https://bugzilla-attachments.redhat.com/attachment.cgi?id=2165085
> > 
> > Dec 08 16:35:38 kernel: irq 27: nobody cared (try booting with the
> > "irqpoll" option)
> > 
> > as the following messages:
> > 
> > Dec 08 16:35:38 kernel: ACPI: \_SB_.PC00.I2C0: Power state change: D3hot -> D0
> > Dec 08 16:35:38 kernel: ACPI: \_SB_.PC00.I2C0: Power state changed to D0
> > 
> > indicate a transition of the controller to D0 and it previously went to D3hot:
> > 
> > Dec 08 16:35:37 kernel: ACPI: \_SB_.PC00.I2C0: Power state changed to D3hot
> > 
> > So it looks like an interrupt triggers more or less at resume time,
> > but before pm_runtime_suspended() in i2c_dw_isr_master() can see the
> > change of the runtime PM status, so IRQ_NONE is returned.
> 
> I would like to get a confirmation that a transfer has really been
> started when this happens. Otherwise there should be no interrupts
> coming to the driver.
> 
> If there is no transfer, then issue may not even be with the
> pm_runtime_suspended(). The interrupt could then really be a spurious
> interrupt.
> 
> I think Andy should also look at this. Is it possible that the
> interrupt is actually from the idma64?

idma64 is completely unused for i2c host controllers, so it may not be
interrupt from there. We enumerate it for simplicity, in theory we can
even not add DMA child device in MFD for i2c host controllers.

> > Reverting commit beec6b0a30da will effectively case the controller to
> > remain in D0 until i2c_dw_xfer() runs for the first time, which
> > prevents the above from happening, but only so long as user space
> > doesn't play with power/control in sysfs for the controller in the
> > meantime.

-- 
With Best Regards,
Andy Shevchenko


