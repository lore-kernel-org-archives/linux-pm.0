Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797898233;
	b=AQnQKuCzExf0BH+5lDdVzj8fXT8ePaRt/EsuTy9o1L2OUaxmyIQOXd2emuQs+FdIj8QK
	 6QciQQiYH8Efr/seQEiduWkgKjpezuXvrEu3Ebvp3T+xpo+Km9IEUotTQB8hCgqTx6tpV
	 OnKa+z5EjQYhrXHwTf6EVDqDKCruIc82JSW6G8GvteRZNSGt7TgrgRQtC4ZrR1mv45EoB
	 TPA9PoFRMmDQ/6Nc2UkbWDfOlZ8QEcyqYF844oZDv9/y6nTZd6laPBWXK6d0Pz8HyfJI4
	 HEVmhBuem1I8ydPOa8sh+s0Zf3LPBZCA3a0E4ybzkqFaO0EIOw9jlM7oa1Z0cgL0TMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898233;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=3mIdTBEtfRoKroWHbvthnimejMlBeTU14B6EjllHfT4=;
	b=DlQamNfupIovvE3u31vHKlWvLPX1wtUStNBz/rtTrqYEKLV1AeWRHp/TtBr7bkqiv7f3
	 S8S7dBlAL58gvQssankTTml6eHlGxo0b6j+ZLF8a1ZMBYHupEzNJQyJ2gxTe6RweH0WJd
	 QKOIpDVWWeZEi2VrsGfRcizeA6xm+3uM8IS2zwnzPj0JXjtdL6Syn92/Ceumi/Y0SyMfp
	 bgZQDkE7oidX83SgCq0cji0OMm2KHGVoQ6zkulf73D9SKvpRk5SlO3H49dhGjkAvivbrF
	 ubeOpTuDpmikh/ouKLIz2C08+YoWM/UeOFf5mVTh/SHD3tEw2vhC+4tRx0bsRXZPkwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yoe3axoK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7D1606A33C;
	Tue, 22 Dec 2026 00:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yoe3axoK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CE331F000DE;
	Tue, 22 Dec 2026 00:10:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797898233;
	bh=3mIdTBEtfRoKroWHbvthnimejMlBeTU14B6EjllHfT4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Yoe3axoKAxddi2WocjjitL2HrcyT9BqCYzzWAJRTM4nDLEcVuxg4EP+G08ZgZZE5I
	 ucMZPFR+HnajnIX0JYXLYFkCezUhAxfNPl0hKzbqZqJRBPlPrpZfZQ5CV0dZGmXUHb
	 M1Tb0rn0Byyh22hzeQ4cWdTap9CXz0b6hAu3tob1O2/TLWtOWWeKWRsF3hwKosdcE/
	 Kc/9yagFilv2rx/j6YrKYbz8bp58N4f6u25vIaXrA2UTFPrb8dbDX27pfc8HNn+amC
	 y5fasG+3421+1RHMwWnB4BDi49WdsL0DSzPKtQ1j6QW2KVozTQRiYJmuGz1dpZzo2j
	 HH/vgd8ZwklpA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32F953808236;
	Tue, 22 Dec 2026 00:10:33 +0000 (UTC)
Subject: Re: [GIT PULL] pmdomain updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221131245.341128-1-ulf.hansson@oss.qualcomm.com>
References: <20261221131245.341128-1-ulf.hansson@oss.qualcomm.com>
X-PR-Tracked-List-Id: <linux-pm.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261221131245.341128-1-ulf.hansson@oss.qualcomm.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git tags/pmdomain-v7.5
X-PR-Tracked-Commit-Id: df8979f53af17d5c2e3eaeda8c751cef78ef0f87
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 79b2bd95ffec5782b041caa1b4877071948a615f
Message-Id: <179789823201.487355.17836549352431838819.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 00:10:32 +0000
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Linus <torvalds@linux-foundation.org>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-arm-kernel@lists.infradead.org
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 14:12:44 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git tags/pmdomain-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/79b2bd95ffec5782b041caa1b4877071948a615f

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
