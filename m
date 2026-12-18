Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580046;
	b=p+02QF4Cz5sHHCuEhZ3QS6EFyjeN4TqZAm0RO3lIpCPZo2Owmv+NvZL2uyAs6yjJatuJ
	 mmX0RR4ewMY01fShAkzNgPnWph6ZfaMF5HL5H7V/1etVJoHf48R5gslk41NQ3Xf/FkyY/
	 FyzT7q7sABq93ERZKf5xVBdwK/xPtN0ze11wZXxzAfk5CBQX+Vip1gQLBF4dbLoriqIvj
	 nUqtMGC9LXgugJJZ1izTPw6zTTo+w150MmJKzadAVotMhvmM7tPyaOyuLCUKOnkj0xNLU
	 +GAa8vCvFkFnz1tvOsozf8QCW/+87UQJS23iTwEh4u4E96yykhoBFF1JpMXvlTtGU5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BI5QetyV0G0rgMFne1EdSRfotPfA05LnhSF8v0ksRKo=;
	b=vll76rAjgm28VboDxlLmUUJzkMvlu1R7Z/7CrS2a+0sbfBaE/jObztket8IyVCgIbh0W
	 VlNSt9+29H3Ptvu0fnHUobSfBKMZbSQUOuEtqInoY0OYiJV5ixJUrvt3b7K3l13ytBYgO
	 b6TrWMKb1n6xA7pPUhbXxgXSSBXoTj+Pigc6ydeP67U+adfHwoV46UjWtTRWBMqgBL7si
	 uxwq47l/tLoOlyz+VxC5o3H4uumtELdqe3NgMZ1qX0/lpRep/uAghh/8r6xNUFBrfnXQm
	 5vFeKwOxlaOEdNrJX3KBMG+utYoZx+0bm9pot9No8Ugfz43kWSWQ0PeSCcsGOCdmX4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=I7kOeggY;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BCE8606A32E
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 07:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BCE8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=I7kOeggY
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso981608f8f.1
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 23:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797580044; x=1798184844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BI5QetyV0G0rgMFne1EdSRfotPfA05LnhSF8v0ksRKo=;
        b=I7kOeggYonS2vaIJJol4jAuMbu/a1XXKdKpnRKpfkjerCg6gwEHKREW1QTbbRa+IzP
         rQt2rgPN4nGnqYuoNWtXnuXCfVmLztgC1k5Mdzmxg/rQFhtWErDkiV/vAr9hKIaqx6YV
         I5TJY+wfm5MqOQs146XPyEB4lCwxlzt3q1fv8g/bsO1l87voHqleWOuj9rdW4w4v8Rtd
         /5eAeM/gxLvn4uvMpGwAB5kJ7FaQj4aB7bafaPkK7ECwmMbZy4cm76GwkqqhvFw6yQF9
         OJV3UeDZmXkf+8VyMkwTyta6Zv38RLv2jgtgjno7ygmq4xWwbQQsQYL5Xc6V8iLl0rOz
         6+pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580044; x=1798184844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BI5QetyV0G0rgMFne1EdSRfotPfA05LnhSF8v0ksRKo=;
        b=Bo3ki5qzvFSCpByXYOlDvNrI4Qyml8dQcNb8gQWke754WtsJIjHqXm7t6QzlXfzuYy
         yHkQmsK9bpshZgM7BMCdcdIDp8sHH59khw8wa2znYvKeEby5vzLF++reDWhM3CGUF68u
         aMusZZyE07hk1bPAMQfnEZUfB3Ynlsd71g9EGVMNYLHfxSEiolCMxmBh+MkKm5kMt+sx
         bD4c1aVpqPNvLkCDgK6yxddwjLuR0C1X1IFjVStdY7njkAH6qXX15Crb9eJAOsWJhwXB
         +6NnrLzcyyzeJ3MsLCdnnrbhAcvuFqEH79qHV1ORXzI0CnAw2YZ7ogAjAp9IJ3zt0ZdF
         Q0Eg==
