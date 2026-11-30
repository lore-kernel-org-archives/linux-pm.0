Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028349;
	b=zlmq5oD7z0UD+2JDHIHEElVQu3Omdc/2F3uOvQ+SFlgkeCO6hUOU07e5oRfG5zXNdtTF
	 HzcHHRKVIaCaZN0nd0wkpDD9Q0x3kZmEwyTeFLhLqqGlXRVD6Ngae4fU54vbAthM7kMQQ
	 pNOI980WgzVAauA1VQPyigiVKGnItPTCRgg21hPkUzWiIDfrASxRnOmI651LxP8RYvOTo
	 8aQlB48dGtyW5fKKD2GfEtZ8+TOka3E6fsxvFZvtVFWc7cwtdCfjyeKUgvKWmyRCW+6Gp
	 NwQeLrZdYjs3KvUdlEDvLpXJvGbHKH0p4F2UD4eOdTzNxJDk9tkRmCMzA+Pz5EFM5kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=o80uDRiZHQMtguC3fXdt1va6X39eu9TzRm1cUjnxAO0=;
	b=4DUpjN8Q4V0vvUdj8iKfDn4/SytAiyLG0gZDygQHjdxac01NyQ3bfUKY4FQzfBP/41PD
	 FQnFqmhus+8FQGFVS876gmb5gLrklb8kzbvjm3yLwTtyoRhmz2LuqsXM9o9xzgofZHXW3
	 Aek/A/jAUwkajzljTb9ju+q9jJDFNUv5vWlPuxf0R1tmRRS5boB5cPhmbQwYkZXCwLzp7
	 wpg9bpzHMdA1ua3rUMLL9biSxkvEdgI1mB5OzZkCDIazy0qblLqH/6W9gQ5wMfZdR/SPs
	 NCZQ2c73qmQb1Rprd15BBSidKd+tnhzsV0Nt03Vfey6F4rAiXvsKPHYl19WkuFBAQcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fXYiBv84;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC3A606A332
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 08:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BC3A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fXYiBv84
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a3c08d6928so15330574c88.0
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 00:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796028349; x=1796633149; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o80uDRiZHQMtguC3fXdt1va6X39eu9TzRm1cUjnxAO0=;
        b=fXYiBv84QsB9O0IVBzU0c7kCHd+LRAH9k/Gu5juPR6RL4ezFkxh8v7AWz1zm98/ag3
         AVlUG2/VguhcaxgbVOZVTij/31p819GeSsEN6/IRF6PIyEHf3VpkSEPqEsvUJBGZMtbV
         qXlTD/Ol2thrj/tZSfJ41JB0F4dFlK9NpULh+KaEWzGQmDtKVEtDgyl2ELuGkEoZNhKp
         AMnb+goiycBVpFkDmuq97W7N8d9CUGvGdmvaMy9sQujVaNTG/OHg9yAjLv0GxPwYkGIz
         QzFaUHbZ/5e60UNYD7LWeUv7Qrqc1J4am9qdukdn/wC0oUA3WUgJxYi77n2h0l9ieQ6d
         xenQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028349; x=1796633149;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o80uDRiZHQMtguC3fXdt1va6X39eu9TzRm1cUjnxAO0=;
        b=y2bvSnpMDSG76nDmI3G4N3jnV2HeirGd5IN2TNJMub3+x8UjBLfvX4pvQEil4zbhJP
         T9/yuGnJj0goQOSuqaD2Vrm7on3lrAHR1MhLzXXdMOrkGCJru5wZFj/r+iQqelYO4L6R
         OJH8GDSUu/XFnP4yQ7TsjywonTaMuBoeCQez7RorPO6kdO8nRd2SIKksKuyBsysjHx2V
         QJbu2OfTBu+7wE3dAHNXv0s6ZL7fi5zZU+p32lPsTlIQcKN5iNEYOb9BWcdcEHXCYGDT
         0EKEJVTR4QzOoqGcl+re7GNRB2Pjk2M1Z2qQsx7xxGTTwoSk0cFDp5m0qFO3tdEpD5d2
         43CQ==
