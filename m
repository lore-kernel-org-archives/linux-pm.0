Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609506;
	b=NqYRosayZ1ZCd7WITDNAycnb0Jt5Qse+9kli3MrVk9VPEmOVaFaUJehiaS5X8UMd04pT
	 vZB0Tkrw79xnglPRiD3dD2mOYzddY9Z5R59Ho2NoX1NMqRJa64qfrRXBUprx5/+3wkZsW
	 Ti6Wugv+7MrqtXdRFnDdHSDrDXIRgK7DrOgEkcSTUdKL7tIaCjA7+I5FyO3tkl1Jz+j6X
	 +xauzhR29M3PsrhyT1YjN82YDWfCPg5iS2YfeT4kDuFjlFQsFMWKKgWaC5qilYpcIesh4
	 uX7M2t4BP5Rff29HuTav3kxgiPSSlZL8chOTo6ZSOuBv6/YreIrAR1SArFzllGJDBpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609506;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=BJcRnMKnQXejJjd67Ry52AT26IcQiydTeWnSr+YX+K0=;
	b=t4bhgUL87HWyEGMfAlBbdh7pvT1ISe2FB8RPS3wOV7JdE5vfkLUvYMM3stOuxT/Z4apA
	 X3Ko+LKl1rk9P/1GXnEj+rXHWn1vjrJQ5EMZGddH+aPF35+sKDFe8k+KnUOfmt2GaU3jL
	 daCfEl1oXSl1Dha5Rlvz4rERpabCkJZuMVW9ivPldtIeNT5vo9Di6AknM/Upw55lMIVwi
	 HLhO1Tc+J5vaEjCEhvicy2J46J0/AzN1rz9h0S+KfJBxAbNw01ZcQJwZi3v5pM3xmsfTP
	 XRI6afoqYov8cpINaueSRKlccGH5R5CjsY2N+mbd7P1QC2Red7Lbgc1xQxXn54+6UrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WZ0omcD7;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDD9606A32E;
	Fri, 18 Dec 2026 15:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EDD9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WZ0omcD7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797609506; x=1829145506;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=BJcRnMKnQXejJjd67Ry52AT26IcQiydTeWnSr+YX+K0=;
  b=WZ0omcD7s8SI9Rt1fZESH+uSCvb1KLncTf0ntojDTMLsW/HTri/CQHFe
   KNMBLsyqi6C5C4Unp64V164wfzQBl0IZeLOLU/L4oqFuOvFF7oLG0M6Xg
   MmZcTSsHtvn9JaP+T7sY/7lr62bdgzde8fOfH4wlyVTxM16eZSbtVJ5QD
   jKAyTMO19NKEiC6hGCK6o2P+c30M0dDWHd2tnrrxzrJOMvceHvww503J0
   Kj1/dx6KmF0wJOgyZDw4AQTZVFOvMgM76MIBsoXldE70XmPYVwDLLNa/y
   3Nb3isZBj2HrudBH7Xqof0JiPdjuwqcjhHU7tKIFoJEe22ZxzaYro+LUL
   Q==;
X-CSE-ConnectionGUID: e4aU6K7/Q/ae7kjECKs8rQ==
X-CSE-MsgGUID: ZpB1Vw5KQ1iGi6E+FUgZ+g==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6679505"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6679505"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 07:58:25 -0800
X-CSE-ConnectionGUID: UUWG24uaTt+IvPK5Vvo1kw==
X-CSE-MsgGUID: 6O+gI/HkSf2f12wDXK3fog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18207591"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa001.jf.intel.com with ESMTP; 18 Dec 2026 07:58:21 -0800
Received: by black.igk.intel.com (Postfix, from userid 1008)
	id D86E299; Fri, 18 Dec 2026 16:58:20 +0100 (CET)
Date: Fri, 18 Dec 2026 16:58:20 +0100
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Augusto Caringi <acaringi@redhat.com>, linux-acpi@vger.kernel.org,
	christian.poetzsch@kernkonzept.com, mika.westerberg@linux.intel.com,
	sashal@kernel.org, linux-pm@vger.kernel.org,
	linux-i2c@vger.kernel.org, stable@vger.kernel.org,
	regressions@lists.linux.dev,
	Brian Norris <briannorris@chromium.org>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
Message-ID: <ayVYHNIcaa5gXYgH@black.igk.intel.com>
References: <CAJZ5v0htQdbmWBXgVsNeH3urtDsirtYVXxcn8CWxysz_0B+96Q@mail.gmail.com>
 <20261214035628.2306816-1-acaringi@redhat.com>
 <CAJZ5v0g5sZ9kL=k-QU2rJw6o=QM_WXE82mkopN=A0dYmOc88Gg@mail.gmail.com>
 <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com>
 <CAJZ5v0iF6e+3--mLy7xhfYQW0280cr+G-1EVB3BHYBBdMQeUwg@mail.gmail.com>
 <CAJZ5v0iHf2dpEuqLMVehiXv2p6woZJ3bLsztX8RxpyZjZrL6Tg@mail.gmail.com>
 <ayQyh-CFDAVJEjTz@black.igk.intel.com>
 <CAJZ5v0hqW59GNk5Dk5OtJvoA_mFzm2m3rZx87akp6y-nDrgyUg@mail.gmail.com>
 <ayUqP3pmUdgm1eWk@black.igk.intel.com>
 <CAJZ5v0gXO3NEV7jKCDw7ztGrKMQnPhnMh0V=k8Q2Xi2Gz2JcaA@mail.gmail.com>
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
In-Reply-To: <CAJZ5v0gXO3NEV7jKCDw7ztGrKMQnPhnMh0V=k8Q2Xi2Gz2JcaA@mail.gmail.com>

