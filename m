Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933646;
	b=k2llUbqiYuu6EoooL/Xn9yvIDvm+RwnQ4eogWpXQ9vR7CSzughcMRLBYeC34tHs3DmZB
	 iGwPQ20fo2kWy7TnacHdj9pTFJjvQucfVBBKaQUCYI5L1gmmcun1Q6EUj1uC3Jgy1hVFr
	 evgRCJcxIfKeUJoVJtPXMLQe7JgynE3Wa5k954xSqfngQf9pVmzzW26sNXkcAJp4vtIcF
	 I0501UPgxoWz3hPwWliFgRyw0XU+YWwRllConuw4RH5DB0d8Mv6zaKbUxfPi7jH/2QTsI
	 P+IIuKm4XY1bx8ot0mVMWhD+kbmlyt0JF6VV/J1lxkh7l3UlQU0heuB7AFckG+RvOgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933646;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3WmWGhw+lxchCreVWTUV3xxft25lWhwPgRmCjHb5akg=;
	b=gFWFN+2Q3uauXq0tnMvdSHcZQ7NFtpfzlhh4PEzPxNoDvNbUzgKtQM++AsyNNHUdsj2p
	 rZUhxuyN7os75yYZaNS8eI3p8Gj/lBUNVjG3KAABGcczJpD3Pkug8QXIRf02U1ljJp4TC
	 prNgVBjVkXsnqnxWawTng2U5fswrooAeKUQjlUgnyO4BOV0nQjkq0EqN16KlsgDquWM+0
	 loc1DFu7OiaMig5Ermq2UNeI1r2L9cMeR2L12VLjwapn9weJP9DthOpyibJDj8/e+cH3b
	 VYbh1Mv6wr1hOWzkQjeDEkNQxcMVuf29zP2S5oYE8VN0P2XTLH0Xx7p2slEPvy3hHMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUWbUuvH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 784F7606A31A;
	Tue, 22 Dec 2026 10:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUWbUuvH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E0C91F000D9;
	Tue, 22 Dec 2026 10:00:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797933646;
	bh=3WmWGhw+lxchCreVWTUV3xxft25lWhwPgRmCjHb5akg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZUWbUuvHnMxVfg6hjRtOUoxLjuHMX0s55zzutqVO7qcd4VXdkiSddisLzRC2Yd0Xq
	 ylEZeLthmm9PHcochoTsv/96YhZOkupzlg7lPMVjbnOf+z319zs0POt+Yo9ixVFdu8
	 U3TQXtmejxAIABxA1Rd4bdCQOGOR/WlkhdAQyQYw5xYd5FLnTICBRaWxAmZc1gUINS
	 eJG3C6Azq2Z7626uvGtOFogiv+J1b4/G2U5lpZjWCf59lsG7PjjT8h132P776c7SBy
	 sEQZF5si6r5hoKtAENPWdasrTI/MFLM78xGqZExE+R70d1sgYAYjUtl8jdlERu+FfI
	 zMoccCyzrKDPg==
Date: Tue, 22 Dec 2026 11:00:42 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ben Grisdale <bengris32@protonmail.ch>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Matthias Brugger <mbrugger@suse.com>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, 
	linux-pm@vger.kernel.org
Subject: Re: [PATCH 2/5] dt-bindings: mfd: mediatek,mt8195-scpsys: Add
 mediatek,mt6797-scpsys
Message-ID: <20261222-spirited-flying-boa-56e8a0@quoll>
References: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
 <20261213-mt6797-power-domains-v1-2-2bb5854f6ed2@protonmail.ch>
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
In-Reply-To: <20261213-mt6797-power-domains-v1-2-2bb5854f6ed2@protonmail.ch>

On Sun, Dec 13, 2026 at 03:26:10PM +0000, Ben Grisdale wrote:
> Move MT6797 SCPSYS to the new power domain controller binding, where
> it is a syscon with the power controller as a child node. Add its
> compatible there and drop it from the mediatek,mt2701-scpsys binding,
> so that it is only described by one schema.
> 
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
>  .../devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml |  1 +
>  .../bindings/power/mediatek,mt2701-scpsys.yaml          | 17 -----------------
>  2 files changed, 1 insertion(+), 17 deletions(-)
>

Feedback from Sashiko looks reasonable and I do not see it being
responded to. Dropping from DT Patchwork.

Best regards,
Krzysztof

