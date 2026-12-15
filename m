Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367257;
	b=w58JQhkyjTSautodjSmsVEnFJwPDGTmzJObfhnutBtPjeK4q1efrDSOQ7ii6B7oj9AG1
	 IBJneOr8wviDkSHdja1skQG5ewtoUeXjWEHNxKbXKA97A1bfSX1t1rSBRxoIWR8xO9x2R
	 JYl3J7uXYoQSq/7kKOsMXQNyxRjNKV0MKWzeAVqCYnuVWZenqZL4BFXO1HeHlIhyidlfm
	 27DkRr8zKy5M5eUpsztQayp8hUd1UeQNri16gRq/JxDU6HaFJ+9MAipxVuiKRAWQV0H/R
	 GBRMAhoSh5W/yJaaNjvdL8MNGG60yEMVnU5cv38bYtvzTki0ETj63NL26GvSQ6J45Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367257;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=jLEipj5LLcPBKwkGhZQGxBr2vpSrXM+RhM2Mjqv2f6A=;
	b=CYBvt9v9l9Ir8KL8zxI2IC94k8kUEdCRxkGkg87UhmmVIqajaJUKnjpVUMwaMDbURipG
	 Lr/QjLtI6+ueJ7T6IMzoFMQldZz17utezi+BXlcTO2uk5EtLZKhQmdrhrtwfCN9yjAOi8
	 evKUYZV6/JBB/mdaFEq33smTh9AvV0V3FkTtqPUWcgKeZPX30pgMBn/4gkl1mS+hYEXZP
	 PA7MkBo6HoPLFzTX7WC39BfroxbVutI4Ujm6KK8zlNqne86tG3Qh0z0e3X+BUS15TE/lG
	 9lIsg7R4IUAF2/yV+YZQxiUq+EVhBgAv8MD/NHV5cIiEKUEXqeaMEjQ9Be+/U5EC7IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOsKixhQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE369606A31D
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 20:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOsKixhQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB47D1F01564
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 20:40:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367257;
	bh=jLEipj5LLcPBKwkGhZQGxBr2vpSrXM+RhM2Mjqv2f6A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cOsKixhQo8Zp3ex0BnXvfpeIDceIdgVtw06VCHHLypbB+SFSLlEF35E30kfNpc1QV
	 Bo3YG2pcnjxnd0uWmR3bEocP/KzOwWFUj+74QhhVMCAqZwEZTEuhq1UewcPTFK4fo8
	 IXAxwAVtl8tvH1dEFAtZbN0yuB+ZzTUJu2OiS62xkJ7H9uflj8YtCR9/AmSmMkGydi
	 hn7WvZx/rS6CNty3llS4e0ngGnm0hcCDoKYk2Ja0MKgPjO/cx+z2Lc/LtQ84lWsJt8
	 z7heGqSsrAxdHSdtXuQu3puKvSU2TIEHzvtm/BSMzmD79A2vXLXVCLCAf7eNjRYVFT
	 V47FV+uYzf7jQ==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c51c54a17eso1130906e87.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 12:40:57 -0800 (PST)
X-Gm-Message-State: AB4q+uEyckALXr9KKEYUqhF2osjP0Xjl0SKIBtRqoHwYFXka9O3rhGhG
	adhaM7Qm3EiROmPACju9dW3F1aq+OedEqe7Dk1TkmEXdi765KEoKpNcSNjtPUc5foe+Tnx+ZLz0
	2bCdz4ny3+a2DgEguGY/kIv9ijidG0UU=
X-Received: by 2002:a05:6512:3d12:b0:5c3:a6fa:4f27 with SMTP id
 2adb3069b0e04-5c54bca410emr160092e87.8.1797367256187; Tue, 15 Dec 2026
 12:40:56 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <5127992.GXAFRqVoOG@rafael.j.wysocki> <3457133.44csPzL39Z@rafael.j.wysocki>