On Fri, Dec 18, 2026 at 02:22:39PM +0100, Rafael J. Wysocki (Intel) wrote:
> On Fri, Dec 18, 2026 at 1:42 PM Heikki Krogerus
> <heikki.krogerus@linux.intel.com> wrote:
> >
> > > > I only started looking at this issue, so no answers yet, but git-blame
> > > > gives me a problematic commit beec6b0a30da ("i2c: designware: Use
> > > > PM_RUNTIME_ACQUIRE()/PM_RUNTIME_ACQUIRE_ERR()").
> > > >
> > > > I don't yet know if it has any effect to this issue, maybe not, but it
> > > > changes the behaviour, and IMO should be just reverted.
> > >
> > > Indeed, reverting commit beec6b0a30da would address the observed
> > > symptom if I'm not mistaken, although replacing it with
> > >
> > > guard(pm_runtime_noresume)(dev->dev);
> > >
> > > would be even better.
> >
> > I agree.
> 
> OK, do you want me to send a patch doing that?

Hold on. I'm still not sure I understand everything. :)

That hack was originally introduced in commit cd998ded5c12 ("i2c:
designware: Prevent runtime suspend during adapter registration"), and
it appears to be just an optimisation. So do we need it at all,
especially if it hides issues like this?

> > > However, it would not address the general interrupt handler vs runtime
> > > suspend callback synchronization issue, which might still occur if
> > > events did not line up properly.
> >
> > I'm not sure I understand? The interrupts are enabled only when there
> > is a transfer after the PM counter has been incremented. When the
> > transfer completes, the interrupts are disabled, and the PM counter
> > should get decremented.
> 
> OK, I missed that part.
> 
> However, it looks like the probe leaves interrupts enabled.  Otherwise
> the issue at hand (dropping an interrupt on the floor after probe)
> would not have been observed.

No, the driver is unconditionally masking all the interrupts in
probe. If the interrupt is still firing, it's because a i2c child
device driver has started a transfer, or it's a spurious interrupt.

> > i2c_dw_xfer()
> >         # Increment the PM counter
> >         PM_RUNTIME_ACQUIRE_AUTOSUSPEND()
> >
> >         # Enable interrupts
> >         __i2c_dw_write_irq_mask(DW_IC_INTR_MASTER_MASK)
> >
> >                 # Process interrupts
> >                 i2c_dw_isr_master()
> >                 ...
> >                 i2c_dw_isr_master
> >                 ...
> >
> >         # Disable interrupts
> >         __i2c_dw_write_irq_mask(0)
> >
> >         # Done, the PM counter is decremented
> >
> > The pm_runtime_suspended() call in i2c_dw_isr_master() seems to be
> > there to cover shared interrupts, but I'm not sure it works like that,
> > so that probable needs to be fixed. However, the normal flow looks
> > correct to me. Maybe I'm missing something?
> 
> The pm_runtime_suspended() call in i2c_dw_isr_master() most likely
> causes an interrupt is dropped, for example in
> 
> https://bugzilla-attachments.redhat.com/attachment.cgi?id=2165085
> 
> Dec 08 16:35:38 kernel: irq 27: nobody cared (try booting with the
> "irqpoll" option)
> 
> as the following messages:
> 
> Dec 08 16:35:38 kernel: ACPI: \_SB_.PC00.I2C0: Power state change: D3hot -> D0
> Dec 08 16:35:38 kernel: ACPI: \_SB_.PC00.I2C0: Power state changed to D0
> 
> indicate a transition of the controller to D0 and it previously went to D3hot:
> 
> Dec 08 16:35:37 kernel: ACPI: \_SB_.PC00.I2C0: Power state changed to D3hot
> 
> So it looks like an interrupt triggers more or less at resume time,
> but before pm_runtime_suspended() in i2c_dw_isr_master() can see the
> change of the runtime PM status, so IRQ_NONE is returned.

I would like to get a confirmation that a transfer has really been
started when this happens. Otherwise there should be no interrupts
coming to the driver.

If there is no transfer, then issue may not even be with the
pm_runtime_suspended(). The interrupt could then really be a spurious
interrupt.

I think Andy should also look at this. Is it possible that the
interrupt is actually from the idma64?

Thanks,

> Reverting commit beec6b0a30da will effectively case the controller to
> remain in D0 until i2c_dw_xfer() runs for the first time, which
> prevents the above from happening, but only so long as user space
> doesn't play with power/control in sysfs for the controller in the
> meantime.

-- 
heikki
