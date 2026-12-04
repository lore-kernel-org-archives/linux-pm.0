Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796383461;
	b=JFdfDrsmJUYTvYEk5dXMHrg7IGg/NnaChCv6sYzeXh8wM/rDb51zYfs7o1b+3CTJWZuG
	 FJwTl+sokznE8tTqhEtLCMiHXX5WZfmW6AwhcW4ZnaA7JpZEd0eOj94Vll0ww2qRwFD/4
	 km8vbnMKK1Kq7kyDkcEHwGN65invDfevod9cIuDFcB3t/4mN6LyylEyZ7adnqhyuwj6jY
	 vrqArOCLSO0qcR0DQon2zBOumRDoKdN0+A0r0g96C5LS+dYZIG2XaJKXT8zb8cLAiBAaS
	 CY/xokrNvSKFLrbA6mTtU+fvBl5HzCzFqtIxsAK5GMAuff9GgasauuOcHQxrXfAZSuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=s+Qbu+mLNV99Z6WbC29woLi+9kaKGh01ZvH3DPdwTLM=;
	b=dUNpefs1k9+hqkquJEYOwamecPNq6WEBMSbdyDv92W9xPcHPKQ7zmRB47/+3cGkelCVW
	 +Oti328WjploDj0IMhMSM8NobVMApKqITICmMJUKUdrgA+C0TAJPblfP8RSpzgf3E/NRl
	 2B+FUS27ZqZZqgi4R47CKPDYzpZmBd4x31/uqlgdxwwS2vGVZjPE+0UTvI5UdHnkUpKjN
	 d9RtfHI0oZ657j8SEbFloCTuW9Mxjmje8zpw0L31hG/+EEhuGwj1RV84Cm4Ez7ReyJ0cI
	 73lS/lfoBV5EYcAiM8Ck0C27LEwbFAsxcxYqzZreTQJCFeW3ldzx4O3YRZSWzOiAz4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FWd7D8la;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1974E606A32F
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 11:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1974E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FWd7D8la
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdece95eca4so422022a12.1
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 03:24:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796383460; cv=none;
        d=google.com; s=arc-20260327;
        b=PRxpVQLFBZ+Re0dqk99tPKK6jqO9iuwyDMncXbKQgBZ9Nr7OCkkoDBTJoFffUhvAA0
         u73zWy9D5vcxcUe+lRGVrIEKjkt2zz9NcZ0xaIoPjU5KVnx05H+W9ulRQ1ljAskdp8JK
         Xcrigrds4/8uBDelJPesyWJ3vr0f60xt56zPSA0WWOzEA2PcfPbjyOmXcM13YSG12dD4
         6IssoVCgN04TYmkRPmw0ttfMKLCeSFF20YRsiYYuygTD6FdJ0cdX7dgZx1kITBzGYa1t
         8y9tqRt2UDR9X6xUBibNiz/+IMOOPohau4cZFrZiMWY2cpMeF+90b92ZPdtKo9T+ChyJ
         Rz0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=s+Qbu+mLNV99Z6WbC29woLi+9kaKGh01ZvH3DPdwTLM=;
        fh=GmSZlSHy65/p0QH6syXpSc17VOfgyVKbsskdW/XRtvA=;
        b=dvdcBUHxewccrEc+kGRBoIbehNJ+GHpCqXj7h7Zgga0WNWTqG1g1gG7w4wRJXeWMGb
         tdjjTRf9UUdpNKcoitnddc2c8XU6mpuT9q53Vsdq3Z5+y3vWBKgVmrnfxRPlIa8VHxyr
         Y8J3RV74tTZO5DO+pPNvMYPyxtPBUttbJywaWDZsHgmDiJGYUhs6Ui2190wQawb1w/Hq
         x2fNth4E2TjuKB4EqvKyjLhOGQsKxzJVJyUpkcMHRHzEPtezV5PwyBVWTTVDOny0Vt1G
         Q0dJWPy/6wK3qy5wDTItNbjiCAXai0nh/HVqqNP8miYWog+D18MDFHcMy9rKSQcEJw4x
         dJLQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796383460; x=1796988260; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s+Qbu+mLNV99Z6WbC29woLi+9kaKGh01ZvH3DPdwTLM=;
        b=FWd7D8la0j3aVfVei4owRC/eU+M9AjxnRTG0u2/LIYomVvEqmPEphNL3BQp5snrTMf
         Lwv/D0/ci1LNbgEDyx7tFnpleWePDLW45opa4IoCeHFLOIXQa5rB8v2Emp4WlkgBc17q
         DxFNLHpERnhJqOZdhPPZXdO2abOHYBedrFxro12O581kS0tLs3YaaVpaD/6kRRW/StJY
         9Rvl91LQj94AXt/TD+ssqkCoSN34GilXhGcVpXaAQHUkzwFOXEEvelKE57QHfI6Jqulz
         pUDh/ybF2XEmdC3PJIaegUL8Q+rLBEv2UVHYCnOICdwVsCZRe4W1H9vz8oPqsKbigtlK
         Cc0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383460; x=1796988260;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s+Qbu+mLNV99Z6WbC29woLi+9kaKGh01ZvH3DPdwTLM=;
        b=ktHyogcBeLozQiiTYMj2e83bW2jU3qNltW6t/LymkQ1QfaUB2+X1QIcQsZYkhqVTs+
         NlZvrZKnYlrMW1KgfzyPczA5PxMDiJCR7NXezeTTVb17dxOP5YnznIV765OUj0N8zH9l
         orSWfsDS5zl5IokvaevjyjfmYQeAfPJGs3yLzh/ha1TjlRC/Oym+kD+jfuuF1j/+s+eP
         14uHBJnIJCYLjveHqKIok8ql7iZBBavqwmeFCVaOKvKxh0as2lUlZbyqc4YIOEcXxtxO
         tCLiM1ZflVhcMG2LSBjjiT4XKNyHiU9hATBgI7emLCQuEQ+yH8ySHyeZgSQVRNjF8TbN
         EuRw==
