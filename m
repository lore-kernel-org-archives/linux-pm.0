Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244298;
	b=kx0sauOl3hcC3b+pVxo+kqniEaCQzW6xx1M0X7SfX5NyhEE8wUWUYP87aQR2awS/SPkg
	 DNBY1ZIcEW4tQVUJVCkPkqUi1Ag7m/No25L+MAk2jk9IYH4zwItw5UaJ5fg2M4DPkkFsK
	 xNtDFais4afYBZHsu6duyYCtQEnT9rK7wk03hdSeE/7IZsUL1D9G82VTKNGSmZ64waMQ7
	 UkeEuOqSCv0KXciFnyeOP2qd2sZKyh8yj5VivB+as0RQlQ301oKufgj2/rIeniy2jaikW
	 6HwJ11NDhC9qsx50vzHPeZTR3QuTkNJ5ivAWPZ8NnuxqEDaV3aOxqDwmNU0gb0Iadrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244298;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W2oVCLjjRj8OTS372wKOe7u4MAF9EMJzac0bOu4etCM=;
	b=2AEZ3LjxLKa4gTeTAFSatppnVWlJlUP+1+RYf3U+9WeKk/KUzXMU2aijNYMijloaiRwC
	 AHWRPwDDE0fE9idZplyx4tHhuqhv3tFL4yOqI2HJ2UOzMidtA78tss1wCPRmpMyoNwyym
	 b0z8p+3SVVTDk2wbevtMxFLVPZErvYVzA3ZOU/d/JAANrwQlEzv2IrGK4gpNIMSw5BhJM
	 Xz6tJmm5doNolmfvt47vkJ0wQvnGKHyVu8k4Rz99pEZ9VGf2rtiTuo2QmtKuwl33SetJ3
	 Yk0pZqX8mJdNt2I8tJtU1KLVMRZSa4/McvJrPP5m0Ri9IAKuoU2zkToBsAfD/d9yGsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aNGhucv/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23485606A330
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 20:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNGhucv/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B89101F00897
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 20:44:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796244297;
	bh=W2oVCLjjRj8OTS372wKOe7u4MAF9EMJzac0bOu4etCM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aNGhucv/m3yhPgf0mgH9jlBUupZv5u08+bPl4X5n56iaL9TM6jehmEMTh9l4AvtIE
	 PkZtxXtcFAUAkaE9gUZ1c6fC40pjYwbVg7uL/RrK35G0mc8qrKWufGjlrnC0i0LOqx
	 iypHjs4ooQ5T9+m3sA+tv7XEpr5D36oCVClHOgnSk30bL/mL/+FsGsRPc3I0y2hvwR
	 DJBNSQJYco/2OshF2M4UJ5i8gcnKsVjlOkJ05iEnQbJmgD19U8qUXCbo2vHUxNyL/w
	 d0QaoYD9CeFeMZWwLzRCP583xWV6wza6ZJwGPH37UO/IfItA2b5zXkrfflwRXI9Kz3
	 wW+8v6e2nx20w==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3afea669a82so5290151fa.3
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 12:44:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGGBddIwXW057S2YkuNJ2SukoaLil+XBJuhkabEPgu0w2jRRH56aPhFDh33fuq1VUIU5JKX1AidAQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+HXdEpCYU8R19NshF1Gw3hKGLk1iaBEU+mBBtlwjUIShnLe4CW
	gJD6D2OKhOnbWZOS6qrvMyGzUY+TLZxxEFP3aB/gEUawUCJTilYQwQnzt6E2u+SXzTrHffdr0bk
	EU18YwGp57rbgdSAoMnBTWjub0RcEsvs=
X-Received: by 2002:a05:6512:2c8a:b0:5c1:5be1:2ecf with SMTP id
 2adb3069b0e04-5c1bc814182mr11938355e87.51.1796244296191; Wed, 02 Dec 2026
 12:44:56 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128182323.7294-1-sumeet4linux@gmail.com>
In-Reply-To: <20261128182323.7294-1-sumeet4linux@gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Wed, 2 Dec 2026 21:44:44 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gVAB1U141D5ATzPvPmc+oSDo2GDfBzrzrcckxtVHz3rg@mail.gmail.com>
X-Gm-Features: Aa3M54oBL5mFLVfm6sQO_MhU1Rf9MdebbKkxhLGtMLi-4_is1EmTdxRwtJn0NfE
Message-ID: <CAJZ5v0gVAB1U141D5ATzPvPmc+oSDo2GDfBzrzrcckxtVHz3rg@mail.gmail.com>
Subject: Re: [PATCH] powercap: idle_inject: Fix overflow in duration calculations
To: Sumeet Pawnikar <sumeet4linux@gmail.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, linux-pm@vger.kernel.org, 
	srinivas.pandruvada@linux.intel.com, amit.kucheria@linaro.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 7:23=E2=80=AFPM Sumeet Pawnikar <sumeet4linux@gmail=
