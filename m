Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242360;
	b=PEplXVZEfV4IY5p33kmM5cF6754tpJV3wIC5l7F4/BxgTYcrX/cXUNHXuLKjntRoE+lA
	 HXcnPUhBD/au1IrqqJN9oY8Z4Pekeo8bHPZ9LvA2mh3Lpuir9Sy52jN6tMG8QuvxmZaDe
	 wqLPzxoACgt9/xKQ5+NjoaUWjx843+VX0hI5AEEP/8tBURkOGLLJ7w0FOg6njxUBiBoVd
	 +7fW6BnQKLbpHbtDaxwXcWMXKvLsNfVHMgsCI13dMOeKDO2pUsg/nJ/+N+uVHdRkfIvwn
	 tlZW6CwHk69EMjRY+eYwRF6ikmW/rCAIa1R95EHga0j+SlbxQV4gsCa3jIkACliuCMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HcuzSiGIZIzMz1kxvEhP4qgQwRGNg4/CGjcxLJOtbL8=;
	b=b98oS3tWONOaUO8R5ubbo27PYqoiTtwaVMdTJN9M5ycjcHCfW8bX9vq73Layx/F08vDV
	 QLcSxIwimD6+BLjHhn0QaG0oigwDbqKeUm4qua3UhesObxRoZd3AU3G0+vPTmDYDvRkwh
	 JdZj9xrqceOnFAO0aoAjYZUHLSXF352VZnMK65qIuwRPM8NVrrgTHxZwn/iYg7kQGbWMm
	 Vfygjt3hj1jMuHua74s2OiMEIer8eQhCl/pMRC7mrpZ3mc6NQeGS6/K29TU38IGvGdR8X
	 xPq1O9XSPWscVpJW2mzrnOT/p66j55MVx1lbB9DuMXJ2fHMkydGBaD7RXK3hkpvaBsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b="GNU1Ggj/";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06331606A685
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 09:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06331606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=GNU1Ggj/
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd84544573so5140305e9.0
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 01:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797242358; x=1797847158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HcuzSiGIZIzMz1kxvEhP4qgQwRGNg4/CGjcxLJOtbL8=;
        b=GNU1Ggj/fvLpfYZxJX/72buu0SdJ2gSBnAAHpB94E25xKJNcGimNFyURv/hdHlOcTH
         vFIIj+3SF8uc7oY8lIjKPQKCHOjWgqXrLoZSlu9aOGSXK13BjoYVnFURamMZygCekoAC
         w9+VVaeQwuQvKDptiBNpTFV0YnDLmtWYgw8kJQVmKG1KN08J2RP8nc85UZ1mUJ0R/s3I
         70+1vdzwDE9Nh6TaE1oCRw9hJmiXXzNDC4aILVuM1I2C11LQhdqbDrmcjpiSa9QOgV78
         y+j4VHMM8sSl88hu1cyM5f4kxzri0uqH7k3J3QS0oRnfVMBviexafhxMXsmm9s5aEo41
         kSUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242358; x=1797847158;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HcuzSiGIZIzMz1kxvEhP4qgQwRGNg4/CGjcxLJOtbL8=;
        b=dzzWBOioDaBIGUG1yTaRJP4xds6JqPlvgzNsgM9Ir4tdCRxrgb2srdMvn5BBJfxXBr
         sCrr45E0hXSbFE5dgKhojJVFaMiRag9UFPh8dM2RAJeY+QV7Ub0eIA6ao3wg714fvpxb
         uHeEMjrNZONurEYfAibHf8Xb4ohWwEvcyxOdPXzAWbIFOdDx9FmYMY5/Q3JTwZv4pyqQ
         zvQtTN5Evh1/AYhVB4upPMnkb66axJQpGQ9hDzvmO3e6carfEikbSkE2o/RUJykXVhsC
         2qWJdy8thrTYB95iQIvz0WTiETPDZYhdZ038aK2sEXkrbmCprxFQwB7q2wo+9Gr/pZDz
         xlLw==
