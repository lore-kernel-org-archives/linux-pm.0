Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773128;
	b=re7Oat+5Le9lMIWCMlDUZ+sNHivaFuT+FJxJvkYoWt1vggeYn11Holx96owI1jS94BhF
	 bePCVtzx2LK5ENUSKaRZOz6QrUb5r6FSJ3dbTKKmUHA4bNvOLwseBzY+g66XBPrs7RfTU
	 v5OPOSO01qEcm3OTb8rweJffE8QhqUbp4D/1F8Rz590JW8v2PAhFguk4meXEAhkVhfdS0
	 9DlcvrdKhKBYgLphgSH1vj0UYfox3PO7EL3UbuXok9MmtpcbUzauhtZqXVN33NL7E4Epv
	 XAitfQQpd1DsrJUNtOL26ZjGIkZ3hbwmfjRQvom/HcQnHUKayBXfpebPyTPpeQCFCjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773128;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RYVJwsBJq+oEOfWjH/lk6x5gNB7veg2CBFH9juCpnTY=;
	b=TdkRWNW+9LiwcHh5xXxy8/CkWP+PSCQsBgQ8fjRWwIqPkXGIt6mQue9rA7yHqi48rrmw
	 OrYvtcWcYrmbPlB+tyFRoPD40Sb0cYmDjtYcHaiOXeJLrnBac6l+d8bvOet5Z19chEwbn
	 Jl3wF/h2l9f8rcMl/GW5cpb0D/4hj1b5Ok3316Y6rMAlwQdBdGmQ8rl9ZL/FeyOJYfpVu
	 JRCO9ggK4R7l10BiHwPaktUxdUa2EFtgCSjTNeauOjaPZLxXb9w5B2EL8pd4bOE8AxcWB
	 1KyMSLJHas9BBFkMvVgw12733zfQuxQz06+2BYA6pXficrIc5B1oI3XVwab+zrAGwwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPqCA09Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F00606A32D
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 23:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPqCA09Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 954851F00A07
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 23:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796773127;
	bh=RYVJwsBJq+oEOfWjH/lk6x5gNB7veg2CBFH9juCpnTY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gPqCA09QxMA8mcuoaYBqnQU+aKZmOPyfB7CQ3Wi1drK0quw94yVAKr4QjhTp6kERc
	 PgwUZW2t/FOyMT67WXb/u6iWh/hotm5OgpIglV2LwW1NSW2hkdSSLRUc585f6cesh5
	 NfmlwfiMFkml8E6kfbkx6/bXw6qWNH4LsjjQZ8wU1mhpQvHFVgxng9260yPZ6f37N4
	 3F6NpP10zngFio5jjIkCMQx1IimFD8my8rDJ3n5rz9cGIZ5mIvg7hI6shCUy2wW9j+
	 iP+HyA8vSQWFUDRbIgqUAavujN4r/B2PlrefXt1zEFB0xq7AJKYAMTd/bRjloZ5TVj
	 0c4XQ80D4gCLQ==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so189496e87.1
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 15:38:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFPLv2Z4VjfTMRNnmWpVJJp8OFfpwhNwbiruFME0zOPQzi1+tYXlO2wuSHny00jIzKA+rVkgVwp8Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uErSgaRVTahSXpNM1TLzmeogmmKKT38SAH4wDVj9DNtjo7A8ytJ
	/1U78C7jeL3HPLwR4Q6BWGLlOxfKANNolGtRt35kQO9+lXdIFt3w/3g+Wy+mtSllF/OiZQ7kick
	aSDYpYqrBAxP7vENWSJGmZbVhhmwX5WQ=
X-Received: by 2002:a05:6512:3090:b0:5c1:53bc:cb65 with SMTP id
 2adb3069b0e04-5c3b4c7b5f2mr182349e87.52.1796773126388; Tue, 08 Dec 2026
 15:38:46 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz> <20261208-max1720x-fixes-v1-1-8fd6760bc8dd@ixit.cz>
In-Reply-To: <20261208-max1720x-fixes-v1-1-8fd6760bc8dd@ixit.cz>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 9 Dec 2026 00:38:34 +0100
X-Gmail-Original-Message-ID: <CAD++jLm-QVcpKDnXaf0d9CeJ+k0S+S0yN4vKUtnaR07RHREFgA@mail.gmail.com>
X-Gm-Features: Aa3M54r-ABx-O_1sazu1lxkI16tcuc1x7mmdZO6l0MinbnWqDlufbW4SmqU1g9Y
Message-ID: <CAD++jLm-QVcpKDnXaf0d9CeJ+k0S+S0yN4vKUtnaR07RHREFgA@mail.gmail.com>
Subject: Re: [PATCH 1/5] power: supply: core: report simple-battery
 temperatures in 0.1 deg C
To: david@ixit.cz
Cc: Sebastian Reichel <sre@kernel.org>, Dimitri Fedrau <dimitri.fedrau@liebherr.com>, 
	Dimitri Fedrau <dima.fedrau@gmail.com>, Thomas Antoine <t.antoine@uclouvain.be>, 
	Matti Vaittinen <mazziesaccount@gmail.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, linux-pm@vger.kernel.org, 
	stable@vger.kernel.org, phone-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 5:35=E2=80=AFPM David Heidelberg via B4 Relay
<devnull+david.ixit.cz@kernel.org> wrote:

> From: David Heidelberg <david@ixit.cz>
>
> struct power_supply_battery_info stores the temperature limits parsed
> from simple-battery ("alert-celsius", "ambient-celsius" and
> "operating-range-celsius") in degrees Celsius.
> The power supply class ABI, however, defines all POWER_SUPPLY_PROP_TEMP*
> properties in tenths of a degree Celsius.
>
> The core serves these properties directly from the battery info when a
> driver does not implement them itself (e.g. max1720x for TEMP_MAX or
> TEMP_ALERT_MAX). The values are passed through unconverted, so with:
>
>   operating-range-celsius =3D <0 55>;
>
> userspace reads temp_max =3D 55, i.e. 5.5 =C2=B0C, instead of 550.
>
> Convert from 1 =C2=B0C to 0.1 =C2=B0C in power_supply_battery_info_get_pr=
op() for
> all six temperature properties. struct power_supply_battery_info keeps
> using degrees Celsius, so drivers consuming the fields directly are
> unaffected.
>
> Fixes: 27a2195efa8d ("power: supply: core: auto-exposure of simple-batter=
y data")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>

First I thought "it can't be true", but of course it is true :/

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
