Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798644814;
	b=JjzNNGKm3VNfTSuTXvPEymsByzZ7qi0gjhUsEbA5oPmTMH+/153SIKMnfM1TcXpfre3/
	 WXePgp+yilSvZBL/hRzc6nBvt701IhbBfJSSdbbxhwurtc+7gIOrH7n0mSAVjJ1nW36U5
	 oMENmRO6zg+jsvdc9oSu8TeQk0+PgDCOrKL2Fcul6Ism+iT4pjEKFHBrRmlo+K6wRROJA
	 vwVMvKTT0F7WUMenZtw4pZ/xdzyKNqHeygrdIgK1HgrmwkyBMfoDLCkYlSbyCLT6Q3Ski
	 dxtoEDUsUCiKErcbRTRuiukgG34uUY5h3eQDj3Jd/l9W7G93W56prixN6wZXVfcm8Vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=cX+uIphp62yfAeO9cfIfD+a9M7BphmAMjTE89W+XNrM=;
	b=0uVnnaXVMuQfR8qG0WdkddX1q6J4wEHYzLRFRs0HN6oP1+uuLvmE0qLYXey0EIf/rLh1
	 GKwA3qZOvYc2wDitK8PoaCrQ1qqv9+zybxpm9NjofdhdxcOSjFXQChgYJrnV8XFCH4o39
	 9y2qABvtC+9G79Ryx1XDP0w3neNCCOZ/qbH53LwZcw7jNvuMPtt0Hwv+5Ujyvh58JiQ/m
	 DtihZ6N8Y/VYf7Zgnf1gegMHjJRyvbMl9xJF2+qx8ITPKU54yhXzOniHYyw7py+UtGT4a
	 LkwG0RIkG5F2oFfLHdeT0a7MxCUqDpRmUQIs7ZE0ng7uEQD/9Hb5Y3RF6fa3ngjjg5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=redleafsoft.com;
	spf=pass smtp.mailfrom=redleafsoft.com;
	dkim=pass header.d=redleafsoft.com header.i=@redleafsoft.com header.a=rsa-sha256 header.s=google header.b=X3xaQg8B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B475606A31F
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 15:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B475606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=redleafsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redleafsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redleafsoft.com header.i=@redleafsoft.com header.a=rsa-sha256 header.s=google header.b=X3xaQg8B
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5a4df40fd7so445626966b.0
        for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 07:33:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798644812; cv=none;
        d=google.com; s=arc-20260327;
        b=FQ3HoubUnT+uAh+nlvVsukkZDQIHz40MtihbducVTxvDGN3OXhrtrUc8f//xjRZ/5q
         kDEVM+3tV+FHETIQtbSTKaMqpEVyqYQgM0iE6OVv5KwGSc+s8r9NaEcYl7a49h+tNs3v
         h/epTkVTgBCdLmjrOq06l1X9D2hch2jqX2vw+zT++LM3UNE4orsTjFCYo/K3ZSQQG6Et
         WHStZe3v41IF42I2cooZAtbjTBz6UQB9QPHvS0JxiuS864bGjFzVocND/ica6lp6W6WY
         VvP5ENwl4PxhZpX5NZ69PQa+t27yck6KzWt4uxQNk5wJlieHwnK1XeHHorT5iYaODbhp
         oBzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cX+uIphp62yfAeO9cfIfD+a9M7BphmAMjTE89W+XNrM=;
        fh=pmtIkncctbagMUD44tR5TB+fD85dYTL+BsrGGqCQ6/I=;
        b=PI2JrBBtDiMsu3hKKxZFQgENF6UZ63PXh/M+GJqMneM0szvARq+hmAJ31DlFdO02zm
         2maSzaAFA67NBKGxUsOtiim7IetMqUtca8z6POUCE0PydoXxJhQoBKVQusTerx6zWbIu
         IdYDpvByIOLwMqHyDpx5n0P6o5hje7/IM2V9hJXVSH8SlqbMqeyxCoqSkGEd5A20K6Mq
         n7f7ZL/URJGyy78tHP+z+4MkAptf2v6kINU18jWAo4zzFvQY1MoJVNofazluPEY6u+cS
         qbqn0YcA5eCUmpyFjXdaLSALp0g9UvNRGX+o63grvUBrxwAzEJn3kCZ8nc2fyYD7VwbP
         qhrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redleafsoft.com; s=google; t=1798644812; x=1799249612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cX+uIphp62yfAeO9cfIfD+a9M7BphmAMjTE89W+XNrM=;
        b=X3xaQg8B0XPbQxicW+ipP67qjO8IJuscS+AaK9vfj8ZGg7z6UdpISViKnRGZdL13pQ
         7R2+338be9Ln5g8gZnwUdW9Xe5BigTwJJLUQvRGWgWy1hYUU0VhZ4QRiVainQE2w59Yw
         z16ojXENQqcNk9canmTJD0jAsw3bvXmp8tnf8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644812; x=1799249612;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cX+uIphp62yfAeO9cfIfD+a9M7BphmAMjTE89W+XNrM=;
        b=XXl7yAOBBt7VvASkExogfZDSZ9//xcSH/s87ifUdsgr+ThNMuKv9cajPjv4zmTzpOg
         xzt990tLp1W5/Mjw+mwBEtjPklzvX5GhZQlsxWdCRZ1KSSXE7Q9Pkyg903BcBYNv6Ftr
         c+elQLZGUiOytEaOojyRFPeKkWa+SXsm301z/F3XNzhJBNmgLfWvYKqKy/B8kXALu4Ha
         gRYhy0n69HUdHYwsrV+Gb4AhJMcHqO2JdXLFLZ3TwbC7q0t2yOfAoaqSLng8g3j50F/s
         YmtD9blGHL+AzTVW5ZhxQh0DlghVSiNR7p/R2mwevnMfw8l0UkMun7b7+Hq18Nbm5i/T
         GpBQ==
