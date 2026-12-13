Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162742;
	b=aKbxnwVVAKluzuFPVW6x0AoLBjGVlRjDUAYHGDjn80GFX8xurJ0MxSEJLquJvCagdjqd
	 CWAS3IeEMz3tOkACgEse8y0rHNj+GGebttWx9AtZarABeQ7aes91LTVOmY72BIntHQUNH
	 7Yc77Ug1rKno+OOFPEwul1IWyNXg7DFPBr3oBk7hWJuyY49FPahcFxS9NHbuaNssyslN5
	 T+bJss+Q7SzA7T2xCopHMB3xikSf072airNhbEcYQa7pR1szCi1l9yR95Qj92ANtGgPUw
	 CY0KdWZkW4NUmSlw6ISQ1EXQu1fhlTXv85ByibN0OLpYoX0dR7KQ8TX7UaPD4P17tDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162742;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ej/RD6BbLFX+vIdFh5W03VHXrvjV4Jtg/Vj3Q64zCww=;
	b=c9ok6wwJNNE5MXltk5IeoECFEWC/4ysRmQvWF5IhBZ3IrSAivk3lNsm9HhclFPmu7VEv
	 Z4YSf84Yr3TPOQXqRCv1KjAkKgqj9kBfzRFsAgpEYMkwMD6f3oUKFB4c8cc5ycEYuKrg4
	 MS4Fni5jQkMnqtg3+6WxiIeWi3hXq6caTVniVgRm+t9cAG4S1A0KFu9wLJMcvdDfPkMGr
	 wJF2iKkTfZMjHWtQkeldHgtnUTEieeJ3HvzEaGW9iiB9u9Wt1oAx5ecCx6NwogeJJLCVO
	 npK7ovpRsYSymiL1arzFl9OMA+l2B0B2F/1nxALjHo04XPfGTjbEhSG9+z58eC2p91Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=zTHv+3LU;
	arc=none smtp.remote-ip=185.70.43.100
Received: from mail-43100.protonmail.ch (mail-43100.protonmail.ch [185.70.43.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB35606A329;
	Sun, 13 Dec 2026 11:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB35606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=zTHv+3LU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797162739; x=1797421939;
	bh=Ej/RD6BbLFX+vIdFh5W03VHXrvjV4Jtg/Vj3Q64zCww=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=zTHv+3LUvvOSepcmkpDKuKbW3Xm7pCYijabPO6adjaWk3qsxnBsiOnTaBs0YMlw2q
	 HAuIABSmhjjWMOVTo3YMV5Q0xdLGVZGlY9A6N7HzFU5ILs84CZmiw35bBFtMWpWwfE
	 mxzTnZSbWm3CYJyo6OOgEjA1VMmrLnArTEHWi2igz2ard3utarpOHlLqX/l0gbM7aC
	 5CN3H399zbytQWOKK2xwzATuUHGMDD8zHOBlRBYQFDR4rbZhoLIXWU2zLF4VSutJMA
	 QU+NwkMcHkVZWyORr+m4G5tGslLaSa5/6dwUI+jICXOaogSZVekIr6ccJwwjv40a56
	 LL+AM7DBK601g==
Date: Sun, 13 Dec 2026 11:52:13 +0000
To: venkat.yadlapati@yahoo.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Chunfeng Yun <chunfeng.yun@mediatek.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, =?utf-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Badhri Jagan Sridharan <badhri@google.com>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 11/11] usb: typec: tcpci: Add MediaTek MT6375 driver
Message-ID: <N2RpiPqbcNrJKTTljHv8_9FgeisZFpuMkHlUr3RqG3VUpr1kes5V4nPeeYo5FbE_3V3I_14jsr_0lN2CtLhi1RSEjeBsmpqsIM1h5DIiPSs=@protonmail.com>
In-Reply-To: <20261213-aries-mt6375-v1-11-ec9d2d66f980@yahoo.com>
References: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com> <20261213-aries-mt6375-v1-11-ec9d2d66f980@yahoo.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 5a2896280eb74e07cd5bbb19adf6c2b546b5d03c
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Sunday, December 13th, 2026 at 10:38 AM, Venkat Yadlapati via B4 Relay <=
devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>=20
> Add a driver for the TCPCI compliant USB Type-C port controller of the
> MediaTek MT6375 SubPMIC, based on the MT6370 one, with the vendor
> register setup of the MediaTek downstream driver.
>=20
> It also implements the BC1.2 detection of TCPM with the detector of the
> MT6375, during which the USB2 PHY hands it the data lines.
>=20
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

...

> +=09/*
> +=09 * Not "vbus": i2c-mt65xx looks up a "vbus" bus supply, and the regul=
ator
> +=09 * core also searches its child nodes, which would make the I2C bus w=
ait
> +=09 * for the regulator behind itself.
> +=09 */
> +=09priv->vbus =3D devm_regulator_get_optional(dev, "otg-vbus");
> +=09if (IS_ERR(priv->vbus)) {
> +=09=09if (PTR_ERR(priv->vbus) !=3D -ENODEV)
> +=09=09=09return dev_err_probe(dev, PTR_ERR(priv->vbus),
> +=09=09=09=09=09     "Failed to get the OTG regulator\n");
> +=09} else {
> +=09=09priv->tcpci_data.set_vbus =3D mt6375_tcpc_set_vbus;
> +=09}

This is i2c driver bug, not something you should work around here.

You can apply my patch [1] to fix this behavior.

[1] https://lore.kernel.org/linux-mediatek/20261121-6768-i2c-v1-1-98d51691f=
d8d@protonmail.com/

Best regards,
Roman
