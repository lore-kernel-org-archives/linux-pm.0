Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796400058;
	b=kTjDtXemHI89sabSLXwIFmEiwufLWEBGehAeqKAQyo4INMz8j2v/Ra1zIiVmBSBrdzi5
	 IAC4kgxpWunx9ztFyQEt89KPOa62eGZq3pKE1pfUWRHl94GXpTD3O4YWOPa3i0Znq0pk1
	 Jp0mblcszmKM04xOT454OjkTupI0AGGHq/PnmAj9TFpMSRUQ2Yjhm3chnXYzegM6z21MK
	 PAM5uctkv3b6BbJv4WOaK0wSyYQe+wdiQ2rIGDeE0piyDbjDicunlVId5zM2I6oqifF0q
	 AOgYZl0oQAWASUa721mptQFq6XTq/VnEbPAeweZ6B8/OdeMYRHpcUXwneq/lFYeJd4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7IUFGO/J3uQTMtnkF/ZrUBvIF/uow7FGdS7QdTDQ7QU=;
	b=DSG7ojhQxEzdPbhhunFx3ouYoQ8MxSeDsN6siUx5vJdR2yOiW3SQYVLvgZEDwveucr+5
	 ZDaJunq2c3MwW1FSrz9/TdXpxKbyrjBH9hXP3WqS6+2iP/z9wublalDkuhz0jLq89tJTS
	 xdxZ+uiT/H4LpNdDp+nol61S6nvlNsXFGKUN03y7zsz6DhActJNVRPBgVimugVt/Hjlvo
	 IXc6XOOw/4VgyUM/JGBVerhZmB4xgne8GBppOM9QeNVBqnIktEgbjwU1i2zbSVhMS4k7b
	 eBoNciA71HPQW6sa3wMcKx+KdHE3G8dy+HBArCSXFrHfk7czU3EgSGFuGgOZTpH1Byw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GL9Y++Gt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E58606A32F
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 16:00:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33E58606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GL9Y++Gt
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b51871c5c4so17412337b3.1
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 08:00:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796400056; cv=none;
        d=google.com; s=arc-20260327;
        b=DRaUB+2vnXqTRX2qceMhY0aAqeT7fVtoeoay5n64y4ki5nZBSh76VLYOEDynhPKnHI
         CYu2+GT58rA3/poty/B8lKHtdSyTLEWmul7UsH+z+vurLxhL2VQ2t/8kzo6pVcGYPVXl
         +bXVxpn8FtiHLm2+4bKtz8UYNE3hRaLh8/fMjKCWhTL0h4uKBA45lJetsM9To698i1vs
         oZ7kJpnPCTLRqGRR0x3ZDWJIBhEXnykMInSJ/7osLHjWPTJK1IOt/DK4f7CVMEvsQzx8
         /swX+ITaIH8/tPY0e/Do1YOtzAhgyFXYNis5wXtvsZ7FegP/aMdjA2Nk/HMRSnRdDfBD
         eyNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7IUFGO/J3uQTMtnkF/ZrUBvIF/uow7FGdS7QdTDQ7QU=;
        fh=X2ppTcRJLCpHKV3oXfbhrt+g3aeZq5HrgcQ4TJuUB3c=;
        b=JpFYjhaH8cJUqZXSJVUmjhMTL4J5XJ0AU9SaBXJ7CljSrprWmhTbrGI97Z68VY+BX8
         DOAfk6QcuD96sb/jTHkF60/1uGMmh9nUnEbXAhCZCrcB0cX3RX1Rm0ItpCN8uYH8Jtl1
         WZDD2QSlHGIpWAdVdueHuUGLsUDvK2OQNIttPLk7fugcJ+vvpZ6nrYallR/2ql39KGIv
         phDbDcSXogpZCD/D5W4ubkH8Zao9ea7YYtJ2w4fV0w2jTeMcCar7cHx5lHhS88XOaF3/
         JFrEu833VU9b0BcfyBJn7NfV2KinvUoHr/++yupdcjqajjibA0VtPLd6jP4tyspKgiQr
         M9/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796400056; x=1797004856; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7IUFGO/J3uQTMtnkF/ZrUBvIF/uow7FGdS7QdTDQ7QU=;
        b=GL9Y++GtIQaGls11KzEsa2m/HpWreC4irB1xvHmwo7jFXVR9artjP9Xu+NW2vPzZYQ
         FsPKtPYuPmgT9jLW6uQZHZQNZKBAXOJQlo+C8efPA0jRmSHQ6WjBUHrNa5lflvJivXNi
         Z6PAn1dpOeTTY/TKSlWxbNW6K/ZQ+2M/CLREM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400056; x=1797004856;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7IUFGO/J3uQTMtnkF/ZrUBvIF/uow7FGdS7QdTDQ7QU=;
        b=JmAS+98A02I5aiVYo8IF8IyyffLRsedlqlV8dtc3fACIpXNkcDqLAoh5xmGqntooIo
         vVAS9z1LncPDsHkmyUh5zH4HzPwb2Hk+620BNM0Ob7mzpCJ6sNzyYj2ilCSLqGvs8D+J
         0WUkc84sfXUfg4UQ6YL7+GNttSgnSTnIewitibyCf/p2yaEaNFxyH2w3CMx7tyO1kNXs
         vKXTJ01Io8llz2c77R0niD1JJzU9u34lAHaAjNq66y1puad2pyftLSrJHmskWQ38FqSJ
         h2ZglLxjtLJzXnSgp+8qUkEmKWn61LBeZ9s9XiO0IDLPHwWWCbSGzz19YxmqOMS7v960
         CAHQ==
