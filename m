Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016808;
	b=MEHdBRXk9AlWxa6l7tQK87vsDiqHVVP73mTNvVz+dp7LjQUkDTSe4vzYKEu04icXEpGF
	 dZwtuDRoIY3sWivYBHCrXDcE674llmSAq7/jzidTa0QnOUakFJ9yHH5BBm1jFAwGocHJl
	 RqaU48BmmA/Xlqf99lcFruOBJrMGLFizcHsg14O6smKQgMTkzBfvJS2QPZRdrzd7ZelW2
	 i/lr4oZl5UbJlmTBVFzoKfbCN8cjER1/7tz6gubEl8o6LYLB28iQF3aIQWKC9IoOqEzd8
	 3Ftg+ggzvEdrFDtDyVUJ36NY+NM4ujiTIkF0WHS9y8eK5cvF5ybm6xjWAPzHNWWwUpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5GnMgYDU3OJqst3VjMiAQrLxv9udL7AEm0H6cVoTkQE=;
	b=20LGcIjZGx2MNMiI7byj+T87C2tvUEl4Fb5VngsEDYajQCqHNmpOhNAM6fIy0Y44q04c
	 CyW3wL1BKxCEq+eRV3xgyxoMfjU6Zz6B6Z9i2OmUCHLfPxoIlIjbbHhQfUyeM3KtQSsQz
	 VAc2zxigwUyhqHRZj7bsG5vT1NEFrEvOwXiRs+xORCFwE+HqL3HpsXWbMayhmkyLrCn9H
	 0JEUGGtULQZP+vYuNEkjM7RBGXqGNRi5CDZNBtiH2hEBkUST0WhWBtD06/1VJxPpGTwH7
	 BwYIYQEHP6C68m/5+svJ2M7ASsCkVDDtNbMBUNYBWG196CZaHk3X6QzponravejyTBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdDr78+7;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB663606A336
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 09:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB663606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdDr78+7
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso13382185e9.1
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 01:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798016806; x=1798621606; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5GnMgYDU3OJqst3VjMiAQrLxv9udL7AEm0H6cVoTkQE=;
        b=FdDr78+71e4n+PMGbmGk8L0r9lKTQkvFzGVtvNXhPkJLtHmSkRggALRd+MsS9ifIA4
         2tjxhOHbMsmkRPyMGIoNyB95m20/hyXPLP8YhN6vP/AntZb5sl8N3w4Y7oTAC0j04lEP
         +tAc0S3kjNoAmos80hJz3Mu48jnpo3Vor1tEPc4nALMAJn4V3gCt6pqFJmwJBXdeK5oL
         KXOqnUfP9DtYL5SeQVKQO9aywjHeGYnvIA2Chk72o3FYng7G2J3QL4O2YmP5Thnsww7w
         dnnub53nunuA6Wen2hzfnvqSheL/MdU5WLkRUtyiljlzmo/Z4S4GzXR95UE43dzO4tNN
         fH6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016806; x=1798621606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5GnMgYDU3OJqst3VjMiAQrLxv9udL7AEm0H6cVoTkQE=;
        b=m5hekictibf1jSRLE5H6fnmv6GxIwOutvst3qCYedF+BxPdSrxNinLrfZsMv2ZjKdf
         tdeO311FwAmlEDostWU1MzUC93+fw0DdctXfYXPiQbkwnK3oQwU/Oxv5inYOawxJqA+U
         w+gAlL5rh0lFORN2gKW+lz8G6kvoJ/YUpiggbFIZ0TUKRot1Kz8oJAHhL1JX+lyCWFfk
         5a8TWamlAt+3yy7TopSVZw1KPZTmDJNmQX0Zb9BdKIPbVVqDqLIZWgIs1pvlv4CCGh/M
         DiBEK93eqGX3ELlF03O1+JRkqARMczkUPC9Oj94QUKm4IrMKoVHx5Ws9zwk1SC89+E7W
         LqIg==
X-Forwarded-Encrypted: i=1; AL+hErH59isTQ1Hq/mdlEk91YO3sOiOqnnOkA8pcoWG5fLczHgnLNx+mXNpShob6XsD3noLqD2bbTsY5og==@vger.kernel.org
X-Gm-Message-State: AB4q+uHR2pfhoOtCc3B3ZvTPV3vbhewlF/EpOA0Xo9Uz9ZOxRbJRDi9j
	l3fQAKepuxEtO0baC8tLcT6wHtBsx8tB0maIPzVFSWcBgjhXuCfRqIEf
