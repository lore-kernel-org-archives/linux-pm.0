Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751817;
	b=Rf7hGsUZe+ewceXTRwNG9hNzbU8J1N81TkkVlrQOsGx0piY6WYypjefIUiJ80zIeMVjG
	 Lcna2d//1E4JOlEEQHB7TGxLolKNJv2bcXGgX7drf6EzHx+tCgBxvyn35Rfq2Lb5TkQh9
	 L0Dw5gDNbF6c3N2qASWfQiVhQqZ0mzJPTE+Gun0d9HxxRAdnjc+eDyTDEYHB7Gx7BAK1U
	 4QA5VpGvb6wXWWipdlPNu1UlPo+ezIrelUmSIjKE9Pb6E4xj4Tgp7fJxkHCkSCG26AHM8
	 SK8qGyAVvqBwmjFiPOYLngksFAUcwoNSxWFLlx1pEsDQunfhlgtyg3ooBzX1H4isF2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751817;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=z6rgSWhJXkwgxEtVcXB7Hl3HDHGASg10rvd6j5Ikd9E=;
	b=IjlLTRyjQ4UlePt6roeIDEv5qDG73oB5uvTf8ScKiDTeddwAGnOa9SvCNBfoeVJKd2rR
	 F5pRfA+hWDjTNArJgOA6jWfWtXDMLQjn8dgO1DACiVcG8P8nEbq/pZn8zKmiANCt7JqP7
	 UgdY+tHsiKqLUEOWtJ8yHxw+GpZypwnCWLDLBjDFUu6aolZXZxZNgvKM5/TOPVgeJM5KI
	 BMG2dKSOVhTh6dt2a+XL0fA+uyhxMaFqYrlUV0vL7BmgKNQxB9KL/z2bjPtcyhPQSkmNg
	 mcHIyYlAp3RsL1haL/YytMjqN3QJBWNNfItypo+hSvfqqXBl2REO/BsuYaYLPOLvqDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZspE7JDt;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35D33606A31D;
	Tue,  8 Dec 2026 17:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZspE7JDt
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A8CCD1476;
	Tue,  8 Dec 2026 09:43:33 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7DC4B3F86F;
	Tue,  8 Dec 2026 09:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796751816; bh=EjG+Tq1efBEl1S6FlSFhueDXrsVOeLc5tRBhDqctIWI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ZspE7JDtnj4svXJFGENv8hcq2tufk+kEkL8RXSqHG9s/dFawYFQ8pltMqTRQYK8Zk
	 hErB804bAvqxi+OBBPRHgL5TsFhpuEjbzqgdANmsUh1CrKTeHN+9X8cuKHnNUKRDv3
	 iW533vQxKntHaMeUFAjMgmq7wMevuvVnBXL4v/HU=
Date: Tue, 8 Dec 2026 17:43:31 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Pragnesh Papaniya <pragnesh.papaniya@oss.qualcomm.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>, arm-scmi@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
	okerixx@gmail.com
Subject: Re: [BUG] x1e80100: SCMI perf fast-channel level requests closer
 than ~500 us are lost; CPUs stay at the lowest OPP
Message-ID: <axhBw5Dn3V5I5dj3@pluto>
References: <20261208040333.303678-1-felipe.infante.de.castro@gmail.com>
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
In-Reply-To: <20261208040333.303678-1-felipe.infante.de.castro@gmail.com>

On Mon, Dec 07, 2026 at 11:03:33PM -0500, Felipe Infante de Castro wrote:
> Hi,
> 

Hi,

