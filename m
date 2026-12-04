Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372672;
	b=33pP1qAwn1H7Dhfpfp2jgvP3Bwhg7W9GWd7LaH4pesg1O/CgKDDp6Dpu7T/gdLCptpzQ
	 pa9skPz7ztMVlTGyzSdUyOMYY4myWFMfBzm0ehPlPfbQ+5KMNPHaIh4KO+SF7S5pTbH9e
	 HrQ3K8hgI7gajoIUudGYtTe3y+o9Flbsq3QsX+voUIWsa/cIiK5c1sb66MLJ1AiJDOpcF
	 8MfoqClS2Q8hWHrzDIF49SHa+Jw2r4o/9M4P3f397C8zxQeUU8GcmKQB3gOApr/D9/L2Y
	 XPTLEpHPBNrCcnsHPiDR4RoxqRD4vQwA4Vf+JQIHl0wzoy2fbLxFdBB9fdLnJWXV2uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=AKx4R/8HzFCaPHV4KpDzpM7R1kSerX3sGP+OmYHXNbM=;
	b=Tghuu9h2FYfW4sGKTJpsWq4i+4SFczd5jEi84F3pgsNfqPBt9RqkXcY914vkw/pxlPHt
	 8iAV76MNGul/YHtIE/TPvFDKQcpoZh6KfCwxVpPxsv2FEDBo4cj+k/E+9XImqQ1Ehir/c
	 C5y6803665Juowk/IXklwjW7lecFVDKorw9Qpc+w1lsOrVNsTGPwRpL4IPQ7NJ8cSsZcA
	 Jfc79u7p49wujMkOVJPFd9MhRcWpSnH8QAO0D7YSmfYzw8ia0P7n1jYfSkYNTBE9Q8AfU
	 xTKet8g8CwNIQdUbV2jJ6Kf8cfmR9/Nk0i14QIvg3Zk5kowqdTWNaUGixRxd8fPzB0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KtoIQ+Yy;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3634606A32C
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 08:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3634606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KtoIQ+Yy
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492f0a1b685so575556f8f.0
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 00:24:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796372670; x=1796977470; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AKx4R/8HzFCaPHV4KpDzpM7R1kSerX3sGP+OmYHXNbM=;
        b=KtoIQ+YytFBwTGNY5XUFPqyGNTwBJ1HG+9RtDkcwnhkDPcWBGtBjqBqpnCF7JXtTCO
         JJLDuoadHcPpHS6yNe9FZjVehQHxLKequC3dTfTzhv9e4/DQGVrzU1gB3bW4KpusJGM5
         4oBb8Bv3w1UEUf446aQNgP/BWADGebyc1zES+aFLR//u5xaU3JrJ7chvwcCvMUewJBOT
         A44opoCIKxG+xsE9gcY/nc9kNRblpsxzcoPIVqar5d0G4n/rqgg/U9zwSml/qqHiRhJw
         Wt29qAnpLo4l+xV1XGgvnvjNhcfxhxzp1eP4rkJEKD/euX0aOgV4Gp9JjSvenAyXHTZ8
         B19w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372670; x=1796977470;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AKx4R/8HzFCaPHV4KpDzpM7R1kSerX3sGP+OmYHXNbM=;
        b=f++PfImhXj/2t6k1Ba8e+NJS/60CxJYisS4wnARUv+79lzcV6AOguW7ttfOljHAs3i
         eb2U16kmGQMid5W46nj5z5/BtUrfvMFC7EJ33B0KI01iKVJDGGTTWIkIrkEAhIlknGcq
         LWeUUR660vXt2lX++2PMOJjqmlg01zptL0j6NU8qLvVuVFok9qOHHR0XUiPw8XV17jl6
         iA8Yz7Q5qEZjzFF/ZDhv55oQ6nP/AUeDdDPPGjtxCr9fWFPOYZuFdzsXiPtCfGfIMs+K
         zv+CpdqCZ3po5QhYnRJc/wR2VY3GX5uR4kF1DNdF3QRdhiUTVBBVKgSRx0lHFw+j+1yO
         zJug==
X-Forwarded-Encrypted: i=1; AL+hErHEVoGIcNZOuxDDHXIz7fQyD0TtCsZr3IiEODv1nNO0PrQzc3hhQgukuDShMulc2zuP3yKZPd1wZQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/7sQXnM762fbX85ZN4DDYddW9JkzTY5SWkWzhZJsxhxRjxrxTs
	gu8cypWBxMRC7WMUEbaobUGXKbT76fQcx2ssbe45N69t1TaRiCGwKs6PX88RZ+T91iI=
