Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838297;
	b=IW+eNx1llXAKQD2/VCzCKJnZP3zXaWJULIFk/xpjCrw9UNnqJKy3gxBAl1j4+SSVW4To
	 HGh8R54jIxEieT/0N8OW3J04plkxcHwJeA9iNdpOGXo4Hi18PRH4PDJW65gfYFmq+KsjW
	 KT7odEy2cnYNGa2zJ0MQRB9s+P20EHy0PKMci//9hoC6vvlsudsoiq6b9j51naNpF03BY
	 Y7DpKuPGpnQFyQ/EG+aargumACnAX8bSqf+RdNhTNJUcb8d2d/DA7VaNKg7jOMUlCoEHW
	 JaSpMPaWUYhOaJHXc2tHOG3+g5bIZpJMD3WczuaZAvjZJTzyUxKtkBW3PUS4xLd3qyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838297;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hqCp//gyy0ObGYs8IaVjQx7vivqE+3EoUbRy2/tIL9o=;
	b=enHTcSSRsfkHO9PuQ/axOIAYByz4M7uBc8Ns/Yjl0shJ4hDTM2X+HKo/ZWZVTQ9dT72R
	 3IAIbcBChO+bLdt2evp8gzg0imdeJWKtlZ9pYgGc005UQzq1QC+0KshiW16cndCM1P1dn
	 EMFKm9Edp8ZHU7NGCdP1GxOrNkebwmnswfPYBFJgMpguSq2wE5zE4/ItaQ7fJ9p6P8Zw3
	 R1bO0J6Xk1Yg1pxJaSIwpKzy/mlXzxHUSZKq3uuTYJUsd1QmeCw9a3P7XFe73o6RGTqgY
	 hmIOMhVytXMjAUBT1vdlbCCpBRFXdwklG2zkb9XJDCRXkbDswAf2hYhUXe1IisH8OPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7XSccRg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37A5606A31A;
	Mon, 21 Dec 2026 07:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7XSccRg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C83A1F000D9;
	Mon, 21 Dec 2026 07:31:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838297;
	bh=hqCp//gyy0ObGYs8IaVjQx7vivqE+3EoUbRy2/tIL9o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J7XSccRgU0p8N3b0EJIBUp4BZmA/c4hjy+qHDdrf0BRlvCBMi0kGmcWvORCGZdUaQ
	 8kamw5u+J1YKttmQsIoHJamvRx3Oo3v0o8lOcoOZ1tvgiSXv5hgPZnkj1kcUPijYgw
	 Usr0yuqUsT7tOv+WivApnDFds3X6o1IJSUlgRdio6ynQTBxAQhlGtirzp0fl6EUyCt
	 76CvbB+8Bm2QjhlmQ3eW6ETPGH0gOCNr8+JM6vb1oGIIbgco+PJ350XZGFh7UEci0F
	 90CpAYY87iO82onzsD/ZhApn5lvzRvx95w9m9QR5MJ7AZfuUhcWc2Vmv/IqPAkudYt
	 WtyidD+Ur1EUQ==
Date: Mon, 21 Dec 2026 09:31:31 +0200
From: "westeri@kernel.org" <westeri@kernel.org>
To: Rifraf <rifraf@pm.me>
Cc: "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>,
	"linux-pm@vger.kernel.org" <linux-pm@vger.kernel.org>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"rafael@kernel.org" <rafael@kernel.org>,
	"bhelgaas@google.com" <bhelgaas@google.com>,
	"superm1@kernel.org" <superm1@kernel.org>,
	"lukas@wunner.de" <lukas@wunner.de>,
	"benh@debian.org" <benh@debian.org>,
	"alison@she-devel.com" <alison@she-devel.com>,
	"b@bfa.lk" <b@bfa.lk>, Yd Tseng <Yd_Tseng@asmedia.com.tw>
Subject: Re: ASM4242 USB4 switch unpowered after s2idle resume (AMD Fire
 Range; also System76/ASRock)
Message-ID: <20261221073131.GC8451@qnap.lan>
References: <v6EqXHTps_5uK5KdXExYffFXnLgRfyHEYGz9yuyWzYyKGIhsQ0_RFZVD-moHfuv7tZGyvdFwDYqs1qhSzAtbvxDqsTLx9SJLh3H3KSwz2JE=@pm.me>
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
In-Reply-To: <v6EqXHTps_5uK5KdXExYffFXnLgRfyHEYGz9yuyWzYyKGIhsQ0_RFZVD-moHfuv7tZGyvdFwDYqs1qhSzAtbvxDqsTLx9SJLh3H3KSwz2JE=@pm.me>

Hi,

That's a lot of text and honestly I did not even try to read it all ;-)
This looks like something directly from LLM. I suggest in future to trim
it down "slightly".

On Mon, Dec 21, 2026 at 12:33:14AM +0000, Rifraf wrote:
> [Resend with correct headers.  My previous attempt went out with the Cc list
> pasted into the Subject field and with no Cc, so most of you did not receive
> it; it is archived under that mangled subject here:
> 
> https://lore.kernel.org/linux-pci/8olbLgvDZvoYQa-7CIz4bp6BvuO9DbIzT4Wqoljx1hB6Vd7XaDw-GREier_L02Bq1ivjWfCjy9VlsGHZJesTnB8a3Gq7e7ETUwDpcv8BHbA=@pm.me/
> 
> Some of you also received an earlier copy of this from bullfrog650@pm.me,
> which went out as HTML and so never reached the lists - same reporter, same
> report.  Same content below.  Apologies for the noise.
> 
> I have also added Mika, linux-usb and Lukas this time, because ASM4242
> resume problems are being discussed on linux-usb this month.  I believe
> this is a different failure from those threads; see "RELATED BUT
> DIFFERENT" near the end.  The data below is from August; see the note on
> current versions in that section.]
> 
> Hi,
> 
> After any s2idle (S0i3) suspend/resume cycle on this machine, the entire
> ASMedia ASM4242 PCIe switch subtree is gone from the bus and does not come
> back. All USB-C / USB4 ports are dead until a full reboot. remove + rescan,
> link retrain, and a secondary bus reset all fail to recover it.
> 
> The kernel-visible symptom is
> 
>   Unable to change power state from D3cold to D0, device inaccessible

