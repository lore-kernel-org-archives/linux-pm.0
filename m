Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939103;
	b=QyfNQ1VjHg4Laj5HYmLuAuF6C3cMVnq8GYvPbAu+hViXn1bREZPfudRYmabkfw2B1bm2
	 b+07vQD9LnLt4KmCCCHrk42p9idKsSJE2BxHV+FrUjDNtRvHcSMlxYRTUNtj4XGK2DQpL
	 I0ssUqvacj7R1LRy+WCFT0aTiRqcJiziHPhg8UUPlrM3So+bvmm0+n+jul9F4++SzODLd
	 cgJncKssijoRlVIcLxuVzz5FKZr3dWiQT1mGcXND72MRDzQxfR7VZypWIKDhW2Bg1ubyn
	 fSZRjJAz7g2vyMwO3lbOzFV9Gk3aLdLpmV1u4YtW7EfErJzqHlXIqc29HnXfsn1tIqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=oPH6AeOqeeWKcKWKMvKLz2kcmkw7XvG9HeUWq3EYjLo=;
	b=xcmRSSAi1YaklNe2rbFT45fX8mdci3HEx0TgNWPGjYMLLcz0V/4OL99OEPF8b48324c/
	 pULsOLiFS1Jaa9fN6DLZqgLRDQcLeI1nZtZq3anz43jOH/C4kZA3j9LlG3Wi+jupkxu3N
	 S/qa/Tvib5mzgU/b1xLNbjJritFbL2U4wgDzh3i7C8gQjz+9G+PTyM3/VCi6cf3xQifgg
	 9QYUtJxXNKPE5xWyD12e/tXq/Duaao5D9SvFTt7ytqF5oXAmGOvMKCtk3NwCRpYk9jFsY
	 ALTCqgf4rx3kkptFKx4xC2cQ6N8POEH04qyb6BYbsa8hgclJB8Foc4+Y9BSPR8ufcAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cUj3Q5Zu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF85606A334
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 11:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF85606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cUj3Q5Zu
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso766029a12.1
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 03:31:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797939102; cv=none;
        d=google.com; s=arc-20260327;
        b=pw72lmleDW99R5iEwd+Q+nIAFikWGE8imADcnONJgvjRJTAM8wlBIZ607ImuXtjuf0
         9+l0Pe59swHVpoCirFHDYQz3YrVjrKZKkrNqq+uB+DIxqDvEt9vMMPGZ0XUvM4k1YIjg
         nUf2AzjUZp8UM9OzkTAEhlJCjsezfCxO3vrIQG8TyQ9RcIjITwgrF5XWeVC06I5ASFsM
         n8iAgY7oveI38+Stv83ofd6z6XxeE2pRWjzRR7kAPKnClvVXnKUnfweHfRNDWiwNd33n
         Kg/QKxF1HTt/JeuOrgdUbY9TY6VLDPHu0rTy2ccImu3LTiTMH+36xKcTi7IHM3j5d+x5
         c8kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=oPH6AeOqeeWKcKWKMvKLz2kcmkw7XvG9HeUWq3EYjLo=;
        fh=BtnqF0pfwwzH4dRB3fZd/TgiPIvc4uzgT2r67+td9VA=;
        b=o1ic8ao3UeXa8yw/sgNjjR/WHb23Y1rlak/kV031AyuCtyXrSHSQjbLlkd3kBzZSNh
         SFuyceAWOgsbhMyM657iAEK5NC/Klh55Nhr6QTepXzgLfC0odxtcl7xMcKpW8RxUZfD2
         7IBKkfsRxRHYKnCn0ZJJOBXiQhazfO94sphnK0VTZ6gXlv6xlNdWwvRu/w4HFEJg2oPS
         G1Ge34h4zv/La/2Ixxr4BeGUQ7h/VL0mHvYSY9nH4UEf5XjCvCrmHOzMWpiKlkwFumsP
         eAItsTcUdA/+oBCSijwPvOLGbcq08VdEz1iy2ZBXFD+G20HEuCBPDfVxsu+vu+n8auE0
         uDRQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797939102; x=1798543902; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oPH6AeOqeeWKcKWKMvKLz2kcmkw7XvG9HeUWq3EYjLo=;
        b=cUj3Q5ZuMB3xmMfpxHtIaOBDfOyXk6WJ/5BVepOaIo817K6JPMeXRDHyvNeh3k/twi
         tlqbwDARH18ueFfplskE9c/wG2FtaX7r2URMPVAp1tvWFSy/2Ej+zsSGxsj3nwlaf7Zj
         NTeSVxJnzem8+xwIBqjjeEHAjDR6kKnkG0JZGWZbulQl1ZQd2Vvr0TYtNw7diBCM76LU
         c0dpJ99eAt9WDSi88ZFIXfRgkqFm9rS0A2/aBzhSsno3X7paE6RA4L9mp11YVkSNA/OH
         UUEe4WWs4JVnNEpjnbuhsjBto9EVx7EW+sfM2vJh+SJotyY3luwRD8ZALtkXAtDO1NqY
         E+YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939102; x=1798543902;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oPH6AeOqeeWKcKWKMvKLz2kcmkw7XvG9HeUWq3EYjLo=;
        b=NOvsK7jn6ddd/HnfoeKHSsPrI+5bGJ3EZFoAFasxG9UnMDLNKasroGxHhuCGDEUI4F
         GMSEXgh227+vbx+kdx3MCXYJkdhIeuLTOy+VpnMv4Vg3tcJAsnLCRChNwE+ZQabPPbWy
         8PP85NO3DDkWNQHk160IR1OE+5/VQ5c8b/GZN1Q2pEzEGZTWR4Y/G3b79f1YzYLGA5FO
         PB78b+BWg/zUed56TIZkfkZ2nQXPNwStb/R2RjFRLeVmw5TwDQis4yJC9W6WXw+jWYUP
         BEvsBddLKzH1cy6hdGOEo6WipU5YP6go0Fl6+/oqUlzO8cQzdtRXXl1P1O6gUXI9/JGi
         U+fg==
