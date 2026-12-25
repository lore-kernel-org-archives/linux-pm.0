Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241124;
	b=dBZoehCcoeIKI+O/xLAdsPzjEuEmcBk53IbbY6Fefa1QmxjEGoLtCggAUsuA0PQCCPQv
	 bEYQUpFX+zB7G/GYZYR/E8YNP0+NA/Mh7Rb84rUxpJeHsM8xe04gTFMRXOPUiogJYABUB
	 4pGVnYJxFFkTvZGgEEzXinMP4R34nwOpnnjH4U4oQkF3LF+mT24IeLjeuc/fexX6eMKui
	 XL6ccpRfjP8/Fvx5MJV8GzVHKOKqhgw20VrAHmhFUKSsJAdcuCnPYaZK13V8LHaUKVxDQ
	 Ymy3TElkWciTuFXpV4oYJ7S+FiTQrvp2R/Ld1oPebOTb0QsgpM9nZ2hKjxM19ok4A7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241124;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SBmcP1TPzFzFVCqXXLj9GXf906Z3vn1b2fGkq54VYGY=;
	b=VEvv72NPly6UPIRqXa5YnxLK+mV/5HZ31zccUtECju6LjQfwpBjT7MxxyiCyunIG9JTi
	 qrC3/W2f0emtL8aJjbDU3I2vfy/8jNY8HizHadGKX+lglWTDWSA3I98cZlQSKsuP1uLE9
	 kk6ZEl1R7xwOn99pEZHgnoyml6HUrji0rjGYlTPscylCCwcJB6nCHqiLaVzFhnpr422T2
	 YLwM5WjakFYUJtGv3qvP65BmOD+NVDkJWEqc7bDZnQXovnKMcCYt3yJaa3oepwa+VXc2y
	 zj8SYR27NGNqHSse/ta4kPd89/HkmLQXaumuBIE/U/wqUcX4jdLYGY+tjz+rKsUjBHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPJowtgr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB09606A333
	for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 23:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPJowtgr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 739931F008B5
	for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 23:25:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798241124;
	bh=SBmcP1TPzFzFVCqXXLj9GXf906Z3vn1b2fGkq54VYGY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZPJowtgrO9e8FwBBhe/GmNHPqXOtF5YcreA/e/8DXSfycPJq4ptWMe5yhRMlUPnII
	 FR0l5g78gtRevXvu+3VVLPyzrXbRtPdV0VxJEnm5jUeM75XptIOvVDbXeIQ1OsJBTb
	 sUNabFuRa3Hrr/n+PgpyupEuhXuMqcOKpwlHSt0CB2FpS1kjPz16cOUcZKAK80HmgR
	 fbD8oiH//0gsJqJGlnxzFjYcbeHmJhgLBuXKUAI6D4zDAuSeovZ8yNVM5l18DTVhE4
	 D7z7b/lM7OLgLttxUpnYT2lz7vE28cAp9vhdkCYVgI3csoofIkXZuYOUbC6PiC7QDv
	 TKW82KbByvkLQ==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c5c5ed6aeaso2087676e87.2
        for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 15:25:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE2EokfuUQJNyA3oGaoeprdeny/4y/E0ASJ5cFYbXJQtA+PMTbZu/7F6lcJOxhO0RUevvXBb/dihA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFJI7dn4TTS3NnNO9B00UFN3BlUiokeAP8vTgDNazlwFYtxyX0k
	zZ0bNQ06wEzCtY3+ARWnMxd+dQ4J2YLXdbx4iE7y74WhD66W2EUVzJ6NBb/dEgrvzbkYDp8V8GD
	I5mhdPC9NWX5gDSOlZUeTyZaXvxMtFFA=
X-Received: by 2002:a05:6512:2527:b0:5c3:9ce8:2269 with SMTP id
 2adb3069b0e04-5c5a3d2c5b5mr2848979e87.50.1798241123213; Fri, 25 Dec 2026
 15:25:23 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219092207.2037575-1-liuc63@xiaopeng.com>
In-Reply-To: <20261219092207.2037575-1-liuc63@xiaopeng.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 26 Dec 2026 00:25:11 +0100
X-Gmail-Original-Message-ID: <CAD++jL=xCNo8Wm+wUGFKvFkCWWTaMU2t=wEd528nDd1VqFnrkw@mail.gmail.com>
X-Gm-Features: Aa3M54rxIiH3zTMWshArsh4vgS338QVwELioIJmayP1z9V2AT7ncL5jUMVdMlcQ
Message-ID: <CAD++jL=xCNo8Wm+wUGFKvFkCWWTaMU2t=wEd528nDd1VqFnrkw@mail.gmail.com>
Subject: Re: [PATCH] power: supply: ab8500_charger: read the notifier payload
 after checking it
To: Liu Chao <liuc63@xiaopeng.com>
Cc: Sebastian Reichel <sre@kernel.org>, Lin Qiaojie <linqj@xiaopeng.com>, 
	Arun Murthy <arun.murthy@stericsson.com>, Anton Vorontsov <anton.vorontsov@linaro.org>, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Liu,

thanks for your patch!

On Sat, Dec 19, 2026 at 10:22=E2=80=AFAM Liu Chao <liuc63@xiaopeng.com> wro=
te:

> ab8500_charger_usb_notifier_call() takes the current of the USB link from
> the payload of the notification before it knows which notification it is
> handling:
>
>         unsigned mA =3D *((unsigned *)power);
>
>         if (event !=3D USB_EVENT_VBUS) {
>                 dev_dbg(di->dev, "not a standard host, returning\n");
>                 return NOTIFY_DONE;
>         }
>
> Only the VBUS notification is supposed to carry a pointer to that value.
> The paired ab8500 PHY passes &ab->vbus_draw, a valid unsigned pointer,
> for every event, so the dereference is safe on the standard ux500 setup.
> However, each PHY has its own private notifier chain, and the charger
> binds to whichever PHY usb_get_phy(USB_PHY_TYPE_USB2) returns. If that is
> a different PHY, the payload is not guaranteed: phy-generic, for example,
> passes otg->gadget, which may be NULL or may not point to an unsigned int
> at all. Reading the payload before checking the event violates the
> notifier contract and is a latent hazard in that case.
>
> Read the value after the event has been checked, and ignore a
> notification that carries no payload.
>
> Fixes: 84edbeeab67c ("ab8500-charger: AB8500 charger driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>

This is a real good and important patch, and should indeed
go to stable.

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
