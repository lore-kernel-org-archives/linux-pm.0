Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017020;
	b=X/PCyCFCnFk3GLZSp+ckV5MYjyRN6XJ5LlAIKiUA9aEVWaygwP5To6whewL0lpCwL48l
	 nGV7WFDksKmjNTKj1z4rkpF0NGY5ONbDZcTe2DqFxF1kAwGt8sHvp/P/NUkcwT7UcJDNq
	 e4Ag0cnZuLoPSYrrUAAyynTl8YGPaAvMSNSeUGhdt+gvYYrXKEUQh5Dbl9oYV19kc8Io7
	 cGXGoaBWNJXHZj6RvEllFj8WTNQLOkHSF8GWkcElPVJgr+WlGTYr3momGWVycxV/eFhHI
	 +yIo+EyE/StePnFLAp5/VaXYsEjd88ReM8jspdmd90C9qFVHKQqq5ZTn8ug2+GfQPqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xTrIMjgUKmASyyRyIbFGn8cEGFpFVy02DIBJGM4FFBw=;
	b=HKt8L4I6EcQqCktEduipX7moc7viLo99bOjW88/FbtNsRWmsbg6Th1qmrghTFFT9Vd+i
	 KGoPhPpNHM8XBYtLoV3NNCTB68al18CpRkN65aTG0KIfO2wlyUGkhn59Ujd5VVWQ0Z4Rz
	 wK+mDJXbv1W7zwfY7bx4f7Ktzj4j46LzJKYX9mfrmleUWfaZf094dmCFJFxciG3rAC3pb
	 ioPfcide5jYkxbWNPFIs0SnPXgs8nTzg+tcmMzCMrOwiOtsOgxbNxdZ3LC9FfgIHi7haB
	 CrmmucNb29vVK4bOKfsODaATAcQJQJkxeP4EjY+MqtbGWcaSun10uimY+was3OJXMYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZQr1mN0;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177C2606A33B
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 09:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 177C2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZQr1mN0
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so15623415e9.1
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 01:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798017018; x=1798621818; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xTrIMjgUKmASyyRyIbFGn8cEGFpFVy02DIBJGM4FFBw=;
        b=oZQr1mN0Z2ZaWxd1SqoBXyvObd/sLqArQlqDnSzrxswDPJ219S4fXNdYyxWvCgi4nk
         XIl6b9KAtFsHU6sqR/K3IyQZJcSzkvhbPvX3L3ORUMYgWNYYo3kw13KRyNuk8kxuTAuz
         uesOYYo4BGtLknRbiHiXj0euiCxnDhOOlTIH51eQCAzOQrZSTNUTMkrOaYVK7+p+T4D0
         m+npPhV/RBrrFPngEgm0IC2knqeBhKn0YqbZJLg3yeubsBGam6RVSCDKyEoEvVbQ0Kb9
         ue22K6fT/8wBL1bGGqr5UeLPS4PEo0aeaPj6Ra5IsKtKphEeBWJOyAYLGIJR5nLmwkzo
         Us/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798017018; x=1798621818;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xTrIMjgUKmASyyRyIbFGn8cEGFpFVy02DIBJGM4FFBw=;
        b=asIqo2gozDPsEKFmSVx7fo7k6a2JIrUK+Jyppth1mfEUx0q/KV7c/uIEfOpPEdemi9
         9UOrjD929HWYz0AvuT7LLyice/AClsKWdLTyIwYGfQU7UZ8j1CGsjNmUCPaaFJzgmrWl
         osEctt8IAyntipmk9ghINRlleP4S1lV8/yhe3V2hoWqy4VMCBXotKgpTyRg24D2ZBljI
         QGgpYxLOeZ2QC6oY295sr7nZd6yBWI6LZHGLn/6E0l2y2a+mzoVxgTez8tRHUAa5ruMV
         zvohxovIy/XOkht/s+hDKuNfhYiR2VCWCF96iMXbTGFHuwLPDL9p+VWiD0q5D1MZ8A8o
         gyJg==
