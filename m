Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848839;
	b=ETclu6nzIwrNXhcPeGfm113VfrB+paMtHG/dUYEGTdRE5jXDNUdw2Wifj3fmqwvDZlVL
	 x+xoaw8MKMKYsl2UEBBz3lE5SzOjAVMB4uGD+IwHR8r76HpBgAl2APkc4p7ZrFrs9hV9T
	 o9LJfi2S7jRnnRMKEgd+D4uYj1Cwp25FOtSC8nckQcw42AaDyG1p5VjsWL/5WNzKWcdO0
	 kkY18roYe/UebXMcNVDHAX19fgo8+UhIt+hShyqvZRisAWtTOOhWnaoYdu+OiHScFKxTB
	 5s8jJVXa3DxxgAOHcpetiwXOfTKI7CFHrlmm+uHEwsyKNs4qL815A5bHdSKQY6bEF2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=S/h2FLeTN16iyIpFgBN8EvsdJ/drBqHXzOCYP5midtQ=;
	b=gs+zn9EDf0SZXcz9DEQRd1FCGddqDZ57QINDbKO4FPdudj8VR+1KR5NL1RVE0iDnn/cX
	 bOanYpBQ01X6q/5kO/mR5ZY6JzQkb8tsZueqVBd/ZrUCANc7w2wnRcsmq1X5frMFEZm0F
	 YIPpNLtfjbukFAXcZqoGJ2p0TrGDEsdcuWpTIpJcQa+bbR2slwOsGq1FmtdZ7Tt6A7eIC
	 nJxY7wW3PgQNFIS3x5uX2MAHeTHQYWJJPz/Ocw9RXX/mdW3G/qIvfu2j6ipD1IUmPCQw3
	 ARaaG1xruiXc+qCIw42oxxVZMRmEIMU0wXsvybZwLIlkWpqoBkKRjTOMqGVDXiYwilQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hHZAk+mG;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52745606A680
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 10:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52745606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hHZAk+mG
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so1578416f8f.2
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 02:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797848837; x=1798453637; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=S/h2FLeTN16iyIpFgBN8EvsdJ/drBqHXzOCYP5midtQ=;
        b=hHZAk+mGerrb5wBgN7lhRsrvKAk0Tr0Ziy8Ls7Nz+azUWKFuuSEcu7SwNMUNyqS/yL
         xu+sBsf0wmSdxxa8aaph5hn0ZXNqVSEU0wtK/U2isDgZ0A/dVz0mMgRCezo+3TQ31mjl
         InvgXeKUn+Fz8bET8kJ9MpElLEhmfnHSiGigqqRqYLNpDJ/OHt34Z3oy+yOV5nqmKsIM
         54taDwbPX9/j4AZ8EtW+oy+2x8qhItYZ/iPzTiYsojmYSlzHL58Ovx4wA3PVKiZGldg8
         zEbYmpGmpF63rGVJRBD0miweSZ6Sisuc5D/XRuS+42h7AZHLUau/eW90KLK0kvkKsu6x
         MbAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848837; x=1798453637;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S/h2FLeTN16iyIpFgBN8EvsdJ/drBqHXzOCYP5midtQ=;
        b=kkpmSIts2Ua3F4D7FfIuDvmxgIF7XzXLOAGIH3DZj2oS/pa0Qti9kFgC/6UyOpk6qK
         evX8bLABH/pGHQIV6VkOtBg0LOFsPRwOA9GMdM4VmUOOFmyc+jhlFOMypopuJAJdKxK6
         aWQH7/vDES0HxBXjOuk/4URg7TIaKgpcR9e6jueqdK9Sdh15wEy8eibyP3MX8ApK+wL3
         qiqz+c97uWYaU96rBvhZvjUOmAuyDMveX8kH9AnWjOrtRT6F/pcdja1Q4+/S1UPO18Ll
         ZhS/+6m5i+5KiGNGNqqNeVxpOkK7Bse4+AffKazP0ufKx0YnpGEfMk1sqs0k5mdTXiu8
         /GEg==
X-Forwarded-Encrypted: i=1; AL+hErGvUYuyE8hE2iDH9goIKp21T5apJC95inKGGVZRqMA6s5aHMhfJF1e3+butj0PosEJ/oaVF0UEo+g==@vger.kernel.org
X-Gm-Message-State: AB4q+uE7qBsjAO5Al2p0c56dj4fnGPhZplwxqc5QMv7zPAXOVI/f0608
	FtFfoYfC7OPq8i6h5Tn5Ddmm7GOCOsS8SwOAe1P6xYWHEExhqevCdmRex7cgFgBSdD0=
