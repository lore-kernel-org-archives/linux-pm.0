Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798579678;
	b=qOkvMAGOwAFyTRSjBTm/6JPG5stpMOybvNfnPgpA6d5pHbn0Ew0cQYzXS6wTbCgmNcSo
	 /JvPj5GvCZ2gLDU5CBejPBZJ0aPnOl5srG/QDGvHwqAY5cwnLz1opYQpQL3VlIkJ8uphU
	 xUHrabEtHCpq/YJtkB+7+LGr45y3EOz/Nv+bNKnaBonpJLOuRBQr0SPouebhoVoVU6X4i
	 UTjQCyVA+fGQBwM4txDO7ZRvet5aYUcY1kNULwayVK413GmgCuEc6Ck+/Ot4vJKdCSZmZ
	 3lgb1O0b8Vmvlcalgq222JRp0paDz7kYtA2bYLEWYIYaafOiax531RCGVZzhGWbo2JQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798579678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=ybXRhYG9C39iwsxkWjo14X5qr+kQEGXXp5/7wQx1V1Y=;
	b=ZmJ5DqjhFmDgdyy6HDs+7+7mQdqS86fI0CRp5s3ZJct8S4NeW06lQ4MW/faidZqVow0n
	 homHgs17KlMTv9bt4Xpr5oApP6aZRuLLAHufe6ocAx1evikBdKDg8etIwBBvuKCtPCn1e
	 wF0b2DkAp4wm1rLyRN5q7+ME7UHOaawuWsedZ7nBRNQQCS+6meSKId5kBvmNTufo4SZ7X
	 iMzT0+/i/qIf83AEXhFX9i4RtShk00ZN55Z8SiF2cEP7c9qu1k1AM8uL2cBmmvCkiIxwA
	 CLSC1u73/LNvQH7cwJliE32zWZIFVpryU/VFuDPzQ2ZaHQ3014Yvtp5jZeckOrDH7Xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=redleafsoft.com;
	spf=pass smtp.mailfrom=redleafsoft.com;
	dkim=pass header.d=redleafsoft.com header.i=@redleafsoft.com header.a=rsa-sha256 header.s=google header.b=WABocdf3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6509E606A31F
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 21:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6509E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=redleafsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redleafsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redleafsoft.com header.i=@redleafsoft.com header.a=rsa-sha256 header.s=google header.b=WABocdf3
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c59a1620ef2so1076175266b.1
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 13:27:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798579677; cv=none;
        d=google.com; s=arc-20260327;
        b=g+psb0rKHeXNvfYD4ZCDMiRTeqSD0izA0mNvgpxvMWxt1ZbNDCFGfooy+gLCjZf8MK
         z4x+IpfFV2dL4icKFnlwKb4lbawCohNcf2/p4Ie+QHIBPVMBYMmrBG+NeSg7Ma6Enhc4
         bMWb9eh0lYo1G2fUM+gv5INquHUe9DKtLJE/gToo9QqHiiYsgP3vRQex4hTo/AOV93ZW
         Y9OfLWmrMwK8VbDIz5fMeOUaSVl8LZU3gMVZhRpqRUlLkNzSzfeQSVdRcBu47iQTOLiN
         kEKUkchPlotZ0Iul5TwmOAdncptE843bsLNljfg0UtsAAwAoTiAcm+HVH7XCQOiCzMnI
         DoiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ybXRhYG9C39iwsxkWjo14X5qr+kQEGXXp5/7wQx1V1Y=;
        fh=MzHdxg9TYBeUiuLk9j6wjJLCxNv6i5DMyhH3Fh5OuTM=;
        b=oRuQ5/BzN42TEC2pfRs8ChtkHOzjNy0q4ML+k1Cjmfy0oRhjUjw3/5OP/U/Wdyb+nE
         6bf6VEA8J2n9AluXluxKUuaFpdJCfxnfasf0dEZvFD5Npn5mtVazw+T8nZ6B8xlGPcw/
         8Uj4m+s4gDtm2SBAV7+U5G+R/V1rlwy3U6n+cTyCwlf+agMgvJOaZ9dg60b6xnxPNgvZ
         YZCRkxlqWear5wDyLQ5T8W/FAPUAQZ/uwMRy6GmjL+A81Blsc7nkgbpNURnvUfOm+Jph
         V3auV5LMrO4FHDH1xTu9LvdqjOhPopTctEwdeQWB3zBy4tSwNI0jN9CEDxDaaTcgI3kC
         m57w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redleafsoft.com; s=google; t=1798579677; x=1799184477; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ybXRhYG9C39iwsxkWjo14X5qr+kQEGXXp5/7wQx1V1Y=;
        b=WABocdf3RS/fJPAMk/MYym32S8dWL7qXiR/Hc7+Y0jOEG4ang097RIqGULHj23HUaH
         VcuNXZ6x4ntZ4NQMijWlggLTQnDSOw3/ZlAH9xb/wpnQotdMLn7eYoUPdCdDOBfXQu1U
         eH37TFCSOTXT+WJhxbMY9WZT+uTDs+fOSinxs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798579677; x=1799184477;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ybXRhYG9C39iwsxkWjo14X5qr+kQEGXXp5/7wQx1V1Y=;
        b=SEk69o0AYlTXgge0q/BiaaztpPSYAyvDGTxSSBXU/6pVP9fMgK/L3alpPhqOpC35nC
         vC3oZGqEh61ChpmbpfI9rzuz7DcvMm3L1WoYxGBS+aNmpLHx2FB21zRs/BRuWbIOKqwo
         Ek7by1eEsC6ADOWeUYBgM6Hzs00X21wTSnmcyzBX4m7VyjXFzWmiQ97jbL16nGMmWoRw
         F+RF1ILi32LPyDsr2Rodv7ID067phptOQ+PaOZLIB1+OE3lNbuEovQq98vryfNaY8Wdp
         H2zlEzoaZKNeqNfI7bALA08Tjl6w4GL0Txr6227/lgh4z9Fau5rHnicCCOkBwUj1PoYH
         SdDA==
