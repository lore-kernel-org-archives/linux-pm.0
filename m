Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400611;
	b=ZdHAMJ885/kDV4dFPMcggvLDI2ArS+Vnj4MPAtU4X7VRvb4kGWObKy/VU3Nqk8EhpSCc
	 DOantYtYvNMxIdV7bse1Un8mImLfLgL6ZjXJaVhl9JOeBqJgOgwOdy5qbH4la1wqPGVFO
	 5I9OL3hFt1myZiw66SN7YES4MjFUdLq508BBcYqWxh3qpTYuOxE4/mdOXjEDnqmrT70yP
	 Gne1t1JPohEKEkRbhbc/VUamceA0BEbGs2NLEGPSNEC6P9XbwPdddZEG8skdGDux/edsF
	 MtPfomq/myBC3+liYuFA3Xm+EpGdRODp1+jsdim0rb3i4Vb8NmLV4/Nnr8GmeVnVG/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400611;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=LjLgWzdTflbCjOjoXTy+db1eWvSXZVpnvyj1FZ7XVm0=;
	b=GvPNlrwilOk1NA3VZskmrihVI+h82Gn9lm9TjK8T9Cr9Y8HCagzlJze2EcH7qvtKB/+G
	 cqvS3KnkCCVz5V/RnO/qFyiq6rDX8RxbdfKT86k2kSuiiehvgYO77WgvEChbr7Qrw7pDZ
	 1PS2QS5Vd8NxEzpj6WYkCwwRgfF0mWGwrss8K3f0aHYEkN44yOOtP5FP+ghhVbeVezioi
	 JnkSPFXZBMhw1PtERtrABIqWISvA0Y56akk7slqBO4deypWnkn6/Lo6mJbi+V+Rca97Zv
	 HEFQGsGIQwf8t+iHBUTeJd41f8bfWXWNp8ZW8NHZxrWgrH4GfR/ZGSqVo2yXz1KqUwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjASYIP8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF40606A338;
	Fri,  4 Dec 2026 16:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjASYIP8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A60441F00937;
	Fri,  4 Dec 2026 16:10:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796400611;
	bh=LjLgWzdTflbCjOjoXTy+db1eWvSXZVpnvyj1FZ7XVm0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PjASYIP8g4mjNEQ1pfTTlZflZgeBaEo7Q5DEzlukm7eunhLRGbE7ch35iu2pZ/t0G
	 fMFggU2lKBAXSAjMiSK9fox8f2wrzKs5P3Y1hF16eeN/55ciaq1WoL6yXjihIC634N
	 jZZKrEY5/aMd0TNUZs+RsujTuZl2I/siFXNNvRJcZW049+3ButZa2BFoD7/6/GkB21
	 Zl1D+1trR9hTUjHiTm3S7DsRFGvhbxV7N4mibs2qkdIGBT/MJGb3sNGUzVh1BklwIf
	 5PBEsz4T+sK//aahjWyySrVxQmKPwfoxxFDIz4nWqkA4EDZB/eogNJX8uECtv1L/ed
	 gK0BBeBdk8llw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A863808236;
	Fri,  4 Dec 2026 16:10:11 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v3] Bluetooth: hci_qca: Reset the in-band sleep state on
 power off
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179640061015.1250723.18422103884077012703.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 16:10:10 +0000
References: <20261201-bluetooth-hci-qca-ibs-reset-v3-1-87a25a8dc998@pm.me>
In-Reply-To: <20261201-bluetooth-hci-qca-ibs-reset-v3-1-87a25a8dc998@pm.me>
To: Birk Skyum <birk.skyum@pm.me>
Cc: brgl@kernel.org, marcel@holtmann.org, luiz.dentz@gmail.com,
 tvlad744@gmail.com, linux-bluetooth@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue, 01 Dec 2026 18:29:37 +0100 you wrote:
> From: Birk Skyum <birk.skyum@pm.me>
> 
> qca_power_off() cuts the power of the controller but leaves the host
> side of the in-band sleep (IBS) protocol as it was. tx_ibs_state and
> rx_ibs_state are initialised in qca_open() only, so a controller that
> qca_setup() powers on again meets whatever state the last session ended
> in.
> 
> [...]

Here is the summary with links:
  - [v3] Bluetooth: hci_qca: Reset the in-band sleep state on power off
    https://git.kernel.org/bluetooth/bluetooth-next/c/580b036260fe

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


