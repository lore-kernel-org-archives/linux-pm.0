Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016858;
	b=QraHkjuBDDYyoNWtRe2H1bjWffFaAakZ7IOdHS0kUQGsBVD94nK/501Vh1TYXNvcVe5Z
	 V1eBzczH9+Uw18m16XW2tPRphP6SqXc22REX6xoqN+ypJaRUQgREPgkl3tb+VywE/oodJ
	 ABpDzKfX43x/WJnzi8/tzvMxmM9nNf4Yupkd02K27uo8rW/P3mbO0jEj4v00pfAIyWBRN
	 DVRqnZZSx9Z1guePcTk2d698r8BXvQODAes2db32RE9ibyMDgcp/IzxZLxRnc2Q9C+2HR
	 NdKS+27CylWpUYavGM6ad+QLEdlvv1AwIRN+hku5H38z9D2mYSxN7+auqSrsy06Xgnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=23qn51zhUKQmw41HIALN7E045cahlJVxaTSH72lFZvE=;
	b=RIsLPkNE9EKEk17MBz62UPNTnHMxSG00BJ7oCUjOJ7q7684CIPYHiHgwOOAvv5tqKXfE
	 KUzXMDPFI1Pp+eyWym0Ld3w2SVJQ2fL/IYBzMLZYwor0mHCXfx//dyDgCzOXtjQweXKp0
	 SsC6cT/NzoZWEO1qPfyOm3Q3WYtNs3EPkOdRbkCxYXNx8v5NwmyTyRrjzH0r+lKdeXg7G
	 IgouaW3aRLqCTRi6HPYkgt5QqKY+A9/RcBFsUHvDfM2TJzlSK5G0tY+jsNZ/MXi+I8r8v
	 vT/gEK0W2M/EH3b8VH5C5PoLFZXOnO9nfcxzgjA6WqRbnNDZ1DBwpO8XJNRX31SAjCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gN57hWKF;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77362606A336
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 09:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77362606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gN57hWKF
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so12697205e9.1
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 01:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798016856; x=1798621656; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=23qn51zhUKQmw41HIALN7E045cahlJVxaTSH72lFZvE=;
        b=gN57hWKF3E70RzLdqfAYMAPqIvBDsAl3vmYAq88+oGJi8djZaig2Lr0SMjuIcg1G9N
         EvYxn6UUP9f/mQ5DCqYnsqZb68wdYjEl/QVbfvR3xOWDCm94ZDBwtjess33miVxkLZth
         HJ+8IwE8FIxGez75lWfpUi38/N1DkW0qTdV6CQq0D7sSMMzugo2qRhWEnXhIHQqcyQ/O
         bbINLSHVkQ/hErfVJEmjXCDqiJ7L+UVD4YHqhKvqNQ1aKDYZ6SLeZJm0VvXXXJ6AMPfN
         KSHpe/ccJ+janxC8cUClQoZh0pKo9bDieWXKn6ezAjEpEYNaxOha/IPVW4KhRgC/OmTe
         IWSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016856; x=1798621656;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=23qn51zhUKQmw41HIALN7E045cahlJVxaTSH72lFZvE=;
        b=2MVtShePx3EvsHuZnNdBEk/qhXGSPBH+pTJfmohMxxUeGIH8GIjomKwaCPQ0/NJ9EQ
         wn1yASRKB445pQ/qbC+o4/8/Z9K7PdvZZk/aB1kaXPrTqiML9aQk9h7+LflucBC+Qp5L
         942LKdoenBrFNw0FFxYjtnmQYM/W91PaPIZgflyiKDRLz1zKFXM0GP18Murgfd+IHmSm
         XOS80WvzNY7eadoVX4LXr7tc8m50MNeYNpe45OcWnkvw4ZvsBiUvNsOSSgFhldLN1PlP
         Poq5canCk7Pp1IYhxl3/ktN7tva8T3U1kt09IYTKEmZM+Zlf2HOW9/Am9nf7rsSyVsFa
         nMSg==
X-Forwarded-Encrypted: i=1; AL+hErFXyaQYYfbNY60tRyAi7P5UOJRxjBsMMnq/qeby8DHFyDLGGhHC2qKhKmmE2beeMrSCz0BDb3428Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGlVV87QbI24E6KqdHB3Qtk6pYNKQRqYHMzL4ArGEVXl2b3jiOm
	SwSm6in1W8gXiRhzQ0XFMpQSNP5vWgQPyBrwF7Mp2DoTROjR9V4X7vEB