X-Forwarded-Encrypted: i=1; AL+hErEqIvjnoUgKXYffDAPN+QlDeoE7vSTEZ8uzYWyw/SeHhuFJlexZ2kIAp5bIjp5x9F82rQi0ipSJ/Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/fnmsBDGkNuB6tR59NvXhyfujuBQ2FeXR/5UzNs68WY2aSIcf0
	jeyvPm1bMeG9YWzALm7n07BQM3V6z3MG+8xz6jrvoNepbvcgih4vLgT5cBu1lu2TX+Y=
X-Gm-Gg: AZFdTZcfskZhQ9+ITzymBUnm2zJjNRuAkQDRXwcBdLeUFPVUMBKEW9CORVRdE6FX3Fh
	Kl9JcGSz5BjGRXZC4suENu36w9OC4mSBov3NckD9DNmq8XjaZNb1NXRO72N+vg/4JTF/KfNnQGD
	SlNolUCiHeXQ+R7IOgf1pUr9WIVM3h97h8/5JnrVFUIhSnolHI0IjeHY9IlrQ4boCEbatuGWAbY
	zf38LrlAFgllM6C3Nm6gyCq+ED71KhJCggWtMUVuy7twfifShh5YL0UBQ0gp4wJjEquPCpNrtUp
	KMSALVGyDP1TfJCebw8hQAzTvscz9Sw6MuTDmfn5EWLTLzz7JqqkQ4mkTWMNEEebMf62g+uaoiv
	HPvRjKkCLM07ghcpDK+yzYqL5qoDjQw5JjCfeq7aaQtkU4pYdqAHL8at76/4IDPeBVQl9cCA0yr
	VszUeFJR1wb9GYyFr62HtxRZlZJFisVUUyBTZ328PyPaYKBq3wzoPxgS6cCgn9zDqWet+6zwe5x
	9eggjWtJZ69egU+9OO8l9+NdqdwGmZP2qIjYUU+DCsR1Py+mDlbQz2fgA7nMdjOYAcHW24vfxbY
	M6bmvpzeY2G7EIVI7GunM7NAJUT+GoyMTWfbgEj5TkMhsdxPoHc=
X-Received: by 2002:a05:7022:e0d:b0:1b5:b04:139 with SMTP id a92af1059eb24-1b55668c573mr45849449c88.0.1796028348216;
        Mon, 30 Nov 2026 00:45:48 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm76438703c88.8.2026.11.30.00.45.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:45:47 -0800 (PST)
Date: Mon, 30 Nov 2026 14:15:44 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: rafael@kernel.org, krzk@kernel.org, peter.griffin@linaro.org,
	t.figa@samsung.com, kgene.kim@samsung.com, alim.akhtar@samsung.com,
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH 2/2] cpufreq: spear: Add a platform remove callback
Message-ID: <aw03uJir02JoRYty@vireshk-B250M-D3H>
References: <20261127113322.390337-1-202300460064@mail.sdu.edu.cn>
 <20261127113322.390337-3-202300460064@mail.sdu.edu.cn>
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
In-Reply-To: <20261127113322.390337-3-202300460064@mail.sdu.edu.cn>

On 27-11-26, 19:33, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> The SPEAr platform device registers a cpufreq driver and retains the CPU
> clock and frequency table. Unbinding it leaves the driver and those
> resources registered.
> 
> Unregister the cpufreq driver before dropping the clock reference and
> freeing the table.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 2449d33a4055 ("cpufreq: SPEAr: Instantiate as platform_driver")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>  drivers/cpufreq/spear-cpufreq.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/cpufreq/spear-cpufreq.c b/drivers/cpufreq/spear-cpufreq.c
> index ffe5eda82f0b..91aeaa099f8f 100644
> --- a/drivers/cpufreq/spear-cpufreq.c
> +++ b/drivers/cpufreq/spear-cpufreq.c
> @@ -229,11 +229,19 @@ static int spear_cpufreq_probe(struct platform_device *pdev)
>  	return ret;
>  }
>  
> +static void spear_cpufreq_remove(struct platform_device *pdev)
> +{
> +	cpufreq_unregister_driver(&spear_cpufreq_driver);
> +	clk_put(spear_cpufreq.clk);
> +	kfree(spear_cpufreq.freq_tbl);
> +}

This also can't be built as a module.. (like pinctrl).

-- 
viresh
