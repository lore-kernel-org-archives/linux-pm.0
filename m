Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795886765;
	b=cTKFhs9qAAJfDrqJFNWxX3ctNC0VKPdcAqpidkNyxz0Qv3FAzHRInbvtBOFObKKXR9tZ
	 65P9zS8Hel8enldl8MM2ApHxnMpMD2K3iJX0API/bshv4gXNT8ApjR/Qy7KmC1vZSYNtM
	 oxWPMmdYVSJj+TJS0NCnTP5NDSX1lEV9Ijx7BisGX/j9HqYIrCmfHNthdTRA2hCY0JO81
	 SHx0x/8F9sGb5ulivauQVErls4XB62sQftNIKBObWhLaOSsqwZ8b7qaIQTLq9567hLDgL
	 JNeV8CnRwd9jY8BLp2Eu97kcQVRhO20zlvByWAGJJ1ffDl/mBBNtnfA42mgErBg3I7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795886765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=UIILhKy62VyJFc6RnljuS0mhwPuvuDQXc8wKotcHbgM=;
	b=ohcdcz8qOJClSl2xpTOBfOSK3LDG0kiOcsds/vRe0sw09o/V/Eeml+g2i1tOsMa1NoUP
	 /lxwXL/R8pOb1XeBXStNc00ujMcEK0uR0RVGLmrXrCwmd2HAMlDPhEFNCApakKscWeN6S
	 Z4uLY599BF1CKai3CuPmPcNsGC9Mf2TMKS/tKGUIJJgO/QYIVg5YbZcDyZoZ7llQgARpN
	 jupUr1sT3BQF0aSGVKXBHHZe93N/kprRstUbXSQ0PO3H1MfvL8tWG5Qz3OVLZOGMZUzMa
	 oUNLaXUvX9csX1jhr/SYnLfZJWfmLPM2UQZCKvHOythHSDXTeTnvynQO6FPJjS0oQkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVVxx4ct;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B09B6606A321
	for <linux-pm@vger.kernel.org>; Sat, 28 Nov 2026 17:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B09B6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVVxx4ct
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-49412eb1474so5981327f8f.3
        for <linux-pm@vger.kernel.org>; Sat, 28 Nov 2026 09:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795886763; x=1796491563; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UIILhKy62VyJFc6RnljuS0mhwPuvuDQXc8wKotcHbgM=;
        b=pVVxx4ct03R/4wV7xhF1SwMP7Wbiz8oKTUoxodA8zUX3vQaEuEZRgfwdvD2Pkn6q2j
         CGqPM+0gGyA/k7S7kVYfdeifeEgiK2jPtfRaiMM3cxT4CfHvlxn39TXOt8nI+nyhd7Va
         vStm/b8bv//H09ysMqnLBY17B1sDWhe/8bnbz5NPs3CEQwSL52zIsTXW3Gj+/eMc2eDF
         5KCfEIjm9loZVYCKm9f5D2v3xihwZi3xRz2uLFKj2OZkx/oBN8d6YAlTEJHi8K9vAJQf
         jEWlG9E3VnaJ0UIaKDwQYcc2AkoEl6IO2i26TBXhtdsTrrKMYx8cDNED0R3bbz1aEVvO
         lfaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795886763; x=1796491563;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UIILhKy62VyJFc6RnljuS0mhwPuvuDQXc8wKotcHbgM=;
        b=nb3usfay19SEbdUYX1RDYFfMIX6b72RdxWiiCOqUirU1um1llEP5evgO8A/Wvafcaj
         QuXsXOyHBIrlQMdob+6JMrnzaTQSqRFZosL04vkUBZKHZmJ8WcI4l2cmGU0RXGKOCNCf
         tW9B5v0liMdY2Cvp3fBa543Gr6szY0E4zC5TRqrVxlcxAWsgV0+elooXEmzhzID1TvkR
         3ZkYZc8tPtV/UPC06w0IG7xuvS16j0BuSZ5tKWVFjO7WokteRV7QT5TStwYle5Uzz3BT
         YiPdXAHKRszV/b+QO3oKPvAMff2dCihYKhPZP4U3XQUcCpJV+tzo6+hK1QM7e7+KRYAe
         /U9w==
X-Gm-Message-State: APuU4Z/CYU13iOn5fSSBPBhrsar2iifF7v8btBPvDoDTa7XMaPov0z4P
	r8wKqntHUyBV9vgyBng1vM/ileJHjREikM3s0ZZK3n9H95ksA7gMsxx/
