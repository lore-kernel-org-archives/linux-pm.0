Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244911;
	b=o08kkAvEVTJeiwLJsatoDXTNogqJ6sjzQPJ3fI1owYI9DkCstVAYnZmjl+lj/nIFtK5P
	 ntRWqtvitZUpWMvzyfUE02MuMfIBv4J+cJF2en1fFQB/pqbcAxxXeoHbL6mm2FvZ19MHC
	 3qaNSnUKqoDpZQYxEOYqdQ3vCpxMZM2WBZhIn52ZLxQteW29JP0YRG0C16/OYtDu7hobO
	 ZqIsLCK/e9ZXIvE5uoHwQ46CjMHh8fmptZM1umBqgp8HE+Sbzqhi3nHKdhauyaVkVKbgT
	 ArViTmWwfQsdtFFzG5zUud9orlnZmEBxPod46L8eNPTQlbhU0mBlWRUJ+vfxsqR4ktg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RQakMLyq1JcndsgfnT98vWEPYdxaD1tx8fYTzRi6pvU=;
	b=KtIxfmYnogSYi5c5vIXysPEdMzADhB+sHNqOGF4sTWFKF+UDWeziRSDMPcuOSqvdnuK/
	 wtqCVZ8+M3uMYi9JM/9sdjbSz+4fSqSFDW5pbk9WT9Mz8+DqwZF6PENqXo9WlWKUOztRI
	 OpYqqvjhX+bSsb+ExWCrsbkxOz7Q5Xhwf0OaCvzwSGUA+eUTP1HPF6Dz6TGojXcBTsrea
	 8Eywo/clVvJhrU0tHXQ+recbdza1TMYLq8lAvbpzqrBaQjVxrbuXsAv24jaraJDRI1bnW
	 PnHRqpcukIrtNbFWb5JPD+hDYSm5qdcMohfdJA5VUWoKyoCEPdtPZDixAGYj2f2DOqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z1Hxnk/O";
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C604606A33C
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 10:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C604606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1Hxnk/O
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so3332791a12.3
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 02:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244910; x=1797849710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RQakMLyq1JcndsgfnT98vWEPYdxaD1tx8fYTzRi6pvU=;
        b=Z1Hxnk/O5bpF7K+rpRtZyxjXBQxI9pRcIkObgp6ZrWZB6y8JqtKiTtgX2jK/2FUq/U
         sUPzlEMfNDyHiconRuzztUcdOzq+B3qHh9ncqJ5Io5QD5gMbqimjEtSuwOTPI2ENYic6
         NE6o/nx+0hIdXi6J+1qMcYuXgD14DBdg7+TK1IxIWtQJ5k6FpK9gEpteGAnFqWNoIGe+
         5r8WGDlMPa+Rpk2tYWdrlX6BeWzRsfn8bIaKA5v8toVbt90ZEVdbmo0tuq4f/LclgP2D
         unzJ9e/LaOx2ujsY8wwKnkwC+3I/mwlGRk+ULP9MR1PwibwvUbH90jmneqgik34TChCW
         BC7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244910; x=1797849710;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RQakMLyq1JcndsgfnT98vWEPYdxaD1tx8fYTzRi6pvU=;
        b=R7QkYqbOGecqUbBqnDOe0BUKAVLjPGC6dwdlKmTQSxBt4oyh6KIWAea1i84ehQbK3R
         6ZmsMuNnJ6dJfaApYHqOhCRmJwUPx2XuM3nw0Owr8UIbmHOmNYwS6xEbkEP8w1xpwHsh
         8eieils6rl8qMsNl7P/MCFoaMNHJLmsybvJ1/6h7FZcA8zDgP77pVosOEvncpL6o+7Y0
         fywabM+laxbUeuCW6hsOawKj6/GP5245PtMiNXXk8K9a8HxXESn4cApLi7JwLSnqk8Lr
         QEc0HZYXgDzrmRcOHr1Sl6IBfZC9s0TPEWv6u9aNzL/rxDmBi5aXvhZWRTCMkRB9DTi3
         qrJg==
X-Forwarded-Encrypted: i=1; AL+hErGtgZ+uZavj7T1cuSnIjhKkdURRolfmGoSAcBpn7igwk32e2H5YCMDyqABKbV9M4vupjQbLiBavEA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEdWufpgcimpmUpkzvmhjXXJ2TP+gQa7EQWmloORKfs97SOOF0f
	i2AN8PBYJCmfS6I0sNFECRjrhV/HH7foqoZIAno24pCRoy2OC6XmhWNz
