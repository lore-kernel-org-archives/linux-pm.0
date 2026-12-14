Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257831;
	b=OyieWbBUiKGUOCLvECy9XaC7f2X11rGKvI5sYTkldcGNbWfzZ5iaG2EDuh5YIiCcyfAl
	 Lua20gcmrqq+917ZxgWzVST6VcKtC/rECRbMhYpn+kcXH6AN3W08bzFsw0UxTCUP8Gr1h
	 pHvOY0pfdt1PnNzm4SYSwLPZUArg4t2ysMr0hG/eGRhyK8XAYy9AYEbMJPeS1N9LDaJxW
	 C2LFFCXcO1c+nnFJsFF+ffhqrTbVbZN/GlTml33Sz4gSpGd+vRzyxOJkDOB3IUMLh6Jxy
	 SNVkosjxbrp98YMvOJ18e1bdtdQ03sVzmVAR+ikfB7FjG8IaHAYp3I2Nltu59NaS/5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257831;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=R6BGlKTOU6ZpjdLTYOEEf7AvihjuuSsev6ieoU1A2FU=;
	b=VuBFBPNBNY2zTTUjJ9Q73Rw2a1nFqKPkL6xN3L2Woo4sihTjGiir8f8R4fayNMdl+4PN
	 WxUOe9+Vnww2AIBRLTB0Z5ZVXFOzBW2ayAhE9p/k2pqz+tFYLgTuJBkykEahlfTM70y6q
	 A/oeB3lXdqRO4Om3SlnZ9eBpOnB+1tjPs+Oy6ZL42wJ38Q0lanwhEZy7lcndd3JRiVpeK
	 wOjTZfiUPmlmOJVu70H39Vk0GF1hpzz+WtAva0IXMBvKffJFaQfjYCjEb/4gX7weSVqNs
	 Wk0rXcG0DqWTHg2cqR3wldvB4XZqEP7VX2lP3ve/FuM4Jlqn/pIv1hZiFoEek6r2gYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jtW84X1L;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D202606A31D;
	Mon, 14 Dec 2026 14:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D202606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jtW84X1L
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9D55B143D;
	Mon, 14 Dec 2026 06:17:07 -0800 (PST)
Received: from [10.0.130.226] (e127648.arm.com [10.0.130.226])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A32DD3F628;
	Mon, 14 Dec 2026 06:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797257825; bh=pej7Pq+6dLoy+vE53ichH/CRu00OT11YB9AdHV/NwSM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=jtW84X1LTutNXDzSBzbaOun2gomwdtbmo3YelqLtIBSyGdBP7mXwVaj5NFB/dKBKK
	 6G+FzrmthZAkSyYaW33/BKCmKcQumODjMKisyfN/7gYSjpcwI980Sw7AcFG4JUBpB2
	 xo5OFY9Vb5EST9dN1k5UWKvm/AbdwGfeSL0FQhlA=
Message-ID: <c334dede-f70f-476b-b7ec-6fdf6398a2ac@arm.com>
Date: Mon, 14 Dec 2026 14:17:00 +0000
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
Subject: Re: [PATCH] ACPI: CPPC: Tolerate a zero Guaranteed Performance value
To: Pengjie Zhang <zhangpengjie2@huawei.com>, rafael@kernel.org,
 lenb@kernel.org
Cc: linux-acpi@vger.kernel.org, linux-pm@vger.kernel.org,
 linuxarm@huawei.com, zhanjie9@hisilicon.com, prime.zeng@hisilicon.com,
 wanghuiqiang@huawei.com, xuwei5@huawei.com, zhenglifeng1@huawei.com,
 yubowen8@huawei.com, wangzhi12@huawei.com, mojunjun4@huawei.com
References: <20261214130401.2124360-1-zhangpengjie2@huawei.com>
From: Christian Loehle <christian.loehle@arm.com>
Content-Language: en-US
In-Reply-To: <20261214130401.2124360-1-zhangpengjie2@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 13:04, Pengjie Zhang wrote:
> Commit 32299b29a887 ("ACPI: CPPC: Validate _CPC entry and control
> semantics") added a range check for Guaranteed Performance when the
> corresponding register is present.
> 
> However, on some systems, _CPC provides a non-NULL descriptor for
> the Guaranteed Performance register, but the register reads as zero.
> This causes cppc_get_perf_caps() to return -EFAULT and prevents the
> cppc_cpufreq driver from initializing.

It would be nice to know which platforms these are then for future
reference.

> 
> Since cppc_get_perf_caps() already reports zero for Guaranteed
> Performance when the register is absent, treat a zero readback the
> same way and only validate nonzero values.
> 
> Fixes: 32299b29a887 ("ACPI: CPPC: Validate _CPC entry and control semantics")
> Signed-off-by: Pengjie Zhang <zhangpengjie2@huawei.com>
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


FWIW I guess this is fine.
Alternative would be to add a quirk never reading these registers on such
platforms anyway, but I think I prefer tolerating a 0 value.
