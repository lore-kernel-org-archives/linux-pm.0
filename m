Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310736;
	b=zlpOfghbmkz2kmvlFQZZJqiet6NEK3hN1Z8xFrU6SfZK9j2ERdVAdMh/1oTEsuGTRJ6V
	 WPZhK0XwelDeasQOzTkXA+rxfLuGI5NhGYWhQWTyRbzNEwrkrgYX2CBk8kKVXX7GmAeEj
	 2awsNo+3zWzRLQMmSr5fMPuzo73sbfKr72YgK7yrH1+shX3tRY4eCfZWgEjC333syCgWt
	 sLMffOZxokh5ANcXAIvqgl9oe5ejLtcBbeo1OOL/r2EO7tnzCnvYNZHCl35SoTP7bXBR1
	 X8nsHFcu2sFzv8BuJXQXIuh8wc+epzG6aXQNDR1KuE9GiSSiNCnbWtIAIhbTHR/TNyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310736;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6V3zM9kUoB8ow3f2KCdHw9fMq+vSha2oyxoKPVyZXSs=;
	b=cwj0nMTlUgpUL7rO8W+5z7SznE6qF+cWoVWXOvAUDKKrNKJ7tlChkFQ0dU451rX1sNTD
	 0JcZqNxmr+f40JbxWVwabANhXy4pkvgj9BU/0Z2rfJO89+FJeuhbcZHUKzVm82LtOMMeV
	 Ygv2dqxu2s5eumOno4Rs9aBSXhaMLyZz17CRXgW45ZmA56YaUsYrxkvqBCWC3GgQlsPIf
	 RrL15p09tI/Z2bkiDzuLIDleHtpUvmeJlwEcRDK5voCDUbbg0PXLK0eWjyeSk/z91B4MN
	 dlHbbpM9YLHM79RJE+r7LDkntuRwtqfI5c4oPk96Fg8N+9948aQz8qA4dhPjnTCnoFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChMRtgy2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31789606A31D;
	Tue, 15 Dec 2026 04:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChMRtgy2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFA2B1F00936;
	Tue, 15 Dec 2026 04:58:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310735;
	bh=6V3zM9kUoB8ow3f2KCdHw9fMq+vSha2oyxoKPVyZXSs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ChMRtgy2inA/RRBXg0IhKgbiM44Snb01Wope2ZL7onXxbQpmEbod8XHieGKssJGua
	 VyW8gfMIuUCTi7KqKymfyq5tHQuLwagTmnGtHbkGoOV781OdJRwGGMCwH0X6Ag5Eqx
	 +d5WFYHmootmQG0isXai3tkAqVwlQNbgVxD59rB182Gihif/HcNSALJyfjyWDwInBw
	 yzSX1IeUdABLvj/OnFJBSH/HrQyFmoMWpyJb2Bl4Sag3dvOo6hKQKFhhzFhjPjj8Kl
	 mv8az3JejLZhlu1CnPPZYnJnovQc0RtGeKA0b5sovehuL+F/477Z0oZox0dGNZAOdo
	 DZOyruJmZj6SA==
Date: Tue, 15 Dec 2026 05:58:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	Kevin Hilman <khilman@baylibre.com>, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Jerome Brunet <jbrunet@baylibre.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Rob Herring <robh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Zhang Rui <rui.zhang@intel.com>, linux-pm@vger.kernel.org, 
	Guillaume La Roque <glaroque@baylibre.com>, Liming Xue <liming.xue@amlogic.com>
Subject: Re: [PATCH v5 1/2] dt-bindings: thermal: amlogic: Add C3 CPU thermal
 compatible
Message-ID: <20261215-handsome-discerning-pheasant-8a610b@quoll>
References: <20261215-c3-thermal-v5-0-6f240546e666@amlogic.com>
 <20261215-c3-thermal-v5-1-6f240546e666@amlogic.com>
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
In-Reply-To: <20261215-c3-thermal-v5-1-6f240546e666@amlogic.com>


On Tue, 15 Dec 2026 02:33:23 +0000, Xianwei Zhao wrote:
> Add amlogic,c3-cpu-thermal as a variant of amlogic,t7-thermal in the
> thermal binding.
> 
> C3 follows the same thermal data access method as T7, allowing it to reuse
> the existing driver implementation without additional driver changes.
> 
> Co-developed-by: Liming Xue <liming.xue@amlogic.com>
> Signed-off-by: Liming Xue <liming.xue@amlogic.com>
> Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
> ---
>  Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




