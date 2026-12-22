Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797898231;
	b=ZvqUeN38gpkExyHfLTwKuyXo753WHf/UMFFiOI+wHQcjUFklkv1Yra6C4aAtbj9Mo/ys
	 vSqJklM6Aux8oSlU1kSpophdkMMhWykpZYNM7kLAK86sIRJyJ9/juTStCVE7++lmr4zXD
	 RZ1EmR7+shG+7IdZvZdq0sau8CxHYVHMXHPrck2bdIyA6ohi1ZsIU9CpVRddR7IxTCNKZ
	 MLe0TT2MVZXP8325U7EGUk8yozhd6x0Lf2H0ZZp48qQZfIjHkD8a6fm1PuADF7oufIyEi
	 x76ccUb2tAjYpeysY86RoTrr2zkEn8QqyKJCVJY/YBRJLikLRKYk61c+W9bVKiI1ofw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898231;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=7++mNpMjT2sOpPe8OvMzILzcLW/x2rkP+fN9HlJuX9c=;
	b=UAcJKN0FptSevI/Ayv2pZy7yTlZXjfF5e+oAfW7kid+OTIx5KEdEy5jQw/e/lYJJDAEu
	 Nfu2A3WPU8fhLNA+jwIF1ejrnWQc9qe0gafMuKcMIKAYTGU562fNUougdMQSoAXqxIENs
	 qxDOEOHCTBmcbhzYY1lNv6WIDm7Je30/Iyk6EL6NqH7gJJDUIJhc+UrVnuMuXYuhJIB3j
	 wZCoQIyC7T6xj9sAOl+MDEJgL2uRAKzVLMbSNR3Kfg/GJfPZ4LARqRZzVcbB5WP5A/qvJ
	 emlbpMfqa9v1O8G1X3J+bugnH816Tu1PZtmz1f4krW57+PyrjJOB4mAHBND1I2VlVTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWldmV6H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63953606A31A;
	Tue, 22 Dec 2026 00:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWldmV6H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F7C91F000D9;
	Tue, 22 Dec 2026 00:10:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797898231;
	bh=7++mNpMjT2sOpPe8OvMzILzcLW/x2rkP+fN9HlJuX9c=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=GWldmV6H+irUGsDymJHtaUtteiq3oMJezkQHJfBy1MzK02MfOgZ3okYJw23zr+QwF
	 6bMlWufuyN3M+YFhTVamwPoL/HDkMfkdn0aRw2ptXyXy7fu7OpzXfdabS5VLDFuVrf
	 ifJz4N5bUIVeP+fioXSmzQQkMC61hXVd4DnAD9tzF/KKJq32ZeJqicXse2uAAPAOMe
	 G05syvN5fi85tT66ZkGyQhln+SfqWzVZU594+VMPeY49kztjHcQqqBQsfS9diKadEV
	 R5YkYamlNg11rpmHUb9pNTOmXxAeGkBYV9amR+n3f0lwh7l82ST3pfU/cxqw85Bu+6
	 oBhUrWUxAW4Hg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32B5F3808236;
	Tue, 22 Dec 2026 00:10:31 +0000 (UTC)
Subject: Re: [GIT PULL] power sequencing updates for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218082403.51208-1-bartosz.golaszewski@oss.qualcomm.com>
References: <20261218082403.51208-1-bartosz.golaszewski@oss.qualcomm.com>
X-PR-Tracked-List-Id: <linux-pm.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218082403.51208-1-bartosz.golaszewski@oss.qualcomm.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git pwrseq-updates-for-v7.5-rc1
X-PR-Tracked-Commit-Id: 11324f21602dea33522c34f8f69bbe2fffe3df6a
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: e6ef4610931b42385cb7466db37ab1ca98afbdad
Message-Id: <179789823000.487355.9481832210454339108.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 00:10:30 +0000
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, brgl@kernel.org, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 09:24:03 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git pwrseq-updates-for-v7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/e6ef4610931b42385cb7466db37ab1ca98afbdad

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
