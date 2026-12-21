Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797895292;
	b=Urvj0BqYTpTYD2yQRU6pQtQV91wt9D12Y1aYfOfYOgXl1aUfhBwlAZzFCnzbHPi/KH4A
	 sF3Sb8citXK5vhQNbMoZEcg88IfLcUny4GhH668/SO36yPPhH+QRmsq2/eXOprBGrBwJ5
	 +gQvkHPrpQczWqFWy+rN/MHLgTUXBuQmMkbW2mgOpRl86FQHCNHmR8Px1LVlWQvLcQaCz
	 wlNNcO3Sh2UOd2sdKj1sHHRKvuC/MDWztO6zdIv5wYhvp2F2PJOefFRQkVPj7s7H+ngKr
	 2a0zTsepuIfc9OwdFIw4qlBrq7uh/OP414kuB4WCn2h6yKyfMpiWHeyg8sA5j9nhw/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=q7eNqcXMddl7r+Gw+MbnsgVUpKW2b8hn/HXEFSredCI=;
	b=CHedpMvOscZ3NNx7yakOs1KVj84xQEyNhQj6wmawxOpy5LvvVeto5GA89igQZLlrXr99
	 CAHacSM75BNId0RGaBkkUhr74L9ZV+y1uUQ/Sq0kNQJ5Hqzc1B9Xd9+am3LLdj33jCrva
	 +Uft4LfRN1pGwNfXEuL8h6UhSw7GRYRz6COhPbpLzhFwlXxhEEeDIFrVy0+o5oPusB1Sd
	 UqhYRrBe33X8hrhFfOetsgLtakoxBE73EnsXYMhfmXBXZeS2UHv3N9ctg2iQNM09AGFb3
	 OjCKkEWXTivLLXvvSSyLYUrX16WmNVaJMqKGgoAWgzYFFhiWv2BhH3ZsFvH2JP5OZcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p1Ch+EVB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E60BC606A338
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 23:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E60BC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p1Ch+EVB
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-48eee44b908so118506fac.1
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 15:21:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797895291; cv=none;
        d=google.com; s=arc-20260327;
        b=SNMX5DfgrCxGgTgUIZ6tlsDAQkWQEzKxsaMVyAp4Npj9mnn3nmAyJtnNsqmSr9viOd
         JOEf8mnrHHMlCMit8w2ro5Z5xtU7KRd+coV0CFiprQz6GqNHoCOvWFy9Z6Tg0yzZBmJz
         VGiqbxShYolZC6W4/SkCS71qXmKaOM2B4pw/GT4zwZySP4JTGcLQvoM8X8psi3En2ej1
         kYSMoxym3N/ArpHpYxaa0w+4z4kqqJSW94/bFRAourTVgVMKy3C9eI9YVOcp9d9ySZzi
         OQNj++0dx7YpAm2C8JRiO1q3Nu9EhmHx27WepNSpec1fjZH8QqzBMo37344X4D4uxV2h
         Ym3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=q7eNqcXMddl7r+Gw+MbnsgVUpKW2b8hn/HXEFSredCI=;
        fh=MzHdxg9TYBeUiuLk9j6wjJLCxNv6i5DMyhH3Fh5OuTM=;
        b=FF+NVN3Oxp57Nrq+EOdovy1Pa2gq1qihbZ/jU18dxR5ZZgR62febi7S5Qkpz2yrfIN
         RevAdDzaOlXA3nx/T0+J/MyFq760oAcEtL/zoh25aSVymY6V1IYTq25YwH1dCPZcaiwS
         2BgYvgDEyXnTc1RUjxnw0P3AnwTRqnYaWXD8H9AeEnzz4PU1MhXVt5zfsrOfe3JyZuke
         16bX5H/KMovkEEnaLjo/SPbvP3FRsJa5qE8TRspHkFKCCMfhM/g6Bq8XQz2AQ4hs7biS
         jJmETLmunLmRjzK0l9Mnb0DrETRl8HS2+3KU/EGdedPAe6Hu/ZsKWF7/nIhDwYKctbDO
         tqfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895291; x=1798500091; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=q7eNqcXMddl7r+Gw+MbnsgVUpKW2b8hn/HXEFSredCI=;
        b=p1Ch+EVB0qs8E8uA/Z6eFpHyYp7ephPSYaP5/ecXmic9sBHgSGVaK0BPwiFZJwInsc
         sc7ZjDfABH5IIbPkAYEHZxRKgbePomqi5PZyRKojwFW71NDfBlRqc2zGpESphJj3kfGD
         FN54or21X4WX4+UT2JLQ9tFvBZtjYla9QsbxIwZhEO26rlXgkomLdX0ZMeJFxlOqN8ER
         lTKiGfOkDw0C/JVT/wswrjvSRge9uol0XJfMP6tJxy31FQInK3bPZgkB6+FNpuTST93t
         /UAabrn0qBq5EozYEESn+i3iFLFQVitbfvsHQe+dw+f0P4F8IyEDwfZ6uXNTbC0pF91C
         X0wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895291; x=1798500091;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q7eNqcXMddl7r+Gw+MbnsgVUpKW2b8hn/HXEFSredCI=;
        b=2WrzKtl5e9bWvloxAzBlC4ZCYg2OnWIGN/L1oQzsfAT5r31cq5V1L1SRcPiwpvRJkr
         cPfHE1DDEp0DuQvR6lwafH0MFLfRvmnI+UTAi9TlnG1pmXxUMkSt0pEH8MllCZ5jlUMV
         /v2ngZFVDcmU27mrJPpHEc3R4enTew3B7AFWAJRcuUvJFLXbaU8nm5RgZ4oN8jyg1CyM
         eux4I7SRGbUTkNH8ygc0DC8X1GHT4+CZ0/YL35EQT7Tny6ouZhuSVig389PsW2R+vzVv
         bFnrjmtehJWLuNqqCY/LcnSHqsvSZmK21eEaoxPZFEA+ITGoRLoB81t/zBbHGBGA0wwh
         q+mQ==
