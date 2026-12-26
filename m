Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798270293;
	b=QEDyb4zooKsX4f8M+Vs/albCVC0Sz59jdsBasBM5OQmxmtjQjOwjvcn+02X575Ri++bb
	 vR71GAvsX5J0zQS+cgD7bvDu+PcIW1s4hNoFjT2cQNg+jiaz/0HC0VsUQQx4oJF8JkIYm
	 Q6Jy32jl8+Eub1eA3CK794f7/n1OMRd7TLMJnKnfPRFKNgm26iSxYr7TblHPCF0szxSVt
	 fIhEnv09NhpuztolVMwISOitW0qAo5zYiXeMj4vhNdyOjv+SNzkYNlrpyo9KDs4PfdT0M
	 H9SyK7vU/e8WHF9EejwQPCxNtB/mR9TNiWXCbPr9+EDoDucgrAIdOpnN21cO0HkV/vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798270293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=HF/w+uM+JRl2kvFQep3muwkqh0sMfVwfBA/Y0Yo0srw=;
	b=Ln1GwZbHmLCUoPtameYIGZGsK9bBIbv4BxJUqqgf1VFlwI1rituNsY8i4QKQATiI3Uet
	 p8MDycy7XEiyCW/WgrUjMFphnVxI0Edni/3GIVhgOfr3brjxW8799zPrDwzEj2KoCFPPs
	 yOyFfnyXYwp0C60SGPZI7dFJopToL+QYE5VKgqMEY8HvyXcuEVp0j4mRZoWzoKqPT7dhS
	 3pZfr8s+sBX1ZtyV5NY1tQAbcFvN6OHZFj1IR3GWNUOWFHD7HosMLRMY8KtT5RNgx/SHM
	 GsE26eRPqA5vQ6HlESHbevmBnbOn0b9UDc1sVTeqjlTynLUcYpHOtq/FGF9tQsV5OyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xxK6A1Wd;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC09D606A31A
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 07:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC09D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xxK6A1Wd
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efce145bdbso2329097f8f.0
        for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 23:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798270290; x=1798875090; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HF/w+uM+JRl2kvFQep3muwkqh0sMfVwfBA/Y0Yo0srw=;
        b=xxK6A1WdvxDnzDiaOM5jN071+cd7j4AMcOcwN8MESVSOkjslzrurH8tKMj0/EVsFpz
         uBb2W6Pelg+nHDsC4B/7JA/XBKgBYV4olhPx6D3r2cfgkPsXGyuvDnJR2AMl1FkAdgWq
         c9uSK/xpwgYxPDKZDtkuZqBpvcYamLnZaqqPECHfF3qWjwSBg2RFpzBkihZAfAdD3slv
         eJBvRO7eWS0Fto4EYuiOq8P651D2C33XnxDNP7dCXHO7KjyR7xqmx+Ysn/sdmwAZiq73
         5B5HJs/sBsPOHE7yrPvRiJ3pgR3sgjyEAGNDhoDvFPpQ7kM45HEz0j/pjv43wnpOMUaN
         wVfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270290; x=1798875090;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HF/w+uM+JRl2kvFQep3muwkqh0sMfVwfBA/Y0Yo0srw=;
        b=DENs7OhTvPtj2kwV5RFN4Gv8h+3QMWY6yrBGlzKFThHEnWMJmdjT/c17Ayy2WE1247
         rOF1oLCBkubapguShbaoo5cvLmbUv+XN8wtcnyV0PRqGzffw8PJOs0DPTTWGGfiX0de6
         49Si4Bn+olf3Y/os6zYAEvxig+K0zD27oUrV7L13xmrD2Bkh7woqURAS33+FCOZY/HZc
         4kcRQ55Kn0xerGrZWXeiAZzBwpdi1cu8JH7dMe7H/8ABqjEj8T76NmXIFBXC/TGU2ioH
         CMB292nsxl5NWwlae+fQ2ocMspjpry17oQYg7O84ip/913ZLRzPfU80A6TOxOzV9fzNN
         0hFw==
X-Forwarded-Encrypted: i=1; AL+hErHexnbzrttbiiNv1I6XmS0loFOkktnbQpPq9pZN6Tc8Djcvs7tWyPJojjObPzMUM2BnI6D9VETtrw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGIdPTFJy8NTzOUdulFq5vDU7Yr5V/GEoHz3bFRU6YcHDyg05uJ
	PrhL4iFsrR5KnE8AB5MAwkCfCMxxdzB4vqLzoWwjJDsOKreDbMaLjxwc4lxifwwZ63I=
X-Gm-Gg: AZFdTZeWAHEgdoJkRr9+ixVJQxgpYhh/4CD8LgqacCYzoy29fdsNLtVq09e2RRvRiyU
	KYlyUHAg69evxZ+rNWY6bRrvT5qIfeGvhtjUTvdP74YjcXjSkkfwQW5EFtcVLH678Zlfgz90rFs
	/5NKwJk+bsrxhCkqldfm53/m6EpI7jWEXV53aGiD/fG802Belx44pm6Tz4/TIgTR6WRqXNE0voc
	b9iSEVLQOg2NqL+yrau8fwlvmsmUh33vNqMkZyDSi/xBuXfpqjo1/tSL7drrJR0q268KKNIYThh
	6LG4yaUoCEyyIYEzduKEil1znUGD1DJtXYSkBdyc46hPGFPUTEUgIGU/2hETvm6aqUw5LgGgJ3T
	22ixi+pUmbswkz9A6WeGtClUBv4a/lV6ybOy0Kkl5ctBz7XNdq+KbnFTZmtb+jBx35+3UBg56fe
	NB1QxFCT4gFjvTF+mQas3KUbWiby31KVoqem8j/vuSRNPR64Le9+x/BTbFWDL9U3dUN9tLCXvQc
	2Kb/RqYds3bzoVmIrZf9Do0PEEs2fi32x91JFow8ohZW0FfosefJbhyhpRAyFlI1XATkgRt4MOc
	gSDRfpk2F/YEtlggQFBa+PHcpcjJdSDoScrYpwTwn5jzKBlUK+CCzjM=
X-Received: by 2002:a5d:64c8:0:b0:4f1:580e:4517 with SMTP id ffacd0b85a97d-4f1580e47f1mr6349714f8f.11.1798270290362;
        Fri, 25 Dec 2026 23:31:30 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm21759083f8f.36.2026.12.25.23.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:31:29 -0800 (PST)
Message-ID: <a5187baae012826e93ce998fe01f6ab03e67d6a0.camel@linaro.org>
Subject: Re: [PATCH v2 2/6] power: supply: max17042_battery: Report
 cycle_count in full cycles
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Sat, 26 Dec 2026 07:32:18 +0000
In-Reply-To: <20261224-b4-max17042-v2-2-56e1d576995b@enser.io>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
	 <20261224-b4-max17042-v2-2-56e1d576995b@enser.io>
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
> cycle reads 0. The MAX77759's gauge counts its Cycles register the
> same way.
>=20
> Fixes: 086ef502c202 ("power_supply: MAX17042: Support additional properti=
es")
> Signed-off-by: Erik Peterson <emcp@enser.io>
> ---
> =C2=A0drivers/power/supply/max17042_battery.c | 3 ++-
> =C2=A01 file changed, 2 insertions(+), 1 deletion(-)

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
