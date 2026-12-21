Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842485;
	b=0fQpAUmIoUxgKwZpW2SwQ0lwYSIRPZOiuFTsFrYWETeg5pFimIW4f4DdCVOPBwGI4M6p
	 0oQilB7f8s+3DMsKysse4eIMAZBBRQxYQxSD3zLd7Eb1MG/w9TJsv1CjotFg4kcLnRYPg
	 hXHToTpI1RuujQa42+0xpTsNRmHlBlq0tpAWy32gARnjCkRg7RlAL7CPb4CkZNu5AoMi/
	 VIcDKI6zsABKKE0mzJ/2LyzhV3YFG/u4oaueIvJbFmyM8OeOhBlgldYnSDVw/3zPcY3YL
	 /7sIkGaraXEbLZs5L/qVid1Kc6v3lfNE0Ck3Cbl+RmpGBYkvjhWnV4QdteTnuhVOBWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842485;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=WdnNsMNjVoWgKka5tbW5CT/EhSxXHbj8KakPUEBSZhc=;
	b=tkFV0gxNjm5az3M55pnvVYndK4zHlpZa2NRGnsqhJvArndudCfqa3VIThsNnzzWZ7z4f
	 qMx2qj7p2OuO71oBus4P63v97RX6ONh1fkFFQJqm8e2j74Gw+Cp4/Wa+cFpD5CGAV7Xxk
	 oQ/qLCqAiFiYcBrs6wdW/TSFfsgt8Z1qVIKuqCpcISP4FUDtxSrOzIriqmS2o/I14jC/i
	 q3BDN2rksCqe9pISZyHw8hQm3PyRQPzmrHOFPFq+OrmbfkBqmCLpxGuu9R6YIYcTQG6E7
	 STa4RtvXr3lmjRyr9TgbpIApkCBTiE2D6a+5k7mu6U840Mo9WzYs7HNP16NkvT/PEWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=v+BqeMNV;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA51606A334;
	Mon, 21 Dec 2026 08:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA51606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=v+BqeMNV
Received: from hawking.lan (ntp.lan [10.0.1.1])
	by www.nmnhosting.com (Postfix) with ESMTPSA id D9AFB40105;
	Mon, 21 Dec 2026 19:41:19 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797842479;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=WdnNsMNjVoWgKka5tbW5CT/EhSxXHbj8KakPUEBSZhc=;
	b=v+BqeMNVMK+LUtjK9xXBNujRIOvk6m3+xJlS3VYoh7alxIXWRnJua/y+W4oM9Ro1bm45pn
	111Kq8nbQhXky+wh6yhhSgo/cuIbybJVTmlxveWKyCpG9lEbNTCl1ViuUvgNG43se/gTJQ
	Y9gO+gnrJHymlhOi1aqL91GkYimRpnxlhonDDlCh7VFM36xge1uvA0WhdGpDIXwSCJb2GU
	ML1hvDf4gsLMjNteAcDQLSiOTWeFLjZ3MhXY5N5aKPyiKPn7F5heYGCFPD/1o2l25cME/0
	idufp01IORqPewBpX4kwBr7z2wOb2ceVNRO8yx9D6mTBdQSiMX1K4yNWflxskA==
Message-ID: <696682043d47d68373c6590c46ccc4804d2493b6.camel@d-silva.org>
Subject: Re: [PATCH 3/4] pmdomain: sunxi: Add Allwinner A733 MSI-Lite power
 domain driver
From: Alastair D'Silva <alastair@d-silva.org>
To: Uwe =?ISO-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>,  Samuel Holland <samuel@sholland.org>, Stephen
 Boyd <sboyd@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Rob Herring	
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley	
 <conor+dt@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet
	 <jbrunet+clk@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, Junhui
 Liu	 <junhui.liu@pigmoral.tech>, Andre Przywara <andre.przywara@arm.com>, 
	linux-sunxi@lists.linux.dev, linux-clk@vger.kernel.org,
 linux-pm@vger.kernel.org, 	devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, 	linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 19:41:19 +1100
In-Reply-To: <ayjgGTXc-0aznhDa@monoceros>
References: <20261220222937.3460442-1-alastair@d-silva.org>
	 <20261220222937.3460442-4-alastair@d-silva.org>
	 <ayjgGTXc-0aznhDa@monoceros>
