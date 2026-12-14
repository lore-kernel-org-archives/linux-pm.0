Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283481;
	b=fukpxsjMM+9LyPXpXzRhMjJbOi3nWwyc/4g6WONoE31JYNelrIqH3pcHdprWxcE98yeT
	 81EawPRcUpgTj8//r97K/iWyETqyuYqXF+mKj1BOFVf40DpHDGwuHsSc624AAu4CMyrTt
	 VnYmJ+ibrlnJ9z9thO8xmRk+37F5frO/VY9l8+KWZ0OX3kd4MYOJmBpOwXQIDZFlLgVwC
	 9DqIiyfoKZa9i+SzeY6NTokgJq5zgOzEvOc6KWFhzpi8kg/NmH2COah12okWtUVx939xZ
	 gEEnpLpxWTGIHomYzhf8I3YLgMy3MXQH8eNRMeIPUpJF2Wpc6UmhEDko+pnSTbwNYQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283481;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rL66JLqEa0aWZMBrioqMw9SWSezCkETOb0CnDo+HCm0=;
	b=Ai9jX00/ygrlq1ZzPE9kPGGbIkcNQ5B2F4TtnYCB8pdVPTBa788DVkt78S7Is8zJL+p5
	 u3kKyuUc2NLcnBD+u5EJNE5/7CixXh5rDAO6ExHtjStlTzBBb6E3x/RoaoemMDuJwgMX+
	 MC+4v9pFOZodJagQWv+PQkdBb37WZfLGY7UJ7m3k0HQuxjPx3JF/wfgthku0ZmZaqovxy
	 ytQIK0/yTKAVEj55XPrU3CoiuJ5zSj3Uxtk/l1sAFVwaT0qw8FzkbyKGq1QKxHJWYua/T
	 BiOPQzP/PSsu0AqgixhrGeYoNZ07lSNVuaC9J3hnEQPFSIC/pu6i3mNf0vUxBkmK3gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=owE4g57E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0358E606A321
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 21:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=owE4g57E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95F321F01564
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 21:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797283480;
	bh=rL66JLqEa0aWZMBrioqMw9SWSezCkETOb0CnDo+HCm0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=owE4g57E66PqNQaS0woJaJMZx7HswLb8mh1UtOvSf9v02TBdLU90gZzk9RTEFK1ra
	 e7+Yttwn3rV7cTV2pEu6LUsjek4c3Rm1ktbavjuXbALKI2sX2wfoEHdYJXMDwNgU5Y
	 UIwMTisX8GrDGE8zPkwXjqoFQUBgc0XujZcQ38/1pqC6neOlOKX3VL4RgsBa91h/ic
	 +cwnQvCkA9crziAn2KyKu4nUjMzTxNgpUfOqKuBVi44i5zbeF/v2LAmNxeyMS23+UU
	 UEjn07QWJ7fB1UR4kINQKT2pCdYdH7l2FZmGWg3ZwZ7DQq0b2DRxWFlraKwQUX9wZM
	 2gKzz7ytdleNQ==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so3180691e87.1
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 13:24:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFd7UMVy+/eLuR0CHNVv77NNwKtM51/bMAlzAHXQzQFyvArWT+4WIAzmDRJQ10NpUsLWf1IvfeFrQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0rUTriEUyJMl/WK+H1gncmNwPP3mkQp/2fBaAYtvMt/kZJ4yQ
	EbUznAXU2P9a9mUCFZgO1oy4Q9kjJUqZyxZT/DNpszaJQKq+bwwd5p4mvJRe0SXErC63V5QZxl6
	R3luRc1ycBldKUCNhJtfpFJDmo681EQg=
X-Received: by 2002:a05:6512:1541:10b0:5bf:a6e9:4cc with SMTP id
 2adb3069b0e04-5c53e8f4052mr67587e87.1.1797283479070; Mon, 14 Dec 2026
 13:24:39 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211182902.1267547-1-srinivas.pandruvada@linux.intel.com>