X-Gm-Gg: AZFdTZeCLsWvRZStphEr2rr+Ivx01v5LjnWwcS5YiZPemSlNdI13C2JswRmreYgRH1W
	kf/0OqLwm46ThaDcAjiwgn8lHEtMsK/Na+prFWZWPS3NVs+0Y4uOiNEcMe0wnhrlhg+IHKtf4AY
	GbhkvokUDZcoQr3ce+HUOTDxjwvYNtewVpLi2dhiTUOSvNfFI7a6yMGp0xJVpARKeh0CbETIaCI
	1VFn/7sLXp+o1GXs4Cg/9tynlp3UgWjnxH8vs1U1YBF1a9LZA97bcaYeoIYonJq8ZMRieeYD5m4
	3Lq48njYZzysNMO52TqXjYfbbnYWsoZypPRr93ikRqaZ7SXZSPkt+oqLk2ERCXOK6pm6H8HN+7U
	2y8YgAHfSW68suzkxKE/qWWc+HXN68P9cL/+27pTD423MYXzcXW4s/dO7MeJCCCbY66IDb6BHmo
	WCS4iR8s8C18VWFGzGTw7T6lpu5Q1sb1tT4nwnosZp4k+E8GamNprrx2tLdaHYO1HU7rEJqeMzA
	jft1qWHj4q2fwX9vZblwUr24jAPyXxShn7GjnmKBehVob/ZgIkKByXizQKfyLxhqGVBLbkHz/FG
	myhEvoBS+68IrngJrPWj9mUMyB1tGL6w2hChqBHh/yNylaUtKR4vKiAOR4lAn7xzQfLrlm+r3Nz
	DXPqdyouNjSlzwmaa
X-Received: by 2002:a05:6000:2085:b0:4ce:a6cc:18d2 with SMTP id ffacd0b85a97d-4d1e89e596amr2367381f8f.10.1796372670309;
        Fri, 04 Dec 2026 00:24:30 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d174c08b17sm3774617f8f.54.2026.12.04.00.24.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:24:29 -0800 (PST)
Date: Fri, 4 Dec 2026 09:24:28 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jeroen Trappers <jeroen.trappers@gmail.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, sven@kernel.org, 
	j@jannau.net, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	rui.zhang@intel.com, lukasz.luba@arm.com, neal@gompa.dev, towinchenmi@gmail.com, 
	konradybcio@kernel.org, asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] thermal/drivers/apple: Add T7000 (A8) on-die
 temperature sensor driver
Message-ID: <axJ0k6zQhVmXox2r@monoceros>
References: <20261203155600.3911447-1-jeroen.trappers@gmail.com>
 <20261203155600.3911447-3-jeroen.trappers@gmail.com>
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
	protocol="application/pgp-signature"; boundary="xyg5tsfxxgccy5le"
Content-Disposition: inline
In-Reply-To: <20261203155600.3911447-3-jeroen.trappers@gmail.com>


--xyg5tsfxxgccy5le
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/3] thermal/drivers/apple: Add T7000 (A8) on-die
 temperature sensor driver
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 04:55:59PM +0100, Jeroen Trappers wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>. That pulls in many
definitions your driver doesn't need and thus introduces many unneeded
dependencies.

Please drop <linux/mod_devicetable.h>, <linux/platform_device.h> already
gives you of_device_id, so there is no need for a replacement.

Best regards
Uwe

--xyg5tsfxxgccy5le
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSeLgACgkQj4D7WH0S
/k5hUQgAqA5lHv9o26mLcA1lUsH5u30KQmIox7Nj+/j6Nt+0XkI+WkoqyOGU8AUa
eI/VeUIh0mOkxu63YOn18mFK7bFNVur99CZIVSlxRtEIMkK2JOU6ZdTnhdNmOPJi
xu+G1ApPs8swAKfQiaewl1B/ESlpv4DNnkQoe5R4WimZbVTvEAVng5/c3peifNIG
pcfu24C6Nkozo2rKNyhjHwXv5xhrJYZIYt+b18jWjoItGgKUVSUx4QsskmUeU73x
A/TdjN+GmrOdY25++tERVf0ccVaMu9J+ar2TJTTuLPt26FQTFktW0uMANUDTrkWp
1dfeURSISTP3Lc0Wnw3c3LvnErAR5w==
=JyQh
-----END PGP SIGNATURE-----

--xyg5tsfxxgccy5le--
