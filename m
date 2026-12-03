Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309798;
	b=AHP1LLWJ8hfvRpVyTqpzjJexq/RUG+59Rgo4lGNb0aH9y5g0XQSmw2WdcieV5xkcupFV
	 QjfOR1sabsTTKwV1JJErhgdQB2K4gzk9Fz6bJvcSasnFHP/Mtj/fcNuvBMpVIeN8Nwa5J
	 LkUf0Um0Gw2zVhj4dGgzzqzCTUERI6nUF4OIyZ/a7OW5GJXbNT276+7SCbb68kACtwCx8
	 jlmcic8YyjpO/tQNxOZvspIfXGoNIW731hSbM4g6LON2PJ6aDERkohd+450jrLcittTZ0
	 2i7E8Nb7qbfWETYqGumtzxq5V6ZbR1BWueahU69dt7qh5MleE+EZLQB3LHOTDCfldPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309798;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:References:In-Reply-To;
	bh=vVGZoW1j49E4bY3KaE+T91qWsMCSVJcurim/QDYKPbg=;
	b=uKcqJszs9RBR9kddWx+Q+aTjjn+IyONIVAxHY2VUyT+ZCq/FPXPNghenXjY7IgzJOlkp
	 90IrhaaPNE5n264ioqNOSOtNi4FvQKXhJ8rITdrV1XssYx8acMMB5PyWB6itMyhcaRq3D
	 52P2DVGTOb2GJunWpECC3ND/Hn7ACQzxAMkXs4za7zPi75stMoaXJStAtJGmZd4NYE/dh
	 mdMMIyZqq9NvJLgmxH1qpEkstYtoTKNf2n//Jf7aupyUbp9gu4EIRfz1E4LNcB+i12IxW
	 ATG4PA9+0DhmLZXEFsK1aICkREZY9UUGOye+EK3laeDX73urKiFRlG6xbquJ88hxdHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=YI3efIU0;
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C129606A322;
	Thu,  3 Dec 2026 14:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C129606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=YI3efIU0
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id 46B7388A59;
	Thu, 03 Dec 2026 15:56:36 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dvnl5p5WDwqn; Thu,  3 Dec 2026 15:56:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1796309795; bh=IRAKFeAQl/kV5juvFq9tM2qPAujXVrpcyEzJNSb1kBA=;
	h=Date:To:Cc:Subject:From:References:In-Reply-To;
	b=YI3efIU07OMxIwCrDTj7Mp6ZoWrQiF4NFePbuLXiPQWYl25mk2+0f0qJNamMYYXPN
	 nkNi6j8vQ/pxxNg4kX6g9DNd3u8V9XsUiT+PARxED5u69gm/P6emiy9h4EAsxBYbPf
	 6bKE6XitA96hyOvZbyfwF6fib9FTYuydD9RXtUn5ANG8yuEt75qcSUIaW/A+haA1nN
	 9Y/Z6h4W7v84cGrf+jRIVLTpJ045/ZfXcnBJaSGLrifMvcRRaerrHrJkthq8dZbV83
	 Hz9cCqu2aFNUIJp/Isacf6DmEztptzaqvl6OntQW0emNMQVHm0cyc+ZNiLKLNjbPMc
	 YPCScgSoavcbQ==
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 20:26:28 +0530
Message-Id: <DNB6OCUIXE22.QFQTFJM0E8GU@disroot.org>
To: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>, "Sebastian
 Reichel" <sre@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Kaustabh Chakraborty" <kauschluss@disroot.org>
Cc: <linux-pm@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Krzysztof Kozlowski" <krzk@kernel.org>,
 "Yassine Oudjana" <y.oudjana@protonmail.com>
Subject: Re: [PATCH v2 3/3] power: supply: s2mu005-battery: add S2MU106
 support
From: "Kaustabh Chakraborty" <kauschluss@disroot.org>
References: <20261128-s2mu106-fg-v2-0-2c3142e05aaf@gmail.com>
 <20261128-s2mu106-fg-v2-3-2c3142e05aaf@gmail.com>
In-Reply-To: <20261128-s2mu106-fg-v2-3-2c3142e05aaf@gmail.com>

On 2026-11-28 01:32 +03:00, Adil H=C3=BCsrev Tepe wrote:
> The S2MU106 fuel gauge uses the same STATUS/RVBAT/RCURCC/RSOC registers
> and scaling as the S2MU005, but has no MONOUT averaging path; reading the
> averaged voltage and current through it returns bogus values. Add a
> per-variant descriptor so the S2MU106 exposes only the instantaneous
> voltage, current, capacity and status, and derive the status from the
> instantaneous current when no average is available.
>
> Signed-off-by: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>
> ---
>  drivers/power/supply/s2mu005-battery.c | 61 ++++++++++++++++++++++++++++=
+-----
>  1 file changed, 52 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/power/supply/s2mu005-battery.c b/drivers/power/suppl=
y/s2mu005-battery.c
> index 9798a62ffec..a1bd9ffdd61 100644
> --- a/drivers/power/supply/s2mu005-battery.c
> +++ b/drivers/power/supply/s2mu005-battery.c
> @@ -38,6 +38,7 @@ struct s2mu005_fg {
>  	struct regmap *regmap;
>  	struct power_supply *psy;
>  	struct mutex monout_mutex;
> +	bool has_monout;
>  };

[...]

> +struct s2mu005_fg_variant {
> +	const struct power_supply_desc *desc;
> +	bool has_monout;
> +};

A small nit, move this struct declaration above, it's a more predictable
location to keep these in. Hence,

Reviewed-by: Kaustabh Chakraborty <kauschluss@disroot.org>
