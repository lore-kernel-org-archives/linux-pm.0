Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798830133;
	b=iCSWwLMGyuMNIMplpgeEKn8ht+MxjIcKcchz9O0gRE2mzwP1yI+8A/UM6nlQCN6bTxXx
	 9+lb8FdZ06knxYEAgmmGwDp9s+z7p9lWa1hLDXQp824w8uXHLDSvlYn1xN/U6Zrx2fOP4
	 HetlcsAbUjULWDHpbDd/927JJxQYp3AAqe6gt9CAY9xxoUvOSJPMvyqClKEnO2oNjAFWP
	 dtIoSRW8xmFxHa3B+HhMB5KFNzQavxZWx6XBYDzWf34a9p2mpGLp3gGO3zuwuMzgPm1vZ
	 9hHABP0LYZLDPCMGSsW1Jg36E2OaF8i7UzP/jQog3RitLhisa5K7aGWGVVYqd3lMfSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798830133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=14eSbvn8WmieTXd9N9fPzabc+x31AP/TKMDO8QaKXX8=;
	b=Cui/Htm8CPSF/FWVpqDDRji+94WggFCrz03RaeLYyV3P1reJM1AhNX7pAEJWuEBWIuH8
	 7Smd7hEuqjiDo9S3myPd9qc7/PMXmbWau+b6k5gIyIznAgXMQ1U+FzCBQz4rQ5z1bmkoN
	 elB+X8Cf6dWGmuqJeNWWPO98ue5xdVUcoM+/KqfWJUT6/FQ2JGH46916lmFz0URkP4CM3
	 pZ7AOiS9j3qFAP65Tsdlqd6c2gII68IQQRJflRtM6+ve0LPw+xRVsrB5Q5Jbi0uUj0y6o
	 osxanNiGP0QOExjnL8FJaIDTVXwriGsSKVv+nnX96K+uKTv/n1JEwU6+DDpXu6yaSAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ayVyGB9o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE4A606A684
	for <linux-pm@vger.kernel.org>; Fri,  1 Jan 2027 19:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DE4A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ayVyGB9o
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c56b64846dbso1576615666b.1
        for <linux-pm@vger.kernel.org>; Fri, 01 Jan 2027 11:02:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798830131; cv=none;
        d=google.com; s=arc-20260327;
        b=Ho6ATp93eZt5do5N3eUNGH7CLgfbLS7TmMvRs7DKFXH7GpwLq9+mJ0+HdHueyE0gG2
         s5vXN9oaTQ/qs6QVwjgG8OPaaAn90kfKJLRye0XFtme+1V1QR2G3Od3Zu8WY3YRQ61ce
         wHHvVD2rdXy37DHcgdlzdBxub8rcnSVp17I3bo2z4WFjz4Cpw3caGhF5XIirVOO6W2gI
         skazWdtZtrgR/h/xAp1hQ0v5G9xK59OrHBf68fPf1+1sDkTCMtMm8Q3PZIIiqNzKXWZF
         CR8AJZMROjiTEZvVGIjiNna71GFACUkClYWwQJ9+zfjz4g/tFPVwoYPj0rdj6B3wi/Ti
         lkQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=14eSbvn8WmieTXd9N9fPzabc+x31AP/TKMDO8QaKXX8=;
        fh=WpKD4XWeM+PiwujC8LcwsDegbeN7WCRmErVftvhe94A=;
        b=nQSOs9GIJt9gFTSyvUMc6VVusNALAdGjIr5QvqFNEabYG/dMDKaTaIuTyy9C323us/
         W5CLs9tzct5ffWp2rrXe9PVlr56k2rscXLIPDqhr+aJfz+ZQh0wdjgPrLu6OOy3h8UpO
         LNO4hUSzIYJtgrLsH9h0eeWwZtCO7nrz2E1Rlfe/mkAbWpqfw4g4W4Ha/4WL7lU3fRTj
         9vB2ZJMtsqL+UR3z/W+U79uPXTN3SOzd/Hykm0NfJn9xD733E9zUXfbUUsJXpbYlXCcx
         ziULj6ZTuiAICj2HAlpf7DaneLTm1IqgDYk6oLqQWfj8MmTrha2dVJMum+Qh0X851xYv
         YMsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798830131; x=1799434931; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=14eSbvn8WmieTXd9N9fPzabc+x31AP/TKMDO8QaKXX8=;
        b=ayVyGB9oKtz9PaeJsKvqd14lpSl1dLNyca+1bTRb4TJFpIOWTu9U0oue3Qg0sD0U6p
         OjpJYtrVTVFR96aD2f8l6+MEmnABD+FDcuJc60THV6Jk+ELZElpiRvz7u2cX1zwW92GZ
         dVSX1i3KB1ytHaunh294BI+XntJe2IJO9rhehU8s67f4+g5XDGKaVgy6gfzh65Z7sNF/
         rhZ0NxzOVwyGgiUaJAFrjdJuC3zHn5HBkhfCzwJJ69ivrl/jzZeiPdZhECtuDCyS762G
         aS6J63nvkQ+HtAKOTRdTOoB65p3EsjN67XZkveGJc3G7ZHYuTDZmXDmnXcXyTXhahRZP
         fpnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798830131; x=1799434931;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=14eSbvn8WmieTXd9N9fPzabc+x31AP/TKMDO8QaKXX8=;
        b=PQV8OsSuCFdwJx6WgTSUVz6CZvsVN3Hkfn9OPC3Aem4SYqSIlwJRmSHyMlWx36H0Mu
         0LmeHMDaakms7/ujZMYKI1EIXGvFOmQqrP0bfgUlVE8JRbJLoHPoOi4Yb95Dv/E8eSn0
         6ebhwCLXTA1TmVFpJs00hitwAfPUW7fyUsdCe5bHf4e7bsrM1vbN5z34M3LmtuwH6TxQ
         FU/wRATfbJTyQnYhvT0tCfKkjZXosE+fBeWGKjyBN0Hpl60mvkSqmimyjwrGlmFGFaHW
         lQFcg/luV82/Wl+Em2B2+0duvhvgeRXJo4p7EVbLohq+fTghanfNlCxDmzGHt7xZvR61
         733Q==
