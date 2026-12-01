Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147940;
	b=2wBnUv2L5CFq3qE8dP/uZfw7YWnrMSnlTgTcyFnV9VMsrvqnM6NhT7mmyFWK9Hi5oN2s
	 PmoKxnb+wVSuqf4L6u+ejidkZUe2G4aKY+QM9nIkC6/YTUN2wbTfsh/DQjmY2N3BZMtQn
	 XzQE4Oqaj12IT9TXl81KhSy7CjNjbRUyeToa3ePHGrOIs6g3NtQY/YaGYnKWI73t84Gae
	 LwYEefD9ZOjXk3XjvtzOTRQ/iku2M2gTrTJq0ygJYR4fziwP3UjhqBfQuQahJL4yQKOGe
	 28L0uKpg6HANiyX66zXXIWvcFF5Tuwdet3r8t8BCp7SlAg0urXQ4ta1IC5IS9I7xcOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147940;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=mpQXxJ6ZSmaDFxMZuJLqJTKDXK8PVgpcqUigngs5ilk=;
	b=I+7i4zZRmyDUH9XwrTFGjk8xtOlCNXaFDfvcwShIBfYRpIHjbOf3ThIr1ITnwTmODz2+
	 WNAMQXI7QQlSJDyfD7PlRoRMcbLgHoN+cxwchNtvnX5xmxSSUT1X3LPoONOQiKfq/4wmd
	 /agy9+TkDnISZI0SM+WCRPIEr1XRJVJ2H+YQJvUvCDi/7Xr833vRo+5PxVwm5NAuPu1TQ
	 u02vJlHOps1EzkXf+JPaRzOCoZokZ/zvxPXxTwxQ5zoVZ/fBQ8VuSTSlwuJFyvtcpUnzv
	 dYwYwJzEaeJRCFoPSwftOHtoWOL56sdIyAsyqkNUPkMut76BiPNMsPP5ZTlvH3Wu3UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FcXnduiD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A34606A31A;
	Tue,  1 Dec 2026 17:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FcXnduiD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4128C1F000C1;
	Tue,  1 Dec 2026 17:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796147940;
	bh=mpQXxJ6ZSmaDFxMZuJLqJTKDXK8PVgpcqUigngs5ilk=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=FcXnduiD/BExYmccYX7hIyU3eBhc66U4fC52wT6imsKXpuhO/n5opfu4M/2gBxRTB
	 +P/hgGyEs9kXLFLZWlCGmpFImFX9q2fXhRzBF2sLGJGrkb+nkh6zNNUILFAa30LIqv
	 km27CNeFmheCxZrRDZgmEipuqceYf42mGwvmogPdMLDPTUfEmSmRCrUykoFcgIxQaf
	 KXTHFSK8WSR4r4oPPEdlC8qytvNhkR29AjsBkvX+kMrhBOQeAYbqV+ZXnePnc91RAd
	 uheXSGcdmPit3sA1+U+kJ8rU2feXJYjsgJKzHaw+W4cN6iVg5RZUATRRWmqHv4G+m2
	 amMjE5Bu+5JDQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 348EE380821E;
	Tue,  1 Dec 2026 17:59:00 +0000 (UTC)
Subject: Re: [GIT PULL] pmdomain/cpuidle-psci fixes for v7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAPx+jO9_jWqFA3nnA++faQQL2Aer1K9QmiTgU-8moZptdDLU2Q@mail.gmail.com>
References: <CAPx+jO9_jWqFA3nnA++faQQL2Aer1K9QmiTgU-8moZptdDLU2Q@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-arm-kernel.lists.infradead.org>
X-PR-Tracked-Message-Id: <CAPx+jO9_jWqFA3nnA++faQQL2Aer1K9QmiTgU-8moZptdDLU2Q@mail.gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git tags/pmdomain-v7.4-rc2
X-PR-Tracked-Commit-Id: 249b101e717607a60904d46101916133997e3ceb
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 1ec0c4729b0d5827e0f1049295333cd07d8bf968
Message-Id: <179614793874.911788.2206104062620692078.pr-tracker-bot@kernel.org>
Date: Tue, 01 Dec 2026 17:58:58 +0000
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Linus <torvalds@linux-foundation.org>, Linux PM <linux-pm@vger.kernel.org>, "open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, Ulf Hansson <ulf.hansson@oss.qualcomm.com>, "moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 1 Dec 2026 16:48:22 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git tags/pmdomain-v7.4-rc2

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/1ec0c4729b0d5827e0f1049295333cd07d8bf968

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
