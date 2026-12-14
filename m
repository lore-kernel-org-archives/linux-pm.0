Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247060;
	b=QzHFyv4MDfKcI+CvUc8UJ0otD6DAjlQMSmix6NleNx4JpcFkVuKSsBr1fh5nP4RCxa21
	 H7bNhslx+2j22bBFqVKqk6XPNGHXEjADXg+Bnrt4fzJBm9QCSz5mKNCLDBSytof9VEDXr
	 jRg86HT0/4xdtqHz5FqVMvHcCG2eJUH7toOYlfOxXoqUncGbNx9Wu9LDY9WrG2B3akeZ7
	 9JRwg57J0iO8PQe09cfoLdp5ZkdTwWsUmlrHJ5IJpeqm1ENA9dftx2X1VHjULi6bo9Wmg
	 NOXfZvQiUo3I3Qcv4F5G8DxxbHDLedU1RC9JaUdF6VRXXy2sX7lGmqKdfq2atFbERjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247060;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=a42XNpUud1piDtIuv43Jz1G35epmmfuLj8y9SseKjEo=;
	b=t7zmaaXTElvKm8NIfogV68a+aQ2POx04cIfsxN2M26izckrgqvMSLQO+ltTpK73ZkBIl
	 BWhvrxPwyop46R0mb/6JyNN0gkfi27WHQNQemHdRIIPQxv6IZlYxmkzYbiv+wPySKmDOd
	 7jGGB8N4cZVwSHSsempPramV+DOdmDoJ96D14SsceK0mkynfXexWKVnMDoDixxS2J4RS8
	 2/oGXZQI7nLPvdpiBx29QEexQQnKCbNqEkGpFrQ05Le2CE7PJtOy5W9Z344jdXevr7qGe
	 h91NzyeGs6JIAwW81gtUuh/pnWKuPcAA7bmMH7FOdcNrnwiTNafhsnLtYo4NX4ygOSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mythread.it;
	spf=pass smtp.mailfrom=mythread.it;
	dkim=pass header.d=mythread.it header.i=@mythread.it header.a=rsa-sha256 header.s=a1 header.b=Rr1nrwr5;
	arc=none smtp.remote-ip=62.149.156.41
