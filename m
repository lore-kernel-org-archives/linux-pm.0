Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796511475;
	b=3UmJyX65BHZDCjW1y8Liohb4B5KBzgnpcCZQOUnXwP1/a8y1LjSVw9E9R7RKe7ujYY4f
	 0ZN2dorPMt3i4k6rscWJ5FHqz22qJme7Teyk49yykQggj6hETqeYPQbg21a5b1vl9Qb8z
	 NYcJvHvVGcWqLESef5YtXccuxSyvg4ecJHHMJTzB6+vfmZuYC8QohgtVy8bqD9+jNwDrL
	 c9CsWOH3UBDTafF0N2HUwGde3Uqdr43Yc+rBZegpityuxJ5hNUNiwdb3S2HZ7hjYArxtn
	 QpZxL1sTlXyckxWuSeFsU/+hTp5aweRzL10M+n56WhtL8xWH4/gCsCL+WpzdRdkInLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511475;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=3CIRaGjb5a0wkjYlsFwGCsVysxMfpwU7lgneBywDLNU=;
	b=AA8f743HM/8ylJyO2ndYrPkJn/3ZTlHr6+Lsr5fAGSAH5pt+DHsmMtiJ1Q9rNIf4Kph7
	 0/QTaeC527xEGQ84XfdnnkeYn+xkvN6Jrw+2mb37TE0kb5AX89rCpAlqVHnhm/Gk3BLCH
	 mNRukwXD15P4q65ug2iqt74TplafpUdJW3xpKamNgnG5C9kdaEcdS0ck1fQBSHNSE99XT
	 sLS6gtjmhPn/OCNzAz9z0DbEQX6Tmc2IPlocjQ4iXBRRUorKzkFsJisQtIDelmGKgRne6
	 C6MjpK6r0bypSIpVyN+LsNCemp6M2tkhdgWMPYiB5oLnKq7lQ6qipkHkNpMkXDKHBfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b="MMcq0I/d";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BB1606A31F
	for <linux-pm@vger.kernel.org>; Sat,  5 Dec 2026 22:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4BB1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=MMcq0I/d
ARC-Seal: i=1; a=rsa-sha256; t=1796511438; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=XJQsSFppoHD1QF2SASmIRWAPV68Dd18IWcrzTBdyoZ2ELElwwlGVLfKWx1stEw3UlQIXp1KTOJPUYmeSJSjpElWi0cAxYF8COlRx68yV28K4Svy3AU/INPYepRqMg2al150gnvXtM0cmjMpxC2Gh5K7r8VzYjgZe3ZZgkg4OoGY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796511438; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=3CIRaGjb5a0wkjYlsFwGCsVysxMfpwU7lgneBywDLNU=; 
	b=KMvRCGzOIyvCMyJPl17pUA5PEo4ZRGM9PplKKRWyOojU+bSAiqqFpt4X6yiCaCELWrqWtrkkV8lOX35S0v0DCRHpbf+YZ6hqTjG/zqt29GIoX4NueQF34zcI7FH4o+uYNoD7Gdnlh3AlDWiFIrhKC8FvllHkRkS8Pp3yUac5wUc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=MMcq0I/dHd/xFEm97NTFd+hV6vS8KrergqkvxT/jaqFkiH1Ue1r56JCtfAN3zraQnfsX7i8qrAfSRwn0nsE7yxIMcIF0k/aI26Ra4EFNmXnR7luXf0t8aKI+x2IjUysc2gl4rRy1rbcGilYzeijokj66/OdzB25z+/FYQxatn4M=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=3CIRaGjb5a0wkjYlsFwGCsVysxMfpwU7lgneBywDLNU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 17965114374791015.0501038508891;
	Sat, 5 Dec 2026 14:57:17 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id 177ED18205E; Sat, 05 Dec 2026 23:57:14 +0100 (CET)
Date: Sat, 5 Dec 2026 23:57:14 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: nikita.shubin@maquefel.me, arnd@arndb.de, vkoul@kernel.org, 
	linux@roeck-us.net, alexandre.belloni@bootlin.com, fkan@apm.com, 
	linux-pm@vger.kernel.org, liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH 1/4] power: reset: ep93xx: Unregister the restart handler
 on removal
