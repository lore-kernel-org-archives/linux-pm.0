Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817822;
	b=xZGcu5bYwHJ8toRH/Trz29pR3gcxdDc04CyL3jYlQuXIWnuz4088pCeHuJwtmrB+zwaO
	 tYV+K9iGBEw5KSLAj9dnURXVR+VG1eahfbryrFj6biFO0TNryj60f7nFr51eo1ggLA+me
	 ezZVNIfi0aRlhkwMz17PrhwubajLLWrBs8943B9zUMrjhGYGLT9ZUMY05qPXeH056TK1k
	 8VdmXGIKrmVDNnpL0Z0/HI8/jlzMl17ExH9cUjIm7DsDzBxVDZTr+X1sRw+NfXN9ygAPW
	 Mx+xlrx5Z7FPpmtceUE5AWVvuUM0GHw8HzUEV3gJxbK/+9Y2lL+tkW8naD1PbHglbDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
	b=3ADxLeQsm5fC5VCxU1lCmZntFusFoj+25q1LplhasDyhni/NIaXhZAGPMFsKLQthf2lj
	 H5Qbo93uDQTLsJ8TEmxYrtLE56vD+yEi6ln+ElKA83g+M8JJYOE6xLuOo9vdcWtvQyZeU
	 fugeKZy2S0lZZX1swqu3tTtNmOJX1qHYUW4NSuxxXulzqfhW41tb23cTpWeSAgwxaifMx
	 qKjHiY9D5ZszUWmgkwFUMXlCiGYPYkR0epjbXWf4GPcRC+OBAuL5q/xoGi3anGf39DRQV
	 JCUdSsmTg7jAQpEW+Us0OmKx/qPluTcgb6+7XYWWKQMCWfeqvIqB2zrx68jCwgQ6kSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Ni7+qP6C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 408B3606A691
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 12:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 408B3606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Ni7+qP6C
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so622530f8f.1
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 04:03:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817819; cv=none;
        d=google.com; s=arc-20260327;
        b=MoG3QkciTbOsyWoGiqk1e6ptDQVmHpbPWG53YKrkXAZsApSj61L0aOIwaj3V9ehGdV
         H0iisfT8Ozy9ULt7t/aP2UoV27OmmnynTT25batvFc+Op5oDPXmfYV9yoJpLuH705vLc
         XaK7nVv7IxYKuS1bk9kks7nV8XhrfxcK6a6AKVIHVdfMvjgveGF+ZIGA2C+kcNmR151R
         X8d/woVo427ZJBfxcQcbx1n8bZXnHHrHGzIbTqMgKLVmJeiozqAXLcLKHziOkelEVef6
         CY8eBPlz9/GRgnlHyd9UeGTxWHBuQaR574P5XmrB+RvimD3pg+A7lnYa52YGLzZa07sl
         rJnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        fh=dcoydCKY1JKa7fMQEdfXD0qLOSfIKzf7N73fXxXgRVY=;
        b=Oo8k3sx0U5wzB1BMdcjuULNiunQ4uqnLQXeIhblQt4FeQflzoPJnWMhdJKI50s2LQN
         iLaQWv/B1kIyP5xu61bRlxQ4yNDUjrnYLUiquq4bxHs1DFFOXyjuM1WSYOB454J3b/Ul
         /LrWo5ZWMF7yM4EBDOD+e8aBVQ+Jn/75x1KiJD2wwEuqmhnyBlxUOh/T4cPqVP81neST
         WqaGsYMlSYd9zDLuy/Dd3+uPtEagHKQOl0b2PiPYbzwq6lUBd1ivECLiCWJPG6Og/mS3
         0MLegj4JDnT0mbwVmg4TCGzUnULySjUz9AxQBA5q6fSqhLo6lMn6My2XeLrl+LMWmWVh
         65JQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817819; x=1797422619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        b=Ni7+qP6CiTRHisShr47wp2LmlifcUMpSy4pN6eS/xzccQqKJLFTPkGYXSou/6DeQ/c
         kavu1YFq89geg0tOmuREmLUaFtXz4AWt1a2nwZBhYrG72Ce1myEsfhNtCN68zSu4UZoC
         O6MNmCvLAMSMcJQR2GgAf+0BCxSCxFHGjl0hEqSSciFxy7g/oWzwts4LBt2raQCyno+u
         g03Qhb/lfaKz4Nchr/zlxxpxwuQTklM10l6VMw3s/oKSBblNiMR+xFy91f0TmxpWgQxy
         dgrz4pCNEN9N+EdoYVIOr4eI4Wda71BMjeJWBebGh+Z35zmwdkxq4SFyy7683l4bBqVR
         gLxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817819; x=1797422619;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        b=g7N4D9S+9yZESzxhRse+JoL/hB5i+nJ8yhQNPUvy7Q71zjIhR3QMSKg/oPi4QUr8Fu
         l7PvEjhggini42b5uOti6zvkJO+hcMXNn26zijnRVsubeSSY/EmLETUze+Io7o05YrKb
         zKDwtxKZ1tj2/9XdnaNs9D6fVJ3NA8QkFlBqo+UE+N/MgD+uBqHP+j5zPkuCKJh81bZA
         /9PsC695ml284/WyTFclrdI1niVr0oPc7tEmwtdu3ZIVF30u/T1APNfVxhX8+tg2OGFq
         3FkcKLM6SxEHtnJ1BEiGMuoL0zu+oLa9J5vEvByBLB22P7XLIaCW1WqAeyPpRXLjk/5N
         5oKQ==
