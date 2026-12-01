Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796098437;
	b=SYb2o/42gydYY1iefGgU4+XcmcAUi2VmpoaNsi3decp+sy82jllO/TRyjGtxYNySwIbk
	 8DAkczswKl+qtfQgFjWoevJUtMbd5jDy1BZwAF2JsJ4skYZ2kUENyBtWIzLJOArYEe5AC
	 HY4DUx5OJCwZhIe/Cj7lrQuSeObWQoU+fUuiL8WLrYNArTw5q00ivwMwM4gL8R9/7BMJk
	 MYq8fhZfoOiXnucSg1PNzbzJiYH8eBIFZzcDkq3vVP7mkwhp1cQm7h6tPX2HUjaQXz1R4
	 K14FeRimCi5XdjzPiBrm9PAEur4FyANkp8Z4rlcOml9mUYNoqpBck8jNKuRk6BwgnNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098437;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=QO3yHXEhHnZQiTrM/8glbVPp79CetHfz/XM33lRHn1E=;
	b=naZgh8+Ul6mLRPjj3fucd+Hho7GqebVnx2MI0Gfq2SNU6GwFd1hD0krq+0J0+E2YI9os
	 gr3uA4fkNKfGForcqT4/DLCpugKLDCTdUqX+Io47G8AnJCaUYWIAgN45T2khXRPS45/x+
	 Wr7vltvGb4PJ2mtcpz24tOQxWqQjvXu+WUOx+9K1Q9SJEMiNH1Mqa5kX/CO80L9IhJUFo
	 WzTGs+m312kPJQ52WzpPZ2jFZWX2SLEQi7+KjsjcldQVXRaQyXm5S1fFkX4gG8dNiChBK
	 29eIpJCAq6niaMUL10ltRpLgh5eB3jKEd1HDY9+sKTt0nw4Bva2G3M1JcL8tkdEXwmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=HoDtEstb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5028C606A325;
	Tue,  1 Dec 2026 04:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5028C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=HoDtEstb
ARC-Seal: i=1; a=rsa-sha256; t=1796098430; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=cKT4y9jExyvMF69RJ7Udy1gwizos0lzTnn06Q09SfWyQ+9gN3/doNxyEMpnpap9Nf0OPNmwKBBawSD/XukiaxQxi+2/YwXBomCzhOm6sncFDzC5flkbJd4ubnJH2uSr95bTnMWh7zTBarZRKdbw6m8rNyS9SiujlB64PD4BttiU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796098430; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=QO3yHXEhHnZQiTrM/8glbVPp79CetHfz/XM33lRHn1E=; 
	b=L4Lm/8JtGG+tnosvTRN0w+QI+jDlW+3rSftBZWuPJI/qdIRHlzXIVDe8ElmimENmQHgipg/hAfq/MF8zZ8cvrpiI8DI+MBCdZ4rQMkUQDxPvP3vHeg/a3P1bP9WC2N5LSeyCNyRQWaF2pxU7IyKH59Se53tZ1+QgaC86x5bBt7k=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=HoDtEstb+eM/UXHKDcTPoaBy7izoxbqRi/rqYIqTWIQUy6rBRJxM+xg7yoN8wH9Dzmnpoj/Bi4HDBPWX/ra1Dh8OtkWzWPT8skjsMscY7R9pkrXre18aRfarifbixN7CPXHS/VXvWeFirY34wiRlZamU/WVRZQYV1zzfaGPnZZ8=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=QO3yHXEhHnZQiTrM/8glbVPp79CetHfz/XM33lRHn1E=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796098428339236.7003691910552;
	Mon, 30 Nov 2026 20:13:48 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id 44069180BB2; Tue, 01 Dec 2026 01:13:04 +0100 (CET)
Date: Tue, 1 Dec 2026 01:13:04 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Olivier Louvignes <olivier@mgcrea.io>
Cc: Lee Jones <lee@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 6/7] dt-bindings: power: supply: axp20x-battery: Add
 the AXP2101
