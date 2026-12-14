Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283898;
	b=ZEVZqRKd0RKrDRKRjuado4Type/HK4zEnQPR+pO614mPOlwv3hg6S4qFbH4OrVB9ZGSy
	 xxSKGNuf/SDgGR44ZbGeNz73b7fnucarcpHgtYjKH4PXUsHsUB+zGoqK10PEPrho0uchB
	 jcrcMUnScgoOZ2moPaiceqhgVS7W4Cl83jIaHLXPtNI4/+9tb4GXwxSF+Utne97gJt7/1
	 C6QnZq516ZCOQwNEzbvM7izCJL8dVJ0pjnFIRLJ0Lyym6QKt7FSPSNe26t6qXXyytJkzK
	 1uUmfKfruhcFuv3xwLnPazA0GSblPDi/HadRq14/7xrS51ofYPOmcuppXkCTci83mNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283898;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GhBbaVdUC+B/Sgft7WaDZaO3ozvO+8QwS+IPlkIy0PY=;
	b=KE9f5wujM4pYCNB1Q1RT7j27SQKISXjKJZhzMHupH1ydvPnV8iuN7On75nYtQ+5QYkXK
	 oOyf7XCba21vU/bYhzoWPko7QO4y1mBHuxDS5+vmLoybLtEMiuryCbIKHq0/OqSCDSrUA
	 MYhW7Mv9Vv0nW7X90XqAE0EyeCk6pE0RNh6K528T8ox3xxVLAv6PH9p+knWu9WpjlLxaw
	 ObucgY+eU9te96CY9S2abnRcTY6Muu2O3CTJzPVQ7VunDXlefnSE6H5n1Y598H3wVAlO9
	 MToBJ8ciyDEzi++OlJRxVvGVTjYXRucAAd4uKn/fNFwQvQYkS6h92Z82rVEPWDepN0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fi2SdUEY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCB9606A31D
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 21:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fi2SdUEY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ECEB1F00936
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 21:31:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797283898;
	bh=GhBbaVdUC+B/Sgft7WaDZaO3ozvO+8QwS+IPlkIy0PY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Fi2SdUEY3W130dMjRga67au39QP3ajJGW8GaIzTGZNU3dGL1K6mSHqIeuGG4f27Wi
	 kAHGyJgQ0ft5VqohKxpO+1EJPEXCayUUOukq479NE+OQ5cCUEGLVUAv6hE9ONgKtWs
	 1w18X367OneltjxBmF4IAiD2hgBWOPL9kuznqepOzzUn+Dtuwmfh436dU3/BLTf+B9
	 4xO33XhGhknIGjscPrtiYditDozLwgQ4vMJgVIJINRlNxFQsQbnOQo56nmjpJfzaNH
	 rXaowY7ZyazSe+f0VlXnKMz7ohpe16KsU6EZNQzia53mAiRFR8Sc9GEazSWVvC9zFr
	 SIl0dGp/fZKjQ==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so4093664e87.1
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 13:31:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFMzpxCNE06VKBOFU5O67KMmrTzL9rO+BQeSJkbAax8axTMT3Rt96obcDeJ9FZvntm0jpvf8tMhiQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ8cz9XBqWKX88/Xjj/2S9xmC9YKs8/rgmoff3VjaZSipRdwJY
	XClmbbASQitOOu1kEuuc2yJZf4fE/fqqAp+9/BptIjiG9u1gSuaT2LMgCQ3KCt/BZwCvCnXG+2C
	thaTKf0AUu3ekh+VMbwHghxVpUbkExHc=
X-Received: by 2002:a05:6512:124d:b0:5c3:4a63:c4ac with SMTP id
 2adb3069b0e04-5c51894cfafmr1958513e87.21.1797283896654; Mon, 14 Dec 2026
 13:31:36 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214205521.2341330-1-srinivas.pandruvada@linux.intel.com>
