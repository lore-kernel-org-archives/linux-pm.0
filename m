Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798595077;
	b=JeOdnLVgkQ6sCq057DQwyuC19EBfeayrB/RLh/QBf3KkVC6HfVSdxJqf6+GCzYVHo42a
	 iNikmm7qFVN73C9A5GsgKcjFrnWMQQ7DJtr+A8wnZ7LgWqBMWyW5xMcr9d8AbIB7Nskvd
	 WoZhGfCM5ABEvb8aaOkzYq885mxyU+1/GAHCJwCesdjNZtO8xD1XU+Iq+eyOoxqKHhQaE
	 eJhdqAtsRs3BJ4ey4/ATrPYoRAI5XpiuWunhWuO6cL4rJHuuKV1k5SLFQsNYzY3kiMdWs
	 HZdEDM1vMib0NigDAY/beEyhgr6RcUAnTQxEKNF0IT1R7c/SZ/eoFZ/9wUgAIZZzC9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=RulvMgvjAk4jWV2y5yfNVXg/WsQMcT8B4UrNlxTXz+I=;
	b=B3UI1+IUTG/HSodlOXJo76RL+cFQlCOZaXwed7vT2iNq0zv9XpR1sO9plOAQSXWpzz9J
	 rdIyJfl07FgMlkX4bpFpn/zPKv6IJARpdzugRLzpl2nmXZB+1NAib1vb2De/GA5OktcTd
	 CFli8Jf8GV292rxPV2QPJoKcKItYCjBFhULdKl7I910+pQNRRsey2L9T4jSOI4SkF/GAb
	 x/m2Zm0tNqPgKQBP6mBzlOTf1UgScw0mzlGBFjWbkV5aPWqBemZB0QL6aF9qodfNqHlbh
	 jlfRHev34nSZr6rtrmH6d6QVeBuh25giHdw6FWdf/C9AkE/nDRzFqoCEAFuM256ylqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=redleafsoft.com;
	spf=pass smtp.mailfrom=redleafsoft.com;
	dkim=pass header.d=redleafsoft.com header.i=@redleafsoft.com header.a=rsa-sha256 header.s=google header.b=f74qUkvM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29462606A31F
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 01:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29462606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=redleafsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redleafsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redleafsoft.com header.i=@redleafsoft.com header.a=rsa-sha256 header.s=google header.b=f74qUkvM
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c566cf8359cso1040076266b.0
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798595075; cv=none;
        d=google.com; s=arc-20260327;
        b=RlRqMnEjx8u12KiDOZ5jHOpXAWERQX0nHNe66ivCy0MR3aS3wq5qnnDqHVNLGdXS1T
         UQCSWGeC2TbvQ5uGreOX56JTAkep0ENAUMQDjZD4JS930txaJbHlsvSq1aoqla/HkPF3
         FzmSAli0fLPnGPTFWP/+ErOYtmehz1Ip1tvigIJH9Q+KW8cUKVJ3j9P6Pe0YwyfXLVwL
         sDmpqamf2ItH/ZBp8zJZUo3Kh+dhwGAsFQ7f0Gk3OOie48Pr6GAqQC6B6krxkTSfLULq
         n1XUV3QSAiZO3dGzlpW1qD13JcIaCyEfd+Mb7OUvnzFX7bbSa/VfncJvJO8lPUFuqh8o
         v+wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RulvMgvjAk4jWV2y5yfNVXg/WsQMcT8B4UrNlxTXz+I=;
        fh=pmtIkncctbagMUD44tR5TB+fD85dYTL+BsrGGqCQ6/I=;
        b=TPqko/47Vcx42y3YqlM5MP9Ef9De8xw2+3dbdcnHErJwYvKOZErWtvChrt4yYepq9Z
         8g5xF5cmw7jXa3LBb0RAJdt+1YLzmucHSdYFS1SH74UcpmH26NiXGF8VMEXfvE2dtZfd
         Rsx5XJq5dI+cvaJK8Q0xnkBAG+Z9LlWbRALM9LChMJ/ym3xr8928rO5WrWls2PrhYZ08
         cP15szKUFtopKIy9AKdNjbTCYaykLeTb2aFkDm/vWSWbMzWGoCqBikOz1MyLPZtbRQ4t
         DwP5iyq9NKNcwCD3sC6nBwvTgWDEe1Ztlxllyovh5AU7DVAg/lDl7+5WFiFpmKgxnfqI
         O+qg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redleafsoft.com; s=google; t=1798595075; x=1799199875; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RulvMgvjAk4jWV2y5yfNVXg/WsQMcT8B4UrNlxTXz+I=;
        b=f74qUkvM9mFZ9aMkhpnBVtD99JaoC1vpgV69BvPqBD1TUF7hEitW1DLGF11gAY7Hu0
         qQHe3SNr1iRsBVf0uIkaPwSMttb+j6m8C8ITxGiTt/AGeQHSYs7Ujaw34JwW2YKEFHCU
         vDthTdoxNRzhaZXNPox5+rM/gFIMGoudRWhc0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798595075; x=1799199875;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RulvMgvjAk4jWV2y5yfNVXg/WsQMcT8B4UrNlxTXz+I=;
        b=mEI8CSqguvJlvRkV5D6Ot1R0AOZudUWZayKSCiuIzwBGCyej/8aER7dEastHWpRy2A
         pVNroprTelbYHSxvNMRBT30c996evgIqe8Z/qCUaV3h3afXk2fnQ7XF0BaESpqPBUJDB
         xsgzLKAtLZTWmTVYzRSf9qRobENGFPGWtgs1yqF3Z11B2VfjbfKC8ClIUc1ddP4KgX+e
         vf5vPqEajvdNfqw0QoQtBLDI2+fLqFAVSj3/jIr5q5FMmDQ22JxBfsplOuTY7Mq4OUpz
         CBBNmebyj/jcTiYN+mLJbN3dvenbP/hcKdpc0b7maFWeYT4McWhsxGB+L+XLekLKy2XA
         yFeA==
