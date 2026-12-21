Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840585;
	b=e6AXCy4RijMI5YnCSdWOZO279fKrJrxsVpHERCcqWVOigBKZ1lIU/WILty2GOC0HjvwW
	 N7D+aC0fwdSZgqjhweBkB/RV/AyNHcLdaNV9LI88GspTM5qIR+OLK2Fo0gVcXo1C2taYf
	 69tkPgamiQPDPnPhx3J4DK88Yud425rS7nPc+EnDZlWKk1XcFGoGVJ5HsHY3S0+0/kCAp
	 yMVFYMUWAi/Kp76MYTuvzqDEkh5Ia09aa1UMRcnqoQLKUj8jqrMAFNn+8nAmns0zvxETj
	 ywtdRxD+gqG2vHLsT1GbAaz7m/QxQL14BjeL8Lzu4d++RYoyttGW5HnBOlS+SWeRx6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=irUNxJjUvg3/U+6ZrEOYaYmtlpkF3rd6C4AElq5v8pE=;
	b=kLX7dmwmZo29RkHx1L8G7eGMGRQJb18PKLCnk5RdInN2FEFlojhpAmEyKRmMML8ebp4G
	 mQtSIERtvbGQtdaDZIiWtYTU5ZrYXedmqaTTW7G8DDaE31gXJutfi+TOftt0MiPkYiRLj
	 LNlCsUKRGN/ldSpDVH9iA29pE2Lq6X6VxPLp1AJiun7E6oA/RTdBe6vnHEi42ElUWhCHB
	 0L92DWzLoTkQt5UxkBBqKFkTeUZsADF9N8hHA47nmzwL8xHS1ThWs3gBqw0F/SW/Kraox
	 4D9aaBVIlDzw2QLqxvOfmKvPaEOrgspZqUCygPyxs5wglXpRFfwsiID6Yt3U1SFDkDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lkeSPrUO;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E79606A33D
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 08:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35E79606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lkeSPrUO
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso619963f8f.0
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 00:09:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840583; x=1798445383; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=irUNxJjUvg3/U+6ZrEOYaYmtlpkF3rd6C4AElq5v8pE=;
        b=lkeSPrUONcqhzYVyy4hXYhgzYZ5tMEsf/xSkNZVqwDRhP4cdsbRnEA5o46MfKscTcR
         T8JWphv86R1eNPm4PaUX+22+mBDCLUUXHduNZzEqmQitSQzr80DJ129RwzjpEyv3TiST
         vL1XIpT6vGEmT5+0LTdz7BOVeqzlgD/gRzyE62836mp4KMgAsedgGrR66lgaZtLpafVn
         vzkDr5WhN/JzICIDAEhHQGeENanzBUcnNrfK2OGvnIw+WQZsw4r93aTUQiKLHyG8DoSA
         OOhuWt3M8VLmbFx4xn0ta34U8533bZnyTP5ryg2iz/vQvLFDIC4ya0psrDXaiX6xp364
         5t6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840583; x=1798445383;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=irUNxJjUvg3/U+6ZrEOYaYmtlpkF3rd6C4AElq5v8pE=;
        b=EamgsQ6eacjrHwgLo1DJb9trcD9UMiZAIryuPEeRjH/6plhvoXR/YaY/n1fyE88QeP
         4uAh7lkb0k2hERSX2JU1R5eSq9QFO21cfSlhsIlDtKTGbLBioTbug5SwCE1KcC/GlHr1
         yWTPkzod00vlfuzIFvg2pJFRH3I82JvNpKGAquFW1fk/iBg3sghOsqKsCk2/tsuYvDRC
         Ga5mvypAiqg+ecp89PTKb1l/fGkS8FXKB3Yr0G0JllfNiRdvR1ry/VuvoNqyPVVBjvlo
         0oAv0/FCWa3Yu0a9Op/izywCfUbBYpj+syLshSmVmZWtkHJiA45He+5+0moA7ltu5JNb
         Fv1w==
X-Forwarded-Encrypted: i=1; AL+hErHiKf8zIFZfXIPHf65mM7TiTXwn/wu0kq8nTtZe9MHod++Pa5bZavxxKPzDelRCyzJVZMzmzm75Bg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHe3n40Qbs1GJ2TqezPKAbUKJaifS2Pgl2qlw2m7lKTPgx1U1VR
	jiRWZw2KaGVijlvlnYVBkwU9MI69aLjP2Y/+kwMr1Re5UAG7difp2lMSGdIRJSVq68M=
