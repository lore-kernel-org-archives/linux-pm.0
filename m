Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339874;
	b=Y6qojjJTUyY05mUiSjGlmSAB6qIV8SR6PXFpxcZc+A3UxBy0byfCJXQZLYkF922dKxNj
	 V0sJ09r/6bYFXUfnVmorjBjw8pXUdIJgs3H+4XtF1r255id9ck2+AIL1UEX9Ur5CvlkyY
	 WLVLDVgnzktb04ewNgq69NR7QYNmk3irD9s3y/JP4Z4YknshevQFOFWovUKByHgAxIWj0
	 5lKvCBS95gLRUsTzhT4bl71NRD7v/4dWfEW5DxaQSiXWsLNcSTeTXQaq+1gz6lC4wn18d
	 YbWMoMXiubopKy9wF+/rUrbSOf52IdoDxL269uLkPII3Tpb3WHVvHlpF+yQpWkUsamQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339874;
	h=DMARC-Filter:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-MBO-RS-ID:X-MBO-RS-META;
	bh=qWewW76D49hmWr4rdTo55dmP3j5RS7qyJ6TIwD8PI60=;
	b=mknpQyK+HiW/73Q6PFrNe9LFiqBohwYOEc9/eVbzNPUlO1exkzEa6gqXN5QyxwJf+vjy
	 znomFXj36kE/TpYullYe9lZamyr4xqQb6cIR1m3nAiOzylGsSs3l+/DZYyR0QQeDBVu9F
	 hWo1iHLo+jGf7vzQ1DOB4vwJq3DS7A79jNRV29VINT2FtMeSeFkhRIGqOdcLkW8kJzQkY
	 4M+lBzkKVKlMe3+RMUAR5URybZR3v09sjwVmN+mRqd5xPn6LLah3vwIthHtKhxbRQDqhr
	 z+N6Znv0SufhPcOxuWIgm05CI7HYySRE26Xddr6uCgmiWRRXZwTn+Ttd9Y/S1hOON5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ypePDVkL;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327AA606A32D;
	Tue, 15 Dec 2026 13:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 327AA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ypePDVkL
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jpchD2Nh9zKsY6;
	Tue, 15 Dec 2026 14:04:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797339868;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qWewW76D49hmWr4rdTo55dmP3j5RS7qyJ6TIwD8PI60=;
	b=ypePDVkLWpHvkbg4Mv9kxyqwWLuawEzcM6Q34HU4LPl7wxVVbw5J/LvzGzdHwCvYDBuWkA
	vZzmS4ifBiHRB7ehCwz5P75KegT5zJDVzNyiib/bP3guSC76G7+ywy69serExtWo47OQXN
	XjtxSliz/TuLf2myJ34OQwNJnJxtrvZrT+LoCmBTOUTzSRc/e8uUBUpOrk7uUqvCMa26qa
	zpIg8PDnWjHsNRx7qCkHJmRxBncjM4sALC/ZYB9fvHz0YOP4P5mAZRDqVzUR9/3TorrM0g
	3K+VwP28vYtq212ZNTNMAtzaHZXW9QWfF5gRmfqS8lmXcnwojJKd0l9AtHH58w==
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 21:04:13 +0800
Message-Id: <DNLBSXQNSW9X.LKB8L9DCKZ8P@mailbox.org>
Cc: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>, "Shuwei Wu"
 <shuwei.wu@mailbox.org>, "Andre Heider" <a.heider@gmail.com>, "Vincent
 Legoll" <vincent.legoll@gmail.com>, <spacemit@lists.linux.dev>,
 <linux-riscv@lists.infradead.org>, <linux-pm@vger.kernel.org>,
 <linux-clk@vger.kernel.org>
Subject: Re: [BUG] SpacemiT K1 (Orange Pi RV2): crashes and hangs with
 cpufreq-dt DVFS, stable with a single OPP
From: "Shuwei Wu" <shuwei.wu@mailbox.org>
To: =?utf-8?q?Imre_V=C3=A1radi?= <varadi@v-m.hu>, "Yixun Lan"
 <dlan@kernel.org>
X-Mailer: aerc 0.21.0
References: <20261214095908.40719-1-varadi@v-m.hu>
In-Reply-To: <20261214095908.40719-1-varadi@v-m.hu>
X-MBO-RS-ID: d70928c60be52627c03
X-MBO-RS-META: 3e6h9xa43ean1kcg7n4wphxf8khppz9g

Hi Imre,

Thanks for pointing this out.

