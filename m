Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223288;
	b=Ne36iWGsdMFv81x0TPVxqtLX0c1WEQFM0CrMg6ORYX/49x482qweNMVcq8RD7WaUwNMk
	 6qgK6zmRyBVxmNtacE3YIlmo3dT2FOaSNNMUhTTY6wszCzc/wBwg4PIEmdsY1vppGwFPl
	 Ir0MTxX9VUcn3A9PYCvYDwm0vD0kA6G0egoUXfvPrrveLusTRSOe6xDKPWob/MCqSpFg/
	 zxM4c0gHkAN8ZtzYdPyG+KNxJ5C5MQSVORZlP+3qju+JIkVrFKEsheaeCAEABmLFjlCDI
	 gxCrtR2/4luUae5YOUlTmB/MRjmJ/LuEpp5vPWovg46AeHtJtzpcldcSjyVbEGgDjEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223288;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cuWeO856cOBB1DWrzQIcjeQljTLFtFfu390av7BbEmE=;
	b=dMEDHbZ8csuUQ85o5rElmHpncp8Y3EUWM+QXNnRPkcnKyEBsq15XzqBoFMIkCeevIx4Z
	 FoRE04YCQ71ob0K5AK1FO5/lPHm3kA2eFR70IB3pV55FjpbKdouHB5u6wrZ4/N3EhbWNJ
	 JXmv4LslhNC4436L+cIQxe1yZdpqmgH+3k1/auYvNKui+hpm2BiIpJppGprNgg7HPWrxY
	 k349Ug0yTeL3v/SoC1OXbRHR1fX4diKVViFLDwe39M6GrSs65HPsca8Pfa/W9HQf0hdMj
	 ccgDFx44qeEcr/YnyOp2nOcRa1GhTez9pvFOZyvwGMOvCHpvdXrnqWzoLBIwFjlAumQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VwsAg3Uq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB274606A322;
	Wed,  2 Dec 2026 14:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VwsAg3Uq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D2C51F0093B;
	Wed,  2 Dec 2026 14:54:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223288;
	bh=cuWeO856cOBB1DWrzQIcjeQljTLFtFfu390av7BbEmE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VwsAg3UqZ6QdLE5z1T1PfAhq/8Zwq3yNJvrpREjFUzMUWuev4CvUixBrSsZ5eIUuQ
	 KuPbC+NmfKcTuIc9twaTkUWg1knxhXcDmTl9TY0vqsomCkKHkChdDMPrkROejawxgu
	 rV2wb0D8XQg8WZeE3L9sbeGQghy9Lt2DUJGHr/DdOQ59lkwS072TFQDnHpqpK5ziCr
	 u5Vqad9pUsEFuIoSJuIQxcY455U3/khi7LhDGhIfNhf2IUiKX8yV1BpeZDMvzjXKxO
	 olEs7o2l8GbOcQi/J8+vwT5R8gC8+KddopdSN6OhDUa73WcqUKIIaOafQQYxPo/Cwd
	 l9g/AX9UJ66QQ==
Date: Wed, 2 Dec 2026 08:54:46 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Michael Reeves <michael.reeves077@gmail.com>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Hector Martin <marcan@marcan.st>, Neal Gompa <neal@gompa.dev>,
	linux-pm@vger.kernel.org, Janne Grunau <j@jannau.net>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Sven Peter <sven@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/5] dt-bindings: cpufreq: apple,cluster-cpufreq: Add
 M3 family compatibles
Message-ID: <179622328574.2469678.11948916806063137497.robh@kernel.org>
References: <20261122-m3-cpufreq-opp-v2-0-3c19963f55ee@gmail.com>
 <20261122-m3-cpufreq-opp-v2-1-3c19963f55ee@gmail.com>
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
In-Reply-To: <20261122-m3-cpufreq-opp-v2-1-3c19963f55ee@gmail.com>


On Sun, 22 Nov 2026 00:18:22 +0000, Michael Reeves wrote:
> Add compatible strings for the Apple M3 family cluster cpufreq
> controllers:
> 
> - apple,t8122-cluster-cpufreq (M3)
> - apple,t6030-cluster-cpufreq (M3 Pro)
> - apple,t6031-cluster-cpufreq (M3 Max / M3 Ultra)
> 
> All three are compatible with the M2 (T8112) cluster cpufreq controller
> and fall back to "apple,t8112-cluster-cpufreq".
> 
> Signed-off-by: Michael Reeves <michael.reeves077@gmail.com>
> ---
>  .../devicetree/bindings/cpufreq/apple,cluster-cpufreq.yaml          | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

