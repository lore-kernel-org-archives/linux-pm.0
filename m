Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894553;
	b=5PbHEC/aBaXfuYEHq7DwKxdVqjO2vwbDcmmoOuKwNNy4VRDDhu1ui+H/mBOTxTkV9++e
	 lCcwJLA7CL7F7pP/ci1fCZ4beRCxr1+ZTZscZRCx6XS3HVi+l4I5qH1g/p9inbvJWDSC+
	 zBHdJHsxNM9F3whTj0FOmG4bOuWqqHbBJUTd/vRua3pN06kcnLxBczMhaS5ats+tVIKsa
	 ugPRxWVTE4bl3hlCh6etO1XdA/wberLmx4T7nLPyftYG6Y5EebKes0WVa1fq3Nsdy/25r
	 6DjpvAZHiSP79Zw1jcq9hxljd0gddFP+3z1SMHVfqa4gmPzsYFHS3aX3fRrUgoLi3PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894553;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+7dm0uJlPCjYpGGvsnFU8SdPUE5MaewLR5pEtDy+dro=;
	b=HV5W/v9XuU9cZozT4ZqCSd/z4/+4VpYPwJhzf9tO4Z6QOInFmz8cN2mf6+WPEm1Krm/g
	 rYLOpO6pE+85xoCriuzCNh7aSYfSGXjx03iUy7L5e2SVdC13axoEn+5wIxZdN0CD6wBRx
	 eYNFYUf/iFKNJotR1gO53QUp9MePh+1IEkoHQpjDFN/GQ4KbpqorBekOWMxBGz1v9EN/3
	 mlETPdfZ+qvDH5jTVYUlgsmCBimC827pNs16Xb14ob74b2efwmgj7Eim5aVFZIUYUFog7
	 bU8GVK906IziSxOeipI5dOBixMm2ClIGIhPR4bk89Ndta6LmSV293LucnJzsqcOd9uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KyBx39Io;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9BE6F606A323;
	Thu, 10 Dec 2026 09:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE6F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KyBx39Io
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1214816F8;
	Thu, 10 Dec 2026 01:22:29 -0800 (PST)
Received: from [10.57.18.105] (unknown [10.57.18.105])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E5D9D3F86F;
	Thu, 10 Dec 2026 01:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796894551; bh=4L7XFu4h8UWNhpNTsnOGWIIStSEQTIPVSTD6NlFULJ4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=KyBx39IoUHGbyBJ41FxtZb3ifPf73LFuNURujM8GCPl2v3roTvC21pJHnPz96ZWMu
	 quWLtLqf9lNpslKZtNXR1Qy3AC6j0PA3fZYxVNOdN48L+druwD6RWUvaVUMrpR6CL5
	 C4Nj+BKupthomcp9/o5ku3Y56WTHSYxLBe7IcdQM=
Message-ID: <73b992f0-dac4-4d43-a939-d9ffa4b1372b@arm.com>
Date: Thu, 10 Dec 2026 09:23:03 +0000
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
Subject: Re: [PATCH v3] thermal/drivers/rcar_thermal: fail probe when no
 sensors are probed
To: Wang Haoran <haoranwangsec@gmail.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 =?UTF-8?Q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
 Magnus Damm <magnus.damm@gmail.com>, linux-renesas-soc@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <179663162752.24100.13035726939700918674@gmail.com>
Content-Language: en-US
From: Lukasz Luba <lukasz.luba@arm.com>
In-Reply-To: <179663162752.24100.13035726939700918674@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Wang,

On 12/7/26 08:20, Wang Haoran wrote:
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
> 
>   drivers/thermal/renesas/rcar_thermal.c | 8 +++++++-
>   1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/thermal/renesas/rcar_thermal.c b/drivers/thermal/renesas/rcar_thermal.c
> index af6d09a75bb6..d0695325703f 100644
> --- a/drivers/thermal/renesas/rcar_thermal.c
> +++ b/drivers/thermal/renesas/rcar_thermal.c
> @@ -517,7 +517,13 @@ static int rcar_thermal_probe(struct platform_device *pdev)

I would put this list_empty() check before this
write function. There is no point to poke
those registers in such case and should also be avoided
when there are no sensors.

For chip->irq_per_ch, enr_bits is set in the IRQ loop, so
would enter that if condition.
In the goto error_unregister calling rcar_thermal_remove()
we won't clean that register bits, since the list is empty.


>   	if (common->base && enr_bits)
>   		rcar_thermal_common_write(common, ENR, enr_bits);
> 
> -	dev_info(dev, "%d sensor probed\n", i);
> +	if (list_empty(&common->head)) {
> +		dev_err(dev, "no thermal sensor probed\n");
> +		ret = -ENODEV;
> +		goto error_unregister;
> +	}
> +
> +	dev_info(dev, "%zu sensor probed\n", list_count_nodes(&common->head));

The rest is fine in this code. Just call it earlier.

Regards,
Lukasz