X-Forwarded-Encrypted: i=1; AL+hErEZMPCIc3w6E9o42G4lVPk/Bd9Km8MPH2Kcre8MquGQG49qI+KmtaYW7OGVvqi/YwPte/JQWeM5UA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGa33hLJyg2loXJoa5HBlNeY+Pcy6CU2Vel6MWqhMoQfmyBMTB0
	DPCUb2mCWVq54YHUNBhkJ7ObYod3pM2dOolLVt690ToWDgcZTyUv4rU4rmdUR2R333FIl+wE1BI
	WtvqvCSEuLlmIoX1YHhKfZbBWmHc+e5TOBjOjgoI1Bw==
X-Gm-Gg: AZFdTZdIROk4S5SYgNlGT2NetSqEftsSRX3jQYSwI6knoMIls7wcpigcEBpNvPlo/kr
	xi0NioM+P/9uFdEaVVly51SQmvNDP/NwjABvc7ZxWxDm/y1x1Yjq7Xl0A14/sxyOBqWS3RrNAbp
	Q6a4d5TJZcSKHsEjiQSV73Mv+EqW0b2VVMHVf2k+eJE2+N1Dv+X6fgO4R5S8V6ty4zZLqTz4+ye
	S2OUPzAx/6NahWSOFiKsoNfA5MegT3jvNBZMpwz9VcbOW2Z9Ii3/hqQJVliLD+SGvMGsoBZSrxV
	Ag+t4osnzqT/DjqLo8hDIlNa0GTvHu4Hb+ySux+qqFjGMIy1iB3f1CcbLk3onGsYP2MIq/bjgwO
	DUK4qR+fCiON78p9Y3ExlsF1ISFVi9xRkV3rjoG5iuxEk6xFRUjIhkNdDTFiYIObKrg==
X-Received: by 2002:a05:690e:4806:b0:67d:af5f:44aa with SMTP id
 956f58d0204a3-67f6eca24d4mr720344d50.42.1796400055862; Fri, 04 Dec 2026
 08:00:55 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122205136.138173-1-dario.binacchi@amarulasolutions.com> <CAPx+jO9kioaEq14zdqVRp--eqvwS87MG7j6Ztg30Xs91wdOEHw@mail.gmail.com>