X-Gm-Message-State: AB4q+uGVdlum6bBzjl30RIDU8IocLYaRFvjwWtFhJRMxqMNNzi59cCu7
	i3yObuzYC/CVuMT3Xhe46M/hetgCVnN1hnBe0A5lDLZZJlqaamGw/YHcw5iLpcV/CJCqxQbVtID
	FIeiV+LnzdDmjDsj4yFKHhAiE56JT3U4spLkXP3MRkPCpOnr9wbQ8DDBtGw==
X-Gm-Gg: AZFdTZf8nWthlvEvk0gRCxNChkUvnsBfCARh4g6TchSXn43+8wauiE+e1nI/QKWdgLs
	ZuUaVXqhw6xmuFiv43f4ExlK8H+GolO3jtOo1XN156Q9Yog1/EQWQHYmIokomjzshtI4oOd1gQs
	zYnDls7EEky7LfMG3btV7/i5x0eUnu9QqDIBAplY2dKh8ZdQvQOIg3bOumiZsG4u0e0jsHs9lFb
	5GaToQgrydECcybeJu8pIKW3PuwZJK8+B/R4sUWvuGe3pPnSG5ILL28/M7HKu+Wh7DiB9tT7WnV
	9KXi+7ljSp9fbY47JNRLnOoSPtSeE6f6d1sDqwaevGwH/Qk+OH0RTiwRR9eJR083jAho6TCrB0d
	hlPrMURC+bfq+BuCXE/63GTO1ZWqdFMGuf5d3Bs/P+spfeSVs6BQUp0jAW2BHQZ9iX/qPkhDQSf
	GEc/XLSqq52m3c6+QbdV3TAkZAVTkqGOIf+k8tOUkvtab4AMg3DWRjuPEqACU=
