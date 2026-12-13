Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129740;
	b=UdQCZWuW9ZPq9qORWlhReK7KjDHht0s8BEKkRo7aweS/4jLKeBLR6OVU8zbHObAbuDxH
	 aMUDiYBNpy4eCU/EogOWGF9g534MKK62+QOKQHy8Yxd9rmgDxavcoXUhYx7qmhZG8kN+W
	 M6TTiyQQwjj//h/9ZbInA+NC2bJNdxcoOB2a61kbGVU0egkuxs7+h2v/g1RdLYrfyH5BC
	 4u+lWDtY9wvJcDbLfFQmwE2d8ZPS5055hLkzBQMrtxy8Pj6SMV1XRW62CjhL1hPIGy7gG
	 EFTh2ceX/M9edKpVp0DRR5Dtpdk9Bz+tG4FPiCfQAV/qla8FaqUrIgF5hn/p6AGdnMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129740;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=ABlmwTkEGzIEMLpGiljrV1BcLRLDkbbzaai8sQ1Zyag=;
	b=Ig9g4Ck5dJDhprp2iGNF3gFpVzk95oe02I4WWYEdboa5BddyV5st3RtMbyf6+mY6tVxk
	 m5RJgsgHhDwQDElQ/EzG8vTTm2uwVgZuZzsDQSxCiiZJ/Fj+W6howHhGW4nPWDHW/4EJO
	 az6fgbd6OVO6qiWEgFDBBmB16QUbErghtPJXLvRgrMUtjAC3THjUyL2P/2sk9ReVDusqI
	 prS0tZQsv4kxLwsdHtARIiEUFbaIjoCWT+EDLiFnfRwKwgAfScYtDM2Ua5umtGrSaVWjU
	 xa7jQ0WyKDXpTLXKIt8k0pJmLAhS+eyrgy8S26x7y1AMwOvVqwKjr1gOvgZI4YhQPlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQ6BL+f1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C322606A31D;
	Sun, 13 Dec 2026 02:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQ6BL+f1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF7791F00936;
	Sun, 13 Dec 2026 02:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797129739;
	bh=ABlmwTkEGzIEMLpGiljrV1BcLRLDkbbzaai8sQ1Zyag=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=fQ6BL+f1lJQ3y+zBqG9WeQOVXs47KjyTJlnrxWpzJwGCGLFm5HkGkTMAKBMXpYsbv
	 s8LTRHGiO0MJFgK+oZ7IFeVV6UI3TJNIDjoG6mEC9S3RxBFaS1lozOf8SUJ3unRWx+
	 iUUsFC2iqXoJzDqeOvXwpU/YSOxe4NoNNdiP0dbSA0diTT53UXcF4ikLPrn2KpMmVV
	 sWdH2xMemdpPmcjlL1TlUxiAjoub5Q9YLcpNLk0MKHbIygc1MdjcRbiyZ9IZZbAsi7
	 iadYjSXud0uiixiqADsjF81NR4VQj9wUIRvzqyNx3WhVrSGNcpl0muDsLNawU1EcO9
	 EnxOnsQT1y3Tw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3DB73808236;
	Sun, 13 Dec 2026 02:42:19 +0000 (UTC)
Subject: Re: [GIT PULL] power-supply fixes for 7.4
From: pr-tracker-bot@kernel.org
In-Reply-To: <ax2lvDmmU2urQyIV@saturn>
References: <ax2lvDmmU2urQyIV@saturn>
X-PR-Tracked-List-Id: <linux-pm.vger.kernel.org>
X-PR-Tracked-Message-Id: <ax2lvDmmU2urQyIV@saturn>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/sre/linux-power-supply.git tags/for-v7.4-rc
X-PR-Tracked-Commit-Id: ae66bd41b86fd8f69950054d5de8c721550161da
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: e910bdd446db9cc35a444ecfd0f288fb66ea5b0f
Message-Id: <179712973856.1597911.3243188303486612925.pr-tracker-bot@kernel.org>
Date: Sun, 13 Dec 2026 02:42:18 +0000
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

The pull request you sent on Sat, 12 Dec 2026 20:52:06 +0100:

> https://git.kernel.org/pub/scm/linux/kernel/git/sre/linux-power-supply.git tags/for-v7.4-rc

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/e910bdd446db9cc35a444ecfd0f288fb66ea5b0f

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
