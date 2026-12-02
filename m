Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796197223;
	b=GOfpQGwh3Zl6+KVbnCJZfE76MvXb6nb57et7FXlH9K66nyPDGPmzPzxYDUQzc1A34YBw
	 ShU2mtexu5Tmo8pt7qtw+3BsyOMHxqmamEW8OKP0jF4Bl2/rN1j3y3TtahtLCWeeIFB0l
	 6i5K2d0S/mw/jmHQNpscnLW53Ddrb2peiv8prV1uGfODapBMmcxp7wZWydkQGuzIcjglQ
	 JcFZByqkvLUiiPTDTM9GNb1/XmWJCHOHa6q6AZpPs820ImkXIzHuXRUmjOgqFFFFx2ngt
	 zKmBb+/eMlloO5Nm16hHTwD91hjiTm9TzaWSqZ45GgDMyi2HVO2xpJMjZJyiEGnwzeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RbkWts+y57zzBYVJthuCHBTz6Fsgw4p36h45xzAkE1A=;
	b=a57SCFJDTvXd3Ab7np5J/LeFbAdd16EebufKI7+iAZl4gDk3Mlp4gsIn/rkIeH5hD8IR
	 BarP/f9JPg+vWRu0oB9F+j8QKa4bLvPuku3Wbn0AwmTzr0H14sLrBAblIjCGM/vziYQOF
	 lXA0cYFFoSQC5xpKpm6A2FvCGfmK3Pik+24NkSGjCClR1fg9wHR3GFSU2IIETfyoLfpLf
	 UCeLY0hzRqc8jzlwnNClbEJ6HX5OOMEa1pZQqZziSrR7eQ75xF+QdA7IfwWdDISPYisf9
	 hYJqmCIXSZTQeSae44pwmID7HLNQo9nEZx+B9U8ce20hzt/WRnOZ9ALG+bo7DiaoWEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cU1fegsN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7569B606A31A
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 07:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7569B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cU1fegsN
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso18255004a12.0
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 23:40:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796197222; cv=none;
        d=google.com; s=arc-20260327;
        b=SZUKU3O7eMHp+mpxHbF/lj3VW4kCcMXuKPdm/X+TMIaI/nBQNPWYvksv4m6NJfeaRs
         r5xttfZwukc3BX1UZUUSQxgey4GMMbqNATxyQoEjDF0DvvW85MNW0W/xklvUizjZAz4o
         8guxq8EG28F4/wbaK/+WhH+zk6T36IqngK3sscz5ptMUB4twUe1i+WOacu5Y3yZZSFba
         DuWXn7EIP01Ub6ZCcR8BpxR4jXEUivpI722oeNF+i1Ui0v7HupKjUuor0E+qQV9vs+Ar
         9V5J+YN9rEEfxp8bithnN923T5P+nWw1/m3NixnwPrigCMoMQwAQMIBp0+fLgbOgRreS
         PSmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:mime-version:from:dkim-signature;
        bh=RbkWts+y57zzBYVJthuCHBTz6Fsgw4p36h45xzAkE1A=;
        fh=EKEMxu1WEquBP6bxu8esivRA2pDwqMtOufRxzvnjpCE=;
        b=T2MoIYpCENk4tyrYU6lEGp5u31JZSvR369Z+KhYwTUXMgajwODyD59lv0jq7W6NegF
         jQQb9QM2q9GNjInq9hJNXlSY0pLQalBiWmFetcM5CIiVZffTRboRJ3vbiys/3v0iETU5
         G8rKmvv/8mLK2dUEUSo89vLxBZpP9x1ywecxsLDrTHBmxfXnn0MQAfMteIB+aTuOXXLq
         r8I3BBNIMZ5KDmcX0QdgVrTplYGCYLmBoO+P9XK4bV4NdxS6RKfDW3/46FrbN6xiso3a
         KwzpEbsl6AIgP/ljnGLqVADoIjkOT8I8hZm98AaS32+JoxYtxOPGKU0G7buAyEF4rqEP
         uq1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796197222; x=1796802022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:mime-version:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RbkWts+y57zzBYVJthuCHBTz6Fsgw4p36h45xzAkE1A=;
        b=cU1fegsN2ZVQh5nJL3SHaNJptxIYXgKTZXNXVG7/0wXG/L64hhVfDRnbYr+Z7cYG2p
         8BFYHGtC3vn4oRFecfrsQIDKcWJIclZFIjYGtLY97QI5bYiVRDfIBaNyQrdVfpIzhwdE
         G8h5j48xcCJzBJLKGW/p1zzQayM6yOvf/xgMHob+kneLqt5uqqMSzx++1TsTpKnVMDla
         5di03AHaMGFt4neziuSuAnO86bdj6lHqg6Tco26SG3bwTDQpTSZX2Jvp22JHgeFEvmwB
         +jip29fu7zrh79Y5tuntedXQO2tISJmYLNiGFjfq3/VAIR5Yh6ANn2bAPdcgasmr5i+w
         ZGJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796197222; x=1796802022;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbkWts+y57zzBYVJthuCHBTz6Fsgw4p36h45xzAkE1A=;
        b=A3LfV87YLqX7StvuWQa4wVPCTTlVv8AELCV3UQ3PF51heSDrEAY0Yj5Ev/sJyk2i1+
         7SKm0e1mMp2LYE1+70he2luBA1XF2aCcVu3NYXvAftpnEXyX/FIqVjwJHsvoJyYXX7Tb
         dG4hQF02ZjWFbXtOy+r+bb17KX9Yf1tz4QCYwmaQ5yjNKnLgyKQg8wcxFnALYHatuayZ
         VDyr7y+nD0D7c7yrTasIqkmMlQpt7tMRci2mC9dHluv/xECiWyh+7I4tCG9DcrO7vfZd
         XhKzyFK3HWrx4JOG0Ie6DxNIWDgU4z+Z3oKRNkmAYMjRwTpv/7gvRCkOBAKH+9y8RgJO
         leSw==
