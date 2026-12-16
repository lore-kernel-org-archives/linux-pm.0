Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421426;
	b=Ddbvn7SKgq1T4DmORSBUTuWtr1aurEMWJ9GsUTpwG0ZnVBDXnJ/XJD2lREt13ZUOcXVg
	 9WAWuHCAVFoRW3Hk+wSDFyDUAp3UutERWcZkicZiAiRl5prBRV12QV4S+j8YmOlpj2hJu
	 wjSCGj8rFNxQ1jQAky/tPj4XYY56fVimgAN8HWMdIO3l1MDfiK6hzLR4bxrDbAEuI5yLF
	 VWSVUAHxLXW0HIxK6uk4mfQWtEUinHIoWOsVtRYopSSGXBZlfgf6Vs1S20KH7IA2dhXMm
	 n/j8erdUKtLpunGAwS6MelaZZsKhJoGH6CwO7NuW3CcgSx2NjNiIyh+IzcIkH0wrgBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nvbXokpkANcw3JYxBu2Rm4lAge8ef8I9FlkzJSb23as=;
	b=0q7JqMeFoKPk52EcTnjoeDCoWUautmmaggFkN2ZzJyuQp7MAVWIkHmOLlhZG+0LPUUlx
	 xctlhuq/ZsI8XbwzyOcZrEN4vqaT0NJb0wTkGsB/fQZx6dS04+VVvw83hRH07bDC70P2a
	 KYZLb82tw+uyfnPbf1qY35mzr/1DDSAL1afpSZxogShWfoQgAFVky4/u6W3CL/aY6Z8Hv
	 WnvjO5FUtXrJQgZNtghVR4+Yl8YiCarOLIapxSma7/tM4kOeQbmuA8kX4yt2bOTYJSd0Z
	 FaOH4w/bfQH/PkU2/MatSbO9Y1V/Pfqri5VwVFPYoG1FmuxVpVATIqtD7PDm3vTZXdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IdebG6Ml;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED771606A31D
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 11:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED771606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IdebG6Ml
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1591048f8f.0
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 03:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797421424; x=1798026224; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nvbXokpkANcw3JYxBu2Rm4lAge8ef8I9FlkzJSb23as=;
        b=IdebG6Mljv0NE6DGiZU4h3KZmZIZ4f97B7KCApy6p6M3CPAHA2HSEFobNSJ5tSKDLa
         5nECa5wDTVrt2tRDbqE2jYT61uYLGX9RkHQ2JdEeTFj4eJclnP2WfLI7HacHEw3qwWuU
         bvKy5A8eVtk6nnaFCz4gPMFiptVAAIo8KCDP1P62nz/4sRJdY3KDZAzADEDy+CClbHvF
         sgZK9B65wuuAzby2tUrkjymH/ZHU7vHjwjEZ8rCwu08jpvj1Vg2xgEjx+IolYoZU7Svb
         mMnTfQ/80Qz7+V40dEENaMNfcbWrbN+AcuhrI1RdRWq48sIFB8aWZ3CMcQruzkz39o6N
         wnqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421424; x=1798026224;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nvbXokpkANcw3JYxBu2Rm4lAge8ef8I9FlkzJSb23as=;
        b=EOWSEM1pLp5qJm8eWLSWHkjv7M8d51rwng3WX2st0RzJVGCTB6LHH4topkLCLAhiOh
         lHEc/9UKjCDnYGSjUxXxGqYLNSF7TvN0gO/pw/QpF42MzdjAP4d3VAQNAX89ukSkFKuR
         I89XCOdhT3o1CttozCN5aXyPQk+BR7McOBHR0Hea11GdqaLMz5OR0W01qjiCOIkzWfWH
         hH7fjtPQc1sPgJhqkka12+v6RXLFZb1pI7sxakiQc3AOb75Kkd6pCVzHEaz4cb2FtzD0
         cHMLxInPy58GlcEq8vqyTUx5LsBci1Pls9s4dVldI2xKPoMp+qpBqamyuw6XHaFmDFHM
         AmOw==
