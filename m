Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722329;
	b=hIxey+8Z0YY2weX5OokbiqS5wv3V3mXvPmm99qyNNSnA8H4Kgha8krQ0zcnxqDEXBBZV
	 mI/ES+fPNR5+MjveV5xaKNGlgb9JhG7h7zNPjeV4mi1MsYv/Qm3AL5h8Snc07gr8C/crS
	 J6S3+5wIekOE25L/ngFmJH5btrMhkNiKni79H1IowiMUoJFsZQrAjyG/7sDizzLawxWLU
	 skE9dxPMGhRF0L7dm5MBbDg6ceKHD7DCMr1JyH4m4o7D2qo5VV+QnOZ+vMwbhBJ4cmkaF
	 w8UPPNbVp+WDUsFHXDOWUAVgmHrvYeUjQdsv0+puAvPMJFckQL8+4SZQQ5GuMPaaXvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722329;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=4CcPHJSHiyo5NX863Ouq++WMqmOz7T3I4M2XsChAWoM=;
	b=N60rfKdoSzpZu4xls5/pf0KNmY9HcHN24XDsZEgZXtaXsTXOaEgUaVbdNVYfY5YJcVBh
	 Uqge7N15685IlFuPUcOQMz1SmtbV06Vfp0cT75qRSqPFeOyLS4yudrm2yFfHD6DRTAwRF
	 zkPMITxqYonh50EYHTUFK5x3HSEBtChn6quRLi+I9BsAHnUJhlojAz6IjMvRKrj1l2SHP
	 zjqhdLnJ4gTZ3WfxeBrS77VM2b77xV1gzGImw3W+XdcsvsKiadsLv9NWsjP5ULIIjAyXX
	 2CNAJkhJAGMuzmamSjMcGj7oze4xS9OXRCYO9f41VNsKiEpaRLJytZah2IuG6dSbt8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QzvXRCGZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4300E606A31D;
	Tue,  8 Dec 2026 09:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QzvXRCGZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 485021F00A11;
	Tue,  8 Dec 2026 09:32:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796722329;
	bh=4CcPHJSHiyo5NX863Ouq++WMqmOz7T3I4M2XsChAWoM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=QzvXRCGZQ8MkQgIzjGuzBLV4beYnbvU12HRWKS+BTmpOGYd90YaQQ8iLuLvFvy69M
	 qI7PLPLntob/wGQJgsHvVT9xRLtu/SeAKIOmW+E3CTE713TPAjLgKHp6eVEnn0x0bZ
	 fFYpPh1A2ucq5yO3CffCbW61AzRqIa7QsMK8njpgm2H4cXKeHPjTk6KVoarppJRgSZ
	 yrXU+Ee3HgupiawSk4Mv42Uhn0y8hqppP5Jx1fCrHgZfMeaxWdS9HWB4Ein5TX3//v
	 8xh4NbEuYXI/hU0hrI/WGIbKY9HKFhjMiNaGLpthrKVF8D8yWmk4Lha3kIYU7prnwf
	 sdRyDpEYp2r3w==
Message-ID: <54ee08fc-c3c1-45b2-9191-cfe58dcf8b01@kernel.org>
Date: Tue, 8 Dec 2026 10:32:06 +0100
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
Subject: Re: [PATCH 1/2] power: supply: generic-adc-battery: Initialise work
 before psy registration
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
 Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208003717.575670-1-ericyunlinchiang@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261208003717.575670-1-ericyunlinchiang@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 8-Dec-26 01:37, Eric Yun Lin Chiang wrote:
> gab_ext_power_changed() queues bat_work, but the power supply is
> registered before the work is initialised. A supplier change in
> between queues an uninitialised work. On detach it is the other way
> round: devres releases in reverse order, so the work is cancelled while
> the power supply is still registered, and a late supplier change can
> queue the work again to run after adc_bat has been freed.
> 
> Initialise the work before registering the power supply, and keep it
> disabled until adc_bat->psy is set: gab_work() uses it, and a supplier
> change during registration must not run the work with a NULL psy. The
> queue attempt is dropped; probe queues the work itself at the end.
> 
> Fixes: e60fea794e6e ("power: battery: Generic battery driver using IIO")
> Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
> ---
> Found while proposing a devm-helpers change; Hans de Goede pointed out
> that setting up the source before the work is a driver bug and asked
> for the drivers to be fixed [1].

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> 
> I found no in-tree device tree using the "adc-battery" compatible, only
> the binding. It is one of the drivers listed in the RFC that Hans asked
> to have fixed [1].
> 
> Tested: built with allmodconfig W=1 for x86_64 and ARM, no new
> warnings. Not tested on hardware.
> 
> [1] https://lore.kernel.org/r/7c433036-fb74-4428-974d-fe8ae3e7de8e@kernel.org
> 
> This change was prepared with the help of an AI coding assistant
> (Claude); I reviewed it and stand behind it.
> 
>  drivers/power/supply/generic-adc-battery.c | 11 ++++++++---
>  1 file changed, 8 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/power/supply/generic-adc-battery.c b/drivers/power/supply/generic-adc-battery.c
> index bf92e2c05..93403a86e 100644
> --- a/drivers/power/supply/generic-adc-battery.c
> +++ b/drivers/power/supply/generic-adc-battery.c
> @@ -231,13 +231,18 @@ static int gab_probe(struct platform_device *pdev)
>  	psy_desc->properties = properties;
>  	psy_desc->num_properties = index;
>  
> +	ret = devm_delayed_work_autocancel(&pdev->dev, &adc_bat->bat_work, gab_work);
> +	if (ret)
> +		return dev_err_probe(&pdev->dev, ret, "Failed to register delayed work\n");
> +
> +	/* Until adc_bat->psy is set, gab_work() must not run; probe queues it below */
> +	disable_delayed_work(&adc_bat->bat_work);
> +
>  	adc_bat->psy = devm_power_supply_register(&pdev->dev, psy_desc, &psy_cfg);
>  	if (IS_ERR(adc_bat->psy))
>  		return dev_err_probe(&pdev->dev, PTR_ERR(adc_bat->psy), "Failed to register power-supply device\n");
>  
> -	ret = devm_delayed_work_autocancel(&pdev->dev, &adc_bat->bat_work, gab_work);
> -	if (ret)
> -		return dev_err_probe(&pdev->dev, ret, "Failed to register delayed work\n");
> +	enable_delayed_work(&adc_bat->bat_work);
>  
>  	adc_bat->charge_finished = devm_gpiod_get_optional(&pdev->dev, "charged", GPIOD_IN);
>  	if (IS_ERR(adc_bat->charge_finished))
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364

