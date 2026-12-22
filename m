Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942338;
	b=MNtnsw6ukssw1QZDXjcMESN4H4YB1K3yBEWy8MFeFBJR795+3/hS/AEtjiqqPxmi47wc
	 wOAWeFFnbU/cRuZc6r8dFhfxGhFEruQXvvrec5g8+dxPlm3NDBc3EbfXa+u7688EdwMsL
	 twnED226ecvjBG25KJ6hyQ7I7BzJg+xs4CWM1o/JxUNG263km/qwD5tTm4FJrP3kMAYUO
	 +FAyrLaSKwjajunosCOc6wd2/FKw+MLbiAX7X4eMEpETYsVz2gktaxESJRZp/v0WSMazw
	 Fk/P3C2Tku4m5fX3+/qc7eqSgkpRZv0pYpi6jQSFhK0i0X5HvPRXqF6ktqdMLsUHAuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942338;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=K+sdWRHe32+iyXGmoW2ILtycUGYgLPKgux9y2sYh9pM=;
	b=TD7YFFFtq2t3QdQW51oviYcsQB7USYITGeyEekVY/cgLideAApBW8RhoQLyvbcGECVYo
	 +20VL9PdxcxpoMXyOuG4uqyDp8dKJlFZz0Xliz807trKl8ctL022o0UKcaBKAEBcvOLR3
	 Ytcqgeci3IZe1Ds7oHksL2ebucxgvyl50hAm5yM54V80VVCaDr2gkHT+c4iAyBu8pT0Cy
	 ldL7/I1E9zlncZVtyWClTTyObvhSQHgqJkQjewXflaZrlOm/NB604sjwW08BkRCOKVIC+
	 VUJ8XmS3PPUrjQbyhpxC7FxOHrVmEJw9h687SyjBG2yKApzSO2kgCvf81RnE3HrHiEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=T0ObfSPW;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC804606A33A
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 12:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC804606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=T0ObfSPW
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71d93259f;
	Tue, 22 Dec 2026 20:25:32 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: lee@kernel.org
Cc: mfd@lists.linux.dev,
	sre@kernel.org,
	linux-pm@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH 2/3] mfd: max8998: Remove the IRQ domain on probe failure
Date: Tue, 22 Dec 2026 20:25:31 +0800
Message-ID: <20261222122531.1097187-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179683366169.91509.3381528416179640476@kernel.org>
References: <20261209130439.4178606-1-liguangshuo@mail.sdu.edu.cn> <20261209130439.4178606-3-liguangshuo@mail.sdu.edu.cn> <179683366169.91509.3381528416179640476@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa29db6cca203a1kunmc688bad21410c4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTkkdVkpKSB9OTUlCGRkeTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=T0ObfSPWCM3z4w4MF2ymLHGb9YU2QQHxLDJnO7DpS9WUsbRc9mHtmGpyc8/Z/4ThGBaFWnsoPJaAEJi7BBHol97rb1mEK+Hj3QdPqra+MRk0zsm3cDisreh7Qs0ZteO+0rLXPFQjX5hvO/dAdLtrv+ct2r+m/VodFpC4TU+RMPw=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=K+sdWRHe32+iyXGmoW2ILtycUGYgLPKgux9y2sYh9pM=;
	h=date:mime-version:subject:message-id:from;

Hi Lee,

On Wed, Dec 16, 2026 at 12:38:03PM +0000, Lee Jones wrote:
> > +	for (i = 0; i < MAX8998_IRQ_NR; i++)
>
> Same here.
[...]
> If requesting 'max8998->ono' fails, why is an error logged with dev_err()
> whilst still returning 0?  Either treat this as a fatal error, clean up
> and return 'ret', or downgrade the message to dev_warn() if it is
> genuinely optional.

Thanks for pointing this out.

I checked the in-tree DTs and found that exynos4210-universal_c210.dts
assigns <&gpx2 7> to both gpio-keys (power-key) and pmic@66's second
interrupt (ono), while max8998 requests max8998->ono without IRQF_SHARED.
Making that failure fatal could break core regulator registration if
gpio-keys claims the line first, so in v2 I kept ono optional and
downgraded the message to dev_warn(), along with moving the loop counter
into for (int i = 0; ...).

Best regards,
Guangshuo
