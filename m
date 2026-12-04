Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796359187;
	b=P58EfuMV7HgsMe1OQWeL46+tc6MjNX5tPBGA/9FJmIqLWwFZD7ZxejgNRUEgoAb6LbnZ
	 gpzd5/khuEfD+AGKGM2LObPMwhQCwYIpcQhIO3k9z+7U3W2lurqwzi4QP1oSrhnLpQg12
	 9ka1lAq/A06kW0vLhACIG3tNyJxztbJPDy5G14Nth9qs1cfXA+4Zr5ltlYk1itVUSTXxO
	 z97HlzlkLaQj99ts2IG7dz1oz/y4PK1WdGc6lXPBckfgIPAe4u5485XD7VP1MwuhUUPSJ
	 fpfnOs2c/iXUn2l9DLJRi70keyL9r67xfIJcqPG4Ul04nXw1jeODTrF15tTbnGkvJNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796359187;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=2CaxTSZ4e7YE0OKEYn8bhR2pSo+pQKBopEGTx/2K86E=;
	b=whAe8Eok3ENUfi2+CCL+7pHDTpMQaugg8VkhdRDfYbxNNoUgJv6tf7NvWtheZhkokfWL
	 aJz48+pknuI0W9cCBybwJqQDolEBqbjrSG/rdMWgVIznjxchZF/80BtXmqgLs8/1+IxqF
	 dNKE1IwDrYvPY81ehBQT7K88gvYoaTi626/i8+Mibb80AWT+EQiXDe7Yo2uAiVAAkas6T
	 IjvwljdbWb+y/V5GYeMRiYHna00K9Vf8wZFkAY1T4FJbnUxwp5U4Q+I7xgXhvoKCNTnVW
	 lbrZbSR0HvWe/cgO7pFoXF7LIKt5oOY44XsnlrBByYjCgdpZxXoL22SSP8YIiS1ZfMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b="QLBPLS/w";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1581606A338;
	Fri,  4 Dec 2026 04:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1581606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=QLBPLS/w
ARC-Seal: i=1; a=rsa-sha256; t=1796359182; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=mrdczK9rq0IYbJJRqZj/BJi+76P4WeC6OI+vCC8ZiKCncey9zclF2eNbPqxwFWNOLL2rk4UbWAEcDg+MNh22sSyCzzSL0Tmc2HD9X20ppw2pBLXI+K2dbcFwAADganC50CpNLHZhMnFcWNhCNPKqZaNfaJFX8gwQQ3tWLZQFFr8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796359182; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=2CaxTSZ4e7YE0OKEYn8bhR2pSo+pQKBopEGTx/2K86E=; 
	b=NaGnktgzfF30EanLPXseHijK2Rf3efaCuVzOqWBbBgMXPVEYVQ8uotyTW1i1d/U2u/om/bxo1k03SKOGeTOXaVd3+L8YISRtxqmIcQSMG6X0WT2JhNhRYGr/dtmMxWqB3OXRADPCV1LfbLIj6ydmtLI/5/9tRuVPRk0DPBoCv0o=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=QLBPLS/wA9ATRe8u7UniwG/yxdmHmo4SZBe2zQtqgXPku3mKg0ba4EEv/9+R9xsP2e8B3Tq7vNRfBpkyeeaY2RtlLKqr/CgOoSiIfFeRcKoKhoMSKyrPlSpTHHW8rS0tvw8ga7Tmbh+BjtIzPmdh5JYkx3gioVlIW0cWmw3AeVs=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=2CaxTSZ4e7YE0OKEYn8bhR2pSo+pQKBopEGTx/2K86E=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796359179344464.08452683987673;
	Thu, 3 Dec 2026 20:39:39 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id C71AB18205D; Fri, 04 Dec 2026 05:39:35 +0100 (CET)
Date: Fri, 4 Dec 2026 05:39:35 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: venkat.yadlapati@yahoo.com
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Joonhoe Kim <26rote@gmail.com>, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] power: supply: qcom_battmgr: Apply a USB input
 current limit set early
Message-ID: <axJAJouH51Rymx_f@venus>
References: <20261123-vantage-battmgr-v2-0-03a419078d0a@yahoo.com>
 <20261123-vantage-battmgr-v2-1-03a419078d0a@yahoo.com>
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
	protocol="application/pgp-signature"; boundary="qvuhfkyankssk3er"
Content-Disposition: inline
In-Reply-To: <20261123-vantage-battmgr-v2-1-03a419078d0a@yahoo.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.345.39
X-ZohoMailClient: External


--qvuhfkyankssk3er
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 1/2] power: supply: qcom_battmgr: Apply a USB input
 current limit set early
MIME-Version: 1.0

Hi,

