Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372175;
	b=SzRX7zwacvc3cVu4sWGj8YGPAgYcnWBP0MkNUyAd+iZEUZMVUV8Xe9t7YIDgBKRXEs+K
	 8Zw6NRBrxxIfTKguZ/ymdqHkA8jhJvkeplCZ5m7t8VTWte7BY/um3V15ftByG50+mSajl
	 tkmWbfambwtDk0ZkAz+NH1gI7xnAQqYhu/F6Qox96ArTfFqVrhRAmydAt8k+lnzNo5uQ2
	 xQSYcQ+k2P/Mt4VyoFE+r3wkE+vwv9c9XA3pn+tEbbkKQPJ2J49E/ZxTdF9Ijl/VjLiYz
	 O4CjOVIlDowAbn5WN/+l2nHaWzpgMaX/yd9cf9szvgOSxNLDI8438cRl9W8DoyMmoHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lQVS/FqBXkjq5FNvs6mKebK/5Bai03u/TXRC8m96Vw0=;
	b=DE7mE/zxfeo+ETcIgO71oz3oWL4XramC0HbDnNqtrXLqGTD8/kd8VZmTDdRsN4FduGMX
	 m4xcyLNDNt07TM97aUrN+CAhRC+pPAqxJ5lOCMmkmVXaaYGguagJfacA5GgrZAZChcbxY
	 yuhbC38qOTLBH9alo7vx/tw0SC1ofct7ezUGjUJEWF90xqX3UaF6vFlkhFcWuLKmNeKd0
	 fp34+jrwqpX+La1dGMxjx/zgoWJvO6q55H21pZsAaxZQC44JfCh/gsQ6F4A0UxsYSNUnw
	 khcWk0qQp3NDmuEqo034WVFQXWtYz4Xv7Z6ZzOED5fpUpR/Cdjens05oINlbQsfXhqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LU4u9T86;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F32A606A322
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 08:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F32A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LU4u9T86
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso172814f8f.1
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 00:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796372174; x=1796976974; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQVS/FqBXkjq5FNvs6mKebK/5Bai03u/TXRC8m96Vw0=;
        b=LU4u9T86idrnIF3oo5ZbERsC+hRamPPdOTSjZPNUre2dVMHoEJyGwqaZ/htqSOjMZX
         Oje+Ncpar1Lz4HTs/qJyDMfmJeYjyZ1yVLwuahLZRxfL9S1RKTxOn+uJsEyOBsaxMN9w
         UW1vMK8Z1XEhiB1asfpqQWrqzY/BUNWTxceHLm7DhojNpFOHYATnCqJhnFcUGOtyy49k
         /bgsl+tzOwZvWjuJga9pLHvbbgWoRs/s0uAxNyzxBIE+NGCApdQ5h5WZAx+PyFCYPUE2
         4CZv/o7zZMrlaWmqPHLmt81Iokb3INIkN4bAMODhqHGkbvPb0ruPiwHHwKGhJ/Ncd0BM
         lGfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372174; x=1796976974;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lQVS/FqBXkjq5FNvs6mKebK/5Bai03u/TXRC8m96Vw0=;
        b=ftvdSYnBvuOShM3odmF+zohG/Tpvz2L1E+MIIl7WNwdgcAVGDBwQQwmoCL3UVEvUpf
         iEcLWhfU4OuJ9pRLFePKeJNiKMIZWUYNE8K+zANtPYY2X2CIGNDtU+pYR7/6HEEMv8y4
         NlFkPmgG9H4bomod/EXbcA63KmFkcPITX7YUcPxiElImCmZVFYknz4U+iMA4yd+N4hih
         dsHORYOm8wr4TtubXXsPCT6xFUfeUp4lkNC03Zq2NRDeAEPX/I230E4M4KpqifWhpWFs
         +62il/ebFYlCSSPIc7bVenAzve3FhD3hYd4YHozzYRjI2hFDHD39+kG+m/Tzu6AmTaq2
         G6tw==
X-Gm-Message-State: APuU4Z+5+2a35C8JmSZ9KWs+4gZljPHBpzPfcewdoT7CYN2BsicM+q7h
	wQar1fngTJbDiJF5P0BMTWBKlRSS3gnMStLRF8qp6mX8kCD/YLzwgnFhvTU23Ngi37w=
