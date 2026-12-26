Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798270536;
	b=Oq2PWrI4q0cLsJgzLrLL/yDz+/mPexGjibG8mbsdqHiCI2p8q5VBGybPLB642czIGbau
	 03OAenFq5PvSaBBEptsL1XPDDXtbF5CnJAzeUWSEqWXkBfTvqUFj2AMYTMwZFKWPc7GzY
	 scLZukpaiMV2O3/r/J+aOilMWkZ2fH3TLhivDFdSmEA/6cgYAyMUzvYNpTva0wqcNjjiF
	 GMo5/+WoDBfmedAi3xNXIcO47lm1ZxNj3T7WheTRGhiTqIg/elttxzw5a+fYglOijVPLK
	 gXKKUf4g+k8p4y2vPQ/1Z+rrq113ENmEo/3FfpO/N8Bp5yaustnwhzY4UNlkaLmKKnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798270536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=iV70EwhNgmVz+JjtHNEIpabEjapsjGEvCgqCCuH67KI=;
	b=UAUmxEC91FGzi5m2MdYzjkdG+WQrA1na2qmDQlOGQ+pOv7rvqxOY8HXIK+2+qlVjAyW1
	 WUP5n1Jw7709qCS5lwVdGU2rqgA70VgM0Q8lR5OD5nnoKNEUL3hW86ohPIgQXrNbGOMXL
	 H4NrJBO0hRxBeEbdWt0hIQmfibT9rhlW06aoOqV/HzL0aYYdnL8J+N/3Yrqyp6eAup5hU
	 lzxBJCcNtbZ77PXgaeDth9J8E3fhs5TocgHoywefv617/e6hIZAoQdgVxbFihiJUsKIk1
	 zt0O5V6OJkgMbPhPN96hle4hrV4rpdML7/VPCyRwUIeBkt792nn+ILweKwetffo9H+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FUCANMvK;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2072D606A31F
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 07:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2072D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FUCANMvK
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso24606605e9.3
        for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 23:35:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798270534; x=1798875334; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iV70EwhNgmVz+JjtHNEIpabEjapsjGEvCgqCCuH67KI=;
        b=FUCANMvKa5gFMCz/OvSFtyYGIjnwU5PKPyF5gwh4PpxYBGcO7oUIPHXvTcbJy9QYzQ
         h0+WxSn4/Kv/jy4JyNzDAkpYbpFm3s1/0dX5u/u1LPjAn0ywdiOiqdqRxP9bF+8QYngQ
         1mNW8BvI2z6+xk6uUz6PJp89CVLgPxvXog2nsiw9MwRgtuiVKSvW3+i2rkCcDlndJyQz
         f17Ssf0AFXrR52lJekdwwt8L3QmPqSxTEgwdry+cQKk02isgKC0FBB9uTHh56w79IQcS
         EIYZFdi/6fbIr780NRX/Qev8bkIwhaa/1NkIpH+/wMoCD3mAG+Ot9ncHeJ87vPUGBodI
         G0wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270534; x=1798875334;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iV70EwhNgmVz+JjtHNEIpabEjapsjGEvCgqCCuH67KI=;
        b=FJjtPj3PiviBcgGIZgX3lC0TXn07zIY7F661a0WSFkIx02OeW9ARlutYGSbZ4Y/i/Q
         XV8uHe412FdjCQ/6ayBKL/ePLt1S7wxT5/90SYvOz6fIBTt26tMbZexxKZgPEi9sQf+W
         Qe67bgcZTV8MvbcIhkX3yrUw1FWj7H18SsILk8dgp9k6AxLE+Q5qviCNqCjmWjsTy9ZR
         Id5opO3IoY6Uz6x3q8IgYT5t+J/qlyruQPMRReNjIKtdeOGozbpnU/htw4QwXOac0elZ
         IxS+RCFcbBuuwWolBC/WSamcn2tdJIkmq3rtUHPLde2ticbpsBbUJ9jv8XCrn5MgVDqi
         4Axw==
X-Forwarded-Encrypted: i=1; AL+hErFao5+wg09XSYFy24zbF/Ih1QPoqB9wT3rI5ptkSG1csAm+gQruLZx0kcT2pA2TPU/UMHjnhy7mwQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHpjJgdc6UhbV/c8HinoiSne2xGVoVf1W3+PeZb8h5FgZk471A6
	rqhyl/gI4Q60Uux10g/M5oMO5REJziAcV1RWNR2PqAi47LRNPz4KvSL2qYhSiQnaSiE=
