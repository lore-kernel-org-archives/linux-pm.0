Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469700;
	b=X9mW8pkIcUxvzkLi/khwkY3rf6wyPboD59QQNjZkPLLLLVRPmMDRcUr30zMveILLXLpI
	 BXvJvN6v022UDeaPAa79xdBnT2yGlpfI7OLhPGpiI3bA+xqUICgvWhObhhf4iMB4LOVrX
	 Z05DejkZyq4OHzwlONuj6Nd1Buja+PghYXkED58mZAtwZNCmOedKoQ7vddJDf8EC303gP
	 HLG1QRhIM8IQ9GrbbksC66idGhT58bBV9XDxlmISMkg/sgDfb20rWQsCFWCG9xdVqE7Xw
	 vwyuZs2obRcmsvd+PYRZZd/WJoP+QaCJTpncGD78I6y2l/SKkgMmFyyohYIJFRRAcew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469700;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Yp1v1dlLWbb0YqC9pg8WPVI1xZVnbZUVHfKZBni6mu4=;
	b=CIQuTcArxpoiJbnHhKwJ6yG1ZVHDpE5tJ29k5tMIlI0WDIrPXGSS2xH50+Yd33bKWLfn
	 BASocyZyrcH2WxMpNfTO5GRiHvowqHreCNcc9wtQJygH7TR3F6zZIi0KircKivas/XZKp
	 jpqiJx40NYC4qkcUZuTfYfXILHDebwLEhTR110p8emasMXhmxO2c3AX3fidTPNMah2Mii
	 GxLiDCe9Lc/9kkXtDksvM+Ofh5HOKfd4hESs+UvVKNNAZqa5UYO1X9lkAb1Rk61VRntiZ
	 wduooJ5E6faA+c0MWJmS7TY4QOQls5PjCniQmxqVeLcsCGWlG+WSx6wYZiklAeyXW/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCPIahLl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF12606A682;
	Mon, 28 Dec 2026 14:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCPIahLl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 733C91F000D9;
	Mon, 28 Dec 2026 14:54:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469699;
	bh=Yp1v1dlLWbb0YqC9pg8WPVI1xZVnbZUVHfKZBni6mu4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NCPIahLl6D3qX5JePFtWOelL2m6YTO/+H0mJT19iQQoUX7lDVjiBxu5iw/dn80rqC
	 xUzvkhZYnZxszpo4KQW7qhLIUKPmzFD4U01Jp9IeaG13HDG0DxoqLhP1AiWs10q245
	 dBdZrPJdq8CpK0MFjGeF1yNoHidJCUruNPoUafPY/Bt2Np4bIRs1pDFuFiZT18rvmt
	 0t1UVJmJIpvDw7g1XXUqRvTBVI/MuaGzbT1QjG2emwqn+ivggErkWCgxsNiPZO2oG0
	 qGunR7gSApHwUKCyyF08DMLH2hinHQ1aij2HBO1rTJPTqT2SV/6nCxnlSuqV40/twy
	 ljKzgUw2vYBLA==
Date: Mon, 28 Dec 2026 08:54:58 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-arm-kernel@lists.infradead.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Anand Gore <anand.gore@broadcom.com>,
	Brian Masney <bmasney+clk@redhat.com>, mfd@lists.linux.dev,
	Linus Walleij <linusw@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-doc@vger.kernel.org,
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-pm@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ulf Hansson <ulfh@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
	William Zhang <william.zhang@broadcom.com>,
	Lee Jones <lee@kernel.org>, Kursad Oney <kursad.oney@broadcom.com>,
	linux-kernel@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
	Stephen Boyd <sboyd@kernel.org>, linux-hwmon@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>, devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: Re: [PATCH 1/7] dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
Message-ID: <179846969765.4174581.2031752270984989668.robh@kernel.org>
References: <20261224073316.285601-1-hjf3108@gmail.com>
 <20261224073316.285601-2-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-2-hjf3108@gmail.com>


On Thu, 24 Dec 2026 15:32:53 +0800, Ho Jie Feng wrote:
> The BCM47622 has the same PMC3 Power Management Bus as the BCM6846.
> 
> Add its compatibles, and BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>  .../bindings/mfd/brcm,bcm6846-pmc.yaml        | 35 ++++++++++++++-----
>  MAINTAINERS                                   |  3 ++
>  include/dt-bindings/clock/brcm,bcm47622-pmb.h |  8 +++++
>  include/dt-bindings/power/brcm,bcm47622-pmb.h |  8 +++++
>  include/dt-bindings/reset/brcm,bcm47622-pmb.h |  8 +++++
>  5 files changed, 53 insertions(+), 9 deletions(-)
>  create mode 100644 include/dt-bindings/clock/brcm,bcm47622-pmb.h
>  create mode 100644 include/dt-bindings/power/brcm,bcm47622-pmb.h
>  create mode 100644 include/dt-bindings/reset/brcm,bcm47622-pmb.h
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

