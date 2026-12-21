Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870304;
	b=m7fhJqIUs4Kcb80vf21gcXEtBZXGiSm3j/nb8tVdH/+rBg8QQYN58qE6VEllKAGKUlxo
	 L3bYq4Q4E6R2QYqcI6u3aXJKPOOYjVkQ0XDprNhoeOinPiTnvaTh94fOBh92VJInTeklG
	 w0PBgi8enP7+EWQY3OqXRK6X+pgsB8k1uuXABx07tOoFqilNcRDsT73HQS8qJQJy6Kdz7
	 GJlN0C/dWa6nWJWWmyAIw212EykvsQJDk0x02WcYn09LKpdb7iJv7eDoxckE3QBNluNdX
	 Zn9EGCyf98KHpReZX2qnnSRNgm38seTYkrRVG2y5UfzmN4bY35QpKWQyON4ql8Xm4Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870304;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=U3k2RhJCjiAkgUL2FMYlm+o0o+PLKXgYJz1NCC1YmU8=;
	b=HBkUANL/fXK2gvkCx4xIYYkNxYAijsD1BY/MCU3erzIDTfQMnY5WRUqQwcsFFJ2XeZNR
	 TnPdFgOMi6O26aTCrVlDaoBn6MbvA+3CbPm7PA30e0L4cfNDhrNG8/jD6lvO+36+eLJ8z
	 cYV0foe11wLtl5fDyXip+59YNRooJMsfylg6Ly6SjS/iy2B3wXMPzOeRgqnInqQD3q1fp
	 X9IPgSJ211wAoXzfyIn/+bCxSen7JuxJ+F9bLXvSBqAgM6pr6o48ng0WBGT2Hreff5401
	 TX21jmGnNbW4YwkU8NFeBaU0n8SHy17/RqkqNqGLiluWfEuI9Khf5u3Zbnoo/f+e1ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXLnX1nl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F333606A31A;
	Mon, 21 Dec 2026 16:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXLnX1nl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1B551F000D9;
	Mon, 21 Dec 2026 16:24:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797870304;
	bh=U3k2RhJCjiAkgUL2FMYlm+o0o+PLKXgYJz1NCC1YmU8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QXLnX1nl+z6fanvm7FM2Z3ayagubaH9oODq6T1Gnusk2+InVqm431L8jmOnAEbNoN
	 R/pB5yZzX4FL3DKgtvc+E1MAQbd6uuF4pfsovD5hgbHGOsGPv2rLQx1d8TmG9xd9Og
	 t81EcXsIpRxyKvAxXE6FDgP0RoNCapAfuO0dyFMJIaiuqWt/x4vAw3+FHyKFC4Cdxz
	 1DnVQ7d8/szn3naE2JZH0y22CQOt0k4pJk6Qee8wg4RpCQiymDdYmfCNK0dvhUFOcu
	 zFpvDlfv4rDtOvgZdcFc1kXyvZB9fv7O8M5nLUQASshZDQkV/+OdaFSTNAJfFaQFdk
	 EKgsCdSFcSUfA==
Date: Mon, 21 Dec 2026 16:24:57 +0000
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
Message-ID: <20261221-agama-of-sufficient-wind-a4c69e@sudeepholla>
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com>
 <20261221-new-sage-elephant-bdcd20@sudeepholla>
 <20261221115957.GQ7232@e132581.arm.com>
 <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
 <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com>
 <20261221161135.GS7232@e132581.arm.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221161135.GS7232@e132581.arm.com>

On Mon, Dec 21, 2026 at 04:11:35PM +0000, Leo Yan wrote:
> On Mon, Dec 21, 2026 at 03:31:00PM +0100, Dario Binacchi wrote:
> 
> [...]
> 
> > > Ideally, it should be just power domain needs to be turned on to read
> > > those registers.
> > 
> > That matches what I see. The ETM nodes of imx8mp.dtsi have no
> > power-domains property today.
> 
> Commit 9e8dff8e0978 ("pmdomain: core: Allow a non-CPU device in a
> CPU PM domain to do power on") allows genpd to wake an idle CPU to
> power on a domain it shares with another device. The Linux PSCI
> idle driver uses genpd to coordinate CPU idle states only in
> OS-initiated (OSI) mode.
> 

Even on OSI mode, I do remember some SoC was trying to handle this
in coresight even though the platform uses OSI. So I am not 100% sure
of the above is something well tested and known to work. Happy to hear
otherwise.

> For platform-coordinated (PC) mode, the PSCI specification
> (DEN0022F.b, section 4.2.3.1) states, "In this mode, the PSCI
> implementation is responsible for coordinating power states."
> 
> I assume the i.MX8MP uses PSCI PC mode. Its DT describes no PSCI
> power domains, so adding the "power-domains" property to the ETM
> nodes alone wouldn't allow genpd to wake CPU0 for the ID read.
> 

Indeed. I am bit confused if the problem is just that the CPUs are in
deeper idle state here or is it that CPUs are not yet powered up. I assume
former as the commit mentioned above just allows CPUs to enter idle
much early now. So, I am confused as why the issue wasn't present before ?

> Given that we're still some way from supporting power domain
> control in PSCI PC mode, we could revert commit 65705b18162b
> ("cpuidle: psci: Move initialization a bit earlier in the boot
> sequence"), although this might delay probing on OSI platforms.
> Another option is to use subsys_initcall() only when OSI is
> enabled and device_initcall() otherwise.
> 

initcall re-ordering will always comeback and bite us 🙁.

-- 
Regards,
Sudeep
