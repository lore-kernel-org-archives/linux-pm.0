Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796959405;
	b=O5FoG4b40uPoKIANiJZTQOTnUUYfyH64ruiOE2FrB38byKfjv37Sew50pzewufTgaO2j
	 asSR2njLyrePRn+0LoEjFGbTaONXDZSaMZj4pbkgHnlmzONgT/oi9lFMOWlw9zOYL6aTT
	 YWfcIx7gffYzY5/yQgeTq9ijD+MHYZjNe/XPtPqQLYSAlf1D5vEJC23VpqvJhm/NhYuGa
	 Ht2dStMW2JcnV8U/A8kGSFxeYRPGQb6VUWIPzkyxNHa0HrD0KHXdo/C+Xhfn7WYFg33CC
	 5n3Lnyc1LlK4UUygGaOCfQz4Ub1SQLRR/BTyjwlB2yQkcaMz7dANJkG4PojwGDY2exg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=937HmHsyHmzaNqPBnVDAX3jaag/s19s3L+Iz9Tvc7K4=;
	b=22tHbQYWMDW37edtkZLji/6I7kHVu21ptU+6y5GMLr1JH5cxl7jl6xZNQgZYtJ/dUkbh
	 O3eqC5lbTWY3P058ZFwVKpM+h1rHpo1MX4eKg6AI/VWC6Cvgvb7Qss4DZmjEq3K28lx1Y
	 TdtATdpvjFZrhRu3Z66B7IrzpTmyiZ3NV/MdRVPf3Ri6b4NOefp7ujFcL1dIJQQZuVicj
	 FETLnU+W1naf5TLjey3jHChzTxlwEZryjshfpe/tU+6BMBtrAQcjkB2lZjbKOp7bcopZf
	 sFWJruWZZPfh8y9+PwnSo2tYGb5xDBgJ4srTKFFru324p0AGDHz9SuZCmXGv5FoEjdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=NHW5gnLJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87D7606A31A
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 03:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D87D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=NHW5gnLJ
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-70b875f6f13so450250eaf.0
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 19:23:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796959404; cv=none;
        d=google.com; s=arc-20260327;
        b=KyyzYKDp6SDxr5kuJR27/I6I7IZO+7YUVKSRdFNKH+8TQdl9pqpCtaHBkZFTCGaqlT
         YvfchRqMC1w398dzwjlF0DjPuyEVdhgHDFlbS3Jjp7hmw4uTLFazIB7LKDkernBePgpA
         GXgxYo5aG9b0xHYkoaiF4ndppxZVBadIu0xUbnNMaTRIR8YoVku1Td0+Ts59T8dS2ijZ
         iSKh9CFYrReAWSPKjrJaZVM+uGua8/10bZQ/tkI7SMD5q2J+Rl51QIlm/Kb9p3jqoliu
         vdOvLBMPAizCSwux15Nb6w1LCEMOgoUTBUZ5l6NAunRtyhidfpbqKWpZE9X7F1bnCb19
         tZAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=937HmHsyHmzaNqPBnVDAX3jaag/s19s3L+Iz9Tvc7K4=;
        fh=1uc9K//MGV7w9hwslpmelqSNljnsBFMamVndPspqyPI=;
        b=UUKE/o9Cd0NqdFrdkUnxUO3Aq4+O8XA1eTDvRnphLJIW5anYT42TOUvyu9lBeiOKp2
         0XUT7GDdlcaWHZhQw3u7Igo/Gcrzo2ZV6s78aQ2a0roEG6h/jVjOxbl8qTWwelVTa6Gh
         sSOlqXVOCwXeOg1xwJCJprvvjSKDJj0xfSM+BRLI2QaTN0OUIsLqvCqmnSVElmiOQrk6
         BXBrYSoPX1Ss027R4qYmjYddXV+JcZQmm1T29L2bF3NddHDIF/o9WtW4bk6TaucpZcbQ
         RBArPKJZQl9yZk4QuN8D6PFtbrmoG0W1+I6FBIA5WZSXkqSHQIYcKhHpUhij4BFdgWs4
         n5GA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796959404; x=1797564204; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=937HmHsyHmzaNqPBnVDAX3jaag/s19s3L+Iz9Tvc7K4=;
        b=NHW5gnLJDSuurv+KssMsYppv6Xefys0sVDN3Yht2JbvSoCB5IWquz1JRfrylmEzLr7
         FxoA7LSme/KJu2fBTUrEbXBCLP48bqLdrMPI8U8fuQstp9276kP2rgd7LuwmZ4Zm5RiG
         FjeVC4gSNL+iONw8QlESGcbsfuOjKPb9hJviNjjtnQc5Agmb/v//2WGcH11C9jqgvkex
         lOx5k4rVa48S+16diiikppseTi+MGE/XeujKl7B19oPowQsIQr9BzitR/rcJeN8a4yoJ
         Wmv0d+D8H0MjnqOgVZ0o1O4xc3MOH6rCOzHQywGPnKQu3suWXN+8tC5ESdleZuu1i34S
         qPhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796959404; x=1797564204;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=937HmHsyHmzaNqPBnVDAX3jaag/s19s3L+Iz9Tvc7K4=;
        b=pIJvAvJMzQ7RQwH/EuZ4aHgKKlxVH1wfOQJ19RBPV7E89ScVB5gn+JrS91lqRdbYdK
         v0qRxfcPrVvWiz40tPNZTvXDfBrV98toXZrRymPDERYwa8cw5Z7j67BHkb3RNc0yQpYB
         zvwNWLUxLW94n88g7XsLvkaczl0ZKrRDGoo63o+gDDj+LD42F/LDn3gb2rHY8ZHPjv8L
         s2WkuREzXiFlmohSWB8DihO+tZwB9gVFGfiWXPI95SUvWww4AGGR/INRwUhq8AGBEU1v
         JK3/BYDXT6otD/PfVkB0l85jslbo0EW674lhdD018HhDBRzeRzYgx6eA2NMXs/PAVezL
         N5Aw==
