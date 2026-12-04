Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.81.229.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395378;
	b=xfJsFpYC6ps/LJ2t3DAlTQ9oK0q0pWVWexsDmvx1xdi5+prbFh9P0SJGxl0g8wn9/kiq
	 CWjvlqDQPznGOxhvygw5Ovjn4k/BZU3ZTyG2Pg7lyG9HPRqVESjZ5TuwWfjROKq0eHizc
	 0jEacrsuXk93rrI8by/pB7hovtoJGtlAgh0H0K3kt557uh926AD1biBDqB2BNhvNZsIox
	 0FACqi/1hPW8nC/X23Vx0LTGOi3peffjYguHsUNie5UKOWdOxVwxyhyvTK8Ny7aLVyFGH
	 bE9zHN3FvLz2wjdHGALlaBiPwRZeHYhF6Z0KUvm9ueKE1Knrf9LlXA3LzLnVnzaDNig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395378;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Type:MIME-Version:
	 Subject:From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To;
	bh=O5z2wV5Ty/xbg8KGA+rQ7mHe48VFtBheusAy5f2olkw=;
	b=ilGHIaNDwjr21ItptcgR7OUicMJr85egLEKrWhlW0lJbz4MQWWx6Q73EHrr7rP+lQGgW
	 lC83Om9tsFbAWGhsK8z74Kql+jfMLkCqJajJ4fZ+CdAA8c3d4ALbdQtE09+UA/48Uh/0m
	 WtThxGAyjh8fm8o1BLpr2kuQlAs5bnc8A2O0j+R/MumwWQCg7+1gs36D8c0DXQwzQVBln
	 IRZAzXL51nK/NdQPkXsrfNUbk1yFSWLH9WOjPWLwJ6yWdJyzZK07jD1kIbMM7dRduDn9+
	 vqE9mvsmXFlyZna6PDqrCXJImQtFhcysFicGcZxJawqklPtIOExm/CLeocXn8tsM1kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chaosmail.tech;
	spf=pass smtp.mailfrom=chaosmail.tech;
	dkim=pass header.d=chaosmail.tech header.i=@chaosmail.tech header.a=rsa-sha256 header.s=mail header.b=csiG6JLE;
	arc=none smtp.remote-ip=77.81.229.115
