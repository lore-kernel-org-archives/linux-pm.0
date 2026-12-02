Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796190356;
	b=O4l68wCYehaykjw7V/HQFG7nnVomcyZDLiuiioaES4QVPYTEKlGk2EEZbtMhH7wVTodO
	 yG3MtQLcX8+YamYDXC2cWCP1egRvD6N3mze0fGlaTJAuezBtywNSzO5WxllZiSq/uR8qW
	 id6Mq+3OjplrUQJvesIL762BTSjQ2WxuwPBM+yjrD+h0XsLKMjNzev4YpJF3/DDx8lDRI
	 AlctDfCXeUgrCjZkW+HSr0NDdryZIIyD2iDZ/1Yxa6kcxvc+LKZk4wkBID/SR3gbkOvlt
	 LaBKGPbTysaFxjZYSv2sceGyiiFgRRCDaJSpOcOTKbjUM8oebAx5nhNy0PuyFSurpmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190356;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=Gwoy+tOK6jZNrjaxIqsZmwIV5695VXPzdi/EX42ACtw=;
	b=QBqLK4cATStG3GEZB3pY1sldYuP0FCJ+N35hYSlOboJo3lDMuIQae+KGPCVX7ZdP6KeB
	 eeQ0XB26Enx4Vk//1pyEPEt8LOE34w+l9J3t1tSxI1pVAYwko/dvEafV3z3oYiINiUWMi
	 pwNAFN1mksTckRo1Dz8/M2AJiApjonM0jsJdukvAI4ShbqgY5Z3EP3AAj1pEVtc0CRwxi
	 9o+rcz5fIxkvSgicjSRL/46v1V0cptdyt9882wVAnVCVLHuqs0s+Yxft1MOLl9jQQHGNU
	 SM1UlBlZACeaKd3VIisGUO/E83HUKbY6iOyq1WJG1nbExviW6s6ALb6HJS5nfZOhLuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=RDerscpP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
Received: from sender5-op-o12.zoho.com (sender5-op-o12.zoho.com [165.173.182.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB315606A33B;
	Wed,  2 Dec 2026 05:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB315606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=RDerscpP
ARC-Seal: i=1; a=rsa-sha256; t=1796190348; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=SINe1zWo0PmrNtGDMUZvt25IBtBfKhCw7t9cvQfr9Gk58TSoSpI98c2A6rjI65fz7N+16339zeiE0OLLeb2DQqf6YQvuHqSVfOgFAICZqB6pNGbZA/lcVDXeDdHQkTAb+VGbFbV7XE3UTrttXxnLfhiut1sju1JpaAcCzjcIoz8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796190348; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Gwoy+tOK6jZNrjaxIqsZmwIV5695VXPzdi/EX42ACtw=; 
	b=S+uoHO6/l1154LUXvn8vr0JUOwetbmVuA9FK7laKn+buonmrvYx8wv9b7dNHd0avnM78sk/QGLmLjp1HDHgucbVgMuBoP+p1pjAgnU8D0JCskmyR5BiHLIIJ66eMKmQZIhB1ywvDaeUt9p07hcoWnWvxf7U5341BJpEpRiDL1QU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=RDerscpPBrwirK2HvfbPgBGC86zgblCC46BpgzMaZXasbvrlHYxmtuoULiAmUjtW+lsse0MnRIVl+zbkg8yPVRu7i4W0jEg704VK4pFFl7Jmqv5f+ljYrfHUvaJ8NB6MijraCh7EXwU/nqzClzGN/7IcvzTorI+/g1xtbgBx7RE=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=Gwoy+tOK6jZNrjaxIqsZmwIV5695VXPzdi/EX42ACtw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796190345536826.0737380525918;
	Tue, 1 Dec 2026 21:45:45 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id 97AC4182059; Wed, 02 Dec 2026 03:45:09 +0100 (CET)
Date: Wed, 2 Dec 2026 03:45:09 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: alex.andries.aa@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/3] power: supply: qcom_battmgr: set mAh unit for SM8350
 and SM8550
Message-ID: <aw-B3ZCYplTAPd1U@venus>
References: <20261119-upstream-qcom-battmgr-fixes-v1-v1-0-ca83700c08c1@gmail.com>
 <20261119-upstream-qcom-battmgr-fixes-v1-v1-1-ca83700c08c1@gmail.com>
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
	protocol="application/pgp-signature"; boundary="v5tye7v2awwyal7d"
Content-Disposition: inline
In-Reply-To: <20261119-upstream-qcom-battmgr-fixes-v1-v1-1-ca83700c08c1@gmail.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.168.99
X-ZohoMailClient: External


--v5tye7v2awwyal7d
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 1/3] power: supply: qcom_battmgr: set mAh unit for SM8350
 and SM8550