X-Gm-Gg: AZFdTZcjpWTpLhWYYmYQFfolbnIPYfMUeQQmRDbRaAR0uKXu0g8T0ALshnMwYRTkKs2
	m1/4xb/ue7VSNydf1+ujb0OxisrYzYkv2US4+yTMM0Y6WGLXtIIdAy9SjQhkAvko/D1gkfmwpii
	hz2vyVQ9SqDl0+eNes24WH3neUUKccvM1N6Fe+5USeIuYGrovRjysrtmNjSTCk17uX+qAUyMepw
	u6xtodKuNeZww2bF7TzvCu1rGc4bmams0SsBzyBQjefOeTgb5k8A4YBL+3qYDt7jMm7U3pmBumM
	1GVAUiDdRiT5apULEXOq28v6J5N3ERdTngYX2KrKGm9yVQbDPvnt7j5PJgMHa5ejqcXGzNbnpD9
	rXj3uJq6TrCpKYMspfKUIb5TWd5KSSsSeQeE4g6+YCpZ5eIES8m44qWIw8YOemDoQMawfdflmiS
	y9jtdl90UvrlJVXkePL1C1R9kwtci7ESRzDDQHsokkgtSVET/arNS5TwjocXr09G3fK5XpQaJuQ
	3sPVMkMstIDCAwNcGH8+CAQRx2CsWNRZh1C4hN8nL/s7/rYuf3V8QU4EbXf3dUsD2jaHGPwRzDf
	8iyO/2ZBP8ZYm9WGpMYi98c5LHVlgsBxNTcz06uZjxWW2umTl3trh2u8VwYXWw/xDziQnO4KkJc
	qEnxvkxQ=
X-Received: by 2002:a05:6000:18a4:b0:48f:bcbf:26fc with SMTP id ffacd0b85a97d-4d1ecced498mr2391837f8f.53.1796372173636;
        Fri, 04 Dec 2026 00:16:13 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:493e:6a41:27d9:9f19? ([2a01:e0a:106d:1080:493e:6a41:27d9:9f19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2e8886eb1sm692694f8f.1.2026.12.04.00.16.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:16:13 -0800 (PST)
Message-ID: <4c2d9ea3-e083-4492-8136-c1128424e6b9@linaro.org>
Date: Fri, 4 Dec 2026 09:16:12 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH] pmdomain: amlogic: meson-ee-pwrc: Power up all SM1 NNA
 memory
To: Daniel Drake <ddrake@baylibre.com>, Ulf Hansson <ulfh@kernel.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org
References: <20261203-vim3l-npu-pmdomain-v1-1-a84e7b2c567e@baylibre.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261203-vim3l-npu-pmdomain-v1-1-a84e7b2c567e@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 22:46, Daniel Drake wrote:
> With only the lower 8 bits of the HHI_NANOQ_MEM_PD registers being used
> to control NPU SRAM power, most of the SRAM was left powered down, and
> jobs on the NPU would never complete.
> 
> Assign all 32 bits here, matching the khadas-vims-5.15.y vendor kernel,
> and also matching G12A since commit b131329b9bfb ("pmdomain: amlogic:
> Fix mask for the second NNA mem PD domain"). NPU jobs on the Khadas
> VIM3L can now run to completion.
> 
> Link: https://github.com/khadas/linux/commit/26880f8932f5a03fce5481ddda29b2ec7ef45c1d
> Signed-off-by: Daniel Drake <ddrake@baylibre.com>
> ---
>   drivers/pmdomain/amlogic/meson-ee-pwrc.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pmdomain/amlogic/meson-ee-pwrc.c b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
> index 338f70d77bf0..7560603cab4c 100644
> --- a/drivers/pmdomain/amlogic/meson-ee-pwrc.c
> +++ b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
> @@ -199,8 +199,8 @@ static const struct meson_ee_pwrc_mem_domain sm1_pwrc_mem_vpu[] = {
>   };
>   
>   static const struct meson_ee_pwrc_mem_domain sm1_pwrc_mem_nna[] = {
> -	{ HHI_NANOQ_MEM_PD_REG0, 0xff },
> -	{ HHI_NANOQ_MEM_PD_REG1, 0xff },
> +	{ HHI_NANOQ_MEM_PD_REG0, GENMASK(31, 0) },
> +	{ HHI_NANOQ_MEM_PD_REG1, GENMASK(31, 0) },
>   };
>   
>   static const struct meson_ee_pwrc_mem_domain sm1_pwrc_mem_usb[] = {
> 
> ---
> base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
> change-id: 20261203-vim3l-npu-pmdomain-dd27e997791b
> 
> Best regards,

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
