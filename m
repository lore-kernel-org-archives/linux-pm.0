Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795908299;
	b=aKl/Z7zbwHqkxYq9CxnAdOuR0AZ02ZQKPZ1y+Zmswxy/SKty1FopXZOr2mPuD+3XZ/7K
	 oddIg8HrdS8gT3JWhnFGeqr6rN7Qafhtc3F/L548hkVWsOJCRe1Z01lvb1Erk1pY8f0tC
	 VWyS9W6eMY83ZQLmqFlJBo+24tkRg/g8aEOYVn46ZhXWHwIF7PXuEbDxGN+jc8DNbZpm3
	 h6e5gptKmcgksQGgtSEcmp/skIHkZQnkDMiuKZ1drPD7quKoNXx1k7jEBKR6VGulu13YT
	 lGPSTBeyDFcX1N9se0SLzcgKtq+/emK3sF9Hh8l5Z6Ig6xnXEYUreZwT7WM5X/SVb0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908299;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=pT05qZu4c5PmJ1fCDzY7GmwCgAz8YFUG8iTgWOX5So8=;
	b=yDNih3dKql0s4zDwkn88r6x0mdIKZbh5IPV22HZeDz2yGEYn5kE+a044J1co1qfslCta
	 h2jGnD+/vVtozO5MFM27B2QZXeQ7l159F4sgl1tBcGtsbdcNZ1oAA3pbevs6tmx/HXERH
	 cMQLSRIxx/KPvWllVuC6dvv1mh9c6vgfRYLZPRcewXq4dxlaAac8jGYsxgzF2G3w3aeyz
	 zSw+MDLkz+87ETmjNPJPNmP/eReI8kofT95q9tL9xY21KSuu/z6etmj8kNl1YZ8vuLC+h
	 ZhxzC5od+Nk5lKNMqpp7mIE7Etv/I7qM2BMdX50ll6YD1PnZmd60tPUbA24L6q+sUjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=QLlRGYAk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49FDE606A321;
	Sat, 28 Nov 2026 23:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49FDE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=QLlRGYAk
ARC-Seal: i=1; a=rsa-sha256; t=1795908287; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=ICeFHNVff9b/n5cfYJI2VKo4bd98WqZIismcyL5fNlTvfz3EQGBMcg95X+g4E0eFrd7aVCCjKuPi8b3FV92UGm40P3h51U1rMT4d8yaBPDcUnTbMPKvomZ7GO7YSRzZoO84kfoY2OSOrEjgVdjSjna0lOC0Mcz9aXH3jI/h3kS0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1795908287; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=pT05qZu4c5PmJ1fCDzY7GmwCgAz8YFUG8iTgWOX5So8=; 
	b=Qx8ODawUl3rruUxxw9fkQAT3VVQotrEmvSBnWN/qmfJIX8Pf5IN/MnHugkn6yXrpJiYOXACKjTSGGZTtYuvdDp6AuiaQGk3D0KQmRcFqazOLcIRIr/893bsnwQEIM8bJo30JnQwnzaH/PkudRteH9/SAkPtxi6cOhJJDi4EYCSc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=QLlRGYAkRPVeJ2Teqj8/LuJbBwAlPbupHVfth1a7APFFD2gO20x8xDA2wUPOUGOGMZv/Ky2eGVbbiNV98dpkrgUbOs4Rqnc2bp4Z8cavn8/rk9cJNdLV2NCxM4dM71H8U0f2KyF7i4NPVv8VIbppv2h/EsfklE4rqLSF1wUJgzk=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=pT05qZu4c5PmJ1fCDzY7GmwCgAz8YFUG8iTgWOX5So8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1795908283778407.4641568365389;
	Sat, 28 Nov 2026 15:24:43 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id F0BBA18004A; Sun, 29 Nov 2026 00:24:37 +0100 (CET)
Date: Sun, 29 Nov 2026 00:24:37 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Casey Connolly <casey.connolly@linaro.org>, Johan Hovold <johan@kernel.org>, 
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
	Joonhoe Kim <26rote@gmail.com>, Daniel J Blueman <daniel@quora.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kees Cook <kees@kernel.org>, 
	"Gustavo A . R . Silva" <gustavoars@kernel.org>, linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 4/4] power: supply: qcom_battmgr: Allow charger
 changes to wake up the system
Message-ID: <awtiN7wnFvkrRPrF@venus>
References: <20261022164151.592-1-tvlad744@gmail.com>
 <20261022173225.58-1-tvlad744@gmail.com>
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
	protocol="application/pgp-signature"; boundary="innzxkcjf3hmrany"
Content-Disposition: inline
In-Reply-To: <20261022173225.58-1-tvlad744@gmail.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/295.886.39
X-ZohoMailClient: External


--innzxkcjf3hmrany
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [RFC PATCH 4/4] power: supply: qcom_battmgr: Allow charger
 changes to wake up the system
MIME-Version: 1.0

Hi,

