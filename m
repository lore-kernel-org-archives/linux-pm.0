Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473639;
	b=jjCugJFi1ZxH00Aso67LrjRl3vKeLlS0EtTDtVUdBz6cLBWYGhd+DPAMBa0Mfg10yg9d
	 rCkGGUJHsmz79mBuxjKg8VLRpn1Gd/hQr4tmTJPIIMwqLEeEA3gckCvb5vT7xlJSg8q5r
	 mx2fFZz/rIPu8nQLfHb9qFWf368aHFoJ9Ejc3uA15Y6GhHh1blvPsd38cdDygjLh6bOvY
	 nC0pXCI975G/DoVh2BBJKFmNHeI2UlkVXK9F93Xhm9uifBI0/Tso95kDsLKBfPxwEWw+m
	 +0udMBlLrglG0F6GnqQ+sUyz80DzAXbjd1FSIrJo7y3lGoiUglZbAeodw4ecs1mm8Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473639;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=4DTYzC6f7bD06VTsUVkKGgkQI4rDDsc3QBWVGNMTUjY=;
	b=X6spm2/o571gw36wjAQ+Orkb3QwOwJVNd8YhtXO8e/ut8uYmsS59WCW0a40/JnNR1TaO
	 gEr8DW6PaxWrPAbNbNHU+dfBwL7hVE2O92a43ZA4hq3lF7MSKLhoqRjy3chitEUhCYdwJ
	 KeacNdZuhA9JgEORBRemWEMERt6ixH7p3FIsIJC6mqcKId71wryrGk0ceH4JAlBXm0F68
	 pjvB3TeA1eCtNT0epndOro2D1FRsQSVqV86HGg+PUlCTC6MCnkwWDMsW/4T6EB6Uzd6ao
	 vmjg2CvbsjZzPSnlz43dKhihW7fB/3M6xj5C97a3zSTeO9oB/Mi0kTC8hqA09fTptPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V1ngG5qe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E1B606A31F;
	Mon, 28 Dec 2026 16:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V1ngG5qe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A5851F000D9;
	Mon, 28 Dec 2026 16:00:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798473639;
	bh=4DTYzC6f7bD06VTsUVkKGgkQI4rDDsc3QBWVGNMTUjY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=V1ngG5qewJFWFVya5ptZhqwi6WoG9c4M6zyN2+LKuJtBJpsjZIiHzMINJsD9+llBE
	 kgHi6IT6TNOMm6WA+0cYsTuYxFZ3QynxTf1b3vvXrl+ZHkdk8EK4hG+SNBn9Ge9Wmt
	 KbBYGbu50Vwwifh4P+eX4YuvMR75AfhXWt3KFCvMiW2xoa/XUFpfj8aDt6CkpEheFm
	 otoX+m7KF0WN+aIo1WqMIHLWPoLRzo6TnGqEMw8B+DxQvULQnVf9PNeE5EvYqYx0Dk
	 TVRAN/RpsdFEyNATJsuDJSABCmQyvZxbZrn9xtLqd6CMWsDl+Q3DZ+FkTRmy1FRjuB
	 n1b6R8+n6Srfw==
Message-ID: <c90761a8-cdf4-468f-9bef-c3a0e5716df5@kernel.org>
Date: Mon, 28 Dec 2026 10:00:37 -0600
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
To: Joe Curzone <jcurzone@gmail.com>, 'Marco Sousa' <marcomsousa@gmail.com>
Cc: Alexander.Kovacs@amd.com, lukas@wunner.de, westeri@kernel.org,
 mika.westerberg@linux.intel.com, bhelgaas@google.com, rafael@kernel.org,
 Shyam-sundar.S-k@amd.com, linux-usb@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-pm@vger.kernel.org
