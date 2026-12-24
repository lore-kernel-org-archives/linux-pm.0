Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103605;
	b=Fua/elqEkzLeCX5t2byhdjm8ZQMa/RkK0T14+osW1TC2PIkOIbL6C3+PoTQkmcrRDURu
	 FOEdzt+0fkrKtf/1zhLp8wKc1sm9FQIAfDz2jGQOGivEIdR126aibSWbCOGXOIRRxQhAA
	 BcCZ9E5nLNVG1rfkdumujVcAwf244m/rsIhfo4WeIMr3t1mIgylRrAlwTOABVI4x4G8j4
	 D4Pdjlywq+83FgPo45zc0+DtyRRcCNgvcmNwkxb1yXTkCs/h1ol9x9ZpXTYRW0dVfPKeR
	 QTh6ckgF+5T3Yaax7yufCDRQ681VZRKpN3KiMoRqv9zqSdpyMXQrSZDp91GnMphs4YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103605;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Syg6lbjqg3ritaQTEM6yV/Bqg/hmLHS9nA0cGA91FsQ=;
	b=2zA+bluox84dmpnTC9IJfm3SaK3ua/Nmnwk3TpNPuZ8M3xi6bK/v/U7xoQBIwCcQ+1SE
	 07GFf17wfuOD9tjGILvwR/5k5HOHldulGawzCOYvQqrYHeLf0Ol09N7AzfDXd4IT+bn/9
	 IazS+xYWleysrpCpg5z+49SNqPZzLbnfP02ae3kZk8qD5AhM0O7Y0esLSFQeUkc6of9/Z
	 GYVjOxTrCyo5xzgAfBq6Ox129tvLbkMKuwh7AUAlL0ndtTrsfGmo4d8SgsP7s+ctaT2+0
	 VUPHvEUkF8w7JxiO9f9QvNu59+OzwfBYZ61P0LlbSDcXWfG1zhNr7jYLpY5LjZ8l30Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpQ0vUul;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BF7606A31A;
	Thu, 24 Dec 2026 09:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpQ0vUul
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F01A1F000D9;
	Thu, 24 Dec 2026 09:13:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798103605;
	bh=Syg6lbjqg3ritaQTEM6yV/Bqg/hmLHS9nA0cGA91FsQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UpQ0vUulAGdRkeMZQj15O/alTE3LVH0TftxQCaYKJo9SJY6mIphQwugCxp6yV4nlo
	 MbXJqQvqmu37xzeDVxp98niGgcSbf3qoR+9T7/ShqwNdEiGTlX7QhoJuOKMBQmIWnT
	 kuID2SlLrEUlVQp4cbdE+zmka8xm4IyclgZCtNqOMxSWyislx9lw9/k0jkdYitrwaL
	 iSBKPUXMRUAg9gqbSwiiaVBjn6mTLspnKlPUoCRxeBXCMJB7y1Y8UIUEqYLcutVN9i
	 PkhlCUudCdEMeFJXB7pzxB3Tdre7WuJ5r11xybna6jvgeKHpgzaEBA9gtC5MffpY3u
	 GoiCSZsfte7dA==
Date: Thu, 24 Dec 2026 10:13:21 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Coldboot48 <fpestudios48@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>, Aditya Choudhury <mail@inferno0230.in>, 
	Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/2] dt-bindings: soc: qcom: pmic-glink: add OnePlus
 salami compatible
Message-ID: <20261224-quiet-tactful-tamarin-fcf4f9@quoll>
References: <179801817593.382350.17491054554636592651@gmail.com>
 <179801817593.382350.4520028262865133606@gmail.com>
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
In-Reply-To: <179801817593.382350.4520028262865133606@gmail.com>

On Wed, Dec 23, 2026 at 10:29:35AM +0100, Coldboot48 wrote:
> Document the board-specific PMIC GLINK compatible for the OnePlus 11
> (SM8550, salami). It selects the OPLUS OTG VBUS quirk in qcom_battmgr.
> 
> Signed-off-by: Coldboot48 <fpestudios48@gmail.com>

Slow down with your postings. 5 versions within one day is way too much,
especially during the merge window.

Allow people to actually review your code, so one version max per day.

Anyway, we do not take anonymous patches - see DCO and submitting
patches.

Best regards,
Krzysztof

