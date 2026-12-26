Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798270267;
	b=Cq9QvXjxcmMUwXLkpW2eMqvKuBuUTfDcPlIRqUJ9VDOq9cvb/+cUVnw9e66pwtnYzeeN
	 8rm1mnvEi59CMz0qQafosyDN8e6YjX3hasjIiA+Sr7MJtie7eW9JzPG6fhByGmGnr33rU
	 HnhsAtgGC6jwR2N5XE4EgssGoCPMELQr3GO9n0S8pTEMTO06iOiruafRN3thGYxWwjqUZ
	 WCl3AuABhiZPm+K3Z4AXNbA/6Pt5M+KfU+IimeA8iGYbczcU8Kj999AOPvlQz2wWCuMUw
	 KR8qA8ANnAuCGH2EGZOMfXSx4k8ijf4vU05CVRx0Ijgb9AubAaylJTMen4qXbOb8Wdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798270267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ALmuWtKhlDLoG7qMTkhJfE8GeMbaySIbpPYH1i/ydfQ=;
	b=edm4iFehgz5HkqxAt85uYa21xyG57uO1vfANopHJVMsO7YkIeHrs6gOIgIa7XRwCCrqN
	 sR+5trLLHsOmgVXx9tWQ+LfINjLYQNG+5/Ow+nxo0cgytJjMXloSgsESTwn8ohedqmMeE
	 Z9aVuPPtqwDnnn1srOtcJ9lORJK5Xw/efe0WuCkaFMq+NRBBWoN2nlhI/w3XiKnGIE01N
	 yX54xboKcn4+nZbf7f9CAPN0sIU+mRg+xM2aAS/RnTBTxWTLIucZ2/UeWhByYpjDBeMNx
	 eyNUSOk+Wld1Q6iyhxS7gQ4Ta6rdkD4U7cCCGk3VpvTJc9+zpu8ibuqovJ18B30MuGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eYaSrY6F;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFE9606A31A
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 07:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACFE9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eYaSrY6F
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so26204525e9.3
        for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 23:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798270265; x=1798875065; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ALmuWtKhlDLoG7qMTkhJfE8GeMbaySIbpPYH1i/ydfQ=;
        b=eYaSrY6FhCIAGOToO7qEDFkFcGu3jqnGlhMzhO86y3jyIpc6KN4v7ZyAl0ua8qJagw
         dCnB9gnT432X7GvHIHl/xu4sqmahvX8iRN7uex8upHk4u7xkMGqVGioeWYLTPyh9Nv3m
         PFvdcyxSXdFQ39PvrlSmZG+GSKtVmszKezAxhpSHd+Xu/b0+RoNMofnKFOnFTZxTHDer
         weejSZdAevYh2VW2qSlZXrBlnMFru402UMRkPMFiULm+OdAuJst7XT8iYzIjYqhWbuZZ
         fcnLxFdjLcsGv1EFDBoM3gHcxYv6nGKDGBc6yyPBy+5SiC/Fb+rNyPpdonSFz/eDLWyw
         Y3Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270265; x=1798875065;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ALmuWtKhlDLoG7qMTkhJfE8GeMbaySIbpPYH1i/ydfQ=;
        b=BefBGqrYew1HT7cZs9qLu8PdFqM3bJDyB4U0H2N1x+bChvDIa8HwmAyonKGrcax9kC
         O3o2QRPenWaotdPFaj9I3QgRKvzBvKI2z2A2uZLtVZHccGaUaPEUx8C5yLAapz+iO6dR
         7tW8sHs39YUDmhZ0fIHFL2fwO/k8WSP/nRdjb03RYasDzOpovkDh/2vI0E3LLyiqtzWn
         XnnfP/ETyAgoCw6sXbfQFDYkhXmQ774Ox9AT2A4SxrWTBZu7NDBZpdH0B/CSEZ/ul720
         DYC42oLlCo/epRqt9IqNgxGYv70Ur94kU2y9conP+4NRacqL/ldSmL5bCm/WfAKOYvA7
         vh9A==
