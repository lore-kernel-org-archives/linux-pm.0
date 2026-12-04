Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386798;
	b=sc/g1WJ3fCLae4A9c9PotDu6TVwFNsO3BO3mQtRc0SEJ4zpZCkqrXRcLIOLASG7EpbTV
	 0MCSy6VDuKbiS+9RRPce2EbIGfWI8suf1fDGXDpKDgd0Q+iC9pQNp+iU8EIqge+eRoAU/
	 HfMRvi4dRdPdyZp2q3mZGIWArBWHhVez8mR9oK00R+JGqqdgNA2CoQzMiCYkZwHuKuCLw
	 CCf8ExYmkgC9/bHgkGYEYk1WGb5q1DM+aR39FSFPjLqS2iYnqhf7dZ/wJVSmCOOTqWkGi
	 0OMOSNvMxeWhi4WA3EkI70QrIpsxfIFFQxk0TSoImjhjbp9Jz/hvzPIez9JIxQVGcMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386798;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RwniX2FrjXmxO97mxdLpcHCp9grpysG7WRJCL2E1iIo=;
	b=Zbd2PQvG2Y4tn3H0Dn5hMbfEKdZur5P2mwr0Lq5qH/rI+QeDF2ksthAsukUoRQYkDeI6
	 Mp1eH1wroaXb0FXXOpDGZm5cjG/5/rGalBYUKn0Vs9OGBpAKSSgTfc+zkKdO2BnUcKu1H
	 X47uKJhQigMWl0p944c8FSvuRo8UgzRP+o+YeocoG9rhIYrOpZMgTwHpRSHG4yhlAz41/
	 aABGfl4sP9XFd9hsUUanXoalBLPfuCN3T0I8KoQtEQcE9Cf9DxLqjuJODSb/OynWddNGN
	 16gTj9nz+1Isr+22qOiCzgZySGFkkjTFO5CWIkete/NXRXt3+Ups3TJyBVoSERaQJgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixc5pVry;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683A1606A322;
	Fri,  4 Dec 2026 12:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixc5pVry
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14A601F0092C;
	Fri,  4 Dec 2026 12:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796386798;
	bh=RwniX2FrjXmxO97mxdLpcHCp9grpysG7WRJCL2E1iIo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ixc5pVry0xrf5LorCFprHf/oOruFngMHZtoSJhVKV5UdO5mRKGAG+5no/wunL5Pgk
	 aBb7uOVsuxTS8VAAyaVCUQpIeeFFjekThZUmZxUlF5qUT02lLbkUpkV6LpOamkx6Z5
	 8nZOuVVvA/R7AaVIRIvzHC7LGL6KQ6TaGIZEud90hyyIVybQpEHG4kTV8pie49lkkm
	 J3qOCW6fTDYEnUCrxNYd/11pmL8+9AQH8C7SWVs+lZ1am5GSbUBKb4ZRtRtgvqwROT
	 GCjnNps8PZ2dXsN0BysLB4Yq5twqk7+sJDHDA+YKlvwbF3/u0jT3sLqzINvL5ESkjf
	 CzRNlX4wOzm+Q==
Date: Fri, 4 Dec 2026 13:19:53 +0100
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Anggara Putra <anggaraputra87.ap@gmail.com>
Cc: linux-pm@vger.kernel.org, rafael@kernel.org, viresh.kumar@linaro.org, 
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH] cpufreq: Allow a terminator after a full-length driver
 name
Message-ID: <axKvq9eRSB865SmT@devuan>
References: <CALo22m0A=hEDO3uopK3-gn9LOpJweOPVvPLOFqv=h0G5PkMQPw@mail.gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="5qxke7jtpgy7b2o3"
Content-Disposition: inline
In-Reply-To: <CALo22m0A=hEDO3uopK3-gn9LOpJweOPVvPLOFqv=h0G5PkMQPw@mail.gmail.com>


--5qxke7jtpgy7b2o3
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Anggara Putra <anggaraputra87.ap@gmail.com>
Cc: linux-pm@vger.kernel.org, rafael@kernel.org, viresh.kumar@linaro.org, 
	linux-hardening@vger.kernel.org
Subject: Re: [PATCH] cpufreq: Allow a terminator after a full-length driver
 name
Message-ID: <axKvq9eRSB865SmT@devuan>
References: <CALo22m0A=hEDO3uopK3-gn9LOpJweOPVvPLOFqv=h0G5PkMQPw@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CALo22m0A=hEDO3uopK3-gn9LOpJweOPVvPLOFqv=h0G5PkMQPw@mail.gmail.com>

Hi Anggara,

