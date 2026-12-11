Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006754;
	b=B0rDADLFmLEpjXzLtvKQqbe4OqS43Aqw1H7aAJDlX7EuHPF1pYH3JsqZibp40ahsSBf+
	 +N5CzX99uODGg15RM03ic44klXLSWLhlslsZynY3jTIcV3LHWw8qY3FLQPb0iecnN2140
	 JHmv0U1hNxpudmz0HUgA/Bj4QVt1r1IzMb7LgDRayqrmlPXqBiGd6q5hEvCV0wxit6wKY
	 bymWK0hAUQm9vVoq1J0VubPupeHqlQUlDr0lrA7FrVlWABqbCcbOf8TXkHVkCOxPgca3k
	 BuAz0DOjrEb7LZWxpkiqeyE8n06CchnG13rzvy8972wH0J2XzXmhnNLwMagVD+QuNRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=SH18uoKwhi/hrRjz70EIy97IzZgJsKk6vrDlOmmu2bk=;
	b=MSFxYikb/MSRQKXEQMymPYOFcRTpcOjpV/9UBkcGzokcP15lGDYhoM1/HjP0C3BVPrrh
	 v+V8J6OURfN8zcTMwY7vR55d2ZaQYmlKI+7gaf68GABShIfHgEuFmTSaEWGoprngF25UF
	 C1AeKuKs1izp/e17m7bfPQz2f2KlJmFclvxpw1GUroBVXJM0fWAKT0Zs97AQ8dH9V8w7j
	 agC+MgDXd1z7KQzJETIOWltZ0jHhuDKWev6cFsx9d8+N4OMCD05Pf3VS9B0jlmSus7neA
	 OSBgBX5CnkOYQWrGNstJEBNkxhA4NC8dzTdoKXrCk/80LJpwgUfYJH6AJQhaCYa/+hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9WXSi15;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C557606A31A
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 16:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C557606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9WXSi15
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so8818755e9.3
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 08:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006753; x=1797611553; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SH18uoKwhi/hrRjz70EIy97IzZgJsKk6vrDlOmmu2bk=;
        b=V9WXSi15gjtw+wruIeboueFhABoHDGFjwl19kVy2lopMWmqE8L/CTziQDmCyf+g0cX
         QavzEO3X3tC8k9Q4JBfnueWJfbIhgpxNkF1BNxtyvSCUvu0ElLY2m7f9Htd21i+MC/qU
         ymRFtFQGR82YgVrvrBr9tiB5zSsUrVeEgnHNxMO8aJsy3HM4frzaVOOYXTuOi9dYeF0U
         TmTp+9H7hin36NwW1KvVsVtMW0sNWfPiX+NbmOPpnmldwew7BCGSzDah4Ds4L+LTIdOA
         cU92tk+7jCh3Ld31VFF5h64lhMU/RpGldMfhuSjewbOGUrXLY2uM/Y7h+ra7O2He4R8d
         F+Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006753; x=1797611553;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SH18uoKwhi/hrRjz70EIy97IzZgJsKk6vrDlOmmu2bk=;
        b=KRO89a5UDI6DT5g1BSwRBcYkzQsHc+99lvtkq051gySM6fUsbAgqPGuaRBiRr7VbU+
         PgY/UJoGXj9G/LK//vplgrjg616mrYyILQQUxtwGr1nxdwt5vkNaYtn5H2fWReOo5vhi
         7fVz/BcLMeMy7yERUL+iAuOGmbZ9xJFuC1Hd2XOz2y9INN4gfUelGI9+IIe/lBBdATxd
         NEegDg7ombrBKh7IFwDf9AYYP2DXxpk60RfzU7Y4cUklYhQ+qJZqIo9gwtJs8vgXsRhi
         9WzYHOc08oCQA9dOdNDgX1fqACVDc9C7nYFwXAUEnFCG5ZEOfKQ30SG6jtTzohrHOgZS
         UBEQ==
X-Forwarded-Encrypted: i=1; AL+hErFh78ibTvoxRlZkD/xBuEzQ4+dNsF79eZZVdlCGWdTxzuckasXUO4tmupc6nZcAD23blQkjJYTfUg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+VhOcAYYmRSLsRDbkGeHNsmutDPAK6rFauafLRwIOz1hcRi/1q
	xUm+ljl3ucO24P51go9YMJXjWEZkphCT5L5nKmo42aWRTv+oLybp/hay
