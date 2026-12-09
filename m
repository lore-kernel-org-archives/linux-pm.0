Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809783;
	b=MIVARqtw2xdXqyxTi7wG4UY8xLz5RNX+5VL671L1I3efBML2HW7BJ2IevPMvslKZKE/I
	 wDJY9y9hXOqpB6as3r097vu/bfo3ZCJtK/Enyg2Hxg8CiYewwCEL6zpmhKalUgJyNd4DX
	 0C+WrFVK0c4OvAw8Y4kfs+7OJXEqGaajzhZjMBu1TvkkOt8xUWrObecSphxWfosYhiOUK
	 236/pOiiHqusAc26c4Ov+lAN6DTsriXle1vbqwYMFlBKglJZPlkzXGUl0DfaIoOImiixO
	 HNrt+/7syKp6osqQztNDW1tEXykQY0iF9gKOim5d0IoXTcEZAXVy0GnenLqgmrsTR2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809783;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=XYpwguyDUNxgiBEG25WAZqotJRRc7qCM6A7YctocF7Q=;
	b=nalVpBfIeVy7p4wMwK1Q+cOjGgiXEkb8/V805v+htoyZ+mW01HuHMDFO6aFue9f6Jhq4
	 yQdMDNJSC/xawKNIrAIPXbla5BW2lNQ/AouJo9YYTCwevKYztLQSqyo+n7f8BhqoNQGJc
	 52cz0YAcqQM7Pfth4TQm7O0IHyGWTRsz+8v5uFd+AMs7wXxxQZdoFDzVislVC5OChuIJX
	 5gqefWEwVVwo5AJJDHsjhLqhpksGzMu6MrAGZ5VMh11KLdFAtlguOZ0N5Qz7fyerPkFxd
	 bZTXcPBF9aeBiF1Ippw9n2eyOyS0OBNGsxinxt4iJq4JGp0kI9AxNG0PkR8X+zs7eIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThiQPebK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C4E606A338;
	Wed,  9 Dec 2026 09:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThiQPebK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2B641F00936;
	Wed,  9 Dec 2026 09:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809783;
	bh=XYpwguyDUNxgiBEG25WAZqotJRRc7qCM6A7YctocF7Q=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ThiQPebKwm3h/XjYYH8SE7GZEGq9JVymuov+2ddtCz5lcbbsjFGFFvWGQJl4GagZl
	 Dkz0VV10NKuFBeFldCAMs4JvmfEw1P4q3mf/wg7ODwBkrQGem+Dpd6QIqc7eWsh/D3
	 Kreeo6JPO4XS/dmOzAsPHhcGpSRgk3Be01JrydfpyxRHF8lA+wyvgoCRbWWrMranuH
	 8saRTVrmKjrKbwJTlsNLUa9jDL5R+Q+azDlUqDum17RRUpX8QREeJvARA/zNZPv/DY
	 OkJEWRW4HOwkyWkR7mhBLcqM0zwPqbJVzbhLnvdO7YZ5PoIMFR2XArgam6cVmzceQl
	 FENy2vtFEF+1w==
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
Subject: Re: [PATCH v3 1/4] ARM: exynos: Exit coherency before powering
 down CPU1 in coupled AFTR
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 Ingo Molnar <mingo@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, 
 Ulf Hansson <ulfh@kernel.org>, Peter Zijlstra <peterz@infradead.org>
In-Reply-To: <20261204111722.1354682-2-m.szyprowski@samsung.com>
References: <20261204111722.1354682-1-m.szyprowski@samsung.com>
 <CGME20261204111730eucas1p221e55a40b55c52e499a56eb1d7a9a013@eucas1p2.samsung.com>
 <20261204111722.1354682-2-m.szyprowski@samsung.com>
Date: Wed, 09 Dec 2026 10:49:38 +0100
Message-Id: <179680977840.66300.11775802871457648715.b4-review@b4>
X-Mailer: b4 0.17-dev

>  static int exynos_wfi_finisher(unsigned long flags)
>  {
> +	unsigned int v;
> +
> +	/*
> +	 * Disable D-cache and exit coherency before powering down, otherwise
> +	 * dirty cache lines migrated from the other cpu might get lost.
> +	 */
>  	if (soc_is_exynos3250())
> -		flush_cache_all();
> -	cpu_do_idle();
> +		v7_exit_coherency_flush(all);
> +	else
> +		v7_exit_coherency_flush(louis);
> +
> +	/*
> +	 * No memory access is allowed until the D-cache is enabled again,
> +	 * so don't use cpu_do_idle(), which goes through cpu_vtable on
> +	 * CONFIG_BIG_LITTLE kernels.
> +	 */
> +	wfi();

Hey Marek,

Did you have time to look at Sashiko reports:
https://sashiko.dev/#/message/20261204111722.1354682-2-m.szyprowski@samsung.com
?

The one here - "Can compiler instrumentation insert memory accesses
between..." looks like pre-existing issue, right?

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
