Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798270607;
	b=pqCO42jeAeEND73XI/arDjSp6o6DeO8pUqQ5teyJuYukOduTQ9g4CTdi4xV+5r1B6Ius
	 XiaUl0u7+cjhPumGIVtcJeb35iYG1Wn5pw1i3epZcAn1uh9GNzNQAkfYPcr+7mcRyoUqZ
	 nUGKbfuczzaZ6ZGILS2ctHA/izpRXlo15HUP10CI4peCK2ucdXPS//TsAkHmC+ktZYBWo
	 c1D9oNNlWEPDXNk9sZiDqPCcBnxdxdYnYqbt0AXWHSEAYuL7t2RecIaWlkUB181E8dUcJ
	 m81lIOr1RgO/pxQKTAbYp1i4noKCuRkh/q/Yt1eQgUHbqdHNh1dOCRvV/zi4y0GpRMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798270607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=35dycThSXj9SdZtlfcujyN0Z1DKuioBkTDgcNpg/Iuc=;
	b=DG3G98qJY8x4XPnRfyHbO/4VHo47szYNcKyhU/xpkOt+o5xI2RCK0+4EvlU9YT3hXURi
	 HAAdid1YS8EhmsBY3Y7beiY3oswerOp0JhOtjDkXcmNiuCsS0bjCP8GuoyVYjd8bg88yJ
	 gVzUTZ7R3KzSQNeVx7MVXTboNxvD2tOvVkIMvoLRY0G2iRROCoCnyAKXvbsUAT+fwewHv
	 dXOef/Un0UosfhljYgffank0JR+dJeBYtm8/R0qF6hwCZWBNlLDj/gtV40BoEA9ZwQQP0
	 42GbOMFIQgS5zenvBPXj27fGfSXftS0vnrdWKRdiuR8SEA4VTjr8sO9L5yFe9of6+EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="H15iZ3/K";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D27606A31A
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 07:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12D27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=H15iZ3/K
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so2175086f8f.0
        for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 23:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798270604; x=1798875404; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=35dycThSXj9SdZtlfcujyN0Z1DKuioBkTDgcNpg/Iuc=;
        b=H15iZ3/KMV1eQSNlglCCLc8SSZjqUDPtRhw4GmR/qNPYBjW5NyM3gf1t5+g1bAS3hr
         FSjSSqDDTrdvAIT0PGdIyWV00cACQJQSL8wpwPYEXdeqpioEDfGJ5gPpET29pQtTh4nS
         cv8Le//+RgoQVYsgSfbpObWBcibJBmTXJGuOoJDPXjSj8Ao2IV3+Z38DZv4HoEIHIpck
         aX/lLTUx5KJBdX0RGGm78GvRt+QTup6mGswlXPLApCNQi26LC+Z5sq9YnAlJWHUWRI9S
         sPNmQQMV+6UVUG+SarNXiW+uVYMWV/am7QVxoZxCkod2xGJ//J3NAY9DWC4HCOrbxu2Q
         UVyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270604; x=1798875404;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=35dycThSXj9SdZtlfcujyN0Z1DKuioBkTDgcNpg/Iuc=;
        b=xnEtubIJU5qXtptcjLidIyhOiNWu4Der2Twa89ot/nxYdrh/jZ09YTed6amyD/XuRJ
         EZDsV7wRUMnkoi09+jw74D81g9TZNRPVjC4uvp00Ovxm6iPP5xu0fn7uPB3nG56mm7ii
         XfV//u8q4xuaCOCQyNkBRcTuWC2pKLhyu32BFANvw4DFHmyX0J6T4edjsI1otFdPFixh
         Nzg/cnUtuW4zISR7hfe3YiTLjgQPFSPzXPpMVsoKqiSG+OEQZHiXJjBw76djbxdfUER1
         dpvucgFXeC9be7aY3vt4xEIZ24BWJKuEjVzrhMvODLqkw16ecpzn9epQ9/UBqfzQlU9N
         +GmQ==
X-Forwarded-Encrypted: i=1; AL+hErEJmwp0hMI8lGZwi+NwTnSaFUiJ6bvW3RQOcDx9L1ZuhIo2fJ7JhIuJN1wsyYMZxGbWUBzbwa8C5w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGNqJCMB2X5twmA01r0KGNiB/N1OPatmh9wD/ggYnxn8IoS5eAo
	WsQLBo1ZKl4Pfp6jN2pTEvdOW8X8o9jVJoubt5rxJA4DmCRgmssYpH9WkulT07fU4io=
