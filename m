Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016973;
	b=1ysm7FBlNDaz1+IMDibUq+K1js7bmmUbP7VnpMxML7JCYfdXTs4KXCAXpZj7RB1gPIRv
	 EUyluPn3jIzSAWF+1Xyvo3XYv7wBqKawWX/8LkMgaOF5fDQCwUJaqVaU4u/zoTHE80C8l
	 pek+PBvuh8eW411tYG5G46pKDoTy5RfMmRAlHBG00stjh/WoeXxh0jyRlVfUzwnAAX9QC
	 BifnKipqfFuUa7xEfCWZKYpKIV72isQ3o87TOqiR1x0tLpOoNsrgSIkoVU3esQpAwKCHY
	 Wn3ExcGwhwQvqmY+rB35kPKZFNPE5wxyW7ht3r1rpV2BEkAnlbT/GkB5vNWiHu7H4pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=dFSXB8OTUPYlYK+LA1uwA4XPJB4xHzm2JUNV8eeI1sg=;
	b=euvhyLSSFEc8Z41+Mz2MrvynwEP6qNHSXFxvokscNYD5gK0Obn4hvo/1YiSODffGkKyU
	 /evqyn65+3zuiSN9XrCULWyTB5XxiM57pHIop9vGNX1wA/DyOyWmtcbuEJJF5mJFf4dMn
	 NS4lMoF3sq7Dxu+Fe9UkQ6rrT9/ctc0f1cSE1UqmZNcesOjCUTEGGrDRO4zfMPJ68S3ch
	 NI7ukD0VQjfSFHmm+2S4zdlL7FdKqsqaTiZCff4JjPIDlF3uWpqMXiLo+UhERFvqSEXon
	 Zu8noPeEadXUQwEVj53S0kbFGrklfKuXX9897V7bFMhtcBJ9FcaATDSsxXaKMZzKDpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXvQ1wRq;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A94606A31A
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 09:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A94606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXvQ1wRq
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso973383f8f.0
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 01:09:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798016972; x=1798621772; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dFSXB8OTUPYlYK+LA1uwA4XPJB4xHzm2JUNV8eeI1sg=;
        b=kXvQ1wRqjpiSKVCXxIzvn8kubBp9+1n5OHBNbNFUVE8985PS5GAF5lQFASFHwxFbb7
         TS/9sgZ9ZG9QqSnQUlwOaNWRd7Vaxo8ht2502X4PwXzAXpudhrIsfZ1WF/6f7AYybZ/3
         5W1NUEeA5jObnmDwEHDFGnkeX33Q3LAXlXVp4S7Flkc9rLAQmvEiod0zPe7n7GamInjd
         ibkzRmIgh9/EuORo8Pdvmy+ID0jUyCtu7D3ntM8U/DuMFOq1i0BFsWU1+90kWlylHpDZ
         X4wCajJI3+vGqsKAwkV9ei1rEbAtR0Y/PvuWDvbOhcSVgNWRqdkLiznuGVC7WbxK913X
         V4Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016972; x=1798621772;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dFSXB8OTUPYlYK+LA1uwA4XPJB4xHzm2JUNV8eeI1sg=;
        b=fARN8P5Obq+luRJ3mvIhEOVkOhV1BWBfDoqFmaCOq9s1vxo0oZcFuhMPvqpyilfn8U
         OkCgMwGQd5Tk7mtMByE889VK3u9pvzCGdCO9iYGYLdD8Cq53COrV0vArMPhSHsuUgBzp
         PlzABEZhzYFYRCD6IuCD8lqHtfN2fqJIYv0u5/haySMxlL/R7E6sR6kKMt4zGYs7hB/J
         YO/OyPUf3vwqh4tf778LGEgrjB4qFlAEclkhrAEHecCdtzRcqu+sHpJc3dz24tMIBxjr
         akMelW1dneHlpkEnYndYGAq6wYi0msc3X1H6LajBlUb5qr2uq7cDQEintiSNHhu7/btY
         5IjA==
X-Forwarded-Encrypted: i=1; AL+hErE2RLaw5S4cu/cA0s+LKSyLkYlL5973DdTiMgVI00ywb4oDdPKlDFxVtQ+4J/HyThQmK1gy3BRKhw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGWgW6Av0c/PF/7i0beQgWrZ45FU2v79wF2SfAVa7n2rT6AXuGP
	ZDd0MgM3xNAlpOsLF+o1212001HhGAwokgMyWSnl7xMjeGK5wD4GSqz2
