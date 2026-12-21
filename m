Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849164;
	b=Hcu6gwxMBr60G8CzgvF1sTvibpGM8W5seLBnv5RNuZyZY+3gAIW1mYM0PmQGl7rUehW3
	 iKcSU1kk4Ya3G91QEu97Q61062OPkCRySxYTy7Neb+QDQZJOBxIV1cDK34wZk+Mt/1oo/
	 Jsjqc/U0ax2fxhQdmO2Yuqj+bLjVKXjpLtsUFZJtD1Ht4cbKsdWuNBDDGrAgznoogHXQs
	 E9NpY2ffEYHxr4+Al3LRBwzRoGqxoErsPAotgskz4U771N4wtsKukda75Nn/jr3hxTwMu
	 HTud5ao4bKJsXX1At4Uwo1hfARQXGMrcMWJwWayk4yjiKPMHs8loR16/U0EcHJn3nvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=6H5jYECRxUOOiBfh3ZTJUq0wDRS3NQT/LwAXdSgxF44=;
	b=ir+4bb65hOBrZUe8+depel+zY2sBtcKnT0grAL486D3Knz7y5Qm5WrPvmDbvq6U37cIc
	 2OQejT6A2u3HgHeeZq505ILLdid1UTlR+1c9YNjJZGrV7K8kXJmkdZPnBB79faQ0l8m5q
	 qYcILPuLvwQNxUSDaK1MJkHWPCsr2rHC6nftaXvBVjjUuEXyUHf6fnfeilpkM4OCERz8M
	 7czN7ENCpfAqWx1xBnei+jDr5LoM/H2xjg6cqKclMEiemvQpnrCZizjbAFg5NREy0fAt/
	 qm1cp4A1WwZr6DGVtTen8/iTxwQP9Yvmwk1qXcyhpQjTP3R9QaSkAJfdM+EabKOffmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ADmAyZKv;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04955606A332
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 10:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04955606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ADmAyZKv
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so28463075e9.0
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 02:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797849161; x=1798453961; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6H5jYECRxUOOiBfh3ZTJUq0wDRS3NQT/LwAXdSgxF44=;
        b=ADmAyZKvtNtd3OcDwzM4oh0M8S3wcSBFuIt8nyI2QMT1Tu4E8csQIVZxnSBrf1pZg0
         mFCS1oFde48zUr1CuzipC0CLkT3eEjkmFm5FchXF0cV6nc78YEmhYqZj2DtRB/Th8G1v
         VRqtzf6rQb3q1GfSDmiWvTN+IDb2R5un7t0/oQo6GIrxbtcJaNlh9NI3BDyjNhK1pbAF
         lCBATGKi+Uxxuat9OywXN2p4NUU+yIo2PEpG2bMYHe7Vwp/GSPZQQZUT8+/cexVBU6MM
         iYWFXv+ReZh5kw2+Q1jHg3E7VHjcXeWY1E5UM7sb7SaQ4a4H/x7No+zVvjiarSJ5j4Fb
         vung==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797849161; x=1798453961;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6H5jYECRxUOOiBfh3ZTJUq0wDRS3NQT/LwAXdSgxF44=;
        b=0hIguv+JYDVZ0g6IX2s5evbzRcM7+wv+KBDmvUkyy/K/qB14WHx0e6h2IhSXpC6RO4
         q2sMjbGpyilm7HzGbieU+WsHRA29ApJXSaV5mkyRrXG+sBqTcsX1jSqh9YAPCrPzHWQV
         xmd4qjtqvtQoFyXJ9fa0wHADQnEVDriARWjToLuzLdY2QTHbI6BQXcdHkoVHhTPUSlis
         mq+Qp9luzqfhemk5gBHDAgAqHmdaN17ReEscbWLfMXaWsd1OMb/kvQ3AlLtUM0kZNwfP
         WNlu4QwD9bdMSd/vnSxRVAg6tleA1o2OKrpB+TND7QqI5A4U5zKZFZp2jXIp+9J/pLD9
         3i0g==
X-Forwarded-Encrypted: i=1; AL+hErFi+B/oGNMUj1FIJTKQM735OrhSpEN8Hc+kKytYREZHp7McvAYeb3pzak073nPVTlgrltUZjsAhOg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJe7iPeyeOsuFSqEeAwAIjNE8SMOdTR2dXRGCoR/2MA/Sxz9Tv
	v6KkLiWsjFqSG4ImSvitQHd6S1bqn0+24jlQVqhOMD2HsQk+IvAwHijduDyznjqlaaE=
X-Gm-Gg: AZFdTZfaDBCBHMYwZnWuAcnPsAvk9oQjo3HSUiCl7lecwsUVgb9ZBZyPj1Bobj8jLJX
	NyZWnQ6uTYXiyGt7njECfPXnHYiI2TYDS+MJc6Y4GtX6gAVUtpY/CGPzyh+C0a6ieJgoR7F3iRu
	HjZ+4IOUUcjx+mUVFldric1i2mVt5TYeElFQ6b3SUlRkFN62CZBgudTnNFDh0IkPfajT1vDz1RB
	ObUNNr9g4lBJ9F9/WG2lOoNoB2bYidsir1+KlwnEDQrDLYGMwCuQIw24ogErmgEsjdWKNpYCKWg
	zBFlraKzy3BThFLn+Bia/p46KMH1B3xR5GqQiiM0+H3sUaphINUX0PKfaNDMmeUqCv1UQKVZdmK
	eznxWYl6Avo4fUJRQEJE3/BK4GjRn0qxKgIXSZOWUlDHTHx855wgmrb9+JQZC/BR+XuS2hinXxE
	e4DqEGpDPT1Dx0xHYnz0AyrZ6gyu/vIJ36K6EmoAIzyXzPAj91h7ufDy5fgAEaguT8ZG1aU2+4h
	GMe6FYdUULiMDhNudfdEbMMbQ5Yi0QqlxXSjLK2AqYWh4mxNLdXObvTKDJVe4psWWs3Ti/43QAd
	YRNCxtFTSAJ4XcypnFuCsbBkXy8lEPLgVkG9fieIsqEahC8cEBF+Q44=
X-Received: by 2002:a05:600c:698c:b0:4bd:b787:3d6c with SMTP id 5b1f17b1804b1-4bdb7873e21mr82235845e9.12.1797849161470;
        Mon, 21 Dec 2026 02:32:41 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36873absm183187185e9.0.2026.12.21.02.32.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:32:41 -0800 (PST)
Message-ID: <62ea66062d92e43b92db6f3c3c7fb1b2f4b442dc.camel@linaro.org>
Subject: Re: [PATCH 3/5] power: supply: max17042_battery: Report the Age
 register as state_of_health
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 10:33:27 +0000
In-Reply-To: <20261221-b4-max17042-v1-3-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
	 <20261221-b4-max17042-v1-3-90ae61a26cc5@enser.io>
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
> @@ -392,6 +393,14 @@ static int max17042_get_property(struct power_supply=
 *psy,
> =C2=A0=09=09do_div(data64, chip->r_sns);
> =C2=A0=09=09val->intval =3D data64;
> =C2=A0=09=09break;
> +=09case POWER_SUPPLY_PROP_STATE_OF_HEALTH:
> +=09=09/* Age is a percentage, 1/256 % per LSB. */
> +=09=09ret =3D regmap_read(map, MAX17042_Age, &data);
> +=09=09if (ret < 0)
> +=09=09=09return ret;
> +
> +=09=09val->intval =3D data >> 8;
> +=09=09break;

Correct for MAX77759, too, but like sashiko also noted, this needs to be
clamped to [0...100]

Cheers,
Andre'