X-Gm-Message-State: AB4q+uGygRON5w3wvPDMaWGsoGfH8aM6R4zbG/DsZxNtA1+Z6fY0KeGo
	Rp4ctqLPcCcS/0UY5g5Z7YALsHujcIlYu+e4b3oJ0acggDEFMFiNhLwYYisE9za6L8GqX+5HbI0
	CSWLedpYiH/xwdHdfLqPGXw8evKmGj9ojjcxE2X+IcdknbyxRzfFbidTjyw==
X-Gm-Gg: AZFdTZeDncAnfLGt0gQrsJ1+vS+78Yka8IWCKDND1h9VwEDZsUY4h9BqNH9FnzSURkk
	4yjAZUN9hxKPr8xTZzzqQcO3NfvgYv5KYT6fzyMeocfpWlNGeCDiYIiR8yMJ0Nkbw6SKcsINWoa
	TkMslpWR5CA6LgI/RKjLdscqIEZs7HNo/vQWVpkortbduyex/wOkh+g19LYd1utw/qiWS0grPom
	ww8+YgzaYi9VQLqA6EK/gi61vDOpFATRLPLj4UMNx2dTrVAF34dcBHcJOhTCtSoLzoxQkE//6bV
	XwfCXbDSpaeSE+CGpyGqUK1f25QO4YngMuRlskkGK94J8GnyABIlmAVmAHYvNuj1qPw87uj0L+N
	kTkKReaihWCQnu0O4NyC1YiHeFVRGwrsz98Mhy7ZzEcB1Gv5SeS+hQQgAWhUDItJ7aPLfLkacan
	LV9/bUtstYfv7eNfOACo7k7UQiEQRXf7z+kaehig==
X-Received: by 2002:a17:907:9281:b0:c55:455d:18d1 with SMTP id
 a640c23a62f3a-c59ea80eea6mr1483154166b.35.1798579676543; Tue, 29 Dec 2026
 13:27:56 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Sergei Serdyuk <sergei@redleafsoft.com>
Date: Tue, 29 Dec 2026 16:27:39 -0500
X-Gm-Features: Aa3M54qW0AX719QpgsqBsuIMwqsXJqWCSSkye5nBEjAumsW7cDopCb18RH3iDqo
Message-ID: <CABb-vWECfpvExH0DWazcAfdSm4nac5UjNR1P+AcagOMSY4asMw@mail.gmail.com>
Subject: [BUG] cpufreq: amd-pstate: Ryzen 7 5800U stuck at 1.9 GHz until s2idle
To: linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Huang Rui, Mario and linux-pm,

I've been troubleshooting a reproducible CPU frequency scaling issue
on my HP Pavilion Aero with an AMD Ryzen 7 5800U. I've used Chatgpt to
suggest tweaks and experiments, and, after all failed, to compose this
report.

When using amd-pstate, the processor appears to be restricted to its
nominal frequency of 1.9 GHz after boot, regardless of workload,
governor or power source.

A single successful suspend-to-idle cycle restores normal boost
behavior until the next reboot.

Booting with amd_pstate=disable also restores normal boost immediately,
without requiring suspend/resume.

Hardware and software
---------------------

Laptop: HP Pavilion Aero 13-be0xxx
Product SKU: 3K1S7AV
Motherboard: 8916
CPU: AMD Ryzen 7 5800U (Cezanne), 8 cores / 16 threads
CPU family: 25, model: 80, stepping: 0
BIOS: AMI F.18 (also reproduced with F.12)
EC firmware: 79.31
OS: Linux Mint 22 (Ubuntu 24.04 base)
Kernel: 7.0.0-56-generic (Ubuntu HWE)
Also reproduced on: 6.8.0-155-generic
Secure Boot: enabled
Suspend mode: s2idle

I have not yet tested an upstream mainline kernel.

