Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798590408;
	b=FGtaU8pYQ4NudVNHKOFQnRGEoFQALoKmFpJnhaT2RwXOTEuYY0LQycL2/zwGHSpgNL3y
	 xlP2E6z7mdJRwDw+1I1PjHlzrg+q4bwu9ctW3sg+/wAssYO03yBoRAZxiMd3LQugenDxG
	 hUcIn6aBbHlFK/FbWjprMqISnOQgQeckpflvoPnFAl0T8XLI7bZ7uxlF8/jK3xju/w4WG
	 hZvs6nLZ4bRQZozmGt4mwzHRIvMwn6AU7cwpB98sddR5IXFSq89pnNmM2oLj10icjX63M
	 0z1tO9Vsvug1tH98NK+wkW5U4yzpTBHJBTtrLBv/tE0HvlHr8ozm35utNu1lNTxlfDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Qk2QNlTecbNCOp/0HYf6lmM+51gYx3WyCJbAasjzfkQ=;
	b=TDtN4sZlM6IglxSieYRbG2tLr3Z7TNq64G1N9ksikKHOJtkmwe/fA9PcVd2oqQ+jAzZb
	 lT+ez1qECZDuc7QHo8Ewn7Q7frc4J1Cc+XapdZgjDDEQn+DsMOmWj4Qm3H8pmm17B8DBn
	 10LXpH7mTk1S8CEBn44dcPzCghm1UVSOmo60gN8V1il5riCqpHPe1FAhHjxElcphgG7rz
	 UgzDhe1wzS6Fxy/mklwDJxHaAcwihDxj8MI22RVCnaQAg3nMihONh0sp0mFyv9xRsO4Sm
	 vvM12MN0gpa6zLKK6+3AF+A+ku460JE0Qxqv3Eg/QtotIE+S15uIXAXCwFtw1OXMR+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=redleafsoft.com;
	spf=pass smtp.mailfrom=redleafsoft.com;
	dkim=pass header.d=redleafsoft.com header.i=@redleafsoft.com header.a=rsa-sha256 header.s=google header.b=H6xaCBLC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0ACE606A31F
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 00:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0ACE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=redleafsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redleafsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redleafsoft.com header.i=@redleafsoft.com header.a=rsa-sha256 header.s=google header.b=H6xaCBLC
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5a7fbba3ecso115437366b.3
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 16:26:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798590406; cv=none;
        d=google.com; s=arc-20260327;
        b=gPvdZz6SLP1EK6ORBEau81M98XZSQZ5nc7i18RpxAUR4+5ZtyVjYwEyASP8R3qW1py
         i6rKx3AwosPTtoca9iCOrYZlJGuOavrYFZ7ND1Yvfrunf2kkWhbHIUeghycX0LOtt6kh
         wlaU+q3yM1foCADzMwAHxD2DmCz4M2RsfMkDGivSAmMRm5zqvPT+7trPkXt5gtx8RENT
         /lVwwO5szDy2nyYYpH0DELoRHDQH7bRe+mhoZz+0G4w7gr4OKtBRVkRpodTMMOISfTA9
         csfczUnVq0bTD0F2upstevhI3pPdiLPyrKVziRK9IswcSas6fBUfkprnNMZFHQq9RNve
         rGaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qk2QNlTecbNCOp/0HYf6lmM+51gYx3WyCJbAasjzfkQ=;
        fh=pmtIkncctbagMUD44tR5TB+fD85dYTL+BsrGGqCQ6/I=;
        b=pFSqdziVt94xtqFUcrT7l8OgOvECVvPkyGhdQYoA26OJIBaw/oZpX/snqQzwA2SY7X
         iYdVOSfADyZ4lHP/hcuYcbTvZBNJ1Ve0FtV6eA52dRoTV3QTotCgEqG3R98CJd/1qW0r
         uo0njR4DbfkyqfIJOAMfCvOHTL6wYSQ9FOZzPmUbP54dYIxRm7vR4R9MRl03XlL5bZN3
         SFelwuTDFRJbUX9+j+bbWMx4gptkVXPqbRnpyr+ijdDsAU5biIHpQwhy/M6MzqkyY63M
         hJZSZKjkHgmEIcflpjXnLLDpGB4fgDHoBsoEA8h3WvpFJdtFqmqXP5jZuSgBcN7/yKUm
         RPvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redleafsoft.com; s=google; t=1798590406; x=1799195206; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qk2QNlTecbNCOp/0HYf6lmM+51gYx3WyCJbAasjzfkQ=;
        b=H6xaCBLCxREbqbTdE8odUYMifVku506I7wkloov3et0hgsyVHcNz57ODBxg2RlforY
         OK+m/NZBbmKEX6ZG0q9Nu+4ln8kv/nKA8Hjd9Mkav3eaweCiAbOd6j0pM+bm/swVJ8xr
         XdKoFAPMfK1S7GVSU3jioc8PgiDMBE8cdGLBM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798590406; x=1799195206;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qk2QNlTecbNCOp/0HYf6lmM+51gYx3WyCJbAasjzfkQ=;
        b=GMpGan7oipD5sUaP2c9Jc3xZOFJn38hL2ul4BFp8hQ+YOPiK8DvLvEe5gGu/sZR2NK
         IVo/zGS9Y2p1q/NzApqWtEnS0fT55YPSFYOHK3DtQEprCNQ/xnA9P8j0SVX+gztpCpST
         WFluh48Fs5b+Nufe9If5hqw731uwdhbpZEjgUqVXle/aC+pFE34/tFW7xF64Bp9Owv/u
         SVea63w1kVei1ANG4komqUzUSD/VexgbSgIibzpeKrzsEAgZ5bLeT62sBUxPi4G/SG2U
         MEukI3sp2o6jh9FyQOXF71Dw1TMBbjtTva/Q7/udDlYnoJ65dFAOJ1YtSAMZ/91r3DRh
         pVQA==
