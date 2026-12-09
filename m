Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817798;
	b=mHXnfN6ET5SKiWn4F13TGD+6yT5aCva4DLzHE2jggJ8vyyiweHYBkDJpIxRgknrU7GiC
	 WfqLLWnKgQvTFOug9pYXf7HsqPT8kZp0TZDYPmiR1I/10XgN8/JXB7fN5WElS/J+RXjBa
	 7saUe6JL6wamR51xixHnSDYTZBCC8psI0GNHgUf0fNdoPioGtDSsneXO0DVrlE23CLZXF
	 OGgEXC+A/V1uH9IEbHYQbCn83TDOxPvOK4oLH+7hXJcT0eCGxzTDSlMn3M2s/KHhhSTYH
	 FM4jgSpP9CjXjudoKOJLB+92EPMODXREGinn8Ns5dmUmh900v2zh64TEZY1PmfjF0vA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
	b=zMCFxv6SNLfmJGnK8vf/bm6mtibmBo4Y6vxwYqU5JbQ8S6ce4BcM2hJFW8TauiHLZGTi
	 6tOgTlYuUbHC01zWeidQDFKHFWVGghhkOfKB8WHedXnVdHzNAFtjMM/6AYe18JdzyHulz
	 MHPxQfY73lbgKsLLggcKbp4dvsy4E1uJ3DqzBy+YcR4YqC4K2fiF/Yvy/xruxzyxN8VHz
	 +T2KDL2sO9nm/Bpc70RVqMJ/Np2pCndlfsCFlur68U83DgAl3FUwJQAODoFLKuJByVJG6
	 Xh913TV2TI/WEs2cW6xrNUEKp6XlBNdk+F+c9cUTrKGVGCFhQRKrJaWM0GaqdB54zyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b="Pt/g2EUM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A13606A339
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 12:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6A13606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Pt/g2EUM
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5273da69b9so112766366b.0
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 04:03:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817796; cv=none;
        d=google.com; s=arc-20260327;
        b=RY7xrEvIYz6C83Z5TVHYwk//OofCu1qD1ETcygrvbeaPItFl97gYcjCGjCbQ/XgJdh
         pRwj+DNFBde6q2ZSCfGB3hIqdgcdeGt02KIBiD+uswcGxQUX+lPhZvWNRQLr5wyLKsud
         MT1twNCaGvnIefx7n+Wrqwa3h5n6FO2KgkbXfAHtfc/aw+ZFX3WY2BoMh1Tsj72aULou
         XEbHI/pDAmVMR5WtZ9++QQCw97rM7qY2N6Klq1Ygfo1nsPoMAfst/EaFAonL+3HXvAzH
         z5unhi/SV2zuZalRQVhpuMwNBgQ0OLRMirZuMYadY3P4pGAHeMpKegaZByZJtWsVMNGR
         CgHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        fh=pQlYH02jK10N4C2rGjt4hj6oUyCjzgMW1beKU1u/6NY=;
        b=RyghdnXIyBc20ebR35AWPB2j4WboSlU8FbZpCppNjSMA0HnymcibMhFLHYojpOvhCx
         HqDK/ITDQPkIoV6RyBo92BoRw7xDAixXZo8JIQHvpMwEMfGXedIXVWSUdZkyyuGhCTsr
         XbjKLBPTfekIT3Va/MGtS68VrnWYQhPHH9f/2XbXZQ2ng5CEjrJYbvoJl2uAzXkbU13A
         j83ly3702+5Q2Zj2xufsdj9uMpMmkXOfqy8EI4Ws4FLf7jZsKr8sFkNod77kV4xmTQzs
         tZqFQGfS70sShm+FLBzvwsdmU9pAgja3jg7XvDP2yR3x6MsvFbNooMs+hXexv+bwYMPp
         cJsA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817796; x=1797422596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        b=Pt/g2EUM+CFOoFb5XOCL7KOY2fdI1WUfzIyDxoD2klrUufbkfxMPUWVANtwKsvv1F5
         vPcGhPQKNprkpLPSG7bXBxINwS2a849Gj6IHpqLMDCdEiMdklH2J42dRAaG+1jXIpGSJ
         bjTKssei1kYVgIRQZhYZ7uwt6KtRBJPjOlSdllwwPzF9EPSwTH2/dlZDAejwO2lQgcYP
         Ur42TdwOyvpkYujawsygIVRkYMxcX6kA2nWyA7WPea6CBoanwErpAIQkOzRn2eENUcxU
         +P7AZdlKh6zwtL+lrQGdgW54fNvqJja4U7fHCmO6eJJ1Y8qZ4siv/iSvStmkcPnXnW+C
         WVYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817796; x=1797422596;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        b=WStZmuJ2wyLu/hyU8zQA85Mkr5d7UQldk5FvjqAXDhR9cfqlD4LueNZGtrQvvFbHvC
         o+5UMaKo9HVpOiTYBhgHHCdcCNGmNrfywg9BI3ij2QevDyRFUsF3mLuOEJASoLUr84E3
         k00stgl0pSzHbKUUmRLS5IlrxTXp/lo+SyZQg2shuth0cgPacr/kfAL4iZpnmTpGj0zS
         2GutY7ngke1fmc+OyVO34EXAd1iiTP83prt3B2azlr2V+ug7ssP3pQrUlUmSdG8J+IRi
         3+yYU5Z01ynC0EGCEowMg53Zk1VhQjsJ7r5YsVcTLkTyGzvnOPidV7TsGVjft6UatQOo
         7D/w==