References: <!&!AAAAAAAAAAAuAAAAAAAAAId96PUQs1hJnXF6ORZSDyIBAMO2jhD3dRHOtM0AqgC7tuYAAAAAAA4AABAAAACGgAs7uHMuQoPHVVNZl55KAQAAAAA=@gmail.com>
 <CAHRsBfaCZtrPNnDrofBX2gHLiY0q2_f++_cwji5ZCTCja-7Y3w@mail.gmail.com>
 <!&!AAAAAAAAAAAuAAAAAAAAAId96PUQs1hJnXF6ORZSDyIBAMO2jhD3dRHOtM0AqgC7tuYAAAAAAA4AABAAAABlhsIB2+iFT6fIP+LruJG+AQAAAAA=@gmail.com>
Content-Language: en-US
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <!&!AAAAAAAAAAAuAAAAAAAAAId96PUQs1hJnXF6ORZSDyIBAMO2jhD3dRHOtM0AqgC7tuYAAAAAAA4AABAAAABlhsIB2+iFT6fIP+LruJG+AQAAAAA=@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Did you guys see my proposed patch for PME handling changes?  It quirks 
the root ports for tunneling in AMD systems to not do PME when in D3, 
but instead has the ACPI path.

I would like to know if that helps your issue.

You can find the series here:

https://lore.kernel.org/linux-pci/20261223-amd-usb4-rp-no-msi-v1-0-edf94f443358@kernel.org/

