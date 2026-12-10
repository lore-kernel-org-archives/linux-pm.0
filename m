Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905798;
	b=3Vvt49Cc2cQ6lN9moQQzrKjPcMCBSFR8L5sDhM7EQwB6tYO8Xj2fobAb/FVvn6G3RRFA
	 3XzDUD9xRDolco06zNjDIVP1uzhS+29480DeFVLBHpPa0UdFRZubOMK64crtTeOsyUR6t
	 7OQySRKlJkqzF/rGB6waBziLrr4SQznc77uXI/XLTRzc1xy0i2cq/sEGuJ0OnQuOyWEdA
	 KoDfafMTMwc/Q49WbzBsM+oN20FDQ/e7OVhp6qTL3C1cVktDxjcjGFEdwdcid0Dm3rGNB
	 oPjkIEPKigkMFzHslD5N8Y9Bn+aqLZLNLQB9hBZ+VBbLxQtufHcePfiFzlOHZLTT7KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905798;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=g4zcaKmicO7EkAoTlajFaGCSiZklBQn9lahJC98/yc4=;
	b=F87TMvgTZOUt6IYbNSb2aoIAn9kqZONVLrV8KXsZzFLuzQQHuIgwzDNP15AfRPU+/hLu
	 U6qVY44YyrHPHjYI/DhuOAx3D7lvMPaCA5Awcg0meDdWhzk7FhkK34e22Egtr3yW3K8QN
	 3iTKtxfS7eAfFE5XkNVZ0fCQlCuV5YUwpQwDtmJF9F25aPbbgdq9uxDELjrM1soXYvJRw
	 036nFNT6N+4HckoEwLgMY3tHAIUp/GVuwfdenSLloA9Ay88HY6fC5gtTVOrUZ8tSO7BLO
	 YxpjsYvRKECuhXCxLNL9WaEGURSkiYMWGjVJpeoRQc/juX9ed84P/EnQLsbqPNcla1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVqFm41o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E3E5606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 12:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVqFm41o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E75851F00A13
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 12:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905797;
	bh=g4zcaKmicO7EkAoTlajFaGCSiZklBQn9lahJC98/yc4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IVqFm41o7jhATVqBFbz0YKYAnNPcU0T9/j2ih3/zLg6SmevuGdpp5B9tVNLgLJeZO
	 47bjNYdqGr9pqwCI/WYrGyNzfInrxrMXOcEnJNpydmRT76sfppXZMolcmOnKBMHNf6
	 9wJOFPe4QguYeEwpx5J+TvL1aJ1cVcP9WUgagP4gPzj8uuJ1kac0VL2n0a3zWA16AR
	 wPqGeqDbS1RDxWYXV/AZU41gMTrP4IHZFqB2BfbKiA4lFto1kcZpJ+16gZVyLUCj5+
	 iBjMooVxZTmFZFNJjP08/j8O8IHj9K8LdE63vPl0r3YEiTEFOVDdMuZ1uieC8N9NrS
	 1lI2xADngRUMQ==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso5679351fa.1
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 04:29:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGAHBguGX64RYD18Us1XupDrP3TnVTVlzpFhY7ILCIILLu8zaJLWIXo6IaesFMi6esAzSYAizUf5A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFhTFHOkuK8/UcgNNEi7N7zi2dsLvf45Ai/o9sX3uqR6zZIQeUf
	yUtfmQ4E6dXKXzAyms9Y9KK+LxntNR0Po+uLcjB3PmA7VKzpQAgpzYHPmbOpnW0+1cWXJzWgGw7
	VGCVnlJhV3UQxwyAKyoOv+I4WCT7jjp0=
X-Received: by 2002:a05:6512:b9b:b0:5c3:80c9:2b91 with SMTP id
 2adb3069b0e04-5c3b4bfc43cmr1637578e87.54.1796905796754; Thu, 10 Dec 2026
 04:29:56 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
 <179683320689.90236.9542022765678895560.b4-ty@b4> <20261209162359.GP12361@kernel.org>
In-Reply-To: <20261209162359.GP12361@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:29:43 +0100
X-Gmail-Original-Message-ID: <CAD++jLn+Zhm_7ujwuraFkKNjYDf4KUfm=xYY87zhv-09at1BQQ@mail.gmail.com>
X-Gm-Features: Aa3M54p4Uqhh2dzKSvITJuTwVkAf42dms_B7jy_1-flzKTjuoVCMa9EZoISAA4c
Message-ID: <CAD++jLn+Zhm_7ujwuraFkKNjYDf4KUfm=xYY87zhv-09at1BQQ@mail.gmail.com>
Subject: Re: [PATCH v6 0/6] BCMBCA PMB power, clock, reset and hardware
 monitoring support
To: Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Rafal Milecki <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Guenter Roeck <linux@roeck-us.net>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, Ulf Hansson <ulfh@kernel.org>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-pm@vger.kernel.org, Brian Masney <masneyb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:24=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> > Applied, thanks!
(...)
> Sent for build testing.  When all is clear, I'll send out the PR.

Thanks a lot Lee, really appreciated!

Yours,
Linus Walleij
