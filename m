Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011187;
	b=46zMD9ClmemfJK0NEy4aPtfrv4/IG61GoLtu4BVrNGLRMXCWhRTXdM2j4AVydqnqar7K
	 vM8py7f5q/4eNK8TSHEQUnl2vP+/f8+KXZDWDCMkTnZO8PmyY6+9pC2USNMO4U8xOjBaQ
	 yffL2p9A7rwgbbrR+Z/E+dMqTyAzqrHTkwMK0nq2Le3ca8ZpCXSd82cw5KeoeLooeMDp/
	 UFVcB26FyFS82gX+ivUmP/CugmWWnkPOmwqX30fEa8uujwcMhAWBvxdApqBkb3gISdHk0
	 5+AhJPI2N9aQ/vikiq0VsL2+UtbUsHs7ND6lqDN1lOiORaNnKc7UyMcqvO08pmo9lhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011187;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=pkrgs42TQ8dt0jFrlmrJ2abIYlx68Y7IvVEmXrzX8cs=;
	b=fqxroDelMwXVtYIQWdvgVtEQYZQZ5DSH3GsCiTBeq1W068hgrT0bWaJZqcXhULi8odeb
	 2Ap6iAyIXVfwo4WiDOsvMaG89lV5a/NTwtbasVIISVrjXbN30C1G/meGfWoavGPXKYm0w
	 56wrmcRmIMI6qDPBouqbMG/YBYBj2CRwSrfsjodfD4ypiSLrfzXE1AjUVaVLaNUgXNojD
	 0XQREFpZ4qfKVCh0ieki6ndhF5HNvQ4HIuUmbhMlqQbJps8lrz1VUuYWTlMCmh7BY92f8
	 42j1CJhgahAEG0o/bmBURCTRqDxYG9Y5Khjz62caAegGK3PpXy+ACK9IaKfdzcdKrtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fr8WNmQo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A4C606A31D;
	Fri, 11 Dec 2026 17:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fr8WNmQo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64E751F01564;
	Fri, 11 Dec 2026 17:46:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011187;
	bh=pkrgs42TQ8dt0jFrlmrJ2abIYlx68Y7IvVEmXrzX8cs=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=fr8WNmQoFUSHHFyFf5mG1lA0DSKXtOqtWkpCgRRJ+UkHvo1RSabtdBHx7Px8PiA1D
	 E+oFqLBtBsDEAVk6Wrp9S2Dbc5PFxSSu+nOD9C7lik+ZBasLnOoO9DknpGTemWiPj8
	 6t3hEiFZOVTJOFNm4U9ZmnzbUE9GXUy5RQAQILiFhbDlVqsbjktRtxcri8aNnIikUr
	 hgplOjwmQh8I1c8w9SmvlEh3tN1TvNGkSGsQSUN8bV5cPHOyNBitmCF1nEqIAYEzkB
	 v5E2nthEUJRdoVLf3tkkrf7sitiqCTnvykBHuNhcpZDYgNY1gCjiGI4Duqs+IBxd3E
	 +5zTBddCdciHw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59C85391B071;
	Fri, 11 Dec 2026 17:46:27 +0000 (UTC)
Subject: Re: [GIT PULL] Thermal control fixes for 7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAJZ5v0hbH6Xs3vANWrbsvHUsvWy-Xq_f3rcQEiF8GWnnqAtoUg@mail.gmail.com>
References: <CAJZ5v0hbH6Xs3vANWrbsvHUsvWy-Xq_f3rcQEiF8GWnnqAtoUg@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <CAJZ5v0hbH6Xs3vANWrbsvHUsvWy-Xq_f3rcQEiF8GWnnqAtoUg@mail.gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git thermal-7.4-rc7
X-PR-Tracked-Commit-Id: 8a578fc474fc74d3934a67ecbaaf81e22b2554f4
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 2e364d6ea4d3597b9c4220cc8b2728ff8a04f189
Message-Id: <179701118603.843299.17363924983873435584.pr-tracker-bot@kernel.org>
Date: Fri, 11 Dec 2026 17:46:26 +0000
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Linux PM <linux-pm@vger.kernel.org>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Lukasz Luba <lukasz.luba@arm.com>, Daniel Lezcano <daniel.lezcano@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 11 Dec 2026 16:44:56 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git thermal-7.4-rc7

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/2e364d6ea4d3597b9c4220cc8b2728ff8a04f189

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
