Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796098437;
	b=dhDW3ynz8ubZDAVVVsNkrJFQrqeR88BAN98VSKGQ0pljaRER42zwdW+9SG5Y0tPFzpDH
	 rijcHLKgzbyubl4+hvesltaDzGyjAcB4bSjwnU5HNuHHT9UXVm8NMYbK0HC5nuv/ukQbj
	 RqO8RLesCbCjycWE4PXVymgCc6ohAUAvsJoVvIHk2D3i82iB1MmmO07OZjhD5Pzzn8dmN
	 TeyZff7AKothKaXlOrZ12ze7bPE2L76D9ecFIMopfhu+j430RfbDIeATAjrrqUMhStGaN
	 /q6plsxXUd5MqUUaQwBihbME6LmxBmH+g3x0qYd1TUOHo2uHnM3qbZE+Z01jnEJ7SAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098437;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=d1oz+Uhp5WEO0dL/czmzEJwqTbwTtGVrdkP0FpqoYkE=;
	b=Y26qwByG3S2Zj5KmcqLbvydk4y2mVqRTyq0Wq5LN4z+Zc+ryldu5KbqSQsxpybswROZ7
	 mmjyabwJ8lbV3msp3jj2/MuxyUprsTdE9pMFwTsB2NuRCQFQi5HAUIgoAvF48wgnl7H3p
	 ApcEKejsHMo3+oUUCLpbuOCQcCovadFM/Ri1HIE5OHfQlL7r2ByXc0aCA6lByWv43ALhy
	 PT0kO0HVUdmKuQ5eHTAPW7zxlIFyMqWikHb5ac17MCRifjmis3N9+0abwWz3lVbp5YWfT
	 y18lMihXYyUnAG+Gxarqar/M7S/cpjIC/9DCXU8h56QMga+2ocWzKyDZBLT85qozZmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=aLftvEcO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E7DD606A327;
	Tue,  1 Dec 2026 04:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E7DD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=aLftvEcO
ARC-Seal: i=1; a=rsa-sha256; t=1796098430; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=L9P7lAnzpfvpLk1sAHLg4Ghe6QvEirv/ffUuhjMwGllzC06zV+lh5vKcpYLHkRqkic/ElGhSapLyapXJZj/I0LYYaRHv0O/5SG8BaN65Uv4/NstiZwnFsQh4JCO+/iQMQR9S56czw2FZZZ7DohOicK6SQPulKrZE9XiH7kpQxNU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796098430; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=d1oz+Uhp5WEO0dL/czmzEJwqTbwTtGVrdkP0FpqoYkE=; 
	b=ecZZxPlyQzw2Gy1Er97xuk0unTN+UGWNwY/kUjY5tfb2Wp4CYYqF5TFN17KbVJ36O1CcArkLBGeNEXrVuuLUYwq6AOvUJvpXpdwwUaM/m88+5QnT+nZi3IsECGjTu3KXUI/PcwO2Tk/5csxZjnjKEU9/4+dFIE1vIxnmDFxBXT8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=aLftvEcOGnMTGl7BMUVjlrPOfCeg45TRd3YU2pgbof52bDwKQdyVfKliDTOR0dr4lpR7LTS6TS8t/Jgs7xJyBSqBb5aduq8/4L/qqc/yo3qo6OMW45sD5B4kl93hgiUbipmlzxkzVN7bsVDUxi2wkgOUOa64nREZw2mL9WWwexg=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=d1oz+Uhp5WEO0dL/czmzEJwqTbwTtGVrdkP0FpqoYkE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796098428032511.7637396088219;
	Mon, 30 Nov 2026 20:13:48 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id DA00218044C; Tue, 01 Dec 2026 01:11:30 +0100 (CET)
Date: Tue, 1 Dec 2026 01:11:30 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Olivier Louvignes <olivier@mgcrea.io>
Cc: Lee Jones <lee@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/7] dt-bindings: power: supply: axp20x-usb-power: Add
 the AXP2101
Message-ID: <aw4QjL5CoxNF7b2J@venus>
References: <20261115171150.64431-1-olivier@mgcrea.io>
 <20261115171150.64431-5-olivier@mgcrea.io>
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
	protocol="application/pgp-signature"; boundary="heppp4rwv2wr2q3y"
