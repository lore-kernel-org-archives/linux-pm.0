Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346323;
	b=nbdQEbguBIXcWr0txyEwSSwCetsItGUreNY10pJUwjkzM1mIe53wKn20iL5gRn6NHTqi
	 +nh9nVxI8AK+rOMJov44YI0OwVfYC80v1kvBWy9G4jvH8jxiuaVVi3a4Njq77JtNTjqAq
	 32/PzxE1FaUc9CLWL+JRkkuuUrOUcr+6xM7V6eEAW+PR2JnH1t/zcVuNCqWlbljYJNqv8
	 0u9hPO96qbNx0//jrfbKNQ6QHJeuDE0kL94n0z5L7e410y3ydIt2sKRBgN3ZqA1svgKB8
	 IgxSiy6WcO6TsdA3PGd12E0obDzoFOKU7Jd0cKVquOpu8jPbtdwdbSwh1vo7ZygeQxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:Message-ID:To:CC:Subject:In-Reply-To:References:
	 X-Bat-Referred-Message:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cuvOo88Mbf+0qs8SkcebNxVspSWWbzC+RzS3nTQO+Po=;
	b=NDP+RxgY2ndmVcjEZJsG2nVQhqVI6sOocMXIagpCujjZeCAwf1m4r/pr3NAiety5hp4+
	 2W9KZZ0MogKT42eY6AQZBO5QXgmp1jQ29SvWhTCQ91sXnJiNWTYxtXjvbscfX4RFhkNru
	 +c/jrW4Vh02A94B+MuiT4tgrE4LEqdQt/QRDdSfVZa/fV1E5ZiL4OuedNpVQMUqmgwrTX
	 TeE2lnf2dDrDSknHIr9Z0buKn01GwBgD+l6QSuVYh08KSKUIRXivXMJZRtL9Ici0I5wPG
	 vh+X45sGLeV0TU8QbBVSHUTHyO2jirH1qkTrsf9iDWAUFy3Wme/djXR2otVtj9mL6Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQ7g595s;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C01606A31D
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6C01606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQ7g595s
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so558067e87.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 06:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797346321; x=1797951121; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cuvOo88Mbf+0qs8SkcebNxVspSWWbzC+RzS3nTQO+Po=;
        b=IQ7g595swNeeOgJm0k71FAB7neNGw/N73q3Tx6fege1O1tNJacn5gilzYqXQgAhRlS
         6n1zwmRmF2jL7PUlBPBVBoXVhTr47VbiBMgUEMYhunLKexwKT/MZpvq3/FkXERDVJfSr
         PZkHmZme4y6Iwv5ZCGU0ERHcAKN8TObTQbpMR6OgdvB0hGmESTHkWH656AuYA0bsYbJw
         lIbSUe/5M4hXFj7tr95icZ8zHUAKsoPSi+hFoW14ASmweg4w1mW43XAsgGj2MDRDC3R+
         A8hMnoIC54CVSwtKfHZcLmk1V2VW30zxwY966hTrJl8RK2KeKbcFX5fckotCr3xJ5Fs7
         dbAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346321; x=1797951121;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cuvOo88Mbf+0qs8SkcebNxVspSWWbzC+RzS3nTQO+Po=;
        b=nJORisjF9pkLyGPjTXikGrxcfY2UOISy1yN1iRVFsxrYe1WMrXB9+A6R9o/Wm1h1Ty
         haKW3jy4sm++rgtF6f6ekGgD3uCnoy1Y34O6gBId5rXOEsauABPKqiaaBf3alFwDBIJL
         37MwbcfpNef3Gj+o5hc6EX6MTKMsGUYYRikrqRcpv1b5qGR2rRdpqA+0yfhCyuwzQUFU
         gimbaVrV89HQ5NfMiIonNRJ7Di2LCAhwb+cRePUYgZB9vlmU22hsEff6cUruIJw1llO/
         MKTCXYJB9Q5svFhW/74eX2IAUOHyLUGwfByjiYvUzvtFhhdQ7+l5eyBffel+JnVxZziq
         oi9g==
X-Forwarded-Encrypted: i=1; AL+hErGL5rlPlEYrqxTfDK3/8/s7IOciW7r86Q/89u2Wz5x7jtmBcFkSZhS0DIAggZQRvFVxVHyNCotCrA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHnCeBAtx/1AvWYu5ExMeEWoS+qDadoQKakhgISTD+qHXRS7EPd
	z0EGpFYdoATIilXFqiytsBHYroB74fbZZtMAy8AoMtQVUNdg/RfCBzKg