In-Reply-To: <CAPx+jO9kioaEq14zdqVRp--eqvwS87MG7j6Ztg30Xs91wdOEHw@mail.gmail.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 4 Dec 2026 17:00:43 +0100
X-Gm-Features: Aa3M54r2BX2og24K0bBiYWOIP9bRqAGP_cqkM05agIE9TfXRppLFkKwjoaBBZ9U
Message-ID: <CABGWkvqv3HEL+=-bd7XkWvW=05JjNmK7sZqt5vMtyPD-iUXYug@mail.gmail.com>
Subject: Re: [PATCH v4 0/4] pmdomain: imx: Keep the domains left on by the bootloader
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Lucas Stach <l.stach@pengutronix.de>, 
	linux-amarula@amarulasolutions.com, michael@amarulasolutions.com, 
	Peng Fan <peng.fan@nxp.com>, Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Jacky Bai <ping.bai@nxp.com>, Kees Cook <kees+treewide@kernel.org>, Marek Vasut <marex@denx.de>, 
	Ming Qian <ming.qian@oss.nxp.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Shawn Guo <shawnguo@kernel.org>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Xu Yang <xu.yang_2@nxp.com>, bui duc phuc <phucduc.bui@gmail.com>, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ulf,

On Thu, Nov 26, 2026 at 2:32=E2=80=AFPM Ulf Hansson
<ulf.hansson@oss.qualcomm.com> wrote:
>
> On Sun, Nov 22, 2026 at 9:51=E2=80=AFPM Dario Binacchi
> <dario.binacchi@amarulasolutions.com> wrote:
> >
> > The i.MX8M power domain drivers register all their domains as off.
> > A domain left on by the bootloader, e.g. to show a splash screen, is
> > then powered up again by its first consumer, which on the i.MX8MN
> > turns the display off and hangs the system.
> >
> > This series reads the state of the domains from the hardware, so that
> > the ones left on are kept on until their consumers have probed.
> >
> > The first patch fixes an error path of the blk-ctrl probe. The clocks
> > held by the last patch are released at sync_state, so they stay on
> > until all the consumers of the blk-ctrl have probed.
> >
> > Tested on i.MX8MN (BSH SMM S2 PRO).
> >
> > Changes in v4:
> > - Register the power notifier before powering up the bus domain
> >
> > Changes in v3:
> > - Add Reported-by and Closes tags
> > - Drop the runtime PM reference synchronously in the probe error path
> > - Keep the bus domain on while the state of the domains is read
> > - Remove the domains before releasing their boot-on references
> >
> > Changes in v2:
> > - New patch
> > - Release the resources of the domains left on when the driver is
> >   removed
> > - Take the references once the probe can no longer be deferred
> > - Clear the boot-on state when the domain is powered off
> > - Release the references when the driver is removed
> > - Rebase on the changes of the previous patch
> >
> > Dario Binacchi (4):
> >   pmdomain: imx8m-blk-ctrl: Remove the power notifier on probe failure
> >   pmdomain: imx: gpcv2: Keep the domains left on by the bootloader
> >   pmdomain: imx8m-blk-ctrl: Keep the domains left on by the bootloader
> >   pmdomain: imx8m-blk-ctrl: Hold boot-on domain clocks until sync_state
> >
> >  drivers/pmdomain/imx/gpcv2.c          |  77 ++++++++++++-
> >  drivers/pmdomain/imx/imx8m-blk-ctrl.c | 156 ++++++++++++++++++++++++--
> >  2 files changed, 223 insertions(+), 10 deletions(-)
> >
> > ---
> > base-commit: d0f871bfb831705d9f55479f5b2b40f636ea7b16
> > branch: imx-pmdomain-boot-on-v4
> >
> > --
> > 2.43.0
> >
>
> I started by applying patch1 for fixes and by adding a stable tag for
> it. Deferring the remaining three to conclude on the reviews.

Peng has now reviewed the remaining three patches too. Can they be
picked up, or do you prefer a v5 with the collected tags?

Thanks and regards,
Dario

>
> Kind regards
> Uffe



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
