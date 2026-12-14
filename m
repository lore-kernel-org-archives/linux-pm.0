Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284123;
	b=yTBWCpRHsESB1m6+XpyqzY/CFL5qjoXirE64viRK4bt9Fo5MCWl/AE/iPilEaAbq6IQL
	 qYfqsCG4MvGgJfp/N+8Oj0yy9i+5lnT4A5kQIqNVb1UUrU1+95s0DTsKLLC/VEEaTdYBp
	 GxktAnQaFCIpIikQ2wF/9o3L8NVPG1/pE84YvxIMWSEEaCTIHzbVPNEUtG4KuEzJEYmhG
	 r0JtTS4Kh3MCgfJZdLmySgEOjndsEeUnpQtip1COGCmi18dZx/WdOQUpTSSGc4DQ/n/0w
	 mnJS2bJKvMF81gef7oIr0PGUbFdyaqwqqbgqwgWRvEdo1mPYtO3EepMSfVhQwHbvwnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284123;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J0RvDV4jj/T2bCaSlZvD8Yo6dGTg9zqEBY5KOGkhDcg=;
	b=p0S3ISpvlbh1btKvbP3KwZR+mO47za2l6vGUDLzt8ffW5DN3XRr70zcsp9Q1H0n/ITVS
	 zYYTxi5+sl+BmFEKBSWZbRJXMPV4RwU5gp8oF/3PyHgsnqeIpnCMdItxknUhEwKVxW7oP
	 bvbV3bUgDB1h3mOKSJoIC5zx1bXymsKjfj8cV/lZT5YCgH13xMjADsT/IeK7SAg0DR1X+
	 +LrVM3rUgCDZnRTyfBYfR3yX+IINOFEcV3VzIWo2lYTYy2nsHGLewzA3QQ9VV+HeVOgPk
	 ECAxcFLChej7xs7wD3E4ZfwuhtknrwWJoAQXN3rkc/05hgesrtS/wrisEBi4d0FgAzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cdx/eidd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D222B606A687
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 21:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdx/eidd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF51C1F01565
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 21:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284123;
	bh=J0RvDV4jj/T2bCaSlZvD8Yo6dGTg9zqEBY5KOGkhDcg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cdx/eidd4uuQWiyklxCmHMxlU8IziU+BUCkIdpTe/mbHrxMI21ohSCNd4FV47yT0H
	 f0WL5n5szmE7by7Q9O8eK7TCpPRSIhSpEGhq/jp3M633z1L4iZL5kczXtBAHFWu0sj
	 UMNtFT0J8VrGwnT/98Mt3pfQUrPxpF7UVZn93KBTAWgLNnKyxHOMoy0lrs6BNWN1XU
	 O34d0qjzsglo8x9Gyyfj5v6JzKNBzN0hRlUCpc+sB/DmSxFAJZfK7MCsLWzlxRqJLJ
	 VEtUl+RGWZ9Wg9+uEA+/llON3vnuIyf9GpnUxun+bR5mRJvufMd/AaNMh8ej31CqNn
	 ddYQ77mmKZ+MA==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b22635df33so1370011fa.1
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 13:35:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFfQnuecFXjBZRYYq1GKwlAQXIhhtxvOiWpRfJ5RWHd4ciDrKav/86L2N0u2WpVMWcNui+P3q3jgA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEBSwzXUYoA8yRibwXMB5db/D3VHVkVCrefy/ZkR53vJRkTEkg9
	fpJfsZ4L179cu+NyaICrdQvcuCw4nSAbczYZJlPqnoOxX/0tWYy8ZfxTJeEuIb10OTuwLuXQ3/9
	q/BPr2AlIt/yRsBSPS1zzXI4HHDRE4eM=
X-Received: by 2002:a05:6512:3406:b0:5c0:46a:af07 with SMTP id
 2adb3069b0e04-5c53f02f080mr85453e87.24.1797284122187; Mon, 14 Dec 2026
 13:35:22 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-b4-thermal-step-wise-underflow-v1-1-c2b546bb29bc@linaro.org>
In-Reply-To: <20261214-b4-thermal-step-wise-underflow-v1-1-c2b546bb29bc@linaro.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 14 Dec 2026 22:35:08 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0jvxTB3T=njwN3waMpKE7Gzp9zqRq+sFibpTPzhbf5wEw@mail.gmail.com>
X-Gm-Features: Aa3M54rahcnJEYyDYwRlI8MfzlVHS7UKxH3JjSYbUkHXh13SIjK4nol9dSDnoxU
Message-ID: <CAJZ5v0jvxTB3T=njwN3waMpKE7Gzp9zqRq+sFibpTPzhbf5wEw@mail.gmail.com>
Subject: Re: [PATCH] thermal: gov_step_wise: avoid cur_state underflow
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Peter Griffin <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Juan Yescas <jyescas@google.com>, kernel-team@android.com, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 5:15=E2=80=AFPM Andr=C3=A9 Draszik <andre.draszik@l=
inaro.org> wrote:
>
> When a thermal zone is at or above a trip threshold with a cooling
> device still at state 0 (throttle =3D=3D true, cur_state =3D=3D 0), reduc=
ing
> the cooling level on THERMAL_TREND_DROPPING jumps the cooling device
> straight to instance->upper (maximum throttling).
>
> cur_state is an unsigned long, so evaluating cur_state - 1 in
> get_target_state() when cur_state =3D=3D 0 underflows to ULONG_MAX, which
> clamp(..., min(instance->lower + 1, instance->upper), instance->upper)
> then clamps to instance->upper instead of the lower bound.
>
> An already-initialized thermal instance can reach the
> THERMAL_TREND_DROPPING branch with cur_state =3D=3D 0 when a trip is ente=
red
> on THERMAL_TREND_STABLE (leaving instance->target inactive) and a later
> update reports THERMAL_TREND_DROPPING while the zone temperature stays
> at or above the trip's hysteresis threshold, or when a trip threshold is
> lowered while the zone is cooling.
>
> Only decrement cur_state when it is non-zero before passing it to
> clamp().
>
> Fixes: 2e82368359f6 ("thermal: gov_step_wise: Allow cooling level to be r=
educed earlier")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
> Seen on Pixel 6 with a .get_trend() callback that reports
> THERMAL_TREND_STABLE at the trip temperature: with all eight cores
> loaded for 60 s and 250 ms polling, the cooling device of the mid
> cluster spent about 11 s and 14 s of two runs at its highest state
> (400 MHz).
>
> Based on next-20261208.
> ---
>  drivers/thermal/gov_step_wise.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/thermal/gov_step_wise.c b/drivers/thermal/gov_step_w=
ise.c
> index 4fa4377f0d42..8723a2724188 100644
> --- a/drivers/thermal/gov_step_wise.c
> +++ b/drivers/thermal/gov_step_wise.c
> @@ -60,10 +60,14 @@ static unsigned long get_target_state(struct thermal_=
instance *instance,
>                  * the given thermal instance to pull the temperature fur=
ther
>                  * down.
>                  */
> -               if (trend =3D=3D THERMAL_TREND_DROPPING)
> -                       return clamp(cur_state - 1,
> +               if (trend =3D=3D THERMAL_TREND_DROPPING) {
> +                       if (cur_state)
> +                               cur_state--;
> +
> +                       return clamp(cur_state,
>                                      min(instance->lower + 1, instance->u=
pper),
>                                      instance->upper);
> +               }
>         } else if (trend =3D=3D THERMAL_TREND_DROPPING) {
>                 /*
>                  * If 'throttle' is false, no mitigation is necessary and
>
> ---

Applied as 7.5 material, thanks!
