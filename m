Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804682;
	b=mZYt+NvIMaBIHZubwgMta3sQxXFPmqo+11itkQ3YAzax5Z8Ad1XJsX5vIFOOgeH3laTe
	 Jz7bwNe92tgth4y9Y9KS2B5r7SpbYl7BP6MldOgpUJwfuFg7tQUg5YXdS/kkzZZ2H/115
	 eqbG8CG5B83u6BZ5hL8mympZNWFwTDywhcqDr59ooBBJHN8P6RQ0vky4oz5QCdyQt7GW8
	 KGjnZXBqdftYkULmgO6cQInS9pB9kNpNgYktdIW/7CLC9/mY3bj5M3q30H8XdeWHwW7QZ
	 KAB/W3c+HpYt9w4sE1U2LCDFhGlnpo1nCfAky54vwD/li7JJPOaCMkTOn0rvBjarZgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804682;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1mtiw6gLaiErDj1xEl7cXtS4+VgTPYpFJYLo4bYxRXs=;
	b=3qyn7g3nckm8o0rHmxDeTtWGUfMG8IucVMPI0xwWJt17D0hxS6F7oemik9D+JN3JyTGb
	 vDUiPvNdMXH/2gNNRfOjLgrA+KK8sGUWiQJ6wKcwgIn2q3Mex1VTP4X9l4AWawbIUBMQI
	 5e6CCecyla1Inz17JZbcKxxDOpE41KWGd2AxbF1D6BeHoWQfk07egaYqRJxRo7A0HmBUM
	 Z4Hu7pG4Ko5U8GeBE6Z2b7jZsn6oXrG4LbB4T5GwOK+1fnA8GcnBKiUWOL83GdBJ/B9iX
	 /c3dE9S12BXP0kha8ulfzHD1OH25xzK/lLpg6AZOcMd08cUMuR7DHN8L/FCX6P7xthQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q8/iiTBs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1504F606A31D;
	Wed,  9 Dec 2026 08:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8/iiTBs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5CD61F00936;
	Wed,  9 Dec 2026 08:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804681;
	bh=1mtiw6gLaiErDj1xEl7cXtS4+VgTPYpFJYLo4bYxRXs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q8/iiTBsHhvdQomaU7VWA+FvHE5RmDPXSkvWkU8kI1o+qKBL9VQk8esHpas/zlQ56
	 dlsLRi9HzXv3rLEqMm5YmVPjGYQUFgWVDhIxc9UAXGP0Jth5jpJUP63TrXWqVjnh/3
	 7Zc6YDm1tQVC3hmPMJFC1wkxDbnxInlPCrgQ0dRvdQR9th0IbaAuhNJknzZdj+JrS+
	 5pjT9hBULvi1dz+orRHMbYFoPpKVgpV39h670JiwrVOBlWs7axZvtZP21TeElIAC9R
	 f88WDgPKk1HJBb54kbbx/d/pX7zsht6nq+BcmVRolGJdRNq8h7HoB831Gk/kW62Bui
	 ontjRtMsGuvIA==
Date: Wed, 9 Dec 2026 09:24:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Prachoday Sutar <prachodaysutar7@gmail.com>
Cc: sre@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, pali@kernel.org, afd@ti.com, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] dt-bindings: power: supply: bq27xxx: Add BQ27Z558
Message-ID: <20261209-ferret-of-ideal-adventure-0d4df4@quoll>
References: <20261206082501.10506-1-prachodaysutar7@gmail.com>
 <20261206082501.10506-3-prachodaysutar7@gmail.com>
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
In-Reply-To: <20261206082501.10506-3-prachodaysutar7@gmail.com>

On Sun, Dec 06, 2026 at 01:55:01PM +0530, Prachoday Sutar wrote:
> The TI BQ27Z558 is a single-cell fuel gauge documented in the same
> Technical Reference Manual as the BQ27Z561-R2 (SLUUC54). It uses the
> same standard command set and register layout as the BQ27Z561.
> 
> Add a compatible for the BQ27Z558 with "ti,bq27z561" as the fallback.
> 
> Signed-off-by: Prachoday Sutar <prachodaysutar7@gmail.com>
> ---
>  .../bindings/power/supply/bq27xxx.yaml        | 72 ++++++++++---------
>  1 file changed, 38 insertions(+), 34 deletions(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

