Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.34.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363530;
	b=Vt9jB2kGiyt9vY6tbvhY2p+U5inFS5LQ/ac7mEh9BfyE6rHCFWZXY+m3zMfPvqYLK7dQ
	 QJwMeIX4hZGT1bI47IqFvOQONQ4nRHW/ISZkqyxS++Ab14E59J9oTTry6pd1bWAsfW0Gr
	 gQS1Zn6PHfJE/10DRhVhjHS+wwoXWmpfopvfQM1/CW0ZNVXFoc2qYj2sMF3XQMKuXJ++1
	 8fGoau75JNtzwW+wNH5ExtJcJ3vm4OJeBJ9/auTgxBUwRwcJqyqct2C/TsyBzGi9Bu/Yd
	 f8ix1C/pJIduoWFwPj4Ek4b4pGbHr2yIDiy6uk0H8vWHn6iZ3Z4kaNPN6SN1MHObFpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363530;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Mime-Version:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=3ZCiF3aeo/VtnUY4++QXd8bch07d+zFmp1xtu10LGEQ=;
	b=h3VT/8wFAMwg+wVOEZItynY0XUOlduV5MxQy3d9oeydOIhahzQvm5QQBW+gUcIIMDJd0
	 CGwvmDsfe1KLF3XPNYFW9BrQzKZO43r77CDRBlEbf1CQatyUvgl7b/vBsqbnOsGnactSp
	 /nD+k/UlW0jn2nbK5YmbIdvnDyC4R5+/3C3iwdul6NjhLU0aMFa7DiC3nm8m15BNfcI/3
	 SiIGNwzfTM/JhPcCCfQBMB4Wf84wx1y3SnwmGeJXTkYkE6N/9baAvU6vrDAiRxgULAUGA
	 S8qrGTYGZVplIVCrkzpvvwG2kE3N8DaOr4AxNBkKtlUfEJ4LuoEqx4F/Aq9IoXAYXxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=fr7rzIQ6;
	arc=none smtp.remote-ip=54.206.34.216
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A07606A322;
	Fri,  4 Dec 2026 05:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50A07606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=fr7rzIQ6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796363517;
	bh=3ZCiF3aeo/VtnUY4++QXd8bch07d+zFmp1xtu10LGEQ=;
	h=Mime-Version:Date:Message-Id:Subject:From:To;
	b=fr7rzIQ6wSuJn3R3woytDdtG8/CeNq+vEXeJE5y9z83qP1fuq7RRVLf1PIlDMkoVC
	 PoawBnWS8yCnVX8givcKBYfAkokM/Iwc0L0jfiWPaTRl92w42QF2h9m6maLq44JKKm
	 C1aS0bZR8fBqkGg6eZAN1WLo4LmqS5ISsFDW4xfE=
X-QQ-mid: zesmtpgz4t1796363516t6952531c
X-QQ-Originating-IP: /c27nn0+7eIH3FC0LwZiUjuuA22jjSy38VG4la8FalU=
Received: from = ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 04 Dec 2026 13:51:54 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14384927089775533966
EX-QQ-RecipientCnt: 13
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=5ab21c831eb660f35389a4487051f4e5b743a356aea7f64b80ab929e209f;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Fri, 04 Dec 2026 05:51:53 +0000
Message-Id: <DNBPPXJ9EX1J.KI844SAGT596@linux.spacemit.com>
Cc: "Yixun Lan" <dlan@kernel.org>, "Ulf Hansson" <ulfh@kernel.org>, "Paul
 Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Albert
 Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, "Troy
 Mitchell" <troy.mitchell@linux.spacemit.com>, "Icenowy Zheng"
 <uwu@icenowy.me>, <linux-pm@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>
Subject: Re: [PATCH] pmdomain: core: connect consumer with supplier via
 device link