Content-Disposition: inline
In-Reply-To: <20261115171150.64431-5-olivier@mgcrea.io>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.93.39
X-ZohoMailClient: External


--heppp4rwv2wr2q3y
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 4/7] dt-bindings: power: supply: axp20x-usb-power: Add
 the AXP2101
MIME-Version: 1.0

Hi,

On Sun, Nov 15, 2026 at 06:11:47PM +0100, Olivier Louvignes wrote:
> The AXP2101's USB power supply reports whether VBUS is present and the
> input current limit, like the AXP717's; its registers differ, so it gets
> its own compatible.
>=20
> Signed-off-by: Olivier Louvignes <olivier@mgcrea.io>
> ---

Acked-by: Sebastian Reichel <sebastian.reichel@collabora.com>

Greetings,

-- Sebastian

>  .../supply/x-powers,axp20x-usb-power-supply.yaml     | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/power/supply/x-powers,axp2=
0x-usb-power-supply.yaml b/Documentation/devicetree/bindings/power/supply/x=
-powers,axp20x-usb-power-supply.yaml
> index 2ec036405ae4..439b3ea6a7f5 100644
> --- a/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-usb-=
power-supply.yaml
> +++ b/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-usb-=
power-supply.yaml
> @@ -25,6 +25,7 @@ properties:
>            - x-powers,axp223-usb-power-supply
>            - x-powers,axp717-usb-power-supply
>            - x-powers,axp813-usb-power-supply
> +          - x-powers,axp2101-usb-power-supply
>        - items:
>            - const: x-powers,axp803-usb-power-supply
>            - const: x-powers,axp813-usb-power-supply
> @@ -101,4 +102,15 @@ allOf:
>            enum: [100000, 500000, 900000, 1500000, 2000000, 2500000,
>                   3000000, 3500000, 4000000]
> =20
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - x-powers,axp2101-usb-power-supply
> +    then:
> +      properties:
> +        input-current-limit-microamp:
> +          enum: [100000, 500000, 900000, 1000000, 1500000, 2000000]
> +
>  additionalProperties: false
> --=20
> 2.39.5
>=20

--heppp4rwv2wr2q3y
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsOEK4ACgkQ2O7X88g7
+pp1vQ/8C2FBJZ5z2snfkIpHGVvJMvJnvp7FncyUJiqcX1mbAkDTtYnflqhYnShi
m+XxoOiNN3xHXOnretYgFlLpItoDwI/NI9cloD91Sgj9HbyRd/q+tjqROqi4JmVW
jHcNwQ+AhyHTdhG8wicMoZtiV7BGlaOAVgTOI2SjfvvhSRMW8I8aY065XQIOKUaE
1cYIspmFVoesy0NSkgNKgDcNS2Vs8QWPT1/BEh0e2XjDWWVuqGBpj6rKAirfhTwM
qSfWaVBSSrGIq0OTWFJBuXN/h8eaf0rymCd4NnnXX/ykLmIvXyUj0TiAvWs9dM5W
uld3iRtD/j+fcNkBEdPRW9wirPvKw4ZcMJzRJJEA3qm7Q9GhZNOHwr1i1S3oo68o
7fR+CiVyBKWyv2Sr5kUq2VSBUJlOzurk7zZFZlbjlAslVu3yge6itKNnZ2xx4F64
kWcVV/5YhITdR75Yf4gvOo8muy5Em2UocYbHfcG46hMM09rL1DfuOWdNjcs7UGzL
9R6990UV1z3QAsqbk5t/ssmw8urXvbu90JS+f0YbtdXDQabf7f0VhdkcQUsPqxJ3
HgV9kOpPXmUiYTRGzUxhXW+OoTop7Mdlj/IJpRcC0cvQ5IjCRP+vEmlzUEZ6ubMc
rqZ9GdEjVk0HeAB0c/W6MAxTyzbKQXE5JAoLnCeBultgrdUBtEk=
=dkps
-----END PGP SIGNATURE-----

--heppp4rwv2wr2q3y--
