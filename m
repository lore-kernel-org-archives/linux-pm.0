Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508281;
	b=0DWFCD3EMDst7wg4NbgC1MgoLhc2TdghtLqbSs4fiMvPDUbkKxs3u2twyK1Q45iq6qZo
	 jyxWs9h/1wiyT8CQZ5jqPxMx/DThWLjTY0CJs5QKjYRhlAJI83zdh+rjsp+3aTBNDLyBk
	 RqUN7xY6mjYCoubapNoBWNFoypMlyrDaw19wpHxV4zTXdw4Xyfk6y2tyhMEfbWVYeDpc+
	 g/JlzNmeJ8H0r3CSnO9djB8galtXfjdNIkR8KgpAZkHIksZYMHJDlNay6Idz937YC9S34
	 82k6u0vk0GqqVwnTVnMKzpizcpiotFiMA5t/arAdMvPyMUnKeC/1i3zjQwqrrOYhU/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508281;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=h++RJyKIo5WNQkODZ0cYx2hN3cioaNBfXTpF/wu6rKw=;
	b=wZdbJW20/kVPGoR0ZZcOnztCc0Hv2tgu/6IKfPm05/q/yIXh7XBwKd+E4lvvoDDB6u2W
	 2hHMfrMDZaA1wRFDDD6DcD80Va2dxx1CYQ6B8BD4fd+jccIwpNJP8l94CYllDvce7aRtt
	 fNx1oH/wwl46UloALJ34KoWtF2BHLEotVacATdkF0eAeiO6t7xLHuIhgnqYMBVOCQhK7/
	 Jh6HNVHLh3JqSLRqcPOGrNGGSNFYEji46C5rPJLYDoRhRm1G02ar67Sv94iHXsLLS2Dka
	 kAEnE4218uAN31Mni2j85HcZe6RylCWQF/5IPNQK2k2os1HQb2wYgog0MShOubafuyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5EbT4Ni;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5FC0606A329
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5EbT4Ni
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 881681F01566
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797508280;
	bh=h++RJyKIo5WNQkODZ0cYx2hN3cioaNBfXTpF/wu6rKw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=M5EbT4NizwB6hOIg5yYCHaWoFifkPKLUD7aiuFO5c6kkZRbzaMDCj5UEBi1Tv0WjW
	 bzgeHWyvJzXlnggbVpnUFrnmJBMLFl0I7VvBixISt3a6LeogXrd9F+pe7WUXd8MIIf
	 N3tHJ4hz+BaaR8ZSYqe68t7+asPlQ7ESMMwmY7zc7kPw2RcRluRrBsjf489QynFcwG
	 rGxMIdC024k6bZK+SihrS+lHA75znxVDoWdY3eXdxvo70LUX+QDpPwnxE4vKMaLNAj
	 LN0dfrpCr/nI29Lkok+1FdbQCCSCEBIWHmg0JGVNTnSsiXQ2CtBm5mC1HLL6JDonXw
	 FViPkzCLHYn4g==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so429338e87.2
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:51:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFK7+ArogV6a9+7onpTQ4KF00ilz6ONmzapmpxlSX70WE1ieO41T/xYhfI15HTPstdfSLA2kU+xDw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEFvFPxt/vU3JndRHfgzOaIVSZiQSApzZq1/JJS25kPvM4ATFKg
	n21D+PxZIPx08k162LSbuVFRKgUPQtkpDBWyTtzdE7PKNc8Wf+zUsH1eSMYvbPIWZ5y9271H6l0
	4+uqIb9FiYahYeW99aBbX5nHO3Lu0NW8=
X-Received: by 2002:a05:6512:3e06:b0:5c3:a0af:b1cd with SMTP id
 2adb3069b0e04-5c55ac8e656mr483848e87.44.1797508279219; Thu, 17 Dec 2026
 03:51:19 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217105111.1325580-1-li.richking@gmail.com>
In-Reply-To: <20261217105111.1325580-1-li.richking@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 17 Dec 2026 12:51:05 +0100
X-Gmail-Original-Message-ID: <CAD++jL=y-+AaZXCq6RQ1+-8rgw9OvHwZfjYgo57C2q4F39_zYA@mail.gmail.com>
X-Gm-Features: Aa3M54pkmJMkDEkTYSrx3VClSOriBLMJ079wDTtD7m6gGswNHiBOwwbCzflR6uc
Message-ID: <CAD++jL=y-+AaZXCq6RQ1+-8rgw9OvHwZfjYgo57C2q4F39_zYA@mail.gmail.com>
Subject: Re: [PATCH] power: supply: core: Fix VBAT-to-Ri interpolation
To: Li Ruijian <li.richking@gmail.com>
Cc: Sebastian Reichel <sre@kernel.org>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Li,

thanks for your patch!

On Thu, Dec 17, 2026 at 11:51=E2=80=AFAM Li Ruijian <li.richking@gmail.com>=
 wrote:

> The AB8500 fuel gauge uses power_supply_vbat2ri() to compensate for
> the voltage drop across the battery. The lookup stops one row early
> and returns the last resistance throughout the final interval. At
> 3.65 V the Samsung EB585157LU charging table gives 565000 uOhm where
> interpolation between 3.6 V and 3.7 V should give 534500 uOhm.
>
> In other intervals, the product of the differences in microohms and
> microvolts can overflow int. At 3.775 V on the EB535151VU discharge
> curve, 100000 * 25000 overflows and the helper returns 169101 uOhm.
> That is below both endpoints of 205000 and 305000 uOhm.
>
> Search through the last row and clamp to it at or below the lowest
> voltage. Compute the product in s64 and use div_s64() to preserve
> truncation towards the low-voltage endpoint for either slope.
>
> OpenAI Codex found these errors while checking battery conversions
> and wrote the fix, tests and commit message.
>
> Fixes: e9e7d165b4b0 ("power: supply: Support VBAT-to-Ri lookup tables")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Ruijian <li.richking@gmail.com>
(...)
> -       /* The library function will deal with high =3D=3D low */
> -       if ((i =3D=3D 0) || (i =3D=3D (table_len - 1)))
> -               high =3D i;
> -       else
> -               high =3D i - 1;
> -       low =3D i;
> -
> -       return fixp_linear_interpolate(vbat2ri[low].vbat_uv,
> -                                      vbat2ri[low].ri_uohm,
> -                                      vbat2ri[high].vbat_uv,
> -                                      vbat2ri[high].ri_uohm,
> -                                      vbat_uv);

So you delete the library function, then reimplement it locally?

NAK.

This must have been done by an LLM, only a machine can do
something this unintutive and local (limited context).

Do the obvious thing and fix the library helper or introduce a
sibling to it. Have your LLM inspect all users of
fixp_linear_interpolate() and see if they all have the same
problem (which is likely) and then  engineer a proper fix
to the library function and/or callers.

Yours,
Linus Walleij
