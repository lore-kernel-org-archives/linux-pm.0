Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811058;
	b=ATgp4KEb4CVR7Hax76XOMGI+fOIn4QTLQ65RBLjFOYUxhr1RL4CozsTD9SHdhoXqCH2e
	 LZnXwOErQAhV32LZlIi3jJZZjJ+5OVl83EU/tKENGvgidKT/hPM+rwZAGbJOegrA9PsNd
	 sOPSB7SyN5LAg2uNFd78HU1E86Y8OA4g4ysHO4xBhVTgCeEpK/LniIm8NdZui9q3HHy+A
	 H2jA9l303LMn7sbHTtyOuBkGgCAyLIZYnqq/kO4WVfSgMvcjrv9Ooq4AvbB/t+3SGRxvo
	 E2PHoLf4QnrH7yg6L8ghuxpZN6acH6Y+bpn0m8etc9VmuoUzx3SgB7OmhxpGdP/lAdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811058;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=wHMjX9ruMnh5UHl+lB8lErWg5TxlxCnOb1Gu47U7Gn4=;
	b=MONRb3gFL9U60E1j/qS0A+kPC9/cr0AUpwgEZn3MeZw1doPQqw8reLagGq/8qzlo4rq3
	 SNdnPPBfyllkXbZhOWI2fqvbeIQUffue9NP0OMImrecnZtWelZiKobIxk9t3LbyJfesAb
	 GIeP8OrZeQCoeGMZ1HWMIuzKdFEBu7V0b3L8ZaVrKYCA6g5a3jPvjGzcsfgow9vxy2poQ
	 d+7iu/K+QVU0WX6zYp8/0OoGUxoERE7x02ARGwY0RU8C5Y8QjEPdGFMYXlebRGbRsayRo
	 /0AtVQa0ysXJSvQxv92X8auqtCX8Q6Bg86E4giXQzhEP+iYvetVG7kLZSwyTIct911g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ijbwhvL3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C46606A31F;
	Fri,  1 Jan 2027 13:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ijbwhvL3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30E0B1F000C4;
	Fri,  1 Jan 2027 13:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798811057;
	bh=wHMjX9ruMnh5UHl+lB8lErWg5TxlxCnOb1Gu47U7Gn4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ijbwhvL3HSWesxLEkfh50wg+jSSFkmOu2f5+TtYGEvnYPkzTU2PgY0TGic1cLrYRE
	 rcWUaqea5xKRuAz4zTz/H1TtP7zpGLrygDE18CsVLi8gsAG3JLTIDs2/oHRJMsD+tW
	 nf5/8V4yOCIg1EgCiv1Q1gfo+p/TC2k1AWn3skDX4aRGn3NJl4bb6IB1w63UQT7EfK
	 fvdCdwIrXOQ9n5m2ZwXGtOfmCwKJKSyWTR5rcRgofNdbJopb2AyVV2a9jyiSodpB+Z
	 o56KOXGjjUvIOwY0+6HOciW3X6xjiztaCRacnTJVVlXMjUg0j+vsFvaPaSLCyw84ff
	 GjEjpa94hC9fA==
Message-ID: <87c2d395-0bc5-4ef9-9845-3b49af159fef@kernel.org>
Date: Fri, 1 Jan 2027 14:44:14 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] power: supply: macsmc-power: fix unit of charge
 counter
To: Anisse Astier <anisse@astier.eu>, Janne Grunau <j@jannau.net>,
 Neal Gompa <neal@gompa.dev>, Sebastian Reichel <sre@kernel.org>
Cc: Satya Benson <satya@benson.earth>, asahi@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org
References: <20261231144217.67479-1-anisse@astier.eu>
 <20261231171324.9615-1-anisse@astier.eu>
Content-Language: en-US
From: Sven Peter <sven@kernel.org>
In-Reply-To: <20261231171324.9615-1-anisse@astier.eu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 31.12.26 18:13, Anisse Astier wrote:
> This unit seems to be in mA*s and not uAh, as it should be in kernel
> uapi.
> 
> This can be seen easily with a simple test:
> 
>      cat /sys/class/power_supply/macsmc-battery/{capacity,charge_counter}
> 
> With 70 minutes of discharge (sleeping, mostly), I lose about 2% of
> battery capacity, and charge_counter reduces by "333170"; if it were
> uAh, it would mean I have a ~16Ah battery, while the current charge_full
> of my battery is 4.2Ah. As mA*s, I get an estimated battery size of
> 4.6Ah instead (FYI: design size 5.1 Ah according to charge_full_design).
> 
> On a charge cycle of 10 minutes, I see capacity increasing by 10% and
> "charge_counter" by "1591643"; and I get the same result: ~15.9Ah
> battery as uAh, and ~4.4Ah as mA*s.
> 
> After this patch, the reported unit is now coherent with document kernel
> uapi.
> 
> Signed-off-by: Anisse Astier <anisse@astier.eu>
> ---

I'd add a Fixes tag here + CC stable.
Otherwise,

Reviewed-by: Sven Peter <sven@kernel.org>


Sven