X-Forwarded-Encrypted: i=1; AL+hErHKkTRSN5zhIEcsLiTcAraYejkpuGmUbeGXo8tBaQ7Y/XvbLOqSER7tUR99zbxgIiueUCWKFoEjpA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9yBPthiuCy6POPJ2X9GmlZXdHjPBEbQkX9ZzqQ4XUGDgH1AAgt
	n9wNr6eQYLY+xYyVJ3ZuFEeebodhUBjFF9cVQKi6LJ0JQKRxb2Nt7VHhZslkaNRNgyM=
X-Gm-Gg: AZFdTZfWHsSr3rnh8o3I4z+Z8Na8lKTJIZyVEtKX8juUplPX92QSn9a6n92wNW7KTo6
	m8Fb6IlulpZVhKdxnvnEiMKeIF3nPtFODMKQNqKsM61AWqXas5UTN7BmvCEefKnbkvMxRPMueWe
	s7ooAEOkiMRaVs7e0x6x0DExR6lJCxt9xSucVcR8ZhtdrBxNemsKgXxPq8sAPZwZqQ4B66KYeWJ
	V0lLIgSG/23H6ayE3c45mZWZWHne33/RGqJIkaixGtWRwV0MFMHQxTBOQWLKmGiw8UKiaukAZc8
	cfnho88neAWnb4FwmBF+d6BLWnUJ4/HUuhUWnHthikuBBg/WwBqQS8HV7AVxSQVaaBIK/BQKvtb
	/T0bXYKV9fsWcEJ3kh1nC/Lzeq0ht1+J0sSuToCKBga64U9oQkjie2sg5TPiEh4DaK+RrVXhhWQ
	b8Cr8UeyB5rIgyJdeJzph+D+CZEjLx9GGJUkvMSyHpoQGbHFM0Toe/SndJLSYO7froCLzauk0Ed
	bap0j6BzdUIA8qIAv+k8iJX5AwSXycLY+69QbqHuUn9iHHOjMgKd1JoBJnoYkZh0co68B1v6uVF
	ehWub1s2mMizLE0zLLXn29xSRab3fZ35R+Eyw1NW8SxhUPyhNHnUi53x8kgXbrvi+VChmcHCQ2i
	JGDVcmkjtLRB9amvE9ZnBrtjJbds=
X-Received: by 2002:a05:600c:c4a6:b0:4bd:831c:e8d1 with SMTP id 5b1f17b1804b1-4bd831cf3f6mr36477135e9.26.1797242358269;
        Mon, 14 Dec 2026 01:59:18 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm9988088f8f.21.2026.12.14.01.59.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 01:59:18 -0800 (PST)
From: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
To: Yixun Lan <dlan@kernel.org>
Cc: Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Shuwei Wu <shuwei.wu@mailbox.org>,
	Andre Heider <a.heider@gmail.com>,
	Vincent Legoll <vincent.legoll@gmail.com>,
	spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: [BUG] SpacemiT K1 (Orange Pi RV2): crashes and hangs with cpufreq-dt DVFS, stable with a single OPP
Date: Mon, 14 Dec 2026 10:59:14 +0100
Message-ID: <20261214095914.40797-1-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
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

Hi,

I am reporting crashes and silent hangs on an Orange Pi RV2 (SpacemiT K1)
that go away when the CPU frequency is fixed. Since the CPU scaling for
this board is now in mainline (k1-opp.dtsi + cpu-supply in
k1-orangepi-rv2.dts), this probably affects mainline users as well.

Caveats first:
- One board only (Orange Pi RV2, 4 GB).
- The kernel was 7.3.5 with Armbian's SpacemiT patches plus some
  out-of-tree additions (watchdog driver, Wi-Fi/BT DT nodes). However, the
  K1 clock and OPP sources were identical to current mainline (v7.4-rc6):
  drivers/clk/spacemit/{ccu-k1.c,ccu_mix.c,ccu_pll.c,ccu_ddn.c,
  ccu_common.h} and arch/riscv/boot/dts/spacemit/k1-opp.dtsi, compared
  file by file. cpufreq driver: cpufreq-dt (dt-platdev, "spacemit,k1").
  None of the Armbian patches touch drivers/clk or drivers/cpufreq.