X-Gm-Message-State: AB4q+uEKx0TSpF6wQkk5EtQrr62lVasjnbaB5bHZW46OQwvndzjf08wP
	BEiwfNUgwSC+PAYpXPueqs945z7JrPpjoyEA6+WnGu8emtr8Txung8EDtwZS1txDIjDKwgHBgeG
	bnv8JK1+WtmhglSPyoRDeXyTQE5Hi682kLLquY5148g==
X-Gm-Gg: AZFdTZfiLSj2DQplJUQMf9A//kWxxZYCMXFGKUxdvbTogC0OWdA21ZlGc9ihVa8zY+l
	grUdzXTM7cfKRUhRwsY/hDYw1oQ7RGYydDpv4gy/+SpgpX9Ly3IKU2O8X1nQJK3w7tXrqSN32J8
	zMj4CcKRWGbJ+efCB3JewBDZ5oIanLcua8ISOC0V1ZhAJt089ECVsTDar/8+1ZAZBVJLkGPgXO2
	yNW98k59p98Q8uMjY+kS0J5X65wg1mPDKgQaLXUqoFsk5HdMfJRURcD7XsLkteXtW2A0sBiwULe
	wjd/sdLhPCGrsRA54rCr1Qy3FRV2TFAunNwcM+c6wIfv2hbX1t91wLQhjsMBP3qzXx5EnNBEQdh
	9ZsGzAxFjwzywfyc4dqFVqew0teh1sZN0amhcevJ57HVFzmEgV4Fo01lbscC7/Kce9gt8ttMBON
	8dkuMHmI0Z3eXtCrEN1MGuF5pTQuUdiWiIrGI1TyTVB8XaJ+wdSda5wHkWmhAvQE3n24J8utT0
X-Received: by 2002:a05:6808:1b0a:b0:586:4b08:18b6 with SMTP id
 5614622812f47-5899c9bfa5cmr345700b6e.28.1797895290677; Mon, 21 Dec 2026
 15:21:30 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jose Noya <jnptrazo@gmail.com>
Date: Tue, 22 Dec 2026 00:21:18 +0100
X-Gm-Features: Aa3M54qJrPMQEuSFFyF7QoDiArO2OluhF8MwSf7ay5uvXVTauVd7nFiTI33-Vg0
Message-ID: <CANKUcVRb1W43TPV3-6WKoHc6KYkC2LsJomu7_8c8qHtLxy23KQ@mail.gmail.com>
Subject: amd-pstate: ASUS Ryzen 9 9900X per-core boost limits appear
 ineffective with asynchronous eCLK
To: linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello AMD P-State and Linux power management maintainers,

I would appreciate your guidance on how to diagnose a firmware/CPPC
interaction on my Ryzen 9 9900X. The BIOS Per-Core Boost Clock Limit
settings appear ineffective when booting Linux. I am aware that the
system is overclocked and undervolted, and the crash could be due to
insufficient voltage at the resulting boost frequency. My question
concerns how Linux and the firmware handle these BIOS limits.

