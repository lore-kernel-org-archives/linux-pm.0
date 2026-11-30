Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020407;
	b=b19QZj13pyA2cH0tDpIpkKs8QCcFQrtGV/4gXDpGHlRb2PQdNfkj0blBbo9yZrzs4fta
	 Ur7hOfJWU5HSKeXnTAmud5D/6VBn6ssBUP4GIBiXIGuJaTtif46Vvjy+zkK9rz2BCMda2
	 hIYhYG5hlJYvWjJhozUhdAlEPvGpYWaz4wW+VKyHRWPc4qaiFJrpzbSD4h4MHiF3hHRnK
	 hjoCqBnD/AHmupsJMq1K0guYfPHEUlIo+lhsE4rwqYcrRo9uyvF25KMOwmARZMNXilb3T
	 Ym/zcodRNR8lR0aANSysIrckRU6LmHv7s+p2fEhbRfXpMFkgEwLGSKBStXrnqh23yOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020407;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=DKbLFV481urgGtgUriL+Vd503axkScYgde+2sR8ohzQ=;
	b=nPThUCWwQUv/wRh+G7MfyuVA2XkZwdCEVs/QlByEI50dYB1KCk+cD59ezuKjYcudsfrM
	 It2f+a6OzgTeZNlvm9OJiuzG9Pz3w+DOcJtasHrrRd60jWME9I7lmk3JwKpelhIM/CG6K
	 KaBPypxAgDWDI06WAduhRWA1KpGDrZQfj3RjV71eqo5NvJ1qJWzctBN9z03r4zEWZNPEJ
	 E/TemRsVUJR5QwY46mSlaaF57DYxeWrSkT+sUmdhZxsuk/5FJP3+f9C6Urv8VZcTkqqDn
	 CrSfm2zgC+J4STn3c4/PGz60pnZ0Mg0Wwkp+O8iVojot3f3WlZW5F6vCjT/3ZiFhFPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IBfNRBRS;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71AE1606A32D;
	Mon, 30 Nov 2026 06:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71AE1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IBfNRBRS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796020408; x=1827556408;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=DKbLFV481urgGtgUriL+Vd503axkScYgde+2sR8ohzQ=;
  b=IBfNRBRSz4uN1ywt6FavQCuUD34rsau8Y/A6FkqCrMOQih9I0WzDP6NR
   L1JbtIP2VDExy0lWMTaKt7P7bbqCiKaT13DUQ6qQcN6HAAgTBKxaJcrk1
   1xGn+ek66+yIknxyfLZQZE/YRYR4JwKNr+V3rhwSHG2pyxlD89oxv6ggn
   +cRTrlJx5A9iRbovoVOgsdeKkfgFj4xDG28/eVQebcy8fYo6Xarj+F/Q4
   Q9mACTp1zmHIFkxj9ezMAJjL3TkgFAtO9lA995c5CEINUoNXSYEEZ8EOj
   HCzkrw7XILHkKI5eufLVUIgIkD+BCfAw3B4vS8mO7ohsh3PupY3+nkpYH
   g==;
X-CSE-ConnectionGUID: sZipWXNMQgeuqLEqz6cQDg==
X-CSE-MsgGUID: N0o3+eDKQ9OH7VEkOsvNfQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4743253"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4743253"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 22:33:27 -0800
X-CSE-ConnectionGUID: MRLwYU1iTzmVLPTzF9bFEQ==
X-CSE-MsgGUID: dWyDMWBKSqyTbmEJq38v5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13173013"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa007.fm.intel.com with ESMTP; 29 Nov 2026 22:33:25 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 051BD98; Mon, 30 Nov 2026 07:33:24 +0100 (CET)
Date: Mon, 30 Nov 2026 07:33:24 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Marco Sousa <marcomsousa@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org, westeri@kernel.org, bhelgaas@google.com,
	lukas@wunner.de, rafael@kernel.org, superm1@kernel.org,
	Shyam-sundar.S-k@amd.com
Subject: Re: [BUG] AMD Strix Point USB4 (1022:150a): mid-s2idle pciehp
 hot-add causes D3cold->D0 failure and hard hang
Message-ID: <20261130063324.GG953667@black.igk.intel.com>
References: <CAHRsBfbYF3wocif+a0FRyBBkhcL+FtKF2qm=ne0jgLCzL8cH9w@mail.gmail.com>
 <20261126064837.GK191152@black.igk.intel.com>
 <CAHRsBfYO6pLC4Lu80u+Z2arEhEmAWx21_xe7PzGq5Twh9OP8nw@mail.gmail.com>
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
In-Reply-To: <CAHRsBfYO6pLC4Lu80u+Z2arEhEmAWx21_xe7PzGq5Twh9OP8nw@mail.gmail.com>

Hi,

On Sat, Nov 28, 2026 at 08:55:43AM +0100, Marco Sousa wrote:
> Hi Mika,
> 
> Thanks for the quick reply!
> 
> 1. BIOS version:
>    Confirmed, UM5606WA.321 (built 2025-10-14, published 2025-11-20 on
> ASUS Support) is the latest official BIOS for the ASUS Zenbook S 16
> UM5606WA.
> 
> 2. ACPI dump & _DSD check:
>    I captured an acpidump (MSDM stripped) and extracted the relevant
>    INTGPPC_ SSDT ASL blocks and attached both to Bug 222327:
>      https://bugzilla.kernel.org/show_bug.cgi?id=222327
> 
>    Quick summary of what is in SSDT "INTGPPC_" for GPP0 (0000:00:01.1)
>    and NHI0 (0000:c6:00.5):
>    - \_SB.PCI0.GPP0 (and GPP1) has all four _DSD UUIDs:
>      * fdf06fad-f744-4451-bb64-ecd792215b10:
> FundamentalDeviceResetTriggeredOnD3ToD0 = 1
>      * 6211e2c0-58a3-4af3-90e1-927a4e0c55a4: HotPlugSupportInD3 = 1
>      * efcc06cc-73ac-4bc3-bff0-76143807c389: ExternalFacingPort = 1, UID = 0
>      * daffd814-6eba-4d8c-8a91-bc9bbf4aa301: usb4-host-interface =
> \_SB.PCI0.GPPC.NHI0, usb4-port-number = 1

This looks correct to me.

>      * _S0W returns \P4D3 (0x04 / D3cold), _PRW returns {0x1A, 0x04},
>        _PR0/_PR3 = PWRS (dummy PW3S flag).
>    - \_SB.PCI0.GPPC.XHC3.RHUB.PRT2 (and XHC4) also has usb4-host-interface
>      pointing to NHI0 (and NHI1).
>    - \_SB.PCI0.GPPC.NHI0 (and NHI1) has NO _DSD block at all; _S0W returns
>      \G5D3 (0x04), _PRW returns {0x1A, 0x00} (comment says {0x1A, 0x04}),
>      and _PS3 calls CpmSendPmeTurnOff(0, 1, 1) + \_SB.ALIB(0x14, 1).
>    - \_GPE._L1A exists and emits Notify(..., 0x02) on GPPC, NHI0/1,
>      XHC0/3/4, GPP0/1, and SWUS. However, in Linux
>      /sys/firmware/acpi/interrupts/gpe1A shows:
>        0  EN  enabled  unmasked
>      — GPE 0x1A never fires when tb_tunnel_pci() activates 0:5 <-> 2:9
>      while 0000:00:01.1 is in D3cold.

I do remember that some AMD systems had similar issue? That the hotplug/PME
GPE did not trigger. Not sure if that was fixed on the BIOS side. Anyways
let's wait for the AMD folks to chime in.
