Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817877;
	b=zjcLXS5wUlD7YGy91DpcibXR88dtQ5dEaKdLjb1Jo0tLXvY6A38xhfznqOS36Aknrrum
	 cd9ZvTmyhmALrX60nNsRPKJmwCnCtDTa9fDI+P+nJXpEKkuYMXl0O9Jjf8kqGKrncM6zl
	 TB23gl12bkkFEy5NJ3gCWRqdYDsKqhLoERfiuYY8T/i4opVtr8SVhUNbzgsRmTBxDF8Dr
	 u7TY3Um0a9jeoz41sGqg62PO5B82woKuBkbg35yOjdCUDbUju4jcPDYeAyTJGr62R50ip
	 vbp+suvL9MxU+xToSoAlGD9YqFGScIRC331s89ACCjSRRrBVypS07KOFnGv2LStQxAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
	b=CJcxNXrf4nqW7o6m/IwCqIwQtxkEzmPXwCF+/oETrAqNvN84LF5zowc1XhJ4PR8nh+6j
	 xHlaEixfWdb0Uaqygi6jtSU7fVWEsghEITgqd5inATDLYmGOaFB60Xa0P+B1q/bVcZoSH
	 lhJ399kDBGozRcRI5TLPiu0BENGRpuytGnKVJCX246zq7y58ZWpAcUeaXaKAmlDz8pSaW
	 xx6nPmCvGAg5+/il0zL8aWCyCFvkuVb3sUDvOA4RAwYn1qNLjsTic0GCJHN496jmEzWVM
	 7dprQvNcpDgfut8uSQFvXNLLKuUAghsqOhJYcfUfHNmzA+hiwm9y2cPK+uRVGLTxGdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=YUkhf0fW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C1B606A680
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 12:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63C1B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=YUkhf0fW
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so6087495e9.1
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 04:04:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817876; cv=none;
        d=google.com; s=arc-20260327;
        b=GVZFtz9WQ33S881wxVBsygLOtHAJmxQJQqnAnOh8h+a/wUdMcH7XRzSxbUj7ZjDalS
         1qtnGRReDVCcbQLOKorxsOT4sCbUef52B1NdjOdLe6gOwB3NKKmgUNtHC0rF2cLakrFj
         CS8cUj6ML9fkwEtqD6bXWSuPsSYFxS+x5W0Mf86gZ/iOGV0BJnJ3ZF9r0/E99jEsBlhu
         34sj7jYt+DxCBDsLTQAMLj6kCrNCkBgxd85MIyO7zIujDrpi6YVRid34cv+QzyJlbHf8
         S/xofBg5Si9JXnPSTBanCD8kIs0bs25z5QEMncEMiBzInQuuRolIlzUou6V5GVLPh/5s
         9ckg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        fh=kAqjO6R0a0/UBazb0vSoX+2bV1ibNXIwNpQn1inIJfc=;
        b=gQmo5z7GR/DK8ng4aWxhj6k9zE+5u1TAzdhyq86tnKQTQvq/KVIJbcNrnOeg8mBkQv
         S4JeMJQAIShbdK94aAZ7SWZ27ve1C2nLjNJi5HQwU3BLHg+FxZsF41ZgPJW/FxUVtRpp
         0lJR9clS/fg2dKqO5/UyghZ/RCko99sJF8moSHTy3H3EwA0UDLyHh69AyegoG7sUM2iI
         UuR7UfHosvSwQR7y4JwLBKGXtYTc9zFMq2BsEe+MFYAC6tkZxMdC2ScSuZN8Bbu4FDN3
         xSWDomtcPZ+YDJaEB7Y5FSwaOFwbvepitTYEgY8HT0fSJwvbzfDjPP9nOLF7MuTViNnk
         WscQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817876; x=1797422676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        b=YUkhf0fWAw2qmGgoQ0JjsWv6hDlYwKJ1PP5l+DV6SfpIQkIEUV6UjavuJRdb9Yqjc1
         32hhZ3TgoIzyZUVUrLLaKqy5NBzqI9kPDoBay2BA/hR7ylAhVnGJA7alLqUiNtZDQjH8
         nSa8uQhRkQOMBlJeHgeEKKXKzOrO2lIFCj1GEE3qZiIS5nREOA1RsdHaZKqQTT0F0v8P
         fLix6jPCqxl7Pjd3ss/2nn5z/Z3YQcMN6R6fehAZOVrXkiwJYjaBU3GlRX/Xr+tKpFoG
         4K1B2812YFvW+W9jyG4MP4UdH3WyABHbilgphzhOn5o/lAB1QixKFeIVLJUqWuT8hG1x
         UmKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817876; x=1797422676;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        b=rfQNW9ZWt2J/3m8yV+o/lV3eZybDM2zvyAGNI+2p80VdmwGIsck0HvxFOlaXbtJF0/
         9ImKVy/cm7PPeU6OksYFfQO+1rzzj6K2s4n1GUQ6fBN6b3krKF088qMVf+PMRnt5jg/1
         dgq7V509DUVoqbM9P7Z9lA1mD1WGl1WQhC3chw+ffvxHCagW6BJT6obUsla5zLaQEbrW
         RgdYBVMz4ObaJzIvtFXUVEXeTECmBYP2E7uQFSJeG8RB0FJnAXvwzFoFRWkB/NEShlYO
         HYPqJy8u5u+uwErEjRWD8eoNc/OWY/RcrtuwkE7BUmoUIf18H2sW5MjJ0vPz/SGTFjrR
         IpsQ==