X-Gm-Message-State: AB4q+uFEq3nN09v0XL7Sq399mow0lP3NQlZqX1pkOBJXkW2+HmgluWTi
	iXgIljyynSkLWcPcpzftg2FcGYOJZkaw0JMes1YdQrsk8sL/+IOQOj4gpI9VJGz3BY9mhUTihIw
	etps+LcfICvXajvubG1hNLZivKmn3+h1HdQnH9jmSUToz1RifSuaBeN6OOA==
X-Gm-Gg: AZFdTZfZi4/IM5CFTbX33D8FdIRrK0A7n8iAfmC7X8yJjj97pqFDjYptbRVv1zfCQd5
	GR08QQDufTUPb0CCHJUZ7Kjih09Rp4y7g57SytOg7zldFuOrL7pHmglrTi4Zk21rawoTax9a/36
	hIYlNEJhX1LR57eXI0VKkMZgbymg2VsoH2uKDzzdq0GierlsA+emDGO3Kc+kJQGxAGfDO8q8L6z
	+OQVxlLEFXHc+omdXl00E2xt4D1ttdRqJ93PDhfls+Xp2yWlK2ppbY7RGeSzl6i24uhPWQsZDdX
	KpaXHfH8JRL8Rte22ssYTvO77wvHpnpE4FNS+Gog6bbUT8peV+Wjc2Yj36Nbk7Qvak3qvsYZqqX
	D+4RqWdrmGqRBcIw8nycvztU5ZBsBNfLZ5c+kUb56y9EtKlmpx3aaLp+NErneMZFg+jlkDyfs8m
	LjojXWVPwXRkkAj516nFrgOcFfrQ6IqoVlU/KgOo8PL6trsX1nBW8+LSW6ZHI=
X-Received: by 2002:a17:907:3f8d:b0:c55:f01a:d12 with SMTP id
 a640c23a62f3a-c59ea829f2bmr1736762166b.30.1798644812276; Wed, 30 Dec 2026
 07:33:32 -0800 (PST)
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
 <db9a0545-adb0-4f8f-a250-2368a6eaca3a@kernel.org> <CABb-vWHpOpHbsCYhag2rXSqo8-PPSk9wfhJLh-RNVf1sPCt6xg@mail.gmail.com>
 <bfd4e1b6-a79d-4e3a-8e92-5c8ae60e82bc@kernel.org> <CABb-vWE9eFmbtGgX=drs8mfQtLGyUTvw_FnFUCUGeLayc_XbLw@mail.gmail.com>
In-Reply-To: <CABb-vWE9eFmbtGgX=drs8mfQtLGyUTvw_FnFUCUGeLayc_XbLw@mail.gmail.com>
From: Sergei Serdyuk <sergei@redleafsoft.com>
Date: Wed, 30 Dec 2026 10:33:16 -0500
X-Gm-Features: Aa3M54qOVZjPlrBLjZX2Shs2CUoDWKLSSU12RYPvwDuwaWDZv7EOFHU33YOlhQE
Message-ID: <CABb-vWGZbJ72ekMNGB+EqWk4kA5UvAX9bA1VRctNo92r74tb+Q@mail.gmail.com>
Subject: Re: [BUG] cpufreq: amd-pstate: Ryzen 7 5800U stuck at 1.9 GHz until s2idle
To: Mario Limonciello <superm1@kernel.org>
Cc: linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mario,

