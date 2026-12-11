Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006728;
	b=B3hf6XqwkzrTrVcb/8ZMuX7lwNUyl01X7f6suLxKOj0qTu9cOr3u0Ch0yEzPObrRSTwN
	 5qIYljoOklcMjQbtVbgklsT+3T5XLizsVsxFBm3jqn8MyGipX1ON9WpgxnQnqwTziN5U+
	 HNCK7pv3vkU1lPScU6GLntEmG0MZECn6hHJa8Ykyp8W4wpwyuGPV0yS9aa7JYkGjvMcPy
	 84x067EAiFR41hWJB7VznUl8rQaIXHdszGfV1oUB54og9QTlvrfatZjl3Q6tHhQmAHU7V
	 F3dPBgHKMmxw+UmpmTxpV1xHLdfyutHlraqCP4u1VQwEfTIl6XKBzFySODQLZ9x4ZEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=SmYCKdPG4CWhYLPvPSNULo30+Mhrp+oN+Xi11CUHBlk=;
	b=akwAPPxNe5OZFs1Wd2QIZ/+Q6MbYTTUv6OEP6LowpXuwhBTtljD30E9Qogxvog6AQIiy
	 Hjw4QkuTZP8n6W0zjpOWHJB//sHQUSy0hYHaFzYDY7HZf7MFd41k6wNXpHBxpHINVkAA6
	 +FrPo/dBWGPNrmSzGVGPhtvwuYdZRCHvqFaBHeLbzTw0LySs4qHqn8dn/fvzK1d63N4/K
	 nzCRmMYGVg3vO5W3W8Z+swQynD6E5sA9Mqw6xNmD7HhZtNaEK7BaaKQk+dCM8rLwCz8GU
	 jaeJyJXA/KFvGJu9yYebskptlrAD5q2RCSliKSTtnnGm8XMrcdT8UP+4Noqs2kWmrkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpXHh7Ws;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1542606A31D
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 16:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1542606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpXHh7Ws
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5336a723adso146134266b.2
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 08:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006726; x=1797611526; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SmYCKdPG4CWhYLPvPSNULo30+Mhrp+oN+Xi11CUHBlk=;
        b=fpXHh7WsB7jkCBPK7+6a7JY//0AEdKnF8wlqMdFYYKkS3t+ff5wv3T3n95KRMyxoiK
         1qC+sgzK+tbryFpaHZL7cGE2HqCl1UvAgBo0iOg77xzO1d+A0PRyEdyVcxsE2yuaPgy6
         q8nIGsxIKS3+MMqVMz+zY1QYrVWNg7zo7wO3kjEuGiQ3wkR9M4p9K8hAdTKJ8rkyHDw1
         DotCNcTtOMZulZubI035cZaMkecdOLnL6Txxi3EZi7WSWRR8nxPerwxscevTffEJg9f6
         NtjCWZFoIyzIlixbSIkjJw/aeKzP+FT82EFbHuZBsKe6Tf6zROBD4VRzRDsxzu8VQ5v/
         zdqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006726; x=1797611526;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SmYCKdPG4CWhYLPvPSNULo30+Mhrp+oN+Xi11CUHBlk=;
        b=Mnil5dUIGWuJ1h3oAYsttyVw1TIYd3DK4JCTN+fK69YClfkmr8rgExPYvQCvvtBdfV
         kbT9h3mzCpPisORfQM59xJBZGeSxgqgtwp52ak63BlDSvqMHOHxvI4B8jY703Vd4h9JK
         4eAGmbtQBv4VMV5h+tkG9VjeTSPKqh17sQecrWq3y3k6SYiOkVq4EaprlTvUE266mjuh
         VtgiUkoqva9BU8Zl6uqk93CysdriRn802zsoAdOu/Owh4Uiw+H6h6Ufyc5Zxmk/YhLyF
         YemmvfAPMCraHc/Hw6y7dQzMgwOf6Bjlqviw0YpVJkRjZyj7mPQPyjjIkGQlOUPLh+eW
         UBIw==
X-Forwarded-Encrypted: i=1; AL+hErHYqljgE065pDlWHV6eyG5GbbCvtbdop+rSHPx7EK1aKjDvF82fk639YlIFS+mKdEjMVKv9ZTQoTA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+6SyLaXPCufaofiwNvWMJVKIiHYpKlrNP+/JfuMejJHXVUZ4GW
	waoldBbkefcOTdPtT5QYhtn48KSZr5TrEl1q8Q8QRyiOfP5Fp9BNbeolN5Iy74MpIv0=
