Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850324;
	b=IddoxfR0ktURVuPFp8cT5UDn+0WmZopwLWux6O48eG0nD92Z9L1VdzhO+S6ljkY43VS7
	 H26TQUTEYcdwL8tVnVhrgCvUliW0y9Muzc/0UlMFcznanhq2MTNpAABqmTUTh5e7p64qL
	 wgRsjdZ0W9riOH9vCVwAW9DFgPNTQwzg1xH+oc/mkXhlGm2BvkBivTZd5hKYPb6Z6wn8D
	 tv7EbcNdhY3gD6+OLM7mQjrGwSx/HAUgh7DZbYO6R/U0mUhIA8auBZJPDA3IObWYeNuL0
	 YDd4rJM+flI88FZtBSz5bx2AkJPtP44Kt/RpXpPeZHDabP6P5H8Y56xHvnJS/PNzMig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850324;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/3JEUYBmKfJYwXR8VImBLZdg6IQrUmgE7XgConzsQfU=;
	b=QZI45OmwyeTOtAdFc9aHg0Mz21sJzcGQncrPxM/Wi3+zVmF1outcbRAWglEynxj65ElJ
	 YLPMN0gLq5ZGC/ge793hTLYLC8blN9G1fFGcDXeI0JhvsyevOxm7s02QSLBtCst8v1nvh
	 shbPq3LHjuRBf60e3ADR7BphNR7NQeL1KP1W4KXJSS7DkT90SK+s5XkRqr7ZpIx0ysYKi
	 HjoEgFqgd2Bwy1AWIdrLZI0CSptae7tL0t8x4OAxUj/SDsPw+7MRdz1gsKGDIYW5852gm
	 m7Y83m2If7yJ0oW1aMwxrwiLe0GPRTP3US2oTdxGyP+DfAecy8R6uvViVAV5EMJKtYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJyWB97G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E5E606A31A;
	Wed,  9 Dec 2026 21:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJyWB97G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B301D1F00936;
	Wed,  9 Dec 2026 21:05:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850324;
	bh=/3JEUYBmKfJYwXR8VImBLZdg6IQrUmgE7XgConzsQfU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=GJyWB97G8EGzD15QM+yegUBTC3V3YMVDq/c0CPVvotAHR2OUpUlDH/CssnzZfhXBj
	 kiQXw84XvrKjfvVMqKI6NqlQaa807XmQ3Pm6wNurx2dZcwCw8GK3rR2+bvcoAQJmEM
	 kXtKDG116hXqGfxhjSvKJidjIbnhxIBh8EEhzuiYm9knJ0YCe+zwn+lRu8jJ39Z203
	 fCTClUsH5FMpI2JsuNEgT+uasRmC5xYeiEtVITsnLHma+hfTXibIEYZ+9lIC/wpiGH
	 Xw1jKLk3vQJkvoC6kykiaocZHI3+6mfByfctbLyI5cD5q3cSG0X0/oqhhkKWYfTlmR
	 8V2zIDIpp98fg==
Message-ID: <5183fe3d-766f-43b5-aebd-e47b2358b1c1@kernel.org>
Date: Wed, 9 Dec 2026 22:05:19 +0100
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
Subject: Re: [REGRESSION] PipeWire startup delay after d1706f9da9f4
To: Thorsten Leemhuis <regressions@leemhuis.info>,
 German Pacenza <germanp1982@gmail.com>
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev,
 regressions@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>
References: <CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com>
 <6bf3c23d-b6a3-4932-8cdc-a6956191bb9e@leemhuis.info>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <6bf3c23d-b6a3-4932-8cdc-a6956191bb9e@leemhuis.info>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 09/12/2026 14:09, Thorsten Leemhuis wrote:
> On 12/8/26 19:01, German Pacenza wrote:
>> I've encountered a regression in Linux kernel 7.4 affecting PipeWire
>> startup time.
>> After performing a kernel git bisect, I identified the following commit
>> d1706f9da9f40dffe8621cc0ee03b847f41f1d6d as the first bad commit.
>> 
>> The regression manifests as an increased PipeWire startup time (about 10
>> seconds) when booting with kernels containing this commit.
>> Reverting this commit restores the previous startup behavior.
>> 
>> I'm happy to provide additional debugging information and test potential fixes.
> Thx for the report; CCed author, commiter, and a few lists.
> 
> Not my area of expertise, but FWIW: There are various fixes floating
> around for that commit. I wonder if any of those fix your problem, maybe
> some sound like they will and thus might be worth trying:
> https://lore.kernel.org/all/?q=nq%3Ad1706f9da9*
Hello German, thanks for bisecting,

Any chance you could send the PipeWire messages from dmesg during boot?

-- 
Kind regards,
Joshua Crofts

