Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841226;
	b=eDjSUGUkOFssHQApcdQcxIDJ244LFJydgw6SLfWnj2PbLj2ZSo8MMhH5x29oxjTZNEHr
	 dOZp2HLzW9Yah7lR7ACRyFxFZodW5LeLYaAqJ9J/qcr6sTa5ar6IfXP9OvNfsD0H6QlJD
	 iYXNyJX/9+ikYKQcy2WbEbI6FKItaWJxXt0sQY3X0fhh0LCW8nqgcS+dxDaQkSKuMv6+U
	 AfqT0S47OcqHHb6LSKLr22iQ467PLMBumu9AYq+IgPSC5EEmdtwhNXJXyMdEe/IrHV/6W
	 u4tVlgm0ZeTAHrXDe5e8hcsrwlz+VrB4hHzInh3Qm5DWhbFz0sZvAu98Dq03T6YGFjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sJLHDNKndkUs75VX9Stq5z6wiJvPu2qurIcY5aKiIHw=;
	b=RpSCNpLZZjPeJaaw/ZVx6OtGnP3xu/EuaqavNxojcwFM00BgrxJRkhiQS+AQcIGEHjHb
	 GZWDzTTASDzVmlLYTj1hrtOJLFh6Vre38/fIEZpz9+6c7BpRZhnrVf8yZBmPkWoWLZTUy
	 faWW1kDfeAkIS9F9Cl+zK37DZYHp+XlCeZWj0fCwR32OBhaJcE4P1Hq8ZWJbSvJhMcmcX
	 O5nh2vIi4BO5FzhCveRzGqNGSruktWBuvSKABQ2OnG4HCNxKQNprBKlkefln8Wd01BDgR
	 cawUcpJ/ewjXo28phy2BfxUEBZBG1h+Gq4ki8LCryqG8k9K46Wpf01ePRc6rkRwCM4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AwtiQXWW;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCA6606A336
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 08:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABCA6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AwtiQXWW
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso32819165e9.0
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 00:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797841224; x=1798446024; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sJLHDNKndkUs75VX9Stq5z6wiJvPu2qurIcY5aKiIHw=;
        b=AwtiQXWWb84Yt2PElBc2CYR0aCbhi2PajFbByIQwAko0q6E70cpIMi230P8SvqpmsD
         Iw00SCInoRlhFnfaD7M/40T3E0Z0uRka1mNYPxjpu60F9dh7XEdWQ6Dor+g5nns/CUkF
         aG+HSNP7F8WH++Hxjt197cXmXe+GZK2gB8Wldmg2mtpi5auQUCZoJHTLNBagmve7r2nk
         SnNIHUhtLPg35D2TtWrOpXxUzNeWYAY/8R7MF6Ax+Qa9RY7lwsyIjY5x0aHRb4vxNBfw
         xFUHiuhKaSdMf731hS9oyzV4PYaArwCCKy0pykmBeDoO+wlULz+f9cDEFB/NhcXb2YDM
         My5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841224; x=1798446024;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sJLHDNKndkUs75VX9Stq5z6wiJvPu2qurIcY5aKiIHw=;
        b=S5q2I9+mscufi3/i8eiw6BL/03iUmNx8RFgqSE+Dk05NZ8zL73VXjAaWFS+J+uirto
         leyUlumrFietoif6M4A/slD+nMwin6/Z9ucO3o0WicuqS71J7D66TAn2HGI2TfzJ+UyN
         CSzVGaKmJG3rwVQCZjwfyekxJOip6Ze5cOSVJiz45wrBbK0C8ExRZUKXMPw+P8TgJKc/
         TrhJtwHV5ED3NBKALzegS55NNrZ6WTdojEVBq8jQ6iPFspN7O25HcqV4bGRdQTYAHZcj
         4bzlIvfvyQieVsYxSfl6G3l9ldDE+Ex3Y5vV/Z7KHBvIEsfDFpDPkGQvOPIqOHckWp67
         uipg==
X-Forwarded-Encrypted: i=1; AL+hErFIrg0d+fBOuy+FWNAnf0hS9vJ+xZ2zaeWqmYE6XULxaRICMbguH5qLc/aU2VhPJ+pLzcTe+HDCoQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEFcSdEHT62iALUgOWF7w1YEiOhVSLu1RX2ZM0Vg8CEIjPP3iBE
	UqX0Edd14V2pZy6FFVBRoeb+eyJ1375DWGKQBrJa56y5J/syJT/67VuPewXg7YWViak=
