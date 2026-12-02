Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231532;
	b=J92xn/qTVFVTYYhZXY8W/hiw9MrcjWjItUpviF2dVFyxPXhvvIh0MdoHQMtumWvz/kiq
	 Oi8xLhGc/u4vwDY3gCXmODqOHU4WiP1lZJaN/3qnhsGSZDVmvVOVOYKZGXEUrjxJMKYYU
	 7kcL7/J6icP2pwYUcZIFA2SP2kUybQD+rLO+hkU/5UcRvUj9IkTUDdOJOguJnMoHWWxp4
	 6K+nDpNHPbT1CLpTW81Daw+k4tFr0jqHlyQ+kWN1PYHOivRshawfi1+Jah9odQtnVHmUd
	 f/0Es6wM58jg7WxqG6hX3lMPS//wWbxESCLtqG47WT/XTZE6tJK4QPVv4WufV9zEE0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231532;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=pYUVs/Du88F4RvpjlFJR1YyLhB2EIfSuHcYVmBx+NiU=;
	b=PS+8mBJ5ZivRQIq7l6W7ljTK3rZ/X6iq209x24BHkaTVgH+1xSzd7ISuxBvrVnZfReBU
	 YFS9Zag1YqOnUHX6yrAIaYtgRXBVy23ctd3dMcLdYPOOpBl0i9+2f4Z2TO+qEDTETVnme
	 tYe98+bOavnvuxTVaNVRmYK1c3UkkuqGACvsLNaRjmnvLWYd1Ia3tapVxMaq6fEBTLbfL
	 5FqxpV585FJpfM1E6TIFUuCCeO/W34GtjFrX7ktO3PFgSg+ycrmBRcsdrg3JWo3b4UBmR
	 CplG+pVn3v8m1liYl3+BxqjpiMeP14I9uGYvp1BekwUVizcEieRLObnQTHq08k8ZFpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTzvWdgj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D86606A327;
	Wed,  2 Dec 2026 17:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTzvWdgj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 859B91F00897;
	Wed,  2 Dec 2026 17:12:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796231532;
	bh=pYUVs/Du88F4RvpjlFJR1YyLhB2EIfSuHcYVmBx+NiU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JTzvWdgjHWfDKeRQrHTkEMZiRD0B/ddfW8ugC5gw4BEa4QscdL/RuVVgDPRms5BnD
	 wIJdOYmEzmVItQb32PAGmuilqrd+VwnHFxLJrDlL+UaFurp+dfeGHw4XcFNnIQuBhp
	 O4qQ0//kX9O4FMN1jK6Yp6tl0jYEihUuuNp/W/upfRyVVYqJax9vXHiVN6eDuc5czg
	 CqQa0VOV6DGTnH4Apc7ohC51zRVsOQkHVUJelf5LAH1b8RLq9tb9VwddkrA+SqpbfS
	 56W12YPOKxPA/kNKJLDVC7AyP0hqEpw5jQl/tQavNcGUFFXLNm2d37Mqc/h3G+bmZD
	 741OVN4dSXNeQ==
Date: Wed, 2 Dec 2026 17:12:05 +0000
From: Lee Jones <lee@kernel.org>
To: Stefan =?iso-8859-1?Q?D=F6singer?= <stefandoesinger@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Ulf Hansson <ulfh@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>,
	Navid Ghahremani <ghahramani.navid@gmail.com>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
Message-ID: <20261202171205.GB98551@kernel.org>
References: <20261120-zx29usb-v1-0-b0433258e51b@gmail.com>
 <20261120-zx29usb-v1-2-b0433258e51b@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261120-zx29usb-v1-2-b0433258e51b@gmail.com>

On Fri, 20 Nov 2026, Stefan Dösinger wrote:

> This patch adds the parts of the zx297520v3 socsys controller, that can
> be exposed via established driver APIs to the MFD host driver, so that
> drivers in the respective subsystems can consume them. For now these are
> a reset controller for Ethernet and maybe more, and a power domain
> controller for USB, GSM and possibly a cryptographic engine.
> 
> Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>
> 
> ---
> 
> This series does not contain a driver for the reset child, as
> implementing Ethernet is beyond the scope of the series and needs other
> prerequisites (namely pincontrol).
> ---
>  drivers/mfd/zte-zx297520v3-crm.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/drivers/mfd/zte-zx297520v3-crm.c b/drivers/mfd/zte-zx297520v3-crm.c
> index 7c29a860be3f..3d542e3dd7b8 100644
> --- a/drivers/mfd/zte-zx297520v3-crm.c
> +++ b/drivers/mfd/zte-zx297520v3-crm.c
> @@ -23,6 +23,7 @@ enum zx_device_type {
>  	TYPE_TOPCRM,
>  	TYPE_MATRIXCRM,
>  	TYPE_LSPCRM,
> +	TYPE_SOCSYS,
>  };
>  
>  static const struct mfd_cell zx297520v3_topcrm_cells[] = {
> @@ -42,6 +43,11 @@ static const struct mfd_cell zx297520v3_lspcrm_cells[] = {
>  	MFD_CELL_NAME("zx297520v3-lspreset"),
>  };
>  
> +static const struct mfd_cell zx297520v3_socsys_cells[] = {
> +	MFD_CELL_NAME("zx297520v3-socsys-reset"),
> +	MFD_CELL_NAME("zx297520v3-socsys-power"),
> +};

Where are the drivers for these?

>  static int zx297520v3_crm_probe(struct platform_device *pdev)
>  {
>  	struct device *dev = &pdev->dev;
> @@ -77,6 +83,11 @@ static int zx297520v3_crm_probe(struct platform_device *pdev)
>  					     "Failed to deassert reset control\n");
>  		break;
>  
> +	case TYPE_SOCSYS:
> +		cells = zx297520v3_socsys_cells;
> +		num_cells = ARRAY_SIZE(zx297520v3_socsys_cells);
> +		break;
> +
>  	default:
>  		return -ENODEV;
>  	}
> @@ -88,6 +99,7 @@ static const struct of_device_id of_match_zx297520v3_crm[] = {
>  	{ .compatible = "zte,zx297520v3-topcrm", .data = (void *)TYPE_TOPCRM },
>  	{ .compatible = "zte,zx297520v3-matrixcrm", .data = (void *)TYPE_MATRIXCRM },
>  	{ .compatible = "zte,zx297520v3-lspcrm", .data = (void *)TYPE_LSPCRM },
> +	{ .compatible = "zte,zx297520v3-socsys", .data = (void *)TYPE_SOCSYS },
>  	{ }
>  };
>  MODULE_DEVICE_TABLE(of, of_match_zx297520v3_crm);
> 
> -- 
> 2.56.1
> 

-- 
Lee Jones
