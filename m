Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239272;
	b=OnEjpP+TdfbvCOsMC3tcHgQai7PIItPmGYBA4keQzGBDvfFaRzBOHSTJrnvJBpyLz5NV
	 1x+NS/8Va2Hc1khTDBc/0UrTICzXilQsyvBNX5fArWu83IIr1PaihnfMRM85INtrvZVon
	 gfEkWl/X1Xb9fHXrm686UzxzYQpLW38cltiaPjJOZevjPo59cSEl9LGbfXiHONUyWrWO/
	 zH3THz7qLJZ/BFJxqf+1ptCSY2IjlEDze/z/YSjWRbpKskO7ako3lWYIyT69PQ8GvgXfT
	 veKnZb0lUdY16n8V05fp395Q1nEB3iCkiL+xMcgX9Q/fH4dJszPzgAU1iRLOLOMZ2ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239272;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lO3saGrSKt7PFyLVNfgfVPYJReCcJeRjp9qis1Eqbk0=;
	b=V52jo0/UaIqVYHGzbCk/uW1ECcwcKWnZrA+UEZE05d4KrZ3BNTpaBGnsu6BnejJLJ8h2
	 1o/LGTD6D529HXoI89jiR71Kaq+GyZFXGCsFrBRcTwCWwm2tqBlzAS76SlnzCNOvYF8EV
	 drcy6FlNLh2xsqqb1LAMw0VAmXa2D3LzPJBF4rHkpkTDJkmHWfXHMD6G67SjxNFi78xGG
	 QoIMbVHFBHFF21aVuJb7NXdDzp31EormqEz2G/+lUbsXHsTtybLY3H/vkh4kkSVXjKHec
	 Q+HYYgX1a4WOXvQ4w8kXwe8J/85WsRv7ueaAujaGKozSQHFN+pHYIss4yd1EUctxxFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VmiqhxI8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C004660A2613;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VmiqhxI8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA8131F01571;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239272;
	bh=lO3saGrSKt7PFyLVNfgfVPYJReCcJeRjp9qis1Eqbk0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VmiqhxI8T/wRRgq5nZe9fNlaS5g8W4OeiMfwTWESQhBkQcYZRrxDPE8XGIvMNV3NP
	 TxwjxWvsMtOInTpMAHwbapU08lOkjw6x3uya95xkvDhc4Bbr7q0hmPmeTlS0f1qydP
	 P3wGwsWaJF9AkSJbTlhi9MBXdlaEvL6ANcswgXi/FOCNVsNYW/fpWDqYblAqpffymW
	 /ZrOsHY8aSIjhJN12DAEb7RL+F+EbJC8fQFzFLaPWLFcs7KvJe+wFIiJCQe1n2PQ5d
	 KS5bIsqYFyNWI0bMGHTYpVmYI8+QuFOBeQl/vdf8vGS3UM2ZWTyurg23IE2gi1fH1N
	 SvZR2xAikSR8g==
Date: Mon, 14 Dec 2026 10:07:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-samsung-soc@vger.kernel.org, Lukasz Luba <lukasz.luba@arm.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	linux-pm@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] memory: exynos5422-dmc: set up devfreq before requesting
 IRQs
Message-ID: <20261214-modest-ancient-echidna-ea6130@quoll>
References: <20261214082906.2496971-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214082906.2496971-1-yuanfuxie@stu.pku.edu.cn>


On Mon, 14 Dec 2026 16:29:06 +0800, Yuanfu Xie wrote:
> In the interrupt mode enabled by the irqmode module parameter,
> exynos5_dmc_probe() registers dmc_irq_thread() with
> devm_request_threaded_irq() before devm_devfreq_add_device() assigns
> dmc->df, and probe neither masks DREX_INTENC_PPC nor clears
> DREX_FLAG_PPC first.  A DREX interrupt left pending by the bootloader
> or a kexec boot wakes the thread, which takes &dmc->df->lock on a
> NULL pointer and crashes.
> 
> Register the IRQs after the devfreq device has been set up.
> 
> Fixes: bbf918863e18 ("memory: samsung: exynos5422-dmc: Add support for interrupt from performance counters")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Compile-tested on x86_64 (v7.3 tree with PM_DEVFREQ enabled, gcc 11.4)
> in default and W=1 configurations; the patched object builds without
> warnings, and the patch applies cleanly to v7.4-rc6 (292ac9b693fa).
> Runtime testing on Exynos5422 hardware was not possible.  checkpatch
> --strict is clean.
> 
>  drivers/memory/samsung/exynos5422-dmc.c | 34 +++++++++++++------------
>  1 file changed, 18 insertions(+), 16 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