I tested your v1 patch against an unpatched control build from
the same base commit:

ba1330c0ae5ab70baf73584b039f2a67e941a668

The patch fixes the issue on my HP Pavilion Aero 13-be0xxx
(Ryzen 7 5800U, BIOS F.18).

Both kernels were built from the same source base and booted
using the HP F9 boot selector to reproduce the firmware issue.

Kernel: 7.4.0-rc5
Driver: amd-pstate-epp
Mode: active
Governor: powersave

I used turbostat with a five-second single-threaded workload
pinned to CPU 2.

                         Bzy_MHz   CPB_DIS=3D1   CPU2 boost
Control before suspend      1889       15           0
Control after resume        4436       15           0
Patched before suspend      4410        0           1
Patched after resume        4432        0           1

CPB_DIS was checked using:

rdmsr -a -f 25:25 0xc0010015 | sort | uniq -c

Interestingly, on the unpatched kernel, suspend/resume restores
actual hardware boost even though the CPB_DIS bits remain set
on 15 logical CPUs and CPU 2 still reports boost=3D0 in sysfs.

With your patch, all 16 logical CPUs have CPB_DIS cleared
immediately after boot, and boost works correctly both before
and after suspend/resume.

Tested-by: Sergei Serdyuk <sergei@redleafsoft.com>

Thanks for the fix!

Sergei


