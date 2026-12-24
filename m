Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087850;
	b=5eT6S5IqEk5EFoAVQ3nkVg/+JDj162X3tCef6Ak4S2vkdnqqAzGNbWO28dal4qYqcF3Y
	 2BUfB1K4bt5IcGNQm4/dzWpars+fmoGQD6HgjUl9IX0y4ezkyyjRS4OYhsCsYvc3lRgRL
	 ePsEBXHfoiTKzsWfJmZOrsspQ+4wORC+VL+GDszW3cxwXAQuLHGYCfrrdf3WA/Hk7S0Jc
	 gxJ0OYcMk79dC+ITa8iNl1t9VXA07eS0BBy4HHJlduKc+CyiucsIjOfhfkvoBS9YxLWyr
	 sB01wLcmwZDmW62i41Q5o7G3FQiHqFs5muLpR3SwO4fl3ryzCn73/GMq3EE7D4CHQlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087850;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=3jD3zWvn36zwOqfnQ42pvjHB4Ba25CVQOcZitRh8P64=;
	b=Z0rqPkyKf4JH2lW9hrMzQ5oOptBrYf8O1mzbIDktnciVj4fBgxZSRYoP8yRHvMvBHqwc
	 R5zJ0Q0hcZZHO+tjUmxHAcMqWM2eO2iYUUw/YqlWdVHWIh/GYJ3RFpEn7Q77EwyYeehxO
	 hgizU/AJ0TrxNa4Dxcj4UJG9EWiG6pnSQr+zpl12E1c7gQh7s91vgCWpBaLmY/lhTnKFT
	 cPARFeockVmfN0d2PDLukxLLCeC4+QcT472EvXhpLCDSVAQbvF9KVebrdXen2Akg/9KtM
	 N8nUMGVyyN+02SS5PW8vBkPXthOASaLRnWYTSZEr+PddsUJvejIAiTIIU2eA/L61w7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/8ICPWu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDF6606A31A;
	Thu, 24 Dec 2026 04:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/8ICPWu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47A1D1F000D9;
	Thu, 24 Dec 2026 04:50:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798087850;
	bh=3jD3zWvn36zwOqfnQ42pvjHB4Ba25CVQOcZitRh8P64=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=F/8ICPWuc8qWxe8GC40P5OENclCr26WWYG+RgiRhTpuvWmfPosfMp5GCk8lQv+qPp
	 8Fxf540BNOv+bu5g5KL79oApTanB2qJGOQokcER+Wpan5HeOyYB7YGgItjRjH9tzew
	 w/MT8xURay0YnujUTnjaYQpTVG19qQULX6WeuOt6GMpEPWLSUhYjKUNlYD7s4yIy5e
	 3c9hPh6P0oTbHqpQNXMWhSpzBWI8YFTU7sHewNVZvQ+U6hoqCa645UQ50L5U0WGsBb
	 Bh39TP6aNIViBJ/M2V1YIpILrMsJidPVOuZACn7lB7t2iTUIBuqyJZ+Qgd53kX0usp
	 Lxb1agMR1Zm/A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3511E38068C0;
	Thu, 24 Dec 2026 04:50:50 +0000 (UTC)
Subject: Re: [GIT PULL] power-supply changes for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayyNEdpSopLaKDtl@saturn>
References: <ayyNEdpSopLaKDtl@saturn>
X-PR-Tracked-List-Id: <linux-pm.vger.kernel.org>
X-PR-Tracked-Message-Id: <ayyNEdpSopLaKDtl@saturn>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/sre/linux-power-supply.git tags/for-v7.5
X-PR-Tracked-Commit-Id: 0573359ca7a313cfe272982d817e128af914aac5
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
Message-Id: <179808784866.2174387.1166871024282900966.pr-tracker-bot@kernel.org>
Date: Thu, 24 Dec 2026 04:50:48 +0000
To: Sebastian Reichel <sre@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu, 24 Dec 2026 04:11:12 +0100:

> https://git.kernel.org/pub/scm/linux/kernel/git/sre/linux-power-supply.git tags/for-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/19ccdec18fd37b0d8444f1eccf231f2e344450a2

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
