Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796511548;
	b=EkTTFIgZwaWzv14gsDgPbwMuIUKWLZPHC/eJMSYmEutuKvWh6A8R8N524dfNcFSOZAb6
	 1zhpYfaekMNBQ15dPWBwXrLE/pDpJZ0psMZbA30NS4bMa3ZqUXaIG4lKhe/fb3uSD6Va0
	 kfqeZwV7VMWHIzXgql/u7B3wtQ2pv0diB49Fp598Be+IfL7ivnMKwXuvxUK3/bNN0rs1O
	 RS2+tZUznRjtRyM9x37Cx4jCmL3/9dD2NuMESUxqlpHgIFQStx0XUKZPX4tR2+1YPlWe8
	 ir/bjbq1FUs4ydnyEXDX1XDaC9hzVPpj+wzA40bWFc8lQax45U4cZMrnHr1MAWgDgrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511548;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=kApZZM/mCeBbIlsT+J/uqg/5Zw+xiXqRnOQYDczdgnk=;
	b=Fqi2PywSTJXek/LoR3vt8m0174a4LMgmzmuT5hnzq7CndnRhiGcvyjUBjqz+T6Je18hV
	 cKRKTCSAjzeVYSYAmKO3Vi41DsAL7dnSdcEKZ4pToMQPh7M2pIZ0exB9MWRfnhQJUW7eW
	 CXUkE31qAGfVLyB2ZfR815lBv1EYrYBnWa/nPELNTzDDHXOh0kdCuHd9KKotU26gzaDKq
	 YdtBl7eAa3mh9BfL6ksII4lC1pDV0fp+YyKv5Dc3t0aigufKQMjT/krc44uJrHpMnoQdU
	 MUgUpdWj5sJSzXGFk4IUGLqPaUzNJM73BKbSoj/+1R+yEAFWPt6aYuj6K5LYLTwgl2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Og3HbvLJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F47606A31F
	for <linux-pm@vger.kernel.org>; Sat,  5 Dec 2026 22:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Og3HbvLJ
ARC-Seal: i=1; a=rsa-sha256; t=1796511516; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Ca4v8gc8XV0htfE5BAevHr79LKOuTAP3NuBlLjBvt7UE82CoXp2vyFDE856L3nAbV6PlmlAPIbwuaL8LnXdYH+yRR/TDTKvmovyOGhfJfsxmHN3hcdOcrNwkEZO6oJzMyIgoaE3XPryJAcABwpRIX2NhoYGfHWVYsJf96OkgBx8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796511516; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=kApZZM/mCeBbIlsT+J/uqg/5Zw+xiXqRnOQYDczdgnk=; 
	b=RLeZs0qJVHC/ShVGzmwWG0fJ0i806utVxt4lmNgaXrhX7fEkIkKIt0whzAHdo9kpp6pM43W3ryajc5Gn5M71uGtyi1BuV9W1GtXd/d4BFbXbGAElpvmULIj6QA62BPbQf2SAgjJPxhTckNkCvGjCllk956EzpSCyTH/7ZG/Oap8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=Og3HbvLJvIOv08SUWuTjZ5vIgR1WVbFooZ4KdJhpILvM0hkcJthTmsa34XvjqblXEvTk00efYNFVu+nZkRCHYi4Cwctjz6oy2LvuclXOcRY7DE4RTVyywOQydz9vBiahRV8MqdKCcbh2HaWY+F7/gLSQO5hCpikZdduiEjWzzlA=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=kApZZM/mCeBbIlsT+J/uqg/5Zw+xiXqRnOQYDczdgnk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796511514779923.4740370988218;
	Sat, 5 Dec 2026 14:58:34 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id 4A93918205E; Sat, 05 Dec 2026 23:58:31 +0100 (CET)
Date: Sat, 5 Dec 2026 23:58:31 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: nikita.shubin@maquefel.me, arnd@arndb.de, vkoul@kernel.org, 
	linux@roeck-us.net, alexandre.belloni@bootlin.com, fkan@apm.com, 
	linux-pm@vger.kernel.org, liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH 4/4] power: reset: syscon-reboot: Unregister the restart
 handler on removal
