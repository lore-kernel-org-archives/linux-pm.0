Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895352;
	b=5kUR+VskuhpCEebG7LJ2rniedt0WVWlL7YhhBeuEtbwCYHSY4Pkg/lTtQAaTTIb53u89
	 V5saaeEVN/bmIcmzhn8zdjpuVgukh71osJ8R5NaeIdRW1FdXNla5mex+9mkZagEuGAjHp
	 GQlI4CFC3yPsF6bYcqsOWa0Oqdfg+qwKVrAcGgS7GTFkqDKRQhXl783bvYGsn1CSytjzy
	 I6k/bpXm6U/aT4SkcD3NV/GVcRVKaudyt044mSSSw6R/mF5LCnzp1aFQuKZbvcfRwvff1
	 +7D2hb5DootjhdVVhgsJ5LRu3ooUHZ0rGX5sbQ2MMlVlf8gkkKRG/31uPE4TToHnNzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895352;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TblnFGDe9OSk9ZxIerIvjPhNnK37wAb1zQPx/Y6Y/Mo=;
	b=F7W2MQ3aNWNmX7rVg6Bz6gvrecNLN52SqU+H0TacjMPQdo7REGjpfRdHnaJeUobVGxM+
	 b4IZpjCrATOE1mxm3O/02WsCW66+kEbT95ay5fCqHBR78A7tSUn1+7IytV8bLfzl0WUMf
	 P4bLvnzRiY2PnwE3Vfo01iwFqqH829J1aJGjJj9HoyBi0SoqnrnUYKtQZlqX1/dM1OPOt
	 a011uftgUptwrOCKaQOYqFx0dI2YWJu7xrsvmtfu6V4BPuFFij/Xvf9Ib5Esv+21ln+6W
	 pdkSQhhfeuADCGihR/ZiKT2oclL+ZxyyCiFTgzQQ+jPmObqM6hfadaFUzajbQM2OFtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hjou/iN/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1FC6606A31A;
	Thu, 10 Dec 2026 09:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjou/iN/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F3491F0092B;
	Thu, 10 Dec 2026 09:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895351;
	bh=TblnFGDe9OSk9ZxIerIvjPhNnK37wAb1zQPx/Y6Y/Mo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hjou/iN/mqCKJshD+DnQ+8wbRM+RH4cTn+ePqWv8QtPrH+auHSZb5Xx6wg3o0Ou7q
	 L80tF056MyytWNHnh4UZp91kqcRKtRtxd6uP3qzJXhngiaT2iaQA/RPho3sovucRKQ
	 q49HRPLwso+G9jz09Ek/3kca/RCg2m6rg2Aph/t6YXt0k2ZpmxzJk4q1ZzuqCl+dV1
	 3hSx0FIQT2T+0+LAvh41+dgt7zsQAY9/wQYfJCkXa0vq1QQcW8dlURuG2vpdGucyZl
	 lVNUeWDYLQmMoqSn0iAs5dc/VA4ygk7JJDLA3XWJ1bnBOLAftYqHH38G6xnbELYFbe
	 lZVv93EagSI2w==
Date: Thu, 10 Dec 2026 10:35:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org, kernel@collabora.com
Subject: Re: [PATCH 1/2] dt-bindings: power: Add IDs for MediaTek MT8196
 Ethernet domains
Message-ID: <20261210-glorious-tangerine-narwhal-3e8028@quoll>
References: <20261203-mt8196-net-pmdomain-v1-0-5a2afa7a2486@collabora.com>
 <20261203-mt8196-net-pmdomain-v1-1-5a2afa7a2486@collabora.com>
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
In-Reply-To: <20261203-mt8196-net-pmdomain-v1-1-5a2afa7a2486@collabora.com>

On Thu, Dec 03, 2026 at 03:37:11PM +0100, Arnaud Ferraris wrote:
> Add the missing power domains for Ethernet-related IPs in MT8196.
> 
> Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
> ---
>  include/dt-bindings/power/mediatek,mt8196-power.h | 3 +++
>  1 file changed, 3 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