X-Gm-Gg: AZFdTZfo5c+ztCv0iI6X2MM7AusAdUBkrFdDFFJsw+pD4h8Tj9Hd9zDk2EI2OruGeWt
	dfWor6ukiP2o5n8EkIgQ7vcP2NMer5Gr4ZzFl697GXWGwE5nu2iAigzUf8vcjb//mswLPiCCet6
	+pu+vYpzMWrnY/AvXe2C6VENQVR1aXm6xpjLk82DTMSlKauPl6569iqdmGxUjk4DM6Vm7ti8A24
	yqtAJuv+LHAwp7g/ctCjFtHuKR2MTWUVGOfHoRfDY6z5VhSdwrDnwSP0k6OVKK7WjcRlSk3ICLP
	tng6JhDxnYtEbi0MB11vs/xvHFuUchOjTyGYf88hrsFLedeAQC5lXNSA1Yw4IfW8cDfv1hwfqTh
	CU0ucz9aHrjDkaJMqo35Br6oMFkr+Ddk1VGAFu+VIQ9mNfjBkoJQqBsnDsCxas5i6yDvWkEc1YK
	ryjbDRYyK6ryGWpsXNgzFlOvlf0KGb5USZQUv9mdCA96uyQF44lPnJOhjUh7vcYKMBR//lCQ8UR
	26nR8HdAi6FEm5hMxsa+U57oGnOUtzpqkUttKmyVxWUqlHlII3wsAfIAq9uj1HsbqXV7dQKYCAo
	hkJ2offhfWbjCshjgLnBu8s442j1ZlyKCCOtANVnjOxoIRvS09AhUx4jIr5yWFyBYlzoFsrLtkl
	PLqMf2IsYewuJPQ81BTmH6Jm08A8tqWW/H7k6XQ==
X-Received: by 2002:a05:600c:e551:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bdb2590182mr79316745e9.27.1797841223733;
        Mon, 21 Dec 2026 00:20:23 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm161615845e9.4.2026.12.21.00.20.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:20:23 -0800 (PST)
Date: Mon, 21 Dec 2026 09:20:21 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Stephen Boyd <sboyd@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev, linux-clk@vger.kernel.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] pmdomain: sunxi: Add Allwinner A733 MSI-Lite power
 domain driver
Message-ID: <ayjgGTXc-0aznhDa@monoceros>
References: <20261220222937.3460442-1-alastair@d-silva.org>
 <20261220222937.3460442-4-alastair@d-silva.org>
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
	protocol="application/pgp-signature"; boundary="vwg3urcuurkxt35l"
Content-Disposition: inline
In-Reply-To: <20261220222937.3460442-4-alastair@d-silva.org>


--vwg3urcuurkxt35l
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/4] pmdomain: sunxi: Add Allwinner A733 MSI-Lite power
 domain driver
MIME-Version: 1.0

Hello,

On Mon, Dec 21, 2026 at 09:29:36AM +1100, Alastair D'Silva wrote:
> +#include <linux/mod_devicetable.h>
> +[...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h> as that introduces many
definitions (and thus build dependencies) that you don't need in this
driver. <linux/platform_device.h> already provides of_device_id, so you
can just drop <linux/mod_devicetable.h>.

> [...]
> +static const struct of_device_id sun60i_msi_lite_of_match[] = {
> +	{ .compatible = "allwinner,sun60i-a733-msi-lite" },
> +	{}

Most of these structs use { } instead of {}.

> +};
> +
> +static struct platform_driver sun60i_msi_lite_driver = {
> +	.probe = sun60i_msi_lite_probe,
> +	.driver = {
> +		.name = "sun60i-msi-lite",
> +		.of_match_table = sun60i_msi_lite_of_match,
> +		/* Power domains cannot be removed if in use. */

Is that something that the subsystem should enforce without every driver
having to set this flag? Is this a good enough excuse not to have a
.remove() callback?

> +		.suppress_bind_attrs = true,
> +	},
> +};
> +builtin_platform_driver(sun60i_msi_lite_driver);

--vwg3urcuurkxt35l
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso4UEACgkQj4D7WH0S
/k4ouwf+NCNTlsNUekQJK0XNHRYgAQMR+37mQ578y3n6hcNA8pvK0iX2//dzATzY
86bD+jKlCwJ6a/oNamm1qbUiXPoFDBOSe7344T8F9Ciak0X9xSVJsbIHrxiTM99U
6mDOwYINhf2EbpLbq0fXrDT9mwmoqIsn8MmJoIP48tqHSMi6YyOT+n+Nr/VPJtaU
3s7lzoTqsBoiHMfzQdi5s8k609gRJif5EjYQd1wSltWuBnZ+h62z25OtAL0178JU
Wx2xVTKaLwfVwo7Wsbg/1nSBzzJDuvgjVzs/BbhoJVqwtZbv1iS+3K5vvUjDa7EI
KOzJnYYEE7aAGeL+bVxzfOaML7dOKw==
=3obn
-----END PGP SIGNATURE-----

--vwg3urcuurkxt35l--