Steps to reproduce
------------------

1. Boot with amd-pstate active, without suspending the laptop.

2. Set the performance governor:

   sudo cpupower frequency-set -g performance

3. Run a single-threaded workload pinned to CPU 2:

   sudo turbostat --quiet --cpu 2 \
     --show CPU,Busy%,Bzy_MHz,PkgWatt \
     taskset -c 2 timeout 5s yes >/dev/null

4. Suspend the laptop using systemctl suspend, wake it, and repeat
   the benchmark.

5. For comparison, boot with amd_pstate=disable and repeat the
   benchmark using acpi-cpufreq.

Expected behavior
-----------------

The CPU should be able to boost above its nominal frequency under
load immediately after boot, subject to thermal and power limits.

Observed behavior
-----------------

Representative single-threaded benchmark results, with CPU 2
at approximately 100% utilization:

Driver / mode                       Bzy_MHz
-------------------------------------------
amd-pstate active, after boot          1898
amd-pstate passive                    1793
amd-pstate guided                     1741
amd-pstate active, after s2idle        4357
acpi-cpufreq, schedutil                3970
acpi-cpufreq, performance              3825

The problem persists across cold boots and warm reboots, on AC
and battery power, and with TLP disabled.

Updating the BIOS from F.12 to F.18 did not resolve the issue.

CPPC configuration
------------------

With amd-pstate active, cpupower reports:

  Highest Performance: 166
  Nominal Performance: 70
  Lowest Non-linear Performance: 41
  Lowest Performance: 15
  Maximum Frequency: 4.51 GHz
  Nominal Frequency: 1.90 GHz

The scaling governor and EPP are both set to performance.

Reading MSR_AMD_CPPC_REQ (0xc00102b3) on CPU 2 returned:

  Maximum performance: 166
  Minimum performance: 70
  Desired performance: 0
  Energy performance preference: 0

These values were identical before and after suspend on kernel 6.8.

Core Performance Boost discrepancy
----------------------------------

On kernel 7.0 with amd-pstate active:

  /sys/devices/system/cpu/cpufreq/boost = 1

However, the individual CPU boost attributes show:

  CPU 0:      1
  CPUs 1-15:  0

Reading the CPB disable bit directly:

  sudo modprobe msr
  sudo rdmsr -a -f 25:25 0xc0010015

Returns:

  CPU 0:      0
  CPUs 1-15:  1

Even CPU 0 remains capped at 1896 MHz under a pinned workload.

Attempting to enable boost individually:

  echo 1 | sudo tee /sys/devices/system/cpu/cpu2/cpufreq/boost

Returns:

  Invalid argument

Toggling the global boost attribute off and back on does not
change the individual boost attributes or restore performance.

Interestingly, after a successful s2idle cycle, the CPU boosts
normally even though the CPB disable bits and individual boost
attributes remain unchanged.

When booting with amd_pstate=disable and using acpi-cpufreq,
all 16 CPB disable bits read zero and boost works immediately.

Suspend/resume investigation
----------------------------

I also tested the kernel power management debug stages using
/sys/power/pm_test with s2idle selected.

Results:

Test                                Bzy_MHz
-------------------------------------------
Fresh boot                             1899
pm_test freezer                        1904
pm_test devices                        1729
pm_test platform                       1897
Actual freeze/resume                   4029

For the actual suspend test, I used:

  echo none | sudo tee /sys/power/pm_test
  echo freeze | sudo tee /sys/power/state

This bypasses the normal systemd sleep hooks.

After resuming:

  cat /sys/power/suspend_stats/last_hw_sleep

Returned 21733520 microseconds.

During the simulated platform test, the kernel logged:

  amd_pmc AMDI0005:00: Last suspend didn't reach deepest state

A short RTC-triggered suspend that failed to reach hardware sleep
also failed to restore boost.

This suggests that the recovery is associated with actual hardware
sleep entry or exit, rather than simply executing device driver
suspend/resume callbacks.

Additional observations
-----------------------

- Switching between active and passive modes at runtime does not
  restore boost.
- Booting directly into guided mode does not resolve the issue.
- Both kernel 6.8 and 7.0 exhibit the same behavior.
- The problem occurs at normal CPU temperatures as well.
- No direct writes to CPU MSRs were performed.

Questions
---------

Could amd_pstate_init_boost_support() be interpreting an inconsistent
initial HWCR CPB disable state as a lack of boost support on the
secondary logical CPUs?

Is there a reason why acpi-cpufreq appears to synchronize the CPB
state successfully across all CPUs while amd-pstate does not?

I'm also curious why a successful S0i3 transition restores normal
boost behavior without changing the observed HWCR CPB disable bits.

I would prefer to continue using amd-pstate-epp for its finer-grained
performance and energy management capabilities.

I'm happy to collect additional traces, test a mainline kernel,
provide register dumps or test proposed patches.

Please let me know what additional diagnostics would be useful.

Thanks,
Sergei