X-Forwarded-Encrypted: i=1; AL+hErFddJQiHKbEp92tqo06GBT1/hpq3Vq6inahEO9TRGU3PFGZ0fOcZPRDa/UEJ9+8yT4OQg/q/ltPjQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHcscfVYCEjK8uLLDaBxNIlqhICDenoDAuEAh2vkbILbsu5eBPM
	nAukO5TZh37SowldKFhU2aOnz7LaeCqGXBeQ8NGFrrRMrixEEKI6zv8qaBN6SyABkH3DTHdC9pp
	sinvMUFnskFNjoHP6Kg7PEB3wcPGfZv123cBrFoteWA==
X-Gm-Gg: AZFdTZceikHWTuCB9ZXdfgqlaXihFhcENUYL4B3hLQDuKFmR1brhjs8blKwsalIR5NX
	oRilCq0/gMM/kzZ651G5tQyMeMN80ZvM+12oU4Ll+rdd2Yck8/axgOsgczAiuRpTOEyfu71Q8HK
	mx75VGeN34iRaDKE7JDo5orcpVED/3aAkIWdfsdpdIuOY0Ht6rzFyBSTscvf3QyL4kpPGMv73/G
	87u1iNyAVd5KBEDz4n3/sIST2LgmlzsUbRfmeZtLgSR9EP12b39RoC2rnnzACsnmk5qbVd12Quh
	3sUZNQ32PceYrKvE1zVPHIORtp+s1lTH2C+tPly/dX9eQVzwQkOYADLsYWYPnf7o3en7vZBA073
	0RF/2stWDRJfTaSSy9nvwYp3UrzPC1Ldpn56qKnPJUsh+MHHgIELWSTWTeqMmYF611tkXB/x6VB
	xWm6cYM9eGngETOGi9+pgLjxzcO/37+/ncHaF6oSTBPsk90BxHxMzJclAu
X-Received: by 2002:a05:6000:112:b0:4bc:38c7:aad6 with SMTP id
 ffacd0b85a97d-4e04a07f9d1mr3543544f8f.36.1796817819147; Wed, 09 Dec 2026
 04:03:39 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-6-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-6-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:33:23 +0530
X-Gm-Features: Aa3M54pYACqgr4Q0aqZbWTnTvLCmz2_0oVW4lYPqd6qtv7J5Vp-Hun36hjJZTXk
Message-ID: <CAAhSdy1g+BF4Dt57RR5kPd6CTwJD1p9QCC1eVQ+xEcnGGyPgXg@mail.gmail.com>
Subject: Re: [PATCH v2 06/15] cpuidle/riscv, cpu/hotplug: Update name &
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

On Tue, Dec 8, 2026 at 2:01=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The RISC-V SBI idle driver registers its hotplug callbacks at
> CPUHP_AP_CPU_PM_STARTING, but its state name ends in ':online'. This is
> misleading because this state belongs to the STARTING section, whose
> callbacks run with interrupts disabled, and not to the ONLINE section.
>
> Change the suffix to ':starting', following the naming convention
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
>  drivers/cpuidle/cpuidle-riscv-sbi.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/cpuidle/cpuidle-riscv-sbi.c b/drivers/cpuidle/cpuidl=
e-riscv-sbi.c
> index eacffd4c02fe..94e9c54ebdd6 100644
> --- a/drivers/cpuidle/cpuidle-riscv-sbi.c
> +++ b/drivers/cpuidle/cpuidle-riscv-sbi.c
> @@ -144,7 +144,7 @@ static int sbi_enter_s2idle_domain_idle_state(struct =
cpuidle_device *dev,
>         return __sbi_enter_domain_idle_state(dev, drv, idx, true);
>  }
>
> -static int sbi_cpuidle_cpuhp_up(unsigned int cpu)
> +static int sbi_cpuidle_cpu_starting(unsigned int cpu)
>  {
>         struct device *pd_dev =3D __this_cpu_read(sbi_cpuidle_data.dev);
>
> @@ -154,7 +154,7 @@ static int sbi_cpuidle_cpuhp_up(unsigned int cpu)
>         return 0;
>  }
>
> -static int sbi_cpuidle_cpuhp_down(unsigned int cpu)
> +static int sbi_cpuidle_cpu_dying(unsigned int cpu)
>  {
>         struct device *pd_dev =3D __this_cpu_read(sbi_cpuidle_data.dev);
>
> @@ -175,9 +175,9 @@ static void sbi_idle_init_cpuhp(void)
>                 return;
>
>         err =3D cpuhp_setup_state_nocalls(CPUHP_AP_CPU_PM_STARTING,
> -                                       "cpuidle/sbi:online",
> -                                       sbi_cpuidle_cpuhp_up,
> -                                       sbi_cpuidle_cpuhp_down);
> +                                       "cpuidle/sbi:starting",
> +                                       sbi_cpuidle_cpu_starting,
> +                                       sbi_cpuidle_cpu_dying);
>         if (err)
>                 pr_warn("Failed %d while setup cpuhp state\n", err);
>  }
>
> --
> 2.43.0
>
