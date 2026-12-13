Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180337;
	b=Gyx1dty2yVBYw+Kwdw9oX6KqpDiX4fgDBnvIqsXD+6ymgHnlVpghXmEZOsY3nOxUDmV1
	 5XoVH1NKTSElIsYtWZatBWPPIO22ggV5ItstuxhLPPdrV7NNH52iGxe9O7wULMPaqjD5o
	 sIB9Ypbv5f5o1MmC0W4hFaO7bsfOdWp7UE7MztiJTK2yVBCgisO+piIxJY3+h2KBSAcEA
	 bsoe2BLercd+J64OCFjWur7YU+12iuQrSJyR7P4ZYfTQtg/Lfr6sOfb2ctZ2zj53yzMrZ
	 fcAP6gR86+4bCCg5kNE4cEqbX5ECdjCa3SP2aagmv/nZA1D63U1cI8PLIAbUlXnb6HQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5h0OSswDd0AYJ2vyM0kiuEYN+KFffzCVInj0r9Khk/U=;
	b=0a5ZnX/fnE/gY7ddOLq8If/Ek+OdDbwuGpCyMc1rZIWZcHszYLEjg9TZn/dqyg9Q1uHu
	 yAHtH6UW4YWsXJm9TjwyeQwN4d3wkelgD/106sJgj4/HCX80BZ2i/83QPeekr4Rv9h4a9
	 ykqdHrpYtBVPixHYsd0wvIJJ2UIq3kMRq6AEQGueu9ydBAou+yZUhZJERuTnoECPhIPb8
	 112JD88WJ9ebjRNNRDB+2xNfNcKomk01GYBbVqTMePftE2IJ7YcoUJlX1FYO1arTQVqo8
	 bJ8U4ZAnTvPHXUu7EQbC9kfEwIKSlEeMqvutW3cAX4pQMU50olsS9WJijxphkkXdCuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=auoyfov9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60EAB606A327
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 16:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60EAB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=auoyfov9
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-923e8a3a857so27448856d6.3
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 08:45:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797180336; cv=none;
        d=google.com; s=arc-20260327;
        b=qkhuFk00Fvrs/LeN/2OVG+rwUhLfwyP2VlTO2D/2fcRBy/Ou6BO9KByUfDQ+6bl9UK
         xaXgi/g0ILLj1RaUUmaXSbhcF3nUUI7JKJhXvrCCxdPtBa/LlTZCKg2f4ZlgUhEmoCTy
         iAAMQ6kfAPuW5PfmZkQjqyzT9+X9rBqL4FObxG6BZVDgclnMez6ZF8BXTfcZ6oXWuuPx
         deGWcaWxDPyPZ1JDZayqbp59tg57FL2bUnV80V8MuU22VeiW+yVH4F+mp0Kyi0QouxE0
         NIH9n0NSdSELQcvfwthxPL/AFuFXyxa1HIeUTN5XzctEuJ5ChXb8zpenzZ6R4TKmz9sz
         P09Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5h0OSswDd0AYJ2vyM0kiuEYN+KFffzCVInj0r9Khk/U=;
        fh=Nvt+N/3pSpm21xlDDnDuFoXPu+y4FhvWBi0VSiAuaCc=;
        b=SrYC9rp3obYVup+sd+2B7tw0rqrW8mqxIAbo0DjIJMer3/itfAe1FDUBYeaHPpwSrN
         6RxzdZRoIMe11en/rtw+hLO6PbSnnChVup/A+AkPaCHOBumSpIQJq7nAHy86ixfISwUa
         W0YeND9tEJTAsQeIcD2DtMcua7AAKLzl232uz7PsWiyWTIEDtZyIwmw9BmNtc/40haaT
         Cp69ujwnkbnWJGuelcDYf54r/R4kbycm4raHJe4/6mimoPSe4/rNz3p5xRGADz9KXVU2
         JzW8IFaCf8A5oN3MiVeAOo6iqYSjtOkXUqmYXT0cIvEKAHs1dIkJUam854hMyvIou7Bc
         n//A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797180336; x=1797785136; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5h0OSswDd0AYJ2vyM0kiuEYN+KFffzCVInj0r9Khk/U=;
        b=auoyfov95Q1k1Df1E6SLQea3tLtdQxvazK3FRD+HMKy2l0VBaljpH/Ap6woPjAC4Za
         pVzk9OnWb+C0WHpiFgZy9CWaDvBcSouhHrHki1qDhhmwV/xaX4N5KpgAoWDb17qfs95Y
         S7s+hgGaycMfkLbEXXkgZW9NEFI4U+e7Vz26nTnUjhqrYKeV23olzs0AN1zAwU0DAx3U
         sXItmzG2HMG/gAyH91CMFU1r79LndFl3ueIfvNG5FldZt7S6sf6HdUgwsxhtXQAitPAZ
         Th6bz+Yy9UWWaM0TT0qKLvAZvmd8zi/xsKGScxeUrAdkYB13uPym7ory0ujXVpxquVEO
         s6lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797180336; x=1797785136;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5h0OSswDd0AYJ2vyM0kiuEYN+KFffzCVInj0r9Khk/U=;
        b=bDLnVrZhHM7BdfOt6VWs2WwYXcX+vsydYNfQoGl7Mi8Vtv4rjV9ysd4cCFYM1gTwFh
         VpWfK4FKfg1HjOAuOQ4p4GtExFBPUoJ+oSNtTCAeKWourh5xmP8c1O6egoxHhEDOZjap
         hdWYycAIXTCGE6IkUfsz/VPTOorC8DbsLbzVfA7JDKGD3TJLdSD7LggUWRxjsq8f6XQH
         7PnUa24hysgbvDf97gHVeo6kiSvVnxPeOxjyVIiNOQ3lX28c9f7wWAnDCE/LvUfFoJej
         DNPFPASXgLSlnm1pNqeRzbPpMXkaL7CpAKKA32pllW52IEMWOZUyD5zoKFNDsyfpekag
         xlIQ==
