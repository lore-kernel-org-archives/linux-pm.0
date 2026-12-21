Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840273;
	b=kHAP3zbO3iAyto0ZOw6fe/9v19u/SSWn6irrCgFJ/xvquwQcCE+xkH6ImfOdNXLqBeNH
	 sbG0bn9ZYJp9yg+VIGe6QUNoej0HUCHFXOyLhq8raizAhqQhIe9UrNVOLqL3HnG/M1DPP
	 irzcFQDh2PAt3azHdDYu0Mk5PlaTg6n4qth8h6mOkCjVMMCEY8vjkPYnA/FqdJ/wrFiBn
	 QOBVX6C5lJJmVTbrRsRxCfYRj9Jvg6mM6HZGwLrITvexU6IP4WTVngYBEMZRemNC4X9dx
	 YGZ2OFneK4LDMs6gOEazxfFnG4HkMqXeI/VS2TsJDxkfdQd3l1+6YCd69IHaG5UeCmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=z3SonMsedInwLzEdXbwtoABQ/uq0Uwn5U7usLS77fRo=;
	b=f3liDnlCF5tjN8Qi5sR8ur7kiMi5P+rBkVyMQCkYfbC1vGpVG9UMOOiFYY2AbGJl+/i2
	 SLl9WisGITWNfjntvN5+pu68cUo7U32EMQYLNw0NOTLwlOQW3VxMEo0p7CltEKF+hq0Wm
	 iuk37GJexH4DZoediYvD3M3w6EaEyEibm9abbxILuSEpJS+KHizwmHXLMqH5044GqsjC3
	 odP81MAlDQ+23Yp1TIu1o8oMO63zh4WU1JUahuDkS9LCJEhCys0M41ShOkO3gKxHfLqhy
	 RggxB+xFTPWWWxCJvVi1XOjqpNvg1/w3I5sv6VJwhOUtv0UoU8WMx40Bhso1j81IxcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZP+OqTyD;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C977F606A335
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 08:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C977F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZP+OqTyD
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so5935395e9.2
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 00:04:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840271; x=1798445071; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z3SonMsedInwLzEdXbwtoABQ/uq0Uwn5U7usLS77fRo=;
        b=ZP+OqTyDccrVPM1tpTr4wyeiOStw6IsThkLhLnUkv0vKmXo/CCW29T0MABOh/xmyFu
         ekVhkuXlvdrXvPEcUUwUE/VH5XoM8ugp3fxvu1PdLqbS2gbkE2um+NxKSeKx+faLDM1Z
         qaSXxsQKpEXdhQDWUG3POQBmAUrp/wCdDF7XBm318Ua8SaFSoYjamcF1oxULc2OdtGDw
         lnmQlJzy7avwLzKc1DWZ1j2dTd1NoG/MBiF9pMnyONP40+EPYvXQQsmRmr1RJtMAREdb
         ee4zvVZvRZP8pclCmTqPJRaviFwSyOFA8uJW0c6RU14e6W9I7Cdc2S8ahl380BMzOZB3
         UjNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840271; x=1798445071;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z3SonMsedInwLzEdXbwtoABQ/uq0Uwn5U7usLS77fRo=;
        b=AURj4vvJtD7dT2spwplaumT3zKnKR/mNsRvr2S9N39uCquS+Gq/u1ZYOIg4thlaUUY
         66ggcPfFVewzwMwKAvaAllch8Df2ZxnQKy2PrJgSPWpeLEpy6Qn80fzkFqgBt3xzHekd
         /2eu/I0LOLmSLJT1z/h7dLeaI/wlY9yY7XcKnelQjprMdF3mGli11qjaAbUAOFWvc22Y
         QMatrHDSGyT6DfrphIhK5QYqhY5vk3HNhE2Y5jk7abvkgCteKohLdx2v0MvIQyMNzARJ
         vR+wxcJlD5G8b5dKE4/RZiCJYk/JFa9aoaif0h4csP1qtrMQ1PZLhl8ZhINlTg/mOApG
         jBJw==
X-Forwarded-Encrypted: i=1; AL+hErGdgKF2DJF8n4zoqJtvSoHJ5ggpxfZ/zYBWeOZ3KZBjeRJEYTDPEtctZFkmIhsm/lDvhbUqET9CgQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uExrKrHgB7ML6Us6K/b8ej5BzRFTh8+5liSNnr/aLtUS9oNoK19
	+6jn/hRnS/8jhX8IEEFEug2GX7tYIiHs+/QrHFdrstp5QBLn/ISM8ovjcATgcltUvDM=