X-Gm-Gg: AZFdTZd/fVAz5iJsp4348arKY8ccUjaaRiISzyO2qFxpzmoqPYgIwneMWfiV62isg/D
	IJnNAIqJMhdRtqMgj9UKX0/Wj98ra1SIaFC1IcuHLsm9ecWZy9BK3fbMA8jou+SJq6ULtOIO8fO
	8mkKcnEPactTrQ1cEsprVTs3+2lLmo0oWtOOyA+9PeAWfNcVLYtqT1xb8Asu7BykoAJm6xFoZL9
	sCt7gvMqDLkzVGt0umdJySm1EIKfTgFbvVs5afkQWSxx6X5Ha7WQGul6QI7OJxWxccNY+/ialOZ
	JmswOYCEUJnr8jt50gjk1fr/eeZV+lxmllxfDWWsjQp7tJ0p3c5gjoAL1ylzWzfbgjM9b8Pv8AP
	zcJfrvPQXfBCWEYSZZX5aopfhgI8I2W02WnghTY0g5xEgnsr/UWQiR3oHUdvt7wu9G7ofCtBv0D
	2XTDufJVIIG99NRxT3g2P+x7Fu1woPeEd5NdOXaZZU9AWdOIpR4gGngHhTieWVlMvieW5Ol90Ti
	4gue7y14S/6QAcfMYRRE78gWszOst4QXNhMCtRoP2FbnlVgV0oN9O4KWzky/iXvIduQg3XrRgk6
	f83bMA5N/Sg3Bm7fDf+ceCuHvDzCz0UTDVhIHnmovabp8C7/JsFPhzW5kkNTkqYzxTHa7YW29yF
	S
X-Received: by 2002:a05:6000:2305:b0:4f1:5210:8d10 with SMTP id ffacd0b85a97d-4f152108f2amr9493736f8f.17.1798270604491;
        Fri, 25 Dec 2026 23:36:44 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efae474099sm40686457f8f.1.2026.12.25.23.36.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:36:44 -0800 (PST)
Message-ID: <796e7bed2f9c5e241c887526f1bc05f277be5453.camel@linaro.org>
Subject: Re: [PATCH v2 4/6] dt-bindings: power: supply: max17042: Add a
 temperature io-channel
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Sat, 26 Dec 2026 07:37:34 +0000
In-Reply-To: <20261224-b4-max17042-v2-4-56e1d576995b@enser.io>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
	 <20261224-b4-max17042-v2-4-56e1d576995b@enser.io>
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

On Thu, 2026-12-24 at 03:28 +0000, Erik Peterson via B4 Relay wrote:
> diff --git a/Documentation/devicetree/bindings/power/supply/maxim,max1704=
2.yaml
> b/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
> index 2d9bad1c658c..44ae3bc07844 100644
> --- a/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
> +++ b/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
> @@ -43,6 +43,15 @@ properties:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Resistance of rsns resistor in micro=
 Ohms (datasheet-recommended value is 10000).
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Defining this property enables curre=
nt-sense functionality.
> =C2=A0
> +=C2=A0 io-channels:
> +=C2=A0=C2=A0=C2=A0 maxItems: 1
> +=C2=A0=C2=A0=C2=A0 description:
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ADC channel that measures the battery's t=
hermistor, on boards that
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 wire the thermistor to an ADC instead of =
the gauge.
> +
> +=C2=A0 io-channel-names:
> +=C2=A0=C2=A0=C2=A0 const: temp
> +
> =C2=A0=C2=A0 maxim,cold-temp:
> =C2=A0=C2=A0=C2=A0=C2=A0 $ref: /schemas/types.yaml#/definitions/int32
> =C2=A0=C2=A0=C2=A0=C2=A0 description:
> @@ -67,6 +76,9 @@ properties:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Voltage threshold to report battery =
as over voltage (in mV).
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Default is not to report over-voltag=
e events.
> =C2=A0
> +dependentRequired:
> +=C2=A0 io-channels: [ io-channel-names ]
> +

Adding the reverse (io-channel-names: [ io-channels ]) as well would reject
a stray io-channel-names without io-channels (similar to e.g.
maxim,max8903.yaml)

Cheers,
A.
