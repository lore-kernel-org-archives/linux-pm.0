Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870800;
	b=y7mHeOB/b9l74MumwoiiNrV02zNs27inChASB5aQrwag3nf0/N/PwN0wGH5s/sh/rujG
	 yC2Q3rIWgMqbFBWdsAUBwpdOoJE2zl+YsD/GpCRNjkvO/SGYuXhxB6gPyIKa1sEEKI72l
	 3XGe/Twi97P85MDVRxdwrg1agYz2p4XhUsP/ynS+Ya8XvTovVY4VmjLR0T6SwXk/Vcehy
	 xbfY6y2wN04ttOZ3f89MvNxJAiSgBOaDKmTEI+awIdEmg2ukXcEivOl0ZCEG+cDTyCad7
	 srjlLthwLj9F0NAOM8OQhQkdA5olwnoMcIz82yebIFVWQmbUzQSqUFhrqWAsvjbtvgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870800;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=JqKft5ZGbxN/R1jr+6ecIlyeiINb3TX1ercdrc58emA=;
	b=zX3VqcU0PfsbNU0nYO2nr1OZZXqkLB+fzsUIINivLFOAB+/XEMEh+GjqPuq9v5je7G9Z
	 uKceQKeUo92ZyzFIz7AA49uQHBxh3eg9xYQ928Tgz7+vMfTjxctZeZ03tk3daysLI9jF3
	 YkP/8r4vq98E/Di+Lv4Gdx2AMSZ4voHWB1PWka8pxGDmACyaZccDeD4plNOLnR0WGvcwj
	 0QjRbxMxi8CQmetFK9LSm95TpC8ubJuhVGQl+smw+KDGf0CF2Uxp3c853wH0FBoG58a3Q
	 L3xAagoj2RGAyNHnzn0h9qH6W0yu8AefkPGL0ODVFqx1Xwr+EAOanOx5u1VGl2HYF4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvFhqGSh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144F5606A31A;
	Mon, 21 Dec 2026 16:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvFhqGSh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 904CD1F000D9;
	Mon, 21 Dec 2026 16:33:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797870799;
	bh=JqKft5ZGbxN/R1jr+6ecIlyeiINb3TX1ercdrc58emA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OvFhqGSh8c5klauxlxcO7S7DrrbnC9gXXjnti5wvbfjAhEo0d0+H75q/kfBWLEaDJ
	 eVHYIIrlOWtlpJnNye62RA0fanLj8+dOrAagUNRacrKk7ObpqF1zdQBLNxCkhDLezZ
	 iXfDjGKh2rRzby5zBqvM1ebeTIaBuuH8umGV6eI9+YxInlQrWgSugvf75AElnLqWCK
	 mj5N+3Glbz42gU4B0PRGcL7K+bu+u4ZlKYRvgQveRp2iaNDqTCqtBENEGvBRH01bJy
	 mgGCgxjYSt5VF2MUpiJMjDIbNG4/ycn1/VmpgkgCR/0bD231aoWWBg1Or6qPO1GBSO
	 d+6dKHCUtKzfQ==
Date: Mon, 21 Dec 2026 16:33:13 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Leo Yan <leo.yan@arm.com>, Frank Li <Frank.Li@nxp.com>,
	coresight@lists.linaro.org, regressions@lists.linux.dev,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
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
Message-ID: <20261221-dragon-of-splendid-renovation-dee2d8@sudeepholla>
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com>
 <20261221-new-sage-elephant-bdcd20@sudeepholla>
 <20261221115957.GQ7232@e132581.arm.com>
 <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
 <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com>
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
In-Reply-To: <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com>

On Mon, Dec 21, 2026 at 03:31:00PM +0100, Dario Binacchi wrote:
> Hi Sudeep,
> 
> On Mon, Dec 21, 2026 at 3:00 PM Sudeep Holla <sudeep.holla@kernel.org> wrote:
> >
> > On Mon, Dec 21, 2026 at 11:59:57AM +0000, Leo Yan wrote:
> > > On Mon, Dec 21, 2026 at 11:33:54AM +0000, Sudeep Holla wrote:
> > >
> > > [...]
> > >
> > > > > The change below uses a CPU hotplug callback to read the ID on that
> > > > > CPU, either at device registration or when the CPU comes online.
> > > > > Could you confirm if it can fix the issue?
> > > > >
> > > >
> > > > Well that is still not complete solution as we may need to take care of
> > > > the same in CPU suspend/resume path ?
> > >
> > > If the CPU is already online, cpuhp_state_add_instance() runs the
> > > callback on that CPU. If the CPU is idle, it has to wake up to read
> > > the ID. So I don't see how the local read could race with CPU
> > > suspend or resume. Am I missing anything?
> > >
> >
> > OK, if it is always local read, then it should be fine. I was thinking if
> > there is any sysfs entry that can be force read on any CPUs.
> 
> On this SoC a local read does not seem to be enough. A read of the etm1
> registers done on CPU1 blocks while CPU0 is in cpu-pd-wait, until CPU0
> wakes up. With CPU0 offline it never returns. CPU1 powered down does no
> harm to a read done on CPU0.
> 
> So here the access depends on the power of CPU0, whatever CPU the ETM
> belongs to. I asked Frank and Peng about it in the notes of the patch.
> 

It is clear from the DT, the cpus can independently enter cpu-pd-wait,
but if CPU1 is running and shares some power-domain with CPU0, then the
platform firmware is expected to keep it on even if CPU0 enters deeper
idle state where that shared power domain is powered off. The platform
firmware will retain CPU0 at shallower state though the requested state
is deeper. This sounds like a platform firmware bug and it just seem to
be showing up now but I still wonder how this hasn't happened before the
commit that moves idle driver initialisation early.

-- 
Regards,
Sudeep
