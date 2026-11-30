Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004713;
	b=dO8igXeRLfJ73Oe+AhQNpen0waEJ/uIa9Uq6QftRuCP8a51JdoEAwSeHXeGHevFjnC6a
	 0z9ZvtsvkHn4db4d5yeYpudCF7mGtlO7TjBfvZgmgwcMPH5aoa7yyhTLdvRX4WKUUCj+X
	 afVmaXspHY+cinEEBZYqF/y5SsjMBB8PkzW3Mb1sYqnVTtsbM7u7t4wn8oFayJobCuihi
	 2Mr+fR8WioX3KT5bM7scsjqzT5Y+/daiUDt/pJnN82XUOfNNuNjS1OuzQTZX4TdeyHQwo
	 FL+2ElX8lCrbl6jhWo4cJz5ggdP3O6W00ubxQCWY/BDRuCQPn+p73P4NrCvWAPzEjVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004713;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mqPFleq+WkgcykBfCvIn1CHsSzzl3xeMt9RsBFEWtes=;
	b=CDavOYTgKSokmsCedSZ5Oxb/5y9vNaxb0b+ArQjb2gzq8AHDkGWv3OeN5qjEGZe4rNVd
	 eHUpRPwe/kJxIIzDUrXzuTPfRyYg4BGE4Ix8r3SFc15VK4EnbWRJGBEMFOj/2OAJywBtI
	 Fp6givXax4ekPo96OBJsrhVhtVC0eN/xArI41TaJPjFsG+X6jTu5qWEWzGKQpTsyvQp6P
	 wXNsNg6Q9NgZBRYibG/QDcje/0BhW8NeUeRtnJX4KPtOTkGc2mkrG6tmQekFTv77OB0aA
	 7y40+MRDCNPvlW/8wh5BtmGvM6LKopyGhObniKoE/14gEjCqg4TLriVYcicTaMz7HPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCshM2E8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B7F606A68B;
	Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCshM2E8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0CF41F00926;
	Mon, 30 Nov 2026 02:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004712;
	bh=mqPFleq+WkgcykBfCvIn1CHsSzzl3xeMt9RsBFEWtes=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dCshM2E8qlFLhu01X3LedsT6I3omrm4SG/ih16arSi2E6oDUJMjWnG3vw/f59bL3V
	 y4lwYWt42WpLWBKxQrXVPbBr8vAWAXCP5vZyGJieSOAXK/rf/TWURJX6SkTJH7pJ5l
	 vRKFidt8uMTm2vTzh7Qjjz0CIVF+ACup4ixW5FqFpivy1mVqjqM0lnm9ndJAzR3Onk
	 juPmzK+aWcE/gzmmbGUGWeHNKdxs3FQ2wrR/dS2e+pmXjdjra8MozorwFm5D0j7Rcs
	 SlhB+AaiFAr0lfcGBAQm64oXnoVbhQo/Hq0QpeUCUs7pdl7lkR+XK78lHbNl0igmEJ
	 UsNziLITNz1wg==
Date: Mon, 30 Nov 2026 03:11:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Ulf Hansson <ulfh@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>
Subject: Re: [PATCH] pmdomain: mediatek: mfg: Handle MT8196 EB clock enable
 errors
Message-ID: <20261130-glorious-lemur-of-resistance-2eabd1@quoll>
References: <179598033854.2.10041105705350334400.pattern-ext-091.12@gmail.com>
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
In-Reply-To: <179598033854.2.10041105705350334400.pattern-ext-091.12@gmail.com>


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> The MT8196 variant can fail to prepare the EB clock if its provider is
> removed after lookup and no managed device link serializes removal
> with probe. mtk_mfg_mt8196_init() ignores the error and reads the
> revision register without acquiring a clock reference. If the read
> returns, the unmatched release can trigger the clock framework's
> already-disabled and already-unprepared warnings when the respective
> counts are zero. Variant initialization then reports success.
> 
> Return the clock error before reading the revision register. The
> existing dev_err_probe() path reports and propagates the error. After
> a successful clock enable, release the temporary clock reference after the
> read.
> 
> Static review verified the error
> and success paths, and the driver object built with arm64 defconfig.
> git diff --check and checkpatch.pl passed. Runtime and hardware
> reproduction were not performed.
> 
> Fixes: f08e7a4e8d6a ("pmdomain: mediatek: Add support for MFlexGraphics")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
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

Best regards,
Krzysztof




