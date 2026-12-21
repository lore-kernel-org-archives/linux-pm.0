Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875216;
	b=VZT8C1wGbcgVDHlZtrbvzXotFOenJtx5bgWimrgT3CW45xtsM8DDQEz4yal5cYaC2i6e
	 0QYYq3sMV6pSqueHuYK+jkRCPN45P1eVtPpqMU3PanGakdA99Nm6a9FMp25gSmiWdSsrV
	 PPJgtMtbB8jyRyXEijt+ndlF5VXBZ9FU2FVBUV5lwMcsVH9lyIVvsttG1Snt2wWo6Qbgr
	 yQqzF2y0CpwYiStUwXh4UpII6ENz3evj0q0ymX6RATzUbqpgrGq0Gc56672GLn2TuaQDh
	 dqxYGKs5noEQkxZdksDkWwZUUbhk3XGejGQ0DWep+i17zSIt1rs2oEITkbxtNuL4N3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875216;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=8f6HST8S34tjhOELRQU+t+zCLY7ni8wC0jC9kl8l4sQ=;
	b=fXdwFbvdOuJ4khmmg1vDe4BNOMeB3+/k5/loDBWTRTK3YcoAKq/cKG9b76YxAGX0Jwd5
	 QmT3qUzvNy0Hgiq8pxyJv3zvhnfx/hL+sRp2cuEoRt3tUj2UqZKxf+dXxT69RWoJ7gEzN
	 zM0JzAiT2DEtZ7jStLcrA8SmLKN9ymy59p1KowDP0YbkbAdWWZFol7dxG/31P8M9fOgzB
	 VwQ/OKioMolBdmGBC8dD67RMGMG/lOheo1g7RjoquhSMjVnX2iCmy4v7BI++H7KSXtsWl
	 i8hqFYB0x0SYpWcHYmiUKmzfdde4R+U5/tU7RIXm5+W1nFjWrvPN3csbsdwGZzcEiTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PZFbnRFL;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6E8E6074BD3;
	Mon, 21 Dec 2026 17:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6E8E6074BD3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PZFbnRFL
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4E712150C;
	Mon, 21 Dec 2026 09:46:52 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9F9EB3F86F;
	Mon, 21 Dec 2026 09:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797875215; bh=8f6HST8S34tjhOELRQU+t+zCLY7ni8wC0jC9kl8l4sQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=PZFbnRFLEqjfZpYwDsqZnhfnliIRLL6rsaNufbcflTka/d9yFK7SH0pBpMdQTXP/p
	 pQVzmlhLH36ERDNn2G+MZSFEWI/J5l4fWAB98e3DIHOJWiAdBUV2GzzBMdLkC4JrvC
	 Mym3TEqnhOAmwSqtVEqUGRwswlcFn+Z9xSr70V+w=
Date: Mon, 21 Dec 2026 17:46:52 +0000
From: Leo Yan <leo.yan@arm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Frank Li <Frank.Li@nxp.com>, coresight@lists.linaro.org,
	regressions@lists.linux.dev,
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
Message-ID: <20261221174652.GT7232@e132581.arm.com>
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com>
 <20261221-new-sage-elephant-bdcd20@sudeepholla>
 <20261221115957.GQ7232@e132581.arm.com>
 <20261221-comical-righteous-anaconda-f6c911@sudeepholla>
 <CABGWkvoGch4tV5toNXPzu+L+J56YTzkHnPxV+RGaXWUONDYG7w@mail.gmail.com>
 <20261221161135.GS7232@e132581.arm.com>
 <20261221-agama-of-sufficient-wind-a4c69e@sudeepholla>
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
In-Reply-To: <20261221-agama-of-sufficient-wind-a4c69e@sudeepholla>

On Mon, Dec 21, 2026 at 04:24:57PM +0000, Sudeep Holla wrote:

[...]

> Even on OSI mode, I do remember some SoC was trying to handle this
> in coresight even though the platform uses OSI. So I am not 100% sure
> of the above is something well tested and known to work. Happy to hear
> otherwise.

I think you may be referring to Yuanfang's CoreSight series [1].
https://lore.kernel.org/linux-arm-kernel/20251218-cpu_cluster_component_pm-v2-0-2335a6ae62a0@oss.qualcomm.com/

It's a bit ironic that my AMBA patch took an approach similar to
the one we rejected in that thread :)

> Indeed. I am bit confused if the problem is just that the CPUs are in
> deeper idle state here or is it that CPUs are not yet powered up. I assume
> former as the commit mentioned above just allows CPUs to enter idle
> much early now. So, I am confused as why the issue wasn't present before ?

Dario's explanation in another reply makes sense to me.

Just a _hypothesis_ why CPU0 matters in the reported case. If the
hardware requires CPU0 to be the last core to enter idle before the
cluster can be off or clock-gated, and if ETMs locate in the cluster,
this could explain why access the ETM registers is stuck when CPU0
enters deep idle.

> initcall re-ordering will always comeback and bite us 🙁.

Agreed. This is a trade-off at current stage.

Thanks,
Leo
