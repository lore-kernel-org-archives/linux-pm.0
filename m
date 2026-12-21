Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897199;
	b=l9Lb1Xav9fFQLrFMsggz39YYfvFhHDShOyZA+VslBa5rZ+J2+b8eb4QvmiwDw3VOHR7k
	 S3F6kAP4a4oNcclPHcF/oTxI2OGJaIf/ckdPIYXBjf4ct69j+h4FU0pwffoFm4F604sOL
	 xpEMEsmW8dNmLGFBurB07l9rM8w4nbodzwwRtLyPhoGOkZtSKmO8u+fdTieALA3GaSXgl
	 Q2E3bgtb1hM/uIiBUCI/2CNmX30fJSJnBvit7GIzJuHWWqZnSNhI/IrTUzLRs/OngUa2L
	 33q/neYx27xpt7t9UKFWhFZYAlf3oSqiWn5qb9VURiHboKW26m7QB7xWIQyair0ox7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897199;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=7q4T4AWiqD6aEWpN+ZtwwnaahCHODlsuZQ3ulDY0ifQ=;
	b=nExAJmg1LsB16YokV6UMw6NP3FazSOngUWEKbCsm9ZnRJjKUowcHyEzgaYfTGDM4adlV
	 MF+KPUiUWlvyif8ECbelQTMPlFGZpXOy+0Udwn6XP/dBpq4c/RouUE6rTH57EXvLPhozP
	 z+geMbztv752D4Kt0HMemdZPL+SHKojWuNiWOzvUIJVY9JJJQQ5QTjHDQ/RjAnfEbHHGC
	 WEUAhux6QPfjgyDPEGQruBtzV9kwCWrUv8PHcWvCDvUplL8HvphjzEVsz4hb4T3ON/cP9
	 w2XtQzn1yxs59Ypu8kpjvW80fOiWO+O4xD9I0/ydSDQYAUFT2t9AvTZg8ND1u+ZFfuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8Si0gIu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2106606A684;
	Mon, 21 Dec 2026 23:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8Si0gIu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E59B1F000E8;
	Mon, 21 Dec 2026 23:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897199;
	bh=7q4T4AWiqD6aEWpN+ZtwwnaahCHODlsuZQ3ulDY0ifQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Y8Si0gIu2bysS5JUs24dVye9z6NJ3F4gJmfyLFXRCUS1pSbl2Bdum264H5SA6RpXk
	 zd56etvxq5CRzeJ74loEwWXJWyVKwe64Lg2sJ1HVQqqbXmSDQ1QlO3cfRjerFi7DBH
	 xM1NdU9tjKoforP4PadFaP3mMSDmAf2ouXmwq+W5V/XFXdi8Dbvp8Ay8DMOlSqF0Ty
	 0B0GvP9W8w2F8xdrmcVyuVvTIg9YL3ahIaNiCO/WX/KbnFuv60yWSxO4QobQAp4PTj
	 PKlJnRxGuCNFzdgwAVBhEvxbpMp1GV3KJ3Xp4gTe95n7qP8YQxrubTDtPZ5s4EzVF/
	 EyTNRmjG9FiMg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 70F9F3808236;
	Mon, 21 Dec 2026 23:53:19 +0000 (UTC)
Subject: Re: [GIT PULL] Thermal control updates for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAJZ5v0gD31cgcbQJtQSoBDD8JyzMmB5xUygzBWZ7OGt4m3f_yw@mail.gmail.com>
References: <CAJZ5v0gD31cgcbQJtQSoBDD8JyzMmB5xUygzBWZ7OGt4m3f_yw@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <CAJZ5v0gD31cgcbQJtQSoBDD8JyzMmB5xUygzBWZ7OGt4m3f_yw@mail.gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git thermal-7.5-rc1
X-PR-Tracked-Commit-Id: d07087a96e3c6b823f7257ab162401fba4537682
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: ad41ef5c615f828b232e2b45c538838f439b854d
Message-Id: <179789719798.470419.1082075580280823263.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 23:53:17 +0000
To: =?UTF-8?Q?Rafa=C5=82_Wysocki?= <rjwysocki@gmail.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Linux PM <linux-pm@vger.kernel.org>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Lukasz Luba <lukasz.luba@arm.com>, Daniel Lezcano <daniel.lezcano@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 19 Dec 2026 00:51:11 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git thermal-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/ad41ef5c615f828b232e2b45c538838f439b854d

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