X-Forwarded-Encrypted: i=1; AL+hErEaWedK2NdpcqwiMgdWNXzT1st+QQwnhyG8HIaSBMXTGGkPdigub6dVLBEgf3VxMxAk9kZiN/V0/g==@vger.kernel.org
X-Gm-Message-State: APuU4Z8ihHM8h0ZyhA2bOsKFNKyRczgH6SDwOpw4xx2uLrl7PQ5oe70T
	9XL5u+eNT7lSLx53TmN8c91zgImUykstA3THHw87w8fVK5yqRh11Z7kM/b12S5AFD7NhuIy2SHh
	e2gVZZyBfmQyvBSyRSbU5HdCd79cBDpfm7Zg7JKOIGg==
X-Gm-Gg: AZFdTZfyVRwf60iBjFC/ake8DdGN8NUve/PmnTQxrxyX7ajpzdvTrCHVVLGYaCYJB9j
	TAYRFR1/O5GTgqJFHL1ItM2J8uYZfbpJ7MgWaILiYxtJt539s1NHSqieF6FfnFS+7/rMbAaFuPw
	pUOkzqbvxyuqgMvWJROlu3ZZW2dFcxgJ+Zte84mfru99jkwMGCiA8heW12nBoV9ApN42+HNPAbM
	7NGEjPSRK8W/hvnmI7OiOvDgzdNf4c+pon6V0Ezr4pD7OP9ucuWog3tYfpYM+ABb4Rn7cRl1LN3
	2EcndpimYJKu/BmVCaBtO1TOp9JXweWEfEfIC90aLAwhIyfTP/5U2C3PhH8UUlnPjyyBn1rVeqe
	QUU29WLyTyukLRQu3wg539Y2N88WoeDFfsqL10+RoV0HrJzhU4Dk3daBkoG/RvBmzfcdQmeYwOt
	+ytSWZO2XhnC3V9JJL+Jmnu6c+wvP90VNW+83qZr6A59pw8lvQlIUIFfvDHd0D66e4vtSwNSL5H
	BziOg==
X-Received: by 2002:a05:600c:c48f:b0:4bb:aa4f:c027 with SMTP id
 5b1f17b1804b1-4bc0ec7006fmr50694105e9.0.1796817875531; Wed, 09 Dec 2026
 04:04:35 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:34:19 +0530
X-Gm-Features: Aa3M54oXnhjtAyU12SJv5Zwcfs7-pV9ZpHc0jt_xB9YaOLbCfg-rJyYQlo3fr6w
Message-ID: <CAAhSdy3gnV=k0Q62r7cN-r32pkyZHujt-wMXyXH5pHkCnsFh+A@mail.gmail.com>
Subject: Re: [PATCH v2 09/15] irqchip/riscv-aplic, hotplug: Update name &
 callbacks to match their hotplug states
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

On Tue, Dec 8, 2026 at 2:02=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The APLIC direct-mode driver registers its CPU hotplug callbacks at
> CPUHP_AP_ONLINE_DYN, but labels the state "irqchip/riscv/aplic:starting".
> This is misleading because the 'starting' suffix denotes the earlier,
> interrupts-disabled STARTING section, and not the ONLINE section.
>
> Rename it to "irqchip/riscv/aplic:online", following the naming
> convention documented in Documentation/core-api/cpu_hotplug.rst.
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
>  drivers/irqchip/irq-riscv-aplic-direct.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/irqchip/irq-riscv-aplic-direct.c b/drivers/irqchip/i=
rq-riscv-aplic-direct.c
> index bfd11a884316..2b58db452824 100644
> --- a/drivers/irqchip/irq-riscv-aplic-direct.c
> +++ b/drivers/irqchip/irq-riscv-aplic-direct.c
> @@ -181,7 +181,7 @@ void aplic_direct_restore_states(struct aplic_priv *p=
riv)
>                 aplic_idc_set_delivery(per_cpu_ptr(&aplic_idcs, cpu), tru=
e);
>  }
>
> -static int aplic_direct_dying_cpu(unsigned int cpu)
> +static int aplic_direct_cpu_offline(unsigned int cpu)
>  {
>         if (aplic_direct_parent_irq)
>                 disable_percpu_irq(aplic_direct_parent_irq);
> @@ -189,7 +189,7 @@ static int aplic_direct_dying_cpu(unsigned int cpu)
>         return 0;
>  }
>
> -static int aplic_direct_starting_cpu(unsigned int cpu)
> +static int aplic_direct_cpu_online(unsigned int cpu)
>  {
>         if (aplic_direct_parent_irq) {
>                 enable_percpu_irq(aplic_direct_parent_irq,
> @@ -314,9 +314,9 @@ int aplic_direct_setup(struct device *dev, void __iom=
em *regs)
>                          * interrupt on all CPUs
>                          */
>                         cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
> -                                         "irqchip/riscv/aplic:starting",
> -                                         aplic_direct_starting_cpu,
> -                                         aplic_direct_dying_cpu);
> +                                         "irqchip/riscv/aplic:online",
> +                                         aplic_direct_cpu_online,
> +                                         aplic_direct_cpu_offline);
>                 }
>         }
>
>
> --
> 2.43.0
>