.com> wrote:
>
> The idle injection API accepts run and idle durations independently
> as unsigned int microseconds. Their sum can exceed UINT_MAX. For
> example, a run duration of 1 and an idle duration of UINT_MAX wrap
> the sum to zero, causing idle_inject_set_duration() to discard both
> values. Other sums wrap to a short period, so the timer can wake the
> threads much sooner than the requested interval.
>
> Test the durations individually for zero and use u64 for the sum before
> converting it to a timer interval. The full sum of two unsigned int
> microsecond values fits in ktime_t after conversion to nanoseconds.
>
> The multiplication used to pass idle duration and latency to
> play_idle_precise() also overflows on 32-bit systems because it is
> performed before conversion to u64. Widen both operands first.
>
> Built bzImage with i386_defconfig and x86_64_defconfig, idle injection
> enabled, GCC 8.5.0 and W=3D1. Both kernels passed guest runtime checks in
> QEMU/TCG for zero checks, normal and maximum periods, periodic callbacks,
> stop/restart, and overflow during timer rearming. Kprobes verified the
> actual duration and latency arguments passed to play_idle_precise() on
> both architectures. An unpatched i386 guest failed the four overflow
> checks while passing the normal behavior checks. The tests inspected
> long timer periods without waiting for them to expire; hardware power
> and thermal behavior were not tested.
>
> Backport notes: On trees using ns_to_ktime(), retain that helper and
> widen the sum before multiplication in idle_inject_start(). Changing
> the callback accumulator to u64 also widens its multiplication. On
> trees without c7cd6f04c0df, keep the existing requirement that both
> durations be nonzero and omit the two guard changes. Neither that
> 100% idle support change nor the us_to_ktime() cleanup is a backport
> prerequisite.
>
> Fixes: cd4c0763064f ("powercap: idle_inject: Use higher resolution for id=
le injection")
> Fixes: c7cd6f04c0df ("powercap: idle_inject: Support 100% idle injection"=
)
> Fixes: 333cff6c963f ("powercap/drivers/idle_inject: Specify idle state ma=
x latency")
>
> Signed-off-by: Sumeet Pawnikar <sumeet4linux@gmail.com>

Applied as 7.5 material, thanks!

> ---
>  drivers/powercap/idle_inject.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/powercap/idle_inject.c b/drivers/powercap/idle_injec=
t.c
> index a25eb2018acd..b6a52f7a294a 100644
> --- a/drivers/powercap/idle_inject.c
> +++ b/drivers/powercap/idle_inject.c
> @@ -123,7 +123,7 @@ static void idle_inject_wakeup(struct idle_inject_dev=
ice *ii_dev)
>   */
>  static enum hrtimer_restart idle_inject_timer_fn(struct hrtimer *timer)
>  {
> -       unsigned int duration_us;
> +       u64 duration_us;
>         struct idle_inject_device *ii_dev =3D
>                 container_of(timer, struct idle_inject_device, timer);
>
> @@ -158,8 +158,8 @@ static void idle_inject_fn(unsigned int cpu)
>          */
>         iit->should_run =3D 0;
>
> -       play_idle_precise(READ_ONCE(ii_dev->idle_duration_us) * NSEC_PER_=
USEC,
> -                         READ_ONCE(ii_dev->latency_us) * NSEC_PER_USEC);
> +       play_idle_precise((u64)READ_ONCE(ii_dev->idle_duration_us) * NSEC=
_PER_USEC,
> +                         (u64)READ_ONCE(ii_dev->latency_us) * NSEC_PER_U=
SEC);
>  }
>
>  /**
> @@ -172,7 +172,7 @@ void idle_inject_set_duration(struct idle_inject_devi=
ce *ii_dev,
>                               unsigned int run_duration_us,
>                               unsigned int idle_duration_us)
>  {
> -       if (run_duration_us + idle_duration_us) {
> +       if (run_duration_us || idle_duration_us) {
>                 WRITE_ONCE(ii_dev->run_duration_us, run_duration_us);
>                 WRITE_ONCE(ii_dev->idle_duration_us, idle_duration_us);
>         }
> @@ -223,7 +223,7 @@ int idle_inject_start(struct idle_inject_device *ii_d=
ev)
>         unsigned int idle_duration_us =3D READ_ONCE(ii_dev->idle_duration=
_us);
>         unsigned int run_duration_us =3D READ_ONCE(ii_dev->run_duration_u=
s);
>
> -       if (!(idle_duration_us + run_duration_us))
> +       if (!idle_duration_us && !run_duration_us)
>                 return -EINVAL;
>
>         pr_debug("Starting injecting idle cycles on CPUs '%*pbl'\n",
> @@ -232,7 +232,7 @@ int idle_inject_start(struct idle_inject_device *ii_d=
ev)
>         idle_inject_wakeup(ii_dev);
>
>         hrtimer_start(&ii_dev->timer,
> -                     us_to_ktime(idle_duration_us + run_duration_us),
> +                     us_to_ktime((u64)idle_duration_us + run_duration_us=
),
>                       HRTIMER_MODE_REL);
>
>         return 0;
> --
> 2.53.0
>
>
