Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796511502;
	b=vtNrnV4dNIHj03ncoMfd1+C1o+nvetaAulSLNHzSbb/tW88rH/WNn7dEOSvb4MIyE1lj
	 lHUqqa19HAA4UnwRffi2bBHXLQq8h65BVDwtsbBVisvNUwwf6BdiRInCPOnZbQQRwJHHq
	 JcqVEmvKuPOis1M0nSpdvjgtlt/6ZQzPmt6gCCJtqP4nUDsfT1XP0fN+Hm74FWV81glQ5
	 2UePPntLGuozxvWN/ieVIlKw+9DL6BXYFV461qBWP23jbvctSVKItvJnceWlESpQWYIHA
	 y+4CFndX4U/V/f6C29VKjeicYN5vVEhSOYVR8szUwzuK90L9u5FQT31YUWzxZKVRc6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511502;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=BACZBGCOCHjk+cXUROcvRzTZsEDGe3GuKvwpmqXyxCc=;
	b=IqRxEaOQ58IDnjmMFEvV6RKOPrud6QQx1LCmxXR7hp3ks7dAZVuOO58I6fR1PGR0XwjB
	 EVNdPB3J1mtlgSLgErDW0CEDBkitWfKr+vKGffkX1O2R439EyMavo+gBRA1R5ogFPJ9Nk
	 uk14Q3M0gVWwu82mQ5USGIFSg7oz0qAmc+NqDKwgoFx1Ys3h6GO1F+pp5kf9HxfV4sOmC
	 nJkno8xxKwEUVvD3IMF6p/qdxcUpZ8R4eNJB9IcIuilkSHE8Pp8XRa8XSU7J4d13Smb63
	 5bsXVLYWaQwpBExgR8sx1jx1iqyptOQkgi/HbHQUc3wX1KlyP7+PU2tbtuWrbg/toww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=QQrvOxLe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF00F606A31F
	for <linux-pm@vger.kernel.org>; Sat,  5 Dec 2026 22:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF00F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=QQrvOxLe
ARC-Seal: i=1; a=rsa-sha256; t=1796511470; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=d//nTZL9JoN4Wk+M4Is0ub+vqag4+HAPYx1DrHdVi9hV5kSa10FFffPXfhhU64JjRjfQnDVZwzrwO4SXmiX0DOAhBRdNWyesVs4T/LFXmUo4MBE/8Acxw7+bBqEqF6IHDcNvLN8i7z5Sumjz1MPyWL+e6rxdItrYZTci0CcnIsQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796511470; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=BACZBGCOCHjk+cXUROcvRzTZsEDGe3GuKvwpmqXyxCc=; 
	b=Fi9IWPiRk05LSOnOQrozlXt5qkhrpWYvZ211+5bxSOdB3CzLacj85GqReuVo9BCWD0gpP5AYvqGKQJjJ0FHJiuicyHo5m3SxKqLWGgm+qKuE24pjr9kf1Vkyo3BC8yGWE5N9HjXHSjmmFJ4RJyjbvSQqfFeYuSp52sRfxU5Qdv0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=QQrvOxLeUgupldD+3+QuTt1+AJul695cXnt3cBhOK3hjF1FwLbp8QuNIbewtzbjB78v1Njzfji4tsGLq1hNDKJ0J1C/4etn6Z9gCsT5i4wi6nUGGx2O3S3HDLWlXoD2USnHAQUenMs7gzRc6jxBRkhN9SpLd+UpTio+ZafasfeU=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=BACZBGCOCHjk+cXUROcvRzTZsEDGe3GuKvwpmqXyxCc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796511468598379.47217586996044;
	Sat, 5 Dec 2026 14:57:48 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id E196318205E; Sat, 05 Dec 2026 23:57:44 +0100 (CET)
Date: Sat, 5 Dec 2026 23:57:44 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: nikita.shubin@maquefel.me, arnd@arndb.de, vkoul@kernel.org, 
	linux@roeck-us.net, alexandre.belloni@bootlin.com, fkan@apm.com, 
	linux-pm@vger.kernel.org, liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH 3/4] power: reset: ocelot: Unregister the restart handler
 on removal
Message-ID: <axSWzWBdtNS1sV9p@venus>
References: <20261129094744.1691778-1-202300460064@mail.sdu.edu.cn>
 <20261129094744.1691778-4-202300460064@mail.sdu.edu.cn>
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
	protocol="application/pgp-signature"; boundary="5ygpfl6g4n7u2xir"