On Thu, Oct 22, 2026 at 08:32:24PM +0300, Vladyslav Tymoshchuk wrote:
> The battery manager notifies about changes of the battery state, many
> of which arrive while the system is asleep, and about changes of the
> USB and wireless charger properties, a charger being plugged in or out
> for one. Only the latter can be worth a wakeup, to show the new
> charging state for example.
>=20
> Make the device wakeup capable, and set a wakeup filter that lets
> pmic_glink report only the charger notifications as wakeup events.
> Leave wakeup disabled, so that nothing changes by default: whether a
> charger change should wake up the system is up to user space, through
> power/wakeup.
>=20
> Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
> ---

Looks ok to me. Obviously depends on the other patches in this
series and cannot be applied by me. You might have a better chance
to get a review of the other patches, if you send this series
without RFC tag. Please trim down the super long AI commit messages
to the relevant information when resending.

Greetings,

-- Sebastian

> I used an AI assistant (Claude) for the analysis and to draft this
> patch and its description; I reviewed the result. The testing is
> described in the cover letter.
>=20
>  drivers/power/supply/qcom_battmgr.c | 19 +++++++++++++++++++
>  1 file changed, 19 insertions(+)
>=20
> diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/q=
com_battmgr.c
> index 636d6f6acecc..7a783a3a320d 100644
> --- a/drivers/power/supply/qcom_battmgr.c
> +++ b/drivers/power/supply/qcom_battmgr.c
> @@ -10,6 +10,7 @@
>  #include <linux/mutex.h>
>  #include <linux/nvmem-consumer.h>
>  #include <linux/of_device.h>
> +#include <linux/pm_wakeup.h>
>  #include <linux/power_supply.h>
>  #include <linux/property.h>
>  #include <linux/soc/qcom/pdr.h>
> @@ -1596,6 +1597,20 @@ static void qcom_battmgr_sm8350_callback(struct qc=
om_battmgr *battmgr,
>  	complete(&battmgr->ack);
>  }
> =20
> +static bool qcom_battmgr_is_charger_notification(const void *data, size_=
t len, void *priv)
> +{
> +	const struct qcom_battmgr_message *msg =3D data;
> +	unsigned int notification;
> +
> +	if (le32_to_cpu(msg->hdr.opcode) !=3D BATTMGR_NOTIFICATION ||
> +	    len !=3D sizeof(msg->hdr) + sizeof(msg->notification))
> +		return false;
> +
> +	notification =3D le32_to_cpu(msg->notification) & 0xff;
> +
> +	return notification =3D=3D NOTIF_USB_PROPERTY || notification =3D=3D NO=
TIF_WLS_PROPERTY;
> +}
> +
>  static void qcom_battmgr_callback(const void *data, size_t len, void *pr=
iv)
>  {
>  	const struct pmic_glink_hdr *hdr =3D data;
> @@ -1750,6 +1765,10 @@ static int qcom_battmgr_probe(struct auxiliary_dev=
ice *adev,
>  	if (IS_ERR(battmgr->client))
>  		return PTR_ERR(battmgr->client);
> =20
> +	device_set_wakeup_capable(dev, true);
> +	pmic_glink_client_set_wakeup_filter(battmgr->client,
> +					    qcom_battmgr_is_charger_notification);
> +
>  	pmic_glink_client_register(battmgr->client);
> =20
>  	return 0;
> --=20
> 2.43.0
>=20

--innzxkcjf3hmrany
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsLYrIACgkQ2O7X88g7
+prbZQ/+ODdf+SjS/bc2LZgB5tQX8+4vx0D3O0FwFVXeLPgRAq50V1IL1VSi0A9c
xvNk+8IRQmhP2te9P6jbOQfb9eIDF1wWWNvK5wUMnA6pi+JCzzLpUD3zFtyK1IDv
VT0Ta3hS47GKOtd3ve3MwnH8iBQYPhzZAW3f+4kaYIt+W6qMl/WrO5zxfYhci2JU
aI7ISE60KCDwI2PqPd1+dB9I4D+JvcFahphazYdmIXHiSy0y/Rjxj1q9NEkCBpp1
hQ0YzDA7eLN8oTwFepg9wKdsqfZx4hr1/4Zh/h5TElOIKVv+/ECkBTc85RpitOP3
ScjR/tOzQOevknzh3nPqoz7RJhVAq92cMTA8sOfdp7VBEkmgOmhbrYlQ6RYkHIzV
oRdkSvU26oPq23m4Rt7WjhbKx6u6G3/KUkhihbXwN9MuHlFT4HJm7iCPM//bCtfm
F6bMydQGVNUDWBvDYc9Ec1QQaWFNi1Z4au6U9A7ZSVD73NkV1a0bs8oAHovF0fUo
vJ1CLKgo3VTXDZLSJZ7CHZ9hsNYPAE0+UsPD/oR7y2INNVgc4OQmStlgoSgA+1uK
kxQXHJxC/B04ijCv8TFtJBNtHO3mhhLqaZX+wZcQry1NscBIb8HIuLR6PiIZ5M7b
2k1p5XWhmHUkYvEqFdAbTlKYg6AVD99Ca3mSqZXMAjWeyzuUEjc=
=OtAx
-----END PGP SIGNATURE-----

--innzxkcjf3hmrany--