X-Gm-Gg: AZFdTZdf1ZuWrNSDcdAsdnxYXmFhmyl0QoBQvqaGPZZuUj2umxoPLJKnagtxMjtuP5I
	jC6FqXp4QAGHWsiEFTjv6XTVIG5EZpTn3sU+JQJAfHPkSU8spjorWTVeTy2Fahfq2MiTRGvftQC
	W308FMaHGCsNbtb2hXxoAsuzJmrS7+lu+VwMqXs858/+FR5hpzm5+n4+uZvcaqespDPzdxQJco8
	3j5rvw7zu1Sx1lwNazsveeJSAFu6yGjhRoJOGj0t5lCNNXBBh5Dev6p0CmUxAtRNpYuTHn5Zg1A
	LiX6335nnqPWyHU6HlMPip/4F3MaVZYsmwwVsIH9Y0q/M9ASvvMk0XTgjwCn7g+Vq+WUD/L7YLi
	oAD+jYN/WJNfomAvsOnbuRCEf4dX8BN0XvT/H/3uMRUqf5hsJ9Bi9cSF985MJe3EQecT8ZNvHWo
	2BkQbhTCrFepitatcbBYMhO2GycKQUHhKs7DkAtzig+afbn5KH6cSuUwXbjphy0MoqB98yjGxZA
	xMBdRtnRc8drKu7hrqmVbYVIskP5GLIpsIBeaeMNUpRImWGNyoC+xs6RDeL7wQ1tFcYiY/a9EAO
	AV0zuPy6TfjnM6AH+ChBsC4NHlgAa6cFsuEHH19bjTZ4cWxdycc0x/Y+HGvy1pxxx1YnicFt4ak
	NrIkHkgU5whBSq652VFk0ymnRY+lPr9YsT6F8kztFsbteQ32Nhah7/GWdNM2S3AjZe5J0ECiuTI
	LiAdw5ZcxAGiw7mSvNaLQhLlhAyj4X+0P4CvZu769wPzgs6S6oDGB8uIzKHj+MBwPbuHDTcsibi
	eVl4OOYhoiiZQmcDqSRXfHPIxT8FgQ6Eg4kJmh4g2r09cZGdsRB9y17
X-Received: by 2002:a05:600c:1384:b0:4bb:b0d8:333c with SMTP id 5b1f17b1804b1-4bc27a404c2mr64035885e9.31.1797006752786;
        Fri, 11 Dec 2026 08:32:32 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm88305175e9.8.2026.12.11.08.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:32:32 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: ulfh@kernel.org, Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: wens@kernel.org, samuel@sholland.org, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject:
 Re: [PATCH 2/2] pmdomain: sunxi: Unregister PCK-600 domains on driver removal
Date: Fri, 11 Dec 2026 17:32:31 +0100
Message-ID: <A7lPVBskS8Ot_K06WBJg4g@gmail.com>
In-Reply-To: <20261211092003.1138803-3-202300460064@mail.sdu.edu.cn>
References:
 <20261211092003.1138803-1-202300460064@mail.sdu.edu.cn>
 <20261211092003.1138803-3-202300460064@mail.sdu.edu.cn>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne petek, 11. december 2026 ob 10:20:03 Srednjeevropski standardni =C4=8Da=
s je Tian Xuechen napisal(a):
> The PCK-600 driver leaves its OF provider and power domains registered
> on module unload. Delete the provider and remove the domains before
> their managed storage is released.
>=20
> We found this issue with a static analyzer we are developing to track
> memory objects that escape to kernel frameworks.
>=20
> Fixes: 76e4310115ca ("pmdomain: sunxi: add driver for Allwinner A523's PC=
K-600 power controller")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/pmdomain/sunxi/sun55i-pck600.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>=20
> diff --git a/drivers/pmdomain/sunxi/sun55i-pck600.c b/drivers/pmdomain/su=
nxi/sun55i-pck600.c
> index 81c3b18a38a4..781ed91369c6 100644
> --- a/drivers/pmdomain/sunxi/sun55i-pck600.c
> +++ b/drivers/pmdomain/sunxi/sun55i-pck600.c
> @@ -202,6 +202,17 @@ static int sunxi_pck600_probe(struct platform_device=
 *pdev)
>  	return ret;
>  }
> =20
> +static void sunxi_pck600_remove(struct platform_device *pdev)
> +{
> +	struct sunxi_pck600 *pck =3D platform_get_drvdata(pdev);
> +	struct genpd_onecell_data *genpds =3D &pck->genpd_data;
> +	int i;
> +
> +	of_genpd_del_provider(pdev->dev.of_node);
> +	for (i =3D genpds->num_domains - 1; i >=3D 0; i--)
> +		pm_genpd_remove(genpds->domains[i]);
> +}
> +
>  static const struct sunxi_pck600_pd_desc sun55i_a523_pck600_pds[] =3D {
>  	{ "VE", }, { "GPU", }, { "VI", }, { "VO0", }, { "VO1", },
>  	{ "DE", }, { "NAND", }, { "PCIE", },
> @@ -256,6 +267,7 @@ MODULE_DEVICE_TABLE(of, sunxi_pck600_of_match);
> =20
>  static struct platform_driver sunxi_pck600_driver =3D {
>  	.probe =3D sunxi_pck600_probe,
> +	.remove =3D sunxi_pck600_remove,
>  	.driver =3D {
>  		.name   =3D "sunxi-pck-600",
>  		.of_match_table =3D sunxi_pck600_of_match,
>=20