X-Forwarded-Encrypted: i=1; AL+hErHwijYzSvYsS3We1Gzy+DbOAZU72LorMY/AFGHuRDVjxwUqjEMFmVNbtn0MixuXaVTL98Dp4CSaHA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGmevsLbdt1snC3sQOXXg4Nq7UV7oIvfcp44T2RQAmh+vMRKtwd
	ADKv+uZ+rOXwTUeS2ONNUoa86Ywa1IkhHgEGXU7dDHu9Gg1G7lhc83g85rqj0KIApFOV6wDUcfW
	5gEQfOUUeRFbWV8lQhGBnbJRUFAffo+Y=
X-Gm-Gg: AZFdTZeGTSc7PE8EDfFXNopTfAM+tyrWbl8wPCHepbNZdveN72gIQ5xnKdojp840I+a
	KKzUHvjbQPZ+dYxofVehuMJfyUQ2o4uRm38/AiAy1zGo2uM9vipqr0B9OTbxXDJ7ETeIgTqeE5K
	qhAEwYm6+zq2N0hhZIhydG1sudafM05AulVl+rHtsXWPPyCXcp6cr9LiVsEcS4ouAIexhrZRM1R
	l1a3ZzC7BHu2+o2o9eXn44mnJ+v0Gb4/DS/p1e/gcZeVr7npO072OnV+n3qe1ev+iVEfg5hT/wc
	YXTod73TAabQxTAd7vrITQDK7yeM4o+IifeIuqEPrKhcUuey9KAcTjQOZWg2pnyy68FUkcv1uyz
	cDjEa+cvB7w96Bo9P7J8OknbpXYLhCGiJvfwFZX3yXAwVRZbJIpK+BoGnq+pH5FoHkTZyNfCz+W
	DkyOYiAT5XdrlaS9svasKG7stGluukzd/puxCnWXYrdyzFWPE=
