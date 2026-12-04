Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373420;
	b=4A1N4NGY+KBL7+UHs4jGfHdFEEDXSaDOmxY0lMeNY2QUnXpI0q97AojRKy3aZl8uEuu3
	 3u5QGm/00vb894Mvu7863HI8mDoT5wqIabMH5NENtz0X1H9XxiLJjDKweOZSiDc2KLM4z
	 x02DqCVmpQqSGyOC/+9hXm/yYlQz1xz0/gQKu+JgNoWCQfFYV40omHYOqi8ENEhwljzmY
	 cGk33lAdRD8kJrQWuj9NwgLzzXbY68ISgYeeesqwE8vxkFy+Gnv65qgXtWNdtCCjP3G/y
	 VHiCPPNPs7fxrKy3rQCloWIeQCGq4xXwkboXpCsR/JB5i/nj80LvsREIvJZMmzBjxaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=K7n+o2twxQ7MWAoTPIN69cQtT650veFA+8pOO6PX1Fk=;
	b=dbLLxggiVjLO3eH/DGnmjTpj50JlpogEMhlAXHemjE3IeI44Wgc/8tpUNcnOkJRvrScC
	 mvtvAhU+Jl5RNonTvIeClfbS5aS6sG3jQc3ULxiu3NTo97iqxZDHG73NjfHfSeaQ+ve91
	 vkXAI44t6yYU+iTRFgaoltPDN63W5QR/BcHCJovjFcPJ4xoQLJVmAVrwOjMykRpEAJ20U
	 J3aDFEJBcHk5rNR2yaLVedeYFOjKMENusgBLskb5dij+IgiQ8vJkGpkJ0im9gz7gRpAhH
	 HiXSlSELFoGp29f0PGHhq+j4dbtPBarpL4yKQmnhhLPrfTQPatdmdtqkimSC9kxK3gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nb07k+YX;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 506F8606A699
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 08:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 506F8606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nb07k+YX
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-49d05d51553so4085965e9.2
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 00:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796373419; x=1796978219; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K7n+o2twxQ7MWAoTPIN69cQtT650veFA+8pOO6PX1Fk=;
        b=nb07k+YX+g+SCtN8/fgQRtyzg5bvPLpkaoNsFhzMlimwkhaSwrYC+fs0X3yLfV+f7c
         izUtHpGsaad7B/Yoaz+TDWKO8xD1y3OLYqNP3cvNkC2het9bz+btOthG3obdP1cRMQUc
         +xyQESxgGXNfET8FjzUlSGeL1rqqxH0VKxmhlEeQFuvcsnCG+On31YZkRoZW5LpR8Ln4
         HMu1KFbWlrsz8HC9qIVMeQTweqXg4zHIsJM4/+qZNdP9dN3tWAeDSf4XvV1QXXQPIC+q
         vP2iL7UiJPybLCwjBEdvNuBAZaaYu/ae80mRc+Ayt8H2AVVS9WcC+EAH93OcZmATT+hy
         3YJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373419; x=1796978219;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K7n+o2twxQ7MWAoTPIN69cQtT650veFA+8pOO6PX1Fk=;
        b=GCoYfcYbs5AzCfka7NjWGQ+xJAfBbsJFFmqaIYVQ3bqEYjNtZryKEQFhFGI/I/Khdo
         xS7KVMa6mNMsJUEPUwDvRetGG14VdmeyQ8U6kiNbMlpZW7s10Mq/4v3xt6Cn52yBPDiT
         iG2aGWG1kH561NC/qCIHfAFuKtd8s1pGUYAYrmFXvuo/bUwzQqaThshyGaos8M0rtOP8
         O+jDRC+hOhIW5Y3HVCVGm+GFx+zSH0nXsQXigdWbwF81uJVOXKofUeIw/BQ7qfdBk6n+
         MgonGrFCHNWSMDT1pCADgotXe4jrBTOdrUuPzfQi3Br/hNCw4f/cWHUdhf3X2UxDU+4y
         n2tA==
X-Forwarded-Encrypted: i=1; AL+hErFfk8HJyHYQi9I1iPGcZIjOHyLmYv4LP0+GiDKBlXlKMeJdGHVBGsazoNXE9FclQZ2EMVKKPYowqg==@vger.kernel.org
X-Gm-Message-State: APuU4Z99aAF/1iT/joKpT9c00Qw9lQhOe+E1G9Qai/mXP0aJuVu0TpJz
	x5fA54gwv8mN566W9mfwSiupYXip6LUrcXxA9kRD3IneSBvBWOPde58X1nQPY9houfA=
