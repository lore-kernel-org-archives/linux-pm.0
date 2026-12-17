Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529300;
	b=c5zzkSfmzQYD+Q8kJlnaQjis0rjvRrUGTIJRqwquZe7YhDqSn4lNHHJlOLxqr36F9tFt
	 hMAUuwFb3mBz8be9DGOS5jTavf7eGcf3rEg4hi3Od+Y/AimcpIMWfseR9ZFk3ar7beXZz
	 i/2/vHvriAuK/7x60oiApurg0QIKmOYQ5fp9P1BCCqk7dLqV4uyYVOJKXoBzCG/MIxGvs
	 jRK/n/2LJHreEhPAfumckZvDV/dUiltBxE8YHgnunCUepymMKpmG3waKn3eSTZwIHwha0
	 fdxE5zRpICnkU+ItOMqjrl9VngJH4+hB0Et/3IM3FMfYbeW2bw4cPCjAn0+HsDaPJSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529300;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=pcbPrMU7Ha0eFR/qwXCMrQvNs+kXz5iExd+8oQBRnws=;
	b=Tx6OyxVm8cW9BCyXzlwDCRt7wfVkYUsPVPmw7BP5CueyR3fYqSBte0Nv44OxCR/ZKviy
	 pQ8QQzNPYb9xCowe1SB1bhLe9vbelDcHnzhdAcS2Iy1xQDnLKKtQoCsmG/rkFfJxsr6oI
	 DjH5PQ27anQz14dPXcfoSCLsZI4X1tCSbHriNyFAY2O4ucayjXNOShjI1Wz/cXUutDE/d
	 tMo8Cviyr6U1n04r2ZVmxUvp7at2n6EbvfOMdueAgeqSwnEkMo+bXvlCLjn1GJbtvI+ZH
	 Ju0lRB0fZlFLuyvpDApMyBRjTAQ5Bkhh4iJ9A/qZZxgj1disWwBEd9GSeHBGNUO1TFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ms6CnglR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23ED0606A334;
	Thu, 17 Dec 2026 17:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ms6CnglR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00D9A1F000D9;
	Thu, 17 Dec 2026 17:41:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529300;
	bh=pcbPrMU7Ha0eFR/qwXCMrQvNs+kXz5iExd+8oQBRnws=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Ms6CnglR18yGIbCodD83XXOm4C8++ReMw0x1mMp4srzwubMgUsNJxTTJbuOUBR2rE
	 gNOnzGev++1zjjbtn5NIdr7feJSxyVuMz/E3f3Lm0uxXgHjDBxGQVeBc+JEPZ3GUkE
	 0ro3YMZGMQzXwkS7pK2bsces8fQmxDFkh39kvbr/LCldobMDzWElvhmoO1a01dqF3J
	 hoJsiF3mhQtMBBKT3QgfOxSwysixpIRCCX5Z3rk1QbNiZ5oTHaxS6bSmYCrOL7IVJB
	 6HYZJdu8Sce11aYFHoVleJ8753S7i7AbPEB+mtNjTO6C7UzYkcF4nHWYTrbTFYMdw8
	 4E8UKglpuVbVg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9E5A380823D;
	Thu, 17 Dec 2026 17:41:39 +0000 (UTC)
Subject: Re: [GIT PULL] pmdomain fixes for v7.4-rc8
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261217121333.193026-1-ulf.hansson@oss.qualcomm.com>
References: <20261217121333.193026-1-ulf.hansson@oss.qualcomm.com>
X-PR-Tracked-List-Id: <linux-pm.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261217121333.193026-1-ulf.hansson@oss.qualcomm.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git tags/pmdomain-v7.4-rc7
X-PR-Tracked-Commit-Id: b04f713a9e00297db9f43b9714a3e5f9789d0033
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c562ba94045a68f8f6040d86f37c1a86e956df89
Message-Id: <179752929863.588269.16150468057650382819.pr-tracker-bot@kernel.org>
Date: Thu, 17 Dec 2026 17:41:38 +0000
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

The pull request you sent on Thu, 17 Dec 2026 13:13:33 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git tags/pmdomain-v7.4-rc7

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/c562ba94045a68f8f6040d86f37c1a86e956df89

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
