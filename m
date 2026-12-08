Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689333;
	b=Vca4CSDnDc0OrM3SSA8qrT34SKFeYh99vaCNxQfXP0mlIoz5i4fczBTB+Jvbf5FAoib3
	 8W/pLt30PIoGDxBVkKd/BlZURBsvzd1X0y/P9P83gn9cTaOplqLQxSx09+rsZPCICkaW2
	 x2dtwCAbc+BaqRkMvKuLBOHJ/Dy4VJB9XE7qM76lKYHfh0j9jUE5TK38tN0YDZUv0aMTX
	 K3U+queRTyMjtT4V3xnhsvh806hfNm9D8SzTMrd2ci4v+MsrCuUOpzO1GlWmsPqGI9qcx
	 70IRhZSYYrGk0WvG1N+juIRUqRcvqfdxPTqqmUGtP4vl/+6IefMphDixhxjewbzBLog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689333;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dsHK1hLr4UpHW7NHc1xgq5S/IzzWmdh4lIDd2Hg9BVw=;
	b=RWLYR8fYrKCtOe/cl3muLB3P4cRkQjT+gsD9KUz3ixRCj63Q+EZUdSZFU+9XahkVm9+R
	 oFjzUVBnTxFpG3kzawuqFKM86HehsPiPYcmhRRue3IEZvebedWuH5VGrmTWx/VYgEx8FF
	 FBYqwjGoHBqeoobBVmnBCo6MRE/1G27xAfdHtLAxs5J/BhBadhrs+TaXxDPuFdw46UNQp
	 SVOTPUefwhB+InZPpWYvCQlX73i6n0qCaVeB+wKIwadWrqNLdqUgsv+wzAh8dML2QEUEg
	 IThDE5fvAJp0NpXrT8YeupVdkvOWVFWHS4YZnuo3IKjwwo+GNQrIidfub2HYAwNc7cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opRdnHEB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 254E4606A31D
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 00:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opRdnHEB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BDBD1F00A04
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 00:22:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689332;
	bh=dsHK1hLr4UpHW7NHc1xgq5S/IzzWmdh4lIDd2Hg9BVw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=opRdnHEBr2+xGr3I4Hiw21FhII3nrgWCZkJetGNjB3NFReUQmYrsD8NJ+KUQiL1xd
	 IqRmK7DskLCzfo05t2F6teLbkZzgK7nxwewSxrePFR6CnEOUx7jiYLm5dSx4pfjg21
	 UFli/yhI3dRvWmSQUEqvaLDMyJp1BNxBtYy0pZg0LT6outlgxjlkAYtDY1bzr2JLOK
	 tiKjz6RjrTmBdkOnzHI19Zh4MRBjhxSAnVCth7OzUc2ovTXLJpyAbCLUPjmqEyDcxe
	 6wpRLKzkCOb+MwPBZNOF/tyE2NqdEcZsGgtZRKryOjEEjHtWvxwbltyxo8KM23LMG2
	 wkZPZOECNhpgw==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c39f43238fso942661e87.3
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 16:22:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGkdTR0izNeMdt/FT2218U5iOdazjHnnEoDIWY3ZM4WVoG3PN/iQbNZykTuix1tBnO7jtqOPnC8yA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFWK6j/qiw9Tvp/rqO7D1JCDEOknvnuMfXQPyGXp7hHuFb6IqiP
	yDqA+e8z7k+gqWzJvv5Tomz3Uh9DKWEpOvtP7erEaNk/7AhW4w9ROkUKyiCvPdkx2+WipkfpKf3
	LUPEC/sCMUwIB9O+F6THx/etA9OJ0z54=
X-Received: by 2002:a05:6512:6384:b0:5c3:97bf:f3b8 with SMTP id
 2adb3069b0e04-5c397bff57emr1323099e87.47.1796689331421; Mon, 07 Dec 2026
 16:22:11 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123-ux500-dma40-powerdomain-v3-1-823bd3879d2c@kernel.org>
In-Reply-To: <20261123-ux500-dma40-powerdomain-v3-1-823bd3879d2c@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 8 Dec 2026 01:21:59 +0100
X-Gmail-Original-Message-ID: <CAD++jLkPQotzvBkEgGxVBqr+teffF0ZA+ugcugSuFAQSEK-LxQ@mail.gmail.com>
X-Gm-Features: Aa3M54pugRaMy8HPGko9kYGJTX5Ga0PaD6D6bLHO4jfedcwRhRbqLcrHJtCTWMk
Message-ID: <CAD++jLkPQotzvBkEgGxVBqr+teffF0ZA+ugcugSuFAQSEK-LxQ@mail.gmail.com>
Subject: Re: [PATCH v3] dmaengine: ste_dma40: Use power domain for LCLA SRAM
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, linux-pm@vger.kernel.org, 
	Frank Li <Frank.li@oss.nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Vinod,

On Mon, Nov 23, 2026 at 1:02=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:

> Replace the LCLA ESRAM regulator with runtime PM of the SRAM device
> owning the ESRAM34 power domain.
>
> Use the existing LCLA SRAM phandle instead of the never-set
> use_esram_lcla flag and the obsolete named memory resource.
> The bool indicating if we use LCLA SRAM seems pointless, let's just
> check if it's NULL or not. Simpler.
>
> The old use_esram_lcla path was not used by any device tree, so removing
> it does not break compatibility with existing DTBs.
>
> Acquire the SRAM runtime PM reference when allocating a DMA channel,
> before taking its spinlock, and release it when the channel is freed.
> Descriptor preparation can run under a client's spinlock, so it cannot
> synchronously resume the SRAM.
>
> Acquiring a handle to the SRAM can fail and then we defer probe.
>
> Since we can defer probe(), probe() and friends can't be tagged as
> __init anymore, and it's better like this anyway.
>
> Keep a stateless device link for system-sleep ordering without adding
> a runtime PM dependency to the IRQ-safe DMA controller.
>
> Suggested-by: Frank Li <Frank.li@oss.nxp.com>
> Signed-off-by: Linus Walleij <linusw@kernel.org>

Could you apply this patch for v7.5?

All runtime prerequisites are merged in other trees.

Yours,
Linus Walleij