> On a Microsoft Surface Laptop 7 15" (X1E-80-100), a CPU cluster sometimes
> stays at its lowest OPP (710400 kHz) although the last PERF_LEVEL_SET the
> kernel wrote to the fast channel asked for the highest one. Since the
> governor's request does not change, nothing is written again, and the
> cluster stays slow until the next change of request. It looks like the
> firmware drops a level request that arrives shortly after the previous one.
> 
> Setup
> 
>   Kernel: 7.3.6 distribution kernel (Omarchy 7.3.6-43), not mainline. It
>   carries the "cpufreq: scmi: boost" series from Qualcomm among other X1E
>   patches. I can retest on mainline or linux-next if that helps.
> 
>   arm-scmi: SCMI Protocol v2.0 'Qualcomm:' Firmware version 0x20000
>   Quirks enabled: perf_level_get_fc_force, clock_rates_triplet_out_of_spec
> 
>   scmi-cpufreq with fast switching, schedutil. The firmware reports no rate
>   limit for the domains or the fast channels, so transition_delay_us is 0
>   and schedutil/rate_limit_us ends up at 45 (cpuinfo_transition_latency is
>   30000 ns).
> 
> How I measured it
> 
>   A user-space probe pinned to CPU 4 sleeps 5-100 ms, then spins for 3 ms
>   counting loop iterations, and reads scaling_cur_freq before and after and
>   cpuinfo_cur_freq after. A sample is "at the lowest step" when
>   scaling_cur_freq was the same before and after, yet the loop ran at the
>   speed of 550-850 MHz.
> 
>   Alongside, a trace of scmi:scmi_fc_call, power:cpu_frequency and
>   power:cpu_idle (CPUs 4-7), trace clock mono, 123 s, uclamp.min 1024 on the
>   probe so the request is the top OPP. Perf domain 1 is CPUs 4-7; it got
>   36562 PERF_LEVEL_SET calls in that time.
> 
> Result of the trace
> 
>   2045 samples with a steady scaling_cur_freq; 180 at the lowest step.
> 
>   In all 180, the last PERF_LEVEL_SET for domain 1 before the spin was
>   level 15 (4012800 kHz). In 178 of them the request before that was
>   level 0 (710400 kHz). The fast-channel readback after the spin
>   (PERF_LEVEL_GET) was level 0 in 175 of the 180.
> 
>   In the 1031 samples that ran at full speed, the readback was level 15 in
>   1029.
> 
>   Rate of samples at the lowest step by the time between the last two
>   PERF_LEVEL_SET calls before the spin (last one = level 15):
> 
>       0 -  100 us:   42 of  92  (46%)
>     100 -  200 us:   69 of 382  (18%)
>     200 -  500 us:   62 of 309  (20%)
>     500 - 1000 us:    5 of 286  ( 2%)
>    1000 - 2000 us:    1 of 340
>        > 2000 us:     1 of 634
> 
>   One example (times relative to the start of the spin):
> 
>      -2496 us  PERF_LEVEL_SET domain 1 level 0   (from CPU 5, idle)
>       -946 us  PERF_LEVEL_SET domain 1 level 15  (from CPU 6, idle)
>       -586 us  PERF_LEVEL_SET domain 1 level 0   (from CPU 1, idle)
>       -451 us  PERF_LEVEL_SET domain 1 level 15  (from CPU 4, idle)
>          0     spin starts; runs 3 ms at about 700 MHz
>      +3008 us  spin ends; PERF_LEVEL_GET reads level 0
> 
> Raising the governor's rate limit removes it
> 
>   Same probe without tracing, Performance profile, 2 x 60 s per setting:
> 
>     schedutil/rate_limit_us    samples at the lowest step
>         45 (default)             35 of 1502  (2.3%)
>        100                       36 of 1546  (2.3%)
>        200                       17 of 1445  (1.2%)
>        500                        1 of 1542  (0.1%)
>       1000                        0 of 1322
>       2000                        0 of 961
> 
>   It is independent of boost (same rate with cpufreq/boost at 0) and it also
>   happens with lower caps on the request. Disabling the cpu-sleep-0 idle
>   state reduces it to about a third; I do not know why.
> 
>   For a steady single-threaded load the effect can last the whole run: a
>   pinned one-second "openssl speed" run now and then comes out at 18% of
>   its normal result.
> 
> Question
> 
>   Is there a minimum interval the X1E firmware needs between fast-channel
>   level writes? If so, should it be reported through the fast channel's
>   rate limit, or does this want a quirk that sets one (500 us or more, from
>   the numbers above) for this firmware?

Nice analysis ! I have no clue if the FW has such a limitation on the
FCs minimum update interval (but it is plausible) and my guess is that
yes you will need most probably a Quirk at least up until this FW version

 arm-scmi: SCMI Protocol v2.0 'Qualcomm:' Firmware version 0x20000

...but given that AFAICR the above reported FW version 0x20000, derived from
BASE.impl_version, has NEVER been properly updated in the past even when the
FW had been updated and bugs fixed, and give that is all what is needed for
Quirks to be matched against a FW, I suppose such a Quirk will be probably
be forever even if/when FW guys will fix this and start reporting rate_limit_us.

Thanks,
Cristian