X-Gm-Gg: AZFdTZdKbEfyyzAzr9/uFOlOWeopZg1O124+RNePPSaNLggWKq1n62ua80o6LB4MREO
	LGo8pnnd3BZJtrU6PSW4ry03kWG/IzGEvfb9rgNMAbZs6Znlns32PQWigcJv4ECovHS9WWyMJuw
	tnc4VXwGShh7APqYAKk3uKhB1gi0QUzs/Z/w/VyfRzmRkWWUF0RLgahZ/J51DG4s784/csAD04N
	daYO6AipixX8BupmnOYdCs12x8ITFxGnyALFxC0oIM/AsPeFrqFNzdzFGOOwHhOrEYH+ewxjilh
	LGqc7lOI0gQm5xeswK7DV84znT6XoaI0FGQr4dnCHaE8EeRGIsE2J1v6CEGiXvsfVXYwIgxFsOB
	S9wT5GfJ09tVBA3vfpYQb4B2NZWuzxOH+Uv4eBkf28mVHle6EhZ6HmfLStk5gQqZm4fm3i73QFz
	kyZZbpzJo/tiwB3WqspF8U+v6hRgBwa4cn3eKZokCjpL2bL93ic6nKjQ73gJOan5hLEksZQYMJg
	hG1x4SHKfrVOTJedbmD5lVUfnLi1rpEe9kNkHk9882zDR5O5aKlL3Z4RXTwfOFGMOnBMJzwogIi
	zi/w7+QTZ8QacpDZmfZ2lCl21I3D+dNqlsL61zkboEj4ZK5QcZaMF+4sWDiABl30DHSrvdJNrGf
	7
X-Received: by 2002:a05:600c:a307:b0:4bd:c9a2:a631 with SMTP id 5b1f17b1804b1-4bdc9a2abbdmr12073895e9.24.1797848836692;
        Mon, 21 Dec 2026 02:27:16 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm112754225e9.2.2026.12.21.02.27.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:27:16 -0800 (PST)
Message-ID: <c91a95313bcbfc6e4dfb172fe69d9e192ce4ab76.camel@linaro.org>
Subject: Re: [PATCH 2/5] power: supply: max17042_battery: Report cycle_count
 in full cycles
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 10:28:03 +0000
In-Reply-To: <20261221-b4-max17042-v1-2-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
	 <20261221-b4-max17042-v1-2-90ae61a26cc5@enser.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Erik,

On Mon, 2026-12-21 at 07:48 +0000, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
>=20
> The Cycles register (0x17) counts in percent of a full cycle: one full
> charge plus one full discharge adds 100 (1 % per LSB in the MAX17042
> and MAX17047 datasheets). The driver reports the raw register, but the
> cycle_count ABI is in whole cycles, so userspace reads a count 100
> times too high.
>=20
> On a Samsung Galaxy Tab S7+ (MAX77705 gauge, handled as a MAX17047),
> the register rose from 30 to 89 between 2026-11-02 and 2026-11-05, one
> LSB for every 2 % the state of charge moved. Over the same time, the
> gauge's own current, integrated, came to about 0.65 cycles of the
> 9385 mAh design capacity.
>=20
> Report the register divided by 100. A pack with less than one full
> cycle reads 0.
>=20
> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.
>=20
> Signed-off-by: Erik Peterson <emcp@enser.io>

Missing Fixes:

> ---
> =C2=A0drivers/power/supply/max17042_battery.c | 3 ++-
> =C2=A01 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/power/supply/max17042_battery.c b/drivers/power/supp=
ly/max17042_battery.c
> index 71f2e82833fb..3acf09b3e298 100644
> --- a/drivers/power/supply/max17042_battery.c
> +++ b/drivers/power/supply/max17042_battery.c
> @@ -310,7 +310,8 @@ static int max17042_get_property(struct power_supply =
*psy,
> =C2=A0=09=09if (ret < 0)
> =C2=A0=09=09=09return ret;
> =C2=A0
> -=09=09val->intval =3D data;
> +=09=09/* Cycles counts in percent of a full cycle. */
> +=09=09val->intval =3D data / 100;

For MAX77759, both your description and implementation also apply.

Cheers,
Andre'

> =C2=A0=09=09break;
> =C2=A0=09case POWER_SUPPLY_PROP_VOLTAGE_MAX:
> =C2=A0=09=09ret =3D regmap_read(map, MAX17042_MinMaxVolt, &data);