X-Gm-Gg: AZFdTZe5UzVkETG5t0kdvMrVsjeU4phzieBRWahrO6fABO3DNBwnCAVjNbOP/MWgXCx
	ZvM4Xw889UUSqGd9rou0fBjjnEoAhvzvKoc4E2zaYtELD7FwrGd43dkvvuJNyZHKhUjQjk8xHwM
	syM3D8dVSSd4aX6V0jKQW5hUCXOrAjYbAqFPJMlzzD/5/QAYPNBTjZlN72LPD53LLQyTEzZvBTd
	2JBi2Di/4mp288QJWmXdyrzNsTZqzF5ZYYI2hvOH7WCksESU3+8pST4ZbUI1wMklHvmDCs/uTlq
	i7fyVN0wyCHKAlMwxB/v4nS/3KcnbuYZPen9UjKegpTEVm3erwG9eIbmAM8Anm/2FbRL9w2qKp7
	jDyLpihhuWYAxPKYzYZ3fm01mWjxa+b7pPv3ZHiAyilRV6I41wZ5197yo1Re8/DSCle2qWQkLqE
	i47NMXeq2oYmmAWDUleMeQi08Zc4yUiSOX+dC+xpKr1duXROQl/FQvIN9w+314pnfbEDt2DPD6T
	JQuJtz+RtInmlCzCw8R4IdfE0STfuF+ILbmKo3vZNkG8c+PiWyZT1xA9GOelIb54/YZSIZaIc/5
	7Wf7yog9Do0W9LfHMLoTa+JdaRXs+vhCfOq9TahiKCt0in8viraTdDFB7DKOM9/B3wP8mA==
X-Received: by 2002:a05:600c:c107:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdcf85bd45mr74547945e9.1.1798016806017;
        Wed, 23 Dec 2026 01:06:46 -0800 (PST)
Received: from legfed1 ([2a00:79c0:ad3:c00:22ea:3d6a:5919:85f8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm345836635e9.14.2026.12.23.01.06.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:06:45 -0800 (PST)
Date: Wed, 23 Dec 2026 10:06:43 +0100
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
Subject: Re: [PATCH 2/5] power: supply: max1720x: fix clearing health alert
 flags
Message-ID: <20261223090643.GA101903@legfed1>
References: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
 <20261208-max1720x-fixes-v1-2-8fd6760bc8dd@ixit.cz>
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
In-Reply-To: <20261208-max1720x-fixes-v1-2-8fd6760bc8dd@ixit.cz>

Am Tue, Dec 08, 2026 at 05:35:47PM +0100 schrieb David Heidelberg via B4 Relay:
> From: David Heidelberg <david@ixit.cz>
> 
> Alert flags in the MAX1720x Status register (0x00) are cleared by
> writing 0. max172xx_battery_health() mistakenly called regmap_set_bits(),
> which writes 1s to VMN, VMX, TMN and TMX whenever any non-IMX status bit
> (such as POR or dSOCi) is set, permanently latching VMN and causing
> POWER_SUPPLY_PROP_HEALTH to report Dead.
> 
> Use regmap_clear_bits() instead, and only write to the status register
> when at least one of those non-self-clearing health alert bits is
> actually set.
> 
> Fixes: 4ad5c726706f ("power: supply: max1720x: add health property")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  drivers/power/supply/max1720x_battery.c | 13 ++++++-------
>  1 file changed, 6 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/power/supply/max1720x_battery.c b/drivers/power/supply/max1720x_battery.c
> index 4686b871be680..7ce6aac5e4d55 100644
> --- a/drivers/power/supply/max1720x_battery.c
> +++ b/drivers/power/supply/max1720x_battery.c
> @@ -319,17 +319,17 @@ static int max172xx_current_to_voltage(unsigned int reg)
>  	int val = (int16_t)reg;
>  
>  	return val * 156252;
>  }
>  
>  static int max172xx_battery_health(struct max1720x_device_info *info,
>  				   unsigned int *health)
>  {
> -	unsigned int status;
> +	unsigned int status, clear_mask;
>  	int ret;
>  
>  	ret = regmap_read(info->regmap, MAX172XX_STATUS, &status);
>  	if (ret < 0)
>  		return ret;
>  
>  	if (status & MAX172XX_STATUS_VMN)
>  		*health = POWER_SUPPLY_HEALTH_DEAD;
> @@ -340,22 +340,21 @@ static int max172xx_battery_health(struct max1720x_device_info *info,
>  	else if (status & MAX172XX_STATUS_TMX)
>  		*health = POWER_SUPPLY_HEALTH_OVERHEAT;
>  	else if (status & MAX172XX_STATUS_IMX)
>  		*health = POWER_SUPPLY_HEALTH_OVERCURRENT;
>  	else
>  		*health = POWER_SUPPLY_HEALTH_GOOD;
>  
>  	/* Clear events which are not self-clearing to detect next events */
> -	if (status > 0 && status != MAX172XX_STATUS_IMX) {
> -		ret = regmap_set_bits(info->regmap, MAX172XX_STATUS,
> -				      MAX172XX_STATUS_VMN |
> -				      MAX172XX_STATUS_VMX |
> -				      MAX172XX_STATUS_TMN |
> -				      MAX172XX_STATUS_TMX);
> +	clear_mask = status & (MAX172XX_STATUS_VMN | MAX172XX_STATUS_VMX |
> +			       MAX172XX_STATUS_TMN | MAX172XX_STATUS_TMX);
> +	if (clear_mask) {
> +		ret = regmap_clear_bits(info->regmap, MAX172XX_STATUS,
> +					clear_mask);
>  		if (ret < 0)
>  			return ret;
>  	}
>  
>  	return 0;
>  }
>  
>  static int max1720x_battery_get_property(struct power_supply *psy,
> 
> -- 
> 2.55.0
> 
>

Tested-by: Dimitri Fedrau <dimitri.fedrau@liebherr.com>

Best regards,
Dimitri Fedrau
