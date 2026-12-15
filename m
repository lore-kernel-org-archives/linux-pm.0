Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335415;
	b=fCYXvtRY9lefe2G9PlJ/Awv89QE/Nh+s+uVNMaL66+uIxv+GYaeZcUkVfi4LkYkL3y2T
	 imqAKjwSp2vbFEj4VGbES06kWsySfaMiCi0Kqofe4RKu9YG0f30qR8JMDCLeV0DuHAqkW
	 Ic2Y+BEewgc/BhTAgISH3PpfGybH4F3fwELS0LuZwFIBpvBI6TvQ0Pl0c7LjqDAVDiNmQ
	 Ykoa6v+FfunskVLyTTjQwyVTwygpkviIdoB5pjEmgStGw7RYNfiOSQ8GJvkaOg5T3P/OJ
	 eIEfPX04LXytj8WtlAInGrfsovinBVNg/7RDpztM3vlYnh+Gq0vlMQOpMLAyNh7vkDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335415;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=aaeqjjf7vdPdoHxs/zcPdN+wC8wQq1nAuXCuvSmzj9E=;
	b=4kYEFVEeYuN5F0gFOtgitr5NLI64Iv7Q5iqGbOtus9OBPnImCSk40ZrImA4RExyjgSZL
	 uCnCu5hvwTQh2cKuu6c3bMqIMwXiGSamuFReZnPLYHKRjT5g7ycHn4rCmHkPY8Es916j2
	 kKHnUPN7Qqo/rOyGq+NoTsF864ZkXT0um/lP7qx6cixjK0Zc1KqUbvw/TcTZfM9KEY2O1
	 fnlAkZR2Wit1zY/Q4bk8JLjNmMqRqoIHW1mGLZ35dCuf518bSmdFf1Hve5psHdpdcesTK
	 3pxSOHh2Dtgekk0MMVfCLvPfyiTo5LFS8JaxcVlOgbx2W3whERLpXGxh+x293jSGD1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=czfEpJBH;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9CEFF606A31D;
	Tue, 15 Dec 2026 11:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CEFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=czfEpJBH
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1CF312F;
	Tue, 15 Dec 2026 03:50:11 -0800 (PST)
Received: from [10.57.67.63] (unknown [10.57.67.63])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6A3263F632;
	Tue, 15 Dec 2026 03:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797335413; bh=yimBxpQJUG+c9N9BAe0DguCKdZ/MueUMAMJLWtwVq3A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=czfEpJBH4CS8Y9EnzEcOJnBxUSRfBhbD9C1GkoroL3vgvuC9PslLnLiAsyp1yFzMU
	 HeZQvwmoc5sjoH5GbdWEmbcak6tuoA/o0kpi3kwpLKzk62ZswYc5/QDKayhEkJ0LlV
	 caUOiW8kny69ujNvBoRmDhsKWZO5tetp37o2C07g=
Message-ID: <92d3aa06-706b-4959-9b60-10460fa914cd@arm.com>
Date: Tue, 15 Dec 2026 11:50:09 +0000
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
Subject: Re: [PATCH v2] ACPI: CPPC: Tolerate a zero Guaranteed Performance
 value
To: Pengjie Zhang <zhangpengjie2@huawei.com>, rafael@kernel.org,
 lenb@kernel.org
Cc: linux-acpi@vger.kernel.org, linux-pm@vger.kernel.org,
 linuxarm@huawei.com, zhanjie9@hisilicon.com, prime.zeng@hisilicon.com,
 wanghuiqiang@huawei.com, xuwei5@huawei.com, zhenglifeng1@huawei.com,
 yubowen8@huawei.com, wangzhi12@huawei.com, mojunjun4@huawei.com
References: <20261215113135.1983020-1-zhangpengjie2@huawei.com>
From: Christian Loehle <christian.loehle@arm.com>
Content-Language: en-US
In-Reply-To: <20261215113135.1983020-1-zhangpengjie2@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 11:31, Pengjie Zhang wrote:
> Commit 32299b29a887 ("ACPI: CPPC: Validate _CPC entry and control
> semantics") added a range check for Guaranteed Performance when the
> corresponding register is present.
> 
> On Huawei Kunpeng servers, _CPC provides a non-NULL SystemMemory
> descriptor for the Guaranteed Performance register. Firmware leaves
> the register uninitialized. It reads as zero, which is below
> Lowest Performance. As a result, cppc_get_perf_caps() returns -EFAULT
> and the cppc_cpufreq driver fails to initialize.
> 
> Since cppc_get_perf_caps() already reports zero for Guaranteed
> Performance when the register is absent, treat a zero readback the
> same way and only validate nonzero values.
> 
> Fixes: 32299b29a887 ("ACPI: CPPC: Validate _CPC entry and control semantics")
> Signed-off-by: Pengjie Zhang <zhangpengjie2@huawei.com>

Reviewed-by: Christian Loehle <christian.loehle@arm.com>

> ---
> Changes in v2:
> - Describe the firmware behavior on Huawei Kunpeng servers in the
>   commit message.
> v1: https://lore.kernel.org/r/20261214130401.2124360-1-zhangpengjie2@huawei.com
> ---
>  drivers/acpi/cppc_acpi.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/drivers/acpi/cppc_acpi.c b/drivers/acpi/cppc_acpi.c
> index f6b457c21b25..d2395023bbf9 100644
> --- a/drivers/acpi/cppc_acpi.c
> +++ b/drivers/acpi/cppc_acpi.c
> @@ -2963,8 +2963,7 @@ int cppc_get_perf_caps(int cpunum, struct cppc_perf_caps *perf_caps)
>  	    high > U32_MAX || low > U32_MAX || guaranteed > U32_MAX ||
>  	    nom > U32_MAX || ref > U32_MAX || min_nonlinear > U32_MAX ||
>  	    high < min_nonlinear || min_nonlinear < low ||
> -	    (CPC_SUPPORTED(guaranteed_reg) &&
> -	     (guaranteed < low || guaranteed > high))) {
> +	    (guaranteed && (guaranteed < low || guaranteed > high))) {
>  		ret = -EFAULT;
>  		goto out_err;
>  	}