Message-ID: <axSWq2R_d3_9djAg@venus>
References: <20261129094744.1691778-1-202300460064@mail.sdu.edu.cn>
 <20261129094744.1691778-2-202300460064@mail.sdu.edu.cn>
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
	protocol="application/pgp-signature"; boundary="5xsl6bulxekgjku4"
Content-Disposition: inline
In-Reply-To: <20261129094744.1691778-2-202300460064@mail.sdu.edu.cn>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.487.71
X-ZohoMailClient: External


--5xsl6bulxekgjku4
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 1/4] power: reset: ep93xx: Unregister the restart handler
 on removal
MIME-Version: 1.0

Hi,

On Sun, Nov 29, 2026 at 05:47:41PM +0800, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>=20
> The restart notifier remains registered after devres releases its
> driver data. Arrange for the device to unregister the notifier
> before that storage goes away.
>=20
> This issue was found by our static analysis tool under development.
>=20
> Fixes: 9fa7cdb4368f ("power: reset: Add a driver for the ep93xx reset")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---

I queued a different fix, which was sent before this one.

Greetings,

-- Sebastian

>  drivers/power/reset/ep93xx-restart.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/power/reset/ep93xx-restart.c b/drivers/power/reset/e=
p93xx-restart.c
> index 46415a3071e7..a65c84e4e5a7 100644
> --- a/drivers/power/reset/ep93xx-restart.c
> +++ b/drivers/power/reset/ep93xx-restart.c
> @@ -41,6 +41,11 @@ static int ep93xx_restart_handle(struct notifier_block=
 *this,
>  	return NOTIFY_DONE;
>  }
> =20
> +static void ep93xx_reboot_unregister(void *data)
> +{
> +	unregister_restart_handler(data);
> +}
> +
>  static int ep93xx_reboot_probe(struct auxiliary_device *adev,
>  			       const struct auxiliary_device_id *id)
>  {
> @@ -65,7 +70,8 @@ static int ep93xx_reboot_probe(struct auxiliary_device =
*adev,
>  	if (err)
>  		return dev_err_probe(dev, err, "can't register restart notifier\n");
> =20
> -	return 0;
> +	return devm_add_action_or_reset(dev, ep93xx_reboot_unregister,
> +					&priv->restart_handler);
>  }
> =20
>  static const struct auxiliary_device_id ep93xx_reboot_ids[] =3D {
>=20
> --=20
> 2.43.0
>=20
>=20

--5xsl6bulxekgjku4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsUlskACgkQ2O7X88g7
+ppmcQ//VlSIlYiMHqHZOnjdz9mfNwIL8r6NQOIpO60EDigXrZB2ck7hhPPRgSoK
e8Kn5KiswX6uPAWJ+yI/BK91LJ23SRocsfhHAFzve8+DOLGG4dlnP6wvE318uU/I
bXwIqm2Vqvd8TgvG9JzYJYVnOHAXJVqQPAzarkTp8/ORj5QTJXPgkRYlJFB3JAuP
69hOOMlcJdRIoovfoDhwjdbTjZ3WIw5snxNGUC1oShhSbwkIiH0uRaIO1SzWwXI+
uS8b9fjohtt0mAkHLG9glI8sD95Ct8KvztHlZ+pRkSFssqmdWO5YNpSrDmKBSGyW
IibIFiQGRjAZqL5cH6k61oBr8H2q221g0t2TpNI6e8pzd8SzPV3oZjx/pbH341T8
XDx2o15xkIoeznOkacJKF9xb4YyWoAbr/bw3qPUMpn5V3etM3F+oatDcNlbNpgMn
A5gRzBh4bKI6bidZXu5hlY+XW29ZUs0Enul4KI5Y/4pmoE1I30ucSz1EJF7Kx+X8
jpTOs4dWw7+0XhOzCx8jXSkZyr8tzse+6Xd9z9yon9a+9bQKLvbc3Rcr2eztCoEm
GOxXKcHoxpuuqT/+4t7jYzDiLcg6zDvs8LZ89xvOVtP8X6mtlqcJjMTjQ4tmXGSP
yg8dEMSuPVZt3/7Qgaj9B3GWVh+4glZzWt3XG+mYrrhBADq2vts=
=rAG+
-----END PGP SIGNATURE-----

--5xsl6bulxekgjku4--
