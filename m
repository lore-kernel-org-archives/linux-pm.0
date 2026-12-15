Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356628;
	b=TNC8PxsaFK6IQm6DIobLBSBxe0nGFk1Hvde7aXm33kkGB1h7qM9iUJllytkC4CADW8S/
	 2HF5UOSyLHy5c9vL35B/97Fyqd/fCc4GNks/Xe1bO/gqFfI+PEN3CB76oa0mNmkU16jVy
	 VYr/JAniMZfDjHQ+9ROb3rvyFw8xKcwqCfpkbQM4q6Ba4A8EFUFSaNpA8QOqLefUXPkq5
	 DIIhcqPmbMRIWktqIHOoIy/b1Nz1Gc4OJuRGKS9s9ypl9IzRByKO5pfP85uCqnrzNrcZv
	 vWzP3CTQUYDrvbzTSJY3gIBxsKpDSM6Fg64aAPBSluA81tFZ4vA+tKl3wYBMv/enmPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=5Xbh71TpOZzfmquz01eeL0BhjNGgVHS1xqzXIlCI1KU=;
	b=tJrGonKQhlv65qtPp8MHbtCAlq3aZ3VHwG5/4Gfkv/GSyTQViF8VNJKqsbfPMc5yFnMm
	 cdks6FcEAK5GSVfUmiQrZE4QvpfEZh1WnS85jf3XJS8PQgCq30qCjRgYKzPbDs2v78aks
	 /P9RTzRJCuJfbLv/lB2ytuotvq/gf4iARm7DDj9rhde0EH2zJpqedpFv8fXgZVdvxplFX
	 BM5u6vU+3Bf96fzq+/XAyUdRpkpEKJGHGudbCk7SstrTS3+J6VIb50qmrs59zYhmVk7X4
	 f8bnYpeqiKrK6g4R45mqrxPE+Bx4grLoVgcuY1lDX5qeuhD2XmPA0G61XbdMzvu2mHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qkT2awlC;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9598F606A33F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 17:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9598F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qkT2awlC
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so6569755e9.3
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797356625; x=1797961425; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5Xbh71TpOZzfmquz01eeL0BhjNGgVHS1xqzXIlCI1KU=;
        b=qkT2awlCX+gAhEv8wZBhQwYoHNmdxFIClRQWGNSh3wdVhzoYLo9BqQKrw8H6sTcF+T
         2Azc2Ka08A/lEmPynmh88t0BApkPrpbMU5BJ/m8ou/RwhnUruBhma4hDDcH2W0ahQ/iP
         aMDOQfLYTN8hCdpAJJP8Mw2KH2jTI0HeweLas9qSvIxD/2mh0kJfZTQJt/f9jNFrKyCy
         IowR30DOXPm/6g1L31uoKlU2ndJ5qhBBm2FdZ+jcDXpGaNAIY0ipI72mjmg16BVY2b8g
         qCRE5aM1PrHU/Daj/kivPA6mSZ6QXyJnVMLj4K4pr+jgo+bOZxNKQ9xWRMZyT9vWLxkf
         uqUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356625; x=1797961425;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Xbh71TpOZzfmquz01eeL0BhjNGgVHS1xqzXIlCI1KU=;
        b=d4UtK7PArOPi3XV9DYHej2vLykMl/KThgaFkeFZ+Jc9g38RIFv3yPPMeWBKvoulb/v
         F8Jh+Qg7pOpKQ7M8Beo+sePQl7A0HPG3LvyiAnzhY7VyqhNnO3dcTzeOZYJgQSMypESp
         TWBsF9iDbn64rb2ARjKckCqET/0ImlJ/lEo+wHf3cIP2w5OKr0aaD6/GC/1o+MGjsSjE
         TdbepJb1UGCGI9iJdEO1o3Zg+cBmsIxUu46eY8OVpQ8Wf2VHl1sTFUaNz5uSsPLyR+Sq
         nNOY5+Xpu5LL37Hhk+UVLijq8RPxv6Ky9xI3IPxqX9Wx9NsVlnFo6CaBHNpnRaa5jHcG
         N4PA==