From: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
To: "Ulf Hansson" <ulf.hansson@oss.qualcomm.com>
In-Reply-To: <CAPx+jO9+5r-1Qes+euXM+vJY8MhT0dMhw-vYj=Z59KONjj0f2Q@mail.gmail.com>
References: <20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org> <CAPx+jO9+5r-1Qes+euXM+vJY8MhT0dMhw-vYj=Z59KONjj0f2Q@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NNCgUTg3ctKTrQuiUwtv5JkCW0oNatpB5RwFQTtHrILZN/Q7rfcVFQB/
	+adBoNnUjCL4tpekUOzedJ8JTnLyhXP/wfWGmWk/IsxQb/hJzoYiHD8tGEKDI++CDXz1iLW
	zTDCtQcIwfJPO/tvIk2TMznwpKh6NXEBJ2fUOxlO5bIASN0ztaPm1It4GTRthLpSRUIQkyN
	5ShZXPc/qQxzfo0dQPvLgWKfJbL7pj1dLXhBzlsAEUYZ0pnjFnmvVd7U88c/cGsG0nICSkE
	fLMgueZWKzhy2oKvG6+8DQCaxs0dh/3cbIhniIVppi81RMOc+xjAogZ5JNY/pwRcZAnam6X
	Z4hvf0UFjo0ukI3B+R1d1frb6TGnr2Hp+Wi4KFlbEypozm6NgXW0mV9tMaElHdGwbESGk1l
	qB9Gima2IyBZSLqrkR7XdD2+vEytKFxS2XVnYBsR16uALtW+Awx3+ht/xpV9Pyp1RdbQeZI
	1CuLlsl6ipL8MxKri/fSta/3DWYq7RreTphoGjz5sORZSQWe+8/aXxBpeMMDk6tFrLjd7zj
	zl2+KseXa4OBsWv4CubafRfFShAkL+M5A67I/ZAknTAWcsAvTjglp92JLDXjlu0lm4ulQMB
	tupcG0Q5awrbAXG9PMHIBHPdptaEJYbR2F+hTHzpqkM+2ftneNIr0No28QKPkZ32pS5V0S9
	XYbldKJyx24Q8fzeOAeAj8A4fsEWRV2VURiUb6BjYI6BitoLQFTnSICYzJ/bsSFiD05plSU
	SJKt9TDBraJKuwa3Tt6tOZoRmbd1yC9C69oggF0qKT4t1BchGjW4XGvNNC5+f77qn3c/LKu
	NQGepZPcifdsxOdJuHgUcNzGzi5EUv7TXfeZnEOXF8xcZONWCKgi16QgOmu5hkjibISHelL
	oQ3QuEtiKGT+Z9+JwPs4ujAl6tf3v3UUGvaZg/olkbx+1s0hDJgdBJ0mXaMvczUdh1IwL3W
	xhBXqudJWgq3CQFNp2kiZ1IajdMeu160nZhv4Spbd9UmrMQ/5RaMENLfshYLRGHv9sp1c1o
	q0wLPT50/Wl516XjYyOE6hqlU9FkcZ6YbbZF0GiJue+qKHg+IHdE6RUPtHBzn3KJC3uRzo+
	w==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0

--5ab21c831eb660f35389a4487051f4e5b743a356aea7f64b80ab929e209f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hi Ulf,

On Wed, 2 Dec 2026 17:09:44 +0100, Ulf Hansson wrote:
> > +       device_link_add(dev, &pd->dev, DL_FLAG_AUTOREMOVE_CONSUMER);
>
> To properly track the consumer, we need to use base_dev instead of
> dev, as dev may be the virtual device that is created when attaching
> by genpd_dev_pm_attach_by_id().

base_dev makes sense, but the consumer is then unbound from
device_del(&pd->dev) in of_genpd_del_provider(), under gpd_list_lock.
A consumer that is itself a genpd provider takes that lock again in its
remove, e.g. imx8m_blk_ctrl_remove() (disp_blk_ctrl consumes
pgc_dispmix on imx8mm), so unbinding imx-pgc deadlocks.

The return value of device_link_add() is also ignored.

--=20
Troy Mitchell

--5ab21c831eb660f35389a4487051f4e5b743a356aea7f64b80ab929e209f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJcEABYKAD8WIQSL4Ay2cExaPXAQcU2YCe+A+TM0LwUCaxJU+SEcdHJveS5taXRj
aGVsbEBsaW51eC5zcGFjZW1pdC5jb20ACgkQmAnvgPkzNC9lcAD/ddN7La8vYHMI
5qNY1KQt5+6zJIBXqeW7/Jnyth0B+d4BAMMlfvVgoi24jS5jJmXIMXlPwGUpoXLN
i/DszRYJMkgM
=Z/x9
-----END PGP SIGNATURE-----

--5ab21c831eb660f35389a4487051f4e5b743a356aea7f64b80ab929e209f--
