Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852841;
	b=Q7bUP/uc9eTOFRxWbOTVmu8q6Ix6WuOJSRBO8T7wZI7cdEGWFjeuin3zxluEfg4Fhqw+
	 pO2GiM1zA5/QkQtdStCqDS5vQJyyEPhgPvMFVcZ/GwlkduAvuIPZSQmT2McDodRtrHRAl
	 mrVNC54hlRLrq1gLXaC32/ygc+Xn1+7LeGm8WvNarfVH52cxREjElvytzz+6jpJdlrIN3
	 XO5caJQliEkYpajfOsrl3quLC2pN0R6O77lKfo6PtHJ1R6C20Y2oEyOAsgnlbEX63aQLS
	 cX1GGY7O7SIbMYTJ4tZ2vTguXjqNSXjYtuzPhBsuA7Vq5xQx+xUABE4CzIiJMab3hxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852841;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AOvEKSb025A3xJPrygPZyDY98x1MewyaLym6B1oqwlU=;
	b=bV3oKp9cqdbwmLaIAwiZhwl/8GFoA4aaDjOvWc4CrAvHwFpXxbNaRylqocAZVQnpHFVN
	 gYD2wJZcBilwVix+GZm4BARqoPKDypIUJtOPbpLgs8mEyHaQJwvhgNEY2kJAcHs5t0WsK
	 O+CYtxUoBxliIAtA9D8KkQoQ5Ve5vSoxZ4HPpX13owwoEq3xC7sesoOtJUl6e8b4/63aU
	 aEPNJeGl5vaku62l01wjzkGCIjnA3emQs8BJ6GRk/B67rClY/9VUlfHxsGi7xKuIqq/Sx
	 aLvw90hqBC4HCzHi61BHITZ4ZxK2jC0+6D/r1FRCcGqzTDjP1N9Ugw5KC/0Pf41JETw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFTUQQrY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B21606A684;
	Mon, 21 Dec 2026 11:34:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFTUQQrY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5F4F1F008B3;
	Mon, 21 Dec 2026 11:33:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797852841;
	bh=AOvEKSb025A3xJPrygPZyDY98x1MewyaLym6B1oqwlU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dFTUQQrYtOXwheP+FORqaX1bYPZ0FF/ZPfHQFW0XHxefbNZDTtpH4SojdfAa6p2bF
	 QTWfFU7MlDgJ4/czPc8ALMbBZUJJ+ATpvvkGt8JuY5yQUhIzeJrS3jUsgmXgnAlon+
	 120BJedUxXIzxYkyC1e3VRaSIXs9ZIyrJYJS/0cpR4s78fB5vi9ga2M4RIjtL0x98e
	 4gYWyI5wwnJu8W2iWDNBBbDyf1BgzuBMu2I7m+fB7d0WnbQQibT1+0vqwaBe88wKld
	 QPTgFEBY1E0q4+M+xP8kjA6JjSrpf3jYi67q0JAihglbhW8DQaGvg3LjMBl2eMvCyU
	 nnAPnLnG0L9pg==
Date: Mon, 21 Dec 2026 11:33:54 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Leo Yan <leo.yan@arm.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Frank Li <Frank.Li@nxp.com>, coresight@lists.linaro.org,
	regressions@lists.linux.dev, Sudeep Holla <sudeep.holla@kernel.org>,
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
Message-ID: <20261221-new-sage-elephant-bdcd20@sudeepholla>
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com>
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
In-Reply-To: <20261221101846.GO7232@e132581.arm.com>

On Mon, Dec 21, 2026 at 10:18:46AM +0000, Leo Yan wrote:
> Hi Dario,
> 
> On Sat, Dec 19, 2026 at 08:50:48AM +0100, Dario Binacchi wrote:
> > With CPU0 powered down, a read of the peripheral ID registers of the
> > ETMs blocks until CPU0 is powered up again.
> > 
> > Since commit 65705b18162b ("cpuidle: psci: Move initialization a bit
> > earlier in the boot sequence") CPU0 may already be in cpu-pd-wait when
> > the AMBA bus reads them. The boot then stalls or hangs until the
> > watchdog resets the board.
> 
> Thanks for tracking this down.
> 
> > Provide the peripheral ID in the device tree, as it was before commit
> > ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm
> > nodes"), so that the registers are no longer read at boot.
> 
> Restoring arm,primecell-periphid would avoid the read. Could we handle
> this in the AMBA bus driver so the fix also works with existing DTBs?
> 
> On i.MX8MP, the ETM nodes have a "cpu" phandle but no "power-domains"
> property. AMBA enables apb_pclk, but that alone doesn't keep the
> associated CPU awake.
> 
> The change below uses a CPU hotplug callback to read the ID on that
> CPU, either at device registration or when the CPU comes online.
> Could you confirm if it can fix the issue?
> 

Well that is still not complete solution as we may need to take care of
the same in CPU suspend/resume path ? Just disable coresight on this
platform or don't do power management. Looks like both are mutually
exclusive features on this platform(either because of h/w or f/w limitations)

-- 
Regards,
Sudeep