X-Forwarded-Encrypted: i=1; AL+hErEsv04pPpmf1GDYq+thGSr41Vy3/94K4zGrTv3KRIsyctuXHZl37SonxzOcvhSbbwMLQoTefWVLJA==@vger.kernel.org
X-Gm-Message-State: AB4q+uERSeRP81Ou/iygRwKdGmT+PWZvngDpa/lD1wccz0Zw4SG2wa1W
	WdNdtKjYc1CvuKItPa/awsMK2PPUA77Ex8q/bSfAcP5dJDqG1jlF5ql4U89UjFFkN2RnuxYwrXD
	xLDwZdDUfqzTUA+iRRJn8cXMAccLmNiFEztQZ
X-Gm-Gg: AZFdTZcyPWTb2XKocYP2MiG+Qg0jvqsuIytHgwTFstWen4heaKPwlp+TgpvS9EEI/Te
	WIgCRA1ldr9IaEHZF/ANhNPSTdEQrcVehTCl1rybJ8S9Ewg4hW+CggoysgFS4gMBNkw5t1/4utp
	A5WiWj1FBWLEN4rtWojU2JsOSVuIwF7ihVmrbo/3hPaVIIkaflEVOugWinwbZr2pfaPPtxQUybj
	YfScPU6+yTZjVpU1/ujzs5Thr6RgB8j2ESWpFNntX2uSbrHLmY/f/VK3sf3Oc4iDLtumYNPZEw+
	kWLFRDE1o8n8HJho59tZM/JB7vJ9/Y2m3gXCqZaVqAdToeBrt1xxg8eHzgKA1qmFQyOyw0KCvGz
	emguL90E7VEiwA2JeChry0AHX9I2JkfritArUFNKO1DdntFsYSOAsDHBBTYWEonp479Assw==
X-Received: by 2002:ad4:5f8c:0:b0:923:f350:766c with SMTP id
 6a1803df08f44-923fc1a6dd6mr84731526d6.52.1797180336071; Sun, 13 Dec 2026
 08:45:36 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABoscTJgNio4fR60EBOONzxDrq5Ve+8NhqUVa5Z=Nh-DJ=JOxA@mail.gmail.com>
 <20261213133305.14439-1-bretttegart@gmail.com>