System and configuration
- Ryzen 9 9900X (Granite Ridge, two six-core CCDs, 24 logical CPUs).
- ASUS ROG STRIX X870-F GAMING WIFI, BIOS 2503 (2026-09-18), AGESA 1.3.0.1d.
- Debian testing, 7.3.9+deb14-amd64, amd-pstate-epp active mode.
Similar symptoms experienced with other Linux distributions. A vanilla
mainline kernel has yet to be verified for this report.
- Asynchronous eCLK, BCLK1 100 MHz, CPU BCLK2 103.8 MHz.
- Per-Core Boost Clock Limit 5350 MHz on CCD0 and 5300 MHz on CCD1.
Windows reaches approximately 5553 MHz and 5501 MHz, respectively, and
has been stable with this profile over an extended period.
- Custom per-core negative Curve Optimizer, PBO PPT 130 W, TDC 100 A,
EDC 180 A, scalar 1x. Windows maximum observed Vcore approximately
1.160 V.

Observed behavior
At 100 MHz eCLK, standard Debian boots but CCD0 reaches approximately
5650 MHz and CCD1 approximately 5396 MHz under individual-core load.
The configured frequency ceilings appear ineffective. Every CPUFreq
policy reports scaling_max_freq=5662016 kHz.

At 103.8 MHz eCLK, the standard Linux boot repeatedly freezes or
encounters an early kernel failure with this particular tuned profile.
Direct EFI-stub boot, bypassing GRUB, reproduces the failure. A
photographed trace at approximately 0.39 seconds includes:

RIP: ZSTD_decompressSequences_bmi2.constprop.0+0x3b7/0xbf0
Call Trace:
 ZSTD_decompressContinue.part.0
 ZSTD_decompressContinue
 ZSTD_decompressStream
 unzstd
 unpack_to_rootfs
 do_populate_rootfs
 async_run_entry_fn
 process_one_work
 worker_thread

cpufreq.off=1 alone was insufficient. A global negative PBO boost
override of 300 MHz permits booting, but loses the intended frequency
balance between CCDs.

Firmware and Linux measurements
A diagnostic UEFI application captured CPPC MSRs and available SMU
information before loading Linux at both 100 and 103.8 MHz. These were
compared with Linux at 100 MHz:

- Microcode 0x0b40403b in both environments.
- SMU global FMAX 5650 MHz in both environments.
- CPPC_ENABLE=0 on every logical CPU pre-OS; 1 in Linux.
- CPPC maximum request pre-OS=158 on BSP core's SMT pair, 0 on
remaining threads; Linux=166 on all logical CPUs.
- CPPC nominal performance=129 in both environments.
- CPPC highest performance CCD0=216,211,216,206,201,196;
CCD1=186,191,176,181,171,166, unchanged pre-OS to Linux.
- Per-core Curve Optimizer values were readable from the SMU in both
environments. A per-core HSMP query timed out, so I have no direct
readback of ASUS's proprietary per-core frequency-limit values.

CPPC performance levels are relative units and the common Linux max
request of 166 may be normal driver normalization. The observed
frequency behavior is the concern.

Diagnostic workaround
An experimental UEFI application sets CPPC maximum request values of
156 and 155 on CCD0 and CCD1 before chainloading the same Debian
kernel. An early initramfs wrapper verifies native amd-pstate-epp
policies and applies CCD0/CCD1 scaling_max_freq limits of
5320000/5280000 kHz, respectively. It then executes normal Debian
init. Synchronous initramfs unpacking is also enabled in this
experiment, so I have not independently isolated the effect of every
parameter.

This setup boots at both 103.8 and 104.1 MHz eCLK and retains native
AMD P-State dynamic frequency scaling. Measured sequential
individual-core peak frequencies and indicative SMU Vcore:
- 100 MHz standard Linux: CCD0 ~5650 MHz, CCD1 ~5396 MHz, Vcore 1.360 V.
- 103.8 MHz experimental: CCD0 5539.4 MHz, CCD1 5482.4 MHz, Vcore 1.155 V.
- 104.1 MHz experimental: CCD0 5558.1 MHz, CCD1 5505.7 MHz, Vcore 1.155 V.

A short 15-second stress-ng matrixprod test on all 24 threads at 104.1
MHz completed with 24 passing workers and zero failures. CCD0/CCD1
averaged 5524.7/5469.7 MHz, maximum temperatures 51.8/53.1 C, maximum
PPT 123 W, maximum SMU Vcore 1.160 V. Vcore is indicative telemetry
from a community-decoded SMU PM table. This is a short functional test
only.

Questions
1. Is there a documented firmware-provided per-core boost ceiling that
Linux should observe on this platform?
2. Could a CPPC transition during boot override or bypass these
firmware settings, or is their enforcement entirely within SMU
firmware?
3. What traces or upstream-kernel tests would help distinguish these
possibilities? Can the limit be reliably enforced from the earliest
CPU initialization stage?

The raw UEFI captures, Linux CPPC register dumps, SMU telemetry and
details of the experimental boot are available on request. I would
like to help identify a supported solution that works across operating
systems and kernel upgrades.

Thank you for your time,
Jose (PoMpIs)
