Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241169;
	b=00934PsME6I/2Hu51xQIHlvZaGYaQhilcXuWns4fnt/+NIXax8yBS3Emt6+3z9oc4CAo
	 6y4vDUBEo9aNdEIbJACosywjA/myBJrMwssRbpJeVnZ4MIs3AAyaRckMHkU8y3secNVg5
	 63oSAsv7tpcLSqRFqFU0ZFVCnuID3WBI68T6WPJZqHIb70xTwMhdKhjYlOht/Y26P4aNA
	 0f5QeqT+jiwfEA0FNWnoKeqfpiBLlqBEjhcG0RpkfGEjogOufO34QdV2swKniTiHFQASG
	 KDl+e/MjYapOM99bVwIqTvzeXBIuEvGwWxrE/W4su4slYwe/vhta9eJPuRHxzQay9Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241169;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=i+gFVz7xGz71GljQJPkx4n7u7slXxIOUskCpvDJLZXU=;
	b=RYmX+pmpFCwUFfnXaI/Qd6Nw109Fbkw+7ZWaLeENmKM+XZ+heOpvxV4BaqOCU1nNdi16
	 7vFLY5Zagto47q1AIJceHrXhJ1Ig2JnB25jaoe5qrkxbeDjjBIN300cYRF/B54FVLMy5O
	 VjW+qniYBJOH4PfQlqiQYes1yFP19KLW2dqJzs2u3UfSUw1pmOARaxMUIn0X4+Y13BXZ0
	 IrDP5vZX5tVKg3F9oYC8I78LHyJ9p0GVLweIvTje5JRRZZ8htcoQz4ZYMWET3teOePBsI
	 1obMHAtf1fypaRnWum+kHydm41mJl6hThHbFdps6k0kvFVM7fa9LCWozVBmq2zGYUmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VBRzMeR7;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9AB76606A31D;
	Mon, 14 Dec 2026 09:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AB76606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VBRzMeR7
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 15D1D143D;
	Mon, 14 Dec 2026 01:39:25 -0800 (PST)
Received: from [10.57.20.196] (unknown [10.57.20.196])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 27B093F632;
	Mon, 14 Dec 2026 01:39:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797241167; bh=NSqXAFXRspvXvCjO1N48pFv2NYfJY5/zPiPAEKE7/PQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=VBRzMeR71muOiv2oLDtBsoK+B/s4lmSWf7AmNgcnLW/QMWuB+PhkrfO7vR2Uti1V7
	 uWQScQxptqUpxfYIeqpa11SVnmuenKzwvXST8sjkD6uciX6U3WXlOCsGz0wVKXo/n0
	 UH6QYo/FMNAtO1WP7tkFSxNz2SXHBrc0e/A8p884=
Message-ID: <ac9c0bdc-7dcc-4b9b-aeb5-a973f657ad85@arm.com>
Date: Mon, 14 Dec 2026 09:39:24 +0000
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
Subject: Re: [PATCH v4] thermal/drivers/rcar_thermal: fail probe when no
 sensors are probed
To: Haoran Wang <haoranwangsec@gmail.com>
Cc: Zhang Rui <rui.zhang@intel.com>, "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 =?UTF-8?Q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
 linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <179715226392.23336.3706446720418829392@gmail.com>
Content-Language: en-US
From: Lukasz Luba <lukasz.luba@arm.com>
In-Reply-To: <179715226392.23336.3706446720418829392@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/13/26 08:57, Haoran Wang wrote:
> From: Wang Haoran <haoranwangsec@gmail.com>
> Date: Sun, 13 Dec 2026 16:50:31 +0800
> Subject: [PATCH v4] thermal/drivers/rcar_thermal: fail probe when no sensors are probed
> 
> rcar_thermal_probe() returns success even when no sensor was probed,
> leaving common->head empty. suspend and resume then call
> list_first_entry() on the empty list, which returns a wild pointer into
> struct rcar_thermal_common rather than NULL and crashes on every
> suspend/resume cycle for a malformed DT node with no MEM resource.
> 
> Fail probe with -ENODEV when common->head is empty, and count the
> sensors with list_count_nodes() instead of the loop variable.
> 
> This was found by static analysis and is compile-tested only.
> 
> Fixes: 1969d9dc2079e ("thermal: rcar_thermal: add r8a77995 support")
> Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
> ---
> v1: https://lore.kernel.org/r/20261026115018.3227372-1-lixicaicai@gmail.com
> v2: completely rework the fix per Niklas Söderlund's review: fail probe
> with -ENODEV when no sensors are probed instead of guarding
> suspend/resume.
> v3: check common->head with list_empty() and count the sensors with
> list_count_nodes() instead of the loop variable.
> v4: move the list_empty() check before the ENR register write, so the
> registers are not poked when there are no sensors (Lukasz Luba).
> 
>   drivers/thermal/renesas/rcar_thermal.c | 8 +++++++-
>   1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/thermal/renesas/rcar_thermal.c b/drivers/thermal/renesas/rcar_thermal.c
> index af6d09a75bb6..23d3d96c87eb 100644
> --- a/drivers/thermal/renesas/rcar_thermal.c
> +++ b/drivers/thermal/renesas/rcar_thermal.c
> @@ -514,10 +514,16 @@ static int rcar_thermal_probe(struct platform_device *pdev)
>   			enr_bits |= 3 << (i * 8);
>   	}
>   
> +	if (list_empty(&common->head)) {
> +		dev_err(dev, "no thermal sensor probed\n");
> +		ret = -ENODEV;
> +		goto error_unregister;
> +	}
> +
>   	if (common->base && enr_bits)
>   		rcar_thermal_common_write(common, ENR, enr_bits);
>   
> -	dev_info(dev, "%d sensor probed\n", i);
> +	dev_info(dev, "%zu sensor probed\n", list_count_nodes(&common->head));
>   
>   	return 0;
>   


Thanks, that addresses my comments in v3, LGTM.

Reviewed-by: Lukasz Luba <lukasz.luba@arm.com>