Message-ID: <axSW-BDBRiS0MNnB@venus>
References: <20261129094744.1691778-1-202300460064@mail.sdu.edu.cn>
 <20261129094744.1691778-5-202300460064@mail.sdu.edu.cn>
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
	protocol="application/pgp-signature"; boundary="zuaeezszipth3exf"
Content-Disposition: inline
In-Reply-To: <20261129094744.1691778-5-202300460064@mail.sdu.edu.cn>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.487.71
X-ZohoMailClient: External


--zuaeezszipth3exf
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 4/4] power: reset: syscon-reboot: Unregister the restart
 handler on removal
MIME-Version: 1.0

Hi,

On Sun, Nov 29, 2026 at 05:47:44PM +0800, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>=20
> The restart notifier remains registered after devres releases its
> driver data. Arrange for the device to unregister the notifier
> before that storage goes away.
>=20
> This issue was found by our static analysis tool under development.
>=20
> Fixes: 09fb07bcaf52 ("power: reset: Add generic SYSCON register mapped re=
set")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>  drivers/power/reset/syscon-reboot.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/power/reset/syscon-reboot.c b/drivers/power/reset/sy=
scon-reboot.c
> index 3b0a20a2729f..9eae99ad2b2a 100644
> --- a/drivers/power/reset/syscon-reboot.c
> +++ b/drivers/power/reset/syscon-reboot.c
> @@ -63,6 +63,11 @@ static int syscon_restart_handle(struct notifier_block=
 *this,
>  	return NOTIFY_DONE;
>  }
> =20
> +static void syscon_reboot_unregister(void *data)
> +{
> +	unregister_restart_handler(data);
> +}
> +
>  static int syscon_reboot_probe(struct platform_device *pdev)
>  {
>  	struct syscon_reboot_context *ctx;
> @@ -117,9 +122,10 @@ static int syscon_reboot_probe(struct platform_devic=
e *pdev)
>  	ctx->restart_handler.priority =3D priority;
>  	err =3D register_restart_handler(&ctx->restart_handler);

devm_register_sys_off_handler()

Greetings,

-- Sebastian

>  	if (err)
> -		dev_err(dev, "can't register restart notifier (err=3D%d)\n", err);
> +		return dev_err_probe(dev, err, "cannot register restart notifier\n");
> =20
> -	return err;
> +	return devm_add_action_or_reset(dev, syscon_reboot_unregister,
> +					&ctx->restart_handler);
>  }
> =20
>  static const struct reboot_data gs101_reboot_data =3D {
>=20
> --=20
> 2.43.0
>=20
>=20

--zuaeezszipth3exf
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsUlxYACgkQ2O7X88g7
+pouIg//bsv1/wTq59ZxzMvv7wHlpxl93ThmjxO0UhxX7gB7HTlvvzWl0LGRDWo0
qYJaloL7Rj9Fv7i5B98t8YBZAlGFflRsp8cPSkxjdEG7V68hnDNMX2jirUuy1Boo
nqezivSK2GyqZyigSDtHUc87l2jeIBwU292fiE9nNGKAWw1tWdOQb0rz5AQ8heEW
sNAz6Tg6GPYVnnYlYEjx7bwBVOEXZqr/hP0niRTI9D4LEh30lntj+/Ecg53noZWZ
vpyPBsuEjdCbjCFeJXnO/F6J6J6xb1Agay5O0th/eGnJtpQTcP+wmIkpRkvpwF7t
eUm8lv7CjND9EGdhN9FMHrvx0ZIlbl6A1ZqwCrssKIUybxrwsrqcuLMokjcLFDyi
GrBRbqGTlMhWXVQHO6+DsNq5CADP+HSxq4h54vNloSNrZoJL7XksWNkBQdKNxuPy
WQ1wIe6dvowOWLGq4MlSWWhlU6kb6sOsIowlSBMWZtDY7USNEtLeffq3zsk97NLW
T8fq85Q3ngj+cEa/YnRYfGTO6o0C46HZAHMVVXfjaqHuj/eXhTaXTj06/9sfE2WY
RFBPAJu6cutUU/+yW31YRiySBcNi4WuKqko/WhvZSPPsPhAqxO5R++kX3UjqANx8
vdKZEhxrypGLGlc0oFjOjDwVN9rpszz5hR93St8wOA+eXK8iflM=
=kjtK
-----END PGP SIGNATURE-----

--zuaeezszipth3exf--