X-Received: by 2002:a05:6402:2b85:b0:6d2:303d:6dad with SMTP id
 4fb4d7f45d1cf-6d2ff301feemr1169478a12.21.1797939101420; Tue, 22 Dec 2026
 03:31:41 -0800 (PST)
Received: from 844359873254 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 03:31:40 -0800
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
In-Reply-To: <!&!AAAAAAAAAAAuAAAAAAAAAId96PUQs1hJnXF6ORZSDyIBAMO2jhD3dRHOtM0AqgC7tuYAAAAAAA4AABAAAACGgAs7uHMuQoPHVVNZl55KAQAAAAA=@gmail.com>
References: <!&!AAAAAAAAAAAuAAAAAAAAAId96PUQs1hJnXF6ORZSDyIBAMO2jhD3dRHOtM0AqgC7tuYAAAAAAA4AABAAAACGgAs7uHMuQoPHVVNZl55KAQAAAAA=@gmail.com>
Date: Tue, 22 Dec 2026 03:31:40 -0800
X-Gm-Features: Aa3M54pkZtw8bpfa1hdjH2OlxXtuMBnIo3euOAHZyBMsAILV3XU5AUn0rnq2QqE
Message-ID: <CAHRsBfaCZtrPNnDrofBX2gHLiY0q2_f++_cwji5ZCTCja-7Y3w@mail.gmail.com>
Subject: Re: [BUG] AMD Strix Point USB4 (1022:150a): mid-s2idle pciehp hot-add
 causes D3cold->D0 failure and hard hang
To: jcurzone@gmail.com
Cc: superm1@kernel.org, Alexander.Kovacs@amd.com, lukas@wunner.de, 
	westeri@kernel.org, mika.westerberg@linux.intel.com, bhelgaas@google.com, 
	rafael@kernel.org, Shyam-sundar.S-k@amd.com, linux-usb@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Joe,

On Fri, Dec 18, 2026 at 02:13:55AM -0500, Joe Curzone wrote:
> I can reproduce a similar USB4 hotplug failure on Strix Halo
> with a standalone Ethernet adapter. The laptop remained awake
> throughout. I have not tested the s2idle hang.
>
> Hardware and software
>
> ASUS ProArt PX13, Ryzen AI Max+ 395
> BIOS HN7306EAC.314
> Debian 13.8, kernel 7.3.4+deb13-amd64
> AMD USB4 PCIe root port 0000:00:01.1 [1022:150a] rev 02
> Wavlink USB4 10G Ethernet Adapter (0x25f, 0x342)
> Marvell 0000:03:00.0 [1d6a:04c0], atlantic
...
> Could you please include Strix Halo in the investigation and
> consider the awake hotplug failure independently of the
> suspend issue?
>
> Is there a proposed patch to test or a specific diagnostic
> trace that would help establish where the wake is lost?
>
> Please keep me on Cc, as I am not subscribed to the lists.

Thank you for this very clean reproduction on Strix Halo. This is a
great data point: it confirms that the stuck-in-D3cold root port issue
affects both Strix Point and Strix Halo ([1022:150a]), with standalone
USB4 PCIe endpoints (not just Thunderbolt docks), and breaks normal
awake hotplug independently of s2idle (the mid-s2idle pciehp hard hang
I hit is a downstream consequence of the same missed wake).

Quick recap of where the investigation stands (also tracked at
https://bugzilla.kernel.org/show_bug.cgi?id=222327):

- On my Strix Point system (ASUS UM5606WA, BIOS 321), FADT bit 14
  (PCIEXP_WAK) is 0 (Mario confirmed his Zen 5 machine also omits it),
  and testing Mario's PCIEXP_WAKE_STS patch (even with the FADT bit-14
  gate bypassed) showed PM1_STS[PCIEXP_WAKE_STS] never fired.