> Date: 2026-12-04 10:38:08+0700
> From: Anggara Putra <anggaraputra87.ap@gmail.com>
>
> "kirkwood-cpufreq" fills all 16 bytes of the driver name. The
> scaling_driver attribute formats it with %s, and its 17-byte
> output limit leaves room for only 16 characters and the NUL.
>=20
> Reserve a byte for the driver's name terminator and use sysfs_emit()
> to fit the complete name and newline. Governor names keep their
> existing size.
>=20
> OpenAI Codex assisted with the patch, commit message, and local tests
> using the public KSPP compiler diagnostics.
>=20
> Fixes: 2a4bd9f0db24 ("cpufreq: kirkwood: Add a cpufreq driver for
> Marvell Kirkwood SoCs")
> Link: https://github.com/KSPP/linux/issues/374
> Signed-off-by: Anggara Putra <anggaraputra87.ap@gmail.com>
> ---
> The Kirkwood driver and CPUfreq core built for ARM. In the rebuilt
> driver object, the 17-byte name field contains "kirkwood-cpufreq"
> followed by its terminating NUL.
> The scaling_driver attribute was not read on Kirkwood hardware.
>=20
>  drivers/cpufreq/cpufreq.c | 2 +-
>  include/linux/cpufreq.h   | 4 +---
>  2 files changed, 2 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 4332cb1..a6885e1 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -841,7 +841,7 @@
>   */
>  static ssize_t show_scaling_driver(struct cpufreq_policy *policy, char *=
buf)
>  {
> -       return scnprintf(buf, CPUFREQ_NAME_PLEN, "%s\n", cpufreq_driver->=
name);
> +       return sysfs_emit(buf, "%s\n", cpufreq_driver->name);

How does this know the buffer size?  Won't this overflow the buffer
given a too-long string?


Have a lovely day!
Alex

>  }
>=20
>  /*
> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
> index be1eaa4..0f6c0f5 100644
> --- a/include/linux/cpufreq.h
> +++ b/include/linux/cpufreq.h
> @@ -31,8 +31,6 @@
>  #define CPUFREQ_DEFAULT_TRANSITION_LATENCY_NS  NSEC_PER_MSEC
>=20
>  #define CPUFREQ_NAME_LEN               16
> -/* Print length for names. Extra 1 space for accommodating '\n' in print=
s */
> -#define CPUFREQ_NAME_PLEN              (CPUFREQ_NAME_LEN + 1)
>=20
>  struct cpufreq_governor;
>=20
> @@ -353,7 +351,7 @@ __ATTR(_name, 0644, show_##_name, store_##_name)
>=20
>=20
>  struct cpufreq_driver {
> -       char            name[CPUFREQ_NAME_LEN];
> +       char            name[CPUFREQ_NAME_LEN + 1];
>         u16             flags;
>         void            *driver_data;
>=20

--=20
<https://www.alejandro-colomar.es>

--5qxke7jtpgy7b2o3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsSr+AACgkQ64mZXMKQ
wqlxhg//XttifXzNqrQ3DP5wHb8A2SmN764lLhNNNOINX+6HUkqkBkncmnDZ/VUo
fXC4IAD+IxSTiL9E9asgm+kAvO6MNX78FeoSQKh9YMw9f3eqzEHqo9tcAgiXvxyV
uL1r4VTfuQcmxP2XuUVV9Hhj5+5yNTAQAjPGu06iZhHLO+oJSSkHcjNxsLUOkSFo
4jypfMkxaDBvsP5CQR0TI0beJjdhOP1MDtqcSnRRmefvzZLgHVfNGsnZb5WYpIJJ
djLmFAARjFaYPJGirOcgrxYcrKXSV/s2LrfSR3Z4AOWCdHLDk6F3EY8FNZvvokks
/7emT0Hr/M18WqZk9HBdw+TCvOIBLwqmRqMNOK0ruHgQIuPnl4JCwwEwd8GAkbPV
DsJGI2kYt+Bx0BgvNoTMqMFIXlKpHnhbwCHgbDJLvwg2fspxrW4AGlPw5p8DD+pE
q/uk3U7TSPtWOvKKziDS4Y5ae8V8Y0bHIV1ia5PxsfkwVlqyl0PFQFfz4qlewa8H
WJ9hn1clAYPOLmBqShyEQQL8WIMXJhK4eL4/lm7qxW6Vlco98ySMRgmvXMbRJ6d/
Hkxc5K4DQuaGjRZq22WFPBODKGjsnU3vV8evXiiZXOhX/sLqJldyGdqSn9Aj4B/7
jGnaL1aBo9TKP0kj0y1h9uaX5GvthJshglc0ifN+ydliWzeNJsM=
=nAnO
-----END PGP SIGNATURE-----

--5qxke7jtpgy7b2o3--
