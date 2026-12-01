Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162826;
	b=ZKXVoJSWdcXjSNzkR1zz4c3s7wk72n+u5p3+1ZIBHczxs9qnPmqO+Yl6FxBzibo1Hx/5
	 L5ege3Ytu6h+fukZcXCFAOgCetwMz4w/2SGQjUsH0zM1WYMCmrUsUl/fWQis5h+8Ynlub
	 ZSxnoUFjdC9FaN4CxM3O7BRqfWt2NJXdoL8xDoEvPG8Pz+Md9agiXaIf64ZSRhfJkAfY5
	 4vuBMuxkUCiqfHzbcjrZEKnoQ3l3SJgzfatYOaNiY3B4RWai/B+42orhUje9F1mGRWsxG
	 Z7Y2Y5HdgIvZM0MLaiKnbyxzQ5vzPY8yKg58woboImPqpQFYACKMcEDIQ9/aL0a1bBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162826;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ngm1BdEq0t5EygND0w0OORJrk1jAm9SCtBMGYOhjpbg=;
	b=mceRGJGPq1AYWN9vXxTOEwNRUqjMk8XeT6/krulBTmsdAbOyswdMrZGHsJow2pF5JaAF
	 gPUo8PMueM4SRGiCNOi2f8iJtKgxdnj9O7eZopAF0TtRZ7faCeQQry2iqsQLrDGLYAfkP
	 D2uZxeglk1JguG53tbQTd+JJkXZN0Mtig9RqfWhSPJVWLqbM4lZyIsZB28cFgLr2jpduR
	 RwQIpJW83h9pU4i4MGR2K4I/SaNk+ZTwDPRvuNLrb6/kOa+o8srwqczuo8t5K9Tcmv1lz
	 frmt1KvD2794G5gx6YHRmAUoHwpw+H+wZvz2Qm8nt2Ztmxg86TOWlMegA9kibVJzWCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UGHX3LJd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC6B606A31A;
	Tue,  1 Dec 2026 22:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UGHX3LJd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C96881F000C1;
	Tue,  1 Dec 2026 22:07:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796162825;
	bh=Ngm1BdEq0t5EygND0w0OORJrk1jAm9SCtBMGYOhjpbg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=UGHX3LJdRH0hLes57Eiqx/qs1GSHG4TrLw72ZUb3iCb6QBVsVZqNcTgPn5VdusAcy
	 t8kUkuK4QkbiOy+srJFCH0jk87IGVipH2Cdoy83jqKjnV2YOTLlfiXqh1fcFxZOxGd
	 yzY9I7Tg+M/tzPsBqU/J9ceLMh3/ElKE8Twg4u2usXmJY+9RaWA6Ra84eeTxs2Zmfn
	 +GGJ9tqTS4RWZu0fSc+Srop+ogBcdUVOu+6+Cq4PKcdYwflsFeimKb8R1RbGHUFE5/
	 21u0LqB2fccxJiMXshmwU7PKs8bWLiySlz7Wn4RZr0O/gK+MDMgAdXZGO3F3CW/nml
	 sztRWKMvdP5gQ==
Message-ID: <187ca1c6-b85c-4c7e-8588-7031d3799193@kernel.org>
Date: Tue, 1 Dec 2026 16:07:03 -0600
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] AMD Strix Point USB4 (1022:150a): mid-s2idle pciehp hot-add
 causes D3cold->D0 failure and hard hang
Content-Language: en-US
To: Marco Sousa <marcomsousa@gmail.com>
Cc: Mika Westerberg <mika.westerberg@linux.intel.com>,
 linux-usb@vger.kernel.org, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, westeri@kernel.org, bhelgaas@google.com,
 lukas@wunner.de, rafael@kernel.org, Shyam-sundar.S-k@amd.com,
 "Kovacs, Alexander" <Alexander.Kovacs@amd.com>
References: <CAHRsBfbYF3wocif+a0FRyBBkhcL+FtKF2qm=ne0jgLCzL8cH9w@mail.gmail.com>
 <20261126064837.GK191152@black.igk.intel.com>
 <CAHRsBfYO6pLC4Lu80u+Z2arEhEmAWx21_xe7PzGq5Twh9OP8nw@mail.gmail.com>
 <20261130063324.GG953667@black.igk.intel.com>
 <d3f29e0d-7422-4ced-9f4a-6408f172e6e9@kernel.org>
 <CAHRsBfbuFpGKgvWpbZ2Mq=ZqK3uiKCuA_1-d6uRkk0F5AjLuxA@mail.gmail.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <CAHRsBfbuFpGKgvWpbZ2Mq=ZqK3uiKCuA_1-d6uRkk0F5AjLuxA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/1/26 15:52, Marco Sousa wrote:
> Hi Mario,
> 
> On Mon, Nov 30, 2026 at 05:23:14PM -0600, Mario Limonciello wrote:
>> So in talking to Shyam offline and looking at some tickets the wake
>> sequence should be coming through PCIEXP_WAKE_STS which AFAICT we are
>> not using.
>>
>> - ACPICA's fixed-event table has five entries and bit 14 is not one of
>> them, so acpi_ev_fixed_event_detect() ignores it. An SCI raised from it
>> is reported unhandled.
>> - The bit is only cleared in acpi_hw_clear_acpi_status() on S3
>> transitions. Nothing touches it in S0 or s2idle.
>> - acpi_s2idle_wake() validates wakeups with
>> acpi_any_fixed_event_status_set(), which also ignores it, so a PCIe wake
>> delivered this way during s2idle is treated as spurious.
>>
>> Can you please try this attached patch with dyndbg="file
>> drivers/pci/pci-acpi.c +p" in place?
> 
> Thank you for putting this patch together so quickly!
> 
> I applied it on top of 7.3.6-arch1 and tested a clean cold boot with the
> HP Thunderbolt Dock G4 attached, my local userspace workaround disabled,
> and pci_acpi.dyndbg=+p + thunderbolt.dyndbg=+p active (verified =p in
> /proc/dynamic_debug/control).
> 
> Two findings from the test:
> 
> 1. FADT bit 14 (ACPI_FADT_PCI_EXPRESS_WAKE) is 0 on ASUS BIOS UM5606WA.321:
>     In my acpidump FACP/FADT:
>       Flags: 0x002085BD -> PCIEXP_WAK Bits Supported (V4) : 0
>     So as-written, pci_acpi_pciexp_wake_init() would return early at
>     `if (!(acpi_gbl_FADT.flags & ACPI_FADT_PCI_EXPRESS_WAKE)) return 0;`.
> 
>     To still test whether hardware raises PCIEXP_WAKE_STS anyway, I
>     bypassed that FADT check for this test build and logged initial PM1
>     bits at init + entry into pci_acpi_pciexp_wake_work_fn():
>       [ 1.776092] PCI/ACPI: FADT flags=0x2085bd (PCI_EXPRESS_WAKE=0),
> init PCIEXP_WAKE_STS=0 DIS=0
>       [ 1.776096] PCI/ACPI: FADT PCI_EXPRESS_WAKE=0; installing handler
> anyway for test
> 
> 2. Even with the handler installed and PCIEXP_WAKE_DIS=0, PCIEXP_WAKE_STS
>     never fired on PCIe tunnel activation, and 0000:00:01.1 stayed in D3cold:
> 
>       [ 6.279613] thunderbolt 0000:c6:00.5: created link from 0000:00:01.1
>       [ 6.289707] thunderbolt 0000:c6:00.5: 0: resetting
>       [ 6.289763] pcieport 0000:00:01.1: pciehp: Slot(0): Link Down
>       [ 6.289847] pcieport 0000:00:01.1: pciehp: Slot(0): Card not present
>       [ 6.321349] pcieport 0000:00:01.1: power state changed by ACPI to D3cold
>       ...
>       [ 9.615016] xhci_hcd 0000:c6:00.3: power state changed by ACPI to D0
>       [ 9.617022] xhci_hcd 0000:c6:00.4: power state changed by ACPI to D0
>       [ 9.617168] pcieport 0000:00:01.1: power state changed by ACPI to D0
>       [ 9.618007] pcieport 0000:00:01.2: power state changed by ACPI to D0
>       [ 9.643022] xhci_hcd 0000:c6:00.4: power state changed by ACPI to D3cold
>       [ 9.768020] pcieport 0000:00:01.2: power state changed by ACPI to D3cold
>       [ 9.769013] pcieport 0000:00:01.1: power state changed by ACPI to D3cold
>       ...
>       [10.688216] thunderbolt 0000:c6:00.5: 0:5 <-> 2:9 (PCI): activating
>       [10.689508] thunderbolt 0000:c6:00.5: PCIe Down path activation complete
>       [10.690798] thunderbolt 0000:c6:00.5: PCIe Up path activation complete
> 
>     Notably:
>     - At 9.615 s, GPE 0x1A (\_GPE._L1A) DID fire once (gpe1A counter = 1)
>       when the dock's USB2 hub woke xhci_hcd 0000:c6:00.3 (XHC3), briefly
>       waking 0000:00:01.1 to D0 (9.617 s) and back to D3cold (9.769 s) —
>       about 1 second BEFORE tb_tunnel_pci() activated 0:5 <-> 2:9 (PCI).
>     - At 10.688-10.690 s when 0:5 <-> 2:9 (PCI) activated:
>       * Zero calls to pci_acpi_pciexp_wake_work_fn() / no PCIEXP_WAKE_STS SCI.
>       * gpe1A stayed at 1 (did not fire again).
>       * IRQ 33 (0000:00:01.1 PCIe PME, pciehp) stayed at 1 (from 6.289 s).
>       * /sys/bus/pci/devices/0000:00:01.1/power_state remained D3cold,
>         0000:01:00.0 did not enumerate, and igc (enp96s0) remained absent.
>     - Counters after boot:
>         sci: 62, sci_not: 4, gpe1A: 1 (EN enabled unmasked), gpe10: 61
> 
> I attached the full sanitized boot log to Bug 222327 as well.
> 
> I have the test kernel build tree ready here, so I can quickly rebuild
> and test any follow-up debug print (e.g. polling PM1_STS / 0000:00:01.1
> PMCSR/PME or GPE/FCH registers) or v2 patch!
> 
> Thanks,
> Marco

Well it's too bad that your BIOS doesn't set bit 14.

I checked on multiple of my systems (Zen 4 through Zen 6).  I just 
checked a handful of mine.  Zen 4 and Zen 6 both had it.  The Zen 5 one 
didn't.

So it's not surprising the handler did nothing for you.  I'll ask one of 
my colleagues to check a system on his side that does have this to see 
if it works for them and triggers as expected.