Message-ID: <aw4Q5_tmUzaZ2eWr@venus>
References: <20261115171150.64431-1-olivier@mgcrea.io>
 <20261115171150.64431-7-olivier@mgcrea.io>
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
	protocol="application/pgp-signature"; boundary="5abv7dxms54fdqjs"
Content-Disposition: inline
In-Reply-To: <20261115171150.64431-7-olivier@mgcrea.io>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.93.39
X-ZohoMailClient: External


--5abv7dxms54fdqjs
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 6/7] dt-bindings: power: supply: axp20x-battery: Add
 the AXP2101
MIME-Version: 1.0

Hi,

On Sun, Nov 15, 2026 at 06:11:49PM +0100, Olivier Louvignes wrote:
> The AXP2101's charger is programmed from the monitored battery and its
> registers differ from the other models', so it gets its own compatible.
>=20
> Signed-off-by: Olivier Louvignes <olivier@mgcrea.io>
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---

Acked-by: Sebastian Reichel <sebastian.reichel@collabora.com>

Greetings,

-- Sebastian

>  .../power/supply/x-powers,axp20x-battery-power-supply.yaml       | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/Documentation/devicetree/bindings/power/supply/x-powers,axp2=
0x-battery-power-supply.yaml b/Documentation/devicetree/bindings/power/supp=
ly/x-powers,axp20x-battery-power-supply.yaml
> index a90d558e7f86..6a0a0c3f052b 100644
> --- a/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-batt=
ery-power-supply.yaml
> +++ b/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-batt=
ery-power-supply.yaml
> @@ -21,6 +21,7 @@ properties:
>        - const: x-powers,axp209-battery-power-supply
>        - const: x-powers,axp221-battery-power-supply
>        - const: x-powers,axp717-battery-power-supply
> +      - const: x-powers,axp2101-battery-power-supply
>        - items:
>            - const: x-powers,axp803-battery-power-supply
>            - const: x-powers,axp813-battery-power-supply
> --=20
> 2.39.5
>=20

--5abv7dxms54fdqjs
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsOEQ8ACgkQ2O7X88g7
+ppw9g//Si6i5gNf7H7z+TxOeZWisEoSfvnifC1GwOSkCJPtdyrj78xxCHYVLz7r
RmzCDTJ4sNtO6kxidO1HWHk/HGUg6RcY2DM0gMjgKc6fh8rnGeulVmHEsFzcd3SC
L4xg4MxmEd7owbvnD3XuraX8Ee5zwvFS78SpCqi5sBkvN3xGdXi8PvBaB1+/Jiw9
oI9B+zLVNcc3A0hxOHGqP6uwKsUJAQ7vVmT3jTlFXC6JBtZlAkWRp4KvhLmBRq9F
nBIXm9nAsMIvFF19WmQVGEvo05Xm5Wf7sWzuLzW1ArXoxQR8fytJQ1ZZYR57bNMK
J4PNYavrVNsj62ZYeb9F6TETz1jb1czkfNmxbkyGeuvvNyOfn3uLT4GvrvKD8q77
6YqSJZPR5x3QHY3L5atTnem4ls8sJh/XYwszZ1B+0ytltTn+t5LToVwZLPuue02k
OYMhcdXchBbjzxGN1L8YEbFgDIj3N/7c+bcB9Sg1z/HDRxiCNlhq6CsYGlU+wSTC
hlNhhoOn9lyjoJ5goGpPtkmMSegN4PFbiV3UbW2of3rWZtbpT6s3C9nvSsSPQLJ0
tzSV0Tx+Gqwz1tIJmvr3que3e/2FFi1WmuJfxstmF3X0VCcT4mBswqq16Qb62vxE
QmHQfK7Bjy3ZKdmo/dJtFQMRf7zgktMAEeKmXN2lsn9GWoEOmdo=
=IKuc
-----END PGP SIGNATURE-----

--5abv7dxms54fdqjs--
