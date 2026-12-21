Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897195;
	b=ZsR4pM0EC7JhAYG43BHVCPWCyN45VIVKpfjh9Q2oC8a3y/1nFnLmfFSTRm67xBYuU9lP
	 Xd6F3jv6gdGvEjtTqbGTFntEvzJAbciIkme6PZBZVjN7frDQO905Y0MdMCfmoWXm68J7g
	 ofh+7tnzNxx4LSQuUaztFBktR9nKYcg0TsHyqbO4hXxIv5I9KnV7w3wyeZAM0jHSxp6Cp
	 4OFuDNTdcFm4LnlQX0bko1fTJJZvfLZ3ZJKwPX7Jnmg5vUpaUYtT88hAbuaYCwVa2A5qy
	 O8XtEMzogA1Haxq9kTVkyGqkVBGPEh+pzjsV5+JbI3LXoc0p0+MtKg+xSNyqr+asb5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897195;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=36KwP1DIAoScTezXKUpKsTVRN3OGXmXo02rWOg7a5gY=;
	b=eP+s9xJBpuZqtjtn7baDi4lUzTmsI0kry9KZS1Xm6wWQYqYhjYPh+Kc2w9azwofDtXwv
	 +me14Ic4NCGmkt1HqlQ3E9+Pas3xXHSM3QuoArVpXQ0Zw3MRzAF7GoFKnwIHMSskBdqwT
	 nUjdIrFd7PG7TuYaWxixAzUOEO4kvgp2fR7n5kmZnD+1/sI7IG+QsD7ruDXbCJXsDtZ1O
	 1xSvGczS/esqthdCpQngDJZdjlM/pOIyHOToBCWQqASvdoy7fZ+hNg8GUT6ooQAJ3rMvj
	 QF/EJJOaD6Y8Zb+cnyGXVLLzzaWWi/T7TLZVCremJzJmB4HKR1cZNK/f/vbCjO9wtYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBw1iCrR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2361B606A333;
	Mon, 21 Dec 2026 23:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBw1iCrR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F04911F000DD;
	Mon, 21 Dec 2026 23:53:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897195;
	bh=36KwP1DIAoScTezXKUpKsTVRN3OGXmXo02rWOg7a5gY=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=nBw1iCrRK5mOiahCYf54tK04oNDa7vHCD+tqy4g1o5ce0PrkhAfOSgxm8eqkFBXfH
	 bLiIalyX5cKZF5c7ZSBFtojcfGvMSfMSIfxfPbEq9w0cCshL9wKHgVE7pLnJ+ArMsm
	 rDJfqKouWGcMkHoiu2r/ceQf+tkyVWimGFenJC2bRwc8siewIXHDkwsC1+6xNLs5VW
	 mgDW2N87faPqwpPRkAiXPZCjkb9eXBY9X/NRuT17uRzEksnnGGXm3Wrn3VaOc+T4R0
	 y4T52c/3fOPWkIyy33+Oc2cAwkETvZZrCEKWOlfy99kefV6oTj9mEEl/DqvgQ1p+XV
	 KzC4T4gJqZt/A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E47023808236;
	Mon, 21 Dec 2026 23:53:14 +0000 (UTC)
Subject: Re: [GIT PULL] Power management updates for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAJZ5v0j=O9PQ6hoGuan0XKVGPFP6dYZteuApVxPd8a5-RLomKg@mail.gmail.com>
References: <CAJZ5v0j=O9PQ6hoGuan0XKVGPFP6dYZteuApVxPd8a5-RLomKg@mail.gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <CAJZ5v0j=O9PQ6hoGuan0XKVGPFP6dYZteuApVxPd8a5-RLomKg@mail.gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git pm-7.5-rc1
X-PR-Tracked-Commit-Id: 62ffe2e4356a124332dc9a8abbab08a5b1459c04
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 0722df83ba31016ec6e0156c852a342a0b5991f6
Message-Id: <179789719353.470419.8419709152248633053.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 23:53:13 +0000
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Linux PM <linux-pm@vger.kernel.org>, ACPI Devel Maling List <linux-acpi@vger.kernel.org>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, Christian Loehle <christian.loehle@arm.com>, Mario Limonciello <superm1@kernel.org>, Shuah Khan <shuah@kernel.org>, "Chanwoo Choi (samsung.com)" <chanwoo@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 19 Dec 2026 00:46:37 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git pm-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/0722df83ba31016ec6e0156c852a342a0b5991f6

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
