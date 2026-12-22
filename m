Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797951141;
	b=IM6s+LAWyA9eRUa3uqd/gANm0E3Ilfz2v8/oTIoJR6f0ZcWBYuhLFsHFhh/aaHOwEV5b
	 1mXuQxrQ1bMT5EsFyWzuzPiKM7e9H8lpTo/KbxuQe4LL+5MvX1oV1OmY6Vj+39hSHq+kd
	 Qp/1x2vz36Nt7Z6xJuiDhJcNAm7hMJDQdSengQcx9vs3gyY3ujcUCwEI4eYV469abpj2L
	 MnXlM94zKOqYZP6VG1pCkt/Gcb8NPtCvk2Tg/6fEjkK9Kqnl5OJcRdu1JUp+tnZ8G3lAb
	 GC2i99ajS56lAqMqw6oS2oobkAHW0gBIwuafdBOtG/HzpAogFM+ONCcv56q/uQppykg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951141;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=cInsqkJwt04rhP/fIZ+qtmG13Wky5VEUz2B6cUe8GOE=;
	b=ITFZjxUrKazz0qphTWCbc1I0BAjtTPoPGh3O8rHQVQWnwGcTwVtobvA8Ny1VQdapT/Yf
	 gbM3AEKhP6G/A323fXKUL8k7fc598So1rRnq+2U/rSJK8VSCm7p5EhNz1sCCM80ijVG+4
	 vda7ZL2SQ+TSR4aOr4f2mJhPxP4QEdLoymHDujOeuxnp9MfFaGJvAEkpVr4wtNKE1CTET
	 cCnQopY9e+nmEXwa0lbpjSwW46BcfDFnjfv2K5g9S/a/r31l+cA8lcYnxsTaABFN619x7
	 EENzPWbpXRhm4P0Wg/SNX9CGuXHwMuaNqYeVKo3KYgnoIFghk+I/LYTI6qI3fZ17CgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=EUD04hAx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D499606A31A;
	Tue, 22 Dec 2026 14:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D499606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=EUD04hAx
ARC-Seal: i=1; a=rsa-sha256; t=1797951122; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=bo3velzrdYi2EeoXax3uWQ3pk2gfSm3IBZW1amDbWVP+qBQOysjWIm9hvaWsK4lisF8+2Co8X7nmxopxluIWPUPYKVNv2wjVkJSyZ3JbCtbjX7HxVLdcxM3tgytKCFI5v3NgF5XwCsRKwxjdmxdgPqbJ43Q7+566UBUF9azZZME=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797951122; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=cInsqkJwt04rhP/fIZ+qtmG13Wky5VEUz2B6cUe8GOE=; 
	b=R3liIEZp5TJu6cuzDd7PGeEG0cv43dvOau7wbz3oH5zO8zhXDjMwtg08LTJCaCxoFRdcOS22pwUmsrsZ0MtevEvnzR7Fh5obw5Lea9foxRAeHc2qFzU/TDbWj0uCPD/EidzbmJ/7nNynSdv7OQODnIs4WkS1AEQfd1frSo2dNnY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=EUD04hAxbaeaEcZocWfay7oWlnAr2gcAJqqJfnsgACmriJfR6H3v8brcl2/Y5Okx+FoUVM1HRYPi2Jwq7mqExh+7+VriuM53OAP5YI71gXXiOoioGqey6J+5uY+/61tP2tA/KgDIeIfjRFaiQH+tYOV0DmUC/hFITWFdi5UDhjc=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=cInsqkJwt04rhP/fIZ+qtmG13Wky5VEUz2B6cUe8GOE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797951120303274.9703418530238;
	Tue, 22 Dec 2026 06:52:00 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id C90ECDBA333; Tue, 22 Dec 2026 15:51:56 +0100 (CET)
Date: Tue, 22 Dec 2026 15:51:56 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: lee@kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, dinghao.liu@sdu.edu.cn, guoshanqing@sdu.edu.cn
Subject: Re: [PATCH v2 3/4] power: supply: 88pm860x_battery: Bind managed
 IRQs to the battery device
Message-ID: <ayqOJIl-hgIR7_a2@saturn>
References: <20261222122519.1097131-1-liguangshuo@mail.sdu.edu.cn>
 <20261222122519.1097131-4-liguangshuo@mail.sdu.edu.cn>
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
	protocol="application/pgp-signature"; boundary="joljxbl4kecnm7jp"
