Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897202;
	b=3I06ZsqJrZZQQ2WPT9sKRaS7+9MIIXC5Ynl5YCMY0uQpfGyxWyeHDaNxDNNkxZVBoVzK
	 Z6ueA7pF1H4M7/4tnxpIGuOw6kUKh5XfT5LsjGjh7zAA4h31IUlvgdGV2NQ80cWub9Lyb
	 zx3tb5dVCwortMXkt62eTkRShtC1s55FMVCS34lY38mDFJG/6c0+znfRXFM5dhbrsQ64L
	 6m1JrR214k6zZB5kYrFmnNqyPel6ddPwT50PJtPKKp8SO6hn+X8pzLZ+VB2yvKeDI6/LI
	 nLSttVYcHyPpBiWfFxa9S7hMTex/Mco+aU/ovqki2D0hDuo5ZNw+WPCEEdvLSJLuIuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897202;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=1rC3PCR+Rm2+IJSCmY8gJD6wDWLyU/xECVUYVt2xy54=;
	b=3MmvFgcUdUm9V2tECFShfJB6G7WQKGJdZMXIxgOn4YdK3FC7E/G60Kt7KMOCwhMb4YRj
	 NRHou40jNGu/Uw+5jkiYR3Meh7rC9uD898WqRk+L5jbK1LfuaaNpMI9l7AhGS5SKNWIdX
	 P5pV7fvludEZjZjnuqu2/5vHcjkUm0ZGe0Sl03R8nbs4IQro3orXH22Er/GWls8eeN4Ly
	 qnQNSZ1N2cFj9sJW9Iho7u5vCXLzUym5cHZP+5/dqseRcSovqbw+uklMW5yJKcixOfPCF
	 XRUAdvHFBW8ioPgb9/cbZgzPbiV2i7lS70ISnlKzXw93ZUPEayQIZ0i5iXQL6iwKzEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DX5lsveW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF851606A33C;
	Mon, 21 Dec 2026 23:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DX5lsveW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB31D1F000DC;
	Mon, 21 Dec 2026 23:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897201;
	bh=1rC3PCR+Rm2+IJSCmY8gJD6wDWLyU/xECVUYVt2xy54=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=DX5lsveWOZ8zpPXt5q7My73MPZumW1BehUGZqf1CoOcpqSGl+7KY6iLG52rtLWTxo
	 ptiwBpK24yZ3GFsg/WTl25cRxtoqwgTfyCNfKcpaFkVh5N/FB+y/Q8cZooYK42wcHZ
	 7MGrZ8zqqVGog0VaGZgfzdTX+vk6EMkwKMStx9xx4wSpC8rTRhB3LdArsDUo8hQBF6
	 MgON8cd3oD1k9aiutRmoWksWLDOBofiAQroWemx101LKPcpTvv9YR/F7ss93iRQ1R4
	 uPXAJ+TgaIQEXu1YSTw+ZWGp+rIu0q2U238cPtAUwzCvC2QL+hgEtyFUB36lnO+d3c
	 L1O+uQuYvRyeQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AD0603808236;
	Mon, 21 Dec 2026 23:53:21 +0000 (UTC)
Subject: Re: [GIT PULL] Platform profile support update for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAJZ5v0hQEQhDRP4M4R0nwSqaGn=5aSZwUT1TwjCQ7M83pcYckA@mail.gmail.com>
References: <CAJZ5v0hQEQhDRP4M4R0nwSqaGn=5aSZwUT1TwjCQ7M83pcYckA@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <CAJZ5v0hQEQhDRP4M4R0nwSqaGn=5aSZwUT1TwjCQ7M83pcYckA@mail.gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git platform-profile-7.5-rc1
X-PR-Tracked-Commit-Id: 1be80f776a832fd2ae441b81bf0b2724a4587eb2
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: acd2544ffe16eb2cdf8e7a48766958d03d2e80a9
Message-Id: <179789720035.470419.17560027607332894973.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 23:53:20 +0000
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, ACPI Devel Maling List <linux-acpi@vger.kernel.org>, Linux PM <linux-pm@vger.kernel.org>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, Mario Limonciello <superm1@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 19 Dec 2026 00:53:31 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git platform-profile-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/acd2544ffe16eb2cdf8e7a48766958d03d2e80a9

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