Received: from smtpcmd0641.aruba.it (smtpcmd0641.aruba.it [62.149.156.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F899606A6AB
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 11:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F899606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mythread.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mythread.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mythread.it header.i=@mythread.it header.a=rsa-sha256 header.s=a1 header.b=Rr1nrwr5
Received: from DELL-MOBILE03.ad.smart.it ([94.34.125.0])
	by Aruba SMTP with ESMTPSA
	id d43ixrs84NNN9d43ixV9wm; Mon, 14 Dec 2026 12:17:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mythread.it; s=a1;
	t=1797247055; bh=o8y6dv1RUBNM9xPbPQiw2XCAJySkjSHcGnS0ZDKF5kA=;
	h=Date:From:To:Subject:MIME-Version:Content-Type;
	b=Rr1nrwr5QfxfW72xsgKJcUpLkW0FQRqGe6X7+tjcV9tkk8nxYLzAdfPMPpxcZelCl
	 ZF4Z5zbDK+PMtHrnpgdkrYvaL7afBi5X24MAWoaYViGFN9akTEU4B+okAglq+MfM0J
	 Q4gqIB+7Xi0rgF/LtK7QU47YX6PBpUoVPv9t8mCqnGFBXMvEf9CqIUa1k1HD2iTNCr
	 16IPInRkQe2rFoLl3xS6QVzu/p6rrD7tmRUUal5OltM3CNXcCSq3/Nn5TQcRzPM2MJ
	 jhu/NKUo1Rkm6a/YPEY6GB44sJQz+I9y5y7FEissyVf9VCUf+Fig3yeFEzfLoHUukX
	 +frw/vgEQ56KA==
Date: Mon, 14 Dec 2026 12:17:33 +0100
From: Alessio Ferri <alessio.ferri@mythread.it>
To: Wadim Mueller <wafgo01@gmail.com>
Cc: Jie Feng <hjf3108@gmail.com>, anand.gore@broadcom.com,
 arend.vanspriel@broadcom.com, bcm-kernel-feedback-list@broadcom.com,
 brcm80211-dev-list.pdl@broadcom.com, brcm80211@lists.linux.dev,
 conor+dt@kernel.org, devicetree@vger.kernel.org,
 florian.fainelli@broadcom.com, johannes@sipsolutions.net,
 krzk+dt@kernel.org, kursad.oney@broadcom.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-wireless@vger.kernel.org, robh@kernel.org,
 ulfh@kernel.org, william.zhang@broadcom.com, zajec5@gmail.com
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622
 802.11ax MAC
Message-ID: <20261214121733.71d6013e@DELL-MOBILE03.ad.smart.it>
In-Reply-To: <20261214104148.2958113-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
	<20261213165920.492db17b@fedora>
	<20261214072724.2754410-1-wafgo01@gmail.com>
	<20261214091328.22ab859c@DELL-MOBILE03.ad.smart.it>
	<20261214104148.2958113-1-wafgo01@gmail.com>
X-Mailer: Claws Mail 4.2.0 (GTK 3.24.41; x86_64-pc-linux-gnu)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfAD3CX0nGJaU4a65oLqiDxrI+cK/T4BxAm7so8oIUbPC2mJ6tXVXLjeP2SLr7Xaw9XdcMvl4o8Z/L99jOmfnNy4KHC6J0w5Der0MTuPQfIWIoKjZGee5
 PQhUya+Ce555Oqr05hR+G/sAx4gunUKGF9ICQt2H14HbNNgSDJehwyBmUrmeUTAJskDShrL6/vIA4N+fjxfSkNPY6S7cpeBr1YUU5Y++yhFIO27as8aL8was
 Z1q0rEj59Xqb+tAah9R9ZkliaoPLS3ACFQFCqqUjLQKOVVGVnvxPU2pd4pNgAt8iZiesioVkRaeBDNk/WJCBExjCIRP3BFhynlS5z2NKTilfnwWRFTE8RoII
 AUEPwjtEr3iXjfh+CHc3vUe5mKemzE2YolpDVFLrV8NeQhgao5rljiIzcc4/aMMe95rkuMHI7Jd0xK3T+A/0e2YEMjLp+T+NtTgIZNDolIBY93aMwPJI8ezQ
 G+Zdyldk099pzz/6Uf6lGH4LAr/WuJ6dDXNbv2FSm6+h9iEfssmkZJmp+aMMtvkN5XLvIiAGZobIJAkpjXtJ0hS3f3n6T7IKpKJApQjImsXuC/9OOv/PjPYi
 vrP8z1f2ehgRTgtDUnT9D/xWDvveE/PGRTBieGLJBuxQqE2Bap6OSjdWUOVu7SPITG3VUi+TPsQi78LKh6fiTi69qPqfsDi03kNcOgjG3aykSrMpmAm7kXlu
 jAqjyHQudDkiimqItI0XbcH2ogcRGo+A4RuP7rWJ8pXvzPTDFseiVtoAiNn2nXcW+PqnXgL3JruGjxrGTX3l9OTBwG7vAt6uC8wTEgwB8YW8FwLvLbG0YiQj
 qLPAhd1avg29/qH59ruTD5+AtNCaUZ0mDcKnE2Pv4ABFiG/XYx+IbUFDrxT/h5Ec7tsbQMQZoffYeBZDQ0ZOSwHNRj5aowUC+VYKnc+1ovbkShjOjKxga3eN
 DQW1sxyNeEwbNYfl4jVjaZq0mxM=

On Mon, 14 Dec 2026 11:41:48 +0100
Wadim Mueller <wafgo01@gmail.com> wrote:

> Hi Alessio,
> 
> (Cc Jie, see the b67 question at the end.)
> 
> On Mon, 14 Dec 2026 09:13:28 +0100, Alessio Ferri wrote:
> > From insmod wl to wl up with bss out, some rounds of perical, and wl
> > down.  
> 
> Ok.
> 
> > https://github.com/aleferri/b43-next-trace-tools/tree/main/device/wl-mmio-trap
> >
> > Probably need some adapting for kernel 4.1, because I did it for
> > kernel 4.4, but I can help you.  
> 
> Thanks, I will try the ARM build. What I see in the vendor 4.1 config
> for this SoC: no LPAE, KALLSYMS=y but no KALLSYMS_ALL, no MODVERSIONS,
> no module signing, and STRICT_DEVMEM=y. So I can not read do_DataAbort
> through /dev/mem, but the module can read it from the kernel itself
> and find fsr_info and init_mm there. The CPU is a Cortex-A7, so the
> A32 emulator should fit. The d11 cores are not behind PCI, both slices
> sit on an embedded backplane, so I will use win_phys= with the two
> slice windows. I will report back when the self-test passes.
> 
> > Not enough, I need to recreate a virtual chip that wl can drive.  
> 
> Understood. Your QEMU boards are all PCI(e) today. Here wl drives the
> cores directly on the SoC (BCM6755, kernel 4.1, wl with core rev 130
> ucode). Would you model the SoC like your bcm4708 machine, or put the
> cores behind a fake PCI device? And does the PSM interpreter already
> handle the rev 130 ucode?

I would put the core behind a fake PCI device, the emulated hardware
should resemble the real thing.

> 
> > Which kind of secrets your nvram contains? I plant all values on the
> > fake router board for wl to read them.  
> 
> MAC addresses, the WPS PIN, the admin password and the old SSIDs with
> passphrases. I will replace these with dummy values and send you the
> rest as it is, off-list.

Ok, you can drop or fake all of this parts, just hand me the keys empty
or with fake data.

> 
> > Fixed LP, N rev16, HT, added LCN, LCN40, AC rev1. Jie Feng added
> > initial AX support, using some of the tools I described.  
> 
> I saw b67-next in your b43-next repo, added by Jie on Dec 13. It is
> for the same chip (BCM63178/BCM6755, d11 rev 130, radio 20704) and has
> much more than mine (OFDMA, VASIP, radar). Jie, is this the "something
> similar" you wrote about? On which board did you test it, and how does
> it work today?
> 
> Upstream will not take two drivers for the same core, and I do not
> want to compete with you. I would prefer to work on one driver
> together. I can test b67 on my RT-AX56U and compare with brcmax, if
> you tell me where the b67-bcma tree is. Then we can see what to keep
> from each.

By the way, when I wrote to you yesterday, I didn't know that Jie had a
PR ready.

> 
> Thanks,
> Wadim