Received: from chaosmail.tech (chaosmail.tech [77.81.229.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412DC606A322;
	Fri,  4 Dec 2026 14:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 412DC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=chaosmail.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chaosmail.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chaosmail.tech header.i=@chaosmail.tech header.a=rsa-sha256 header.s=mail header.b=csiG6JLE
Received: by chaosmail.tech (Postfix) id 0D0761C312D;
	Fri, 04 Dec 2026 14:42:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chaosmail.tech;
	s=mail; t=1796395374;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=O5z2wV5Ty/xbg8KGA+rQ7mHe48VFtBheusAy5f2olkw=;
	b=csiG6JLEd9cJTC+fo2NqaK2aCjgbG+Lp1Tl37HFlMU+2lRoimjJPsZ9w9NS4fCJO6KtHlS
	FYrQlnOiPRbqvl4BnKcYI3mIavGB5L858vi1QuK8F33RHfqk55oEp1KwY+DhgRHkTrOfg1
	6Hi/Mhs7E/WCL30+ZVfQFhGHp9tWUo0=
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH 10/14] power/supply: add support for x86 macs in
 macsmc-power
From: Sasha Finkelstein <k@chaosmail.tech>
In-Reply-To: <20261204131619.5059-11-atharvatiwarilinuxdev@gmail.com>
Date: Fri, 4 Dec 2026 15:42:41 +0100
Cc: Ihor Odainyi <pv4k@odayny.com>,
 Antoine Sidem <sidemantoine@gmail.com>,
 Aditya Garg <aditya.garg@linux.dev>,
 Andre Eikmeyer <dev@deq.rocks>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Len Brown <lenb@kernel.org>,
 Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Sven Peter <sven@kernel.org>,
 Janne Grunau <j@jannau.net>,
 Neal Gompa <neal@gompa.dev>,
 Guenter Roeck <linux@roeck-us.net>,
 Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>,
 =?utf-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>,
 Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>,
 Griffin Kroah-Hartman <griffin@kroah.com>,
 Hans de Goede <hansg@kernel.org>,
 =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Sebastian Reichel <sre@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>,
 Jarkko Sakkinen <jarkko@kernel.org>,
 Mimi Zohar <zohar@linux.ibm.com>,
 Roberto Sassu <roberto.sassu@huawei.com>,
 Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
 Eric Snowberg <eric.snowberg@oracle.com>,
 Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>,
 linux-kernel@vger.kernel.org,
 linux-acpi@vger.kernel.org,
 asahi@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 mfd@lists.linux.dev,
 platform-driver-x86@vger.kernel.org,
 linux-pm@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <F379E15F-8BD2-4F94-AF34-06FA7670B238@chaosmail.tech>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
 <20261204131619.5059-11-atharvatiwarilinuxdev@gmail.com>
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>

On Dec 4, 2026, at 14:12, Atharva Tiwari =
<atharvatiwarilinuxdev@gmail.com> wrote:
>=20
> Make macsmc-power work on Intel Macs, as a replacement for
> acpi-sbs. It exposes a lot more sensors than acpi-sbs, such
> as voltage, current, power, temperature, charge and health
> info, and also the adapter state.
>=20
> [...]
>=20
> +#include <linux/acpi.h>

I do not see a dependency on CONFIG_ACPI. And it should not have one
anyway, AS does not need ACPI.

> +static int macsmc_battery_acpi_read(struct apple_smc *smc, smc_key =
key, int *val,
> + int scale)
> +{
> + int ret;
> + struct apple_smc_key_info info;
> +
> + ret =3D apple_smc_get_key_info(smc, key, &info);
> + if (ret)
> + return ret;
> +
> + switch (info.type_code) {
> + /* 32-bit IEEE 754 float */
> + case __SMC_KEY('f', 'l', 't', ' '): {
> + int flt_ =3D 0;
> +
> + ret =3D macsmc_battery_acpi_read_f32_scaled(smc, key, &flt_, scale);
> + if (ret)
> + return ret;
> +
> + *val =3D flt_;
> + break;
> + }
> +
> + /* 3.13 fixed point decimal */

Is Apple actually using every single one of those formats?


> case POWER_SUPPLY_PROP_VOLTAGE_NOW:
> ret =3D apple_smc_read_u16(power->smc, SMC_KEY(B0AV), &vu16);
> - val->intval =3D vu16 * 1000;
> + if (power->smc->is_acpi)
> + val->intval =3D swab16(vu16) * 1000;
> + else
> + val->intval =3D vu16 * 1000;
> break;

This pattern happens way too often to leave open-coded.


> case POWER_SUPPLY_PROP_POWER_NOW:
> - ret =3D apple_smc_read_s32(power->smc, SMC_KEY(B0AP), &vs32);
> - val->intval =3D vs32 * 1000;
> + if (power->smc->is_acpi) {
> + if (power->has_b0ap) {
> + ret =3D macsmc_battery_acpi_read(power->smc, SMC_KEY(B0AP),
> + &val->intval, 1000000);
> + if (ret < 0)
> + return ret;
> +
> + val->intval =3D -val->intval;
> + } else {
> + ret =3D apple_smc_read_u16(power->smc, SMC_KEY(B0AV), &vu16);
> + if (ret < 0)
> + return ret;
> +
> + ret =3D apple_smc_read_s16(power->smc, SMC_KEY(B0AC), &vs16);
> + if (ret < 0)
> + return ret;
> +
> + val->intval =3D (s16)swab16(vs16) * swab16(vu16);
> + }
> + } else {
> + ret =3D apple_smc_read_s32(power->smc, SMC_KEY(B0AP), &vs32);
> + val->intval =3D vs32 * 1000;
> + }
> break;

Please put this somewhere else and not inline

> switch (psp) {
> case POWER_SUPPLY_PROP_ONLINE:
> - ret =3D apple_smc_read_u32(power->smc, SMC_KEY(CHIS), &vu32);
> - val->intval =3D !!vu32;
> + if (power->smc->is_acpi) {
> + if (power->has_battery) {
> + acpi_status status;
> + unsigned long long adapter_status;
> +
> + status =3D acpi_evaluate_integer(power->adapter->handle,
> + "_PSR", NULL, &adapter_status);
> + if (ACPI_FAILURE(status))
> + return -EIO;
> +
> + val->intval =3D !!adapter_status;
> + } else
> + val->intval =3D 1;
> + } else {
> + ret =3D apple_smc_read_u32(power->smc, SMC_KEY(CHIS), &vu32);
> + val->intval =3D !!vu32;
> + }
> + break;

Same

> + if (smc->is_acpi) {
> + props[nprops++] =3D POWER_SUPPLY_PROP_STATUS;
> + props[nprops++] =3D POWER_SUPPLY_PROP_PRESENT;
> + props[nprops++] =3D POWER_SUPPLY_PROP_VOLTAGE_NOW;
> + props[nprops++] =3D POWER_SUPPLY_PROP_CURRENT_NOW;
> + props[nprops++] =3D POWER_SUPPLY_PROP_POWER_NOW;
> + props[nprops++] =3D POWER_SUPPLY_PROP_CAPACITY;
> + props[nprops++] =3D POWER_SUPPLY_PROP_CAPACITY_LEVEL;
> + props[nprops++] =3D POWER_SUPPLY_PROP_TEMP;
> + props[nprops++] =3D POWER_SUPPLY_PROP_CYCLE_COUNT;
> + props[nprops++] =3D POWER_SUPPLY_PROP_HEALTH;
> + props[nprops++] =3D POWER_SUPPLY_PROP_SCOPE;
>=20
> [...]
>=20
> + props[nprops++] =3D POWER_SUPPLY_PROP_STATUS;
> + props[nprops++] =3D POWER_SUPPLY_PROP_PRESENT;
> + props[nprops++] =3D POWER_SUPPLY_PROP_VOLTAGE_NOW;
> + props[nprops++] =3D POWER_SUPPLY_PROP_CURRENT_NOW;
> + props[nprops++] =3D POWER_SUPPLY_PROP_POWER_NOW;
> + props[nprops++] =3D POWER_SUPPLY_PROP_CAPACITY;
> + props[nprops++] =3D POWER_SUPPLY_PROP_CAPACITY_LEVEL;
> + props[nprops++] =3D POWER_SUPPLY_PROP_TEMP;
> + props[nprops++] =3D POWER_SUPPLY_PROP_CYCLE_COUNT;
> + props[nprops++] =3D POWER_SUPPLY_PROP_HEALTH;
> + props[nprops++] =3D POWER_SUPPLY_PROP_SCOPE;

They are the same picture