On Mon, Nov 23, 2026 at 12:50:15AM +0530, Venkat Yadlapati via B4 Relay wro=
te:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>=20
> The USB controller can report the current a USB host grants, e.g. with
> the usb-psy-name property of dwc3, before the battery manager service
> is up. The input current limit is then rejected with -EAGAIN and the
> firmware keeps the 100 mA allowed before enumeration, so a phone that is
> in use discharges while it is connected to a computer.
>=20
> Remember the limit while the service is down and send it once the
> service comes up.
>=20
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  drivers/power/supply/qcom_battmgr.c | 45 +++++++++++++++++++++++++++++--=
------
>  1 file changed, 36 insertions(+), 9 deletions(-)
>=20
> diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/q=
com_battmgr.c
> index 431a35bcac80..fde9704d0acd 100644
> --- a/drivers/power/supply/qcom_battmgr.c
> +++ b/drivers/power/supply/qcom_battmgr.c
> @@ -329,6 +329,10 @@ struct qcom_battmgr {
> =20
>  	bool service_up;
> =20
> +	/* USB input current limit set before the service was up, in uA */
> +	bool usb_icl_pending;

usb_icl_pending can be implied by usb_icl !=3D 0.

> +	u32 usb_icl;
> +
>  	struct qcom_battmgr_info info;
>  	struct qcom_battmgr_status status;
>  	struct qcom_battmgr_ac ac;
> @@ -1144,25 +1148,40 @@ static const struct power_supply_desc sc8280xp_us=
b_psy_desc =3D {
>  		     BIT(POWER_SUPPLY_USB_TYPE_APPLE_BRICK_ID),
>  };
> =20
> +static int qcom_battmgr_usb_set_icl(struct qcom_battmgr *battmgr, u32 ic=
l)
> +{
> +	int ret;
> +
This function should just use:

guard(mutex)(battmgr->lock);

for the mutex.

> +	mutex_lock(&battmgr->lock);
> +	ret =3D qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
> +					    USB_INPUT_CURR_LIMIT, icl);
> +	mutex_unlock(&battmgr->lock);
> +
> +	return ret;
> +}
> +
>  static int qcom_battmgr_usb_set_property(struct power_supply *psy,
>  					 enum power_supply_property psp,
>  					 const union power_supply_propval *pval)
>  {
>  	struct qcom_battmgr *battmgr =3D power_supply_get_drvdata(psy);
> -	int ret;
> -
> -	if (!battmgr->service_up)
> -		return -EAGAIN;
> =20
>  	if (psp !=3D POWER_SUPPLY_PROP_INPUT_CURRENT_LIMIT || pval->intval < 0)
>  		return -EINVAL;
> =20
> -	mutex_lock(&battmgr->lock);
> -	ret =3D qcom_battmgr_request_property(battmgr, BATTMGR_USB_PROPERTY_SET,
> -					    USB_INPUT_CURR_LIMIT, pval->intval);
> -	mutex_unlock(&battmgr->lock);
> +	/*
> +	 * The USB controller can report the current a host grants before the
> +	 * firmware service is up, apply it once the service comes up.
> +	 */
> +	if (!battmgr->service_up) {
> +		battmgr->usb_icl =3D pval->intval;
> +		battmgr->usb_icl_pending =3D true;
> +		return 0;
> +	}

battmgr->usb_icl =3D pval->intval;

/* cached value is written when service is brought up */
if (!battmgr->service_up)
    return 0;

return qcom_battmgr_usb_set_icl(battmgr, battmgr->usb_icl);

> =20
> -	return ret;
> +	battmgr->usb_icl_pending =3D false;
> +
> +	return qcom_battmgr_usb_set_icl(battmgr, pval->intval);
>  }
> =20
>  static int qcom_battmgr_usb_is_writeable(struct power_supply *psy,
> @@ -1742,6 +1761,14 @@ static void qcom_battmgr_enable_worker(struct work=
_struct *work)
>  	ret =3D qcom_battmgr_request(battmgr, &req, sizeof(req));
>  	if (ret)
>  		dev_err(battmgr->dev, "failed to request power notifications\n");
> +
> +	if (battmgr->usb_icl_pending) {
> +		battmgr->usb_icl_pending =3D false;
> +		ret =3D qcom_battmgr_usb_set_icl(battmgr, battmgr->usb_icl);
> +		if (ret)
> +			dev_warn(battmgr->dev,
> +				 "failed to set the USB input current limit: %d\n", ret);
> +	}

if (battmgr->usb_icl) {
    ret =3D qcom_battmgr_usb_set_icl(battmgr, battmgr->usb_icl);
    if (ret)
        ...
}

>  }
> =20
>  static void qcom_battmgr_pdr_notify(void *priv, int state)

Greetings,

-- Sebastian

--qvuhfkyankssk3er
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsSRAMACgkQ2O7X88g7
+pqnxxAAmjeQs9/85qFUUgr+uET0wrZQoxW/Mt4NoZBArUvwVhkan4ybritT6/Z9
4YDo7Eff5KEC6dtMRIhesuAbpsqHigs+IkptxPIKrzaVYl3xs3aAhuTpoEkgpnQ8
/uy14nn2aeDJrBc01U1Z7loGPwYGtu6kWjas2HTG88M/k1CPISuC4lxtSvG3dINw
vAqQZ8HqANkR5G01Djfw/EumkfyDJ75OrU+aEkwra1Jtv7FA1mqRR2bV9xPamzyZ
8D6lKigz5Qw26/Alho1FkxYonb0qBrlmWJe7mCuUGURhIHVxiy9yKISQXwME1jV4
PJPaWBQl8PzF6+URBnqnfsiC+fd7MYym0YzxzbADs4L83498XR2FChHAaL5xY0Fu
WN+TaJvkTklIplHSJ4R/cgppAjnAVakFG6mEgVa6foA/jNtgmxZMF3CWNEp3nqjE
HobOwBre+b70UvFiZbTHhvif9DbebmkEGEJw5Q3ofzOjPkcSvtIFAj727GCZ5T6X
FKNQRecbcjwCRk9qZH/iBkXfljpt1Tqt/9hPSwSV0gwgeWMtCLwR/FIuMHSvStCH
ozLb+T0LLFVTCyeYrCcTWSwxSpO07TGtRj+okE77c8dCmYopH9+1508ZoLuBEOey
4pV4zuJK1qIZO4aYucWAYCY1B9uTyP0Z0oj6AVrHfuSj7uEC5u0=
=h3iS
-----END PGP SIGNATURE-----

--qvuhfkyankssk3er--