X-Received: by 2002:a17:907:1991:b0:c51:24ea:2bd with SMTP id
 a640c23a62f3a-c59ea826725mr1410138066b.39.1798595075273; Tue, 29 Dec 2026
 17:44:35 -0800 (PST)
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
 <bfd4e1b6-a79d-4e3a-8e92-5c8ae60e82bc@kernel.org>
In-Reply-To: <bfd4e1b6-a79d-4e3a-8e92-5c8ae60e82bc@kernel.org>
From: Sergei Serdyuk <sergei@redleafsoft.com>
Date: Tue, 29 Dec 2026 20:44:19 -0500
X-Gm-Features: Aa3M54qhpTfA2VKBhfvPQ6tg4GbdZxINjZwIN08aN92rAF1R9xfUNtgk7CPah2s
Message-ID: <CABb-vWE9eFmbtGgX=drs8mfQtLGyUTvw_FnFUCUGeLayc_XbLw@mail.gmail.com>
Subject: Re: [BUG] cpufreq: amd-pstate: Ryzen 7 5800U stuck at 1.9 GHz until s2idle
To: Mario Limonciello <superm1@kernel.org>
Cc: linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mario,

Sorry I have to retract the previous email. I repeated with same test
using the current HWE driver, and it also worked fine. At that point I
determined that the test itself was somehow changing the picture.
I have now successfully reproduced the issue on mainline v7.4
and identified a reliable trigger.

It is triggered by entering the HP firmware's F9 boot
selection menu, even when manually selecting the same Ubuntu
EFI entry that would otherwise boot automatically. I normally use
this flow as my laptop is dual boot and Windows is the primary choice.
I changed Ubuntu to be the default when I was turning of Secure Boot
to run the mainline kernel, and that "fixed everything" until I started usi=
ng
F9 boot selection menu again.

I am now going to try that patch you sent and report back again.

Hardware:
  HP Pavilion Aero 13-be0xxx
  Motherboard: 8916
  BIOS: AMI F.18
  CPU: AMD Ryzen 7 5800U (Cezanne)
  Microcode: 0x0a500014

Test environment:
  Ubuntu mainline 7.4.0-070400-generic
  Minimal Ubuntu userspace on external USB
  amd_pstate=3Dactive
  Governor: powersave
  Secure Boot disabled
  No TLP

Reproduction:

1. Configure Ubuntu as the first UEFI boot entry.
2. Reboot and press F9 to enter the HP firmware boot menu.
3. Manually select the same Ubuntu EFI entry.
4. Boot Linux with amd-pstate active.
5. Measure CPU frequency under a pinned single-threaded load.

For comparison, reboot without pressing F9 and allow the same
Ubuntu EFI entry to boot automatically.

Benchmark:

  turbostat --quiet --cpu 2 \
    --show CPU,Busy%,Bzy_MHz,PkgWatt \
    taskset -c 2 timeout 5s yes >/dev/null

Results on mainline 7.4:

Boot method            Bzy_MHz    PkgWatt
-----------------------------------------
Normal boot               4430      22.44
Normal after suspend      4433      21.13
F9 boot                   1879       4.28
F9 after suspend          4423      22.32

CPU utilization was approximately 100% in all cases.

The following settings were identical:

  scaling_driver: amd-pstate-epp
  scaling_governor: powersave
  scaling_max_freq: 4508086

However, there is a significant difference in the initial
hardware boost state.

Reading MSR_K7_HWCR bit 25 (CpbDis):

  rdmsr -a -f 25:25 0xc0010015 | sort | uniq -c

Normal boot:

     16 0

F9 boot:

      1 0
     15 1

F9 boot after suspend:

      1 0
     15 1

Similarly, /sys/devices/system/cpu/cpu2/cpufreq/boost reports:

  Normal boot:             1
  F9 boot:                 0
  F9 boot after suspend:   0

Interestingly, a successful s2idle cycle restores full boost
performance without changing either the observed HWCR CPB
disable bits or the per-CPU boost attribute.

