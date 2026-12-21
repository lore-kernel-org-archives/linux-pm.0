Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851256;
	b=e9yuF4K0YIVEVmfX4OmFU9VG15E5+budxWgKDEcyhRCsKPEds9JaErzo69/ZrHP04yAg
	 SikGY+PpzcKj0srOmPd5Y7FoFOapg1M3nzwREL9hKvMQdAB+tJyoX9WVWbeL1ZBoWW/DS
	 YEBJerFYPrgSq7riEzqPU888cmod3uohcBws/W7YTsGF+jVVmj8rrwu3620QxgN9sZWJJ
	 LPWI46JofEeFdeieqDVJ0bBcgtgVGZzqyXtfFMMP8f7EcX+P32dejozC8gMiVy5ozsAV8
	 DIZrWncTF5zNIXSP10PClbRhnCQ2vrroDKkYRhvejFsoSHZztLzrateB/bV8I2kJEBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=e+KinlLS8cm8RayWQ1PXudhfsKFiY6ZFm17SDaUtQzQ=;
	b=eVHSsN+932sFIrp8yKncLM+/vhnnCh83BeK+OmvvnLScZ6tbTDoZXWr2xsHIgn3qtYip
	 XrXgS7HvMel2v0IvInOL8GhtTSx+ZMASXxmBaJITgnYhF4KEh/reL2zBIFlKRhggOaWWm
	 Vp4vOWmRZvaAnIvhj6BMG5YKpyD3/OT01raDcqTvfOYcmX6hTeei8CZgqknBHlr55wsl7
	 +Q7WWORmVK+T/fqdxMzj+ER0cefKZr7bWU47sOEUaAj250z37jEgUi+FWEuQ9FZAamijv
	 epPDlrgrtxtJmRValTqktWEJOmVDLyv2IkcgHBw/DWCdJ2Q1F5KRE0UOw+pGZPy6YGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=g5jwWkcP;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D45BD606A334
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 11:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D45BD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=g5jwWkcP
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ec860521d9so3475131f8f.3
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 03:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797851254; x=1798456054; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e+KinlLS8cm8RayWQ1PXudhfsKFiY6ZFm17SDaUtQzQ=;
        b=g5jwWkcPII+csfERJ8XrItdsZZDK+4if8pNA+enMDbk4Cv29PXMekPrSSyMF9p5ARJ
         7lV7ELs7aG88fwro0klg11nt0SbVzpXSXea6JUYtozjUAXTEYBGHgH/wggprFTS0PAFs
         UHdY2xCnfsUxQK1sLCFOciC2i1nLrk19ctVAeBIaBZRlM+5Sa4H3O59Z25aOKgCqJzZs
         iB7PMCGIDl8RIuyVUnTBVRUV4hNJ7s7A8yqOVHJKo8WfEwMePyZgo3wqeVb8FzA+A/Nz
         EoP0VC/9zy1JT4affhutsM0fpZWuvD5PBhtvz0rN65hYwh4g9++j33+SgT+Xto9e2qvQ
         mFtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851254; x=1798456054;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e+KinlLS8cm8RayWQ1PXudhfsKFiY6ZFm17SDaUtQzQ=;
        b=mevDAJiqqe2Y6bKWVqCHAunXpVy7s2hkKAry9nZskuapAu1NAoYv4SRmQ0++CjMfn4
         QEucvPicxHtSgEI6hHuu+j+hTLa5S+OX+KJGgF0MRloKu6x8BFLSnx0DH3qLTjuX9lwN
         silar8znBMvAVXgbDQPBEo3h6uu/6fWUf08O+HoQ74fQo9t8hrsXfhqTqfRJ2R29qaLs
         7flfA5qCfrJiWQSh/ssTdDh/dXDzoCfnDYHfJtwYr3e/zegai+cZaT26wWg7F+OtxDzW
         iXl3fuTTfJ7eybikGAI/VvBiPudKToPBEC4IDP6gJLdNvSx/hZs0lD4JzMl2Bt3xod00
         mwvg==