X-Forwarded-Encrypted: i=1; AL+hErHxJqrXBbKDIkHUZ88VA9fcDNVzc0z0mg3FpfG5PWVFRCukpBXurxX3XOuETucZPukqWbqMnGAJWQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEfTaTHfwCk0tl8Q5etq7z/tovFpRpVup6mCxVs2/fnFrujT4S7
	LIqhH5P4Ihu/0/R/iWEf+1yvuxH6RJzOiz02GoxPI8BUA9rB4Y0aizvmJihzTA19b+U=
X-Gm-Gg: AZFdTZdM3DstkmI/D7W6XANa49A8gcCOWjnJfe2U2qGO973jcI7Ny6/WJxmFCshrNum
	dMPFEcUyGFa1JblEpJZKVscvHXUsPTBu9P15/1qp9JmEpA8/2dZFQPdavke1BiPVr9wJId7XMTB
	O85v6VykZ32Wlhde9I+URgZ3noDIMAFKsfqKwebGFBIrXQ5Ytea8y2Ji2Elau3TCW++5G8GVpXE
	i+Vb2bFMLDM1p8HjvbNqRkj0ufeEyHxZUVKtv3jPIJqHfj5QGDLulnZGzN7t1NHXfCGAAuyKP0X
	/nzw3Wgpfq2fRG4yVOSc/zQ3RZdrTf/MbSGRBk6GXIhRbQohDyfEQ+uXvpkvBPNZXeSB7wlpvwM
	jEj4IkdqYUhPJMRBY+2ol8Mu932GCbaSjVDF52pRy7P2Pdb9Tqt4wCg5ejzg99Bl7WLgmc4oGUx
	R/AVJebp0QSA0F6joONkhAW5RWlnzysCV3fh6K6EEu2EMUXL27GK3P+3Ek8zOYUIqXvCQcIzhMI
	prUXN3w/Omfo/AePFeCAsf6S/n7gtmGF0nvEEgLwOfuksz39NF/SgjYMwmdgeMOF+ufXHPrwF+Q
	O3roHJ0bBa2EJeK1+HcymFJsvyoEHlXRyljMepHTZD84SrdMaD+cJMs=
X-Received: by 2002:a05:600c:34d3:b0:4bd:96c1:5643 with SMTP id 5b1f17b1804b1-4bdcf8b9583mr217667635e9.29.1798270265126;
        Fri, 25 Dec 2026 23:31:05 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm364144285e9.0.2026.12.25.23.31.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:31:04 -0800 (PST)
Message-ID: <f461c1ad1c3dbcf877a483f499528de147ee838d.camel@linaro.org>
Subject: Re: [PATCH v2 1/6] power: supply: max17042_battery: Treat a missing
 platform IRQ as no IRQ
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Sat, 26 Dec 2026 07:31:54 +0000
In-Reply-To: <20261224-b4-max17042-v2-1-56e1d576995b@enser.io>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
	 <20261224-b4-max17042-v2-1-56e1d576995b@enser.io>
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
> The platform driver serves gauges that a multi-function device registers
> as a cell, such as the MAX77705's. Such a cell may have no interrupt,
> and max17042_probe() supports that: irq 0 means "no ALRT interrupt".
> But max17042_platform_probe() uses platform_get_irq(), which logs an
> error and returns -ENXIO when there is no interrupt, and
> max17042_probe() then passes that negative number to
> devm_request_threaded_irq():
>=20
> =C2=A0 max17042 max77705-battery.0.auto: error -ENXIO: IRQ index 0 not fo=
und
> =C2=A0 max17042 max77705-battery.0.auto: Failed to get IRQ
>=20
> This happens on a Samsung Galaxy Tab S7+, whose MAX77705 gauge is
> registered by simple-mfd-i2c without an interrupt. The gauge then works
> without alerts, as it should, after two misleading errors.
>=20
> Use platform_get_irq_optional() and treat -ENXIO, which it returns
> when there is no interrupt, as no interrupt. Any other error is a real
> failure and fails the probe.
>=20
> Fixes: 0cd4f1f77ad4 ("power: supply: max17042: add platform driver varian=
t")
> Signed-off-by: Erik Peterson <emcp@enser.io>
> ---
> =C2=A0drivers/power/supply/max17042_battery.c | 6 +++++-
> =C2=A01 file changed, 5 insertions(+), 1 deletion(-)

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