X-Gm-Gg: AZFdTZepDB8FWIsjWATEniv2GgYAj7ylk/9GTSzaKCk8PKYSF5mCWN9JxAinqEBDnIN
	WS8zeD4GEjnC2PHPcdBMD9qcaTQXBfOk0cj1S/m6Rf2tkwU+fSVCo+8ichgGH/L82CWT4kvblo6
	F1jQdiAywHRNai/8U19tSuX4aDGwUewphoRjrwU8D7fcBKacIKnufXOfwarg0QVgN0ALWZzTKs6
	0k0We0QelDoPM/2tPZvfp1+Iknm/IR0jyAvUnTpG1Dn8QjJIIF6uMCcUlV5gwSsaTliBGJdOF9c
	zK6kYUuK/xGNXJ/uatH22ctOIRCBrwSt+bfmV8JBTSVv0oH4ACnjFYxOcslObXiZ6EhMaUd7c78
	UafPGQtIuf1MyiLIwz93egOH2QSmhePFDrLEwZz+C7kX2M2wep18kpJwKXdbjWelL4CUF4fHKqw
	8xu+Ot8TkgxSMeIeAQd6QYy4m9DQrFoIqWJ9mv7GqFyla1bMqNY2UuHQLmTtovJrFIiht1tLiyr
	eet53j8zYEQfkyxo78JtF1ihXPrfe2ymOyswfrFdoyj7hRrB14qljp+SkFp/zcSvJBA2mmM8yHP
	mDBmQpkyPlGFFqRruQAXzWbvLmuJJq/zq1PxCFQGs4a+2qU=
X-Received: by 2002:a05:600c:8b17:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bdcf8e8992mr91644365e9.35.1798016855773;
        Wed, 23 Dec 2026 01:07:35 -0800 (PST)
Received: from legfed1 ([2a00:79c0:ad3:c00:22ea:3d6a:5919:85f8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm324085935e9.15.2026.12.23.01.07.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:07:35 -0800 (PST)
Date: Wed, 23 Dec 2026 10:07:33 +0100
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
Subject: Re: [PATCH 3/5] power: supply: max1720x: return -ENODATA when TTE or
 TTF is unavailable
Message-ID: <20261223090733.GB101903@legfed1>
References: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
 <20261208-max1720x-fixes-v1-3-8fd6760bc8dd@ixit.cz>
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
In-Reply-To: <20261208-max1720x-fixes-v1-3-8fd6760bc8dd@ixit.cz>

Am Tue, Dec 08, 2026 at 05:35:48PM +0100 schrieb David Heidelberg via B4 Relay:
> From: David Heidelberg <david@ixit.cz>
> 
> The MAX1720x TTE (0x11) and TTF (0x20) registers report 0xFFFF when the
> estimate is not applicable (e.g., TTF while discharging or TTE while
> charging). Currently the driver converts 0xFFFF to 368634 seconds
> (~102.4 hours).
> 
> Return -ENODATA when either register reads U16_MAX, matching other
> ModelGauge m5 drivers such as max17042_battery.
> 
> Fixes: 479b6d04964b ("power: supply: add support for MAX1720x standalone fuel gauge")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  drivers/power/supply/max1720x_battery.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/drivers/power/supply/max1720x_battery.c b/drivers/power/supply/max1720x_battery.c
> index 7ce6aac5e4d55..8109c73c0433a 100644
> --- a/drivers/power/supply/max1720x_battery.c
> +++ b/drivers/power/supply/max1720x_battery.c
> @@ -4,16 +4,17 @@
>   *
>   * based on max1721x_battery.c
>   *
>   * Copyright (C) 2024 Liebherr-Electronics and Drives GmbH
>   */
>  
>  #include <linux/bitfield.h>
>  #include <linux/i2c.h>
> +#include <linux/limits.h>
>  #include <linux/module.h>
>  #include <linux/nvmem-provider.h>
>  #include <linux/power_supply.h>
>  #include <linux/regmap.h>
>  
>  #include <linux/unaligned.h>
>  
>  /* SBS compliant registers */
> @@ -397,20 +398,28 @@ static int max1720x_battery_get_property(struct power_supply *psy,
>  		val->intval = max172xx_capacity_to_ps(reg_val, info);
>  		break;
>  	case POWER_SUPPLY_PROP_CHARGE_AVG:
>  		ret = regmap_read(info->regmap, MAX172XX_REPCAP, &reg_val);
>  		val->intval = max172xx_capacity_to_ps(reg_val, info);
>  		break;
>  	case POWER_SUPPLY_PROP_TIME_TO_EMPTY_AVG:
>  		ret = regmap_read(info->regmap, MAX172XX_TTE, &reg_val);
> +		if (ret < 0)
> +			return ret;
> +		if (reg_val == U16_MAX)
> +			return -ENODATA;
>  		val->intval = max172xx_time_to_ps(reg_val);
>  		break;
>  	case POWER_SUPPLY_PROP_TIME_TO_FULL_AVG:
>  		ret = regmap_read(info->regmap, MAX172XX_TTF, &reg_val);
> +		if (ret < 0)
> +			return ret;
> +		if (reg_val == U16_MAX)
> +			return -ENODATA;
>  		val->intval = max172xx_time_to_ps(reg_val);
>  		break;
>  	case POWER_SUPPLY_PROP_TEMP:
>  		ret = regmap_read(info->regmap, MAX172XX_TEMP, &reg_val);
>  		val->intval = max172xx_temperature_to_ps(reg_val);
>  		break;
>  	case POWER_SUPPLY_PROP_CURRENT_NOW:
>  		ret = regmap_read(info->regmap, MAX172XX_CURRENT, &reg_val);
> 
> -- 
> 2.55.0
> 
>

Tested-by: Dimitri Fedrau <dimitri.fedrau@liebherr.com>

Best regards,
Dimitri Fedrau