X-Forwarded-Encrypted: i=1; AL+hErGdSme2ZqeQrvLMyHjpNUtjJRhTtriJIJQ2wbRh8MKEDGao9MlSvB0t8m5m5U4wYVsqWVxL/oYi6w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHI2+aXhTcApUjibYFsumzFOZNilpVMfvq0UxAs6XgfzF0DMrqo
	uoerqh6yNmbSp//YTdjq8Pr3eD8XdFFKG3yoYD5o8vStrYtUrNhkJZ3KbHcXLt96t2s=
X-Gm-Gg: AZFdTZdvMxrQlCgUoA382qsP/zzjKsVefo/ymlbbyd1jAEsnwQjU0qzDFaMUMkejmco
	KkwBjjrZLUsOmJiuENFnAd1K7wPVki9pyG6KXu1JA+OEevJ+PCGKI4IIzHIYx7SfEqV4pEKcIQr
	o/9Hie6F9jg5398kVTfd12U4ZIYAmwYLT/Q08lNcwsvJwuwI7Cccui5tQ3RYsrIJxo1asfN3YJ9
	QW6jfEATnz4hM7p+gULUwoDgA2h4Ptfk4oyvflaBp9YhsCKoPMVp0VLXRfF6uboAdzfiU7VSjX/
	qG6zsw2Xvx63NG3wLBbXRtdXQxx7TzD2Zrqe0dQDRy0y0LFU2hXvI1sWQresIHZ0G5dqJ7VdGzs
	lQmddt5rOnFhY5UnYa7aXXWoiUkr59/sazvD1TgohOdCkTlPsPQjNM+iN+tneLewYCqA4lwTNZH
	LBIITsj3KwkEMyEi93c0ZOZd4ibek3vwBjVtqtoKJ1WA+JXosO3Dzh6FuX52RazWTVLRaZBwDn2
	GBRfYN8P+0LPzy8HswY6Pgps+ybKeRmNLz0zemPI2HV/gN1RIFfdFY+lEP30k1q98UCzVOwuenU
	UElvInSz4FNmlOWaK9yE/EAmOgmECyec5eQIizqWHdGJus9uKLpaKGI=
X-Received: by 2002:a05:600c:8b56:b0:4bd:46dd:e66e with SMTP id 5b1f17b1804b1-4bdb24f090dmr118093955e9.1.1797851254128;
        Mon, 21 Dec 2026 03:07:34 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm206951895e9.11.2026.12.21.03.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:07:33 -0800 (PST)
Message-ID: <154a721e48550437abf7d62ecb7706c161aebfc3.camel@linaro.org>
Subject: Re: [PATCH 5/5] power: supply: max17042_battery: Read the
 temperature from an io-channel
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 11:08:20 +0000
In-Reply-To: <20261221-b4-max17042-v1-5-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
	 <20261221-b4-max17042-v1-5-90ae61a26cc5@enser.io>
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
> When the gauge's CONFIG.TEX bit is set, the gauge does not measure
> temperature, and its Temp register holds whatever the host last wrote.

This is important. With TEX=3D=3D1, it actually relies on the host writing
the temperature regularly. As-is, this leaves a mismatch between the
MAX17042_TEMP and TEMP_ALERT_MIN/MAX registers as this patch only
overrides reads of POWER_SUPPLY_PROP_TEMP and
max17042_get_battery_health().

* The hardware compares MAX17042_TALRT_Th against its internal
  temperature register (MAX17042_TEMP)
  POWER_SUPPLY_PROP_TEMP_ALERT_MIN / MAX are exposed and writable and
  they program MAX17042_TALRT_Th.

* ModelGauge's own internal temperature compensation (TempCo, FullCap,
  RepCap, RepSOC) also relies on the host writing MAX17042_TEMP when
  CONFIG.TEX is set.


Still supporting POWER_SUPPLY_PROP_TEMP_ALERT_MIN/MAX gives a false
sense of safety with the patch as-is.

At least, the commit message should state the limitation. Maybe
a follow-up patch should write the temperature regularly when TEX=3D=3D1.
Something like:

* at probe (and after any POR init, which resets Temp)
* on resume
* on max17042_get_temperature() calls
* on external_power_changed / SoC IRQ
* periodically and more often than AvgTA

Cheers,
Andre'