Content-Disposition: inline
In-Reply-To: <20261129094744.1691778-4-202300460064@mail.sdu.edu.cn>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.487.71
X-ZohoMailClient: External


--5ygpfl6g4n7u2xir
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 3/4] power: reset: ocelot: Unregister the restart handler
 on removal
MIME-Version: 1.0

Hi,

On Sun, Nov 29, 2026 at 05:47:43PM +0800, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>=20
> The restart handler is embedded in the device-managed reset context.
> Unregister it on removal so the restart notifier chain no longer
> references the context when devres frees it.
>=20
> This issue was found by our static analysis tool under development.
>=20
> Fixes: 6ab739bc1d00 ("power: reset: Add a driver for the Microsemi Ocelot=
 reset")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---

I queued a different fix, which was sent before this one.

Greetings,

-- Sebastian

>  drivers/power/reset/ocelot-reset.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>=20
> diff --git a/drivers/power/reset/ocelot-reset.c b/drivers/power/reset/oce=
lot-reset.c
> index 0acfa63b6b5d..4f0010994940 100644
> --- a/drivers/power/reset/ocelot-reset.c
> +++ b/drivers/power/reset/ocelot-reset.c
> @@ -87,6 +87,7 @@ static int ocelot_reset_probe(struct platform_device *p=
dev)
>  		return PTR_ERR(ctx->cpu_ctrl);
>  	}
> =20
> +	platform_set_drvdata(pdev, ctx);
>  	ctx->restart_handler.notifier_call =3D ocelot_restart_handle;
>  	ctx->restart_handler.priority =3D 192;
>  	err =3D register_restart_handler(&ctx->restart_handler);
> @@ -96,6 +97,13 @@ static int ocelot_reset_probe(struct platform_device *=
pdev)
>  	return err;
>  }
> =20
> +static void ocelot_reset_remove(struct platform_device *pdev)
> +{
> +	struct ocelot_reset_context *ctx =3D platform_get_drvdata(pdev);
> +
> +	unregister_restart_handler(&ctx->restart_handler);
> +}
> +
>  static const struct reset_props reset_props_jaguar2 =3D {
>  	.syscon		 =3D "mscc,ocelot-cpu-syscon",
>  	.protect_reg     =3D 0x20,
> @@ -143,6 +151,7 @@ static const struct of_device_id ocelot_reset_of_matc=
h[] =3D {
> =20
>  static struct platform_driver ocelot_reset_driver =3D {
>  	.probe =3D ocelot_reset_probe,
> +	.remove =3D ocelot_reset_remove,
>  	.driver =3D {
>  		.name =3D "ocelot-chip-reset",
>  		.of_match_table =3D ocelot_reset_of_match,
>=20
> --=20
> 2.43.0
>=20
>=20

--5ygpfl6g4n7u2xir
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsUlugACgkQ2O7X88g7
+pqGpQ//bx2Iozwhvn1owM0sYVIQfzQZcjwyn3okS0bd+U7DmsdiERSLuxDX7ewn
NpYc9HE+pmVL0eUUrsKZJo4QQQWCLC9Dn9PmFgpGhcTqm0SdK1to+ljNq1A+v//U
Zr/u+9/GqABOW36/4tSo8YbmuHWHIdIXJChcqSCJkBa9gJLKhaj8/Ja9GHgjnIKq
kmpt+0994dMjMuW9hpXFBaUXUEm6SWz6n4MTdRO/4D3hj47BTbCZWxJr9/R4DB7i
3kK3vApvhuhRyKo69UDWSvnf1ENubmCTUDy8zqSfgqP15BXWcbgpAw7sZxgyfxkx
y9tENdNUwwEAnbeTL4XwensK17CkzXukfpFDgzgeQ1KgLxD74AB8vwXiPvu9TpzR
haOF7D3r3d5RbJUZ13SWBYsESt0WzjVfbe54axwJ7EXsNK61sGbLRSBl9vDyLd/G
+6dGRbOqCNGrZZE1tU0vw1TFNojo6KT4wPdxdnZ1lYrEKAFcs3lpXz4/ivF/lq9k
55q+Mj14rDstndpZvB85BhGAIM/AUJD3hjU7Ln7PH1vUz/z07bNTKVuX2u87LiSo
5rd3T2ZgsGpUJ0AuUJhm+P3wx9LbWLPqSuEvkmE2N/PHaitLUqFvoHCeQsadfMXw
5Ji8KgGmUaOUD+o2VQSotqOR+Ehz1WL+yoQwGUSRPGBsFu2RWTs=
=MbuN
-----END PGP SIGNATURE-----

--5ygpfl6g4n7u2xir--