X-Forwarded-Encrypted: i=1; AL+hErGzFn0y9vbO4HnCvDjGLmmwxzcKQLGzAv6sco+RC+Qu7a3O1vOPQSZXGceyTsWXxgolSZsaUOxONw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFtmBLmGifAI5r6mb6uv9Jgbi3laEYj3LXgMG6PB/vS8Hd/CPB8
	iZ9h/SQhWBz3tC1nr5lxYZ/7nGF4htHLg1vkFz6lovemPm2p+Fp4ReJRg9/iTiZ3YLQ=
X-Gm-Gg: AZFdTZeyHAy3rUGeiIMNAl6b809g6ScZnZgjfjEIoXsc9Jsf4UqCBCBAW9pDKtlOL8N
	K0OAXHD0D07F6EEKJYAAOIAiJ3qokyHaSbnTn5iBcm0cfJh0BgmUxCdjX0RgwnQEwxqGgaKJZIK
	rHEato4ESsQc2ltfMJ5+9dPeiz9BWIUSw24xauXPrTfXHAPKapz2YcEVbLGQfG7ZY1Gnd5x8fwI
	/266G/UKPhOZ2W/ZUxgBJd8iQaEK5no4JDnzghYPzWwEJY9MHZ9oEVmrzD9NvH/pqRcSIdTOTJE
	9vUfAThaYa7rMkdNAzyCO3mEwp3IzQHcq72Jrzmjin1BS+W0pgv7aB7qBldxw8eQFB4MM/yaZ89
	k/Y1Q/sIVDv/Ji+NZAq3Tc0L+N0TPoMsH8avcrA1E0t68bmaWsWddxaeZ/iyRjF7egxcRHY4+qA
	z0DvNJ+O0AdgASKOJBU9I9UBOtXV7hgy/YgaXihmV6PDXh/CtxrRW24xNn416vqmaWHB27uDrSl
	Irnpu9W8hYMp9v+Nd0FasEJ6N0LOez/UtvZsvFZxBacE9I4Tb0EC6nWPnZq9jF0iP1ZXALtmMG4
	tmxpAW8VT7fA+1HU9gIK9mB5+LzrAippCSE93d5HKDnA0UXWtZiGkk46Y954
X-Received: by 2002:a05:6000:4210:b0:4a6:d298:832e with SMTP id ffacd0b85a97d-4ed71b4aafamr1449042f8f.45.1797580044441;
        Thu, 17 Dec 2026 23:47:24 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6a1sm17971534f8f.23.2026.12.17.23.47.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 23:47:24 -0800 (PST)
Message-ID: <a5645267-475d-4a78-886b-8d4b26f6d6a1@linaro.org>
Date: Fri, 18 Dec 2026 09:47:22 +0200
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 6/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable+noautosel@kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-6-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-6-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> probes colder than ~10 °C is untested). Give slot 7 the hot trip's
> hysteresis, and unused slots 0 K so their falling comparators do not
> wrap to the highest code. The thermal core has no callback for a
> changed hysteresis, so a new hysteresis of the hot trip takes effect
> the next time the thresholds are programmed.

The hysteresis of DT trips is read-only in sysfs (thermal_of only sets
THERMAL_TRIP_FLAG_RW_TEMP), so the last sentence doesn't apply here and
could go. Nit: FALL7 ends up at hot - hyst, the only falling comparator
inside the operating range. That's harmless today (INTEN bit 7 is clear,
and pending doesn't latch for disabled sources), but parking it like
slot 0 (hysteresis[7] = threshold[7]) would make every slot follow the
same rule, and would matter if bit 7 is ever set for THERM_TRIP.

cut

> RISE[0] enabled. If any threshold, hysteresis or interrupt-enable IPC
> fails, roll back via acpm_tmu_restore_hw_state() (clearing INTEN first

I wouldn't do the rollback:
1/ thermal_zone_set_trips returns void, the core does it at best effort.
There's no other driver doing a rollback.
2/ the core has already recorded the new window when .set_trips() fails,
so rolling back to the old one doesn't match the core either. If a
recovery is needed then it is better suited in the thermal core.
3/ firmware IPC failures are exceptional, I doubt retrying would fix
anything.
4/ it is unrelated to the storm, the threshold/inten path was already
partial on IPC failure before this series

I'd drop the rollback, has_hw_state, the INTEN-first ordering and the
threshold/hysteresis copies, and keep the v3 error handling

Cheers,
ta
