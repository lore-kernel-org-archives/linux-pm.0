Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897197;
	b=skEZ6vhENSTEKLkz6Dj4mQLuDwXfGwGhKiMno7YPVe4B5P4EKNbIZb/q1zL3onvSXA1H
	 HiCJHW+8T2aWGhErvQEusO1U79hpoRUGi63DCLUAKEtS500PIJcsajV/vUB7z3KM+jc4e
	 SxMMVAY/tkAAnFsIvsGbCIzsUOJD8g57Cn0Y5SVW1bNH97lRe4f02WD4q/YiWI2C6tKzd
	 DB/eye8XyS8hucBMgWrYHjdKHStz2b53+7mgFKsUyOd+vhWJnXzmYeCqwXLKL8gdGuenC
	 DnYGNGx/iV2w+7vvzFeKB1j0mDIK+hHMvuo5podOKedHDdEXv2HWpEhnQYvaXUM4vQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897197;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=ryxoeDsD2RJchX326J7fkldzDuzJ5Ya2T0MaBhQEUz0=;
	b=3hzU8AU3tyDyCF+j8QnOylFnUsNLHREMPQC/yQaTuh6oYHZHJriYSXiXseFYqlp3XW/l
	 MoWwimT9BWZCFYMi/Om3h+t84t2xx0FtJSnmAFfMKzaq1KRegXXpVRgRbIC6WLe9jAKUG
	 eBxU+cWaoYE55YiZiPsNGy2/xzd+devZpiYSUQyp7l1iVJPLYXFBRfwir/i9ouD9S7s8B
	 SqQGUv8a9ssgt29ondn2cmLcml05Ig9jR/IAKiwISV7iVdRCEIU+x018o8dPpn6WfAIkZ
	 mkVjZSLUse+DBwtC1MWpeykA/GC7lJ5jUFqDvpwnc7vwz4BR8476p7xzu0TvGykFqog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKExSl28;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D907606A680;
	Mon, 21 Dec 2026 23:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKExSl28
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BC521F000E8;
	Mon, 21 Dec 2026 23:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897197;
	bh=ryxoeDsD2RJchX326J7fkldzDuzJ5Ya2T0MaBhQEUz0=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=lKExSl28rHT+13/c8hLdk+rD0deGS9oExaKdwt9y7tjZdp8Z+v1FCyCF6+PAPXksU
	 6ydsW/tfKHpAxl7cMNDDfmrmTkh4A5CaZV7sgbeQPQHYzfg+EWPsVn4MgPXa/XxeOn
	 yQSqXdpX0MRVJ3EzBAjr1w03L2sXG8HbsMwVM6OJtN2wI4A9uH6Uj1q8XB5Oy5WI1t
	 Y5jLu1BUJmJj2xVimZgFFYRlwQGVan3CA19xz+48RvHmSekCZwVvMDH7Mq8zpGbHhO
	 8a0KUZqvz/NU9C/4PJe+3SCd5ZZxIzkPKHXcXJ2QcRpcmsWmZ5SGYGB8fj12Af+vBC
	 hfSk8ZxOwT43g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32AAE3808236;
	Mon, 21 Dec 2026 23:53:17 +0000 (UTC)
Subject: Re: [GIT PULL] ACPI support updates for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAJZ5v0iUEMcMJ+Fkzdejr5r=hVTCJ4BVz9r5=01+rDt70=XrzA@mail.gmail.com>
References: <CAJZ5v0iUEMcMJ+Fkzdejr5r=hVTCJ4BVz9r5=01+rDt70=XrzA@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <CAJZ5v0iUEMcMJ+Fkzdejr5r=hVTCJ4BVz9r5=01+rDt70=XrzA@mail.gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git acpi-7.5-rc1
X-PR-Tracked-Commit-Id: 2e13bf5f7450a05370abd83c2518b83e6ff698b2
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f98eaedb6744f219df642469f4ff920f1e18b14a
Message-Id: <179789719571.470419.13597770091939048530.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 23:53:15 +0000
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, ACPI Devel Maling List <linux-acpi@vger.kernel.org>, Linux PM <linux-pm@vger.kernel.org>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 19 Dec 2026 00:48:48 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git acpi-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f98eaedb6744f219df642469f4ff920f1e18b14a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
