Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628560;
	b=wrHfMdkKa8b7r3nUu+jhrBomRHn3saszSQ4T3PDKwy5xCax+OqBuc8hOH1GUvfsYFtXI
	 CFxr7cePcHoU/s4J+VC27nbEvXS7USU/YzUA0yjxDpOGrkL+Y9oDnAAgs2ga3FNN1qpbi
	 S0u7NgpwQaPAUziQvtl0Rm76SMyLsGuW+yNjS3gHAf7lmqU4+fXTar3YQiYLuCp4XkLQH
	 5Y/4F3hbZmxnTadKM8Rbyo3Fpjn+s7ciSlGDOxD4ANLS8xLG5GsWw47GEXukFy3Ti1RKs
	 ncT3h8u9dxS5cQ8tkvXMm/yr1N/008hzTPWuAQqaMopSgwathhACH6LH+pNXJwlFa7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628560;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TyMKUw9igENX4UV5DT/qU4veN0Ed+ADhFTkleHfC8xc=;
	b=pB+UDE6SwIGhDEHaiX6PzCO2G7bt1CR9d20Vo+7i8XqvvYWR/Jp92I3FDVmmNdQKbe80
	 Q2X9ms7hRShl4RXkYJaS1gHhjdJyng+D4c9hA0x163cWmTFQBdiN1LbOMVNdW+6ULOHAx
	 3MXX7fxBFvKYXYoQ3FrJ1vD5hnbXUKWS7QTx41plFNXpgs0XmG3Gfp/+BIqH8M8bUxfwH
	 1fS9v3KXaLk8j+3TgJYhUY6l6ZtFGxPGpwfxMLzcdRu0wSxftnwnF1wv832OQzDUgoYap
	 fq9wMbRZD1jp29J17txgNlMOrI85MoE/TCYWR0WWqBXO6KArCfvXXMF+8tJpEwaQRww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AnOuKl6o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D370C606A31F;
	Wed, 30 Dec 2026 11:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AnOuKl6o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A1491F000D9;
	Wed, 30 Dec 2026 11:02:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798628560;
	bh=TyMKUw9igENX4UV5DT/qU4veN0Ed+ADhFTkleHfC8xc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AnOuKl6oifN3MNV4OE4EKH1wVPXtBc2ZfX7QIrIWeFeMPQvz0SxFE4oRB/7etlDB2
	 nGd1OXBCEbvLWXNaJ8Cq8o6h2Y2+HLIrrDn2atlL84tcpmrn+Y1cuakhtuXTsA4Bwo
	 cnpKhuwH+YLODo5/Myx9eI8JYe7GVW+Af8RdiMZ5pUdaAbeWC2gJdjIqzrqJ0QZVaB
	 f1/qp0AeW76QwNV6YOELaeLz4O95KAYSd8EnPSUUG12/RhZWz+93QUUnkjQoZNW6Uu
	 62SyEX0srBy+Ok64fGuYCMtH4CxiuCTz6SfsOKXGfwFiWMln8qvqd6PtKBLINUq6xH
	 g44v95KeuztjQ==
Date: Wed, 30 Dec 2026 13:02:34 +0200
From: Mika Westerberg <westeri@kernel.org>
To: Marco Sousa <marcomsousa@gmail.com>
Cc: superm1@kernel.org, lukas@wunner.de, bhelgaas@google.com,
	jcurzone@gmail.com, linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, tglx@kernel.org, mingo@redhat.com,
	bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com,
	x86@kernel.org, SHD-ISAC@outlook.com, igotmysoul@gmail.com
Subject: Re: [PATCH v3 0/3] PCI: Disable PME IRQ in D3 on AMD USB4 tunneled
 Root Ports
Message-ID: <20261230110234.GA2914@qnap.lan>
References: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
 <CAHRsBfatWhVnznVyZAh3e9JkJ+P2d1R-TPUB3w9BCVd+5T_U0A@mail.gmail.com>
 <CAHRsBfb6MPfK8kYPnf3f+m4HvHdir33W5TPHb_StxkdEF2sWZg@mail.gmail.com>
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
In-Reply-To: <CAHRsBfb6MPfK8kYPnf3f+m4HvHdir33W5TPHb_StxkdEF2sWZg@mail.gmail.com>

Hi,