- In a D3hot vs D3cold test (setting d3cold_allowed=0 on 0000:00:01.1),
  the port DID wake automatically after USB4 PCIe tunnel activation and
  enumerated the downstream devices, BUT:
  - Its native PCIe PME MSI IRQ count stayed 0,
  - ACPI GPE 0x1A stayed 0,
  - wakeup_active_count incremented (woken only by Linux's 1000 ms
    pci_pme_list_scan() software poller reading PMCSR.PME_Status),
  - lspci -vvnn -s 00:01.1 immediately afterward showed:
      RootCtl: ... PMEIntEna+ ...
      RootSta: PME ReqID 0009, PMEStatus+ PMEPending+
  So hardware IS asserting PME internally on 0000:00:01.1, but no wake
  interrupt (MSI, GPE 0x1A, or PCIEXP_WAKE_STS) ever fires while the
  root port is in D3; in default D3cold, pci_pme_list_scan() skips
  PCI_D3cold, leaving it stuck forever until something touches config
  space (like your 4-byte config read or lspci).

In the meantime, as a temporary workaround for unattended systems, a
small udev rule triggered on SUBSYSTEM=="thunderbolt",
ACTION=="add|change" that wakes 0000:00:01.1 (e.g. toggling
power/control on->auto or reading config once the USB4 router is
authorized) reliably brings up the PCIe endpoint on hotplug and also
avoids the s2idle hang.

Two quick diagnostics on your Strix Halo (BIOS HN7306EAC.314) would be
very helpful to confirm it behaves identically to Strix Point:

1. Check whether FADT PCIEXP_WAK (bit 14) is also 0 on Strix Halo, and
   which GPE/wakeup entry GPP0 uses:

     sudo cp /sys/firmware/acpi/tables/FACP /tmp/facp.dat
     iasl -d /tmp/facp.dat
     grep -iE 'Flags|PCIEXP' /tmp/facp.dsl
     grep -E 'Device|GPP0|NHI0' /proc/acpi/wakeup

2. Run the same D3hot hotplug check (no reboot needed; avoid running
   lspci until the final step):

     echo 0 | sudo tee /sys/bus/pci/devices/0000:00:01.1/d3cold_allowed
     # Unplug the USB4 Ethernet adapter, wait ~30-40 s, then capture:
     cat /sys/bus/pci/devices/0000:00:01.1/power_state   # expect D3hot
     cat /sys/bus/pci/devices/0000:00:01.1/power/wakeup_active_count
     grep '0000:00:01.1' /proc/interrupts
     grep -v '^ *0 ' /sys/firmware/acpi/interrupts/gpe*
     cat /sys/firmware/acpi/interrupts/gpe1A
     # Replug the adapter, wait ~10 s, re-read the 5 lines above, THEN:
     LC_ALL=C sudo lspci -vvnn -s 00:01.1 | grep -A3 -E 'Power
Management|RootCtl|MSI:'
     # Restore default:
     echo 1 | sudo tee /sys/bus/pci/devices/0000:00:01.1/d3cold_allowed

   (Note: if gpe1A already fired earlier in the boot for an unrelated
   device like XHC3, pci_acpi_wake_dev() may have already cleared
   0000:00:01.1->pme_poll = false, so reporting the gpe1A count before
   and after is very useful.)

Mario, Alexander, Lukas, Mika: gentle ping now that we have an
independent confirmation on Strix Halo (1022:150a rev 02) breaking
awake USB4 hotplug as well. Any update from AMD's side on 1022:150a D3
PME wake routing (or Alexander's test)? If there is a v2 patch or a
PCI quirk to test (e.g., preventing D3/D3cold on 1022:150a when FADT
PCIEXP_WAK is clear, plus guarding pciehp_runtime_resume() during
pci_pm_suspend()), both Strix Point and Strix Halo hardware are ready
to test it.

Thanks,
Marco