X-Forwarded-Encrypted: i=1; AL+hErE6Pd4C9UJ+AhUhGDY1S3siY6b/Td/R9l6U4q0e+F1UZUS2xDDm1zGtOg2YtMZuWE4hao46puLrsA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9XFrAsxMygB2uk2MIdejlbH2vDNU68nL1pbhxQQKctlC105Dn/
	F/jsGAUEbzARUsblJRcIs1Sa3HJ+gQAV8f2xzc2VSnwdJXVYm6GZPV3fPtUjIOCTor7DychTkP4
	+UtQ4F/+C1a8UtykTyutHPouJaSwts8A=
X-Gm-Gg: AZFdTZdOA2y4wZwMP7UN0JjjsSAA4qpKRK9LGI7lLmHEHwXzGGMWHRV/LNbevSJJMKC
	0zKDpLHwwfP74GebWi/Kts4p4an9TiWOneqoTLMsespGcfvVG6ow4gEiZc0K+V+f/WXooouEp9b
	2Nx2nyLp4sm9Umf9Za7MHKc98Jp3exTLgLw4C+NQmT/oOWI8qBN4O4QddPC55cnGBD6ddDs1u7v
	CNUJEF6cxi8Ig7vm5xWPlCnqLJyECHzBVAJ/sw8L7OZ1hKzAmbhF4/1l6hs8yPIAqvIZ3AvHoYW
	M9fpeOTpWk8KrsjfmVTHAGQ9n4VDkkflkHW8JLsWZeeIILURaKS2dFeUyFmCUc7nVyzHMUg3NSd
	988ReAg4kMF7sRhkvY5pZbWfpQ8kC+kFkPbsK5Kz5WSjACUlVfBj5SthnyGaVgfAN3qEN
X-Received: by 2002:a05:6402:42d6:b0:6ba:eb4c:aa6f with SMTP id
 4fb4d7f45d1cf-6baeb4caad2mr20739660a12.10.1796197221666; Tue, 01 Dec 2026
 23:40:21 -0800 (PST)
Received: from 844359873254 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 1 Dec 2026 23:40:19 -0800
From: Marco Sousa <marcomsousa@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <aw9EXuqWwJitZ8Ku@wunner.de>
References: <CAHRsBfbYF3wocif+a0FRyBBkhcL+FtKF2qm=ne0jgLCzL8cH9w@mail.gmail.com>
 <20261126064837.GK191152@black.igk.intel.com> <CAHRsBfYO6pLC4Lu80u+Z2arEhEmAWx21_xe7PzGq5Twh9OP8nw@mail.gmail.com>
 <20261130063324.GG953667@black.igk.intel.com> <d3f29e0d-7422-4ced-9f4a-6408f172e6e9@kernel.org>
 <CAHRsBfbuFpGKgvWpbZ2Mq=ZqK3uiKCuA_1-d6uRkk0F5AjLuxA@mail.gmail.com> <aw9EXuqWwJitZ8Ku@wunner.de>
Date: Tue, 1 Dec 2026 23:40:19 -0800
X-Gm-Features: Aa3M54rE4eHKYAPb07l87CCfudk23Op9Yeu6s-99Rdfq8O0Et9IeojZRTNhVfHY
Message-ID: <CAHRsBfa7kHpw0Xqujg+uqWk4OsQWVEjUt+zog_n2pFiSn2gN6A@mail.gmail.com>
Subject: Re: [BUG] AMD Strix Point USB4 (1022:150a): mid-s2idle pciehp hot-add
 causes D3cold->D0 failure and hard hang
