Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309313;
	b=Zhd1oyn+6uWF85rQCVY7TidQEnrY5qAwj/uErwHXlyWRF1ToR/0rL6Kg+ZSw1ShP/NJe
	 6azbiyjzqcnpJm1MhxLF+sUm9PI0PhqSR/FqdCaIHmleRhTqdodMSrc2ZyychnAlFH4LU
	 iNXg1fTSfz/J+VBxMq6pKOhIF5CoBlQNHHGwuqia9Su3ECUs3PSHIkV05tFaw6mswkPj4
	 W61adF6d3REouxkhpSKt9G27DPkxOwb0Ce2OT5g+WXS71Qng0rCjJNQry1cf+JsfOWS2z
	 GCGXkDuKiKrbcTjkrVr+yyD7NiIlDuKv7HJjBMxQhRuN3ORf8CuuHE+BCxtVMUtqqtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309313;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:References:In-Reply-To;
	bh=7B7vbgZVghxi3oFVwsDWtjhXXwZq9hN/hWW9Toc/z5M=;
	b=lMKbcPRDUAb9XpO4NQC17yQQrXBYtOfOoghOGTiSgoATv3ZIKiFvgwaMj1pVXefdaRTE
	 Gg5xlxkxovnXqNdM8mQO/GguzXDYYdF6aOgLM/hQVpudaGpastbF13eUoZO0vwzkgIdYb
	 pHNjgnWe5QHgzkgE28U5rstTxRZWS34oc41nXgnd2PepZXzZ2mNhWppsbugAOwM2T5Cji
	 pfBWN/4J1ZX2t/SA1VKUPsK05+GnlB9IAIJGlC/rdZxUalHuGwY9ZLs6W1jkZa50tK4Qy
	 rvnjdNISbDW3pomUvGLWYEdqZI4FMROs8w3N3PY4CC20OqYlliuqcMDgNr6uylfixKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b="VRUxvJ/g";
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0641606A32C;
	Thu,  3 Dec 2026 14:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0641606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=VRUxvJ/g
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id 2F46988890;
	Thu, 03 Dec 2026 15:48:24 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y_0AawlAWmcZ; Thu,  3 Dec 2026 15:48:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1796309303; bh=5xg7EPjSZv2YZkk4kS7bSaBgMXAxlD5a/hRY2SpYC4c=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To;
	b=VRUxvJ/gqQTmxHcsblrLQhPHFXYOh2W6Zws6aU04Rl1B+ryZ6+W/IOzkcl6GgqqbA
	 xsU5PZBjQxAHlQXJ4JZn6s/2ia4uMXAmdY7RCrzxQr0qEtT5c5A5RjwtHVMS7x1ywQ
	 UNN2hxZ0A1H21pyAc0eGKrmY2y9hzdGd6xB/Kw63IPncwoG8sqjPZMhsn9w3pEWpP+
	 szLNUx6BvIEg7z55q/aYbHvTYyTryVkvpIqXIeL9LcguQGb9ekmkhHPUfZ7NmfWtu+
	 wgFGvrUhgIXH3a8Z5LQi+FWmzUyX0vlo0+FfnitGzAhs0Y4Lf/E/kaJFNLZTNdcqtL
	 /FxDGfQVOStrQ==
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
Date: Thu, 03 Dec 2026 20:18:09 +0530
Message-Id: <DNB6HZHKN3UZ.2V8RILP5J8MIQ@disroot.org>
Cc: <linux-pm@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Krzysztof Kozlowski" <krzk@kernel.org>,
 "Yassine Oudjana" <y.oudjana@protonmail.com>
Subject: Re: [PATCH v2 2/3] power: supply: s2mu005-battery: make the alert
 interrupt optional
From: "Kaustabh Chakraborty" <kauschluss@disroot.org>
To: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>, "Sebastian
 Reichel" <sre@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Kaustabh Chakraborty" <kauschluss@disroot.org>
References: <20261128-s2mu106-fg-v2-0-2c3142e05aaf@gmail.com>
 <20261128-s2mu106-fg-v2-2-2c3142e05aaf@gmail.com>
In-Reply-To: <20261128-s2mu106-fg-v2-2-2c3142e05aaf@gmail.com>

On 2026-11-28 01:32 +03:00, Adil H=C3=BCsrev Tepe wrote:
> The driver unconditionally requests the fuel-gauge alert interrupt and
> fails to probe if the board does not wire it. Not all boards route the
> alert line (for example the Samsung Galaxy XCover5), so only request the
> interrupt when one is present; the gauge is otherwise polled on demand.
>
> Signed-off-by: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>
> ---
>  drivers/power/supply/s2mu005-battery.c | 12 +++++++-----
>  1 file changed, 7 insertions(+), 5 deletions(-)

Reviewed-by: Kaustabh Chakraborty <kauschluss@disroot.org>

> diff --git a/drivers/power/supply/s2mu005-battery.c b/drivers/power/suppl=
y/s2mu005-battery.c
> index a76154e5a09..9798a62ffec 100644
> --- a/drivers/power/supply/s2mu005-battery.c
> +++ b/drivers/power/supply/s2mu005-battery.c
> @@ -273,11 +273,13 @@ static int s2mu005_fg_i2c_probe(struct i2c_client *=
client)
>  		return dev_err_probe(dev, PTR_ERR(priv->psy),
>  				     "failed to register power supply subsystem\n");
> =20
> -	ret =3D devm_request_threaded_irq(priv->dev, client->irq, NULL,
> -					s2mu005_handle_irq, IRQF_ONESHOT,
> -					psy_desc->name, priv);
> -	if (ret)
> -		return dev_err_probe(dev, ret, "failed to request IRQ\n");
> +	if (client->irq > 0) {
> +		ret =3D devm_request_threaded_irq(priv->dev, client->irq, NULL,
> +						s2mu005_handle_irq, IRQF_ONESHOT,
> +						psy_desc->name, priv);
> +		if (ret)
> +			return dev_err_probe(dev, ret, "failed to request IRQ\n");
> +	}
> =20
>  	return 0;
>  }