X-Forwarded-Encrypted: i=1; AL+hErEbBf/u7wSTvTJvwwdC7zQ7gt01cxi383HjQgyhis1zOU3h7YnV3jcHWYElH2eOeENL6TRT/dzAhg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGgPZpcwpahw8B1wbLQwDNK6alcE1fUG6uhRudxa6KICXL492Sb
	UdQVfKuzFwxnjrjvI6O4WW68IORcGHYju7W9edGL4K9hxX7lU2EfYZTTbaZKuPiAj3gEyLUywEF
	tRK/0X4lDbVrpID03aI0GzI3edhPp/UIRpRTvBEjt2w==
X-Gm-Gg: AZFdTZczY8L1Igsv6ayeNshbzUlIvzllZqpXU3pyn7WzWeB+VnBLpDZ4BFblWo4coCV
	2pfMKx8Ad8Kr7UNZeQ+5tzKGnRBV1NUdeB7b4Yt9EkLHkeM5pQ4bJDMWSKyfo2swXkhTaWPORdi
	gr5I17ciHx/+sEliNSzRoG8xMCyaEanftU1C4c0fpprUpyAAn/aigsSRZdhAs8H89qTF02VWEwL
	iT/J+ksTvkiTZAMvaA7Vo+N99qMnvzKITotRD635+LcKmykGMZ5mrV5YG2ecG6bifqcadqCOfKZ
	8ClfLz67vzWCHLTxAaKeAzuFWfq707bFNRdLrdL+A6kAVETzJtOCiQ8WkxarJpkFlB9ubsrdtXc
	iTKkLdTvQh1wyWdQx1Ogb6gmRGbSspJBNpCtjFmjYitp+9ogd9rzce0T4/ARb6yD9iTWF96cdsv
	rQzNrOkoklvxbNBs6LLUogGNmCUL3vnk5IlhAAY+WFzSTl+W5jCelDrgvc60R6tTig5BzlpZq8l
	QhdKRM=
X-Received: by 2002:a17:907:96a1:b0:c55:93b8:9de5 with SMTP id
 a640c23a62f3a-c55961d3cc0mr182454066b.1.1796817795872; Wed, 09 Dec 2026
 04:03:15 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:33:00 +0530
X-Gm-Features: Aa3M54q_KFHDejAGFs26CrKYwgUkrBkfpaV9bwrqftCO7l2wKOkIiTdU_f1Vr0o
Message-ID: <CAAhSdy0+dtXG8SW57i1bgv13CMzSZPoQvAu5tdRk6z85Kh8m1A@mail.gmail.com>
Subject: Re: [PATCH v2 03/15] riscv, cpu/hotplug: Update name & callbacks to
 match their hotplug states
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, 
	Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
	Anup Patel <apatel@ventanamicro.com>, Conor Dooley <conor.dooley@microchip.com>, 
	Caleb James DeLisle <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Herve Codina <herve.codina@bootlin.com>, 
	Chris Packham <chris.packham@alliedtelesis.co.nz>, 
	Markus Stockhausen <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Christian Loehle <christian.loehle@arm.com>, Atish Patra <atishp@rivosinc.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, 
	Mete Durlu <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
	linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
	coresight@lists.linaro.org, linux-leds@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, 
	linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, 
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Thara Gopinath <tgopinath@linux.microsoft.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:00=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The cpuinfo CPU hotplug callback is registered at CPUHP_AP_ONLINE_DYN,
> but its state name is "riscv/cpuinfo:starting". This is misleading
> because the 'starting' suffix denotes the earlier, interrupts-disabled
> STARTING section, and not the ONLINE section.
>
> Rename it to "riscv/cpuinfo:online", following the naming convention
> documented in Documentation/core-api/cpu_hotplug.rst.
>
> Also, rename the registered CPU hotplug startup and teardown callbacks
> to match the states that they are associated with.
>
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
>
> Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Regards,
Anup

> ---
>  arch/riscv/kernel/cpu.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/arch/riscv/kernel/cpu.c b/arch/riscv/kernel/cpu.c
> index af84b97af3a1..2eb4bd346f30 100644
> --- a/arch/riscv/kernel/cpu.c
> +++ b/arch/riscv/kernel/cpu.c
> @@ -192,7 +192,7 @@ unsigned long riscv_cached_mimpid(unsigned int cpu_id=
)
>  }
>  EXPORT_SYMBOL(riscv_cached_mimpid);
>
> -static int riscv_cpuinfo_starting(unsigned int cpu)
> +static int riscv_cpuinfo_cpu_online(unsigned int cpu)
>  {
>         struct riscv_cpuinfo *ci =3D this_cpu_ptr(&riscv_cpuinfo);
>
> @@ -221,8 +221,8 @@ static int __init riscv_cpuinfo_init(void)
>  {
>         int ret;
>
> -       ret =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "riscv/cpuinfo:sta=
rting",
> -                               riscv_cpuinfo_starting, NULL);
> +       ret =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "riscv/cpuinfo:onl=
ine",
> +                               riscv_cpuinfo_cpu_online, NULL);
>         if (ret < 0) {
>                 pr_err("cpuinfo: failed to register hotplug callbacks.\n"=
);
>                 return ret;
>
> --
> 2.43.0
>
>
