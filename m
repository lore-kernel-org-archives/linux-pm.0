Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893400;
	b=TpNsINWgJEtc0vp8BSARDH1rLi2yz+hZ+9PzAMA0wOiyvaON7dOAAK1rfdrjaX5VnYeO
	 pjAHGRASQnT8uVcmVNxu81i9NlV3Dm3ciiHJKNAKG9+9MVPVghomBiEBEIPfn/X7mQg1F
	 4FoBIEgOHh4/mHqpY1qxjnZ+r61RWMHsTLFFbX14vUzghUcyjPdBHtI+vTR6/wG5FPEVP
	 Y3iwx2vYXW5gN8/gYkNmUne+X//rc8Pj2y0FG6OoI0Dy15Ij76fqAPUpxTtQjJmqMOeoy
	 q6+3wIi+pdEjxD1nkJSb42+LFwRj/wtNc76yIHnrwqH8da1SpHYFxBiMBD/+pHUh+Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893400;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WZSyKlALcVqYDPXlSYts+mm0ca7TzfFPrpYtnXTJy80=;
	b=YLth09S3nKYVk6bxsFMsHfm5okRngSGlS0Mdu5qUKerWrHjrGvlSv0ZS6GrQAo155JPj
	 Dszb8hR4vuAGW4LEWD+wdosKxLJp/OEezpcvXMu0syJqBoav61qpstamlPX3t0I5bPfLq
	 1U7/uGqJ6legxHOTiLSJQX3oiVAnBTvTefVA3oadL5fERFTx9qDGoX5OjPN2rEzk6hZJ8
	 XEz2n8k2/WkTzaAHeS+9jqUvq7VIkU3tOZl1UEoCHOgt5dzx7BNseJtEh/ZFIPeg0kxth
	 ckfZ3HRAIVUMEljXRrYkmb40+gjXYS5httzo4AtlXyMzTKBuP8/LU/AYSRSEFGny3ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=W2PdgDs0;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CFC27606A31A;
	Thu, 10 Dec 2026 09:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=W2PdgDs0
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 430E1143D;
	Thu, 10 Dec 2026 01:03:15 -0800 (PST)
Received: from [10.57.18.105] (unknown [10.57.18.105])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 872103F86F;
	Thu, 10 Dec 2026 01:03:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796893398; bh=9p3uc2w+qEDIDA+xQkF2WmJiL9EL16TKWSHj0Kd+wlo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=W2PdgDs0DFmXA5XgRY6xZCKmJZ/aj9ykz5Y/4svST3XZSxtS4u/2Wr0uMb62xURx9
	 GBfPojr6R+DMDFdJKnFfJfu/YIPRfWpBLSE1nwlVWjIAsYGUdCXSLogHLii5Tdv+6D
	 72+kvRmSyzuR/r+6/J2cN97UdUpOi9PAWQTK5I1s=
Message-ID: <bd4bc37c-56c4-4d9b-ad43-3ca233bb88b2@arm.com>
Date: Thu, 10 Dec 2026 09:03:49 +0000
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
Subject: Re: [PATCH] thermal: Use dev_err_probe() for direct probe errors
To: Sumeet Pawnikar <sumeet4linux@gmail.com>
Cc: linux-kernel@vger.kernel.org, rafael@kernel.org, mhiramat@kernel.org,
 daniel.lezcano@kernel.org, linux-pm@vger.kernel.org,
 hayashi.kunihiko@socionext.com
References: <20261205173151.725935-1-sumeet4linux@gmail.com>
Content-Language: en-US
From: Lukasz Luba <lukasz.luba@arm.com>
In-Reply-To: <20261205173151.725935-1-sumeet4linux@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Sumeet,

On 12/5/26 17:31, Sumeet Pawnikar wrote:
> Replace the open-coded dev_err() and PTR_ERR() return sequences in
> the thermal MMIO and UniPhier probe paths with dev_err_probe().
> This preserves the original probe error while providing standardized
> symbolic error logging and deferred-probe handling.

Good catch.

> 
> No functional change intended.
> 
> Signed-off-by: Sumeet Pawnikar <sumeet4linux@gmail.com>
> ---
>   drivers/thermal/thermal_mmio.c     | 9 +++------
>   drivers/thermal/uniphier_thermal.c | 8 +++-----
>   2 files changed, 6 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/thermal/thermal_mmio.c b/drivers/thermal/thermal_mmio.c
> index 201b70b6be58..dcecdd27ded8 100644
> --- a/drivers/thermal/thermal_mmio.c
> +++ b/drivers/thermal/thermal_mmio.c
> @@ -69,12 +69,9 @@ static int thermal_mmio_probe(struct platform_device *pdev)
>   						     0,
>   						     sensor,
>   						     &thermal_mmio_ops);
> -	if (IS_ERR(thermal_zone)) {
> -		dev_err(&pdev->dev,
> -			"failed to register sensor (%ld)\n",
> -			PTR_ERR(thermal_zone));
> -		return PTR_ERR(thermal_zone);
> -	}
> +	if (IS_ERR(thermal_zone))
> +		return dev_err_probe(&pdev->dev, PTR_ERR(thermal_zone),
> +				     "failed to register sensor\n");
>   
>   	thermal_mmio_get_temperature(thermal_zone, &temperature);
>   	dev_info(&pdev->dev,
> diff --git a/drivers/thermal/uniphier_thermal.c b/drivers/thermal/uniphier_thermal.c
> index be4474729b59..43b5ba5606de 100644
> --- a/drivers/thermal/uniphier_thermal.c
> +++ b/drivers/thermal/uniphier_thermal.c
> @@ -285,11 +285,9 @@ static int uniphier_tm_probe(struct platform_device *pdev)
>   	parent = of_get_parent(dev->of_node); /* parent should be syscon node */
>   	regmap = syscon_node_to_regmap(parent);
>   	of_node_put(parent);
> -	if (IS_ERR(regmap)) {
> -		dev_err(dev, "failed to get regmap (error %ld)\n",
> -			PTR_ERR(regmap));
> -		return PTR_ERR(regmap);
> -	}
> +	if (IS_ERR(regmap))
> +		return dev_err_probe(dev, PTR_ERR(regmap),
> +				     "failed to get regmap\n");
>   	tdev->regmap = regmap;
>   
>   	ret = uniphier_tm_initialize_sensor(tdev);


Reviewed-by: Lukasz Luba <lukasz.luba@arm.com>

Thanks,
Lukasz