Autocrypt: addr=alastair@d-silva.org; prefer-encrypt=mutual;
 keydata=mQINBGactvoBEADBFM2HqfQUUM4j40ZQPyYzmnM8S6zrycO0ipDDPMs7nZMzyzGzOdqfS
 VB/tuYvZOOKVWzJuWJ5aT/YyHx54r3L+D5hTkEG0sXPVJky3yTS9sbHEMSLBHb8TVVuhPVPuieV4g
 Nkqg5POMTidk8xAw50WpV++tUlewXVSciehnuCQPXhXMP7FcCh4uO8LdN7E8m7ir1LafKTFfoWPah
 KVT8NGG9r+ucrFcN5F+VnHxTDaI68yRPkNdtUWmp22wIX1KwDCtKFrndYO4p5Hv2hlDKomsuIIHHn
 muQGRwuh0xpf0nVJNF8ETZHMzxQLfo3e/HvxBFOTkwY9w7CuuQFZchbhS0I3PfmGT0+jiNcdfqjDC
 fPPB5uhy+DkR6wO72vuwFYUrpU2mdliDSdKEtWBHulnXMJjpBOXetfIwhI8G2dTVg59lN5i9DvJZc
 7y1Sp+qfZQ4P9qpYZyQEKR4GNDOdnm6F2LW2cZkcyAU/Ii765zdDMTQMIzZNSxT/FcDd0K1voTNRl
 QHbQw+kmIMhzSv2JefcC9oNbE0XYzcBDNP5T3O/4itOQ90GCKQEPAbIPeBjlQif7kkyvo/H6yv4s9
 duuK7zbJD9AID/+KGLkpU3p68VDB/C2ZSb9rQz3p1CJNSfsX/CPk7sPqA7RKZ4a2B0hSJ2pJCncNZ
 KXtMlkkm/FmewARAQABtCdBbGFzdGFpciBEJ1NpbHZhIDxhbGFzdGFpckBkLXNpbHZhLm9yZz6JAl
 EEEwEKADsWIQTQGemDFwqYyU/dBWv75AdnjVo60gUCZpy2+gIbAwULCQgHAgIiAgYVCgkICwIEFgI
 DAQIeBwIXgAAKCRD75AdnjVo60qHZEACJnLfpS71Hk8bX0CLCNJ5wgqdZD3pBHEdbv9Ux9kRlZp4a
 ZFwlg9ltwBjl2dZP3PLtD9xQdsdYKVippKd5a7ZZC2y81oDaHjeC9LnPYn8+ce3mGE/+gRyoNfToY
 N06DeUNJKSlZ9t11UIqZCgfp12u16/Yrigy8C4ihEeHXlLhNX6JkeJR5gsHXJnC7vSuMZY+Qz2R72
 ZidWg+cd2WDMGop5sbTvc+55q94A7vTMlWzaix5HdbEUA3sd2U0dMBju5QodRGGhDQMcCu64TydRD
 MtMzzOk9ThJ036ze3HASWGOppyQmaw58k+XNzbHlr9Sc1LsFUNF7zpWXac2rzlywbyRAdFIT/TC76
 hy9zOkwIo2nwA/tdIwLx1j0UZPpAMQmcDUvJqZh6sE+fv6HN0yMPr+sSYJmriMt8Z6leCEHQXOHVI
 SI5z5FvV3coMmHYRq6aXpfs/8SLiYgkV3B0HE/E18Y3j1OkeLYoqIH1VfzQZeCSL/S77NYvk60/MV
 1HFSyqLdUR3uWZI4uZzoEcMoB0GX33uCTp2Ntc00+wSntwekCUQLCMLUb7dZrbpVuobHoWWtkiD2I
 uE5kAiaVwwwzM0BUwiM6VzVoKbeECz93rdsNtwoDqM0NtzoISC46H/BKVQ9mRNXDO4ThEBpJ4H2Tn
 mPNRYYcR0u2mNy1EJII04w==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0


On Mon, 2026-12-21 at 09:20 +0100, Uwe Kleine-K=C3=B6nig wrote:
> Hello,
>=20
> On Mon, Dec 21, 2026 at 09:29:36AM +1100, Alastair D'Silva wrote:
> > +#include <linux/mod_devicetable.h>
> > +[...]
> > +#include <linux/platform_device.h>
>=20
> Please don't include <linux/mod_devicetable.h> as that introduces many
> definitions (and thus build dependencies) that you don't need in this
> driver. <linux/platform_device.h> already provides of_device_id, so you
> can just drop <linux/mod_devicetable.h>.
>=20
> > [...]
> > +static const struct of_device_id sun60i_msi_lite_of_match[] =3D {
> > + { .compatible =3D "allwinner,sun60i-a733-msi-lite" },
> > + {}
>=20
> Most of these structs use { } instead of {}.
>=20
> > +};
> > +
> > +static struct platform_driver sun60i_msi_lite_driver =3D {
> > + .probe =3D sun60i_msi_lite_probe,
> > + .driver =3D {
> > + .name =3D "sun60i-msi-lite",
> > + .of_match_table =3D sun60i_msi_lite_of_match,
> > + /* Power domains cannot be removed if in use. */
>=20
> Is that something that the subsystem should enforce without every driver
> having to set this flag? Is this a good enough excuse not to have a
> .remove() callback?
>=20
> > + .suppress_bind_attrs =3D true,
> > + },
> > +};
> > +builtin_platform_driver(sun60i_msi_lite_driver);

Thanks! I'll address these in the next revision, once I receive additional =
feedback.

--=20
Alastair D'Silva
