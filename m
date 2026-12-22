Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952548;
	b=A7w9r2lPTA9t57erZWr/xlhi8djqFM29bMF6hjEWjGeV80xN1wrodheLb9ibZVVRDLya
	 NV7q0lrv9dj9LTExVHE+yHudV2WMRLXlMCoJvtLOSUhMDrziIO+C6Q/CFdctCozYmrTqS
	 xM2aUucocwSuuFU77Kqqh1HJIXE1mmAH1MVRB+LDEteCAgs6qn6Hk+05MKzX+Ftvi5689
	 TDGaufWuM17Uzj2kSfB/OUfZsAE6eApESGSAW2NIB/vGqUtg3aV4OtuPVq2AQ8V6DKCDA
	 9is73s904md9o87fz3KdR9OFSllWVLGaiW8nAZW3A/jvfT2a6jn5dTf72+Hv7ikILMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952548;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=jd/pNa9g/lwymUNSZzPLymm5+daDfsY5gOEED+D3bDo=;
	b=0tSs1mLGruD8pR6S6HtKYEnRUtrwjYyV05dHj/haw2mpQZ+6yeaV0R05jqwRCUsT3a/o
	 pSKog0bxgR3U6vuehBwMl051c86JiT6l33uRExplAzjKcYAu8SqeM0JgA3JQtmyJD/DMQ
	 FKnFkkf+rEJQRYDCzYfoltIfrrSAotsdAEPEp1yG+u2NL49RQurm1e/j8Y6ICHiVn268g
	 53pspWG1fJwxObaOQzgxHGf8RHq5ITBUJXr3DT3B/gYG8kOJomEds//jjlbA6+zGJ4QuS
	 APlWei1c7KjtVFhdEmwgGYQl/z5fluGasj6CoNRzGhFt1E3uet2Ez9pbUaDlLE59gRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pfa1L3WR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440D5606A685;
	Tue, 22 Dec 2026 15:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pfa1L3WR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41F7F1F000D9;
	Tue, 22 Dec 2026 15:15:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952548;
	bh=jd/pNa9g/lwymUNSZzPLymm5+daDfsY5gOEED+D3bDo=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=Pfa1L3WRMU71XLFr/+Up7dWRNb0YtEl6oxomdtofYoXrjFwo+JZV30+2R58L+/+rd
	 87v0PFBj47IIBy3zmwYqgWYo1WMAM/CPHluHEVqqSp8iraMGV+5RuGs6e9eoEFtbHK
	 Zt8XsRKcr5qRdGFOjELOOEF5eMuiJDYMMT5iiCBYTeM10UN1f1hS1YoroXMnfm3u0O
	 yXgsmQNNAHdTNttjKvXlBIkH7OzzjLjCcamdLjWAuzCvuJ9SdcM0eueXaAiKLyC1Bd
	 r2Wn6Py2jSooGQsl0Rbm56Cw3ICF0RmkvNtVcVe9RnqYHcEkom2OU4oHNjrvy1R+Kh
	 8bgc2KG0EmkDA==
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:15:40 +0100
Message-Id: <DNRCZELD9B9J.2H8HQVATL3Q1Z@kernel.org>
Subject: Re: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
Cc: "Ulf Hansson" <ulfh@kernel.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, "Georgi Djakov" <djakov@kernel.org>, "Stephen Boyd"
 <sboyd@kernel.org>, "Jerome Brunet" <jbrunet+clk@baylibre.com>, "Russell
 King" <linux@armlinux.org.uk>, "Greg Kroah-Hartman"
 <gregkh@linuxfoundation.org>, "Johan Hovold" <johan@kernel.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Abel Vesa" <abelvesa@kernel.org>,
 "Frank Li" <Frank.Li@nxp.com>, "Sascha Hauer" <s.hauer@pengutronix.de>,
 "Pengutronix Kernel Team" <kernel@pengutronix.de>, "Fabio Estevam"
 <festevam@gmail.com>, "Matthias Brugger" <matthias.bgg@gmail.com>,
 "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>,
 "Sylwester Nawrocki" <s.nawrocki@samsung.com>,
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, "Krzysztof
 Kozlowski" <krzk@kernel.org>, "Peter Griffin" <peter.griffin@linaro.org>,
 "Alim Akhtar" <alim.akhtar@samsung.com>, "Hans de Goede"
 <johannes.goede@oss.qualcomm.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Saravana Kannan" <saravanak@kernel.org>, <linux-pm@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <driver-core@lists.linux.dev>, <linux-arm-msm@vger.kernel.org>,
 <imx@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
 <linux-mediatek@lists.infradead.org>, <linux-samsung-soc@vger.kernel.org>
To: "Brian Masney" <bmasney@redhat.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
 <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>

On Mon Dec 7, 2026 at 2:49 AM CET, Brian Masney wrote:
> +/**
> + * dev_shared_sync_state - shared sync_state callback for multi-resource=
 devices
> + * @dev: device whose consumers have all probed
> + *
> + * A single device node can be a provider for several kinds of resources=
 at
> + * once (clocks, interconnects, power domains, ...), but the driver core=
 only
> + * allows a single sync_state callback per device.  Rather than have eac=
h
> + * framework install its own (mutually exclusive) callback, the clk, icc=
 and
> + * genpd subsystems all install this one shared callback via
> + * dev_set_drv_sync_state().  Because they install the same function poi=
nter,
> + * there is no collision, and every relevant framework gets a chance to =
run its
> + * sync_state handling once all consumers of @dev have probed.
> + */
> +void dev_shared_sync_state(struct device *dev)
> +{
> +#if IS_ENABLED(CONFIG_COMMON_CLK)
> +	clk_sync_state(dev);
> +#endif
> +#if IS_ENABLED(CONFIG_INTERCONNECT)
> +	icc_sync_state(dev);
> +#endif
> +#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)
> +	genpd_sync_state(dev);
> +#endif
> +}
> +EXPORT_SYMBOL_GPL(dev_shared_sync_state);

With this dev_set_drv_sync_state() gains more users, can we please properly
document the requirements of dev_set_drv_sync_state()?

The function is expected to be called in a context where the caller can
guarantee that the device remains bound to the driver, such that dev->drive=
r is
guaranteed to remain valid.

>  struct kobject *virtual_device_parent(void)
>  {
>  	static struct kobject *virtual_dir =3D NULL;
> diff --git a/include/linux/device.h b/include/linux/device.h
> index 429e39f647cf..6303c99763ba 100644
> --- a/include/linux/device.h
> +++ b/include/linux/device.h
> @@ -1145,6 +1145,8 @@ static inline int dev_set_drv_sync_state(struct dev=
ice *dev,
>  	return 0;
>  }
> =20
> +void dev_shared_sync_state(struct device *dev);

NIT: Since this is commonly installed by subsystems through
dev_set_drv_sync_state(), we could consider a separate helper for this.