In-Reply-To: <20261214205521.2341330-1-srinivas.pandruvada@linux.intel.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 14 Dec 2026 22:31:24 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gJcoczAkAxNu2VQgsVoHb6w4ZmfZQ1UUeh9uiDgiRkDA@mail.gmail.com>
X-Gm-Features: Aa3M54o6KSFo-1GxlqxxtDca-5AO2-3-Pz9JdOqbBLV-dmFtbpR1UGFYTDZcWf8
Message-ID: <CAJZ5v0gJcoczAkAxNu2VQgsVoHb6w4ZmfZQ1UUeh9uiDgiRkDA@mail.gmail.com>
Subject: Re: [PATCH] thermal: intel: int340x: soc_slider: Apply balanced
 params while balanced is active
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, linux-pm@vger.kernel.org, david@hey.com, 
	stable@vger.kernel.org, Karan Shukla <karan_shukla@live.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 9:55=E2=80=AFPM Srinivas Pandruvada
<srinivas.pandruvada@linux.intel.com> wrote:
>
> The slider_balance and slider_offset module params only take effect on
> the next platform profile change. To apply a new value while the
> balanced profile is already active, user space has to write "balanced"
> to the platform profile again.
>
> That write notifies every platform profile listener. Profile daemons
> such as power-profiles-daemon and tuned-ppd treat a change they did not
> make as a firmware hotkey and switch to it. When the write races with a
> switch to another profile, the daemon ends up back in balanced, and the
> user's choice is lost.
>
> When either param is updated while the balanced profile is active,
> program the new value into the slider register at once. The profile does
> not change, so no notification is sent and user space has no reason to
> rewrite it. In other profiles the update is still kept for the next
> switch to balanced, as before. Also use the slider_balance param at
> probe, so that a value given when the module is loaded is used from the
> start, and report the param value when slider_balance is read, so that
> it reads back the value written in every profile.
>
> The param callbacks have no device, so keep a pointer to the bound one
> and the profile last set on it, under slider_param_lock, and clear the
> pointer when that device goes away. As the param callbacks now change
> slider_values and the slider register without the platform profile lock,
> also take slider_param_lock in the profile get callback.
>
> Fixes: 4a64a748e45c ("thermal: intel: int340x: Add module parameter for b=
alanced Slider")
> Cc: stable@vger.kernel.org
> Reported-by: Karan Shukla <karan_shukla@live.com>
> Closes: https://github.com/intel/intel-lpmd/pull/163
> Signed-off-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
> ---
>  .../processor_thermal_soc_slider.c            | 58 ++++++++++++++++++-
>  1 file changed, 55 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/thermal/intel/int340x_thermal/processor_thermal_soc_=
slider.c b/drivers/thermal/intel/int340x_thermal/processor_thermal_soc_slid=
er.c
> index e161b95828e8..2602972d2837 100644
> --- a/drivers/thermal/intel/int340x_thermal/processor_thermal_soc_slider.=
c
> +++ b/drivers/thermal/intel/int340x_thermal/processor_thermal_soc_slider.=
c
> @@ -58,6 +58,16 @@ static DEFINE_MUTEX(slider_param_lock);
>
>  static int slider_balanced_param =3D SOC_SLIDER_VALUE_BALANCE;
>
> +/*
> + * The bound device and the profile last set on it, so that a module par=
am
> + * update can be applied at once while the balanced profile is active.
> + * Protected by slider_param_lock.
> + */
> +static struct proc_thermal_device *slider_proc_priv;
> +static enum platform_profile_option slider_profile =3D PLATFORM_PROFILE_=
BALANCED;
> +
> +static void apply_balanced_params(void);
> +
>  static int slider_def_balance_set(const char *arg, const struct kernel_p=
aram *kp)
>  {
>         u8 slider_val;
> @@ -74,6 +84,7 @@ static int slider_def_balance_set(const char *arg, cons=
t struct kernel_param *kp
>                 return -EINVAL;
>
>         slider_balanced_param =3D slider_val;
> +       apply_balanced_params();
>
>         return 0;
>  }
> @@ -81,7 +92,7 @@ static int slider_def_balance_set(const char *arg, cons=
t struct kernel_param *kp
>  static int slider_def_balance_get(char *buf, const struct kernel_param *=
kp)
>  {
>         guard(mutex)(&slider_param_lock);
> -       return sysfs_emit(buf, "%02x\n", slider_values[SOC_POWER_SLIDER_B=
ALANCE]);
> +       return sysfs_emit(buf, "%02x\n", slider_balanced_param);
>  }
>
>  static const struct kernel_param_ops slider_def_balance_ops =3D {
> @@ -109,6 +120,7 @@ static int slider_def_offset_set(const char *arg, con=
st struct kernel_param *kp)
>                 return -EINVAL;
>
>         slider_offset =3D offset;
> +       apply_balanced_params();
>
>         return 0;
>  }
> @@ -197,7 +209,27 @@ static void set_soc_power_profile(struct proc_therma=
l_device *proc_priv, int sli
>         write_soc_slider(proc_priv, val);
>  }
>
> -/* profile get/set callbacks are called with a profile lock, so no need =
for local locks */
> +/*
> + * The balanced slider value and the offset are used only in the balance=
d
> + * profile. Apply an update to them at once while it is active, instead =
of
> + * waiting for the next profile change. The profile itself does not chan=
ge,
> + * so no platform profile notification is sent. Called with
> + * slider_param_lock held.
> + */
> +static void apply_balanced_params(void)
> +{
> +       if (!slider_proc_priv || slider_profile !=3D PLATFORM_PROFILE_BAL=
ANCED)
> +               return;
> +
> +       slider_values[SOC_POWER_SLIDER_BALANCE] =3D slider_balanced_param=
;
> +       set_soc_power_profile(slider_proc_priv, slider_balanced_param);
> +}
> +
> +/*
> + * The profile get/set callbacks are called with the platform profile lo=
ck
> + * held. They also take slider_param_lock, because the module param call=
backs
> + * update slider_values and the slider register without the profile lock=
.
> + */
>
>  static int power_slider_platform_profile_set(struct device *dev,
>                                              enum platform_profile_option=
 profile)
> @@ -218,6 +250,7 @@ static int power_slider_platform_profile_set(struct d=
evice *dev,
>                 return slider;
>
>         set_soc_power_profile(proc_priv, slider);
> +       slider_profile =3D profile;
>
>         return 0;
>  }
> @@ -233,6 +266,8 @@ static int power_slider_platform_profile_get(struct d=
evice *dev,
>         if (!proc_priv)
>                 return -EOPNOTSUPP;
>
> +       guard(mutex)(&slider_param_lock);
> +
>         val =3D read_soc_slider(proc_priv);
>         slider =3D FIELD_GET(SLIDER_MASK, val);
>
> @@ -260,11 +295,28 @@ static const struct platform_profile_ops power_slid=
er_platform_profile_ops =3D {
>         .profile_set =3D power_slider_platform_profile_set,
>  };
>
> +static void power_slider_clear_device(void *data)
> +{
> +       guard(mutex)(&slider_param_lock);
> +       if (slider_proc_priv =3D=3D data)
> +               slider_proc_priv =3D NULL;
> +}
> +
>  int proc_thermal_soc_power_slider_add(struct pci_dev *pdev, struct proc_=
thermal_device *proc_priv)
>  {
>         struct device *ppdev;
> +       int ret;
> +
> +       scoped_guard(mutex, &slider_param_lock) {
> +               slider_values[SOC_POWER_SLIDER_BALANCE] =3D slider_balanc=
ed_param;
> +               set_soc_power_profile(proc_priv, slider_values[SOC_POWER_=
SLIDER_BALANCE]);
> +               slider_proc_priv =3D proc_priv;
> +               slider_profile =3D PLATFORM_PROFILE_BALANCED;
> +       }
>
> -       set_soc_power_profile(proc_priv, slider_values[SOC_POWER_SLIDER_B=
ALANCE]);
> +       ret =3D devm_add_action_or_reset(&pdev->dev, power_slider_clear_d=
evice, proc_priv);
> +       if (ret)
> +               return ret;
>
>         ppdev =3D devm_platform_profile_register(&pdev->dev, "SoC Power S=
lider", proc_priv,
>                                                &power_slider_platform_pro=
file_ops);
> --

Applied as 7.5 material, thanks!