In-Reply-To: <20261211182902.1267547-1-srinivas.pandruvada@linux.intel.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 14 Dec 2026 22:24:26 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gehct3RcnW796FXBLpESzhZH2DOgBri1S3sLviiPV9Gg@mail.gmail.com>
X-Gm-Features: Aa3M54q0VXnulObSopApJrM19WkkJSCF6FAlav81CXpuUkaYu8I94tQvdUP2N-0
Message-ID: <CAJZ5v0gehct3RcnW796FXBLpESzhZH2DOgBri1S3sLviiPV9Gg@mail.gmail.com>
Subject: Re: [PATCH] thermal: intel: int340x: Add 'quiet' to hidden choices of
 SoC power slider
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, lukasz.luba@arm.com, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 7:29=E2=80=AFPM Srinivas Pandruvada
<srinivas.pandruvada@linux.intel.com> wrote:
>
> On Panther Lake systems, the SoC Power Slider registers a platform
> profile handler alongside the vendor platform profile driver. The two
> handlers share no low-power choice, so the legacy
> /sys/firmware/acpi/platform_profile interface, which only exposes the
> intersection of all handlers' choices, offers only "balanced
> performance".
>
> For example, on ASUS GU606AW (also reported on GU606AX):
>
>   SoC Power Slider: low-power balanced performance
>   asus-wmi:         quiet balanced performance
>
> and on Dell XPS 14 (2026, Core Ultra X7 358H):
>
>   SoC Power Slider: low-power balanced performance
>   dell-pc:          cool quiet balanced performance
>
> As a result, the Quiet mode can't be selected through asusctl or the Fn
> key on ASUS systems. power-profiles-daemon can't select a low-power
> firmware mode in power-saver either.
>
> Follow the same approach as commit 44e94fece517 ("platform/x86/amd: pmf:
> Add 'quiet' to hidden choices") and add 'quiet' as a hidden choice that
> maps to the same slider value as 'low-power'. With this, the legacy
> choices become "quiet balanced performance" on both systems.
>
> Unlike amd-pmf, this driver derives the current profile from the
> hardware slider value. So remember the last requested profile, so that
> 'quiet' is reported back. Otherwise the legacy interface would show
> "custom".
>
> Fixes: 0d50f4d6ec5a ("thermal: intel: int340x: Add support for power slid=
er")
> Closes: https://github.com/OpenGamingCollective/asusctl/issues/387
> Signed-off-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
> ---
>  .../processor_thermal_soc_slider.c            | 19 +++++++++++++++++++
>  1 file changed, 19 insertions(+)
>
> diff --git a/drivers/thermal/intel/int340x_thermal/processor_thermal_soc_=
slider.c b/drivers/thermal/intel/int340x_thermal/processor_thermal_soc_slid=
er.c
> index 91f291627132..daa26ff4723c 100644
> --- a/drivers/thermal/intel/int340x_thermal/processor_thermal_soc_slider.=
c
> +++ b/drivers/thermal/intel/int340x_thermal/processor_thermal_soc_slider.=
c
> @@ -132,11 +132,18 @@ static const struct kernel_param_ops slider_offset_=
ops =3D {
>  module_param_cb(slider_offset, &slider_offset_ops, NULL, 0644);
>  MODULE_PARM_DESC(slider_offset, "Set slider offset");
>
> +/*
> + * Last profile requested via platform profile. Used to report back "qui=
et"
> + * hidden choice, which maps to the same slider value as "low-power".
> + */
> +static enum platform_profile_option slider_cur_profile =3D PLATFORM_PROF=
ILE_BALANCED;
> +
>  /* Convert from platform power profile option to SoC slider value */
>  static int convert_profile_to_power_slider(enum platform_profile_option =
profile)
>  {
>         switch (profile) {
>         case PLATFORM_PROFILE_LOW_POWER:
> +       case PLATFORM_PROFILE_QUIET:
>                 return slider_values[SOC_POWER_SLIDER_POWERSAVE];
>         case PLATFORM_PROFILE_BALANCED:
>                 return slider_values[SOC_POWER_SLIDER_BALANCE];
> @@ -216,6 +223,7 @@ static int power_slider_platform_profile_set(struct d=
evice *dev,
>                 return slider;
>
>         set_soc_power_profile(proc_priv, slider);
> +       slider_cur_profile =3D profile;
>
>         return 0;
>  }
> @@ -238,6 +246,9 @@ static int power_slider_platform_profile_get(struct d=
evice *dev,
>         if (ret < 0)
>                 return ret;
>
> +       if (ret =3D=3D PLATFORM_PROFILE_LOW_POWER && slider_cur_profile =
=3D=3D PLATFORM_PROFILE_QUIET)
> +               ret =3D PLATFORM_PROFILE_QUIET;
> +
>         *profile =3D ret;
>
>         return 0;
> @@ -252,8 +263,16 @@ static int power_slider_platform_profile_probe(void =
*drvdata, unsigned long *cho
>         return 0;
>  }
>
> +static int power_slider_platform_profile_hidden_choices(void *drvdata, u=
nsigned long *choices)
> +{
> +       set_bit(PLATFORM_PROFILE_QUIET, choices);
> +
> +       return 0;
> +}
> +
>  static const struct platform_profile_ops power_slider_platform_profile_o=
ps =3D {
>         .probe =3D power_slider_platform_profile_probe,
> +       .hidden_choices =3D power_slider_platform_profile_hidden_choices,
>         .profile_get =3D power_slider_platform_profile_get,
>         .profile_set =3D power_slider_platform_profile_set,
>  };
> --

Add 7.5 material, thanks!