X-Gm-Message-State: APuU4Z+SvLjdHE+of7cv0zWFx1+AKDgbbA1fz/EpaHxcuh1PF25yy2Pc
	nddgy5vm2pE95PSIcq4L4LzELZFruOEhkPJChSviInRU4EO6xRHIHMITKrQ30dU1zXlbuhRGl1l
	ltGxVMBMsUnkAMBqGx6w2kL4BagvksIGGjxB7HSU9IQ==
X-Gm-Gg: AZFdTZeK1dlu8jSDVtsdUV+ovu8E/FqgRG0KKLz7Hgij4mfzj0ulKNS6DpI0yBvd6P8
	8zNYQ2Cz9LR/oujUS3wBlNok++CWBs6YSFeUBuaPzRUzXWJSPaIjlwEpmrXwTS6oA6axfr8MXq0
	oiw6g9Jf/wPSBOppCKz22Xb1Bx+EtIAkpTxzU4aw9TtrOdZCC/tpqQ/4REuRlGpxk2pqxDuWuv8
	DToBIYMODzgvqyT2dIS60JxlJXNF4lvHyJ5nLpYv9RzWhcZSbH9GYSq90oU44dMymZ59KDFwoJa
	WuXQmjRpct/H4vq8ng6rc7hk5yaUX7KJ7WSE6n7lhFRaXCqiWu7HGsQgdG8blr+fmFF6wdtcvBt
	we5V0RaVCbxHiJUH6GjhtmyCLqNsdioYl3+jUatYWRAZudMsjNNOsOKt5Tjl6
X-Received: by 2002:a05:6820:209:b0:71b:8a74:fc30 with SMTP id
 006d021491bc7-71c4cfe0db8mr857246eaf.89.1796959403744; Thu, 10 Dec 2026
 19:23:23 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJh9TS+k9P7bpa5gW+XV_da6JvA6TOGFJEdmsEmAULNAiZTBaQ@mail.gmail.com>
 <CAJh9TSJWr8eLG=9_UjwdOqwUqfsCxaAJb8NUUJ9NKjnmPcLSPA@mail.gmail.com>
 <CAPx+jO9x304geo422e6PGNGPNsgSPAKcqUUyX244jOwy7fNw3w@mail.gmail.com>
 <CAJh9TSK0CJPWGFQYFcWmA4TqcZuDTdrmOduBzZHVgSQVomCZeg@mail.gmail.com> <CAPx+jO89BqvJuoYUddKvbgsuOeJEft5cFp8HnS=04-Y6uASi3g@mail.gmail.com>
In-Reply-To: <CAPx+jO89BqvJuoYUddKvbgsuOeJEft5cFp8HnS=04-Y6uASi3g@mail.gmail.com>
From: Jimmy Ho <jimmy.ho@sifive.com>
Date: Fri, 11 Dec 2026 11:23:12 +0800
X-Gm-Features: Aa3M54pFeY_cDYeeZR5D_D1RLteUDwWW0tv6Ef-pdGyrGVJYf5vd5Nw9L7UDuAg
Message-ID: <CAJh9TSKsMf7FGkCvX9riuLWHo+uqLpg_1Z5aX5spE+euLz3USw@mail.gmail.com>
Subject: Re: RISC-V genpd race in OSI mode (genpd domain power_off vs firmware
 suspend call)
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: linux-pm@vger.kernel.org, linux-riscv@lists.infradead.org, 
	Anup Patel <anup@brainfault.org>, rafael@kernel.org, daniel.lezcano@linaro.org, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Samuel Holland <samuel.holland@sifive.com>, Nick Hu <nick.hu@sifive.com>, 
	ulfh@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I'm confused about "the FW knows about this and should prevent the initial
