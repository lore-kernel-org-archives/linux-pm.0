Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798092515;
	b=KF/8csf5164JUXogRGakF8a7MB4h+jJBuKTFDQXp1/gmPTdezaAAggZFQowDmee+nzw5
	 ThbyZkZrXJljmw8eGYGZ1qSq0IhPyYS4HYZv+amJzcCCdje3EdDAmhPtqJb1XJIbzOJYv
	 jLIqAGbmjc8vHCcHpxeAIJYGMCWgEQjiz9HloJ60ghouiD/aOHOdIrSSQUpk5ZRqJit77
	 LfqRisPbxsCRC1AWkpiaXEUcJEFljLAAgO0z1gUXZo0wJl+LS56XWvliABywujxVfxvtu
	 ji0Vcc+lZ0G5dDNQdkQ3Sr+YOlUq0XUw5zkhC1kl6yzkL1iZ4IHiUTyB3DseFxL4glQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
	b=HEr9xtcghCkkaS7d0O5hDyhax51UgxC/zQT6qPVe4jvyB0T6/pfxGpx7DkS+TCtLiBYR
	 l0Z0F1FyAxlHB2XzMr9w67KHTXjbCk6+NqzzcZQcZyOjrw/34jqe1az4XBonWkJZ1TeuR
	 N51bCCtm2dy6bYn50si4cMnU4YH/1EDXm03qxXVY4tl2CYiJVtHFt7ueeQnjKQ+9LKN+k
	 p/qBU7sJ1aluC49NZPzplS0/O4QBpQ4y67+Rj44+h+nf/SZ2DKqqBdmmSccMqvmmpHY8M
	 IgGdZ8nm1gs5P+NEObBX7b0l8Nh4yJ9i56cE3RBwCz9VLga2cIiftyVPVN/kL4NOHIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ij2BzHbH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9A9606A31A
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 06:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E9A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ij2BzHbH
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8665b03d4b5so2045542a34.0
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 22:08:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798092514; cv=none;
        d=google.com; s=arc-20260327;
        b=itDVODBZ6LQFgNW5guP1WrtVtKdTRf4Zenl6Oam7z0Wg+IrqivIieo/EnECo2fwa9j
         oUfOA+WPfwQZ5th90aZCt1Q7pgOn4gDC0IjrKwwJRz2T4k9SS0zpIQ+oY/NoWIwZy+Wq
         W2h7JgI4YInVCYepy7eJVPOtIFw5l1zfEjczsIze1Ou+H7IROr6guMgeZCUF5AZcC3J2
         RNtv0RPici5oajhZW0labHqQiMaY1rThwcSpZa5kTD9cDzgJZBTEplaMy2oksQy+E1xX
         8yC+ZtqINt5k6E5S2bNPKEuzH7SyETJ+uSCBZCUmnARVdLpfa+r+LQIbnfF0p5jEXyB2
         ov2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
        fh=5Flli4/yvZSQ5H/H05WGmU8/TVHwyhXC94ieNl2m988=;
        b=s6/GLaMeOytPPQ08Cdfn9EAvpakGBEDfeJa2NU0bhcYNeYSjmOpbZA1iCtvA6YcRFT
         umNTqIrkm6nHzmE8ERlukW9b0GkXtGHyhNcVbtNp4vjLrzAHo8HP5K+FsMfuhT5aiBkH
         RU19dtq4JzvZBZLdFyAhzSTIgW0lMIhLwB70zSVT224KFnI1AiciiAS7Vy7X9HwqSHyn
         RI8TY6w+ymWqnqUSRdwIpRmChWE3aqpisoSMa18wN3PZ3F3wrgAujNb9DObZMvHpGeR6
         QkvUK5lYxyNp4rhzLV9JrSYYDUP+UbtyWNY6e0Rgc2sNavMJKGIpoKSpHYJTFEVN35gy
         +0HQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798092514; x=1798697314; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
        b=Ij2BzHbHQ/39sd2j8nU+lp1IilJMzE7ZhF8hVNctmU6Xn3R1XdB++Ju4JpbPn7RqeP
         BUoNqQBd8In2vHXWRD6bI0+6Pw8kmZE4Ziiz4Y5qjMkALmdbrFY8lRhRohJii4CnKo/G
         a1o+a3h+BtO2vETpFENCBpVx/tAebJr3eghA1957ksamRDPgSvfu7LMfmbZVHNXtPNpV
         coCisGdEfS0OJUEP7Y7ZzMktFT1KddYazYi9saMDBQePWvs1J3stImGNYECl9HUXHCU+
         SGpXYxRvbf/UUEF+JiPFEyUC9Adnykh4odQciejRE7dqf0Bbx+g+FD0T1hfreY1IGR67
         IvKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092514; x=1798697314;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zZHZ/RO+t8GVa9MYFzZkeaNKFCSzdhc4NPtrtC7C9mQ=;
        b=N/qXjE5x5JHU5KRarXw362O0UeF+ndv+TJtVg2QBTfH0qMUENtsZnhafv9mefeK5Fu
         9fPna/i3G6kO9PxrOhNrynPo9Jt8XEnkywkZ496lorEgV/wh1INXX/BJAdMijDhff4NP
         aiXwIa4KiBUN2nO11Zx3V/EelCT9ePjCdrRB00FcnQXWVujVf3sTYJ0FOxIqaNJO+Qrv
         gCDI8U82mmObWKbdztTRx2FeQK4aC25A4/GmduWI6xbjvDXOpQWUjcl/6imtqA1VPpN/
         7Q5lZUUzso04wfF0FBFpTsDUAENeH8X556/DX45qjnb8HlUVOjhxNRb9IZRBoNNBRsXO
         8lVg==