What typically causes this is on recent Intel is that the root port is
configured as "hotplug capable" but the BIOS actually does not support
that (you need bunch of ACPI thing in place for this to work and the
PCIe link to come up properly). Therfore Intel discrete cards checklist
says hotplug must be disabled from the root port.

For the ASMedia case, it may be similar issue. I'm adding YD here too
since I don't have any experience with that hardware/firmware.

> but the evidence below argues that is a consequence, not the cause: by the
> time the kernel looks, the switch is already electrically absent, and the
> root port reports its slot as empty.
> 
> This is not an isolated machine, and it is probably not an ASUS defect.
> Debian bug #1102175 (bug title is "Repeated lockups in AMDGPU DRM driver";
> the relevant material is Ben Hutchings' consolidated post of 2025-07-10,
> subject "Failure to resume ASMedia ASM4242 on AMD systems") records the same
> ASM4242 switch, same PCI ID 1b21:2421, and the same "Unable to change power
> state from D3cold to D0, device inaccessible" on two further systems, both
> on 6.12.21:
> 
>   - System76 Thelio Mira        (Debian 6.12.21-amd64)
>   - ASRock X870E Taichi Lite    (Gentoo 6.12.21-gentoo-dist)
> 
> Those are desktop boards from two other vendors, and there the trigger is
> runtime suspend with a ~22 s watchdog soft lockup stuck in pci_mmcfg_read(),
> rather than s2idle. So the symptom presentation differs, but the failing
> part, the PCI ID and the power-state error are identical. Three independent
> vendors' boards failing the same way makes a board-specific ASUS BIOS defect
> the less likely explanation and points at the ASMedia part itself or the
> generic AMD PCIe/ACPI power-resource path.
> 
> That Debian bug was forwarded to this list on 2025-07-10:
> 
>   https://lore.kernel.org/linux-pci/00571ac825960730bbc1c2fe28d6d2dca251d322.camel@debian.org/T/
> 
> That thread received no replies. I do not raise that as a complaint - it was
> a report without a reproducer, on hardware few people have. What I am adding
> is the reproducer: a machine that fails 100% of the time, a scripted harness,
> and the experiments below. I am happy to move this into that thread as a
> follow-up instead if that is preferred.
> 
> One difference worth noting, since it may explain why this went unnoticed.
> On those two systems the CPU spins in pci_mmcfg_read() reached from
> pci_restore_ltr_state() <- pci_restore_state() <- pci_pm_runtime_resume() -
> the runtime-PM path walking extended capabilities on a device that is already
> inaccessible - and the visible symptom is a watchdog soft lockup. This
> machine never soft-locks: the equivalent config reads return ffffffff
> promptly and the failure is silent, so the only symptom a user sees is that
> USB-C stopped working. Same part stuck in D3cold, different containing path -
> s2idle here, runtime PM there.
> 
> Hutchings' conclusion there is worth repeating, because it describes this
> machine exactly: "On both systems the device stuck in D3cold is the upstream
> port of an ASMedia ASM4242 (PCI ID 1b21:2421) and the root complex is an AMD
> Raphael/Granite Ridge." Root port 00:02.1 here is an AMD Raphael/Granite
> Ridge GPP Bridge [1022:14db], so this is a third system matching both halves
> of that pairing.
> 
> This report adds five controlled experiments, all negative, which between
> them eliminate the kernel-side explanations - and one positive finding from
> reading the shipped AML: the ACPI power resources this subtree advertises
> via _PR0/_PR3 contain no hardware access at all. _STA returns a software
> flag, and _ON/_OFF only flip that flag and call debug-print helpers. That
> explains why every OS-side lever failed, and it rules out the "kernel forgot
> to re-run _ON" theory as a fix path. Details and the AML are below.
> 
> One further data point, detailed under "Disclosed limitations" below: this
> machine normally boots with pcie_aspm=off (an unrelated May-2026
> workaround). Removing it as a control did not produce a different resume
> result - it produced no resume at all: the first s2idle attempt hard-hung
> the kernel at suspend entry, SysRq dead, hard power-off required.
> 
> I first described that control as "ASPM off vs ASPM on". That description
> was wrong, and I am correcting it here rather than leaving it to be found in
> review. pcie_aspm=off does not clear ASPM. The parameter is handled by the
> __setup handler pcie_aspm_disable() in drivers/pci/pcie/aspm.c, which for
> "off" sets aspm_policy = POLICY_DEFAULT, aspm_disabled = true and
> aspm_support_enabled = false; the last of those makes the kernel decline the
> PCIe _OSC handshake altogether. The design intent is stated in the comment on
> the neighbouring pcie_no_aspm(): disabling ASPM "is intended to prevent the
> kernel from modifying existing hardware state, not to clear existing state".
> ASPM L1 was therefore active on the ASM4242 chain in both arms of that
> control; what differed was PCIe capability ownership - firmware-owned with
> the parameter, OS-owned without it. The corrected axis, and what it does and
> does not license me to claim, is in limitation 1.
> 
> 
> HARDWARE / SOFTWARE
> ===================
> 
>   System        ASUSTeK ROG Strix G16 G614FR_G614FR  (board G614FR)
>   BIOS          G614FR.316, release date 2026-05-14   (latest then; see end)
>   CPU           AMD Ryzen 9 9955HX3D 16-Core
>   Sleep         /sys/power/mem_sleep = [s2idle]  (no S3/deep on this platform)
>   Kernels       7.2.0-1-mainline (vanilla, built from the v7.2 tag),
>                 7.2.0-1-cachyos,
>                 6.18.42-1-cachyos-lts        (all three fail identically)
> 
> The affected subtree:
> 
>   00:02.1  AMD Raphael/Granite Ridge GPP Bridge  [1022:14db]  (a)
>    05:00.0 ASM4242 PCIe Switch Upstream Port     [1b21:2421]
>     06:00.0 ASM4242 PCIe Switch Downstream Port  [1b21:2423]
>     06:01.0 ASM4242 PCIe Switch Downstream Port  [1b21:2423]
>     06:02.0 ASM4242 PCIe Switch Downstream Port  [1b21:2423]
>     06:03.0 ASM4242 PCIe Switch Downstream Port  [1b21:2423]
>      67:00.0 ASM4242 USB 3.2 xHCI Controller     [1b21:2426]  (b)
>      68:00.0 ASM4242 USB4 / TB3 Host Router      [1b21:2425]  (c)
> 
>   (a) root port; this is the one device that SURVIVES, staying in D0
>   (b) owns usb1 + usb2, i.e. the physical USB-C ports
>   (c) owns thunderbolt domain0
> 
> Every other USB controller on the machine (6a:00.3, 6a:00.4, 6b:00.0 -
> keyboard, Bluetooth, webcam, USB-A storage) resumes normally; usb1/usb2
> belong to the ASM4242's 67:00.0, while usb3-usb7 belong to those AMD
> controllers.
> 
> Two storage controls that tighten the scope:
> 
>   - the root NVMe is on root port 00:01.2 (a different GPP bridge entirely)
>     - unaffected;
>   - a second NVMe carrying /home sits on 00:02.2 - the adjacent sibling root
>     port of the failing 00:02.1, in the same GPP complex - and it is also
>     unaffected.
> 
> That second one matters: the failure is not "AMD GPP root ports break across
> s2idle", and it is not the root-port driver. It is specific to the 00:02.1
> -> ASM4242 branch.
> 
> Ten ACPI device objects in this subtree carry both _PR0 and _PR3; eight of
> them correspond to enumerated PCI functions. Read that as a declaration, not
> a capability: as shown in the ACPI section below, these power resources are
> inert - their _ON/_OFF/_STA only maintain a software flag and emit debug
> prints, so nothing here can cut or restore a rail. The map is still worth
> stating because it is what the kernel's PM core sees and acts on:
> 
>   ACPI object                      LNXPOWER  PCI function
>   \_SB_.PCI0.GPP7                  :06       0000:00:02.1  root port
>   \_SB_.PCI0.GPP7.U4UP             :07       0000:05:00.0  switch upstream
>   \_SB_.PCI0.GPP7.U4UP.U4P0        :08       0000:06:00.0  switch downstream
>   \_SB_.PCI0.GPP7.U4UP.U4P0.UP0D   :09       (none enumerated)
>   \_SB_.PCI0.GPP7.U4UP.U4P1        :0a       0000:06:01.0  switch downstream
>   \_SB_.PCI0.GPP7.U4UP.U4P1.UP1D   :0b       (none enumerated)
>   \_SB_.PCI0.GPP7.U4UP.U4P2        :0c       0000:06:02.0  switch downstream
>   \_SB_.PCI0.GPP7.U4UP.U4P2.UXHC   :0d       0000:67:00.0  xHCI
>   \_SB_.PCI0.GPP7.U4UP.U4P3        :0e       0000:06:03.0  switch downstream
>   \_SB_.PCI0.GPP7.U4UP.U4P3.UHI0   :0f       0000:68:00.0  USB4 router
> 
> UP0D and UP1D sit under downstream ports 0 and 1, which have nothing
> attached, so neither has a PCI function of its own. Read from
> /sys/bus/acpi/devices/LNXPOWER:*/path on the running system.
> 
> 
> SYMPTOM / EVIDENCE SIGNATURE
> ============================
> 
> Post-resume, config space for the whole subtree reads ffffffff:
> 
>   0000:00:02.1 state=D0      cfg=14db1022   <- root port fine
>   0000:05:00.0 state=D3cold  cfg=ffffffff
>   0000:67:00.0 state=D3cold  cfg=ffffffff
>   0000:68:00.0 state=D3cold  cfg=ffffffff
> 
> dmesg, quoted verbatim from the 6.18.42-LTS run (experiment 1), in the order
> printed:
> 
>   thunderbolt 0000:68:00.0: Unable to change power state from D3hot to D0, device inaccessible
>   pcieport    0000:06:02.0: Unable to change power state from D3cold to D0, device inaccessible
>   xhci_hcd    0000:67:00.0: Unable to change power state from D3cold to D0, device inaccessible
>   pcieport    0000:05:00.0: Unable to change power state from D3cold to D0, device inaccessible
>   pcieport    0000:06:03.0: Unable to change power state from D3cold to D0, device inaccessible
>   xhci_hcd    0000:67:00.0: Unable to change power state from D3cold to D0, device inaccessible
>   xhci_hcd    0000:67:00.0: Controller not ready at resume -19
>   xhci_hcd    0000:67:00.0: PCI post-resume error -19!
>   xhci_hcd    0000:67:00.0: HC died; cleaning up
>   xhci_hcd    0000:67:00.0: PM: dpm_run_callback(): pci_pm_resume returns -19
>   xhci_hcd    0000:67:00.0: PM: failed to resume async: error -19
>   pcieport    0000:06:00.0: Unable to change power state from D3cold to D0, device inaccessible
>   pcieport    0000:06:01.0: Unable to change power state from D3cold to D0, device inaccessible
> 
> Two details so you are not misled by them:
> 
>   - 68:00.0 says D3hot, not D3cold, in every run where the thunderbolt driver
>     is loaded - that device natively has d3cold_allowed=0, so the kernel never
>     records D3cold for it. With the driver unloaded (experiment 5) the same
>     line becomes "pci 0000:68:00.0: Unable to change power state from unknown
>     to D0".
> 
>   - On the 7.2.0 kernel the last-but-two line reads
>     "pci_pm_resume.llvm.17501866033367866400 returns -19". That suffix is an
>     artifact of CachyOS building with clang/LTO, not a different code path;
>     the LTS build is GCC and prints the clean symbol shown above.
> 
> Plus, when the thunderbolt driver is loaded, 9 WARNs reached via
> tb_resume_noirq, from drivers/thunderbolt/ctl.c - the one I captured verbatim
> is at ctl.c:1131 in tb_cfg_read() on 6.18.42, and line numbers there vary by
> version - setting taint bit 9 (W), i.e. tainted goes 12288 -> 12800. See
> experiment 5: with the driver unloaded the count is 0 and taint stays 12288,
> so these are symptom only.
> 
> suspend_stats: success:1 fail:0, last_failed_dev:0000:67:00.0,
> last_failed_step:resume - identical in all four completed runs. The suspend
> itself is genuine: last_hw_sleep read 11495788 / 19500641 / 12466797 /
> 21666626 us across experiments 1/2/3/5 (11.50 / 19.50 / 12.47 / 21.67 s), so
> the SoC really entered a hardware sleep state rather than idling in S0.
> 
> 
> GROUND TRUTH: THE PCIe LINK IS DOWN AND THE SLOT READS EMPTY
> ============================================================
> 
> Read from the surviving side (root port 00:02.1, which stays in D0):
> 
>                                              healthy,
>                                              pre-suspend   after resume
>   LnkSta  (setpci -s 00:02.1 CAP_EXP+12.w)   0x3044        0x1101
>   Data Link Layer Active                     1             0
>   SltSta  (CAP_EXP+1a.w), Presence Detect    0x0040        0x0000
>                                              (bit 6 set)
>   setpci -s 05:00.0 DEVICE_ID                2421          ffff
> 
> The root port is healthy, in D0, driving its link, and sees no device
> present.
> 
> 
> WHAT WAS RULED OUT - FIVE CONTROLLED EXPERIMENTS, ALL NEGATIVE
> ==============================================================
> 
> Each was run with a verified precondition (kernel cmdline checked on
> /proc/cmdline, not merely staged; fresh boot with suspend_stats at 0/0; RTC
> wake alarm confirmed armed and in the future before suspending).
> 
> 1. Not a kernel regression, and not a distro patch.
> --------------------------------------------------
> 
> 6.18.42 LTS fails identically to 7.2.0 - same ffffffff, same 9 WARNs, same
> last_failed_dev - and so does vanilla v7.2 built from the mainline tag
> (7.2.0-1-mainline, 2026-08-21; see limitation 2 for the log excerpt). Three
> kernels, two toolchains, patched and unpatched, one signature. There is no
> bisectable window, and the 6.12.21 reports in Debian #1102175 put the same
> failure on the same part well over a year earlier. CachyOS, vanilla
> mainline, Debian and Gentoo all reproduce it.
> 
> Not the 6.7 USB4 wakeup quirk. For the avoidance of the obvious first
> question: commit 7d08f21f8c63 ("x86/PCI: Avoid PME from D3hot/D3cold for AMD
> Rembrandt and Phoenix USB4", Linux 6.7) removes D3hot and D3cold from the
> PME_Support mask of Root Ports above USB4 controllers when amd-pmc will be
> involved in the suspend. It is long since present in every kernel tested
> here, but it cannot apply on this platform: the fixups in
> arch/x86/pci/fixup.c are declared against specific AMD Root Port device IDs -
> 0x162e/0x162f (Rembrandt) and 0x1668/0x1669 (Phoenix) - and this machine's
> root port 00:02.1 is 1022:14db, which is not among them. The CPU is Fire
> Range / Zen 5 (cpu family 26). Consistent with that, 00:02.1 still
> advertises:
> 
>   Flags: PMEClk- DSI- D1- D2- AuxCurrent=0mA PME(D0+,D1-,D2-,D3hot+,D3cold+)
> 
> i.e. D3hot/D3cold are still in its PME_Support mask, so the quirk
> demonstrably did not run. Whether extending it to this generation would
> help is a question for the maintainer; I have not assumed it would, and note
> that experiment 3 below shows blocking the D3cold transition outright did
> not save the subtree.
> 
> Related precedent in the same file: quirk_tuxeo_rp_d3 sets
> PCI_DEV_FLAGS_NO_D3 on the Root Port above an AMD USB4 controller for one
> DMI-matched machine, under the comment "Putting PCIe root ports on Ryzen
> SoCs with USB4 controllers into D3hot may cause problems when the system
> attempts wake up from s2idle.  On the TUXEDO Sirius 16 Gen 1 with a specific
> old BIOS this manifests as a system hang." That is not the failure reported
> here - the root port on this machine stays in D0 across the cycle and it is
> the subtree beneath it that vanishes - but it shows the general hazard is
> already recognised, and it is the closest existing shape of fix I found. I
> have not tested PCI_DEV_FLAGS_NO_D3 on 00:02.1: experiment 3 blocked D3cold
> only, not D3hot.
> 
> 2. pcie_port_pm=off - no effect.
> --------------------------------
> 
> Zero change in any measured value. Consistent with the _PR3 map above: this
> subtree is powered down through the ACPI power-resource path, not through
> the PCIe portdrv PM service that this parameter disables.
> 
> 3. d3cold_allowed=0 on the PARENTS (root port + switch upstream/downstream),
>    not just the endpoints - no effect.
> ---------------------------------------------------------------------------
> 
> The knob was written and read back as 0 on all seven of 00:02.1, 05:00.0,
> 06:00.0, 06:01.0, 06:02.0, 06:03.0, 67:00.0. The subtree died anyway,
> identically: ffffffff across the board, same last_failed_dev, same 9 WARNs.
> 
> I want to be careful about how much the resume messages support here,
> because my earlier draft over-read them. The honest comparison, counted from
> the journal:
> 
>                                             without    with d3cold_allowed=0
>                                             the knob   on all seven
>   xhci_hcd 67:00.0 ... from D3cold             2          1
>   xhci_hcd 67:00.0 ... from D3hot              0          1
>   pcieport 05:00.0 / 06:00-03.0 ... D3cold     5          5  (unchanged)
>   thunderbolt 68:00.0 ... from D3hot           1          1  (unchanged,
>                                                                see above)
> 
> So one of the two xHCI messages changed; the five bridge messages did not
> change at all despite the knob being confirmed set on them. I would not lean
> on that as proof the PM core "declined D3cold" everywhere.
> 
> The reason the strings are weak evidence cuts both ways, and is worth
> stating explicitly: the D3cold reported after resume is
> pci_update_current_state() reading ffffffff and inferring D3cold. It is a
> symptom label, not a record of how the device got there - so neither its
> presence nor its absence tells you what the kernel actually decided.
> 
> What does survive from this experiment is the part that does not depend on
> message text: with D3cold administratively refused across the entire parent
> chain, the subtree was still gone on resume. Whatever removes power is not
> taking the kernel's D3cold decision as its input.
> 
> 4. Link retrain and secondary bus reset - no effect; not runtime-recoverable.
> ----------------------------------------------------------------------------
> 
> Run on the already-dead subtree. Retrain (LnkCtl bit 5) drove LnkSta
> 0x1101 -> 0x1901 with the Training bit stuck at 1 and DLActive still 0: the
> root port trains forever against no partner. A secondary bus reset
> (BRIDGE_CONTROL bit 6, held 100 ms, held value re-read as 0x0052 to confirm
> the write landed) followed by /sys/bus/pci/rescan changed nothing. PERST#
> toggling is something remove+rescan never does, so this was an independent
> test, and it also failed.
> 
> 5. The thunderbolt driver is not involved at all.
> -------------------------------------------------
> 
> Suspended with the module not loaded (removed holders-downward:
> modprobe -r ucsi_acpi, then modprobe -r typec, which cascades thunderbolt),
> 68:00.0 driverless, thunderbolt domain torn down. The xHCI died identically.
> Notably the kernel taint stayed unchanged and there were zero WARNs -
> confirming the 9 tb_cfg splats are the driver polling an already-dead
> router, not a step in the failure. 68:00.0's error text became "Unable to
> change power state from unknown to D0" (no driver, so no recorded PM state).
> 
> Taken together: the failure is below the PCIe PM layer, below the port
> driver, and independent of the USB4 driver. After resume the switch is not
> merely in a low-power state - it is unpowered, and nothing the root port can
> do brings it back. Only a full reboot (firmware POST) revives it.
> 
> 
> THE ACPI POWER RESOURCES FOR THIS SUBTREE ARE INERT - THEY CONTAIN NO
> HARDWARE ACCESS
> =====================================================================
> 
> My earlier draft listed "the kernel never re-runs _ON on resume" as a live
> candidate, and flagged the LNXPOWER:06/07/0d/0f resources reporting status=1
> against a provably dead link as unexplained. I have now read the AML, and
> both are resolved. The _PR0/_PR3 power resources for this subtree do not
> control power.
> 
> Full extraction available (asm4242-acpi-pwrs-aml.txt); reproduce with
> acpidump -b && iasl -e dsdt.dat -d ssdt6.dat.
> 
> First - the table is AMD's, not the OEM's:
> 
>   DefinitionBlock ("", "SSDT", 2, "AMD",    "DISCUSB4", 0x00000002)  <- the
>                                                              USB4 subtree
>   DefinitionBlock ("", "DSDT", 2, "_ASUS_", "Notebook", 0x01072009)  <-
>                                                              everything else
> 
> All ten devices in the subtree carry both _PR0 and _PR3, and both point at
> the same per-device PWRS:
> 
>   Name (_PR0, Package (0x01) { PWRS })
>   Name (_PR3, Package (0x01) { PWRS })
> 
> _STA returns a software variable, not a rail:
> 
>   PowerResource (PWRS, 0x00, 0x0000)
>   {
>       Method (_STA, 0, Serialized)
>       {
>           ...M460 debug print...
>           If (CondRefOf (PSTA)) { PSTA () }
>           Return (PW3S)                    // <-- Name (PW3S, Zero)
>       }
> 
>       Method (_ON, 0, Serialized)
>       {
>           If ((PW3S == Zero))              // <-- edge-guarded
>           {
>               PW3S = One
>               ...M460 debug print...
>               If (CondRefOf (XHGP)) {
>                   If (((ESTA == Zero) && (XHGP <= 0x03))) {
>                       Local0 = M4F1 (XHGP)
>                   }
>               }
>               If (CondRefOf (P_ON)) { P_ON () }
>           }
>       }
> 
>       Method (_OFF, 0, Serialized) { /* mirror image: PW3S = Zero, then P_OF () */ }
>   }
> 
> PW3S is declared Name (PW3S, Zero) - a plain namespace integer, one per
> device, ten in the table. It is not a field in any OperationRegion.
> 
> And the callees do nothing to hardware:
> 
>   - PSTA() - M460 debug prints only.
> 
>   - P_ON() / P_OF() - identical bodies apart from the debug string: each
>     calls M644 (0xFED80200, 0x04, 0x10) and then prints. M644 is
>     CpmDumpData, a read-and-print diagnostic dumper. Both the "on" and the
>     "off" path issue the same call with the same arguments, so it cannot be
>     asserting or de-asserting anything.
> 
>   - The only remaining path to real work is M4F1
>     (CpmCheckExpanderInputEvent), reachable solely under
>     ESTA == Zero && XHGP <= 0x03. XHGP is declared once as
>     Name (XHGP, 0xFF) and is never assigned anywhere in the table - every
>     other occurrence is a read in this guard or in a debug print.
>     0xFF <= 0x03 is false, so this branch is dead code.
> 
> What follows
> ------------
> 
> 1. status=1 is live but vacuous. The sysfs status attribute is a fresh _STA
>    evaluation on every read - status_show() in drivers/acpi/device_sysfs.c
>    calls acpi_evaluate_integer(handle, "_STA", ...), and the attribute only
>    exists when the device has an _STA method. So this is not a stale kernel
>    cache. But _STA returns PW3S, so the value only reports what the AML last
>    wrote to its own flag. It says nothing about whether the rail is up, and
>    it should not be read as contradicting the ffffffff config reads. I
>    withdraw that part of my earlier framing.
> 
> 2. "The kernel failed to re-run _ON" is dead as a fix path. Re-running _ON
>    cannot restore this subtree, because _ON does not power anything. A
>    kernel-side quirk that forced _OFF then _ON across resume - which is
>    where I was heading - would flip a variable and emit two debug strings.
>    Worth stating plainly so nobody spends time on it.
> 
> 3. It explains why every OS-side lever failed. Rounds 1-5 eliminated portdrv
>    PM, the D3cold decision, link retrain, secondary bus reset and the
>    thunderbolt driver. The reason none of them mattered is that there is no
>    OS-reachable power control for this subtree at all. The ACPI interface
>    that appears to offer one is bookkeeping.
> 
> 4. The power gating happens below ACPI, and it is not restored on S0i3 exit.
>    That points at the SoC/PMFW path rather than anything the OS drives.
>    Combined with the AMD-authored DISCUSB4 table and the same failure on
>    System76 and ASRock boards, an ASUS-specific BIOS defect now looks
>    unlikely; AMD's discrete-USB4 reference design or its platform firmware
>    is the better fit.
> 
> What I still cannot tell you
> ----------------------------
> 
> This shows what does not gate the rail. It does not show what does. I cannot
> see the PMFW/SMU side from userspace, and I have not proven the rail is
> physically down as opposed to the link being held in reset by something else
> - only that the switch is off the bus by three independent probes and that
> no ACPI-visible mechanism can bring it back. Naming the responsible firmware
> component is where I need help.
> 
> One consequence worth checking on your side: if _PR0/_PR3 are advertised but
> inert, the kernel's PM core is making D3cold decisions for these devices
> against power resources that cannot honour them. Whether that is merely
> useless here or actively harmful - e.g. whether the kernel should decline
> _PR3-based D3cold when the resources are known-inert - is a policy question
> I am not equipped to answer.
> 
> 
> DISCLOSED LIMITATIONS
> =====================
> 
> Please weigh these - I would rather flag them than have them found later.
> 
> 1. Non-default kernel cmdline. The clean-cmdline control hard-hung the
>    machine - and it did not test the variable I first said it tested.
> ---------------------------------------------------------------------------
> 
> All experiments above carried pcie_aspm=off pci=noaer iommu=pt
> amdgpu.dcdebugmask=0x10. I said I would run a clean-cmdline control. I ran
> it, it hung the box, and on re-examination I had mis-labelled what it
> varied. Both halves are below, because the negative result is evidence and
> the mislabel would otherwise mislead you.
> 
> pcie_aspm=off was removed from the boot entry (pci=noaer left in place) and
> the machine rebooted into 7.2.0-1-cachyos. Link state, read from the
> hardware registers rather than inferred from the cmdline:

Side note, pcie_aspm=off should never be set. It effectively disables
native PCIe from your host so make sure you don't have that.

> 
>   00:02.1  LnkCtl: ASPM L1 Enabled     <- root port
>   05:00.0  LnkCtl: ASPM L1 Enabled     <- switch upstream
>   06:02.0  LnkCtl: ASPM L1 Enabled     <- switch downstream
>   67:00.0  LnkCtl: ASPM L1 Enabled     <- ASM4242 xHCI
>   00:01.1  LnkCtl: ASPM Disabled       <- dGPU root port
> 
> 67:00.0 config space read 24261b21 (healthy), nothing was plugged into
> either USB-C port.
> 
> I originally read that as "removing the parameter re-enabled L1 on the
> ASM4242 chain and nothing else". It did not - L1 was already enabled there.
> Re-measured on 7.2.0-1-mainline with pcie_aspm=off on the cmdline, same
> BIOS, same board:
> 
>   00:02.1  LnkCtl: ASPM L1 Enabled     <- identical, parameter present
>   00:02.2  LnkCtl: ASPM L1 Enabled
>   00:01.1  LnkCtl: ASPM Disabled
> 
> and a write of "performance" to /sys/module/pcie_aspm/parameters/policy
> returns -EPERM ("can't disable ASPM; OS doesn't have ASPM control"), which
> is the documented behaviour: pcie_aspm=off sets aspm_support_enabled =
> false, so the kernel never requests PCIe control. The _OSC lines differ
> exactly as that predicts, and are byte-identical between the CachyOS and
> vanilla-mainline boots:
> 
>   with pcie_aspm=off:
>     acpi PNP0A08:00: _OSC: not requesting OS control;
>                      OS requires [ExtendedConfig ASPM ClockPM MSI]
> 
>   without it:
>     acpi PNP0A08:00: _OSC: OS now controls
>                      [PCIeHotplug SHPCHotplug PME PCIeCapability LTR DPC]
> 
> So the variable that control changed was not ASPM link state. It was who
> owns PCIe capability control - firmware, or the OS.
> 
> The first s2idle attempt killed the machine outright. Not a failed resume -
> a hard hang at suspend entry, with no resume at all:
> 
>   - Last journal line:
>     systemd-sleep[10774]: Performing sleep operation 'suspend'...
>   - "PM: suspend entry (s2idle)" never printed. In the four preceding boots
>     on this same kernel that line is flushed within 0.1 ms of the
>     systemd-sleep line, 4/4.
>   - Display dark (PowerDevil DPMS, fired pre-sleep), keyboard backlight
>     still lit - the EC was never told to power down.
>   - SysRq was dead (REISUB did nothing), i.e. the kernel itself was gone,
>     not just the GPU.
>   - Recovery required a hard power-off.
> 
> So the clean-cmdline control cannot be performed on this machine: with ASPM
> enabled, there is no resume to inspect, because the system does not survive
> the suspend. I cannot report a 67:00.0 post-resume config value for the
> ASPM-enabled case, and I do not expect ever to be able to.
> 
> What this does tell you, stated on the corrected axis:
> 
>   PCIe capability control: firmware (pcie_aspm=off)
>     ASPM L1 on 00:02.1 -> 67:00.0:  enabled
>     s2idle outcome: system resumes; ASM4242 subtree returns unpowered,
>     ffffffff, reboot-only recovery (all experiments above).
> 
>   PCIe capability control: OS (_OSC granted, stock cmdline)
>     ASPM L1 on 00:02.1 -> 67:00.0:  enabled
>     s2idle outcome: system hard-hangs at suspend entry; no resume, no oops,
>     hard power-off required.
> 
> Both arms ran with L1 active on that chain, so this pair does not bracket
> ASPM. What it shows is that handing PCIe capability control to the OS on
> this board turns a broken resume into a fatal suspend. I am not claiming "no
> configuration of this link is survivable" - I claimed that in an earlier
> draft and it was not supported. The L1-genuinely-off case is untested; see
> below.
> 
> Two disclosures about that run, since they limit what I can claim:
> 
>   - pci=noaer was still set, so the AER service driver was disabled and no
>     ACSViol output could be produced. I therefore cannot confirm the hang
>     was the same AER cascade documented below, only that it is consistent
>     with it. A silent dmesg here is not evidence of absence - the probe was
>     muted.
> 
>   - ramoops was configured (max_reason=4) but captured nothing, as expected:
>     a hard hang raises no oops or panic, and the required hard power-off
>     does not preserve DRAM. There is no post-mortem dump to attach.
> 
> For context on why pcie_aspm=off is on this machine at all: it was added in
> May 2026 (BIOS v314, kernel 7.0.6-1) to stop a PCIe AER cascade that caused
> full system lockups. That cascade did name this root port and both ASM4242
> endpoints - but it also named a second, unrelated root port and the devices
> behind it, and I would rather quote it in full than crop it to the part that
> suits my argument:
> 
>   pcieport 0000:00:01.1: AER: Uncorrectable (Non-Fatal): ACSViol (First)
>   nvidia   0000:01:00.0: AER: can't recover (no error_detected callback)
>   snd_hda_intel 0000:01:00.1: AER: can't recover
>   pcieport 0000:00:02.1: AER: Uncorrectable (Non-Fatal): ACSViol (First)
>   xhci_hcd 0000:67:00.0: AER: can't recover
>   thunderbolt 0000:68:00.0: AER: can't recover
> 
> So the AER problem was not confined to the 00:02.1 -> ASM4242 branch; it hit
> 00:01.1, the dGPU root port, as well. I therefore cannot claim the AER
> cascade and this resume failure are two symptoms of one marginal link. What
> the 2026-08-20 hang does support is the weaker statement that early Fire
> Range AGESA has marginal PCIe behaviour on more than one root port, and that
> pcie_aspm=off is load-bearing here rather than a stale workaround.
> 
> One hypothesis I previously reported as retired is not. I wrote that this
> hang ruled out the alternative that pcie_aspm=off was itself causing the
> resume failure by breaking the ASPM L1.2 sequencing S0i3 depends on -
> reasoning that the machine got worse "with ASPM restored". Since L1 was
> enabled in both arms, ASPM was never restored and that hypothesis remains
> open. I withdraw the retirement.
> 
> The experiment that would actually close it, still untested: boot without
> pcie_aspm=off but with pcie_aspm.policy=performance. That leaves the ASPM
> code path live and the OS holding _OSC control, while holding the links
> electrically L1-off - the one configuration in which L1 is genuinely off on
> the wire, and the only one that separates "the parameter disabled ASPM
> handling" from "L1 is off on the wire". I will follow up with that result.
> It carries a real risk of repeating the hang, since it also grants the OS
> _OSC control.
> 
> 2. Distro kernels - now with a vanilla-mainline control (2026-08-21).
> ---------------------------------------------------------------------
> 
> Experiments 1-5 ran on CachyOS builds (patched Arch derivatives; versions as
> shipped). To remove that variable I built vanilla v7.2 from git.kernel.org -
> same upstream base as the 7.2.0 CachyOS build, so it is a patched-vs-vanilla
> comparison and not a version change - and re-ran the harness unchanged:
> 
>   kernel 7.2.0-1-mainline, 2026-08-21 13:48
>   BEFORE  0000:67:00.0 state=D0      cfg=24261b21
>   AFTER   0000:67:00.0 state=D3cold  cfg=ffffffff
>           suspend_stats: success 1, fail 0,
>                          last_failed_dev 0000:67:00.0, step resume
>           taint 12288 -> 12800, tb_cfg warns 0 -> 9,
>           xhci resume failures 3
> 
> Vanilla mainline fails identically, down to the WARN count and the taint
> delta. The toolchain differs too (the 7.2.0 CachyOS build is clang/LTO,
> which is why symbols in its traces carry an .llvm.<hash> suffix; 6.18.42-LTS
> and vanilla are GCC and print clean symbols) and makes no difference to the
> outcome. Together with the same defect reported on Debian and Gentoo kernels
> (#1102175), this is not a distro artifact.
> 
> 3. Whether an earlier kernel ever recovered from this is unknown.
> -----------------------------------------------------------------
> 
> An earlier claim to that effect in my own notes was withdrawn: it rested on
> a "usb 3-1: reset ... using xhci_hcd" line that belongs to a different
> controller (6a:00.3), not the ASM4242. USB bus numbers do not follow PCI
> topology here - usb1/usb2 are the ASM4242's; usb3+ are the AMD controllers'.
> 
> 
> REPRODUCER
> ==========
> 
> Suspend, then read config space - do not judge by sysfs device nodes, which
> persist in kernel memory and read "alive" through total failure:
> 
>   sudo rtcwake -m no -s 35
>   systemctl suspend
>   sleep 60
>   for d in 0000:05:00.0 0000:67:00.0 0000:68:00.0; do
>     echo -n "$d cfg="
>     sudo dd if=/sys/bus/pci/devices/$d/config bs=4 count=1 status=none \
>       | od -An -tx4
>   done
>   # ffffffff = off the bus
>   sudo setpci -s 00:02.1 CAP_EXP+12.w
>   # 0x3044 healthy / 0x1101 dead (bit 13 = DLActive)
> 
> 
> RELATED BUT DIFFERENT
> =====================
> 
> Three recent threads involve the same chip or the same symptom, and I want
> to head off the obvious "already fixed" reading:
> 
>   - "[REGRESSION/BUG] thunderbolt: ASM4242 fails to restore DP tunnel
>     after resume on Ryzen 8700G (7.4-rc4)"
>     https://lore.kernel.org/all/UCVQtIkrSxeOKGOgiChTpA@gmx.de/T/
> 
>   - "thunderbolt: ASM4242 host DP IN not re-added after S3 resume, DP
>     tunnel never re-established"
>     https://lore.kernel.org/all/CC6P220MB7594715B4C665C693D05AE5059C4482@CC6P220MB759471.NAMP220.PROD.OUTLOOK.COM/T/
> 
>     In both of these the ASM4242 survives resume: the PCIe and USB3
>     tunnels come back and only DP IN is not re-added, and unbinding and
>     rebinding the driver recovers it.  Here nothing is left to rebind: the
>     whole subtree reads ffffffff, and remove + rescan, retrain and SBR all
>     fail.  Those reports are S3 on desktop hosts; this is s2idle on a
>     laptop.  ASMedia said in the second thread that the DP IN problem is
>     fixed in firmware 20260520 and later.  I would like to know whether
>     that firmware changes anything for the upstream port (1b21:2421)
>     behaviour described here, and how to read the NVM version on this
>     machine to tell you which one it carries.
> 
>   - "[BUG] ... mid-s2idle pciehp hot-add causes D3cold->D0 failure and
>     hard hang" (AMD Strix Point)
>     https://lore.kernel.org/all/CAHRsBfbYF3wocif+a0FRyBBkhcL+FtKF2qm=ne0jgLCzL8cH9w@mail.gmail.com/T/
> 
>     This one is the closest: the same "Unable to change power state from
>     D3cold to D0" message, and _PR0/_PR3 = PWRS backed by a dummy PW3S
>     flag, the same pattern as the PWRS analysis above.  The difference
>     is that there, waking the root port once before suspend
>     (power/control=on plus a config read) makes s2idle reliable.  Here
>     the ASM4242 subtree is enumerated and working right up to suspend
>     entry, and d3cold_allowed=0 on the parents (experiment 3) did not
>     help.  I have not tried that exact pre-suspend wake sequence.
> 
> Current versions.  Every experiment above ran in August on 7.2 and BIOS
> G614FR.316.  This machine now runs 7.3.9 and BIOS G614FR.317, and I have
> not re-run the harness on those.  I am happy to re-run it on current
> mainline, or with any patch or debug option you want, if that helps.
> 
> 
> LOGS
> ====
> 
> Full logs from each round (pre/post PCI state, suspend_stats, taint, WARN
> counts, scoped USB reset counts, collateral checks) are available on request,
> and I am happy to attach them here or post them to a bugzilla.kernel.org
> entry, whichever you prefer:
> 
>   - asm4242-suspend-6.18.42-1-cachyos-lts.log        - experiment 1
>   - asm4242-suspend-7.2.0-1-cachyos.log              - experiment 2
>   - asm4242-suspend-7.2.0-1-cachyos-round3-d3cold.log - experiment 3
>   - asm4242-suspend-7.2.0-1-cachyos-round5-notb.log  - experiment 5
>   - asm4242-suspend-7.2.0-1-mainline-mainline-vanilla.log - vanilla v7.2
>     control (limitation 2)
>   - asm4242-suspend-7.2.0-1-cachyos-round6-noaspm.log - the clean-cmdline
>     control that hard-hung the machine; note this varies PCIe _OSC
>     ownership, not ASPM link state (limitation 1). It truncates mid-run at
>     the wake-alarm line, which is itself the evidence
>   - asm4242-acpi-pwrs-aml.txt - the disassembled PWRS power-resource AML,
>     the P_ON/P_OF/PSTA bodies, the M644 = CpmDumpData helper, and every
>     occurrence of XHGP showing the M4F1 branch is unreachable
> 
> Happy to run further tests on request - this machine reproduces the bug 100%
> of the time, and I have a scripted harness for it.

It would be good if you could put these to bugzilla along with all this
information. Also please repro with the mainline, say just released v7.4
kernel with nothing extra on the kernel command line and provide full
dmesg of that. And 'sudo lspci -vv' before and after the repro just in
case.