On Tue, Dec 29, 2026 at 8:44=E2=80=AFPM Sergei Serdyuk <sergei@redleafsoft.=
com> wrote:
>
> Hi Mario,
>
> Sorry I have to retract the previous email. I repeated with same test
> using the current HWE driver, and it also worked fine. At that point I
> determined that the test itself was somehow changing the picture.
> I have now successfully reproduced the issue on mainline v7.4
> and identified a reliable trigger.
>
> It is triggered by entering the HP firmware's F9 boot
> selection menu, even when manually selecting the same Ubuntu
> EFI entry that would otherwise boot automatically. I normally use
> this flow as my laptop is dual boot and Windows is the primary choice.
> I changed Ubuntu to be the default when I was turning of Secure Boot
> to run the mainline kernel, and that "fixed everything" until I started u=
sing
> F9 boot selection menu again.
>
> I am now going to try that patch you sent and report back again.
>
> Hardware:
>   HP Pavilion Aero 13-be0xxx
>   Motherboard: 8916
>   BIOS: AMI F.18
>   CPU: AMD Ryzen 7 5800U (Cezanne)
>   Microcode: 0x0a500014
>
> Test environment:
>   Ubuntu mainline 7.4.0-070400-generic
>   Minimal Ubuntu userspace on external USB
>   amd_pstate=3Dactive
>   Governor: powersave
>   Secure Boot disabled
>   No TLP
>
> Reproduction:
>
> 1. Configure Ubuntu as the first UEFI boot entry.
> 2. Reboot and press F9 to enter the HP firmware boot menu.
> 3. Manually select the same Ubuntu EFI entry.
> 4. Boot Linux with amd-pstate active.
> 5. Measure CPU frequency under a pinned single-threaded load.
>
> For comparison, reboot without pressing F9 and allow the same
> Ubuntu EFI entry to boot automatically.
>
> Benchmark:
>
>   turbostat --quiet --cpu 2 \
>     --show CPU,Busy%,Bzy_MHz,PkgWatt \
>     taskset -c 2 timeout 5s yes >/dev/null
>
> Results on mainline 7.4:
>
> Boot method            Bzy_MHz    PkgWatt
> -----------------------------------------
> Normal boot               4430      22.44
> Normal after suspend      4433      21.13
> F9 boot                   1879       4.28
> F9 after suspend          4423      22.32
>
> CPU utilization was approximately 100% in all cases.
>
> The following settings were identical:
>
>   scaling_driver: amd-pstate-epp
>   scaling_governor: powersave
>   scaling_max_freq: 4508086
>
> However, there is a significant difference in the initial
> hardware boost state.
>
> Reading MSR_K7_HWCR bit 25 (CpbDis):
>
>   rdmsr -a -f 25:25 0xc0010015 | sort | uniq -c
>
> Normal boot:
>
>      16 0
>
> F9 boot:
>
>       1 0
>      15 1
>
> F9 boot after suspend:
>
>       1 0
>      15 1
>
> Similarly, /sys/devices/system/cpu/cpu2/cpufreq/boost reports:
>
>   Normal boot:             1
>   F9 boot:                 0
>   F9 boot after suspend:   0
>
> Interestingly, a successful s2idle cycle restores full boost
> performance without changing either the observed HWCR CPB
> disable bits or the per-CPU boost attribute.
>
> I also performed additional tests on Ubuntu HWE 7.0.0-56,
> keeping the EFI boot entry identical:
>
> Primary entry   Selection method       Result
> ------------------------------------------------
> Windows         F9 -> Ubuntu           Broken
> Windows         EFI BootNext -> Ubuntu Working
> Ubuntu          Automatic              Working
> Ubuntu          F9 -> Ubuntu           Broken
>
> The issue therefore appears to be related to invoking the HP
> interactive firmware boot selector, independently of the
> permanent EFI boot order.
>
> The same issue was previously observed on kernel 6.8 and
> persists across BIOS versions F.12 and F.18.
>
> Booting with amd_pstate=3Ddisable and using acpi-cpufreq has
> also restored boost in earlier testing, with all 16 HWCR CPB
> disable bits cleared.
>
> Could the firmware be leaving the secondary logical CPUs in
> an inconsistent CPB state that amd-pstate inherits during
> initialization?
>
> Would it make sense for amd-pstate to handle inconsistent
> initial CPB disable states differently, particularly when
> the boot CPU has CPB enabled?
>
> I would be happy to test any proposed patches or collect
> additional early-boot diagnostics.
>
> Thanks,
> Sergei
>
>
> On Tue, Dec 29, 2026 at 8:04=E2=80=AFPM Mario Limonciello <superm1@kernel=
.org> wrote:
> >
> > On 12/29/26 18:26, Sergei Serdyuk wrote:
> > > Hi,
> > >
> > > I tested the Ubuntu mainline v7.4 build you suggested:
> > >
> > > https://kernel.ubuntu.com/mainline/v7.4/
> > >
> > > The issue does NOT reproduce in this test.
> > >
> > > I booted a separate minimal Ubuntu userspace from USB on the same
> > > physical laptop, with amd_pstate=3Dactive.
> > >
> > > Kernel: 7.4.0-070400-generic
> > > BIOS: F.18
> > > Microcode: 0x0a500014
> > > Driver: amd-pstate-epp
> > > Governor: powersave
> > > Power source: AC
> > > Secure Boot: disabled for this test
> > >
> > > Before suspend:
> > >
> > >    scaling_max_freq: 4508086
> > >    boost: 1
> > >
> > >    CPU   Busy%   Bzy_MHz   PkgWatt
> > >    2     99.95   4430      22.44
> > >
> > > After suspend/resume:
> > >
> > >    CPU   Busy%   Bzy_MHz   PkgWatt
> > >    2     100.00  4433      21.13
> > >
> > > Most interestingly, reading HWCR bit 25 immediately after boot:
> > >
> > >    rdmsr -a -f 25:25 0xc0010015 | sort | uniq -c
> > >
> > > returns:
> > >
> > >    16 0
> > >
> > > All 16 logical CPUs have the CPB disable bit cleared, both before
> > > and after suspend.
> > >
> > > On Ubuntu's 7.0.0-56-generic kernel with amd-pstate active, CPU 0
> > > had this bit cleared while CPUs 1-15 had it set, and effective
> > > frequency was limited to approximately 1.9 GHz until suspend/resume.
> > >
> > > The original ACPI BIOS errors are still present on 7.4, despite
> > > boost working correctly.
> > >
> > > Since this test used a separate minimal userspace, I cannot yet
> > > conclusively attribute the improvement to a kernel change alone.
> > >
> > > Are you aware of any changes between 7.0 and 7.4 that might explain
> > > the different CPB initialization behavior?
> > >
> > > I can test intermediate mainline versions or run additional
> > > diagnostics if that would help identify the relevant change
> > > and potentially facilitate a stable kernel backport.
> > >
> > > Thanks,
> > > Sergei
> > >
> > >
> > Well happy to hear it's solved with a mainline kernel.  I don't know of
> > a commit off hand that will change this.
> >
> > It could be distro patches that cause the problem.  You can check with
> > your distro.
>
>
>
> --
>
> Regards, Sergei Serdyuk
>
>
>
> Need a quick meeting? Just pick a time https://zcal.co/redleaf/30min
>
> Red Leaf Software LLC
> Based in Colchester, Vermont
> web: http://redleafsoft.com
> email: sergei@redleafsoft.com
> phone: 802-7350730



--=20

Regards, Sergei Serdyuk



Need a quick meeting? Just pick a time https://zcal.co/redleaf/30min

Red Leaf Software LLC
Based in Colchester, Vermont
web: http://redleafsoft.com
email: sergei@redleafsoft.com
phone: 802-7350730