X-Forwarded-Encrypted: i=1; AL+hErGab3PgNBGkBhrr0HXBnkINsE0xfvgPFGZcraRjv2axtwROwMjU3j69o+4KuiN0N0mrJ/6HOniQvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uERbg6/WqXwRGHE0siYLGGcyd8UniOCDGh68LGeTN65Uk6PI84e
	EUnj/vCQQSwx8nAB4BYQ6IyZIb91IKASl0P4fXe9TLUhiXm4ey5TAdTqAVM5vy8nCImm6rbhrbL
	u617ihkJoGdSHNJZRVNL6xEfwKGpHTo4=
X-Gm-Gg: AZFdTZf9VpXEIxD3W7QmDPLCfg5OuEk9oFVdA6MQKieO+FaHAoMA/d31p6R6R37hMwB
	e+VWUeWQPCpSlv+AJae1Gy6s1mVgEEQWVb5sTUjBca+4hscFrnuIg8SN+1K5V4Cy5ZwwzXKu6Or
	JrKPi5MfP3bWc+CRx9Uch7rluW6AgHhTBN4TRf34d7Py4h9l/nqLe+E4GaN1AKsd7nYRVNJpj0c
	lJ9+72TtmxTb/M6YIsrhpGTU8QIhuuxXDIwRNgHu3WHxu5AJyq9bkkbcM+nL+Scg0AehNAjraJf
	29KFfrFH6/YosL/5gkJ3NT3Y/BI/9EHkwswDpyfb7b/NBDrb/tU4immNxQrWZ+qttbMtTTBGJvU
	QTsxiPWfh3PvnKpNNVS4+JTR/43JtBsGY8VZJIP8RmiTgGH8Gb4511F+IrwM1pQIr/X1ar1SOnt
	Q4F9p+YF/pagO3nDFukP8BiSGtdNEUoOBx+XY=
X-Received: by 2002:a17:907:859f:b0:c4c:c62a:b9b3 with SMTP id
 a640c23a62f3a-c59ea825753mr2032944166b.22.1798830130793; Fri, 01 Jan 2027
 11:02:10 -0800 (PST)