X-Forwarded-Encrypted: i=1; AL+hErGjc7iSqEEUGjcoHjZZmVaGmvZC9zlu34IFbnPdB4BNllGwZoV57jmn93azcOIefczHiyjVtMVCGg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGNDDXtth/TOcFglXqW5qD3N8bID3Z8qi+YRsSWOO9bwijqMSaJ
	IR0AurYU1SUNZ+5wVNOr6+G+KyCrfnQU9imb5Az7Q8stpGEtw5KqtwkcVOLiyN1W25o=
X-Gm-Gg: AZFdTZcrdIl6Fr+zDqLdU4Aui7VG95QmsjJ3k1EVqi42hQKT0hKVmlaMwd+shtQDTks
	9+wOvNAFPuKA8cdgbwL8KlU8atFNO+hmZycz6cmxel+eW7f1IV2EWynbjeBPNjunzalYdRzRnJc
	uUjEoPx/GztbwYWBcdqvZN0ZZrNN9LndPfyC8+20SlYQ1e6zxmaAzwNrnQNSPO0Se+S4grPnZ6E
	nDeubbOevOKiMM25cj7SHxMgyxSMKFvzylvugXB5I+SHE+gxVoa3IXyghlFx0XzM+CY7/lxmwCd
	wgARRd8mVLmJfcG3WpslSCVlJPnzu0wC3gRPqkJFXAYhF/3HHsKn8PfUkoyvEbyFeAPGRGzHpj7
	tBgRAeeC4xsobWPkPthywK5jaLYaxfIe6GUuurZzsgJfTCFwzzTdqcKcYcrhU/mqHmyluhZaXpp
	DPS3FI/7iJ9q162hVqBHSorr+ZQ5ftI8b4vbzLskxDDT/ftC4Dlc2gc08aRpOKrInU0+komnk0w
	cd6y8OQvBy0DrpgZs3aMjpXAFMoiFMiPZPz219zFgncYQ3jUphXUTZ0TUzw3/IFCjKl9InuMiaJ
	nacSGW5Y6Ut5bYZ89FoH2Fb+RPoa7ON1ZIIJU7fJjOeBpQgijHQVYgc=
X-Received: by 2002:a05:600c:540f:b0:4bd:46dd:e650 with SMTP id 5b1f17b1804b1-4bd46dde6f3mr157213125e9.1.1797356625059;
        Tue, 15 Dec 2026 09:43:45 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm65675455e9.1.2026.12.15.09.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:43:44 -0800 (PST)
Message-ID: <a619809a450218bd8119e0db2d11b83817764e52.camel@linaro.org>
Subject: Re: [PATCH v4 2/7] firmware: samsung: acpm: add TMU set_hysteresis
 op
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, Krzysztof Kozlowski	
 <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar	
 <alim.akhtar@samsung.com>, Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki"	 <rafael@kernel.org>, Daniel Lezcano
 <daniel.lezcano@kernel.org>, Zhang Rui	 <rui.zhang@intel.com>, Lukasz Luba
 <lukasz.luba@arm.com>, Alexey Klimov	 <alexey.klimov@linaro.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, Juan Yescas
	 <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 17:44:20 +0000
In-Reply-To: <ec68bad8-6c04-41bb-a7e7-b7e3d620248b@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-2-46402d9fa4d8@linaro.org>
	 <ec68bad8-6c04-41bb-a7e7-b7e3d620248b@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Tudor,

On Tue, 2026-12-15 at 15:41 +0200, Tudor Ambarus wrote:
>=20
>=20
> On 12/15/26 2:57 PM, Andr=C3=A9 Draszik wrote:
> > +static int acpm_tmu_set_data(struct acpm_handle *handle,
> > +			=C2=A0=C2=A0=C2=A0=C2=A0 unsigned int acpm_chan_id, u8 type, u8 tz,
> > +			=C2=A0=C2=A0=C2=A0=C2=A0 const u8 *data, size_t len)
>=20
> nit: const u8 data[8] would match the ops prototypes.

Updated in v5.

>=20
> Fine by me to go via the thermal tree, but I guess it's
> Krzysztof to decide:
>=20
> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

Thanks,
Andre'