X-Forwarded-Encrypted: i=1; AL+hErEjas4JyRv1Vn7Q0/13i65wSQB/T3V2afDRCMog4diYTVNl29RbOp3TLisW/2cTgHUnQZjAzwdQvg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGydyOjQXHr9jGDGCCu6jkpiwzW7MAmOuDbgjsxxHuffYnZo6FQ
	ApsqA8PBX0qLEMRP0yxYAuKEciG76LGc+RuCrNpuoKtiVaEfzlrPmCQV1rwXXfLNDBg=
X-Gm-Gg: AZFdTZdH5COlkhoPfTonj8EAhnrcLkkAKqrXUA5+OleqXJ3+kQPOniasGP4tibBWc+K
	yLfB4rmVLaY4QjUpgJsITHVcI4sTqgNeFPvF3wzkIl2m4hMt6IWTwr1+hsmFDfxKnaO2BGmQLYR
	RiRhrULijuOVzkxXqZK+sxNYVboFYuBJMqxaqbHtcBQUfyOvk8BHz0or4AqxF4srezdCwZz3CM4
	8dcXG/tyhavRNfYaI+MUUSR8Qh5VBFKQv+4rTTESzEUvg0zqfFOd4z23scLrlgO3xUmBPn3suuE
	Wb4zjT7YpGamIav/tnZggZeGjhUk/OOumHDxA/PL9x5YpjH0OBo12Tk72xDe1O9U2QDQtbKRTU/
	RrrhzHIgqNOrWI1RvQE0Xq3FdfJ+LOcDbphjTGJYiWv4jILXCDvU0JTNFdbLSCDKdHd/J6gxXSw
	ZHtSuOuhNztKZLFJxbLVYctbj/P/hPpTe6djBamA5jTO1ZKSQ5RBqm9B5CDrGlPXEWZv/90BJ6w
	JUjs880Asld7OjVaJWiWh9xfY6EU2L2hhFmmiGDz2Ml7iB5x0bOLBEDEn9JJyB5C3QZ379wfYrI
	JKICbUJUijlTvqnk/FAV1f6g7Bu6dm84wHpjHxc5cETjxnhVHkeKmrFNY+XzFhnVFVheZIdHlXm
	U6ZSw
X-Received: by 2002:a05:6000:4b1a:b0:4a6:d298:8328 with SMTP id ffacd0b85a97d-4ea5cea91a0mr4767218f8f.54.1797421424333;
        Wed, 16 Dec 2026 03:43:44 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm4626922f8f.43.2026.12.16.03.43.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:43:43 -0800 (PST)
Message-ID: <e2b7bf5b-1abe-4625-a574-c2dd7e51df40@linaro.org>
Date: Wed, 16 Dec 2026 13:43:41 +0200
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
Subject: Re: [PATCH v4 5/7] thermal/drivers/samsung: acpm-tmu: OR pending bits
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
 linux-kernel@vger.kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-5-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-5-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

 
> -static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
> +static u32 acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)

nit: now that it returns the bits, acpm_tmu_get_and_clear_pending_irq()
would say so


>  {
>  	struct acpm_tmu_priv *priv = sensor->priv;
>  	const struct acpm_tmu_ops *ops = &priv->handle->ops->tmu;
>  	unsigned long mask = sensor->group->mask;
> -	bool pending_irq = false;
> +	u32 pending = 0;
>  	int i, ret;
>  	u32 val;
>  
> @@ -433,16 +433,13 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
>  	for_each_set_bit(i, &mask, EXYNOS_TMU_SENSORS_MAX_COUNT) {
>  		ret = regmap_field_read(priv->regmap_fields[i], &val);
>  		if (ret)
> -			return false;
> +			return 0;
>  
> -		if (val) {
> -			pending_irq = true;
> -			break;
> -		}
> +		pending |= val;
>  	}
>  
> -	if (!pending_irq)
> -		return false;
> +	if (!pending)
> +		return 0;
>  
>  	ret = ops->clear_tz_irq(priv->handle, priv->mbox_chan_id,
>  				sensor->group->id);
> @@ -450,10 +447,10 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
>  		dev_err_ratelimited(priv->dev,
>  				    "Sensor %u: failed to clear IRQ (%d)\n",
>  				    sensor->group->id, ret);
> -		return false;
> +		return 0;

nit: if the clear fails, the bits are still pending, but returning 0
makes the handler return IRQ_NONE. The level IRQ refires and retries,
which is fine for a one-off failure, but repeated failures get the
line disabled as spurious.

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