X-Gm-Gg: AZFdTZdegckroMbrTavwpqnJY2QsuWS6WptY3MM1d+XONyjsth/OqvP6HUx0TwLE1Zi
	VkAjhi2naXkIvIPifb1RjfBcIOBxHhndJzBvdrqI/jkQqaPw3yVIhGeZLeu48qEsQ/qKkOh5kFd
	Ngg7ydg9i5d1yIj2hYEDlIdA1iY2uNYY6S7lq6ExNshitTDC1hFExdWOL/o/MDfNmVypEZPzpse
	FbWE1+szZFhxRD9k3O3RP7RFFOscAuprPWg/EhhFp685ac/nVlMxO4pAeJ8KdbI4BJDkb9Uca/b
	LOFaJtr49o6aqc4kgCZKDugVC5GbEe0Z4VcVvGFCGRUbN4HsNEmp6t4Cnq6OOysiNGGeOt1J5UE
	TCdvoxtyeRhCXfkoaA7ldQtIbWZIDH8X/I+/T+84ffqS9IQNqbujwZXkQfQpHfAaqFWvt1sz5gi
	9nnYCeY5c7m6isnF9AYrWCfWS8pUDgCOnI27dqH7PePGyPdLbkxqf+oUbv3m1v9OFHKAhsvCqd8
	Jnc+7RY23ygxyVSTDY3VQrJxANqyw656mw17WxaCyy2+Hu+FmUaC2B54xStmjza+lBdmOQ1VZUv
	G0lyeo8uIxiojlZcQJsj/7w0VEGdmjNnhs5Tc0pLio6O0/JzHROgo84dK6mofWsIS+6zUzd0EBj
	a1z4GYNFSx1IIHJWIHRZrNHjTIoPqFEX4d+6JQH3E+YCFZs9dzin+OLCPtxSpno2KmbyWUkCZ8A
	yY0Qy1IQ8GGAWpq/LVAvZxZ+gGGvMOMjkBmgzuJL/SHrO50DPF6mnGqhm9knx6FMXcOy0BTtP3T
	wgkLHKM04N46guuFuFMw1zWhmUQib9NRnbi3NFEEJz3lUU9U3bddDB9
X-Received: by 2002:a17:907:940f:b0:c52:6163:706f with SMTP id a640c23a62f3a-c55d1546c01mr229291066b.45.1797006725909;
        Fri, 11 Dec 2026 08:32:05 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a242sm6586804f8f.25.2026.12.11.08.32.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:32:05 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: ulfh@kernel.org, linux-sunxi@lists.linux.dev
Cc: wens@kernel.org, samuel@sholland.org, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 Tian Xuechen <202300460064@mail.sdu.edu.cn>
Subject:
 Re: [PATCH 1/2] pmdomain: sunxi: Unregister H6 PPU domains on driver removal
Date: Fri, 11 Dec 2026 17:32:04 +0100
Message-ID: <UVXsH-8lRsGsmQRbBvwBiA@gmail.com>
In-Reply-To: <20261211092003.1138803-2-202300460064@mail.sdu.edu.cn>
References:
 <20261211092003.1138803-1-202300460064@mail.sdu.edu.cn>
 <20261211092003.1138803-2-202300460064@mail.sdu.edu.cn>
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

Dne petek, 11. december 2026 ob 10:20:02 Srednjeevropski standardni =C4=8Da=
s je Tian Xuechen napisal(a):
> Unloading the H6 PPU driver leaves its OF provider and power domains
> registered after their backing storage is freed. Delete the provider and
> remove the domains before releasing the device resources.
>=20
> We found this issue with a static analyzer we are developing to track
> memory objects that escape to kernel frameworks.
>=20
> Fixes: ca677196a91f ("pmdomain: sunxi: add H6 PRCM PPU driver")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>=20
> diff --git a/drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c b/drivers/pmdoma=
in/sunxi/sun50i-h6-prcm-ppu.c
> index cde5a27e0809..ed9d0fd4049c 100644
> --- a/drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c
> +++ b/drivers/pmdomain/sunxi/sun50i-h6-prcm-ppu.c
> @@ -182,6 +182,16 @@ static int sun50i_h6_ppu_probe(struct platform_devic=
e *pdev)
>  	return ret;
>  }
> =20
> +static void sun50i_h6_ppu_remove(struct platform_device *pdev)
> +{
> +	struct genpd_onecell_data *ppu =3D platform_get_drvdata(pdev);
> +	int i;
> +
> +	of_genpd_del_provider(pdev->dev.of_node);
> +	for (i =3D ppu->num_domains - 1; i >=3D 0; i--)
> +		pm_genpd_remove(ppu->domains[i]);
> +}
> +
>  static const struct of_device_id sun50i_h6_ppu_of_match[] =3D {
>  	{ .compatible	=3D "allwinner,sun50i-h6-prcm-ppu",
>  	  .data		=3D &sun50i_h6_ppu_data },
> @@ -193,6 +203,7 @@ MODULE_DEVICE_TABLE(of, sun50i_h6_ppu_of_match);
> =20
>  static struct platform_driver sun50i_h6_ppu_driver =3D {
>  	.probe	=3D sun50i_h6_ppu_probe,
> +	.remove	=3D sun50i_h6_ppu_remove,
>  	.driver	=3D {
>  		.name			=3D "sun50i-h6-prcm-ppu",
>  		.of_match_table		=3D sun50i_h6_ppu_of_match,
>=20
>=20