X-Forwarded-Encrypted: i=1; AL+hErHHRQvJyyqdtv716dKu8ZGEIKgoJIExPCzYKp8zWUAdjGH/2e4rqyyitNaiLgqN7SEsd+pZFOYBAQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+B8vw+eRiiVeWN7R3GiaCVLTA83oRt0q0UI9bKWvd54T49S9A0
	LO9oXRZV5grQ9kmMtOPh4k8M7coMry+dbkkAt7vZXhZJg2fKaQ/MIPswqzQBCNLC7FONCAu/j1F
	xncmNTeiNqlTeAkj6lJ3cEiu2HBxT2o4GyZVgMLrGBQ==
X-Gm-Gg: AZFdTZfbgpjNFgc3/MViMdM5glNacuc5mKecVkjDEaj6WUxTbSrvAQvF6n4J1qsBph4
	kRgLJFq3kY++90q4e/jpFUZ7Ni/qebupCAM7KhAsd3avcqYhiv3QZ2QVcSveTp9ISgCBvrprPG4
	4jNPgS9Vymoxe3/ZFF9PWYrfIRIP1lQnnkZE9UdEzuBV7UwUTwWSWeq487nhIPR3mPq1iGgjjBd
	UDv7ouWdhcj+UdvN+0BPk8lvDQgWlTfgUBh7zhgIlf7sAyVkDrB7aFQSIpZuoOEhQCcqcGmPbpU
	Yld0ymsJte+N0H0Y5Y6tZ8L0NXC3GPTqrHxzA+xd7vVxwoAe3yLLp4gM5EHf+G/RxjrUBwj9sbl
	DHYjTMwVKH1b3IsEri3pPq5gWjsxV/HC0atA=
X-Received: by 2002:a05:6a21:6450:b0:3e2:7c10:d465 with SMTP id
 adf61e73a8af0-41562d15437mr1343002637.83.1796383460293; Fri, 04 Dec 2026
 03:24:20 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com> <Vrdt09nZT2iMW5lPBHQhyQ@collabora.com>
In-Reply-To: <Vrdt09nZT2iMW5lPBHQhyQ@collabora.com>
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Fri, 4 Dec 2026 12:24:00 +0100
X-Gm-Features: Aa3M54plhO-uOHiiH5ok6LFHjCH7U9rZNsdaluBcJR5c-cHU6kcX79Mdpe-ri4w
Message-ID: <CAFGrd9qc_oQzbhr+FeUABx4x=rK=9EZ7HFk=yrenH-WujUePsw@mail.gmail.com>
Subject: Re: [PATCH 0/3] Add the MT8196 GPU temperature sensor
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Ulf Hansson <ulfh@kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Moudy Ho <moudy.ho@mediatek.com>, Jerome Brunet <jbrunet@baylibre.com>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tuesday, 1 December 2026 14:10:25 CET, Nicolas Frattaroli wrote:
[...]
> > On the test board, the value that the firmware
> > reported stayed within one degree of the average of these sensors.
>
> Is any sensor compensation already done as part of the GPUEB firmware?
> Usually hardware has some factory calibration fused into OTP registers,
> though I don't know whether that's the case specifically for MT8196.

The efuse holds calibration data for the GPU sensors: lvts_thermal.c
documents the GPU bytes, and the ChromeOS LVTS driver reads them. On
the test board, the calibration registers of the GPU LVTS controller
are already set with no Linux LVTS driver loaded, and the value that
the GPUEB reports stays within one degree of the average of the two
GPU sensors, converted with the efuse reference temperature. Which
firmware programs that calibration, and whether the GPUEB applies more
on top, is not documented in what I have.

[...]

> ACK from me for the general approach, as for implementation I haven't
> looked too closely at it but am wondering whether this also means I messed
> up when making the mtk-mfg-pmdomain.c driver a clock provider, instead of
> having a clock provider driver suckling on an auxiliary bus there. Any
> thoughts on whether that should be refactored, i.e. if there's a benefit?

A split would not change the DT: an auxiliary device created with
devm_auxiliary_device_create() shares the node of the gpufreq device,
so the clock provider would stay on that node. The two clocks only
report the rate that the GPUEB gives, and the DVFS goes through the
performance states of the power domain, so the clock driver would only
hold that read. The benefit would be mostly organisational: the clock
code would live in drivers/clk and reach the clk maintainers, the same
way the thermal sensor reaches the thermal ones in this series. If you
and the maintainers find it worth the churn, I can look at it in a
separate series after this one.
