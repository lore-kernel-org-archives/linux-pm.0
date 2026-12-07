Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657394;
	b=uXdCrZ6LwvIBpdPHagxWuXAVOu/CiW0mQR6NqEbiVYsLpgBdmo5Vq3OPUvI87hgikJyM
	 iimzt2WzOjFv3WN6As6IFZbj/5k7RyLT0pWuB6AN+jOfhhM96zy0zl9I8rp8KNyPJFiNK
	 nOvxBhpAH7g0jiz5r4L6Qn28ZtNn4hvyMc9m4w5Ji9gQZhr3aOo9IwP7k2o0nUWvVsAOF
	 jBT/xJnGl3kgyjAJPEvOYVEDAjQE6b2DCT8wzqP7PDECjaustq/WSjyEaazMbAFYr+fcW
	 7jjxrIxB3nneUZ4FQOU4lPZB5ohaPsVsi7p48Fq01ePiuJ2rzEdUwTw350PNALv/07Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657394;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=c9kLIZtmvmiTyavCdRf6JCV2O29t+AvgVN7aQKOz2tg=;
	b=XxeKanKY+JMnWeb8An8MlVcG/Ib7t40IxFB64Xfa57gJbxGBS0dxPMIh77hE9UaXdpnz
	 KU2QDw3fgKFK8KVao8an8seKq6WAX3LMtbNd9B2KWOGTOwI3GltopBhfqcar50+N594ao
	 xPQGeaIzlV6tQKekGd2z6W7ubv9xpM9h0GTBT4pkb8pbherwpFkW69seOHxaoqvoniZV5
	 FQ/kXRjIqcaQZvKKduhJhh6RuOFMNyqIk7mJwTV5P/sy7hpmlj6hvjznhmdLibER4DoRK
	 zjD6kMQlq9VwAY8XTEhKctljJFnp4d4XPhlsyu40yxw9he+nkrmcjjQ9e6f3kLXIBZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGOq8gwX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEB6606A333;
	Mon,  7 Dec 2026 15:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGOq8gwX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 323121F00A10;
	Mon,  7 Dec 2026 15:29:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657394;
	bh=c9kLIZtmvmiTyavCdRf6JCV2O29t+AvgVN7aQKOz2tg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KGOq8gwXx8IHxcROGH+qBK0x6fLS5x2uFtbmGtRoBslhTnQxYk+7n8ln9EybGwLfG
	 yWn7SXKUg4F2EXwWJm1Hgz6UYW23eD/CI3btkRArqbHscj+dPaNNKPXHSYgMCHyKnG
	 CdDgvzRtpJLEIE2ys6jZl3XsT0v84e2A+bnhWrEhkK3Q6raFEb4S68INIGJWplmJye
	 V1QiagptXS2CAkkz+DrgKPfYMoIQrNGmDlgo3s3dLtA/G2QeGCArVIINAUuqyOHDA6
	 3ksKB7/Esr8AHM1GDKAMORR6x3c7/tJShb4sxk6sIdlLzF6L52mYIb9Tdcbii6mPM/
	 vy+X/aOSJ13oQ==
Date: Mon, 7 Dec 2026 09:29:49 -0600
From: Rob Herring <robh@kernel.org>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-pci@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/4] thermal/of: Add thermal_zone_get_zone_by_node() API
Message-ID: <20261207152949.GA27187-robh@kernel.org>
References: <20261125-glymur-thermal-fix-v1-0-b93a9feae156@oss.qualcomm.com>
 <20261125-glymur-thermal-fix-v1-1-b93a9feae156@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-glymur-thermal-fix-v1-1-b93a9feae156@oss.qualcomm.com>

On Wed, Nov 25, 2026 at 11:17:41AM +0100, Manivannan Sadhasivam wrote:
> Add an API to allow the drivers to get a registered thermal zone from OF
> node.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---
>  drivers/thermal/thermal_of.c | 21 +++++++++++++++++++++
>  include/linux/thermal.h      |  8 ++++++++
>  2 files changed, 29 insertions(+)
> 
> diff --git a/drivers/thermal/thermal_of.c b/drivers/thermal/thermal_of.c
> index 9e96fb1b033e..e38f67c19c8e 100644
> --- a/drivers/thermal/thermal_of.c
> +++ b/drivers/thermal/thermal_of.c
> @@ -530,6 +530,27 @@ void devm_thermal_of_zone_unregister(struct device *dev, struct thermal_zone_dev
>  }
>  EXPORT_SYMBOL_GPL(devm_thermal_of_zone_unregister);
>  
> +/**
> + * thermal_zone_get_zone_by_node() - get a registered zone from its OF node
> + * @np: device tree node of the thermal zone
> + *
> + * Thermal zones described in the device tree are registered using the name
> + * of their device tree node, so resolve @np to its registered thermal zone
> + * by that name.
> + *
> + * Return: a valid thermal zone on success, an ERR_PTR otherwise (-EINVAL for
> + * an invalid argument, -ENODEV if no zone matches @np and -EEXIST if the name
> + * is not unique).
> + */
> +struct thermal_zone_device *thermal_zone_get_zone_by_node(struct device_node *np)
> +{
> +	if (!np)
> +		return ERR_PTR(-EINVAL);
> +
> +	return thermal_zone_get_zone_by_name(np->name);

Don't use the name pointer directly. I want to get rid of it (we store 
name with and without the unit-address currently).

Rob
