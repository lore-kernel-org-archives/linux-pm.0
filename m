Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103634;
	b=DqdWshpS0rEHZs638erMDUbwNipq/jq6GTqjWW+M9PEygPdyqAZYtIPAogt/5DUWc5Ez
	 h23iKxT6hn/aLHsYozHc2wlCxJXAePOQPwsErTiPCrYuEfYkKboBjYErfAui3rY0JHqha
	 2XMh3spgAcfChf+ZOgRQdo9zVFA05npsf+kmMGBFoV6xUfSFFG1LjzjUc5evkAtbfNOUg
	 09UGeLhnCdsKLlgZLTDE34XgpLKT9ynQc5BtzloyR2w+E71Hd3fR0h+WqkXvoNRilBFBh
	 TzPRwFHrFKDbEXrgvWwA+qOpaGI8Xf02X2FrLpeBIdVxA+uZpso1G0bvo8RuzVxIuFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103634;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RXeldtJeDATm9uMwXlIXgWdXlicxLeSaDD5rGXioBE4=;
	b=rIP9/FQSTDy/8gXbVl4WORAJacKo/ktLreqzI/9DwMkW043HvLEMevOw7p3Wk76PXa5C
	 aoDlJzQ3/pKg3gvzXJqJpp6UnEsN3Haa6/TqKWqzw4VMjQr+vGG75c6oBq0mMRsDEfBuD
	 C33NjPwSrqXJCWebax18a62TIvonmLeIrY9YBYs9M13dO/XGp6f/pi8TnVVvNl0K5QDpi
	 eFZPFHpnkYq4aIGoY/6oqJLUqoXFW67PhTL3L5I4WGrtmGMivroBIiwHHCmn9L+eceo2l
	 LVkSK5lOUG6JKRr2UsUocPHqZ1wXBs+YqQES0NMEZnTJZeVbm4gz3AhruHI4myljUPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mV7R7xgf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A5A606A31A;
	Thu, 24 Dec 2026 09:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mV7R7xgf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61BF31F000D9;
	Thu, 24 Dec 2026 09:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798103634;
	bh=RXeldtJeDATm9uMwXlIXgWdXlicxLeSaDD5rGXioBE4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mV7R7xgfK5+8nw+ORx47UrSJefJS61XNKE3ZrLAB9FPOoR4t4210v1+EtCJNaCAm1
	 ARlHlhjtCYkyBxw8hffZOQSeZk0P9s8KgVr2001o2KRWjtApGTGwiENA2C5hyXRRNV
	 iIu2trk2W2QbxGW2EJThCo9kv2V0n2kVqqKGWMkk0nbvh3UrqTs6zZghLEaY9ofbjf
	 b1jmiTt1CEcdMZGvjWdLbaL1C98+4tygE6wgLlmPrwKZ8hBgZEFs3sT8/FAR9mr4jk
	 ISTSAJhLwLzgmKOqNwDn5K+JlG+QiY+0MJ2L+ru4jxI9ySMxDrz4f784kgEhsK4r0p
	 BoWBcP4oWuu4w==
Date: Thu, 24 Dec 2026 10:13:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Coldboot48 <fpestudios48@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>, Aditya Choudhury <mail@inferno0230.in>, 
	Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/2] power: supply: qcom_battmgr: add OPLUS OTG VBUS
 quirk
Message-ID: <20261224-portable-jaguarundi-of-happiness-93ec33@quoll>
References: <179801817593.382350.17491054554636592651@gmail.com>
 <179801817593.382350.12904699340527986988@gmail.com>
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
In-Reply-To: <179801817593.382350.12904699340527986988@gmail.com>

On Wed, Dec 23, 2026 at 10:29:35AM +0100, Coldboot48 wrote:
> OnePlus/OPLUS SM8550 charger firmware requires the AP to set vendor USB
> properties 17 (OTG AP enable) and 24 (VBUS regulator enable) before OTG
> host mode works. Add a quirk selected by the board-specific
> "oneplus,salami-pmic-glink" compatible.
> 
> Send the AP enable during service setup while holding the driver lock, so
> the VBUS worker cannot run before that prerequisite. The worker reads the
> requested VBUS state and rechecks service_up and the setup-done flag under
> the lock. Only a notification received during the current service session
> is replayed, the cached request is cleared when the service goes down, and
> both properties are disabled on unbind. Non-OPLUS firmware keeps the
> original unknown-notification path.
> 
> Signed-off-by: Coldboot48 <fpestudios48@gmail.com>

Same problem, we cannot take anonymous patches.

Best regards,
Krzysztof

