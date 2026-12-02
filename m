Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210386;
	b=DtNug1TlBUx123d4C57QuV3MtrBS/DaeIzGg2gMpZS67T438yf51u5tydh5iwifynHqy
	 MUnNGFieqSf2OtXYCfyfSTGQsg38RmEat1sxvQAqBZAAyYBU0e+myC61pL+AxPHsUIJLs
	 bSNAXSF83c7ygT16Q/7wYo6X71PIhGznN3HuQ5SZsgLcWvj38TLZc0kwEGeNAI4Lv1lmb
	 MG+KdgbEvWmJeowU/B+yn5MbuFuj5M8J0lW9jt6fnTbnm21+bD/JEmlmBK3LBRJC3ZVCt
	 i9ZuRLW/U6pFQZ1/ae+aGg4zxWLTFAOjR1/I9lXuQFvAmfF4eVeUGul9kALprotbysw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210386;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=HH5SRFMfY96QUzEd/0y3i3btP/DwULxj1VvmEg0Hqrc=;
	b=J4IBenYON9X56U3UezCUZh9O9bwfnUxrRRzyJ2nMHm49P5SGKmzxCP3ONBiQvfyKjfez
	 K0IpFdIFZCz0E5Shm+tqGXK22Jo6vbsOTPBnBUo1YWephDvNmTthDSrIVckgWHH+/R/7g
	 H4Xm6pKRMB44SZZYX6q+ebKOkR1NHucOVY+YMHV/P9v0js6VzQx6u0uFMMdPkfitCLcWg
	 +UahDVXtGbruuGPgRNTQ9DKx3ETEk8YB1k/11ohFLbK2DEAiSMF93lw6THLTcSeIvTp9R
	 DGg0Bv4rHHFsDlS03UXefjSyVbp56DCTCNVwJckKc+0bdvxNYg/ueYckQ3lQpiitk7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kCqlvfA/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45601606A31A;
	Wed,  2 Dec 2026 11:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCqlvfA/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC9251F0089A;
	Wed,  2 Dec 2026 11:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796210385;
	bh=HH5SRFMfY96QUzEd/0y3i3btP/DwULxj1VvmEg0Hqrc=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=kCqlvfA/zWxmWm1ZZYTOVZNr0ecd+mL7OV9qGPWutBU4C0cluFtYx3TVyBW+TLQj2
	 OiuHr40CNzZE4nARaOX9b4aPhJIdJJ4QI/wMZRPgJ/uPIXmCohcabrG3mUbuSHg5Ea
	 GiKTiJ55ZNKupROOnNo5fGJsEHvLi6EV2TnzwQ8IIrj00F5KcYFbeLN18CnLkeFRX+
	 ctYuGPgM78pYUX6GwBOwKCPlw8gB8RoF3k9UkdXOR0MJHzHqMWNuXNjjmPAUVdMRKK
	 Cs048Sv4/pBthDmW08heaK/+eJbiIeO4HOeY78URLm98nZgLGEjnJKMfa400u7l30j
	 VrNm0PYzrXXPw==
Message-ID: <b20bc8cf-3e9a-4de8-95c4-28e2d78a36a0@kernel.org>
Date: Wed, 2 Dec 2026 12:19:37 +0100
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
Subject: Re: [PATCH 3/7] pmdomain: qcom: cpr4: add IPQ8074 APSS support
To: Robert Marko <robimarko@gmail.com>, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
 abelvesa@kernel.org, ilia.lin@kernel.org, rafael@kernel.org,
 viresh.kumar@linaro.org, ulfh@kernel.org, lgirdwood@gmail.com,
 broonie@kernel.org, angelogioacchino.delregno@somainline.org,
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261201213534.343361-1-robimarko@gmail.com>
 <20261201213534.343361-4-robimarko@gmail.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <20261201213534.343361-4-robimarko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 01/12/2026 22:34, Robert Marko wrote:
> Add IPQ8074 APSS fuse corner data, ring oscillator scaling factors,
> and voltage limits to the CPRv4 driver. Select AC or HK CPU OPPs from
> the SoC ID and provide the IPQ8074 array power mux operations needed
> when the supply crosses its voltage threshold.
> 
> Signed-off-by: Robert Marko <robimarko@gmail.com>
> ---
>  drivers/pmdomain/qcom/Kconfig |   5 +-
>  drivers/pmdomain/qcom/cpr4.c  | 120 ++++++++++++++++++++++++++++++++++
>  2 files changed, 123 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pmdomain/qcom/Kconfig b/drivers/pmdomain/qcom/Kconfig
> index 7a38fca694e6..37cb042add1d 100644
> --- a/drivers/pmdomain/qcom/Kconfig
> +++ b/drivers/pmdomain/qcom/Kconfig
> @@ -25,12 +25,13 @@ config QCOM_CPR4
>  	depends on PM
>  	depends on NVMEM
>  	depends on REGULATOR
> +	depends on QCOM_SMEM
>  	select REGMAP
>  	select PM_OPP
>  	select PM_GENERIC_DOMAINS
>  	help
> -	  Say Y here to enable CPRv4 voltage control on supported
> -	  Qualcomm SoCs. The controller uses ring oscillator measurements to

I do not understand this change. You just added these lines.

...

>  static const struct of_device_id cpr4_match_table[] = {
> +	{ .compatible = "qcom,ipq8074-cpr4", .data = &ipq8074_cpr_desc },
>  	{ }

Neither this. So previous patch had empty table? What is the point of an
empty table? How previous commit could be a functional solution?


Best regards,
Krzysztof