In-Reply-To: <3457133.44csPzL39Z@rafael.j.wysocki>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Tue, 15 Dec 2026 21:40:44 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gO+_4rxs7e2HbOTpkzdmkTpTD2sn+fauVy1fV-CdL0pg@mail.gmail.com>
X-Gm-Features: Aa3M54rlE_BX_S6EQhf7dVA3EsxEveyeKqHtzeyaQGl8Q2rEVdYbpwC_O9wIkwc
Message-ID: <CAJZ5v0gO+_4rxs7e2HbOTpkzdmkTpTD2sn+fauVy1fV-CdL0pg@mail.gmail.com>
Subject: Re: [PATCH v1 03/14] ACPI: PM: Make acpi_power_transition() check power_resources
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Elijah Mock <elijah@elijahmock.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 8:44=E2=80=AFPM Rafael J. Wysocki <rafael@kernel.or=
g> wrote:
>
> From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
>
> Since the majority of acpi_power_transition() callers check
> power.flags.power_resources before calling it, add that check to
> acpi_power_transition() itself and remove it from those callers.
>
> No intentional functional impact.
>
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

Sashiko wants me to modify this specific patch:

https://sashiko.dev/#/patchset/5127992.GXAFRqVoOG%40rafael.j.wysocki

and I'll do it later.

The series is targeting 7.6 anyway.

> ---
>  drivers/acpi/device_pm.c | 28 ++++++++++++----------------
>  drivers/acpi/power.c     |  3 ++-
>  2 files changed, 14 insertions(+), 17 deletions(-)
>
> diff --git a/drivers/acpi/device_pm.c b/drivers/acpi/device_pm.c
> index d975700936e8..b931716a7e99 100644
> --- a/drivers/acpi/device_pm.c
> +++ b/drivers/acpi/device_pm.c
> @@ -227,16 +227,13 @@ int acpi_device_set_power(struct acpi_device *devic=
e, int state)
>                                 goto end;
>                 }
>
> -               if (device->power.flags.power_resources)
> -                       result =3D acpi_power_transition(device, target_s=
tate);
> +               result =3D acpi_power_transition(device, target_state);
>         } else {
>                 int cur_state =3D device->power.state;
>
> -               if (device->power.flags.power_resources) {
> -                       result =3D acpi_power_transition(device, ACPI_STA=
TE_D0);
> -                       if (result)
> -                               goto end;
> -               }
> +               result =3D acpi_power_transition(device, ACPI_STATE_D0);
> +               if (result)
> +                       goto end;
>
>                 if (cur_state =3D=3D ACPI_STATE_D0) {
>                         int psc;
> @@ -466,15 +463,14 @@ int acpi_device_update_power(struct acpi_device *de=
vice, int *state_p)
>                 if (result)
>                         return result;
>         } else {
> -               if (device->power.flags.power_resources) {
> -                       /*
> -                        * We don't need to really switch the state, bu w=
e need
> -                        * to update the power resources' reference count=
ers.
> -                        */
> -                       result =3D acpi_power_transition(device, state);
> -                       if (result)
> -                               return result;
> -               }
> +               /*
> +                * We don't need to really switch the state, but we need =
to
> +                * update the power resources' reference counters.
> +                */
> +               result =3D acpi_power_transition(device, state);
> +               if (result)
> +                       return result;
> +
>                 device->power.state =3D state;
>         }
>         if (state_p)
> diff --git a/drivers/acpi/power.c b/drivers/acpi/power.c
> index c77342a584f0..c70e415dafed 100644
> --- a/drivers/acpi/power.c
> +++ b/drivers/acpi/power.c
> @@ -854,7 +854,8 @@ int acpi_power_transition(struct acpi_device *device,=
 int state)
>         if (!device || (state < ACPI_STATE_D0) || (state > ACPI_STATE_D3_=
COLD))
>                 return -EINVAL;
>
> -       if (device->power.state =3D=3D state || !device->flags.power_mana=
geable)
> +       if (device->power.state =3D=3D state || !device->flags.power_mana=
geable ||
> +           !device->power.flags.power_resources)
>                 return 0;
>
>         if ((device->power.state < ACPI_STATE_D0)
> --
> 2.51.3
>
>
>
>
>