To: lukas@wunner.de
Cc: superm1@kernel.org, mika.westerberg@linux.intel.com, westeri@kernel.org, 
	linux-usb@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-pm@vger.kernel.org, bhelgaas@google.com, rafael@kernel.org, 
	Shyam-sundar.S-k@amd.com, Alexander.Kovacs@amd.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lukas,

On Tue, Dec 01, 2026 at 11:04:14PM +0100, Lukas Wunner wrote:
> On Tue, Dec 01, 2026 at 10:52:45PM +0100, Marco Sousa wrote:
> >    - At 9.615 s, GPE 0x1A (\_GPE._L1A) DID fire once (gpe1A counter =3D=
 1)
> >      when the dock's USB2 hub woke xhci_hcd 0000:c6:00.3 (XHC3), briefl=
y
> >      waking 0000:00:01.1 to D0 (9.617 s) and back to D3cold (9.769 s) =
=E2=80=94
> >      about 1 second BEFORE tb_tunnel_pci() activated 0:5 <-> 2:9 (PCI).
>
> In drivers/pci/pcie/portdrv.c, pcie_portdrv_probe() calls
> pm_runtime_set_autosuspend_delay() with 100, which sets the default
> delay to 100 msec before the port can runtime suspend.  This can be
> changed from user space via the power/autosuspend_delay_ms knob in
> the PCIe port's sysfs directory.
>
> Does increasing the timeout to > 1 sec avoid the issue?  Maybe it
> just takes longer for the tunnel to be established and the PCI adapter
> to see the link go up.
>
> It may be necessary to enforce a higher minimum delay in that case.

I just tested this on stock 7.3.6-arch1-2 with power/autosuspend_delay_ms
set to 5000 on 0000:00:01.1 (with pci-acpi.c and thunderbolt dyndbg
enabled and my local workaround paused) by hot-unplugging the dock for
~20 s so everything entered D3cold, then hot-replugging it:

  [329.041949] pcieport 0000:00:01.1: pciehp: Slot(0): Link Down
  [329.045050] pcieport 0000:00:01.1: pciehp: Slot(0): Card not present
  [329.063469] pcieport 0000:00:01.1: PME: Spurious native interrupt!
  [329.165023] pcieport 0000:00:01.1: power state changed by ACPI to D3cold
  [329.385055] xhci_hcd 0000:c6:00.3: power state changed by ACPI to D3cold
  [347.587035] thunderbolt 0000:c6:00.5: power state changed by ACPI to D3c=
old
  -- replug --
  [367.049141] thunderbolt 0000:c6:00.5: power state changed by ACPI to D0
  [368.549082] thunderbolt 0-2: HP Thunderbolt Dock G4
  [368.933030] xhci_hcd 0000:c6:00.3: power state changed by ACPI to D0
  [369.160038] usb 5-1: new high-speed USB device number 14 using xhci_hcd
  [370.193830] thunderbolt 0000:c6:00.5: 0:5 <-> 2:9 (PCI): activating
  [370.194462] thunderbolt 0000:c6:00.5: PCIe Down path activation complete
  [370.195088] thunderbolt 0000:c6:00.5: PCIe Up path activation complete

Result with autosuspend_delay_ms=3D5000:
- 0000:00:01.1 stayed in D3cold the entire time after replug; 0000:01:00.0
  and igc (enp96s0) never enumerated.
- Notably, gpe1A did NOT fire on replug at all (stayed at 1 from early
  boot). 0000:c6:00.5 (NHI0) and 0000:c6:00.3 (XHC3) woke from D3cold
  directly (they sit behind internal bridge 0000:00:08.3 which stays in
  D0), while 0000:00:01.1 (a Root Port itself in D3cold) never woke at
  all.
- Also even on boot, relying on autosuspend_delay_ms to bridge an
  incidental gpe1A wake from XHC3 would still break for manual boltd
  authorization (user taking >5 s) or PCIe-only USB4 devices without a
  USB hub.

Given that Mario confirmed his own Zen 5 system also omits FADT bit 14,
and 0000:00:01.1 never gets a wake event when tb_tunnel_pci() activates
0:5 <-> 2:9 (PCI) from D3cold:
1. Would it make sense for drivers/thunderbolt (e.g. tb_tunnel_pci()
   when activating a host PCIe tunnel) to pm_request_resume() the linked
   PCIe Root Port (already discovered via usb4-host-interface in
   tb_acpi_add_link())?
2. Separately, when a Root Port in D3cold is runtime-resumed only inside
   pci_pm_suspend(), should pciehp avoid kicking off a hot-add
   concurrently with device_suspend ("PM: parent 0000:00:01.1 should not
   be sleeping")?

Thanks,
Marco