core from being suspended."
Can you give me an example of how the FW can prevent that?
system suspend is issued in linux, how can fw know "core1 wakeup ->
core1 hart suspend is happen after  core0 issuing system suspend"
e.g.
the case will not cause race condition : core0 issue system suspend ->
core1 wake up -> core0 fw detect core1 wakeup and reject core0 system
suspend
race condition case:  core0 issue system suspend -> core1 wake up ->
core1 hart suspend although system level genpd remaining on -> core0
fw don't know there is a core wakeup and suspend after core0 issue
system suspend
Kind regards

On Tue, Oct 20, 2026 at 6:38=E2=80=AFPM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:
>
> On Mon, Aug 31, 2026 at 3:53=E2=80=AFAM Jimmy Ho <jimmy.ho@sifive.com> wr=
ote:
> >
> > If I understand correctly, you are referring to a mechanism similar to
> > psci_validate_state_coordination in PSCI.
> > However, there is a time window between the genpd calling the
> > power_off callback and the actual execution of
> > psci_validate_state_coordination.
> > During this window, another core could wake up, enter Linux, turn the
> > cluster genpd back on,
> > and complete its own suspend sequence before the initial core finishes
> > suspending.
> > Consequently, the initial core remains unaware that another core had
> > woken up during that interval.
>
> Right. Still, the FW knows about this and should prevent the initial
> core from being suspended. Instead the FW should return an error code
> for these situations.
>
> Kind regards
> Uffe
>
> >
> > Best regards
> > Jimmy Ho
> >
> > On Fri, Aug 28, 2026 at 8:55=E2=80=AFPM Ulf Hansson
> > <ulf.hansson@oss.qualcomm.com> wrote:
> > >
> > > On Fri, Aug 28, 2026 at 7:03=E2=80=AFAM Jimmy Ho <jimmy.ho@sifive.com=
> wrote:
> > > >
> > > > Resending this follow-up to Ulf=E2=80=99s current address
> > > >
> > > > On Fri, Aug 28, 2026 at 12:56=E2=80=AFPM Jimmy Ho <jimmy.ho@sifive.=
com> wrote:
> > > > >
> > > > > Hi linux-pm,
> > > > >
> > > > > We hit a race condition involving genpd's CPU PM domain (OSI-mode
> > > > > hierarchical cpuidle, similar to the ARM PSCI OSI model) on a RIS=
C-V
> > > > > platform, and would like to get your opinion on whether this is a
> > > > > genpd-level issue and what the preferred generic fix would look l=
ike.
> > > > >
> > > > > Background
> > > > > ----------
> > > > > Observed this issue on qemu platform
> > > > > On our SoC, drivers/irqchip/irq-riscv-aplic-main.c registers a ge=
npd
> > > > > notifier to save/restore the S-mode APLIC context:
> > > > >
> > > > >   aplic_notifier()
> > > > >     GENPD_NOTIFY_PRE_OFF -> aplic_save()
> > > > >     GENPD_NOTIFY_ON      -> aplic_restore()
> > > > >
> > > > > CPUs are attached to this genpd via dt_idle_attach_cpu() (as in
> > > > > drivers/cpuidle/cpuidle-riscv-sbi.c, mirroring cpuidle-psci.c). W=
hen
> > > > > the last CPU in the domain goes idle, genpd_power_off() decides t=
he
> > > > > domain can be turned off (based on the "not_suspended" count comp=
uted
> > > > > under genpd_lock). When the first CPU
> > > > > resumes, genpd_power_on() decides to turn the domain back on and =
fires
> > > > > GENPD_NOTIFY_ON, which triggers aplic_restore().
> > > > >
> > > > > However, the actual SBI HSM suspend call (riscv_sbi_hart_suspend(=
),
> > > > > similar to a PSCI CPU_SUSPEND call) is *not* issued inside
> > > > > genpd_lock. genpd's power_off() callback only records which domai=
n
> > > > > idle state was selected; the real firmware suspend call happens l=
ater,
> > > > > asynchronously, on each CPU's own cpuidle enter path
> > > > > (__sbi_enter_domain_idle_state()).
> > > > >
> > > > > The race
> > > > > --------
> > > > > Because of this gap between "genpd's software decision that this =
CPU
> > > > > is last-man / first-man" and "the CPU actually issuing the firmwa=
re
> > > > > suspend/resume call", we observed the following sequence
> > > > >
> > > > > 1. CPU0 requests a system domain-level power-gate (deep sleep, te=
ars down the
> > > > >    shared S-mode APLIC context) and hands off to firmware.
> > > > > 2. Before CPU0's request is physically completed, CPU1 wakes up,
> > > > >    genpd_power_on() runs, GENPD_NOTIFY_ON fires, aplic_restore() =
runs.
> > > > > 3. CPU1 goes idle again, but this time system domain-level genpd =
reject
> > > > >    request, so it fallback to core level power-gate
> > > > > 4. CPU0's original system deep power-gate request eventually comp=
letes at the
> > > > >    firmware level -- physically collapsing the system domain, inc=
luding the
> > > > >    S-mode APLIC context, saved earlier by aplic_save()
> > > > > 5. CPU0 wakes up (e.g. UART interrupt), enters Linux, but system =
genpd's
> > > > >    software state still says the domain is "on" (from step 2), so=
 system domain