X-Gm-Gg: AZFdTZfJD9eE9msIs2rfsPwT5kcD8aQInVmBrzRD7lkUcADr5ljcKJuP57EzMcwSIO0
	cl9GzFD11tXiwYvIMk7qoqCVgNCVM0N3PLQeCTonPkBGsP6QtD8xFY6Rb7+WzVZCwA7W7Jw8vWK
	fNHgC2cuO1HBy2TKQ+ykuHPHkSllwdfRcfouBpgnHlQhWVQkcIgulfqEyJady3D1Mq19wBPK+iE
	SJ2gPNTRfyPtpGwwOq5m2evJE2kiXNalr0v+R6h83NqeuX2ul4X4sXcB7rNwNkNcj+Z2HFnZiXs
	G1lZBTzMSGWfdK6aFzdcL72VbWWr9/luIZNrpYMKEhOuHEJF4pR1MlBowZ1c+jUnU0/9zXQgaRW
	VlsUv7yPV0wSx4lSShfOTOUJ0hNbK8FHuer8KYcTCbqO+e/aN0ewank08PLla4V2RDPglUnqikn
	pKGt6s7D60qa6cKutuXCq0dRG4CRix/WgnkRnTt+JtdzgkuVJ4fEkT9zg8E/tDRtu9nxrTw33UZ
	wo/JfraAP5Bvfl1kk3aUHV2ZhzQUdPOK/EhLUpmY8iaANHpWy605PSG+rLrDcL3pEiJDFaCWi0K
	+yf8j4gQRwZGx+hDAPGFaLg4wSB2r6IeGLdwtLJ/qWqy1yBJRUTOrvqnKd4AZXI5414gBswgcwt
	73C0pnTN5a3wX8P+voQ2tEE3aqc14fMYyuWZv
X-Received: by 2002:a05:600d:6504:10b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bbeb8f5c3amr14296405e9.31.1796373418874;
        Fri, 04 Dec 2026 00:36:58 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe008d0c8sm148663235e9.6.2026.12.04.00.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:36:58 -0800 (PST)
Date: Fri, 4 Dec 2026 09:36:57 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jeroen Trappers <jeroen.trappers@gmail.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, sven@kernel.org, 
	j@jannau.net, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	rui.zhang@intel.com, lukasz.luba@arm.com, neal@gompa.dev, towinchenmi@gmail.com, 
	konradybcio@kernel.org, asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] thermal/drivers/apple: Add T7000 (A8) on-die
 temperature sensor driver
Message-ID: <axJ6qLFJPySgt3mT@monoceros>
References: <20261204074328.3741080-1-jeroen.trappers@gmail.com>
 <20261204074328.3741080-3-jeroen.trappers@gmail.com>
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
	protocol="application/pgp-signature"; boundary="uemn5qygu43v35ps"
Content-Disposition: inline
In-Reply-To: <20261204074328.3741080-3-jeroen.trappers@gmail.com>


--uemn5qygu43v35ps
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/3] thermal/drivers/apple: Add T7000 (A8) on-die
 temperature sensor driver
MIME-Version: 1.0

Hello,

just after replying to (implicit) v1, I found this v2. So I'm repeating
my feedback here to make it easy not to miss it.

On Fri, Dec 04, 2026 at 08:43:27AM +0100, Jeroen Trappers wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/platform_device.h>

Please drop <linux/mod_devicetable.h>. It's not needed here as both
<linux/of.h> and <linux/platform_device.h> already provide of_device_id
in a more effective way (that is without introducing many unneeded
*_device_id and thus useless build dependencies).

I plan to drop <linux/mod_devicetable.h> soon.

Best regards
Uwe

--uemn5qygu43v35ps
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSe6UACgkQj4D7WH0S
/k5awQf/fKLZI1rQNt0/iQfSA18Nz83w3xdUGv9PSVONfAOGqri6De9g7RM15LHe
tJGsBd4ovAxL9NURvR2Crc2T3LMQKxEp/jovKMhhZyEZf9sNJRPatz8AnaR+WIRI
wDV0MFg8IkwwH4N61Ky9YzQPmu0z0sqok7RpnyillP9OUPs48STbUNAO/gVjppxm
bWSVpZvXDZzJtRNrEh1+pxb6VC75FPpynZlSG5LOZsDKJt5moJIA9FcMpgEiEOL3
NVH1zdP7uFfXM3npb/hoNzy2mdOD159re6SpoZS2IMMXMVIPXUrG/hFv/urIv5yE
CGJBdupq9x5qJ46NbYcWJk2q5135CQ==
=BwE5
-----END PGP SIGNATURE-----

--uemn5qygu43v35ps--
