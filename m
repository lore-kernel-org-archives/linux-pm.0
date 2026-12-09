Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833447;
	b=Cb335eUdwk/BN2pXSD01EEKrxrgruPZGYiEUK6kD6Uk4odimn/PV3a6hkzP8uQhWLD7I
	 DD1SS/zce3apum5gQP4tHedHPO2iNe8jgVAiue2lhpluIWZBTYG+t7mHb7NXUXdDEpKn8
	 Hi5SgmCERpL9t5pC/IsUMbYBDmb2fzwgyADyFB3lF7NrGjHEzsr5USZOAFZRG/K746H6z
	 C4apDUpayPqPvQmoOZ1XZk3qDZMMDn/MovCeDXCabO4kwPgBpwlKjC+HtsHSKAvjNPC9c
	 tMe35oQWGmftbljM3HBcR3yJ6YoUjX2ajeWjpHn80bkifQ5Ra818j45YHX5vs3CFi6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833447;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bWOF+gqKAw9UEBJma7QsIx0pQihBOSVcWW3nh35Vpwo=;
	b=boPPdthLRWUFdKLJuNGc4P9Vcnt7E1zo7RfYV8xQnX2R5Gn3SnVGQVNTzEjVdNbph6Ju
	 H7/Z9F9i0JN0NOn8K61VlsjSzUunv5V0G6uJe/FqAXXceSUf9MVUIk0IYvmYSYidWlMyL
	 Nu0V573trajLqaLefob3lcx099xwbfsFO1I7A3/hs9Tq4Va2GacIP1t0cIY/ATiiUVuSh
	 +hfPQc2PSmhs7G5KaL9Iht9fsm7W0jJ3e+xKkQ+nUViA0p9gBKpOSVueB0iJ5nuuY4tn+
	 rrJ19wVfywb3XntxORim/qYMNw3oE0MgLSrOQ8eFe7DeXMPuXnu1ajaPHo2ou64dn+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVVuqSmj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F986606A680;
	Wed,  9 Dec 2026 16:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVVuqSmj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 196EA1F00A15;
	Wed,  9 Dec 2026 16:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833447;
	bh=bWOF+gqKAw9UEBJma7QsIx0pQihBOSVcWW3nh35Vpwo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oVVuqSmjZ3qAGQkwYZAcXEWpbuEFXvz+4551/yBQT63iv38Rt4E8mR5+qauhxxwYn
	 UqnZiAg53EAKjDI3nilg1p1x9Q4nehNTAEj7ylsQKBEAg3TbtOn/9BHnmJ9Q1ESYTH
	 JBK92W+d4rhb34xbDc0cuEeo2a1diEMdGSVO0rEyMg3bD5nsrLAFX+Ul/NR8rknHg0
	 yMBetsBWYjJKyn+hAgG5oaC3dbQfpYswlpDgjOhP1H0287qdLJvytuGrgniLOID4/x
	 4zqb+/gDIBzzJtBb8XjisXouRTHv0qTBLAqbcFoNX5Y71+Lv2mTZ25fu68ni17wtit
	 uzqMYLhhEYf9g==
Date: Wed, 9 Dec 2026 16:23:59 +0000
From: Lee Jones <lee@kernel.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?iso-8859-1?Q?Rafal_Milecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, Ulf Hansson <ulfh@kernel.org>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	Linus Walleij <linusw@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org,
	linux-hwmon@vger.kernel.org, linux-pm@vger.kernel.org,
	Brian Masney <masneyb@kernel.org>
Subject: Re: [PATCH v6 0/6] BCMBCA PMB power, clock, reset and hardware
 monitoring support
Message-ID: <20261209162359.GP12361@kernel.org>
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
 <179683320689.90236.9542022765678895560.b4-ty@b4>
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
In-Reply-To: <179683320689.90236.9542022765678895560.b4-ty@b4>

On Wed, 09 Dec 2026, Lee Jones wrote:

> On Sun, 22 Nov 2026 21:32:25 +0100, Linus Walleij wrote:
> > This is another of these big upfront design binding and driver hoards
> > that is the consequence of adding new SoC support.
> > 
> > My stake is to be able to boot and test a full featured Cortex-A7
> > system and the BCM6846 XG6846B is one such system on my desk.
> > 
> > It's been cooking for a while in various prototype forms.
> > 
> > [...]
> 
> Applied, thanks!
> 
> [1/6] dt-bindings: mfd: Describe the BCM6846 PMC complex
>       commit: d26e66e5b7d3fa7bd30e260d412403398d6d4cf0
> [2/6] mfd: bcmbca-pmb: Add a shared BCMBCA PMC3 PMB transport
>       commit: c18d82452f2d36cdc1b2a5e42455f4b3862bc36b
> [3/6] pmdomain: bcm: Add BCMBCA PMB power domains
>       commit: 5c9ef8259a920f6eb202635f35afbf33dc108bd8
> [4/6] reset: Add BCMBCA block resets through the PMB
>       commit: cc44d6ff598735aea99d210b69c592798b27e4bf
> [5/6] clk: bcm: Add BCMBCA PMB clocks
>       commit: df90afa04a10eb8b2a0e89b12c8a158af0e53094
> [6/6] hwmon: Add Broadcom PMB PVTMON monitoring
>       commit: 4efdb1cfdcac615db6f06325aa37a0a8fda4dcb6

Sent for build testing.  When all is clear, I'll send out the PR.

Note to self: ib-mfd-clk-hwmon-pmdomain-reset-7.5

-- 
Lee Jones
