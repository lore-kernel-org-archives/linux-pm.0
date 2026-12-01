Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104218;
	b=2OS+DUj6nyCAYXgguRswxQucjCKJILskw2BSpQpmf7BNxTuhx7xPqRnRCjJpx5KCMdWY
	 3HhRIvThxl9JRWtH5kB9LV6C69aOlAkH4TT+0pyQoxW6zhuR9OIyuJcLCcWiWDA4RHKnm
	 XNQkK0D4ExlPpqy3GCBuO4s1XyA459wwO+pplc7cWsM83WKW0YBuiGGmI+jHcsM40sUVW
	 ryyhztz4FfNQ8aX6hMM/RFOzXWvLWucCmlT5/ynthOiyE0dqKft5S+yvSd6A5V07oLOzk
	 fHL+qosEEntSAbQFCuTS6d2NFwJbyHMy5XEOfn7Lihbkgydvv4R2TLYNM3lcLGGaqcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104218;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KVnN9/cOjp1uxFJoaYyRKV5ColpwRgcqW1T9lvQANII=;
	b=Rel9slI1r1bZ9owqTJ1MqkPLu4L/5MwlEsr1L+HPOO5eCybzqbZs9baT3IJb/dQ7ZdgF
	 XCi5XK0gVfsr1m6DEuzsqKE98oBDI8nHZUE6sVQPw735klZPKflxVVZYLZZK6HXawlDNV
	 7wqRQFjuvtg1RqyYekffxDU0mSrqxCi1XbPdg/cR1aupTDjFLnznREpfc+47JSTX9/+gi
	 kSh6akjJmeSSHpIW7mXeWaDeJQM7aLzmDWRK26qDxEGoeODIc65T4+D/q2jW8J8lW3GI+
	 27o9nmtDqGCad8JIm6XW5LQthFVezd6rmHgDlIKLu7Et0J2cnaQcWFakHtR+avDFILw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9RZ9KQV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B7A606A336;
	Tue,  1 Dec 2026 05:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9RZ9KQV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CD181F00899;
	Tue,  1 Dec 2026 05:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796104218;
	bh=KVnN9/cOjp1uxFJoaYyRKV5ColpwRgcqW1T9lvQANII=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A9RZ9KQVxI1Pv9wZKdV7a5T4SkbX00dX/dBaUAtqg/NMtG0EhlamXN0awFJkIdxGm
	 IvqCV3Ng4moiccC2WKoBO+7qLmZ1EDzfFG8tHQ2q0sde1WTx5j172bXpNNbNujIWRi
	 IA8VQ+oP8PzWqUD5pL76BPJJlFy98ZUIdURAcRf6EJX9KBAfAnn/eiBssetK1Nu5Rk
	 pIrIKGZQiTeDvwtQlJGK4ELPuOcAkr4spStEOK5Xso7HTBjXz5rTny39EKCt/AfOlp
	 Y2htuhatVXlo1L4vt2xZqEvlNU52AQed4CI9TYmruf3FoGGZYetD5u8pBBBqDr16Xy
	 kckPqW1+PLTTg==
Date: Tue, 1 Dec 2026 06:50:14 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Chris Morgan <macroalpha82@gmail.com>
Cc: linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
	shawn.lin@rock-chips.com, linux-pm@vger.kernel.org, heiko@sntech.de, conor+dt@kernel.org, 
	krzk+dt@kernel.org, robh@kernel.org, sre@kernel.org, t.schramm@manjaro.org, 
	xsf@rock-chips.com, Chris Morgan <macromorgan@hotmail.com>
Subject: Re: [PATCH V5 1/3] dt-bindings: power: cw2015: add cw2215, cw2217,
 and cw2218
Message-ID: <20261201-true-loutish-hamster-acd5fe@quoll>
References: <20261127192330.610452-1-macroalpha82@gmail.com>
 <20261127192330.610452-2-macroalpha82@gmail.com>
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
In-Reply-To: <20261127192330.610452-2-macroalpha82@gmail.com>

On Fri, Nov 27, 2026 at 01:23:28PM -0600, Chris Morgan wrote:
> From: Chris Morgan <macromorgan@hotmail.com>
> 
> Add bindings for the Cellwise cw2215/cw2217/cw2218 i2C interface
> battery gauge. It is similar in function to the existing cw2015 but
> with a different register layout. Each of the cw2215, cw2217 and cw2218
> only really differ in the minor specs and the hardware ID they display
> when queried. shunt-resistor-micro-ohms is a property in use for
> multiple devices so not appending a vendor prefix to it.
> 
> Update the minItems and maxItems for the battery profile so that the
> cw2015 continues to have a min and max of 64, but the new hardware has
> a max of 80.
> 
> Signed-off-by: Chris Morgan <macromorgan@hotmail.com>
> ---
>  .../bindings/power/supply/cw2015_battery.yaml | 41 ++++++++++++++++---
>  1 file changed, 36 insertions(+), 5 deletions(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

