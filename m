Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700339;
	b=pUYG69gTgmH9hNC/KG+7Wuj6DCq5uuDsjER52LXDSZANaYA38jF/XMPwqaoRZPwkx1ED
	 xyQAbkhNtHUhjCeIxCsLuEYW9BDGALsQWbqO8kwhsAMW6oXgTJgIK/p/rfzK0HEKihCRp
	 HFs60pOeqvXboNOx13b/VKfnfm2S7u8Hi7vP3RB8yW9m198HipMugul5imuUqpIFOecJw
	 NqdzeZJs8veXkMoyZpiux7HBBF+RMY/v+Oy4FUkWNB1H4AZoY2Lp+ViA3TxondoLiIiJi
	 z31vng9P6gN6IVuz8nhpb98COJVY+FK5251JqgutoQC3UHQC/3DJisls3sTJWILQwXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700339;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pZ3Pt9IJHoPJOZH7w1tXnb0aG9gBivrbvJtXRgithdk=;
	b=WQ33FuKRJjvasEQCmPeVp0IWPJptahzz5mcd2XgRA6+vnYNir2IRaerKFwWUt706YrkG
	 xcFtbLkN0vKZTqkskdd5wjqUvtop/dXjigORUTkJfBDLJU2g4rKMPFlFIHX1/kgUcKwqV
	 sxbLWqtO0e94LeV0MgPgmcLZFAqITzheRhKitNMbjVQ8qKIMe8MfNBIGNbzefuu6+fcNx
	 9s6l9gDas9n+3TVIMlXPkWSuDyiTlTBnNWaEZScv68GJCT2jyx2YYLAhICLjRbp8YSvIh
	 N9ZnlZqqWLlihuzlcmWr7mVdsYNjo8tmE6KtfiFvR5af4Fhprbz86KWSXIky1UJLFXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=imHYdAon;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34285606A32F
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 17:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=imHYdAon
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C89831F000D9
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 17:12:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797700338;
	bh=pZ3Pt9IJHoPJOZH7w1tXnb0aG9gBivrbvJtXRgithdk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=imHYdAon5mXEiBP8RJSvi01lz1IRLLFZf8AF63Z7bBTbfQiClHrD+RTmx1HbsOnlv
	 e7aXPgII6EvgnGOCRoFC+De3Ges+kYBks74OXwqjekbke+26G9S6iujXsS/LaMpdW1
	 C0OrwRAdMhmaSBFhBbsbIIMlQkjqcRSb5sTKTq7s6M6eHxzodOidkwRdaZhReaYEVf
	 KVL5YcQ3SK5wIn+m7lRgX6VyC8JHw4FugZAtXtfuvHt9hmFB0loAof5jxdFjoB9ZHJ
	 a2si7xqMDPEhFJMAjyr6q9iUmmUHZ7yta+xpHymB9ctsdnu2mvQae6O5sGzXAY18k5
	 F2Ry/j8jrV1Jw==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3bd7eed7e58so10795371fa.1
        for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 09:12:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEe0ISWOydNj+snR1dRqdQNuxGXgZpRDmWeUscm4I1delY1neSSuUg4bdKZqe+xjVpiXun8JyoOGg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHWgwdxFGpyb+THnFkuho4V9HuF1z5XrU9uM7HAk0PavouG1pa5
	RdFNvXj3FkctNDi8mUKG2vhMG3pyzGvs/QZf8zP1ct6R215MfG4ge4ZtMiHhISzjr+XLZ/sfFZ2
	rE2K+I9FgT4tNcixylovVu8Lez2lxfaM=
X-Received: by 2002:a2e:9a16:0:b0:3b0:2bbb:e7ee with SMTP id
 38308e7fff4ca-3be72d00153mr5109681fa.6.1797700337543; Sat, 19 Dec 2026
 09:12:17 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218062003.2728167-1-li.richking@gmail.com> <20261218062003.2728167-3-li.richking@gmail.com>
In-Reply-To: <20261218062003.2728167-3-li.richking@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 19 Dec 2026 18:12:05 +0100
X-Gmail-Original-Message-ID: <CAD++jL=2ETp3Gmw25BHFGVqPJ-GZLCtFZhYN1L86Zic46k9A0g@mail.gmail.com>
X-Gm-Features: Aa3M54qm13U88NphXJXqNdEymtRsXJJZQgy9jmNuFFr-tG9rl0X8xPaOmv_C7ME
Message-ID: <CAD++jL=2ETp3Gmw25BHFGVqPJ-GZLCtFZhYN1L86Zic46k9A0g@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] power: supply: core: Interpolate the last interval
 in power_supply_vbat2ri()
To: Li Ruijian <li.richking@gmail.com>
Cc: Sebastian Reichel <sre@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Cameron <jic23@kernel.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, linux-pm@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 7:20=E2=80=AFAM Li Ruijian <li.richking@gmail.com> =
wrote:

> Commit 093d27bb6f2d ("power: supply: core: Fix boundary conditions in
> interpolation") fixed the descending lookup loop in
> power_supply_temp2resist_simple() and power_supply_ocv2cap_simple(),
> which stopped at table_len - 1 and clamped the entire final interval to
> the last row.
>
> power_supply_vbat2ri() still has the same loop bound. Any voltage in
> (vbat2ri[table_len - 1].vbat_uv, vbat2ri[table_len - 2].vbat_uv],
> including the upper endpoint of the last segment, terminates at
> i =3D table_len - 1, sets high =3D low =3D table_len - 1 and returns the =
last
> row without interpolating. On the Samsung EB585157LU charging table,
> 3.65 V returns 565000 uOhm instead of 534500 uOhm between 3.7 V
> (504000 uOhm) and 3.6 V (565000 uOhm).
>
> Search through table_len, clamp at both ends and keep using
> fixp_linear_interpolate().
>
> LLM tooling assisted with the table audit, KUnit test sweep and patch
> drafting.
>
> Fixes: e9e7d165b4b0 ("power: supply: Support VBAT-to-Ri lookup tables")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Ruijian <li.richking@gmail.com>

LGTM, but honestly can not interpret that code in my head.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