Content-Disposition: inline
In-Reply-To: <20261222122519.1097131-4-liguangshuo@mail.sdu.edu.cn>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.927.96
X-ZohoMailClient: External


--joljxbl4kecnm7jp
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 3/4] power: supply: 88pm860x_battery: Bind managed
 IRQs to the battery device
MIME-Version: 1.0

Hi,

On Tue, Dec 22, 2026 at 08:25:18PM +0800, Guangshuo Li wrote:
> pm860x_battery_probe() allocates struct pm860x_battery_info with
> devm_kzalloc(&pdev->dev, ...), but registers both threaded interrupts on
> the parent MFD device (chip->dev) with info as dev_id.
>=20
> Unbinding the battery platform driver frees info while leaving both IRQ
> handlers registered on chip->dev until the parent MFD device unbinds,
> exposing a dangling dev_id pointer and preventing mfd_remove_devices()
> from releasing the child's interrupts before parent IRQ teardown.
>=20
> Attach both devm_request_threaded_irq() calls to info->dev, matching the
> other 88pm860x subdrivers.
>=20
> Fixes: 2a9123f185ca ("88pm860x_battery: Convert to using managed resource=
s")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---

Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>

Greetings,

-- Sebastian

> Changes in v2:
> - Split out from the 88pm860x MFD patch into a standalone preparatory
>   fix.
>=20
>  drivers/power/supply/88pm860x_battery.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/power/supply/88pm860x_battery.c b/drivers/power/supp=
ly/88pm860x_battery.c
> index daf14a208798..046d72a15d63 100644
> --- a/drivers/power/supply/88pm860x_battery.c
> +++ b/drivers/power/supply/88pm860x_battery.c
> @@ -956,13 +956,13 @@ static int pm860x_battery_probe(struct platform_dev=
ice *pdev)
>  		return PTR_ERR(info->battery);
>  	info->battery->dev.parent =3D &pdev->dev;
> =20
> -	ret =3D devm_request_threaded_irq(chip->dev, info->irq_cc, NULL,
> +	ret =3D devm_request_threaded_irq(info->dev, info->irq_cc, NULL,
>  					pm860x_coulomb_handler, IRQF_ONESHOT,
>  					"coulomb", info);
>  	if (ret < 0)
>  		return ret;
> =20
> -	ret =3D devm_request_threaded_irq(chip->dev, info->irq_batt, NULL,
> +	ret =3D devm_request_threaded_irq(info->dev, info->irq_batt, NULL,
>  					pm860x_batt_handler,
>  					IRQF_ONESHOT, "battery", info);
>  	if (ret < 0)
> --=20
> 2.43.0
>=20
>=20

--joljxbl4kecnm7jp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsqjogACgkQ2O7X88g7
+podbQ/+NDcdgErIml8bCLYH4OjRN7seROwGzZHNa6fZVB5z8Etv4NOZXO3tQrGh
m6Kwce1oL4SDBXdCckXBxlgXNT4C3kLEOa82xP9aiLHRu8tGPs4KOWXLIWPanfDq
Is54Hr42ooCqsu/GaYiW/Zk/K+PGN0RwAuH2BMPrZWM5f1rhDezgud57rTuZLSRZ
1jWyttXD2PyYUdNdU8NkoJC4sF7Ms86xKa9CJwJVRsLA3vDXfLMf5qfXcSnNISJt
Rc7Hyk8jPrUMISzmupzIQmoa8hbsox/cEyIRDLgMcf5ty+X4cz3YVt1S0jEEnWdf
3b+MDEkJ/UhceuBdm870EE1XkKn5O6GooCedNA/ap3zXcKDYkbwaWJy6JBZEoC2l
XVcKZuMaehun2Ggr5cq5EyuDMv2i8UjxiJNWuaEpCfD74GWIC4fSmNtncI+pbAZw
QS7jMmCRS9DGb3D8NB8BK4slkyP3m7IAHWObYYflx1+weJn1Lo2ILVUzokHP2eVP
u/nCxhlggbctjm1TdgrzL9JTvOP2rrA1enAPj/gANWhGy58hgiZLsv5anain0h54
eE056Ma2+F1HplmV9T23WEzqQI6933O/lQQaQ2Amyzv3+E6sc+VGhznqnAw7DqUP
yPm7H5nok+vCNvY1iatUDMZy+f2DIFx0h8dyF4+dpfy5RxUKnLM=
=BUZQ
-----END PGP SIGNATURE-----

--joljxbl4kecnm7jp--
