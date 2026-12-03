Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310887;
	b=m1ZyhjCKSacFay4vLE4hbg4ra0lnESUBOR2yOqi9nx7L0PaYgBH6oNt5z7aJRjzOu1JN
	 9IzGECZFntQJD+3rLuKyMl7MAZLpjEicArjUQic4bmNxtkk8lXl9Ou2nj5cgBspYyAjiA
	 zUwfThDCe8w6yc7Ujk2Gg97qS8PRvostF4YYHcUP7gGDysFkrh4uVZTi/Zx1FfHgoOLVx
	 CvOjrbeb0AGJ9sm+dGMWkjjZ9ji8/HSaCcJduLdKXHB48nA0i4J6hd/LSql/SL7W0nmhl
	 wgmN2T82jktWC17zSZl4v3TNV8ss65cSNr9xvzP4DxgzPCRek5DiAQGK4idbXGfOOrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310887;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=28FiTHBtt+yO2huGn6zH7A4EeCa2C/esjJXDNUOsZp0=;
	b=Z+7bmIL/tJN3grO1zNUFPN82TxD7n3MZ1gSb5Y17L7fP8NN8fzyMhQZAEJuxBxtE9uXN
	 mqb/tyIF3QrSZEejgfQktQM4Wv6Pnzdw+gkaRD1444Yj4IE2R5D4AY2pJymuJWi64otqa
	 rAR7zj8g6ZM1yW2NwyXv0v/D3h8LP45RDFhbMvHRbsGB/yvZwpCsWMbxxklS+WRDqUE0h
	 sMSmTHUgTVK9p0SoiXjMYsumWQwABZQDW4tYaGQjxQyOotu+T5XWfuOYOnXsI9MqYC5w1
	 hsoOBxasEyQAqDM5yFGPNniIN4mM+uWmmIl5N5LZG5H02GIoWYQwOfy2Zt8GVX/RyBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9OixYR9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9671D606A32C;
	Thu,  3 Dec 2026 15:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9OixYR9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B45BE1F00893;
	Thu,  3 Dec 2026 15:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310887;
	bh=28FiTHBtt+yO2huGn6zH7A4EeCa2C/esjJXDNUOsZp0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=f9OixYR9LBOBVRW70ucRPee/3k+q1PFJdQf0YN9Z6kzfh42LtWp/aj+C5HsAWPmtP
	 2b9sB73ITAEV4CQQZ23DI8L2Uj3dBSytQ3j/QedteR7hH2nJW5P31d5tWQ0nK1zsbE
	 JNdkImLL2OcXNzI1gcNvbOkxxSfHv1tS/FQG/96Nm0ONc2oVHhJoKV+39PDc5qdZbu
	 eXe+UIuAxHxJflFFk7s/u4cPM8sf8A9jW1F4GmWvSMg2vh1UR4yuL+odrG4apsn64Y
	 PUVD5edxE8BomlxLQPawHfiH4iwV5P9gCDmqxxZCYuFZG0zDjqyy2LIGIdxMdyHmPl
	 UkSulx3UwQ94w==
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/4] ARM: exynos: Enter AFTR only when other cores are
 powered down
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 Ingo Molnar <mingo@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Peter Zijlstra <peterz@infradead.org>
In-Reply-To: <20261202121441.1707512-4-m.szyprowski@samsung.com>
References: <20261202121441.1707512-1-m.szyprowski@samsung.com>
 <CGME20261202121620eucas1p2c27daa17645e6c6007197b065e2ba445@eucas1p2.samsung.com>
 <20261202121441.1707512-4-m.szyprowski@samsung.com>
Date: Thu, 03 Dec 2026 16:14:41 +0100
Message-Id: <179631088121.143244.7283401222884049499.b4-review@b4>
X-Mailer: b4 0.17-dev

>  	cpu_pm_enter();
>  
>  	if (soc_is_exynos3250())
> @@ -182,6 +210,8 @@ void exynos_enter_aftr(void)
>  		exynos_clear_boot_flag(cpuid, C2_STATE);
>  
>  	cpu_pm_exit();
> +
> +	return 0;
>  }
>  
>  #if defined(CONFIG_SMP) && defined(CONFIG_ARM_EXYNOS_CPUIDLE)

https://sashiko.dev/#/message/20261202121441.1707512-4-m.szyprowski@samsung.com

Does the Sashiko report look reasonable?

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
