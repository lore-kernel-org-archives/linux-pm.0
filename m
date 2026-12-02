Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796190395;
	b=oKwE66EsoiBVkDo6cRztYlHJiVtssVAVmvu5m4MPivkvHRjms4WU/LSNoau9w0qeZ5CR
	 qNDjyqsGqoRe0dtJjztJRuCAbdvxwVwU6nLILS9u4of6NBryZ1CaVaG6XXtKhMRJpK6MB
	 Pk0DySFZZa9OiYtZlc/VeSJUD2TCxbn+xCyvyEuaQLSyUFKMg8N6RmstL1tXpV9HTs1z1
	 HrgHgZAdypwhZrEltVjH09D0QAOeKn1sz98mOZ0/Y3OEBxi3fJMabaWxk2cHoyjs1hyLw
	 jDp2hMnBS5Qi+Me98kkJ/SjKQWLpwak7d7mICvbeyPzK1Nd5v/MeB6t6hO4BUmi3pug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190395;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=AII/WK/zSy9rRMdNlM4LypKtpr6pb4PkVgCQoa13bzo=;
	b=rVKLL+/O5BcVeZb5qa4Pa161HscG51hpqQsRQwjTI8ZGik6hXMy8NXm73zwEiVLqjqA4
	 XNG7E+HdjAfgr4i2yWVOSRi+tRsCNNNVk/P1b5qi3Go9Nu1Vsk14LH9IzSsiWg3elKuBs
	 ex8edN7qHSvNvlZ8JpSpWW1c3i+nkxLbLKCCdqVWZAolIF2z8n/lL/EOhVLHno3cifacN
	 WtCIxrkZNPACZBV6WpKn6IC9DYm5R1GdDWr4NDechLTy75/p4Axyu2gDuY7ulWE19rIba
	 a8c/4HUHoGVLoAcq3yEatNMm+sO47cCWHCJjLRQK5lfVaIO3yTXrX/rAExm51cE4oug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=DtDM+DRt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D128A606A33D;
	Wed,  2 Dec 2026 05:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D128A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=DtDM+DRt
ARC-Seal: i=1; a=rsa-sha256; t=1796190348; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=G2ciWuvuRdUrMjh34w/amdpb+aTTYOB4b1r8tCrBNBaPmHI7q88S3PqDgTtnNgxBcop3UpmgLLffxCgB0QNuRqQU7iDyJXzGljbl6kRpTB1bsMPvjHEVw9PFnMTnl0rUBWEIkYXAWKJmq44lsPMI7ipdMFkGvGnLfnUJDmPKhOM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796190348; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=AII/WK/zSy9rRMdNlM4LypKtpr6pb4PkVgCQoa13bzo=; 
	b=B1HgKXTxN9KGNrV/rtF9iEwd6ldraW7s4tURVemsi4cHsczaTxcNs+7QFFyLVsTqPrh9FiGtc3VwjdPrR2ocAVrm+n1qyOQvAW95b6S1A/7OioKDuWUSBR9KKpT2UrYAPNYxN0E+j1Ui+wLOBJSu8yg1XFOGCb7fGgElzWZ76Hs=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=DtDM+DRt/Hq9drlKIMKRvCVfRb4TsIybSoPYgZuF4nVkrARl8nyICaYbko85Zz0focm80o5IqS85LzJIen/2HEiFFQ2kFvrUShsuRuk73ogoyoSsrzrofPlg4dd8Jksqi5Dz7jIIdF8zwyhkAecOjH5mINyQMRwRW5d0tcEbslw=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=AII/WK/zSy9rRMdNlM4LypKtpr6pb4PkVgCQoa13bzo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796190346904165.2784218983361;
	Tue, 1 Dec 2026 21:45:46 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id A8F7518205A; Wed, 02 Dec 2026 03:56:41 +0100 (CET)
Date: Wed, 2 Dec 2026 03:56:41 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: david@ixit.cz
Cc: Abel Vesa <abelvesa@kernel.org>, 
	Alexey Minnekhanov <alexeymin@minlexx.ru>, Bjorn Andersson <andersson@kernel.org>, 
	Casey Connolly <casey.connolly@linaro.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Markus Rathgeb <maggu2810@mailbox.org>, Rob Herring <robh@kernel.org>, Robin Snyders <robin@snyders.xyz>, 
	Wesley Cheng <quic_wcheng@quicinc.com>, Richard Acayan <mailingradian@gmail.com>, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v3 04/12] power: supply: qcom_smbx: Stop clearing
 software control select
Message-ID: <aw-Iwgd3mBTWXCMh@venus>
References: <20261121-pmi8998-vbus-v3-0-91ba2e61a877@ixit.cz>
 <20261121-pmi8998-vbus-v3-4-91ba2e61a877@ixit.cz>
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
	protocol="application/pgp-signature"; boundary="ggj2bqfcuoajlczj"
Content-Disposition: inline
In-Reply-To: <20261121-pmi8998-vbus-v3-4-91ba2e61a877@ixit.cz>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.168.99
X-ZohoMailClient: External


--ggj2bqfcuoajlczj
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v3 04/12] power: supply: qcom_smbx: Stop clearing
 software control select
MIME-Version: 1.0

Hi,

On Sat, Nov 21, 2026 at 11:37:58PM +0100, David Heidelberg via B4 Relay wro=
te:
> From: David Heidelberg <david@ixit.cz>
>=20
> Charger should not touch OTG block registers now handled by the vbus
> driver. This change stops clearing OTG_EN_SRC_CFG_BIT (software control
> select).
>=20
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Acked-by: Sebastian Reichel <sebastian.reichel@collabora.com>