X-Gm-Gg: AZFdTZc/rvNSXk3aDPeYavskjL3zwQDRwJetKE4xk7SBc/iBkOlWfQVTXlFSIuWkRT1
	gqzwRZvx2ucqfLz49LntZctR6C8NN4MqFPm73SW30DOgaCz9CvijLZXm0Ld2UWeN1rcx3InHMAi
	2B4jOtYym1PVA3ushayx5AhdOXoHM294DTkcv4gpTI6nS8Oy8tAmImRW005UGN0mOaM0I8ue5OR
	1f6HmCFFbmI62U+PWnq7dwXfyAPwfaV/2L7h3sEOnc3GKEPAlhffX0lF9zEzK4Pb4P6WYNf5nH2
	p+5PA4PHPHFZlz+nKZm2ZR4DIirE8dafIyquZKroRoSe1428dzdJBOSzxNkbKEccon1EIslYWQI
	3BpEJWDWZVE60NqT9j9BAis7KUSfU88umLX5zajYf89l13/U6owjxDRb/OqZVEylYdcNexdM7rT
	t/+0dNfJ1gWC/VQ7clncM8oRpEt0R4O5D5hlFWKt575bmuXU/ygMT3KxfEYDqPSkfudTTPLNdr2
	kO7Zxbok8Z7HWALB5Ut463Em8X5I1qBhwwrnmGHH5aIfM78YswkromdzRwT2yj7HQCo5BF2H+JU
	NNMZBtyatcjcRpYvO2oEq1ZQT7uohQDUXCKz6NF5ztC9GZqZ5R2kYYfxml/MZKWpaqPY58g4z//
	5AoYtHUv5v2vGFkJ4Ci+92xkqGJoLL2QTcDjNuw==
X-Received: by 2002:a05:600c:4ecc:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdb28b8133mr109556835e9.31.1797840270825;
        Mon, 21 Dec 2026 00:04:30 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm159001695e9.3.2026.12.21.00.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:04:28 -0800 (PST)
Date: Mon, 21 Dec 2026 09:04:26 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
	Konrad Dybcio <konradybcio@kernel.org>, Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Marijn Suijten <marijn.suijten@somainline.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Jordan Crouse <jordan@cosmicpenguin.net>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	Jon Hunter <jonathanh@nvidia.com>, Romain Gantois <romain.gantois@bootlin.com>, 
	Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
	Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
	Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
	Yassine Oudjana <y.oudjana@protonmail.com>, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, 
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 41/70] pmdomain: qcom: add the SDM630 GFX CPR4 driver
Message-ID: <ayjc6_HlCSsanj_v@monoceros>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-41-34de6f321794@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="u55gmjnuyawbpbtd"
Content-Disposition: inline
In-Reply-To: <20261219-cpr3-gfx-v16-41-34de6f321794@oss.qualcomm.com>


--u55gmjnuyawbpbtd
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v16 41/70] pmdomain: qcom: add the SDM630 GFX CPR4 driver
MIME-Version: 1.0

On Sat, Dec 19, 2026 at 01:12:07AM +0200, Dmitry Baryshkov wrote:
> +#include <linux/mod_devicetable.h>
> +[...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>.
<linux/platform_device.h> already gives you of_device_id, so
<linux/mod_devicetable.h> can just be dropped.

(Background is that <linux/mod_devicetable.h> is a dependency hog
pulling in stuff from several subsystems and thus making your driver
dependant on all of these. I'm working on removing that header for this
reason, so it's great if no new users pop up.)

Best regards
Uwe

--u55gmjnuyawbpbtd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3YcACgkQj4D7WH0S
/k70JwgApyHg3tqEyrmJtYi/TsVYE/BgAJLdXvSHkbXf1BWTul7nz7L7YHtnfccT
+mkMVRNQDauX/zR+Jjo4EessxwMOo1205VxodM8EUunQEFNufato7ArsNi9svm8k
CjCsla4tGswXrB2KpeVP+lQVn1TEelB9WCZ+mQVQ5Ga4BIyd6UZnpQoYmYpf8wdE
Fw8a1CQR75Om6tWoDVb4e3dpyRkJcQmVccRXZLVaPvvxQFbUVX09LW7FZ4x847++
Zuw6zlzfpkNQsZpUUKvY4uZk6mwY8RsP75ZrFJRsQclgmhiKBwnpKwDbJaM+7Ber
1tAHM3Ck0CvOhtrxWF2gDawHdeQOnQ==
=V+Ar
-----END PGP SIGNATURE-----

--u55gmjnuyawbpbtd--