MIME-Version: 1.0

Hi,

On Thu, Nov 19, 2026 at 12:16:50AM +0100, Alexandru Andrie=C8=99 via B4 Rel=
ay wrote:
> From: Alexandru Andrie=C8=99 <alex.andries.aa@gmail.com>
>=20
> battmgr->unit is only populated by BATTMGR_BAT_INFO on SC8280XP and
> X1E80100, remaining QCOM_BATTMGR_UNIT_mWh (0) on SM8350 and SM8550 where
> firmware reports BATT_CHG_FULL and BATT_CHG_FULL_DESIGN in uAh via
> BATTMGR_BAT_PROPERTY_GET. Consequently, charge_full and
> charge_full_design always return -ENODATA, preventing UPower from
> computing battery energy and health.
>=20
> Set battmgr->unit to QCOM_BATTMGR_UNIT_mAh when probing SM8350 and
> SM8550.
>=20
> Tested on a Xiaomi MIX 4 (SM8350): charge_full (4256000) and
> charge_full_design (4360000) are now reported. SM8550 shares the same
> property path and was not tested.

I don't really understand your commit message. I *think* you want to
say:

battmgr->unit is only populated by BATTMGR_BAT_INFO on SC8280XP and
X1E80100, remaining platforms default to 0 and thus
QCOM_BATTMGR_UNIT_mWh. Xiaomi MIX 4 (SM8350) returns values in mAh
and thus doesn't work properly (charge_full and charge_full_design
are not reported).

You just change the default to uAh API. While this might work for
your device, it could break other devices using SM8350/SM8550 with
mWh instead (IDK if that exists). I *guess* there might be some FW
interface for SM8350/SM8550 similar to the one doing the unit setup
on SC8280XP. Let's get confirmation from Qcom people how this is
supposed to work for that generation.

Greetings,

-- Sebastian

> Fixes: 29e8142b5623 ("power: supply: Introduce Qualcomm PMIC GLINK power =
supply")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alexandru Andrie=C8=99 <alex.andries.aa@gmail.com>
> ---
>  drivers/power/supply/qcom_battmgr.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/q=
com_battmgr.c
> index 58e238e6fb2a..c07e2db8f242 100644
> --- a/drivers/power/supply/qcom_battmgr.c
> +++ b/drivers/power/supply/qcom_battmgr.c
> @@ -1717,6 +1717,8 @@ static int qcom_battmgr_probe(struct auxiliary_devi=
ce *adev,
>  			return dev_err_probe(dev, PTR_ERR(battmgr->wls_psy),
>  					     "failed to register wireless charing power supply\n");
>  	} else {
> +		battmgr->unit =3D QCOM_BATTMGR_UNIT_mAh;
> +
>  		if (battmgr->variant =3D=3D QCOM_BATTMGR_SM8550)
>  			psy_desc =3D &sm8550_bat_psy_desc;
>  		else
>=20
> --=20
> 2.56.1
>=20
>=20

--v5tye7v2awwyal7d
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsPhjEACgkQ2O7X88g7
+ppx7A/+OJ5/hNZgopBc1WTvLkzT/xjudGbZZNe+ASLzdSChB0FuiMSR0pAryccY
yq62Z2OBbergZM7Xu9yD4Q415xpEowIwCmPQotMSC7VG2hAkH2T1OFFIZwSylq58
Tx4zTjpLqWbrHlgfuWdYMnSsj/Da6ke+jH7RApIT0DxoOK0FgrklcoknEoEBt8Xj
sXy6q2+l5WEWsPLy+UVo+HYws72/j3FTqjrLlly9h4/G7EbB3dTU+JcsHhiHrtwP
hj3ZdTXjVKInky4YSRenF5zyQsqc2y4BFM4brQAN3E2hsYJiQB/3hxpxX5RSmZfw
68+LTok9JFPom+MrS2kAwdV+w523bDzfNxYfCwp3flhPdpgloeazl/6+pM/P29gw
XLsUbFjiQXiUlvdztURowmlL6sgwwh9hL/usALN2+oKuSIGZO+uAaaQywM9Wy9X8
TY4VjmWoLQU3chquQ4YxkwpVqj8Kkbt/BkAgIxDFGyTRAA43dS3Zh5ikbIedDE3Z
ABDujvBRsr55Me5F26yrvmJTmYe8jbiDpP1PeWxNf4ob2irXLjuCgqJcAEtZzz5N
AA3VHTEiv3Lg6VnMfDj1MVdvq/iM5KSI0XKXFpNVu7al5f7cObBQF4ImmMZXjS6b
+HIXaGSBybypPfH2zOxVazCDvC95NtzP8RXb+7BVo63l9gEp6Ic=
=pq+K
-----END PGP SIGNATURE-----

--v5tye7v2awwyal7d--