X-Gm-Gg: AZFdTZdo87HIlMZpXBpEcIA8wAx2pg/NF7SRjHxt9LiBKaOG+vzgR69c2Kzdihand/l
	DJ4+MfmM7nYVIYXUsne5NrgmdKl0t5TE7xbDoNS6/EqZbEzmY2PndN02j832qYaK/XTOS4spdUF
	ML/wxkBTE/gmzXVsvE07mkMJ72EVqlRQNpf9BsXUxkFzQPWz2tipJ0qgv7kddaj3GECYM/gldk8
	aseqnvTV4fqOnkeWhf3mT0wokUpdmWLqxknRVS9o7PzaLZGUyEawxJV2P1/19ZoK4WnOgFU1wAI
	H6CcqPG/WZON/+v9kDeCKjTnRekKBpyg+/n9QGfEgkLGx/e1DbpbVhH0jLa+O0wlX2a7LgPvKm4
	2MPPXK9KyMJV8ab3+7hWMfMFHLdS83vF8YNXgaup1VieXMzdhCGvteJJp/+y6HP1IIQHZ0jVnp9
	bsbz8mqb8YUlMwMop/50556yfqV1dTsLE04EcGtJk/cFbl0JQ2/Wdm6QMYXaUMENgJtvDLLaIGf
	0dSCPVRX0kcqvFw43vBg3AOqWY6puKOn2B276H5Ooi3QL0B+T751ViTfyv1jW6n0kv2HZR7r3i2
	h9u5JVYhXD4cNEunDLqc+UjzhUnAjxxc5Uqhlj41H1geiWQ8fw==
X-Received: by 2002:a05:6402:d0b:b0:6b7:9ced:824 with SMTP id 4fb4d7f45d1cf-6c3c5ed295fmr2814000a12.26.1797244909291;
        Mon, 14 Dec 2026 02:41:49 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c71ce25a8fsm87805a12.37.2026.12.14.02.41.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:41:48 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Alessio Ferri <alessio.ferri@mythread.it>
Cc: Jie Feng <hjf3108@gmail.com>,
	anand.gore@broadcom.com,
	arend.vanspriel@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211-dev-list.pdl@broadcom.com,
	brcm80211@lists.linux.dev,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	florian.fainelli@broadcom.com,
	johannes@sipsolutions.net,
	krzk+dt@kernel.org,
	kursad.oney@broadcom.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	robh@kernel.org,
	ulfh@kernel.org,
	william.zhang@broadcom.com,
	zajec5@gmail.com
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Mon, 14 Dec 2026 11:41:48 +0100
Message-ID: <20261214104148.2958113-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214091328.22ab859c@DELL-MOBILE03.ad.smart.it>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213165920.492db17b@fedora> <20261214072724.2754410-1-wafgo01@gmail.com> <20261214091328.22ab859c@DELL-MOBILE03.ad.smart.it>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Alessio,

(Cc Jie, see the b67 question at the end.)

On Mon, 14 Dec 2026 09:13:28 +0100, Alessio Ferri wrote:
> From insmod wl to wl up with bss out, some rounds of perical, and wl
> down.

Ok.

> https://github.com/aleferri/b43-next-trace-tools/tree/main/device/wl-mmio-trap
>
> Probably need some adapting for kernel 4.1, because I did it for kernel
> 4.4, but I can help you.

Thanks, I will try the ARM build. What I see in the vendor 4.1 config
for this SoC: no LPAE, KALLSYMS=y but no KALLSYMS_ALL, no MODVERSIONS,
no module signing, and STRICT_DEVMEM=y. So I can not read do_DataAbort
through /dev/mem, but the module can read it from the kernel itself
and find fsr_info and init_mm there. The CPU is a Cortex-A7, so the
A32 emulator should fit. The d11 cores are not behind PCI, both slices
sit on an embedded backplane, so I will use win_phys= with the two
slice windows. I will report back when the self-test passes.

> Not enough, I need to recreate a virtual chip that wl can drive.

Understood. Your QEMU boards are all PCI(e) today. Here wl drives the
cores directly on the SoC (BCM6755, kernel 4.1, wl with core rev 130
ucode). Would you model the SoC like your bcm4708 machine, or put the
cores behind a fake PCI device? And does the PSM interpreter already
handle the rev 130 ucode?

> Which kind of secrets your nvram contains? I plant all values on the
> fake router board for wl to read them.

MAC addresses, the WPS PIN, the admin password and the old SSIDs with
passphrases. I will replace these with dummy values and send you the
rest as it is, off-list.

> Fixed LP, N rev16, HT, added LCN, LCN40, AC rev1. Jie Feng added
> initial AX support, using some of the tools I described.

I saw b67-next in your b43-next repo, added by Jie on Dec 13. It is for
the same chip (BCM63178/BCM6755, d11 rev 130, radio 20704) and has
much more than mine (OFDMA, VASIP, radar). Jie, is this the "something
similar" you wrote about? On which board did you test it, and how does
it work today?

Upstream will not take two drivers for the same core, and I do not
want to compete with you. I would prefer to work on one driver
together. I can test b67 on my RT-AX56U and compare with brcmax, if
you tell me where the b67-bcma tree is. Then we can see what to keep
from each.

Thanks,
Wadim