X-Gm-Gg: AZFdTZdTEYFGQQsEiJDLQq1e/QxVBm/S7UJNV8mhXXMJT/fEY9leBS+BdABOBEFhhAH
	ulFwcvGREQMs083uyjKIophcMQDsvyv8JKLuesz+cUikcIqta49SF57ntrAzTBOPf2uwrRWHM1V
	3BAQOchK6yS8ul9AanpkxxcaJ7csQl6vG0WLjNF6SQ6QaWXCFqBn4z3Y0bFnBvqdJFHzlU+15GQ
	G6BiZJZQFG+qjEG1CdxWVXVF6uWfpVAyzHAS9tLWRjbGTTPYIcwcJ4KqFuErV9FBZHOC2V9kjx5
	ovmIXV/JfytLhe0+G0P8QJaF5N3rCoDovHJDiC1tRU6QJHUh+ouRImDAJUVrR3g+QZOONKQGZKl
	mqdBCJLdEW5V3vqYF50Viib6ZdI/gPaf6w/MWY2suc2ua3WpG0SmB6ZEomZhzqG47AzDQWgVotH
	Xa73nATN9qWtuYmHw++IxowNBpkdBRfDhKwrmSzr7tkguaYDyF0QLBvClkPYTVpa6k9ngAa10HX
	DgVTUUcYQF4c9Xx4uZSmvUMEKx09SFUMh1l1/np29qlxJPALtoBJ0fuU1blE8ijoVpSFzzib4wV
	t3kom32G4pigE8f77hTy/2zIRIhljrZPlIBimw==
X-Received: by 2002:a05:6512:308c:b0:5c3:98ac:32a9 with SMTP id 2adb3069b0e04-5c518175b7emr2941941e87.0.1797346320591;
        Tue, 15 Dec 2026 06:52:00 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d9d7db66sm4615801fa.7.2026.12.15.06.51.58
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:52:00 -0800 (PST)
Date: Tue, 15 Dec 2026 22:49:19 +0800
From: Nikolay Vostrikov <anergo@gmail.com>
Message-ID: <2810628439.20261215224919@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>, Ulf Hansson <ulfh@kernel.org>, 
 Finley Xiao <finley.xiao@rock-chips.com>
CC: Jonas Karlman <jonas@kwiboo.se>, linux-pm@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Shawn Lin <shawn.lin@rock-chips.com>
Subject: Re: [RFC PATCH] pmdomain: rockchip: Keep the RK3528 VO bus active
In-Reply-To: <rLlFCASIQq-NxJPUcGQkCg@sntech.de>
References: <6b204afc.9fa2c45b.2241e9.e8ef@mx.google.com> <rLlFCASIQq-NxJPUcGQkCg@sntech.de>
X-Bat-Referred-Message: msgid:rLlFCASIQq-NxJPUcGQkCg@sntech.de?to=Ulf%20Hansson%20<ulfh@kernel.org>,%20Nikolay%20Vostrikov%20<anergo@gmail.com>,%20Finley%20Xiao%20<finley.xiao@rock-chips.com>&from=Heiko%20Stuebner%20<heiko@sntech.de>&folder=\\anergo@gmail.com\Inbox&subject=Re:%20[RFC%20PATCH]%20pmdomain:%20rockchip:%20Keep%20the%20RK3528%20VO%20bus%20active&date=20261215061826&size=0&uid=1601&baseindex=1582&action=reply
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Hi Heiko, Finley and Shawn,

> Instead of changing the driver, could you first check what happens
> when you drop the pm_qos from the node entry in rk3528.dtsi and if
> that brings back the domain into a working state, can you check if
> anything changes when you add back individual qos blocks one by one?

Thanks for the suggestions. Removing pm_qos from the VO node in
rk3528.dtsi didn't help. All three cold boots on the NanoPi NEO3
Plus (RK3528A) still hit a synchronous external abort on v7.4-rc7.

> Also we might just miss enabling clocks for the domain, when accessing
> the qos blocks, I guess. I.e. right now the idle-only blocks do not
> declare clocks that would get enabled on power-domain operations.

I also added 18 clocks to the VO node, including HCLK_SDMMC0,
HCLK_USBHOST and PCLK_USBPHY. The abort persisted with and without
pm_qos (three cold boots each).

I then instrumented the driver using the original DT. When the
USB2 PHY probe deferred, genpd queued VO power-off. I read CRU
CLKSEL_CON0 (0xff4a0300) before requesting VO idle and again 1 ms
after writing 0x00800080 to 0xff601110, before polling ACK.

The first read returned 0x4cc. The second faulted at the load
instruction, about 1.4 ms before the first Combo PHY reset call
(delayed by 2 ms for this test). With the same delays but no idle
request, both reads returned 0x4cc and the board booted. I saw the
same pattern with the PMU power status register (0xff601230) in
a separate pair of boots.

Rockchip's clock driver [1] notes that CRU access depends on VO.
Does CPU access to the PMU also go through VO on RK3528A? Is bit 7
the correct VO idle request bit, and if so, how should software
read the ACK at 0xff601120 once the request is asserted?

Thanks,
Nikolay

[1] https://github.com/rockchip-linux/kernel/blob/16f512f1e10375dc48aa6c26cedeb7079aba01de/drivers/clk/rockchip/clk-rk3528.c#L38-L43

