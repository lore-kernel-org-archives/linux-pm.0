Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938672;
	b=PX+I1v666Z6eCpXxZ2gIh5RpUByX9Q7E+JRhuQD+suBTyJlb6xZpgvvOvrxr0JLwyd6o
	 Tk+yJDJ2uL2yGa5X4jeY+b9sGKM9XoD2UZAL9ecEIkU3zJsyxQ9r3MWWVF+EFpiARBQSb
	 j7oWhfQ/m2iaIQT/nkXLocvqtqQt8utYvf/eInWzUnsNX4nKdJjArs39hpx352euuT2rp
	 fqmNBv8sM74Krj+Ym0xvu9eUbR79nB9QtrVHSVRSFLtFf482GQVxPN1Om6EwV+Ld73lEQ
	 iqvHkW2j+GgMtvW7xbCfgVAkw6eReBKZEv8umfo2VBh0BQqU4zmeDxixNS2rWOm7VNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938672;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0VKhXA/EsrUl5ntR67p56UjArLcHgAZTfec7vRNdLvw=;
	b=CJhskwV544cYtMhO2SwzgKli+9DYjS9tCkVik3MhzpYeROg/LBJyI9X0794j2Jn40DMz
	 29wMw3bqYIanBPRwgXR4l26QF/Qs8suuoYDNmkOdoCinrTtpUXpkh5218aWQYvNBRFL92
	 Af03ABBotm9Po6qc8bqXYWxiqDhKShAeCR1ielYGx+6R2h1Dbcq+XS4xatc1VrvyKLf3a
	 s3zz9wZXN3K2QyYOebaXGEjZ6JQnB/2Bpic008YC1Y3HlwTYEvjIsylbeTXNnpOw8p5rm
	 fDsa1wyZatLXyVWMUGXz36LmkfB225bhoegkruo+blzafQzWEyfFFTXV0vH25DXmRlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PD+6agvU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B25606A31A;
	Tue, 22 Dec 2026 11:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PD+6agvU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD2E91F000D9;
	Tue, 22 Dec 2026 11:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938671;
	bh=0VKhXA/EsrUl5ntR67p56UjArLcHgAZTfec7vRNdLvw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PD+6agvUUUIRqVQzifT/VoiIMNzZmiuVUrVA7zmnIeEJA3KKIvyypTOsKJ5ft4Au8
	 Yl6OWjqNgtKoNTNDU7mzCT/Ye5OnFGsFLUSiFtm+si2uCXEhZairwAVNwm18+ur1YJ
	 X3u0GosrP9gOoqUOshwONPP5K+hJ1ikG/dhpVaNmNEK3+P1eO13b0iNupqMBwx++Mt
	 82lRFR6JYuKjlSUDRJp5AEJNp5a0rzVd9rnPBUckoxLCXlkWG63Vj7mmDj957SbhPP
	 r33MerRcZCAHF/w54/Db5gPM/FixYEAvSYBptc8UKmKVfll5pJ1eCopqdF6MRZJflZ
	 gzXQUx5OgCQlw==
Date: Tue, 22 Dec 2026 12:24:28 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mayank Raut <msingh2127@gmail.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jianxin Pan <jianxin.pan@amlogic.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: power: amlogic,meson-sec-pwrc: Add SC2
Message-ID: <20261222-tuscan-axolotl-of-radiance-acfdd6@quoll>
References: <20261219-sc2-pmdomain-v1-0-2f7aaddbde47@gmail.com>
 <20261219-sc2-pmdomain-v1-1-2f7aaddbde47@gmail.com>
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
In-Reply-To: <20261219-sc2-pmdomain-v1-1-2f7aaddbde47@gmail.com>

On Sat, Dec 19, 2026 at 11:05:34AM +0000, Mayank Raut wrote:
> Add the compatible and the power domain indices for the secure power
> controller of the Amlogic SC2 (S905X4) SoC. The indices are the domain
> numbers used by the SC2 firmware.
> 
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>
> ---
>  .../bindings/power/amlogic,meson-sec-pwrc.yaml      |  1 +
>  include/dt-bindings/power/amlogic,sc2-pwrc.h        | 21 +++++++++++++++++++++
>  2 files changed, 22 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
> index e608a0c75961..a289dbf68034 100644
> --- a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
> +++ b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
> @@ -20,6 +20,7 @@ properties:
>      enum:
>        - amlogic,meson-a1-pwrc
>        - amlogic,meson-s4-pwrc
> +      - amlogic,meson-sc2-pwrc
>        - amlogic,a4-pwrc
>        - amlogic,a5-pwrc
>        - amlogic,a9-pwrc
> diff --git a/include/dt-bindings/power/amlogic,sc2-pwrc.h b/include/dt-bindings/power/amlogic,sc2-pwrc.h
> new file mode 100644
> index 000000000000..b95e0b83f63c
> --- /dev/null
> +++ b/include/dt-bindings/power/amlogic,sc2-pwrc.h
> @@ -0,0 +1,21 @@
> +/* SPDX-License-Identifier: (GPL-2.0+ OR MIT) */

Odd license. This should be the same as in binding.


Best regards,
Krzysztof