X-Gm-Gg: AZFdTZed5t0qdW1bEkz3Bb200HMN+NiiDdKF3hGXbm1rdS+RXOVgIKN5ln+upkNikKM
	M7SE00YOJNe7K3ZZyaQX1DXaypEFbQt5pK9MTYMTMjjH4ZbVnTPHtEevaDTglfJzZkKUlaEREAt
	cy0WZYE4yU+T6QKPP9j7ZzsWfSjNWoFVY79FCbrBUMmkZ9aKBTdlOoRHmB5xVHlC3enrhg54MSK
	GBdTtzxX3gsNJSfM9bZGPyDGB4UByL9pOf0KwHvqL2sOliIXTZEPr/YfpJLsicifGA2pjQCH/lu
	3peDEJwrPjoMfnOOUOzLfvJf6wuO4DBk5DJosGcaTD34FsNwuZTlEzFbak2zxRCdi+eyX8oJL/p
	uJ4uGXrldnwOZ6WHysiWFsXDovJUIchmB91uS/C2moj5rYQp91pT20M5IeMZr3zTNxxeAsc6Iif
	0OTBNo3Fum8u6K0V7R2GOU3Iz+hEc3O+TsFSVqpubqs4tuOcPZebpNNAwQGIXXcKtsk14HQoNeM
	pJLeB+k1DP1aS+UHFrdx246qR7XVkRf7o9JzdqYgHw9erMjiIcaiORzKJwOP78cKJmST+D6XxHk
	PbSHhFtV7CQ75I3qF5W0+rYyoYyCYfhIStJJhGHrg/+mTiArUJ8Bgc0fO/987D1IJ8g3SXBNCVE
	UB92F2WRQOOozhDnn4e40usez4U+HWG3iOE5xYw==
X-Received: by 2002:a5d:5f01:0:b0:49d:78ad:a2ec with SMTP id ffacd0b85a97d-4eef5a465cfmr9110453f8f.25.1797840583629;
        Mon, 21 Dec 2026 00:09:43 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e03e7sm15477990f8f.33.2026.12.21.00.09.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:09:42 -0800 (PST)
Date: Mon, 21 Dec 2026 09:09:41 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: jiangtianyou189@gmail.com
Cc: cw00.choi@samsung.com, sre@kernel.org, krzk@kernel.org, lee@kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v2 2/2] power: supply: max77843: Report wired charger
 state
Message-ID: <ayjeb1LdtSLx_-5I@monoceros>
References: <20261220-power-supply-max77843-charger-v2-0-d84ae3806cad@gmail.com>
 <20261220-power-supply-max77843-charger-v2-2-d84ae3806cad@gmail.com>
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
	protocol="application/pgp-signature"; boundary="du2je3b3p2ehabv6"
Content-Disposition: inline
In-Reply-To: <20261220-power-supply-max77843-charger-v2-2-d84ae3806cad@gmail.com>


--du2je3b3p2ehabv6
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/2] power: supply: max77843: Report wired charger
 state
MIME-Version: 1.0

On Sun, Dec 20, 2026 at 02:54:23PM +0000, Jiang Tianyou via B4 Relay wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>

<linux/platform_device.h> is good enough to give you of_device_id
without all the build dependencies that <linux/mod_devicetable.h> gives
you. So please drop the latter.

Best regards
Uwe

--du2je3b3p2ehabv6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3sEACgkQj4D7WH0S
/k6JUgf9GeaHqwChZEE8Owo8X1ecLFBqbxajS8sTbEOyPv+qSO0l5LpjpL6+RqtI
IUKqb4ajgpHcu6v1rtdG2I2RLO4zl4RrUFsFrqJ340+uxsf5sBwxC6ndCLnAosBm
GI8avrQOf3Ja4B0mEc9mzEoJ5vCzPxyS2iFbUZRS8kYd2gbFtz9imrnAPpy20KaP
/Jj2nS7ogbZyS/8pK0EoZa9Ax6eWHjXR7dQz1EMgyVpBZSwMBSXcrwkdTe2rX7MQ
vdtRln2oWku8GPxO5SzNIx89+QxxGjidcmjD9uhWKtXsg6GihmZ4OvYOPkXC0w85
+COdBw+iezveTTyID85w6TWL8BOWIA==
=uDV6
-----END PGP SIGNATURE-----

--du2je3b3p2ehabv6--
