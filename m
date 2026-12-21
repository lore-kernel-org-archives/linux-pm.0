Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861616;
	b=FPM9hMcEOE++NpVH6d2/cmpPEFJtNLKPRYTZgSN8gOFrOwUEvH++wUtW3ycbfYbdg/3q
	 wdNEhIwukcwodDLmclPkaguOuQcDeQPJbjQOdlkSeWHM+F/gx5mrSXydUYgO1YsDkiIEE
	 PZ0Zvm1RXoV/4g/YGdfBUrrpqzUEDcmxQ1vZ5rWDqf0ewYUL+vl9fjpRkok93vG3tPu/2
	 68RcR1d72p5oHKGB8U1/YxjRE/rWvySEFGqGvXyj0QddiYTU7ZYE2qyDuMRiHJ2W7RCY/
	 8YqZwSLfzeZU8Ea+newfc4WEYlwndBU5iDUgStmtVewjtF2j7+E8FhZ0OVzLW8UpU+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861616;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EZH5BScfdDfbh6yx4RatWu8TLwsl8vNQm2zjuXpxk4o=;
	b=pY3WDE4Qfuay8ysL3JHF06T4pCibBYEvdN3+46/5/kprkAv+0U/fbhnUdg+gOLnJ65HB
	 OgjMsQ0ji1asxdjaFyxViXsjeVQVkq3h88FyLBtZJgSwGEoJhmd4BvO/GMChwSdRPuvIx
	 aryjEzTuykbajWhu4gwHeXdNsnSQ/F613ytagFC54vOpaKlX2mWm+N2L4eaQHhnS0Cedr
	 0vU+tmoW5wOFv9p7rUwAMOBp/lsGsKJbcd567usoKpYMX6NFQ6+avbof6vXY1W9uYegBl
	 T3uLTVzUE3HTGIYNJnn0s7I2+rN7ygCj6Gq2S8CfypRaxniwGiF0e88R7E/asiK8r3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkwqjZrG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97BC3606A31A;
	Mon, 21 Dec 2026 14:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkwqjZrG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0490E1F000D9;
	Mon, 21 Dec 2026 14:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797861616;
	bh=EZH5BScfdDfbh6yx4RatWu8TLwsl8vNQm2zjuXpxk4o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CkwqjZrGH1UJEo56fP8rq8zjgN7ylhMYxwQQG+0aiZ0DhFTMixYb4USgrxP2PWKfP
	 Mvd7TmyGx5L/4E1lHyYr6UbCdFRylMxcLNl7Li3GW8RY6+ea6QwSySTHV0xdXjPu8W
	 qS/yDEOM+O+3HQSqZnzs4sOLMnB2oMnLtHtwOCDBoPSCNYBmluPnJu2bXlJ9fFNzy9
	 RAKVKtg+pjM/08riZrLYuZEmdzQdNfS1db7ivHyIHkuwJ9UBwKtxOGVxbYDcfwSBvG
	 h16ew9ERGGm6uaotkMV1D5yg1pXBgmfBuqQ8hNWokS6X9KZJg0qXAqEVjRy2Ib2vFp
	 xpN78P/WIYdiA==
Date: Mon, 21 Dec 2026 14:00:09 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Leo Yan <leo.yan@arm.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Frank Li <Frank.Li@nxp.com>, coresight@lists.linaro.org,
	Sudeep Holla <sudeep.holla@kernel.org>, regressions@lists.linux.dev,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>, James Clark <james.clark@linaro.org>,
	linux-pm@vger.kernel.org, Mike Leach <mike.leach@arm.com>,
	Christian Loehle <christian.loehle@arm.com>,
	linux-amarula@amarulasolutions.com, Peng Fan <peng.fan@nxp.com>,
	michael@amarulasolutions.com, Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawnguo@kernel.org>, devicetree@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] arm64: dts: imx8mp: Set arm,primecell-periphid in the
 ETM nodes
Message-ID: <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com>
 <20261221-new-sage-elephant-bdcd20@sudeepholla>
 <20261221115957.GQ7232@e132581.arm.com>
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
In-Reply-To: <20261221115957.GQ7232@e132581.arm.com>

On Mon, Dec 21, 2026 at 11:59:57AM +0000, Leo Yan wrote:
> On Mon, Dec 21, 2026 at 11:33:54AM +0000, Sudeep Holla wrote:
> 
> [...]
> 
> > > The change below uses a CPU hotplug callback to read the ID on that
> > > CPU, either at device registration or when the CPU comes online.
> > > Could you confirm if it can fix the issue?
> > > 
> > 
> > Well that is still not complete solution as we may need to take care of
> > the same in CPU suspend/resume path ?
> 
> If the CPU is already online, cpuhp_state_add_instance() runs the
> callback on that CPU. If the CPU is idle, it has to wake up to read
> the ID. So I don't see how the local read could race with CPU
> suspend or resume. Am I missing anything?
> 

OK, if it is always local read, then it should be fine. I was thinking if
there is any sysfs entry that can be force read on any CPUs.

> > Just disable coresight on this
> > platform or don't do power management. Looks like both are mutually
> > exclusive features on this platform(either because of h/w or f/w limitations)
> 
> It's common to enable both CoreSight and CPU PM.
> 

Understood, I was referring only this platform.

> The ETMv4 driver already reads the ETM registers on the local CPUs.
> CoreSight also has callbacks to save and restore context across CPU
> suspend and resume.
> 

Agreed.

> I think we can keep both features enabled if the AMBA bus driver
> also reads the ID on the associated CPU.
> 

Ideally, it should be just power domain needs to be turned on to read
those registers. We can't may AMBA peripheral ID register reads CPU
specific, that may need some new binding. As Suzuki points out, the cpu
property doesn't explicitly call this out today and (re)using that may
cause issues as it was never intended for that and we may break
compatibility if we try to use it now.

-- 
Regards,
Sudeep
