Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831495;
	b=BVNoMyIX+kXxnyBExiJToekNS26Szu0pa6stKyvC54dZc0D/vb6omarL3Yk9/EqlVWak
	 cJ41MoeftUuzpIpjiQgSc8kk5wzMMuGmrRpwwpMUzKqUr4G0G6eoiHpzvvw0poF2/ixxi
	 ZpsdqE5JrZs7DyKBYYPXOc8xwYsTdk+8tVaiDQa3e38aHBmApClEGfLLP/+oPP2MnZ+vS
	 Yl2Uk2i8jsjTLInZH/vgAtQuM6RmG3QLHdPBjx6v49Z0bu9JNKw84dDx6IQ/2H0+AI1GD
	 fncbam2xhjrJsnJAVd/lGuSXdwzUfDV8XEGV4DqkORdQEtpvDBEzgXeOrDjmPDgswJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831495;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xgouMeGcuzTI+5d2dksJorddexNOCp0gPBnCuAs8md0=;
	b=c8vcsUs7NnwHDvlxoymklQ7qHj48mf8kPLe3vgqw3xkMAPJav42aXY1DRt738cpElBhW
	 fvcxHhbLTEv2PFT6xpqbKDLLlEw/ev4WN705jO+IIbJAkg7opHLBwBrBR9pNEZ7Blv5/6
	 uroJ2XTMCPJSJrVBGnztDVtEVPk2RSHihDAUaMjvoyxCyC6Q3F4OzxS/o/sU+CQvBDEXB
	 dC8vuq9gzl0m+FE+wXQ7l7Wmc0BT+CenYJLVVs6AaxnP8h7H8oM1h2f5zAzb0NUkY8SRP
	 cNfG51DvOuO+ZXn59llvi+EMWsGw5Dha7wqiJz4cI+KjtaQ5o2Ip2ekDqhbGPzHDs3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nF3Qf/LF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143FD606A32D;
	Wed,  9 Dec 2026 15:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nF3Qf/LF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 549CC1F00A13;
	Wed,  9 Dec 2026 15:51:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831494;
	bh=xgouMeGcuzTI+5d2dksJorddexNOCp0gPBnCuAs8md0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nF3Qf/LFW5LnAx5/uvDBJMdUOudBVrsdFgPugkw8xLyKPGBkLIHi2qGGq6hxserAO
	 7p8v3Tr7SWqI4fxjbwGN1LmpCmq9cxBoxA6/dd9m9YmbdgPNlG4bTZannU4159NRoY
	 6FNiKXHgmQiD065qJM2TdH3fPRK+GGRyZOu8MrQLFF9Nx5n+AlcRWKWIRCdKzBBduz
	 xcz9Z6PoXa3IP937EFgqLpBw2Sf9/t1VAQEWTb+zG997NffuGzcMyV305uaYNOAbDj
	 6wT5/ioiTeBuTXA0LjOIiWCjQwtKtNW9tZu2ssTsFzvgAHhigX4pS0pDYpWvLfO21K
	 nSqHBYqSlAukw==
Date: Wed, 9 Dec 2026 15:51:30 +0000
From: Lee Jones <lee@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>, mfd@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH v3] mfd/regulator: db8500-prcmu: Remove EPOD
 regulators
Message-ID: <20261209155130.GO12361@kernel.org>
References: <20261202-ux500-epod-regulator-removal-v3-1-9778bff59110@kernel.org>
 <179683092204.84586.11895971374255634255.b4-ty@b4>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179683092204.84586.11895971374255634255.b4-ty@b4>

On Wed, 09 Dec 2026, Lee Jones wrote:

> On Wed, 02 Dec 2026 11:05:19 +0100, Linus Walleij wrote:
> > Remove the obsolete DB8500 PRCMU regulator drivers.
> > 
> > Drop the regulator build hooks and the db8500-prcmu-regulators MFD
> > cell now that EPODs are power domains.
> 
> Applied, thanks!
> 
> [1/1] mfd/regulator: db8500-prcmu: Remove EPOD regulators
>       commit: cd78a5e6eac2b5aa356f67aa7a24bbad41ec44cb

Sent for build testing.  I'll send out a PR once complete.

Note to self: ib-mfd-regulator-ux500-7.5

-- 
Lee Jones