X-Gm-Gg: AZFdTZe71ZFOm9qt9cMrItCZAZTkrh71YwCyLXBDOGMgbRNeFst8G/FqdkZQNwLZHUZ
	t6F8FIvUX6OCJdva4hrKS6b73/CeO3H1ff7Iox39QHhxe0XRT9Yb4IQRogsTWdvSknQxKHLg3a1
	F+ha0TfYWrXvMn7ab2Q/o5OKIplr3UrW5lNT+QRUHaXlShWd4gXvv8HXozNXxkuZcNooaP6JWDw
	8kqHhpgAxlwZWuDlFynUl9/ZJ5rleEW8k1g52qOP0L13oPjZiJYy6sNlW0ZiLdtLiXxpYSKMv4o
	bbIn79htEtcvdh0nw6yy7uJm8ya56nI3BRYx3u5WCc2JocqBFAceixNwOaZBfNd7Gg3g5OpIk0R
	OD2RIZfW76v1SuO85+zFN49ZDbAsha9z1E0vqPdpCmTNlzDeqHaatc6fDVzjUIOsJlCaFm8IDsH
	eCiqTERXQEu571v7r702DtFpL2x1KY32bdqwdpbAmLKoylAMwYy9y9FCDGxI0gX0WIHmHZ4/nX8
	p1xw/S3/ItIo3tHAS0jtYUFbxs9uokVFvaGzog0YFAZPdZPVsotGBFUx8NYAXxRisSnPF2gQ9wO
	XVWfwyC+FqjURxuAmJ+MvhKOCn4S4ekGcMyL9JX5jeLLE5xbBXUfPWUIk+J5A2Zlb21R7Yrio9B
	22ZWE4ix0oLEbAUrwNhFu7xpG2y8jSyEoCTfkgqIMbkiuVoqk5g/TkzyDZMzA7V4Txv1rI0rS7Y
	408NDxSDaqpqqk2bj/a6OHkazYscBtARwxzndIGxP0tC3yzbQQ4MQmOTAEvPBLoZ80uh5TuCBob
	oysZK6mhBiJ5JkUgAdAVd4Lqg==
X-Received: by 2002:a05:600c:828e:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bb8878702emr606270145e9.0.1795886762883;
        Sat, 28 Nov 2026 09:26:02 -0800 (PST)
Received: from jernej-laptop.localnet ([2a00:ee2:6a02:9300:bb69:6bcf:1b11:e85b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm53160557f8f.49.2026.11.28.09.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 09:26:01 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Alastair D'Silva <alastair@d-silva.org>
Cc: linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH] pmdomain: sunxi: pck600: Initialize pd->pck in probe
Date: Sat, 28 Nov 2026 18:25:59 +0100
Message-ID: <M_-Hi7UNTRSu4uxAGeGpEA@gmail.com>
In-Reply-To: <20261127080625.1982574-1-alastair@d-silva.org>
References: <20261127080625.1982574-1-alastair@d-silva.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne petek, 27. november 2026 ob 09:06:25 Srednjeevropski standardni =C4=8Da=
s je Alastair D'Silva napisal(a):
> sunxi_pck600_pd_set_power() dereferences pd->pck->dev on timeout.
> sunxi_pck600_probe() never sets pd->pck, causing a NULL dereference.
>=20
> Assign pd->pck =3D pck during probe.
>=20
> Fixes: 76e4310115ca ("pmdomain: sunxi: add driver for Allwinner A523's PC=
K-600 power controller")
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/pmdomain/sunxi/sun55i-pck600.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/pmdomain/sunxi/sun55i-pck600.c b/drivers/pmdomain/su=
nxi/sun55i-pck600.c
> index 81c3b18a38a4..46632278b8f4 100644
> --- a/drivers/pmdomain/sunxi/sun55i-pck600.c
> +++ b/drivers/pmdomain/sunxi/sun55i-pck600.c
> @@ -175,6 +175,7 @@ static int sunxi_pck600_probe(struct platform_device =
*pdev)
>  		pd->genpd.power_off =3D sunxi_pck600_power_off;
>  		pd->genpd.power_on =3D sunxi_pck600_power_on;
>  		pd->genpd.flags =3D pd_desc->flags;
> +		pd->pck =3D pck;
>  		pd->base =3D base + PPU_REG_SIZE * i;
> =20
>  		sunxi_pck600_pd_setup(pd, desc);
>=20