> > > > >    GENPD_NOTIFY_ON will not be fired again and aplic_restore() wi=
ll not be
> > > > >    called
> > > > >
> > > > > This looks structurally identical to the race TF-A's PSCI OS-init=
iated
> > > > > mode documentation describes:
> > > > > https://trustedfirmware-a.readthedocs.io/en/latest/design_documen=
ts/psci_osi_mode.html#races-in-os-initiated-mode
> > > > >
> > > > >
> > > > >   "In OS-initiated mode, there are race windows where the OS's vi=
ew
> > > > >   and implementation's view of the system's state differ... the O=
S
> > > > >   might request a powerdown state for a node from one core, while=
 at
> > > > >   the same time, the implementation observes that another core in
> > > > >   that node is powering up."
> > > > >
> > > > > TF-A's answer is to require the OS to encode a "last_at_pwrlvl" f=
ield
> > > > > into the StateID passed to CPU_SUSPEND, which firmware validates
> > > > > against its own view of system state before honoring a powerdown
> > > > > request. We could not find any code in current mainline Linux
> > > > > (cpuidle-psci.c or generic cpuidle/genpd code) that actually comp=
utes
> > > > > and encodes this field dynamically per suspend call, so as far as=
 we
> > > > > can tell this race is unhandled generically today, on both arm/ps=
ci
> > > > > and riscv/sbi backends.
> > > > >
> > > > > Options we considered
> > > > > ----------------------
> > > > > 1. Implement something like PSCI's last_at_pwrlvl generically: ex=
pose
> > > > >    genpd's already-computed "am I the last CPU in this domain"
> > > > >    information through the power_off() callback API, so
> > > > >    backends can pass it down to firmware, and have firmware valid=
ate/
> > > > >    reject stale requests.
> > > > >    - Pro: matches the documented PSCI OSI approach.
> > > > >    - Con: We don't know how to set this flag properly in a generi=
c way.
> > > > >      last_at_pwrlvl is only meaningful on riscv/arm, so we can't =
just
> > > > >      add it to genpd's generic code path. genpd also doesn't keep=
 a
> > > > >      counter of how many CPUs in a domain are still alive, so the=
re's
> > > > >      no existing state in genpd's power_off() callback we could r=
ead
> > > > >      to derive the flag. One idea would be to walk the genpd hier=
archy
> > > > >      from within the power_off() callback and check the runtime_s=
tatus
> > > > >      of each CPU device in the same domain (genpd domains already=
 carry
> > > > >      a CPU mask, and get_cpu_device() can be used to look up the
> > > > >      corresponding CPU device)
> > > > >
> > > > > 2. Do the power-domain control directly from the power_off()/powe=
r_on()
> > > > >    genpd callbacks (e.g. have them poke the SoC's power controlle=
r
> > > > >    registers via an SBI call, instead of relying on each CPU's ow=
n
> > > > >    idle-entry path to trigger the deepest state).
> > > > >    it creates two independent driver that will touch power contro=
ller
> > > > >    (opensbi vs linux)
> > > > >
> > > > > 3. Have each CPU pass a monotonically increasing sequence number
> > > > >    alongside its suspend request to firmware, and have firmware
> > > > >    itself detect and reject/downgrade a deep power-down request i=
f a
> > > > >    *newer* sequence number from a shallower (i.e. "some CPU becam=
e
> > > > >    active again") request has been observed for the same domain s=
ince.
> > > > >    This is a firmware-side staleness check, entirely below the SB=
I
> > > > >    call boundary
> > > > >    this seq number can be maintained in gendpd generic code
> > > > >    or riscv power_off() callback, where do you suggest this to be
> > > > >    added?
> > > > >
> > > > > Do you have any suggestion to solving this issue?
> > > > > Thanks,
> > > > > Jimmy Ho
> > >
> > > The problem seems very similar to the race condition we have for the
> > > PSCI OSI mode. This race condition needs to be managed in the FW.
> > >
> > > If the last CPU in a cluster is about to enter idle, the FW simply
> > > needs to abort the request for it, if there is another CPU in the sam=
e
> > > cluster that is about to wake up.
> > >
> > > Kind regards
> > > Uffe