On 12/24/26 3:24 AM, Joe Curzone wrote:
> Thanks for the suggested checks. With D3cold disabled on Strix Halo,
> GPE 0x1A and the root port's wake count each increased by one. The
> port stayed in D3hot with no PCI child for 60 s after I first saw
> the router authorized. The shared PME/pciehp IRQ count did not move.
> 
> ASUS ProArt PX13, Ryzen AI Max+ 395, BIOS HN7306EAC.314
> Debian 13.8, kernel 7.3.4+deb13-amd64, system fully awake throughout
> 0000:00:01.1 [1022:150a] rev 02, standalone WAVLINK 10 GbE adapter
> This run covered one port. I did not apply the proposed patches.
> 
> FADT bit 14 (PCI_EXP_WAK) is 0 (checksum verified).
> /proc/acpi/wakeup showed
>    GPP0  S4  *enabled  pci:0000:00:01.1
>    NHI0  S0  *enabled  pci:0000:c6:00.5
> 
> A static check of SSDT20 (checksum verified) shows GPP0._PRW
> ending in Return (Package () { 0x1A, 0x04 }), consistent with
> GPE 0x1A and S4. I did not invoke the method.
> 
> I set d3cold_allowed=0 with power/control=auto and unplugged the
> adapter. The baseline was 35 s after removal. Time zero is when I
> first observed the same router authorized after reconnecting.
> 
>    Sample          State   wakeup_active_count  IRQ 31  gpe1A  gpe0A
>    Detached        D3hot            7              3       7   6623
>     +0.001 s       D3hot            8              3       8   6629
>    +10.047 s       D3hot            8              3       8   6633
>    +30.028 s       D3hot            8              3       8   6633
>    +60.085 s       D3hot            8              3       8   6633
> 
> All samples showed runtime suspended. GPE 0x1A was enabled and
> unmasked. The last detached counter sample at -30.783 s matched the
> baseline. I cannot tell which device triggered 0x1A or whether PME
> polling was active.
> 
> My D3cold wake helper skipped its config read at +15.303 s. I took
> the requested 10 s sample and waited until 60 s before reading
> config space to allow for a late resume. At +60.106 to +60.115 s
> I ran
> 
>    lspci -A linux-sysfs -D -vvnn -s 0000:00:01.1
> 
>    Power Management version 3
>    Flags: PMEClk- DSI- D1- D2- AuxCurrent=0mA PME(D0+,D1-,D2-,D3hot+,D3cold+)
>    Status: D3 NoSoftRst- PME-Enable+ DSel=0 DScale=0 PME+
>    RootCap: CRSVisible+
>    RootCtl: ErrCorrectable- ErrNon-Fatal- ErrFatal- PMEIntEna+ CRSVisible+
>    RootSta: PME ReqID 0009, PMEStatus+ PMEPending-
>    MSI: Enable+ Count=1/1 Maskable- 64bit+
>    Address: 00000000fee00000 Data: 0000
> 
> At +65.174 s the port was still suspended in D3hot with no child.
> The d3cold_allowed=1 write ran from +65.174513 to +65.618577 s.
> The first sample after the write showed D0/active with no child.
> At +65.821 s both the PCI bridge and the Marvell NIC [1d6a:04c0]
> were present. Wired connectivity recovered. IRQ 31 stayed at 3.
> 
> I am excluding recovery after the write from the native hotplug
> result because d3cold_allowed_store() calls pm_runtime_resume().
> In my earlier D3cold test, enumeration followed a four-byte config
> read. Here the port remained in D3hot for 5 s after lspci.
> 
> --
> JC
> 
> -----Original Message-----
> From: Marco Sousa <marcomsousa@gmail.com>
> Sent: December 22, 2026 6:32 AM
> To: jcurzone@gmail.com
> Cc: superm1@kernel.org; Alexander.Kovacs@amd.com; lukas@wunner.de; westeri@kernel.org; mika.westerberg@linux.intel.com; bhelgaas@google.com; rafael@kernel.org; Shyam-sundar.S-k@amd.com; linux-usb@vger.kernel.org; linux-pci@vger.kernel.org; linux-pm@vger.kernel.org
> Subject: Re: [BUG] AMD Strix Point USB4 (1022:150a): mid-s2idle pciehp hot-add causes D3cold->D0 failure and hard hang
> 
> Hi Joe,
> 
> On Fri, Dec 18, 2026 at 02:13:55AM -0500, Joe Curzone wrote:
>> I can reproduce a similar USB4 hotplug failure on Strix Halo with a
>> standalone Ethernet adapter. The laptop remained awake throughout. I
>> have not tested the s2idle hang.
>>
>> Hardware and software
>>
>> ASUS ProArt PX13, Ryzen AI Max+ 395
>> BIOS HN7306EAC.314
>> Debian 13.8, kernel 7.3.4+deb13-amd64
>> AMD USB4 PCIe root port 0000:00:01.1 [1022:150a] rev 02 Wavlink USB4
>> 10G Ethernet Adapter (0x25f, 0x342) Marvell 0000:03:00.0 [1d6a:04c0],
>> atlantic
> ...
>> Could you please include Strix Halo in the investigation and consider
>> the awake hotplug failure independently of the suspend issue?
>>
>> Is there a proposed patch to test or a specific diagnostic trace that
>> would help establish where the wake is lost?
>>
>> Please keep me on Cc, as I am not subscribed to the lists.
> 
> Thank you for this very clean reproduction on Strix Halo. This is a great data point: it confirms that the stuck-in-D3cold root port issue affects both Strix Point and Strix Halo ([1022:150a]), with standalone
> USB4 PCIe endpoints (not just Thunderbolt docks), and breaks normal awake hotplug independently of s2idle (the mid-s2idle pciehp hard hang I hit is a downstream consequence of the same missed wake).
> 
> Quick recap of where the investigation stands (also tracked at
> https://bugzilla.kernel.org/show_bug.cgi?id=222327):
> 
> - On my Strix Point system (ASUS UM5606WA, BIOS 321), FADT bit 14
>    (PCIEXP_WAK) is 0 (Mario confirmed his Zen 5 machine also omits it),
>    and testing Mario's PCIEXP_WAKE_STS patch (even with the FADT bit-14
>    gate bypassed) showed PM1_STS[PCIEXP_WAKE_STS] never fired.
> - In a D3hot vs D3cold test (setting d3cold_allowed=0 on 0000:00:01.1),
>    the port DID wake automatically after USB4 PCIe tunnel activation and
>    enumerated the downstream devices, BUT:
>    - Its native PCIe PME MSI IRQ count stayed 0,
>    - ACPI GPE 0x1A stayed 0,
>    - wakeup_active_count incremented (woken only by Linux's 1000 ms
>      pci_pme_list_scan() software poller reading PMCSR.PME_Status),
>    - lspci -vvnn -s 00:01.1 immediately afterward showed:
>        RootCtl: ... PMEIntEna+ ...
>        RootSta: PME ReqID 0009, PMEStatus+ PMEPending+
>    So hardware IS asserting PME internally on 0000:00:01.1, but no wake
>    interrupt (MSI, GPE 0x1A, or PCIEXP_WAKE_STS) ever fires while the
>    root port is in D3; in default D3cold, pci_pme_list_scan() skips
>    PCI_D3cold, leaving it stuck forever until something touches config
>    space (like your 4-byte config read or lspci).
> 
> In the meantime, as a temporary workaround for unattended systems, a small udev rule triggered on SUBSYSTEM=="thunderbolt", ACTION=="add|change" that wakes 0000:00:01.1 (e.g. toggling power/control on->auto or reading config once the USB4 router is
> authorized) reliably brings up the PCIe endpoint on hotplug and also avoids the s2idle hang.
> 
> Two quick diagnostics on your Strix Halo (BIOS HN7306EAC.314) would be very helpful to confirm it behaves identically to Strix Point:
> 
> 1. Check whether FADT PCIEXP_WAK (bit 14) is also 0 on Strix Halo, and
>     which GPE/wakeup entry GPP0 uses:
> 
>       sudo cp /sys/firmware/acpi/tables/FACP /tmp/facp.dat
>       iasl -d /tmp/facp.dat
>       grep -iE 'Flags|PCIEXP' /tmp/facp.dsl
>       grep -E 'Device|GPP0|NHI0' /proc/acpi/wakeup
> 
> 2. Run the same D3hot hotplug check (no reboot needed; avoid running
>     lspci until the final step):
> 
>       echo 0 | sudo tee /sys/bus/pci/devices/0000:00:01.1/d3cold_allowed
>       # Unplug the USB4 Ethernet adapter, wait ~30-40 s, then capture:
>       cat /sys/bus/pci/devices/0000:00:01.1/power_state   # expect D3hot
>       cat /sys/bus/pci/devices/0000:00:01.1/power/wakeup_active_count
>       grep '0000:00:01.1' /proc/interrupts
>       grep -v '^ *0 ' /sys/firmware/acpi/interrupts/gpe*
>       cat /sys/firmware/acpi/interrupts/gpe1A
>       # Replug the adapter, wait ~10 s, re-read the 5 lines above, THEN:
>       LC_ALL=C sudo lspci -vvnn -s 00:01.1 | grep -A3 -E 'Power
> Management|RootCtl|MSI:'
>       # Restore default:
>       echo 1 | sudo tee /sys/bus/pci/devices/0000:00:01.1/d3cold_allowed
> 
>     (Note: if gpe1A already fired earlier in the boot for an unrelated
>     device like XHC3, pci_acpi_wake_dev() may have already cleared
>     0000:00:01.1->pme_poll = false, so reporting the gpe1A count before
>     and after is very useful.)
> 
> Mario, Alexander, Lukas, Mika: gentle ping now that we have an independent confirmation on Strix Halo (1022:150a rev 02) breaking awake USB4 hotplug as well. Any update from AMD's side on 1022:150a D3 PME wake routing (or Alexander's test)? If there is a v2 patch or a PCI quirk to test (e.g., preventing D3/D3cold on 1022:150a when FADT PCIEXP_WAK is clear, plus guarding pciehp_runtime_resume() during pci_pm_suspend()), both Strix Point and Strix Halo hardware are ready to test it.
> 
> Thanks,
> Marco