On Mon Dec 14, 2026 at 5:59 PM CST, Imre V=C3=A1radi wrote:
> Hi,
>
> I am reporting crashes and silent hangs on an Orange Pi RV2 (SpacemiT K1)
> that go away when the CPU frequency is fixed. Since the CPU scaling for
> this board is now in mainline (k1-opp.dtsi + cpu-supply in
> k1-orangepi-rv2.dts), this probably affects mainline users as well.
>
> Caveats first:
> - One board only (Orange Pi RV2, 4 GB).
> - The kernel was 7.3.5 with Armbian's SpacemiT patches plus some
>   out-of-tree additions (watchdog driver, Wi-Fi/BT DT nodes). However, th=
e
>   K1 clock and OPP sources were identical to current mainline (v7.4-rc6):
>   drivers/clk/spacemit/{ccu-k1.c,ccu_mix.c,ccu_pll.c,ccu_ddn.c,
>   ccu_common.h} and arch/riscv/boot/dts/spacemit/k1-opp.dtsi, compared
>   file by file. cpufreq driver: cpufreq-dt (dt-platdev, "spacemit,k1").
>   None of the Armbian patches touch drivers/clk or drivers/cpufreq.
> - I have not reproduced this on v7.4-rc yet.
> - Firmware: OpenSBI v1.3 (SBI implementation version 0x10003) and U-Boot
>   from the Armbian image.
>
> Symptoms (with the stock OPP table, schedutil governor):
> - At boot, ~19-22 s, shortly after userspace switches the governor from
>   performance to schedutil: "Unable to handle kernel paging request" on
>   valid linear-map addresses (a 2M RW leaf mapping that is present),
>   several CPUs faulting on their own per-CPU data, often on IRQ entry
>   (add_interrupt_randomness); then "failed to stop secondary CPUs".
>   Also SIGILL on a plain "bge" instruction and random userspace segfaults=
.

I was able to reproduce a similar issue on my OrangePi-RV2 running
mainline v7.4-rc6.

As Natanael pointed out in [1], both CPU clusters share the same regulator,
but neither has registered its initial voltage requirement at boot.
Scaling down one cluster can lower the supply voltage below what the other
cluster stiil requires.

I have posted a patch series [2] to address this issue.
With the patches applied, I could no longer reproduce the crash in 15
test runs.

[1] https://lore.kernel.org/spacemit/20261111130430.10359-1-ncopa@alpinelin=
ux.org/
[2] https://lore.kernel.org/spacemit/20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-=
a0a03cd70564@mailbox.org/

> - Later, under fork/exec load or just the normal workload, a silent
>   hang after 37 minutes to ~26 hours: no oops in the console log or the
>   ramoops record, only the hardware watchdog resets the board.

I have been testing this on my RV2 with the patches for 3h so far,
but haven't been able to reproduce the hang yet.

I'll extend the test duration and try to help resolve this issue.

>
> Load used ("churn"): two loops of
>   while :; do dd if=3D/dev/zero of=3D/dev/null bs=3D4k count=3D1; sleep 0=
.01; done
> (the second with sleep 0.05), roughly 100-200 fork/exec per second; no
> disk I/O.
>
> Results (measured, same board; boot series reboot the board and check
> for kernel faults ~5 min after boot; numbers are failed boots / total):
>
>   configuration                                  failed boots  load test
>   ---------------------------------------------  ------------  ----------=
-----------
>   stock OPPs, schedutil                          6/13          hang after=
 14.6 h (a)
>   stock OPPs, schedutil, max freq 1228.8 MHz,
>     buck1 fixed at 0.95 V                        -             hang after=
 8.2 h (b)
>   stock OPPs, schedutil, all OPPs at 1.05 V      0/12          hang after=
 37 min
>   stock OPPs, performance governor (1.6 GHz)     0/12          52 h clean
>   single OPP (1.6 GHz) in the DT                 0/97          48 h clean
>   single OPP, later build (c)                    0/36          24 h clean=
 (d)
>
>   Variations under schedutil that did NOT help (failed boots / total):
>   ASID allocator disabled 5/10 (4 kernel crashes, 1 userspace segfault),
>   4K-only linear map 2/4 (series stopped), CLK_IS_CRITICAL on the CPU
>   clock parents 9/12, reserved-memory changes 7/12, delaying the start of
>   tailscaled 8/12, removing zicbop from the DT 7/12.
>
> (a) an earlier build of the same tree, churn load.
> (b) normal workload of the board, without the synthetic load.
> (c) adds an unrelated 8250 patch; same kernel config.
> (d) churn load, with the Wi-Fi and Bluetooth drivers loaded.
>
> What I infer (not proven): the problems are tied to the use of DVFS, not
> to the 1.6 GHz OPP or to the voltage alone: a constant 1.05 V fixed the
> boot-time faults but not the hang under load. Note that every stable
> configuration ran at 1.6 GHz; I have not tested a fixed low frequency, so
> frequency transitions and the low-frequency clock configuration itself
> are not yet separated. I can run that test (e.g. a single 1228.8 MHz
> OPP) if useful.
>
> For comparison, the vendor kernel on the same board (Armbian "current"
> 6.18 SpacemiT build; its config has both CPUFREQ_DT and
> SPACEMIT_K1X_CPUFREQ, I have not checked which one binds) has run the
> schedutil governor with a 614.4 MHz - 1.8 GHz range since mid-November
> without these faults (it has an unrelated NVMe problem after warm
> reboots).
>
> Questions:
> - Is there a required sequence or errata for changing the K1 CPU cluster
>   clock (the ccu_mix frequency-change/FC path) that the mainline clock
>   driver does not follow yet, e.g. switching through a safe parent or
>   extra delays as in the vendor driver?
> - Has anyone seen this on other K1 boards (BPI-F3, Jupiter, Muse Pi)?
>
> I can test patches on this board. Logs (boot oopses from ramoops, the
> series results) are available on request.
>
> Workaround in use: a single opp-1600000000 entry in both cluster OPP
> tables (deleting the 614.4/819/1000/1228.8 MHz entries).
>
> This investigation (running the boot series, log analysis, and drafting
> this report) was done with the help of an AI coding assistant (Claude,
> Anthropic); I have reviewed the content.
>
> Thanks,
> Imre

--=20
Best regards,
Shuwei Wu