X-Forwarded-Encrypted: i=1; AL+hErHlNQmfte3is3F99RzZyr8ntO4VpRb3D6x4kqwsRRYOxqoOWLYvl5l1grWwD7G3nSvC7e0u4T5Zmg==@vger.kernel.org
X-Gm-Message-State: AB4q+uENTXynCQ4rF9avlTp/55OzqXsbHfebSBUNjQzv4LcpLuJD8sZR
	9Fk3H2OqKqjSMqJcD2qo+TzKsqEWlOBiVgfuutc866lw2NL6cZ0yxJfJ
X-Gm-Gg: AZFdTZeOjNCwb8u8m1kt5fXyVicav4MeCxNKN1QUOk0vsD45kfr08I8Dbm5misQg9S7
	KXMeGakw+qhFp0LTcDVsPkhT1XlaupMC9IveNn3oZZCR4dppgLko9dx2Uoz+0q9EzvxUeFwPgEr
	AIFbxYIQSLtyJvw5RUDfb9uXUs4NxCu733cTUwMNFcbl1TYygSpN+wMe5gK4uye6LIY4we32kSf
	LbJ5RCWkQQ+uSP9UpAGIoqIakA8h4NmIBoCWvsGKGNKZEC6iiGqOzjdEzDBFVhzFWkogX5QgZ9D
	9yp+2t3z0hj5cRjdCrzOIn07QuEUXeV3RSNYTJx63uM3SjFwsv5jv2N053alAXlWXiXjEfb1At/
	J2wJ5UzYg2LstJtkQqx4c7WMIr650iTpz+Od00X2xUewHxafzW7OAWkj9BCSO311jA9cM6AV5fc
	iBAXgZzDNwiZGdVJkwCDUqobpARfUyg24CDCdPdlLftlQhk3M05LEqnm5JpHIe60wXRqjUzlOpr
	870BklV1rZGR6VmHo24ssU3Xhhi3iuj2wn+lex+xC3zBoXnIAyaHxM01jQsita0EqE7y+ROxLI7
	eYslmLJeKhtbIneJwGE0dRnvYABt3e9cy7E2zVidn9cLLDk=
X-Received: by 2002:a05:600c:348c:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bdcf8aaeb5mr89478285e9.12.1798017017999;
        Wed, 23 Dec 2026 01:10:17 -0800 (PST)
Received: from legfed1 ([2a00:79c0:ad3:c00:22ea:3d6a:5919:85f8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm249853695e9.0.2026.12.23.01.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:10:17 -0800 (PST)
Date: Wed, 23 Dec 2026 10:10:16 +0100
From: Dimitri Fedrau <dima.fedrau@gmail.com>
To: david@ixit.cz
Cc: Sebastian Reichel <sre@kernel.org>,
	Dimitri Fedrau <dimitri.fedrau@liebherr.com>,
	Thomas Antoine <t.antoine@uclouvain.be>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-pm@vger.kernel.org, stable@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 0/5] MAX17201 fixes for stable
Message-ID: <20261223091016.GF101903@legfed1>
References: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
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
Content-Disposition: inline
In-Reply-To: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>

Am Tue, Dec 08, 2026 at 05:35:45PM +0100 schrieb David Heidelberg via B4 Relay:
> Various issues uncovered while testing Pixel 3.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
> David Heidelberg (5):
>       power: supply: core: report simple-battery temperatures in 0.1 deg C
>       power: supply: max1720x: fix clearing health alert flags
>       power: supply: max1720x: return -ENODATA when TTE or TTF is unavailable
>       power: supply: max1720x: fix current overflow and capacity truncation
>       power: supply: max1720x: use FullCapRep register for CHARGE_FULL
> 
>  drivers/power/supply/max1720x_battery.c  | 55 ++++++++++++++++++++------------
>  drivers/power/supply/power_supply_core.c | 12 +++----
>  2 files changed, 40 insertions(+), 27 deletions(-)
> ---
> base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
> change-id: 20261208-max1720x-fixes-c2dd3204e66f
> 
> Best regards,
> --  
> David Heidelberg <david@ixit.cz>
> 
>

Hi David,
thanks for fixing this issues.

Best regards,
Dimitri Fedrau
