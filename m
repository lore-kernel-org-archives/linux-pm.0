Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442524;
	b=47zAL5mdhg0LUQMaJYOG1lmLyU88bRZMaVTZFmMVDNmmqx9i0Uj44/PdlMc7mEAKOVhH
	 ukwjVLs/53vET3R9R7/xCQ87keok02rY4ZXIa1YlAY3yeeK3WmYzgb6DdI63r1XinDwpZ
	 iWF0iluASlvNZ7kO3LvY5I7A26Kt6yE7lCIJknF4C4ImiopRt65Vruxm3EBtmfuCCZDu2
	 +f51FFU5J1Qn8uPvWjIdArR2SlMGYBXKiYKQX3wBYJ6X2DeDXS0yCgz7l2AJ/zuBTu+B8
	 kL+ltn3eM14irJ5QsymNgQ5eDKz4W19nbmsy944ZYTwyTX0j8Nkgslb1W3p42w1t7+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442524;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=2soFUO/3q0FaI/3R71ZPFOyf9KvmlD8HWTZmURrrQTA=;
	b=IWb7qhIHQ5Ph5K6SZ7Dti9eRwswZEI9fJ0uxLLg/zTrHtbJgoFCk0UN3f20U8YtPFHTa
	 cp0QM/25/MgwpgbpzBCARzZFM8CJi+/M/ugjx3tuT1Tk7Btv/tXoWSo8NXPZqO2K4U079
	 5CiOYBlMa66eZ8VVYCLgH3YLZlJMNq9oHJisLc/Lj2v4U5fW6XHNWjfk+CRSRe3QIbmS8
	 zVlh/OX98Se6MEdk4msf/wbcOJlVp/6B3FMejXgJWf24s7wh1JTkjhSo/4F2Xj/GofbRD
	 SkzxVJXZ82cgVWXiGg6iGRceOtF4LDWGWsSvKY8arW/Jb8pK7ADkjOfyTyHe6PyI9tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+eSNlJ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FBA606A682;
	Mon, 28 Dec 2026 07:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+eSNlJ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5EDF1F000D9;
	Mon, 28 Dec 2026 07:22:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798442524;
	bh=2soFUO/3q0FaI/3R71ZPFOyf9KvmlD8HWTZmURrrQTA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y+eSNlJ5YLzwq+xZr4TtEF+tZxoP59R7qUUxrcPfsX7I4y7vfGGvdjHC0bXGrSd6v
	 0slUToK6+R1HsTQk5J3o8aftQ94lSaVvLUFsbYSh5K5OGAzNTwjrvgeDhHjqPCSR7s
	 RIELPfxsOB3usGpS/yuWW/dKXl+zOBqRNYX5W+BCm35CD93/X/hMAbemq6A2MZ4Yl0
	 DLGInXYR9ozSCmhNWsJFxiKWmzA5ZSQctaRunzdAFfVF4y4pW4O5gZZymCU9HnoBMz
	 x3iPqlWVyc+mJZ3k8EfEF1agf9fHgE+4VrEWKfpnB6uNwQS6n7UKXFnPK1/kiG7iTp
	 jV50GHQrsa9cA==
Date: Mon, 28 Dec 2026 08:21:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: emcp@enser.io, Sebastian Reichel <sre@kernel.org>, 
	Hans de Goede <hansg@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/6] dt-bindings: power: supply: max17042: Add a
 temperature io-channel
Message-ID: <20261228-ordinary-prawn-of-luck-6a8e7d@quoll>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
 <20261224-b4-max17042-v2-4-56e1d576995b@enser.io>
 <796e7bed2f9c5e241c887526f1bc05f277be5453.camel@linaro.org>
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
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <796e7bed2f9c5e241c887526f1bc05f277be5453.camel@linaro.org>

On Sat, Dec 26, 2026 at 07:37:34AM +0000, Andr=C3=A9 Draszik wrote:
> On Thu, 2026-12-24 at 03:28 +0000, Erik Peterson via B4 Relay wrote:
> > diff --git a/Documentation/devicetree/bindings/power/supply/maxim,max17=
042.yaml
> > b/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
> > index 2d9bad1c658c..44ae3bc07844 100644
> > --- a/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
> > +++ b/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
> > @@ -43,6 +43,15 @@ properties:
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Resistance of rsns resistor in mic=
ro Ohms (datasheet-recommended value is 10000).
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Defining this property enables cur=
rent-sense functionality.
> > =C2=A0
> > +=C2=A0 io-channels:
> > +=C2=A0=C2=A0=C2=A0 maxItems: 1
> > +=C2=A0=C2=A0=C2=A0 description:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ADC channel that measures the battery's=
 thermistor, on boards that
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 wire the thermistor to an ADC instead o=
f the gauge.
> > +
> > +=C2=A0 io-channel-names:
> > +=C2=A0=C2=A0=C2=A0 const: temp
> > +
> > =C2=A0=C2=A0 maxim,cold-temp:
> > =C2=A0=C2=A0=C2=A0=C2=A0 $ref: /schemas/types.yaml#/definitions/int32
> > =C2=A0=C2=A0=C2=A0=C2=A0 description:
> > @@ -67,6 +76,9 @@ properties:
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Voltage threshold to report batter=
y as over voltage (in mV).
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Default is not to report over-volt=
age events.
> > =C2=A0
> > +dependentRequired:
> > +=C2=A0 io-channels: [ io-channel-names ]
> > +
>=20
> Adding the reverse (io-channel-names: [ io-channels ]) as well would reje=
ct
> a stray io-channel-names without io-channels (similar to e.g.
> maxim,max8903.yaml)

It's already done, no bindings need that.

Best regards,
Krzysztof