Received: from 844359873254 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 14:02:09 -0500
From: Marco Sousa <marcomsousa@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <azfaOuiCn2VdvDaE@wunner.de>
References: <20261231-pciehp-no-hotadd-in-suspend-v1-1-f177211a5855@hsal.es> <azfaOuiCn2VdvDaE@wunner.de>
Date: Fri, 1 Jan 2027 14:02:09 -0500
X-Gm-Features: Aa3M54p4zXOwUsxrYosfHajeKBZrJEc4kOvAy6KKGPvKl3Snd0B_03JwOxfydi8
Message-ID: <CAHRsBfbgfPMpKtX9zzu6oarFhQAPg2EfasqjRiMJO83+5xkCqQ@mail.gmail.com>
Subject: Re: [PATCH] PCI: pciehp: Don't add devices while the port is being suspended
To: lukas@wunner.de, hugo@hsal.es
Cc: bhelgaas@google.com, rafael@kernel.org, westeri@kernel.org, 
	superm1@kernel.org, linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Lukas, Hugo,

I tested Hugo's patch (applied cleanly onto v7.3.6-arch1, exact
diffstat match, local usb4-dock-pre-enum workaround disabled,
pciehp.dyndbg=+p) on my ASUS Zenbook S 16 (UM5606WA, AMD Ryzen AI 9
HX 370 / Strix Point, BIOS UM5606WA.321, 0000:00:01.1 [1022:150a])
with an HP Thunderbolt Dock G4 (8086:0b26 + igc 8086:5502).

It prevents the s2idle hard hang and the "parent 0000:00:01.1 should
not be sleeping" race from the exact failing precondition
(0000:00:01.1 stuck in D3cold with PCIe tunnel 0:5 <-> 2:9 already
active and 0000:01:00.0 / enp96s0 absent):

  [  175.215832] pcieport 0000:00:01.1: PM: calling pci_pm_suspend
  [  175.216968] pcieport 0000:00:01.1: power state changed by ACPI to D0
  [  175.221269] pcieport 0000:00:01.1: PM: pci_pm_suspend returned 0
after 17699 usecs
  [  175.221394] pcieport 0000:00:01.1: pciehp: Slot(0): Ignoring card
until resume
  [  175.251290] pcieport 0000:00:01.1: power state changed by ACPI to D3cold
  ... (Last S0i3 Status: Success, pm_wakeup_irq: 9) ...
  [  175.291025] pcieport 0000:00:01.1: PM: calling pci_pm_resume
  [  175.292023] pcieport 0000:00:01.1: pciehp: Slot(0): Card present
  [  175.292079] pcieport 0000:00:01.1: pciehp: Slot(0): Link Up
  ... (0000:01:00.0 and 0000:60:00.0 / enp96s0 came up at 1000 Mbps) ...

Tested-by: Marco Sousa <marcomsousa@gmail.com>

Three observations from the trace that may help with v2:

1. Why this happens even with pme_is_native() == true: 0000:00:01.1
   is runtime-suspended in D3cold with the docked PCIe switch already
   behind it. pci_pm_suspend() calls pm_runtime_resume() ->
   pciehp_runtime_resume() -> pciehp_check_presence(), which queues
   pciehp_ist. Here pciehp_ist ran 68 us after pci_pm_suspend()
   returned (175.221269 vs 175.221394). So pciehp_prepare() blocking
   hot-add before pci_pm_suspend() is what prevented the race;
   disabling interrupts + synchronize_irq() in pciehp_suspend() alone
   would still race unless pciehp_runtime_resume() also suppresses
   hot-add during system suspend.

2. Caveat with pm_suspend_target_state != PM_SUSPEND_ON: in
   kernel/power/suspend.c, pm_suspend_target_state is not reset back
   to PM_SUSPEND_ON until platform_resume_end() (line 550), which runs
   after dpm_resume_end() / pciehp_resume(). Gating
   pciehp_handle_presence_or_link_change() on
   pm_suspend_target_state != PM_SUSPEND_ON would also drop the
   pciehp_check_presence() call from pciehp_resume() unless deferred
   past platform_resume_end().

3. Minor note in Hugo's patch: because pciehp_resume() clears
   no_hotadd and re-enumerates before dpm_complete(), the newly added
   switch logged:

     [  175.310892] pci 0000:01:00.0: Suspicious
device_wakeup_enable() during system transition!

   Deferring the missed hot-add re-check (and clearing no_hotadd) to
   pciehp_complete() might avoid that warning too.

Thanks,
Marco