X-Gm-Gg: AZFdTZdVkaAPdATIdj3GrRAUuOgIM0yob4x8bFzL0sNFIsN50oFyvARg7UJI/QCtJD6
	YPqMD6etTHGlglxD4alzfMI9jg8FtFhQ3O/TXTWr7n7SQBAITUGVAdmap0zeELFJUUYWfT5gQHm
	/uWkqjdlStSX3Ns+zFBFipySkSt8Mj+QWoqLtqG9SshWEIhWcUcm3dvAClP9mmzBiaFpkR760YO
	rQKvhxY8BL3FraoINzdXgeXUTmUEcndopUXDMiAYYBNETqe3HpsXArzMC/9t8GcpuRejwljf4Qc
	MpRb6TE2wpzTdoNjZYyZeTK6evSyUTh0KK8zzU8SWYhKnBZITrHXjLMdRoRIye/m+ZiWchdnPx2
	hip9x4kDHtOyvChZLKuYSrijgx791TqGIfvbylNgdDOfq0gVXNdUA4FtrgAU3AJaAPM5HYHXTJK
	kMzP2knPqxd8dd9hvNznf3R5oh0iLf8ng8jsOp7d1/kNKUsRlv2ueULjzVzgUijm3Zjc1QLyKSP
	m7IRRIXU2UaPciOdJIOipo8FYaTZEF+pF1cwwcsMRxjXzPhSHv6GBqIK0/f/uqhJJy4sGLknaFL
	bxigapZtgtf0Tj5U+igQIP2rKa6wcq68xHzN5jpfi1J84EU=
X-Received: by 2002:a5d:5345:0:b0:4ef:8e1d:4cda with SMTP id ffacd0b85a97d-4f00e1e65efmr6175753f8f.51.1798016971805;
        Wed, 23 Dec 2026 01:09:31 -0800 (PST)
Received: from legfed1 ([2a00:79c0:ad3:c00:22ea:3d6a:5919:85f8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm30146924f8f.40.2026.12.23.01.09.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:09:31 -0800 (PST)
Date: Wed, 23 Dec 2026 10:09:29 +0100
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
Subject: Re: [PATCH 1/5] power: supply: core: report simple-battery
 temperatures in 0.1 deg C
Message-ID: <20261223090929.GE101903@legfed1>
References: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
 <20261208-max1720x-fixes-v1-1-8fd6760bc8dd@ixit.cz>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261208-max1720x-fixes-v1-1-8fd6760bc8dd@ixit.cz>

Am Tue, Dec 08, 2026 at 05:35:46PM +0100 schrieb David Heidelberg via B4 Relay:
> From: David Heidelberg <david@ixit.cz>
> 
> struct power_supply_battery_info stores the temperature limits parsed
> from simple-battery ("alert-celsius", "ambient-celsius" and
> "operating-range-celsius") in degrees Celsius.
> The power supply class ABI, however, defines all POWER_SUPPLY_PROP_TEMP*
> properties in tenths of a degree Celsius.
> 
> The core serves these properties directly from the battery info when a
> driver does not implement them itself (e.g. max1720x for TEMP_MAX or
> TEMP_ALERT_MAX). The values are passed through unconverted, so with:
> 
>   operating-range-celsius = <0 55>;
> 
> userspace reads temp_max = 55, i.e. 5.5 °C, instead of 550.
> 
> Convert from 1 °C to 0.1 °C in power_supply_battery_info_get_prop() for
> all six temperature properties. struct power_supply_battery_info keeps
> using degrees Celsius, so drivers consuming the fields directly are
> unaffected.
> 
> Fixes: 27a2195efa8d ("power: supply: core: auto-exposure of simple-battery data")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  drivers/power/supply/power_supply_core.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
> index 4e8657f06bd03..5f454ec6fbba3 100644
> --- a/drivers/power/supply/power_supply_core.c
> +++ b/drivers/power/supply/power_supply_core.c
> @@ -1103,32 +1103,32 @@ int power_supply_battery_info_get_prop(struct power_supply_battery_info *info,
>  		return 0;
>  	case POWER_SUPPLY_PROP_CONSTANT_CHARGE_CURRENT_MAX:
>  		val->intval = info->constant_charge_current_max_ua;
>  		return 0;
>  	case POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE_MAX:
>  		val->intval = info->constant_charge_voltage_max_uv;
>  		return 0;
>  	case POWER_SUPPLY_PROP_TEMP_AMBIENT_ALERT_MIN:
> -		val->intval = info->temp_ambient_alert_min;
> +		val->intval = info->temp_ambient_alert_min * 10;
>  		return 0;
>  	case POWER_SUPPLY_PROP_TEMP_AMBIENT_ALERT_MAX:
> -		val->intval = info->temp_ambient_alert_max;
> +		val->intval = info->temp_ambient_alert_max * 10;
>  		return 0;
>  	case POWER_SUPPLY_PROP_TEMP_ALERT_MIN:
> -		val->intval = info->temp_alert_min;
> +		val->intval = info->temp_alert_min * 10;
>  		return 0;
>  	case POWER_SUPPLY_PROP_TEMP_ALERT_MAX:
> -		val->intval = info->temp_alert_max;
> +		val->intval = info->temp_alert_max * 10;
>  		return 0;
>  	case POWER_SUPPLY_PROP_TEMP_MIN:
> -		val->intval = info->temp_min;
> +		val->intval = info->temp_min * 10;
>  		return 0;
>  	case POWER_SUPPLY_PROP_TEMP_MAX:
> -		val->intval = info->temp_max;
> +		val->intval = info->temp_max * 10;
>  		return 0;
>  	default:
>  		return -EINVAL;
>  	}
>  }
>  EXPORT_SYMBOL_GPL(power_supply_battery_info_get_prop);
>  
>  /**
> 
> -- 
> 2.55.0
> 
>

Reviewed-by: Dimitri Fedrau <dimitri.fedrau@liebherr.com>
