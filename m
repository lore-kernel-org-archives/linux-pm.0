Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028103;
	b=moDVUDXWh7bhtmUFSrhI+t315GmwD8tPyeN7fxOa4ewww/6aXjGyKMFYexvgvzXJmIq1
	 fQQX9O0UlmyzF5Qm9wFks2AQykivE/xQWLXh9+FlUafst4ZAdjHbfwuDh5ePK8ijikI3+
	 Xn5GC2vT3rdpC3yJcWcN+KiHXBQnsvdvSkc2i/a9/2lUdP9Qbe6k1+IPP8Sc8fRnjegim
	 iXyQ3Ajmfep0ULM5t8fiYzXAt7vStbXeIMJXmmjcP+ZfQ4AuiJc1isygQbGAdQQVrMywd
	 uQfWN3JZBZlx/TIQJqehx79P0jUCVYeIo5AtVYBN2DCXKRNrrYdmVYR+RypHL6kGdcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028103;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PUonY1/buSp4ikkpKZZpu0P7oc5hhj9czRlsIn1wWJU=;
	b=0/zfI3cLBkLJRHCRmhIPjDbNc7vka68sEhSaig2Le5pb0Smkdbu8HI7hmSdjyTBUCVpK
	 L3TCmNaJUcSAKbgP/0GT8rtR2lxVLjQ7DteSM4D7pbNiDL7/aH78y35mQprRO6KEWui2P
	 rwsVVUKTKQiTgL7w/qBjOVE6nQ9mlQvzXjj6jeD/MtIDXFhHci6y1Oy+wvBAUv7uRaHQW
	 1weBakRWj+xMJn+dBwySpYZIqi5WzX5mbu/UeXIuNtVLv5vd3nrJAdg4grcxBMXYfAoj7
	 mEwubxP42pBZuWZLxbfeQts5ncN754GRPgv9KQVcs6F/rQ6F+xUQ3ExjPCM4OJc+HaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHZ3hbtS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E434B606A338;
	Wed, 23 Dec 2026 12:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHZ3hbtS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 816FE1F000DD;
	Wed, 23 Dec 2026 12:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028102;
	bh=PUonY1/buSp4ikkpKZZpu0P7oc5hhj9czRlsIn1wWJU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lHZ3hbtSDXpy9I/s8GzPuEqCfEQXdh4isS+KABfIwZwnqlANMa0gUuhdFDAeYx4Sh
	 r026SJrTMkpn75iZavEHVYAyuoq2CfgKOCCoBXrMUMGGZcyaJJdk++KT4ytNBXmsQY
	 YUEpgZdcYQphS1bYurjWdaPAd/GEcTS/ToPegUkenWSyeNtZWuhrl13sIEMC72aCol
	 OVVbCqNcMB5vcEdKjjpwiNpirqHHCgZArfk8peag34Cqgjf31FcBG2wCeNL3qYWdd3
	 h973ooK+CTmqZd0yw6+aNkEdA4uZJVULEvMiaEJ+BXoI1iKhBR92ljfxbsJdZO2EFg
	 rIkY3Rk1Cp9Vw==
Date: Wed, 23 Dec 2026 13:14:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Lorena Tanase <tanaselorena3@gmail.com>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	conor+dt@kernel.org, sre@kernel.org, linux-kernel@vger.kernel.org, krzk+dt@kernel.org, 
	daniel.baluta@nxp.com, robh@kernel.org
Subject: Re: [PATCH] dt-bindings: power: reset: Convert Axxia reset to DT
 schema
Message-ID: <20261223-stork-of-famous-weather-fdaaaa@quoll>
References: <20261222155756.17593-1-tanaselorena3@gmail.com>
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
In-Reply-To: <20261222155756.17593-1-tanaselorena3@gmail.com>


On Tue, 22 Dec 2026 17:57:56 +0200, Lorena Tanase wrote:
> Convert the LSI Axxia AXM55xx reset binding from txt to
> DT schema.
> 
> Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
> ---
>  .../bindings/power/reset/axxia-reset.txt      | 20 -----------
>  .../power/reset/lsi,axm55xx-reset.yaml        | 33 +++++++++++++++++++
>  2 files changed, 33 insertions(+), 20 deletions(-)
>  delete mode 100644 Documentation/devicetree/bindings/power/reset/axxia-reset.txt
>  create mode 100644 Documentation/devicetree/bindings/power/reset/lsi,axm55xx-reset.yaml
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