I also performed additional tests on Ubuntu HWE 7.0.0-56,
keeping the EFI boot entry identical:

Primary entry   Selection method       Result
------------------------------------------------
Windows         F9 -> Ubuntu           Broken
Windows         EFI BootNext -> Ubuntu Working
Ubuntu          Automatic              Working
Ubuntu          F9 -> Ubuntu           Broken

The issue therefore appears to be related to invoking the HP
interactive firmware boot selector, independently of the
permanent EFI boot order.

The same issue was previously observed on kernel 6.8 and
persists across BIOS versions F.12 and F.18.

Booting with amd_pstate=3Ddisable and using acpi-cpufreq has
also restored boost in earlier testing, with all 16 HWCR CPB
disable bits cleared.

Could the firmware be leaving the secondary logical CPUs in
an inconsistent CPB state that amd-pstate inherits during
initialization?

Would it make sense for amd-pstate to handle inconsistent
initial CPB disable states differently, particularly when
the boot CPU has CPB enabled?

I would be happy to test any proposed patches or collect
additional early-boot diagnostics.

Thanks,
Sergei


On Tue, Dec 29, 2026 at 8:04=E2=80=AFPM Mario Limonciello <superm1@kernel.o=
rg> wrote:
>
> On 12/29/26 18:26, Sergei Serdyuk wrote:
> > Hi,
> >
> > I tested the Ubuntu mainline v7.4 build you suggested:
> >
> > https://kernel.ubuntu.com/mainline/v7.4/
> >
> > The issue does NOT reproduce in this test.
> >
> > I booted a separate minimal Ubuntu userspace from USB on the same
> > physical laptop, with amd_pstate=3Dactive.
> >
> > Kernel: 7.4.0-070400-generic
> > BIOS: F.18
> > Microcode: 0x0a500014
> > Driver: amd-pstate-epp
> > Governor: powersave
> > Power source: AC
> > Secure Boot: disabled for this test
> >
> > Before suspend:
> >
> >    scaling_max_freq: 4508086
> >    boost: 1
> >
> >    CPU   Busy%   Bzy_MHz   PkgWatt
> >    2     99.95   4430      22.44
> >
> > After suspend/resume:
> >
> >    CPU   Busy%   Bzy_MHz   PkgWatt
> >    2     100.00  4433      21.13
> >
> > Most interestingly, reading HWCR bit 25 immediately after boot:
> >
> >    rdmsr -a -f 25:25 0xc0010015 | sort | uniq -c
> >
> > returns:
> >
> >    16 0
> >
> > All 16 logical CPUs have the CPB disable bit cleared, both before
> > and after suspend.
> >
> > On Ubuntu's 7.0.0-56-generic kernel with amd-pstate active, CPU 0
> > had this bit cleared while CPUs 1-15 had it set, and effective
> > frequency was limited to approximately 1.9 GHz until suspend/resume.
> >
> > The original ACPI BIOS errors are still present on 7.4, despite
> > boost working correctly.
> >
> > Since this test used a separate minimal userspace, I cannot yet
> > conclusively attribute the improvement to a kernel change alone.
> >
> > Are you aware of any changes between 7.0 and 7.4 that might explain
> > the different CPB initialization behavior?
> >
> > I can test intermediate mainline versions or run additional
> > diagnostics if that would help identify the relevant change
> > and potentially facilitate a stable kernel backport.
> >
> > Thanks,
> > Sergei
> >
> >
> Well happy to hear it's solved with a mainline kernel.  I don't know of
> a commit off hand that will change this.
>
> It could be distro patches that cause the problem.  You can check with
> your distro.



--=20

Regards, Sergei Serdyuk



Need a quick meeting? Just pick a time https://zcal.co/redleaf/30min

Red Leaf Software LLC
Based in Colchester, Vermont
web: http://redleafsoft.com
email: sergei@redleafsoft.com
phone: 802-7350730