- I have not reproduced this on v7.4-rc yet.
- Firmware: OpenSBI v1.3 (SBI implementation version 0x10003) and U-Boot
  from the Armbian image.

Symptoms (with the stock OPP table, schedutil governor):
- At boot, ~19-22 s, shortly after userspace switches the governor from
  performance to schedutil: "Unable to handle kernel paging request" on
  valid linear-map addresses (a 2M RW leaf mapping that is present),
  several CPUs faulting on their own per-CPU data, often on IRQ entry
  (add_interrupt_randomness); then "failed to stop secondary CPUs".
  Also SIGILL on a plain "bge" instruction and random userspace segfaults.
- Later, under fork/exec load or just the normal workload, a silent
  hang after 37 minutes to ~26 hours: no oops in the console log or the
  ramoops record, only the hardware watchdog resets the board.

Load used ("churn"): two loops of
  while :; do dd if=/dev/zero of=/dev/null bs=4k count=1; sleep 0.01; done
(the second with sleep 0.05), roughly 100-200 fork/exec per second; no
disk I/O.

Results (measured, same board; boot series reboot the board and check
for kernel faults ~5 min after boot; numbers are failed boots / total):

  configuration                                  failed boots  load test
  ---------------------------------------------  ------------  ---------------------
  stock OPPs, schedutil                          6/13          hang after 14.6 h (a)
  stock OPPs, schedutil, max freq 1228.8 MHz,
    buck1 fixed at 0.95 V                        -             hang after 8.2 h (b)
  stock OPPs, schedutil, all OPPs at 1.05 V      0/12          hang after 37 min
  stock OPPs, performance governor (1.6 GHz)     0/12          52 h clean
  single OPP (1.6 GHz) in the DT                 0/97          48 h clean
  single OPP, later build (c)                    0/36          24 h clean (d)

  Variations under schedutil that did NOT help (failed boots / total):
  ASID allocator disabled 5/10 (4 kernel crashes, 1 userspace segfault),
  4K-only linear map 2/4 (series stopped), CLK_IS_CRITICAL on the CPU
  clock parents 9/12, reserved-memory changes 7/12, delaying the start of
  tailscaled 8/12, removing zicbop from the DT 7/12.

(a) an earlier build of the same tree, churn load.
(b) normal workload of the board, without the synthetic load.
(c) adds an unrelated 8250 patch; same kernel config.
(d) churn load, with the Wi-Fi and Bluetooth drivers loaded.

What I infer (not proven): the problems are tied to the use of DVFS, not
to the 1.6 GHz OPP or to the voltage alone: a constant 1.05 V fixed the
boot-time faults but not the hang under load. Note that every stable
configuration ran at 1.6 GHz; I have not tested a fixed low frequency, so
frequency transitions and the low-frequency clock configuration itself
are not yet separated. I can run that test (e.g. a single 1228.8 MHz
OPP) if useful.

For comparison, the vendor kernel on the same board (Armbian "current"
6.18 SpacemiT build; its config has both CPUFREQ_DT and
SPACEMIT_K1X_CPUFREQ, I have not checked which one binds) has run the
schedutil governor with a 614.4 MHz - 1.8 GHz range since mid-November
without these faults (it has an unrelated NVMe problem after warm
reboots).

Questions:
- Is there a required sequence or errata for changing the K1 CPU cluster
  clock (the ccu_mix frequency-change/FC path) that the mainline clock
  driver does not follow yet, e.g. switching through a safe parent or
  extra delays as in the vendor driver?
- Has anyone seen this on other K1 boards (BPI-F3, Jupiter, Muse Pi)?

I can test patches on this board. Logs (boot oopses from ramoops, the
series results) are available on request.

Workaround in use: a single opp-1600000000 entry in both cluster OPP
tables (deleting the 614.4/819/1000/1228.8 MHz entries).

This investigation (running the boot series, log analysis, and drafting
this report) was done with the help of an AI coding assistant (Claude,
Anthropic); I have reviewed the content.

Thanks,
Imre
