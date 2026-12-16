Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419820;
	b=WzPQ/1gQy8yGamzsidSbQCTp/inWTm0QeurAsZx7Rr7Em7f2kaHYriy1mTpm3cKSqWlz
	 S88+/+gVB0adPsIBv3F5RiUJWVFy17bch4eNUObEwlaOC6uAa8DaHChIWoYw4ySFR/iqO
	 At/APFugC2a7kwNuW3WkBnpYYnBNX/RIiSvX/Uidk7lsniIuwzEUJ2fpaynD0Fn2r3zGN
	 5Eoi/exo5Hfv606jJUU2yvTY/hb+28Q7I9mXnHpigoRIhXV02tR7hGnpNaY0QmdcyEW9G
	 caHoCZW6KOQW9YvHww7F8mC/3wTgYVL9qp5yIulPhJ7Hsnv5PxS+z/XZSINUmfZkyxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZCYBuo9dfKD9FKTTmsDOgDa5NmMqpHQYnSVGfFvhsEw=;
	b=rtXpkWz6itIsgPpYZJoW4xrpyTPcv6rkaViQDw3/qd/9Ibm+49780m4ffg85tPFp55p3
	 fib9Lpv0wcgGCcgwPXVJWnhisk5rxhCoFeK/wewN+mqmHu07H4kWVo9l+jmh68A29qMzF
	 4iRjx47ddNMjICAiWkJqvmsEkKLAs8tX96kdBjL7ruMCcD/AfqTfiDLnMLZBCM7PpJpNw
	 yH/a92FuUmtk12BxwCjvSQbhs1lPn0v+C8583iiaV4Oq/fAXmXy0fJNz0Me1mJ02zTcks
	 mrGya8S30pxI8kpbwQ1Br0JP8Kv2RCSj2IjsWBhd2L7Q44wusbXia4XCAeaaR1fdWHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="yYtH/kfS";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88953606A322
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 11:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88953606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yYtH/kfS
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1305810f8f.3
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 03:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797419819; x=1798024619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCYBuo9dfKD9FKTTmsDOgDa5NmMqpHQYnSVGfFvhsEw=;
        b=yYtH/kfS9vNVgT6yqJpoHG5CjAqM7X7SH4zca9RUz2JgKiAd+zBTQe2C7zirwQGvio
         UC7hYo7Fp6Zqhw1XBQ+Wmy42400m+tfpEsiRBxv//avDveMyAvcp+v0PiSMPMP4BGePf
         hPRARBKg7pEwqXR/Np++fMAuJZ/MVsJkVXbYnRQJWCd7ByG1PxMwf9CfEQObyu4TPPih
         JYRGICY7G7hopFvqPnwMewK/L/bjSZiAxCpqOsPww1fVlpHh0Jg5a9zRNiKCAWagDhRL
         jK0NYFpTy2UlEw9r1f1JYwYf8QPikk30Fvpz6fOPwqVM4KbDKXH/UQEAJlmumwtOVoxP
         IoYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419819; x=1798024619;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCYBuo9dfKD9FKTTmsDOgDa5NmMqpHQYnSVGfFvhsEw=;
        b=nmCPRVahPPoOzeyzRM534xPRlFF+T2TVTehnyVPgBE6cHBJNiGmjAx4od5E3fJ/6Cm
         TKjlxNeAeeLQsXUZVG6Yzz2qcXgntDAz5aZI9aZxYdQ1HJTS0ioAOTI+5yYJJKtZGANb
         DfkdVhqHivjxXoaTsFQpT8i2V+xwGUaCNSlgBxJRDUglF2LyN6Z0GuRoMDV7lEJbPMe5
         ld5ci5e5TIvPvay5klQ27+Rq2TSLxrY1jFq0yLRyp5FPgqKSC6Dh1iZNtU60q/DUkEtw
         5kZzikNaI6SgMbrceBHanf+u/tI+ndT74gNwwlPv+ZU4Soa/m9OpOEmt9XvrYBaLQlbz
         QD/Q==
X-Forwarded-Encrypted: i=1; AL+hErGmoKJGytA9LXZqbHNADRwox/UmblDRrtpLVq8gLC6L91dknFW/zyEUQqGiMBNSKU0RqFHUu0ScnQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHZPVOPWr+jisIQ/fGCjmNN2X1rTeB1Ml+WJanaRd+L/z2x5k92
	4c3d8RnEkgmfksglOaM7QsccS1xcwjivB1aDmafsRtvnzULsV/t4eUsuCJrRjwBUbGk=
X-Gm-Gg: AZFdTZdFnZlCHZjyN7DdRLYZS3nLBi7T09zFdv13Ym+o0b8Eo9bNlK6BDU/4uQYWgqx
	3zrh1CIoZUCFGMZ79kBzz+TKolO95UIpBd0ug7jBPiiRYoalnh697LZht6snPnLhcEaJ9AAb72m
	M1hlg+CPZXGl5V66PmZzqaVBqJRVkkQbrMTxnpPlieJmvmabbWSvqkz48x38vPZlrqXWgRbGZXT
	YX3WYdUsBuNbHMq03fFobdSG6dzojFPBdq4sYLeifskFSHU2RxIWUq5k+d9sKB+I61/fuMlQI+1
	zHcIFuvBtcO6Bhk+XXsnFnKf+DxWv7Rbob8lwrPxx51Po3lMb7h7bJs9eyubZj9ctH44aFmbGSS
	FGfEI6awhvYhhSjnsg8CPFWYnOZejfQFXrqupkC6/7MYiiV463bzWoDRl/XaPtMRvW+uBfHnLnV
	Yl/LDtmGndU+THr2RT1sJLCVMJRaBq3DH/BsocufI31TbIAaqO1qc8mYM5TKYdY1OIx/OVAdC5+
	RWPCDUL7gYQ8ORvf6tv+rxutPTKfhQVPcI+QNiirwMWDBs+4wcac4o/0mh1mgOcf8R5RDkqqZKB
	wzTlz0ciOvy152viJitw9XB0EOp8Ob1E39F/er983GRSk0d1TGvlyJku9xR6
X-Received: by 2002:a05:600c:628c:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bd9348e6b8mr36546535e9.1.1797419818630;
        Wed, 16 Dec 2026 03:16:58 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm108700965e9.4.2026.12.16.03.16.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:16:58 -0800 (PST)
Message-ID: <5cd93d0d-4d3f-4ece-be36-63a83aa4883c@linaro.org>
Date: Wed, 16 Dec 2026 13:16:54 +0200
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
Subject: Re: [PATCH v4 4/7] thermal/drivers/samsung: acpm-tmu: add
 .get_trend()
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
 <20261215-b4-acpm-tmu-irq-storm-v4-4-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-4-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


> +	bool enabled;

nit: unrelated change

>  struct acpm_tmu_priv {
> @@ -230,6 +231,30 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
>  		return ret;
>  
>  	*temp = acpm_temp * MILLIDEGREE_PER_DEGREE;
> +	sensor->temp = *temp;
> +
> +	return 0;
> +}
> +
> +static int acpm_tmu_get_trend(struct thermal_zone_device *tz,
> +			      const struct thermal_trip *trip,
> +			      enum thermal_trend *trend)
> +{
> +	struct acpm_tmu_sensor *sensor = thermal_zone_device_priv(tz);
> +
> +	if (sensor->temp == THERMAL_TEMP_INVALID)
> +		return -EINVAL;
nit: the THERMAL_TEMP_INVALID check can't trigger, since step_wise only
runs after a successful .get_temp() in the same tz->lock section. Fine
to keep as a guard.

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