X-Gm-Message-State: AB4q+uFRTA+rf5QspmdMSDV6M+m02BmU7AedRw4BOeGKtp2iKyyd9R4S
	C9gzQjD/tW8Am4x6GHB2ULJ5mwg49h5AG5W9yPKYJxbLTZjbwHzkY2sv+WtQ5FutNHTmxLntFPR
	a64DXxdi5gwfgF8KPStguin/LhNk9W1Dfec3BL4YWPqEKskrL8wsltuYVDA==
X-Gm-Gg: AZFdTZeEeweFyk6dXP9JwPGWi5FmHtscBjvpoVo1M/u9AqytLXH/htno2xpFTZn7WPf
	FnQfWrLOQWDljXtlGIzRF4rakvbAWd6KeiiG2cymW3REMOgGX23FGwwnRYXRfrDYdqGLMGF9LLk
	U7kKTIv0rQP45TxEGu/KT1mzKJO0hzYVeEJjQXGvX0XPFNjICI0aWfB/q68u5XD5f1RFm7Ip4cX
	aXZ4BLKtjyuC7XuGzpO2F38FO5I4doBUII12TpH/ZSUFSX9DJjcOt1hXHQTXaf1lh6gXFwCqpe6
	C+bJsyl0brUQ6EWesthTre3Xq1Gk5in450TRUNY3aHHO/KfX/QUAgdQ4vddjbeeK+Y/fmRcqAix
	P+7iEfvXdVIQ12JF8BWQ2kzhV/1xY5/KAIfoCU2DG9k4uEXgaCnr3IV98ZXrGz/E3TJFix+uo6y
	Nz9DEUBcmP9HsZ2krOKUpMTKK9IN3ZxuOhHKf/EQ==
X-Received: by 2002:a17:906:4fd0:b0:c41:285a:46a9 with SMTP id
 a640c23a62f3a-c59ea9475ffmr1432487066b.46.1798590405614; Tue, 29 Dec 2026
 16:26:45 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABb-vWECfpvExH0DWazcAfdSm4nac5UjNR1P+AcagOMSY4asMw@mail.gmail.com>
 <db9a0545-adb0-4f8f-a250-2368a6eaca3a@kernel.org>
In-Reply-To: <db9a0545-adb0-4f8f-a250-2368a6eaca3a@kernel.org>
From: Sergei Serdyuk <sergei@redleafsoft.com>
Date: Tue, 29 Dec 2026 19:26:29 -0500
X-Gm-Features: Aa3M54phKvAjJCSWwumAV5Sf8-_ng3Cu-FXatjjlJtkBDHqLnmgOBaYyrBnZ32o
Message-ID: <CABb-vWHpOpHbsCYhag2rXSqo8-PPSk9wfhJLh-RNVf1sPCt6xg@mail.gmail.com>
Subject: Re: [BUG] cpufreq: amd-pstate: Ryzen 7 5800U stuck at 1.9 GHz until s2idle
To: Mario Limonciello <superm1@kernel.org>
Cc: linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

I tested the Ubuntu mainline v7.4 build you suggested:

https://kernel.ubuntu.com/mainline/v7.4/

The issue does NOT reproduce in this test.

I booted a separate minimal Ubuntu userspace from USB on the same
physical laptop, with amd_pstate=3Dactive.

Kernel: 7.4.0-070400-generic
BIOS: F.18
Microcode: 0x0a500014
Driver: amd-pstate-epp
Governor: powersave
Power source: AC
Secure Boot: disabled for this test

Before suspend:

  scaling_max_freq: 4508086
  boost: 1

  CPU   Busy%   Bzy_MHz   PkgWatt
  2     99.95   4430      22.44