Greetings,

-- Sebastian

>  drivers/power/supply/qcom_smbx.c | 14 --------------
>  1 file changed, 14 deletions(-)
>=20
> diff --git a/drivers/power/supply/qcom_smbx.c b/drivers/power/supply/qcom=
_smbx.c
> index c6188c915703a..a4f5ffd3cd6e5 100644
> --- a/drivers/power/supply/qcom_smbx.c
> +++ b/drivers/power/supply/qcom_smbx.c
> @@ -96,28 +96,16 @@
>  #define USBIN_ICL_CHANGE_RT_STS_BIT			BIT(6)
>  #define USBIN_SOURCE_CHANGE_RT_STS_BIT			BIT(5)
>  #define USBIN_PLUGIN_RT_STS_BIT				BIT(4)
>  #define USBIN_OV_RT_STS_BIT				BIT(3)
>  #define USBIN_UV_RT_STS_BIT				BIT(2)
>  #define USBIN_LT_3P6V_RT_STS_BIT			BIT(1)
>  #define USBIN_COLLAPSE_RT_STS_BIT			BIT(0)
> =20
> -#define OTG_CFG						0x153
> -#define OTG_RESERVED_MASK				GENMASK(7, 6)
> -#define DIS_OTG_ON_TLIM_BIT				BIT(5)
> -#define QUICKSTART_OTG_FASTROLESWAP_BIT			BIT(4)
> -#define INCREASE_DFP_TIME_BIT				BIT(3)
> -#define ENABLE_OTG_IN_DEBUG_MODE_BIT			BIT(2)
> -#define OTG_EN_SRC_CFG_BIT				BIT(1)
> -#define CONCURRENT_MODE_CFG_BIT				BIT(0)
> -
> -#define OTG_ENG_OTG_CFG					0x1C0
> -#define ENG_BUCKBOOST_HALT1_8_MODE_BIT			BIT(0)
> -
>  #define APSD_STATUS					0x307
>  #define APSD_STATUS_7_BIT				BIT(7)
>  #define HVDCP_CHECK_TIMEOUT_BIT				BIT(6)
>  #define SLOW_PLUGIN_TIMEOUT_BIT				BIT(5)
>  #define ENUMERATION_DONE_BIT				BIT(4)
>  #define VADP_CHANGE_DONE_AFTER_AUTH_BIT			BIT(3)
>  #define QC_AUTH_DONE_STATUS_BIT				BIT(2)
>  #define QC_CHARGER_BIT					BIT(1)
> @@ -811,18 +799,16 @@ static const struct smb_init_register smb_init_seq[=
] =3D {
>  	  .val =3D VCONN_EN_SRC_BIT },
>  	/*
>  	 * Disable Type-C factory mode and stay in Attached.SRC state when VCONN
>  	 * over-current happens
>  	 */
>  	{ .addr =3D TYPE_C_CFG,
>  	  .mask =3D FACTORY_MODE_DETECTION_EN_BIT | VCONN_OC_CFG_BIT,
>  	  .val =3D 0 },
> -	/* Configure VBUS for software control */
> -	{ .addr =3D OTG_CFG, .mask =3D OTG_EN_SRC_CFG_BIT, .val =3D 0 },
>  	/*
>  	 * Use VBAT to determine the recharge threshold when battery is full
>  	 * rather than the state of charge.
>  	 */
>  	{ .addr =3D FG_UPDATE_CFG_2_SEL,
>  	  .mask =3D SOC_LT_CHG_RECHARGE_THRESH_SEL_BIT |
>  		  VBT_LT_CHG_RECHARGE_THRESH_SEL_BIT,
>  	  .val =3D VBT_LT_CHG_RECHARGE_THRESH_SEL_BIT },
>=20
> --=20
> 2.55.0
>=20
>=20

--ggj2bqfcuoajlczj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsPiOEACgkQ2O7X88g7
+prTvQ//dqod7bAKtE3Y5iby+xffP1eWqrbDIAhqA8TZNz9DI7/973Kag5DtgrJ+
0nBJw6MgmcVCunFSGh0tTQkQz3vJd1l4nTYENkkik3ATWM4Bun+3Q6hn1U/bBr8T
8BwAxQoigek8sUV6V0s+jnUhJEeb5IadXEg5O5Ykpx9evQWdzG5+8corX8UqyuG6
GWlrfhABAM0+dIBf86gzIpvPAiNPQpUwtPOymEdOcGmCKeWkQary3CV4Xt6zoKzO
DyvpRUMHXQmgznfW81zQgMdUJfztZ1cakMxWgt1cBsXgx/lsF/tbSznwr7ZDl0rb
DFzqUwgUiW7/miJShL3r2ntvWrFc5wJ6crAEFLEITCI7OfGh+njB3hlbRDs4cj6n
D3cM4P6eCEl49Qd7JZu56ahUy9CuqutcMVTcAZF0aeplJY7DPVc7zBEu0tAHIxbN
uv16Q6sKKq5wHIh3odRa6c38jTjG6Ir4HswrRg6uUedzzg8C1GK2idxV9uC4fM8A
BMviwdM1eE+VwyF8X5Zun6H398RGRJ+/7+3Em0xs+DeiD9T+zDDbbAKuIHBzCxIL
KnkEGxphhlihdEYebhxr0BFJlgXkkaeFSyvupoHwFKo0VaOJsrsP2X/UzLnphZGq
nmWhXcuidbQvBJYB+GqCNkEtsiji/P3pQ2gSlf3TUz5bXvWCxJ0=
=g5iQ
-----END PGP SIGNATURE-----

--ggj2bqfcuoajlczj--