X-Forwarded-Encrypted: i=1; AL+hErH27PE7lC4emCbhhjBhAcATUaJEllOy6r0Lx85ylpv6TS4SqI7fwfm7NN1CiU1A+KmUq+8desBOng==@vger.kernel.org
X-Gm-Message-State: AB4q+uGxREPefCwz+VvdpG0Z+3gonICCy+TghoXLR5bAx6o9X2kCpd3b
	AonQyEqHpnaei8fRsMnrgWksdYlsQ5gyRnWECazhZkx/9cLOOagQwcb79PpxDpJRlxjY/elAZ5S
	XMsT+s32xFWSTWEuYD2nZTXgvdAHgi8k=
X-Gm-Gg: AZFdTZfXKfu4Oe0vbVYORXj3JvhniWojJXkGMaiEarALodTR7vWMXi7tJonHhi210xv
	SKsdBuaA9pdUBW6ThjHY7njkLNN/WBtrsFwVuoqjHsEwQ/M2/vqGSK6gmWbPnGbbDO3YUFEwd9a
	fQnWwccius0VwN1talgnpuHGstPUfUj+8MiD3/HqASk2195dZ55pqhLKuPEd9oe0Psa1VBBAlbO
	awrjyPs0DIxF6hAhdtsO5j+XvvbN+IiZU1Nz3zvTxBFbvJw2D1yGV7DiZQvodHNO6VlSPF4M8LX
	tEJnUI9ca1+3iKe5gh/EUuPbb8/ZuxzKsgUjdSZRHb/x1gOKtgtPoh1rlAEmS66IZ3AdmPcCaat
	1pyg/WrxRxcuLOMyNBRIQkDcdOL2Xcsnbs+VOprOpa/lyRhGZ0GrzEtF1zy9QTmjjRZMppwFxAJ
	aZrT8ivkeTzCY9+lLBP4/pncrpmphKbXNdXBhgG5VI9qkKHDfK5c6j
X-Received: by 2002:a05:6820:f026:b0:71a:ee96:b2e6 with SMTP id
 006d021491bc7-7395af6b37emr5819433eaf.0.1798092514405; Wed, 23 Dec 2026
 22:08:34 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213165920.492db17b@fedora>
 <20261214072724.2754410-1-wafgo01@gmail.com> <20261214091328.22ab859c@DELL-MOBILE03.ad.smart.it>
 <20261214104148.2958113-1-wafgo01@gmail.com>
In-Reply-To: <20261214104148.2958113-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Thu, 24 Dec 2026 14:07:58 +0800
X-Gm-Features: Aa3M54qt0-_7QZx3lJsuVKQ8t69c64D5uHBhzQp4H1iX7zE-gnH0eyyrRIrUUMU
Message-ID: <CABOQOSWQR3zWzkQp6xrx4=jVuVA4zY8rf=KnC37P=B6xxRC=oQ@mail.gmail.com>
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622
 802.11ax MAC
To: Wadim Mueller <wafgo01@gmail.com>
Cc: Alessio Ferri <alessio.ferri@mythread.it>, anand.gore@broadcom.com, 
	arend.vanspriel@broadcom.com, bcm-kernel-feedback-list@broadcom.com, 
	brcm80211-dev-list.pdl@broadcom.com, brcm80211@lists.linux.dev, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, 
	florian.fainelli@broadcom.com, johannes@sipsolutions.net, krzk+dt@kernel.org, 
	kursad.oney@broadcom.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-wireless@vger.kernel.org, robh@kernel.org, ulfh@kernel.org, 
	william.zhang@broadcom.com, zajec5@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 18:41, Wadim Mueller <wafgo01@gmail.com> wrote:
>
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
> > Probably need some adapting for kernel 4.1, because I did it for kernel
> > 4.4, but I can help you.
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
>
> > Which kind of secrets your nvram contains? I plant all values on the
> > fake router board for wl to read them.
>
> MAC addresses, the WPS PIN, the admin password and the old SSIDs with
> passphrases. I will replace these with dummy values and send you the
> rest as it is, off-list.
>
> > Fixed LP, N rev16, HT, added LCN, LCN40, AC rev1. Jie Feng added
> > initial AX support, using some of the tools I described.
>
> I saw b67-next in your b43-next repo, added by Jie on Dec 13. It is for
> the same chip (BCM63178/BCM6755, d11 rev 130, radio 20704) and has
> much more than mine (OFDMA, VASIP, radar). Jie, is this the "something
> similar" you wrote about? On which board did you test it, and how does
> it work today?
Yes this is the driver I mentioned. It works quite well, you can use
the b67-next from the b43-next repo. Throughput is quite good too.
It is the same chip, but I tested it on a RT-AX55, which looks like a
stripped down version of RT-AX56U without USB and smaller flash/RAM.

> Upstream will not take two drivers for the same core, and I do not
> want to compete with you. I would prefer to work on one driver
> together. I can test b67 on my RT-AX56U and compare with brcmax, if
> you tell me where the b67-bcma tree is. Then we can see what to keep
> from each.
The b67-bcma stuff should already be merged into the bcma-next in
b43-next, so you can either take it from there, or use your own set of
patches, which should work too.

> Thanks,
> Wadim
