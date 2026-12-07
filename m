Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683052;
	b=SmsBzWkPsNGeLr5kIIDqOvhGx57hhwsACW95Ip0UnBLtvwYSmz9yZoIi71+BcZ7rnPNr
	 eGlvftXnrL/Wc9sQUtYAKyVMjI0cgspcSLqR7o15b0SHRY1NGheNvYDnMI8hknLAvQaH9
	 MVw1OPaxSQHtEGGwu47j4HOqWL91DLYgv2B6gKgQbF3KPG1mHlQXWBHNxXZxA7NzV6FxV
	 Kdbkt+g44HAMcraQ5vcbah0001cIJDBmOrefetofREKyxSj67sQtJeTSEWNhjcG6LCd0G
	 gYeekflqRIw0RlB9AWHemBkiABg/GptUrKK3XTjRBJLZ5VGYLkW5rwpsT0/qGH+hpXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683052;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1yPGqAw1NPOGdYo5WnocIb873JCIP3n2FzWQu4QM2vQ=;
	b=mOttm9VIdD4NQZFgohaeWpLiKzB1d+hqFv3hAWab6G+oKEKS6/xef6pW1i2lbKxLLI5k
	 p1+i2JCUfiVBI8+T58oZzxEWlxsakx9Vb8XVAWTKXatqhKA2uhJJuLP85oXUrzOFHLUxN
	 Z71FL3nUWV71egp2WByAzUuHUXKbfKW3r7x2npkuBATtvWKRih+h+AOISRrg1WZFb1cLA
	 qfocNlrzljpNqVAc/urQJuoWkyyZ6XIyJObfx3XPNZIlDHdz+QJNagPJeCWeDMlKB/fsu
	 rp/yxwEJDLZB8fdB4z6UQC67Q/yobTEnJ14EzbPontg+i2J9SVn8+m2usIcfrfg4K8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYaoztxo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF01D606A32F;
	Mon,  7 Dec 2026 22:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYaoztxo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 134D21F00936;
	Mon,  7 Dec 2026 22:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796683052;
	bh=1yPGqAw1NPOGdYo5WnocIb873JCIP3n2FzWQu4QM2vQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CYaoztxocVX12xR/GD8nIHMLIwURC3cao0OPRuJ7x92IVUS3WJMwlwnYebo0fy7AU
	 CaN01EFWnusfjpcFCMRIGNSMTyVrjf62zOrytqIFMfwGI/8PaUGdzH/XEr+YDAkwUT
	 SwD/smsV3tmHD4EW8fY2IfAK0a7MBLsOY5OPYTJKf4ICTQxZdvtL/7SAahAfQ5MxIF
	 lOsQHLerQuwv1ZotatmOhsiObTrHRiEpwONqWZDgQjM0YUBGa0m+mDt2hspRNDtdjz
	 gc7y14IgPP5250MMSM/0dM0YGOFDqa8/W3yx0Rx5oU3OYWBlG+Zp9W+UG8HduB//2g
	 Vhv5OVeMdjP3A==
Date: Mon, 7 Dec 2026 16:37:30 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Mikhail Kalashnikov <iuncuim@gmail.com>
Cc: linux-pm@vger.kernel.org, Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev, Vasily Khoruzhick <anarsoul@gmail.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>, devicetree@vger.kernel.org,
	Lukasz Luba <lukasz.luba@arm.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Juan Manuel =?iso-8859-1?Q?L=F3pez?= Carrillo <juanmanuellopezcarrillo@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Zhang Rui <rui.zhang@intel.com>, Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	linux-kernel@vger.kernel.org, Yangtao Li <tiny.windzz@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>
Subject: Re: [PATCH v7 1/5] dt-bindings: thermal: sun8i: Add A523 THS0/1
 controllers
Message-ID: <179668304957.3546916.8459088302451954835.robh@kernel.org>
References: <cover.1796378254.git.iuncuim@gmail.com>
 <05f62012c04954682f3090459e680de14e6eea37.1796378254.git.iuncuim@gmail.com>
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
In-Reply-To: <05f62012c04954682f3090459e680de14e6eea37.1796378254.git.iuncuim@gmail.com>


On Fri, 04 Dec 2026 18:43:02 +0800, Mikhail Kalashnikov wrote:
> The A523 has two thermal controllers built from the same register block,
> but they are wired differently and are not interchangeable in the device
> tree, so they need separate compatibles:
> 
>   * THS0 has a single sensor (DRAM) and is addressed without a sensor
>     index, i.e. #thermal-sensor-cells = <0>. It uses CLK_GPADC0 and its
>     own interrupt.
>   * THS1 has four sensors (big CPU cluster, little CPU cluster, GPU and
>     NPU) that are addressed by index, i.e. #thermal-sensor-cells = <1>.
>     It uses CLK_GPADC1 and its own interrupt.
> 
> A single compatible cannot describe both: #thermal-sensor-cells differs
> between them, and the driver also needs the sensor count to tell which
> calibration fields in the eFuse belong to which controller.
> 
> Both controllers share the bus clock and the reset line, and both take
> their calibration data from the same two nvmem cells.
> 
> The calibration data for both thermal controllers (THS0, THS1) is split
> across two nvmem cells at different offsets, requiring the two cells
> to be read and merged. To maintain backward compatibility, the name of
> the old cell remains "calibration" and the new cell is named
> "calibration-second-part".
> 
> Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
> Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
> ---
>  .../thermal/allwinner,sun8i-a83t-ths.yaml     | 34 +++++++++++++++++--
>  1 file changed, 31 insertions(+), 3 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

