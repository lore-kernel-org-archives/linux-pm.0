Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180926;
	b=Cl9OW47XLJLxnSZ0an1j+jLO8C6xjFFmZCwAYHt+wLqAzO3g6bW1ixDF3+N0QKxdgN6k
	 ZabeT9838q5iPeDyEcLUUkzf7F6xnsVeQ1HHvG/z86vwcyALJ1Efcm+XJhgYNugVrqaus
	 FAmU6HqGpyuZqYogHZBoxKI1LCdC8lAWRjva7gB0nxmRXRpownU1RNQpCMTypXcIja+8P
	 jRFUtWlmZkaWJgOllRXYVLwLRB+cwMO6WQTW1v7bkkkPLHEhCoTcHP6NnWzSNFxkFsBlk
	 EiW5q6jssuf4ERGmRPgRn3GrNUNFlg2PT2I7HCEeC32WKfmt4URwo7PWHAL/cGpZnoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180926;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=W7vmJ9U8XOCAwZd5QrpW2f9Ukth+g/c0iIdoje09BVY=;
	b=evjQJRQu4eDpKMq+yPvzNL0tu6wqFuJA4mApTE2QxIqM2pMrxXJ8l6UEpLfqPE5EtIP1
	 T8fyP9zOqc1HCUQ6MRiw/NlnSekt/6K3hwPI4Yb4LMSsvWucBiZLGbpu/KA6enQmaFy7U
	 Lgg0xhcLbDYz2pHu16t+T7cgWBqIMeBBN6YQFn7Shq+NjxDLFOxnzD0mdhSNOReTY5wHS
	 jAZ913nfRdfKlvba+LSkhtbRIAa3KvhUniMxN+BZOc8EncozFOZIs0V5L5QBCPStdvGm5
	 c2evzUxmA2XxyLupwKS60+B4Tg+kDwxrnF91JLLL6cmr3kiS4QEEm/ccB+wObAYYKQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC2DA606A331
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 03:08:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F11C01F0089B;
	Wed,  2 Dec 2026 03:08:45 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id C89EB18205E; Wed, 02 Dec 2026 04:08:43 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Linus Walleij <linusw@kernel.org>, Sebastian Reichel <sre@kernel.org>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-pm@vger.kernel.org
In-Reply-To: <20261201-s2p-d94-v1-1-b3b2febd3778@mbzuai.ac.ae>
References: <20261201-s2p-d94-v1-1-b3b2febd3778@mbzuai.ac.ae>
Subject: Re: [PATCH] power: supply: ab8500_chargalg: clear the workqueue
 pointer on unbind
Message-Id: <179618092381.51303.2030545544225647235.b4-ty@b4>
Date: Wed, 02 Dec 2026 04:08:43 +0100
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
X-Mailer: b4 0.16.0


On Tue, 01 Dec 2026 02:56:47 +0400, Arina Kharlamova wrote:
> The chargalg power supply is registered in probe and stays registered
> when the component is unbound, but ab8500_chargalg_unbind() destroys
> chargalg_wq and leaves the pointer in place.
> ab8500_chargalg_external_power_changed() checks the pointer before
> queueing, so the next supply change after an unbind queues work on the
> destroyed workqueue. ab8500_chargalg_resume() queues without any check.
> 
> [...]

Applied, thanks!

[1/1] power: supply: ab8500_chargalg: clear the workqueue pointer on unbind
      commit: 97986b54a01bff87c104269b20569089fbea0f41

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