After suspend/resume:

  CPU   Busy%   Bzy_MHz   PkgWatt
  2     100.00  4433      21.13

Most interestingly, reading HWCR bit 25 immediately after boot:

  rdmsr -a -f 25:25 0xc0010015 | sort | uniq -c

returns:

  16 0

All 16 logical CPUs have the CPB disable bit cleared, both before
and after suspend.

On Ubuntu's 7.0.0-56-generic kernel with amd-pstate active, CPU 0
had this bit cleared while CPUs 1-15 had it set, and effective
frequency was limited to approximately 1.9 GHz until suspend/resume.

The original ACPI BIOS errors are still present on 7.4, despite
boost working correctly.

Since this test used a separate minimal userspace, I cannot yet
conclusively attribute the improvement to a kernel change alone.

Are you aware of any changes between 7.0 and 7.4 that might explain
the different CPB initialization behavior?

I can test intermediate mainline versions or run additional
diagnostics if that would help identify the relevant change
and potentially facilitate a stable kernel backport.

Thanks,
Sergei


On Tue, Dec 29, 2026 at 5:18=E2=80=AFPM Mario Limonciello <superm1@kernel.o=
rg> wrote:
>
>
>
> On 12/29/26 15:27, Sergei Serdyuk wrote:
> > Hi Huang Rui, Mario and linux-pm,
> >
> > I've been troubleshooting a reproducible CPU frequency scaling issue
> > on my HP Pavilion Aero with an AMD Ryzen 7 5800U. I've used Chatgpt to
> > suggest tweaks and experiments, and, after all failed, to compose this
> > report.
> >
> > When using amd-pstate, the processor appears to be restricted to its
> > nominal frequency of 1.9 GHz after boot, regardless of workload,
> > governor or power source.
> >
> > A single successful suspend-to-idle cycle restores normal boost
> > behavior until the next reboot.
> >
> > Booting with amd_pstate=3Ddisable also restores normal boost immediatel=
y,
> > without requiring suspend/resume.
> >
> > Hardware and software
> > ---------------------
> >
> > Laptop: HP Pavilion Aero 13-be0xxx
> > Product SKU: 3K1S7AV
> > Motherboard: 8916
> > CPU: AMD Ryzen 7 5800U (Cezanne), 8 cores / 16 threads
> > CPU family: 25, model: 80, stepping: 0
> > BIOS: AMI F.18 (also reproduced with F.12)
> > EC firmware: 79.31
> > OS: Linux Mint 22 (Ubuntu 24.04 base)
> > Kernel: 7.0.0-56-generic (Ubuntu HWE)
> > Also reproduced on: 6.8.0-155-generic
> > Secure Boot: enabled
> > Suspend mode: s2idle
> >
> > I have not yet tested an upstream mainline kernel.
> >
> > Steps to reproduce
> > ------------------
> >
> > 1. Boot with amd-pstate active, without suspending the laptop.
> >
> > 2. Set the performance governor:
> >
> >     sudo cpupower frequency-set -g performance
> >
> > 3. Run a single-threaded workload pinned to CPU 2:
> >
> >     sudo turbostat --quiet --cpu 2 \
> >       --show CPU,Busy%,Bzy_MHz,PkgWatt \
> >       taskset -c 2 timeout 5s yes >/dev/null
> >
> > 4. Suspend the laptop using systemctl suspend, wake it, and repeat
> >     the benchmark.
> >
> > 5. For comparison, boot with amd_pstate=3Ddisable and repeat the
> >     benchmark using acpi-cpufreq.
> >
> > Expected behavior
> > -----------------
> >
> > The CPU should be able to boost above its nominal frequency under
> > load immediately after boot, subject to thermal and power limits.
> >
> > Observed behavior
> > -----------------
> >
> > Representative single-threaded benchmark results, with CPU 2
> > at approximately 100% utilization:
> >
> > Driver / mode                       Bzy_MHz
> > -------------------------------------------
> > amd-pstate active, after boot          1898
> > amd-pstate passive                    1793
> > amd-pstate guided                     1741
> > amd-pstate active, after s2idle        4357
> > acpi-cpufreq, schedutil                3970
> > acpi-cpufreq, performance              3825
> >
> > The problem persists across cold boots and warm reboots, on AC
> > and battery power, and with TLP disabled.
> >
> > Updating the BIOS from F.12 to F.18 did not resolve the issue.
> >
> > CPPC configuration
> > ------------------
> >
> > With amd-pstate active, cpupower reports:
> >
> >    Highest Performance: 166
> >    Nominal Performance: 70
> >    Lowest Non-linear Performance: 41
> >    Lowest Performance: 15
> >    Maximum Frequency: 4.51 GHz
> >    Nominal Frequency: 1.90 GHz
> >
> > The scaling governor and EPP are both set to performance.
> >
> > Reading MSR_AMD_CPPC_REQ (0xc00102b3) on CPU 2 returned:
> >
> >    Maximum performance: 166
> >    Minimum performance: 70
> >    Desired performance: 0
> >    Energy performance preference: 0
> >
> > These values were identical before and after suspend on kernel 6.8.
> >
> > Core Performance Boost discrepancy
> > ----------------------------------
> >
> > On kernel 7.0 with amd-pstate active:
> >
> >    /sys/devices/system/cpu/cpufreq/boost =3D 1
> >
> > However, the individual CPU boost attributes show:
> >
> >    CPU 0:      1
> >    CPUs 1-15:  0
> >
> > Reading the CPB disable bit directly:
> >
> >    sudo modprobe msr
> >    sudo rdmsr -a -f 25:25 0xc0010015
> >
> > Returns:
> >
> >    CPU 0:      0
> >    CPUs 1-15:  1
> >
> > Even CPU 0 remains capped at 1896 MHz under a pinned workload.
> >
> > Attempting to enable boost individually:
> >
> >    echo 1 | sudo tee /sys/devices/system/cpu/cpu2/cpufreq/boost
> >
> > Returns:
> >
> >    Invalid argument
> >
> > Toggling the global boost attribute off and back on does not
> > change the individual boost attributes or restore performance.
> >
> > Interestingly, after a successful s2idle cycle, the CPU boosts
> > normally even though the CPB disable bits and individual boost
> > attributes remain unchanged.
> >
> > When booting with amd_pstate=3Ddisable and using acpi-cpufreq,
> > all 16 CPB disable bits read zero and boost works immediately.
> >
> > Suspend/resume investigation
> > ----------------------------
> >
> > I also tested the kernel power management debug stages using
> > /sys/power/pm_test with s2idle selected.
> >
> > Results:
> >
> > Test                                Bzy_MHz
> > -------------------------------------------
> > Fresh boot                             1899
> > pm_test freezer                        1904
> > pm_test devices                        1729
> > pm_test platform                       1897
> > Actual freeze/resume                   4029
> >
> > For the actual suspend test, I used:
> >
> >    echo none | sudo tee /sys/power/pm_test
> >    echo freeze | sudo tee /sys/power/state
> >
> > This bypasses the normal systemd sleep hooks.
> >
> > After resuming:
> >
> >    cat /sys/power/suspend_stats/last_hw_sleep
> >
> > Returned 21733520 microseconds.
> >
> > During the simulated platform test, the kernel logged:
> >
> >    amd_pmc AMDI0005:00: Last suspend didn't reach deepest state
> >
> > A short RTC-triggered suspend that failed to reach hardware sleep
> > also failed to restore boost.
> >
> > This suggests that the recovery is associated with actual hardware
> > sleep entry or exit, rather than simply executing device driver
> > suspend/resume callbacks.
> >
> > Additional observations
> > -----------------------
> >
> > - Switching between active and passive modes at runtime does not
> >    restore boost.
> > - Booting directly into guided mode does not resolve the issue.
> > - Both kernel 6.8 and 7.0 exhibit the same behavior.
> > - The problem occurs at normal CPU temperatures as well.
> > - No direct writes to CPU MSRs were performed.
> >
> > Questions
> > ---------
> >
> > Could amd_pstate_init_boost_support() be interpreting an inconsistent
> > initial HWCR CPB disable state as a lack of boost support on the
> > secondary logical CPUs?
> >
> > Is there a reason why acpi-cpufreq appears to synchronize the CPB
> > state successfully across all CPUs while amd-pstate does not?
> >
> > I'm also curious why a successful S0i3 transition restores normal
> > boost behavior without changing the observed HWCR CPB disable bits.
> >
> > I would prefer to continue using amd-pstate-epp for its finer-grained
> > performance and energy management capabilities.
> >
> > I'm happy to collect additional traces, test a mainline kernel,
> > provide register dumps or test proposed patches.
> >
> > Please let me know what additional diagnostics would be useful.
> >
> > Thanks,
> > Sergei
>
> Hi Sergei,
>
> It seems to me that your system boots with an unsynchronized CPB.
>
> Can you please reproduce on an unpatched mainline kernel?
>
> There are binaries available here:
>
> https://kernel.ubuntu.com/mainline/v7.4/
>
> You may need to turn off UEFI secure boot if you have it enabled.
>
> I'm going to post a patch for you to test after you confirm that 7.4 can
> still reproduce it.  You'll be on CC and then can test if that fixes it.
>
> Thanks,



--=20

Regards, Sergei Serdyuk



Need a quick meeting? Just pick a time https://zcal.co/redleaf/30min

Red Leaf Software LLC
Based in Colchester, Vermont
web: http://redleafsoft.com
email: sergei@redleafsoft.com
phone: 802-7350730
