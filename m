Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903711;
	b=bxN6HvKECB4txdRsbvMAAaP1J4NCg7YvIlIbMH5vXivKoZTR/l4r2G7+hmsrt2uzDxhu
	 t/WmHVoOoBzC6AGaxhjR1zWhKRGnCkTzi84etwWJaLfCTTfE3+FHY75Qds2xhqEv8NQlJ
	 8S/VMcZs5poO3P+xPFbqMZdBvBacI/2zj/prtVlebCqFgX5g3cTYTTEe2bdB4UP4VBqC7
	 OaEbc4ztksa8TYeW84ANb9KfaSqkFXUBI9oW/gmoNhqUbcWyTU5GoC+396FKS2HP4q0Pi
	 HxxdiPckD6bWkxyAE4l3h8bZhtkChXqY0F31PD1t6yPs67ibAwA0brxYDVoIKoaR+jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903711;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=JgHL3Ez/15FMOZ56cfNuYRyqC7WD/ZS24Qg0lqfr8jY=;
	b=V56nP63wbCZol8BJYOWxyvDxXlFc6bkmh1JTxzoDB9ERIs0dp1kq+xJ8jMCTw1XSB53D
	 upahaGa6+LBh1yKSudSCQEUG1HyF/CxVunaifluSqnF/o66DWSMoRGwbJiB69qSx37swT
	 2EhXenTJqmAFsBj/+4sqLLKchbULikNNiI4dwyMcfg6Jt8eHrg57STUjghdY9LIpWJUdk
	 le3fu7pgn3tpL4y0yzDfRMECwN/6rsoyWbUYZv/oeYckEgkwRyyQIq0c7ZcWMNoQCSG7F
	 EGvPe1HcZKtwe+YJPE4ep92cGvP3skcIbsb4z5n6D7hDrrDXZ9f5lBgtj2PnTl6vKkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRTOPEzI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEDC606A31D;
	Thu, 10 Dec 2026 11:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRTOPEzI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2818E1F00936;
	Thu, 10 Dec 2026 11:55:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903711;
	bh=JgHL3Ez/15FMOZ56cfNuYRyqC7WD/ZS24Qg0lqfr8jY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hRTOPEzIs4d9f4JtNyv8lgY3Jwxu2+0RNSI8JxM6AsRd28WQVFhTPX5vu5irgPwLg
	 hS5QbY432UCI3qmuxcJF7kB7NopNRj/SZGaUtNbG12oXLVs8jrv+xIQj8sJpUbZ0yY
	 PGvNGClbo935b3HYfZQ0tbIzo2Hozb15fGYoHXRTPHunLpPzPycaavIBJdWsp8T2M6
	 NE0DxOkzRRowmHYqIJpZ19U23taMYiIA4Q5McarnTD0HRL5APJVit9VPkZn5jf7Mi8
	 Qy+sclDIFU+W6RkAFDi2EV+4bkPso3Hq3O1IhAnAUyTfylzU3fFk/fSepjpmNaOlxj
	 1pVuNQSe5Cdvw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB633811966;
	Thu, 10 Dec 2026 11:55:11 +0000 (UTC)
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
Subject: Re: [PATCH net-next 1/2] r8169: hold runtime PM reference while link
 is
 up
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179690370953.3049574.16861810022023827960.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 11:55:09 +0000
References: 
 <20261201115920.net-next.1.Idb20d02896f15f4a79b68a9fee4f3bed1ea49543@changeid>
In-Reply-To: 
 <20261201115920.net-next.1.Idb20d02896f15f4a79b68a9fee4f3bed1ea49543@changeid>
To: Brian Norris <briannorris@chromium.org>
Cc: hkallweit1@gmail.com, nic_swsd@realtek.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, netdev@vger.kernel.org, pabeni@redhat.com,
 kuba@kernel.org, linux@armlinux.org.uk, edumazet@kernel.org,
 linux-pm@vger.kernel.org, javen_xu@realsil.com.cn, rafael@kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue,  1 Dec 2026 11:59:19 -0800 you wrote:
> Commit 8a3c76523e44 ("r8169: add support for phylink") moved link
> handling from phylib to phylink. Unlike phylib, which calls
> netif_carrier_on() before adjust_link(), phylink_link_up() calls
> .mac_link_up() before netif_carrier_on(). This can cause problems in the
> following scenario:
> 
> 1) phylink_link_up() -> rtl_mac_link_up() -> pm_request_resume()
>    (no runtime PM reference held)
> 
> [...]

Here is the summary with links:
  - [net-next,1/2] r8169: hold runtime PM reference while link is up
    https://git.kernel.org/netdev/net-next/c/4b1a661697a3
  - [net-next,2/2] r8169: convert to runtime PM autosuspend and drop runtime_idle
    https://git.kernel.org/netdev/net-next/c/b297340771f7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