On Wed, Dec 30, 2026 at 01:29:51AM -0600, Marco Sousa wrote:
> Hi Mario, Mika, Lukas, Joe, all,
> 
> Following up on my [PATCH v3 0/3] test report, I prototyped and tested
> two approaches on v7.3.6-arch1 (local usb4-dock-pre-enum workaround
> disabled, gpe1A=0 throughout) on my ASUS Zenbook S 16 (UM5606WA, Strix
> Point, BIOS UM5606WA.321, 0000:00:01.1/0000:00:01.2 [1022:150a], FADT
> PCIEXP_WAK=0) with an HP Thunderbolt Dock G4 (8086:0b26 + igc
> 8086:5502):
> 
>   - Option 1: drivers/thunderbolt -- asynchronously resume linked PCIe
>     ports via pm_request_resume() on host PCIe tunnel changes.
>   - Option 2: drivers/pci/pci-acpi.c -- return false from
>     acpi_pci_bridge_d3() for AMD USB4 Root Ports when FADT
>     PCIEXP_WAK=0.
> 
> Short result: Option 1 passed cold boot, awake hotplug, and real
> s2idle with zero idle power regression and zero kernel warnings.
> Option 2 worked on cold boot and awake hotplug, but kept both Root
> Ports and both NHIs stuck in D0 during runtime and s2idle, and hit
> three kernel WARNINGs on s2idle resume.
> 
> Side-by-side comparison
> -----------------------
> 
> Option 1 (drivers/thunderbolt -- tb_acpi_resume_pcie_ports()):
> - Cold boot (0000:00:01.1): PASS. 0000:00:01.1 resumed D3cold -> D0 in
>   0.05 ms after PCIe tunnel activation (10.648 s); pciehp reported
>   Link Up at 10.657 s (8.9 ms); 0000:01:00.0 + igc/enp96s0 came up at
>   1000 Mbps. Unused 0000:00:01.2 and NHI1 (0000:c6:00.6) stayed in
>   D3cold.
> - Awake hotplug (after unplug -> full D3cold on 00:01.1, XHC3, NHI0):
>   PASS. Replug resumed 00:01.1 and brought Link Up in 9.5 ms
>   (enp96s0 UP), gpe1A=0.
> - Real s2idle (rtcwake 15 s, no workaround): PASS.
>   Last S0i3 Status: Success, Time in S0i3: 14274566 us,
>   pm_wakeup_irq: 9. Both 00:01.1 and 00:01.2 entered D3cold cleanly,
>   0 kernel warnings, enp96s0 stayed UP, and dock DP stayed on DP-9.
> - Note on the inline diff below: the tested binary hooked
>   tb_tunnel_pci() and tb_disconnect_pci(). For the RFC below I routed
>   teardown through tb_deactivate_and_free_tunnel() (case
>   TB_TUNNEL_PCI:) and called it from tb_disconnect_pci() so surprise
>   unplug from D3cold is also covered. That revision is compile-tested
>   (acpi.o, tb.o) and checkpatch-clean (0 errors, 0 warnings).
> 
> Option 2 (drivers/pci/pci-acpi.c -- acpi_pci_bridge_d3() = false):
> - Cold boot (0000:00:01.1): PASS in 0.3 ms via native IRQ 33.
> - Awake hotplug (replugged onto 0000:00:01.2 / NHI1): PASS in 0.26 ms
>   via native IRQ 34.
> - Regression 1 (runtime idle power): 0000:00:01.1, 0000:00:01.2,
>   0000:c6:00.5 (NHI0), and 0000:c6:00.6 (NHI1) all stayed in D0
>   (runtime_suspended_time = 0 ms) throughout awake uptime, even when
>   undocked, because the consumer->supplier device_link from 00:01.x
>   prevents NHI0/NHI1 runtime suspend.
> - Regression 2 (s2idle): Because pci_bridge_d3_possible() also governs
>   system suspend, neither 00:01.1 nor 00:01.2 entered D3cold in
>   s2idle. S0i3 still completed (13526947 us), but on resume
>   irq/34-pciehp fired "Slot(0-1): Card not present" mid
>   pci_pm_resume_noirq and triggered three kernel WARNINGs:
>     1) free_irq(): "Trying to free already-free IRQ 148" via igc_remove
>     2) pci_disable_device() WARNING
>     3) amdgpu link_set_dpms_on_post_enable_link() WARNING (the DP
>        tunnel also shifted DP-9 -> DP-10 across resume)
> 
> Summary table
> -------------
> 
>   Metric             Option 1 (thunderbolt)  Option 2 (pci-acpi)
>   Cold boot          PASS (8.9 ms)           PASS (0.3 ms)
>   Awake hotplug      PASS (9.5 ms)           PASS (0.26 ms)
>   Idle D3cold        Yes (00:01.2/NHI1)      No (all 4 stuck in D0)
>   s2idle / S0i3      PASS (14.27 s)          PASS (13.53 s)
>   D3cold in s2idle   Yes (00:01.1 & 00:01.2) No (neither)
>   dmesg WARNINGs     0                       3 on resume
> 
> Does the drivers/thunderbolt pm_request_resume() approach (Option 1)
> look like the right direction upstream, complementary to Mario's
> [PATCH v3 0/3] D3 PME IRQ cleanup?

I would like to keep USB4 not touching the native protocol stacks. It
should only deal with the tunnels. There is nothing USB4 specific here
- the same PCIe topology can run without it as well.

If this works in Windows and they are using only ACPI GPE, not native
PME then I think we should be doing the same because that's the only
setup the OEMs tested. Anything outside of that is stepping on a likely
untested paths.
