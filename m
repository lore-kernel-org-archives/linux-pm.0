Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656976;
	b=UG86zVaPqGk0Cw98bpudfYkDoCpeJWsFEjw/y7ADF4pQJ3qlMzq6rUfq5i5pk8cVVVPY
	 47pQSbfc4pevmju7RnxLzip++GssO/e2UHy0L/p5Ee3IOa84lDEkhwRbKm7jjwUXNA7rM
	 dAQOO8zNJAs0X0Elso1NlSlj1AaRAASxooBB3oS9MzsqSTSRqZz2L6AnZRXYvj8PKhiY1
	 Z10QlVuQdro/0Ez/2rj+rQcskpauVzdO+P3+EzJvcxF6YnnfimGiWdgA5etMzr3NHsHcQ
	 7eDhDIyjDLyDfmKqEOEDYT5hNHPm3QwN4MZ6Ff/N/5RQ46A3/+eLRk710615gNukTBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656976;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7SAMB7wiFK/atdS7m+cpRNeXki1DH1ECosyFdSPwmJg=;
	b=fn8Pu7RZu0mLf7du4bIs2hCEsOkavpjyZs/sPveR5UliLMai3SNDw9OAvQvFIL3FHURn
	 9orcxHho0NHtzVSkp8ddYPYa/QlqRqEld2685OuF4arVYHxIUzsTrsV3v4kjtCTOYTZ8l
	 tC19uJsuLZwY70VcntMXECGNrKNvstRmVFWQZUmduRwHZsj1Con7HvkLL/ltJTrUrKC4d
	 k+sgqcUomxTzjjTwue20wI+VJteFAHHUHh3qD4vyV97wSM0IITx/+7F6W8Ah/kbZa954j
	 5I9o9WmLvGvcnsZre0FiTu4uNS/2gyTi7ZeRD8YRu3bOWu/ClpGsYEL/ydJD/Myl0mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGTEnfNC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42188606A685;
	Mon,  7 Dec 2026 15:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGTEnfNC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A234D1F00A2E;
	Mon,  7 Dec 2026 15:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656975;
	bh=7SAMB7wiFK/atdS7m+cpRNeXki1DH1ECosyFdSPwmJg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cGTEnfNCLFzYk0lYfr+i9rZlOALHElujPLo1Nq4gViCWU0kUONqK6Bp3vD/nud1Kd
	 hPKP6ZxP8TKlk0LWiuW/ZaWsASL44PSw6F0bRT8jhMrbEogPB6m5lE3Fo/6OQmX8rM
	 Iyhio3pUaT0duYdJH8qyojaQ73l9lHnXZbat2DTD0+NDdaTjNk0rQuFp7JOCfwWk11
	 tVymEBxiF3ExwOMn/XfOhMn2AFqi8+FF6uwmi3NJ4/aXm1NpqJX6D4t+qBKAgEorWk
	 mnNjPHWeXfxIkYkKBRtr+8/nQeoJvck2nAkQoDyBMT7SR6XfnxNQ7HQ1LkFWfkOhn3
	 0woedi9eGCOtQ==
Date: Mon, 7 Dec 2026 09:22:53 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Brian Norris <briannorris@chromium.org>
Cc: linux-pm@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>,
	Jakub =?utf-8?B?R8WCb3dhY2tp?= <jglow@google.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-clk@vger.kernel.org,
	google-soc@lists.linux.dev, Brian Masney <bmasney+clk@redhat.com>,
	linux-kernel@vger.kernel.org,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	Mariano Marciello <mmarciello@google.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Douglas Anderson <dianders@chromium.org>,
	Radu Rendec <radu@rendec.net>, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/9] dt-bindings: power: google: Add Google Tensor CPM