X-Gm-Gg: AZFdTZehBDsHMin1R6lUCQlzYe529nxwi323CQBVF7srOl8PVEVmheyjLllF8IbzVEU
	/CyZNFHyznQLQ6GbbXi4zHvqxY3PX1uMhcjj1SEidzVIXmVj86Oc0dkvXwzFO/De58ABwAttPXo
	sXXtz/2i+YimTpHm4ykiRlw5xJvsHaFpMab0S6ttcQjeecxu7eKJOr0eCAlbIFKup+dZJIXkIRA
	6kBhSqBfS3iHFw0RpsRJZ78UUcTKeyHSoDYyCyHunSWdZoElYoab4mvMx4Wz/+Ecin8zryl9eo6
	4NdRZjCp03C1OvWL/b+OmkWH0wFVBJ9Mn9X4Q3kvWgq+YTYRj4G1H+jVPn76fnL1a+kaVQZrhST
	5b6HOjWUVHPDhmJadg7WgZN0adIazt8LXF2Q76cp0enISmZG8GnKche7WVrmtfiShQyxjrCDCFY
	tmabgdH1r1pYpSnQYP1qUYKBu5jYiYAbPPrLt89Ss/ryCm7JWFBGScIYIHcQylG09JV+wy1X9ho
	755PL3W5tweA2ZjMOudfklK4Ah4MC4dPQ/LH5wQSVA5iyFW8H7ZXgTU345BqJjKiUqAsXcOiBvU
	MvdhdN8cIWQ1PE9ebjwaGdMXgfNbI8SxvRgPkfmxNUl/WEcvLxL4XhvxG06Hj4y+wW3ug5w+HMw
	t
X-Received: by 2002:a05:600c:c83:b0:4bd:a3fe:3ee with SMTP id 5b1f17b1804b1-4bdcf8ba123mr226606115e9.5.1798270534557;
        Fri, 25 Dec 2026 23:35:34 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm483838025e9.1.2026.12.25.23.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:35:34 -0800 (PST)
Message-ID: <e51020888cd229189467ef0e195d6d8e5bd6b4b4.camel@linaro.org>
Subject: Re: [PATCH v2 3/6] power: supply: max17042_battery: Report the Age
 register as state_of_health
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Sat, 26 Dec 2026 07:36:24 +0000
In-Reply-To: <20261224-b4-max17042-v2-3-56e1d576995b@enser.io>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
	 <20261224-b4-max17042-v2-3-56e1d576995b@enser.io>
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
> diff --git a/drivers/power/supply/max17042_battery.c b/drivers/power/supp=
ly/max17042_battery.c
> index 9217942eb59d..6c7f53dc31fc 100644
> --- a/drivers/power/supply/max17042_battery.c
> +++ b/drivers/power/supply/max17042_battery.c
> @@ -123,7 +123,8 @@ static enum power_supply_property max17042_battery_pr=
ops[] =3D {
> =C2=A0=09POWER_SUPPLY_PROP_SCOPE,
> =C2=A0=09POWER_SUPPLY_PROP_TIME_TO_EMPTY_NOW,
> =C2=A0=09POWER_SUPPLY_PROP_TIME_TO_FULL_NOW,
> -=09// these two have to be at the end on the list
> +=09// these three need current sensing and have to be at the end on the =
list
> +=09POWER_SUPPLY_PROP_STATE_OF_HEALTH,

The comment in max17042_probe() still only says "CURRENT_NOW and CURRENT_AV=
G
properties should be invisible".

> =C2=A0=09POWER_SUPPLY_PROP_CURRENT_NOW,
> =C2=A0=09POWER_SUPPLY_PROP_CURRENT_AVG,
> =C2=A0};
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
> +=09=09val->intval =3D min(data >> 8, 100U);
> +=09=09break;

Unlike CURRENT_NOW / CURRENT_AVG, this case handler does not check
if (!chip->enable_current_sense) return -EINVAL;, so an in-kernel
power_supply_get_property() caller on a no-current-sense gauge can
still read the static default Age.


Cheers,
A.