In-Reply-To: <20261213133305.14439-1-bretttegart@gmail.com>
From: Karan Shukla <karzshukla@gmail.com>
Date: Sun, 13 Dec 2026 11:45:25 -0500
X-Gm-Features: Aa3M54pE8OGm4evXj5ol6gDX-RbmEXZcumjWvtB1TQC9e5kI2_K21UD0jYjLOFc
Message-ID: <CABoscT+f=sumYO9meVX4b0R6+DO0L6AhQ9OR0jdBUcsAqFtwGA@mail.gmail.com>
Subject: Re: [PATCH] intel_idle: Add a C-states table for Wildcat Lake
To: bretttegart@gmail.com
Cc: rafael@kernel.org, artem.bityutskiy@linux.intel.com, lenb@kernel.org, 
	linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Brett,

Thanks for picking this up, I ran some new measurements on an updated
BIOS (1.6.0) on Fedora 45 and I wanted to share them.

The ACPI states remain the same:

- C1_ACPI, MWAIT 0x0: 1 / 1 us
- C2_ACPI, MWAIT 0x21: 127 / 381 us
- C3_ACPI, MWAIT 0x60: 1048 / 3144 us

Baseline cpuidle counters (share of idle time, average time per entry,
and the sysfs "above" counter, i.e. entries that ended before the
state's target residency):

- P-cores (CPU0-1): C1 3-4% of idle, 122-143 us/entry, 1-2% above;
C6S 8.5-10%, ~590 us, 36% above; C10 86-88%, 3.8-6.3 ms, 71-76% above
- LP E-cores (CPU2-5): C1 8-13% of idle, 109-138 us/entry, under 1%
above; C6S 23-27%, ~570 us, 37-40% above; C10 63-66%, 1.8-2.7 ms,
74-82% above

About 75% of C10 entries and 37% of C6S entries end before their
target residency. Your patch holds residencies constant, so it doesn't
change this, but it's a baseline for whoever does the pbe measurements.

turbostat 2026.09.28, 3 x 10 s, screen on, desktop idle, on battery.
intel_lpmd was confining userspace to CPU2-5 at the time, so turbostat
could only sample the LP E-cores; CPU0-1 are not in this data.
Averages over CPU2-5, where "requested" is the cpuidle time share for
C2_ACPI (C6S) and C3_ACPI (C10):

- C6S requested 22-26%, C10 requested 66-69%
- CPU%c6 15-39%, CPU%c7 0.00 in every interval
- Derived CPU%c1 53-77%

The E-cores request a deep state for ~90% of the time but accrue only
15-40% CC6, CC7 reads zero, and the remainder lands in turbostat's
derived c1. Either most deep requests on these cores resolve shallow,
which would be your C6S observation extended to C10 and to the E-cores,
or E-core C10 residency accrues in a counter turbostat doesn't read. I
can't tell which from turbostat alone.

A second run a few minutes later had intel_lpmd no longer confining
userspace, so turbostat reached CPU0-1 as well. Averages over CPU0-1:

- C6S requested 19-23%, CPU%c6 3.3-4.0%
- C10 requested 72-76%, CPU%c7 54-62%
- Derived CPU%c1 30-38%

On the P-cores, C10 requests mostly reach depth: CC7, which you note
includes MWAIT 0x60 time, covers roughly three quarters of the C10
request time. C6S does not: ~21% of time is requested as C6S but only
~3.5% accrues as CC6.

Thanks,
Karan

On Sun, Dec 13, 2026 at 08:33 AM, Brett Tegart <bretttegart@gmail.com> wrote:
> - C6S: bimodal. 94% of requests (n=224,694) woke below 5 us with
> CC6% ~ 0.01 despite SilentTime/LaunchDistance median 0.97: the core
> did not reach a deep state in those cycles although the window
> allowed it.
[...]
> - CPU0 only; the LP E-cores were not measured.