Message-ID: <179665697343.20393.2474874551668736529.robh@kernel.org>
References: <20261125000349.3385325-1-briannorris@chromium.org>
 <20261124160343.v2.1.Ib692ddd35c1dbea1757d9b1db6c1c7e938fc4ea6@changeid>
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
In-Reply-To: <20261124160343.v2.1.Ib692ddd35c1dbea1757d9b1db6c1c7e938fc4ea6@changeid>


On Tue, 24 Nov 2026 16:03:35 -0800, Brian Norris wrote:
> The Central Power Manager (CPM) is a co-processor on the Google Tensor
> SoCs, as used on Pixel phones. CPM supports power-management and a
> number of other features.
> 
> The Application Processor communicates with CPM over a pair of mailbox
> channels. CPM provides clock, power-domain, reset, and interrupt
> services.
> 
> Notable features of this binding:
> 
>  * Resets and interrupts have a naive mapping to their underlying
>    resource on the remote (firmware) end, so they directly utilize the
>    firmware indexing (LPCM ID + reset ID, #reset-cells = <2>; and
>    interrupt ID, #interrupt-cells = <1>)
> 
>  * Clocks and power domains also map relatively directly to CPM firmware
>    IDs (LPCM ID and object ID), but they have a more complicated
>    hierarchy, non-uniform characteristics, and even covering multiple
>    service protocols (especially for power-domains). So these use a
>    1-cell identifier, leaving software to perform the DT-to-firmware
>    mapping.
> 
> Notably, CPM manages other services that are not yet included in this
> binding -- some attached PMICs, an RTC, and more. For simplicity, we
> don't try to describe and support all features all at once.
> 
> Because it may be useful both for reviewers familiar with the downstream
> Linux support for these devices, or for future developers looking at
> adapting/improving/adding further features later on, it's worth noting
> some major deviations from downstream bindings:
> 
>  * CPM does not sit on the soc bus, and does not have any IO/reg region
>    of its own. The downstream bindings included some not-quite-related
>    hardware resources in the same "device", to aid doing some similar
>    things in the same driver. For instance, some power domains
>    (specifically, the GPU) are not managed by CPM, and instead are left
>    for direct-register-access. Such a domain should be described
>    separately, and not within the CPM node.
> 
>  * Downstream bindings tended to describe every CPM-using service as its
>    own node, with a (fake) mailbox-phandle back to the CPM node. We try
>    as much as possible here to avoid separate nodes if we can help it.
>    And see the next point:
> 
>  * Downstream bindings tended to describe every individual clock, reset,
>    and power-domain as their own sub-node, with various
>    software-describing properties as part of each node. These properties
>    are inherent to the SoC, however, so we avoid sub-nodes and instead
>    just provide appropriate #{clock,power-domain,reset}-cells, and leave
>    the per-{power-domain,clock} properties to the driver.
> 
> Signed-off-by: Brian Norris <briannorris@chromium.org>
> ---
> 
> Changes in v2:
>  * Move bindings to power/, not soc/
>  * Make binding prefix/suffix pattern consistent (no LGA_*; put type
>    first (CLK_*, PD_*))
>  * Consistent naming for dt-bindings headers
>  * Drop unneeded IRQ number dt-binding header (these were simply naming
>    documentation, at best; I inline these into the DTS instead)
>  * Drop unneeded reset number dt-binding header (these were simply
>    naming documentation; I move the macro definitions directly into the
>    dts/ folder instead)
>  * List properties in alphabetical order
>  * Flatten clock IDs to 1 cell
> 
>  .../bindings/power/google,lga-cpm.yaml        |  68 +++++++
>  include/dt-bindings/clock/google,lga-cpm.h    | 173 ++++++++++++++++++
>  include/dt-bindings/power/google,lga-cpm.h    |  79 ++++++++
>  3 files changed, 320 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/power/google,lga-cpm.yaml
>  create mode 100644 include/dt-bindings/clock/google,lga-cpm.h
>  create mode 100644 include/dt-bindings/power/google,lga-cpm.h
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

