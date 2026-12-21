Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866146;
	b=mhaieqo1ahQIMcEwDNr9ROTW+WtdXNbT5Q6JhmOJvUhI2ZlwuzaDl0hn3Oy7oQoKUHV1
	 ZFPNeiNDQZ8qNI9F/QcZF2baIFw+H3mUy1KSG+bOzLGj5jARJEgm29fSB3Dl2A9N/dhFd
	 CfAQlF23KZ2YkzOz9oI74q5aXqsL0Jr1hYTl+hTuCtI6LMUWO+rwHI7s0mb7N30+nyaak
	 7IQL/lun5V3EKku6PTsH1zAXODI4y4o+g4f+lEj5BM88uJiQLnSc3DHohUR2ykmieh6VT
	 +U1HbORE0fIehFk0CK6W/1XbASzA07xKxLOi2tvSW14kOqU4TOrzD1mjF+y5fBN2Iqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866146;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=dhJX8aZCG1wVRtR84KTE7kazh6ulfG4j6X/2iiWoxPg=;
	b=M8MNuPOPxjYkmVqCeS4x2dxEME3WrxfqbyhS833mwkcw245EqL60a8KBXA/cO0NZiMG6
	 jBnZx+SfMggvynI1MhckP67ikk3LGYaEx0L9SexoVq82uIsEB7NC2Ld4iqrF0M+S+7vAF
	 fI0lOXtg2RPBnoUJ3QD0ZnTB0FVX3GBkmTJzen4nvaQ/UJaWyLkaZh5Uh3ynk0/MfWZ5/
	 lnDFk7jL/eNp9xIiSbF4iTMT09NbQ0IIFvzDa4m9TShCpxNmi77dtz0dZEGld8/H14jPY
	 vmEfEm/JY9CSrIqJVV/XB2VghitKp80s5vfzX4vJJanfeTPCPjXEfyhbLOdfgJz8NnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="gqUd/7HW";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F37D606A31A;
	Mon, 21 Dec 2026 15:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F37D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=gqUd/7HW
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5C7DC1576;
	Mon, 21 Dec 2026 07:15:42 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id AEE3D3F85F;
	Mon, 21 Dec 2026 07:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797866145; bh=8WgNTU1trnODdLA9vCBMC7QF1NTv3YnwKY+UDTLbE/8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=gqUd/7HWlZYUyPNMD2OZHSki0khswKtGYVPLqiRjXWUlIBSf2D5m3PoyWG11P7Gwv
	 L6iCOVwv2sIOovLvYAbpHk5zFQOVkl82g62IPyBGoeYVB6LwBPcYjDcaNq9jygqYjy
	 vAqLol/GSF3QCQV8ef4MN0aKjCf/3MphaqeBkaYo=
Date: Mon, 21 Dec 2026 15:15:42 +0000
From: Leo Yan <leo.yan@arm.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Frank Li <Frank.Li@nxp.com>, coresight@lists.linaro.org,
	regressions@lists.linux.dev,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Sudeep Holla <sudeep.holla@kernel.org>,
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
Message-ID: <20261221151542.GR7232@e132581.arm.com>
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com>
 <CABGWkvq4CjD=6aZK5kfc8-RoWXAFmHBF3OAykeZB5_NLyAYqwQ@mail.gmail.com>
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
In-Reply-To: <CABGWkvq4CjD=6aZK5kfc8-RoWXAFmHBF3OAykeZB5_NLyAYqwQ@mail.gmail.com>

On Mon, Dec 21, 2026 at 03:26:36PM +0100, Dario Binacchi wrote:

[...]

> > On i.MX8MP, the ETM nodes have a "cpu" phandle but no "power-domains"
> > property. AMBA enables apb_pclk, but that alone doesn't keep the
> > associated CPU awake.
> 
> From what I measured, on this SoC the read depends on the power of
> CPU0, not of the CPU the ETM belongs to. A read of the etm1 registers
> from CPU1 blocks while CPU0 is in cpu-pd-wait, and CPU1 powered down
> does no harm. So reading on the associated CPU would cover etm0 only.
> This is the question I asked Frank and Peng in the notes of the patch.

Sigh... In that case, my proposed patch isn't sufficient for the
i.MX8MP. I also overlooked the case where apb_pclk isn't ready, as
you pointed out below. Please disregard my AMBA patch.

I'll reply separately with a possible fix (essentially it is about
handling PSCI's PC vs OSI modes).

Thanks a lot for testing!

Leo
