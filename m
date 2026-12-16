Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414687;
	b=4KMsoj+HIH6yjGJtZlRZdl0XxB8JOVR5/VJFT3eFluqeYKIl9iU2VC24QJX89s1K0Mwc
	 4k9d/3r5wZvWyi9jA56mrX6D1q2V0K5WTnZMSOX9Ba4BliC9DHy52LqjtYdqmKyR4QFLn
	 RtlKi7RRSRXJVLJGmccOLxP4DYqXOxxJN68u8OAWIIUkaZR3U5NDSplcK+WmwEXcojOYT
	 fV2zsd4hx9mE0WPsUslyTf079gtMtCp0oNTYX0v3BDPUqMfI/imwE/gVA7ZAJr7QJm6LY
	 RgQ0VyOFOXrZYamo6aMHcGzD+puVABJLKv7fDKksuuDwmOV7sMPt1IGajmLQd6XA9lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414687;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cl53hIxzmR758GQ6C8GeqPHktEpkQulxb9UvfnwG5jw=;
	b=HO3VNAxp8RlaqYSofxZFhFMdU6tYPkJBMi1Ru8LuAv4WGwFtinyyPKUY2FpkZ/ad5mNg
	 53BIpyVmGCTdgEh07VsxlZwBvbSlb56fj6cx3pF8NRxpG4au6hBKjUQ7MMeK9hHXudqEX
	 5VnzFH5obN887EnoLrMCuEksv3tPnpwpyupONJAz6DSTvR7aQvGF2Cqm4lNIGCPBdaiOB
	 lt+7zddp35cbjdubqnAIp9M9Hcy3nrNfnQZ3m+ePNG06qaOtlh5h7yvaHzpCEbxQFZkZO
	 J18cphcNZPi77fDh6QN9GYsyzd6fNafLEuRVeJLwE0600oYqVK8qIP+UV1KFd0+cl8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghAfdjnH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A4B606A31F;
	Wed, 16 Dec 2026 09:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghAfdjnH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 766F71F00936;
	Wed, 16 Dec 2026 09:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797414687;
	bh=cl53hIxzmR758GQ6C8GeqPHktEpkQulxb9UvfnwG5jw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ghAfdjnHcXyHBfKzp5pPLvpN89x98ROYhfylM0pBcoftm1w6UY42RAxRd7Aokibo8
	 IUQshRb1JvZH96vCSyERu8w4yhvT03iV3sxRhpjwXIptkLEVMrvMEwhe7WrrOq/k/7
	 vup0k/2VXCTaW3oR+I4SZsTuITKmpWncSmom/7r8hsaqOta6erjlwBl73RijD0qtjv
	 tRMihuCVZ8dgTRTOjCxumlTSxJQyTXD9GLBWpWEOhgkzBukLigGd8WmWmMxMaYvu1B
	 XC8fLIpTE3bSBYxqQ//OnCSFa5fgQIkiCumONMiTcEhvjQconn7DCf5d0ZRykjRbNc
	 teC18+hQpJPQQ==
Date: Wed, 16 Dec 2026 09:51:24 +0000
From: Yixun Lan <dlan@kernel.org>
To: Shuwei Wu <shuwei.wu@mailbox.org>
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Aurelien Jarno <aurelien@aurel32.net>, linux-pm@vger.kernel.org,
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev
Subject: Re: [PATCH 2/3] cpufreq: dt: Support initial OPP synchronization
Message-ID: <20261216095124-GKE253862@kernel.org>
References: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
 <20261215-k1-cpufreq-fix-v7-4-rc6-v1-2-a0a03cd70564@mailbox.org>
 <20261215221310-GKD253862@kernel.org>
 <DNLV12IRAWKF.37FCV2ALIY6K6@mailbox.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <DNLV12IRAWKF.37FCV2ALIY6K6@mailbox.org>

Hi Shuiwei,

On 12:08 Wed 16 Dec     , Shuwei Wu wrote:
> Hi Yixun,
> 
> Thanks for the feedback.
> 
> On Wed Dec 16, 2026 at 6:13 AM CST, Yixun Lan wrote:
> > Hi Shuwei,
> >
> > On 20:24 Tue 15 Dec     , Shuwei Wu wrote:
> >> Add a sync_initial_opp flag for platforms where multiple policies
> >
> > I'm just wondering if introducing the flag is really necessary?
> 
> As Viresh suggested earlier [1], I use the flag simply limited the
> change to K1, the only platform where multiple policies share
> a regulator.
> 
> [1] https://lore.kernel.org/spacemit/20261205195637.GA35858@air/T/#t
> 
> > If possible to do the sync on condition of a) multiple policies +
> > b) with shared regulator (probably doesn't hurt? even is false)
> 
> Syncing the initials OPPs on all platforms might be harmless, but it's
> unnecessary on other platforms and could have unintend side effects.
> 
..
> Dropping the flag is also an option.
> For example, we could add an OPP API to check whether two policies
> share a regulator, and use dev_pm_opp_sync to register their initial
> voltage constraints.
> 

I personally prefer to avoid introducing platform data if possible,
because that means new code neeed to be added if another platform
share same feature, but let's see if maintainer like this way or not..

I think you probably don't need to add another API to check, just
fold the logic into dev_pm_opp_sync(), adjust function name if necessary

-- 
Yixun Lan (dlan)
