Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632055;
	b=YKtd3M/sFFtyqkVDG0tuVhlmNawH02oiXG9rkSc4pe2oMplJ4Td+UuyKgRzVCxflf+5n
	 sraIfmevDep1US4/mQBmYUgTFGHFtUaWFXrFE/DTsEbKSRppZV42y2nddqHQdBNs/yM5N
	 9H4UIeRTK6M+k5vDO4VTyo9SH9qlgDXHv2HCfKXsAV4qp3SB6W6Btxv3EVAQno6LMGuOu
	 PPhCqBNUT8yN1Iw1R4WK+ohMjFATAg7Y94UtnyBP9kJ0UPvh/yF/WL3gvREzgKLVkJtVS
	 blMio1XVDET4lWbAYPusjEXZ9IlCVx8NX/eYwaJDXIHJgV0G20TF0Okx8Myk2TYK55Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632055;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=crT7Ob4WeyIwiRYVtc2/lOxyzxo/l/MepdxbUYH7ynM=;
	b=5DQEZcyJbzYfwLKp1JXHY2GlDvkgeEBZ/EhMy5Ie+wpRnwvwSWmTsJRJf0W4clLdB8kx
	 O15HdWkSsh96lEqEy6EmcdU8UvgjvCsPRbgCHhDJQdr/jIKvTGzadFTrGqVdj3/BkVtJC
	 jlurKyVSvFbTpSvuFG6xMRCtupo6ZlyQCP37y2SSps4cGYegAm4LFRvz3AZsODRSwvfWK
	 lOLDCH5WTXfU7Iy/hRHn/1P8ogq+JOKAjzFm0MCQu6nfRkZ3Bs3gFr9D5xZlrEF8keTfq
	 pnR1HYpS003Ni29V5BfL5fdugNoXoz2Qd1vv1wWNLuBfRW4+exaCY7OZBD6P0XYNs6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuSGjIeS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126EF606A32D;
	Fri, 18 Dec 2026 22:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuSGjIeS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EE901F000DB;
	Fri, 18 Dec 2026 22:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797632054;
	bh=crT7Ob4WeyIwiRYVtc2/lOxyzxo/l/MepdxbUYH7ynM=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=UuSGjIeS7BVicdfzijyjawwA2CGWlxZ/hKg7JIiucDyrVAKlB1glX2tJCwt+JcKSf
	 urJBn3s/Nqnv5xVMDOrsPOZDpBrIrEDJZHX1xZXAtALRv4eT13jz1ZeC9jyPBAmJmK
	 hA8kueUt9vCHgaahwC32BcU73hCaedaiOuQ7My0dRZXKQCR5Ddc6IZJEyHS+jCEKY/
	 ZEEbf3+aHjxCIT4cmkakn35Gm0+l8lqoMwx6XRMNNs+ZB82UfaOw2GznktS2yiQUVi
	 e7j+vu3on6JRu1WfoSiUlHcBpLiT4OOJpjrXfSIdI8xxll3PwpBI15btjyi4Ww1tNX
	 CFvEbx97CQ0nA==
Date: Fri, 18 Dec 2026 16:14:13 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Jingoo Han <jingoohan1@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	konrad.dybcio@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v10 2/4] PCI: dwc: Force L2 link entry on shutdown/reboot
 without D3cold check
Message-ID: <20261218221413.GA3065552@bhelgaas>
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
In-Reply-To: <20261126-shutdown-v10-2-fed60d9687f2@oss.qualcomm.com>

[+cc Rafael, linux-pm]

On Thu, Nov 26, 2026 at 10:47:00AM +0530, Krishna Chaitanya Chundru wrote:
> dw_pcie_suspend_noirq() normally calls pci_host_common_d3cold_possible()
> to check whether every downstream endpoint can be put into D3cold before
> bothering to move the link to L2. If no endpoint supports it, the
> function returns early and leaves the link up.
> 
> Querying D3cold support during shutdown is actively harmful, not just
> slow: pci_host_common_d3cold_possible() requires every active endpoint
> to already be in PCI_D3hot, and returns false otherwise. If any endpoint
> is still in D0 -- which is common, since endpoint drivers aren't
> guaranteed to have suspended by the time the host's shutdown path runs
> the check fails and dw_pcie_suspend_noirq() returns early without ever
> moving the link to L2, leaving it up right up to the point where the
> system cuts power/clocks to the controller.
> 
> Add a force parameter to dw_pcie_suspend_noirq() that callers set
> explicitly to force this behavior, still call
> pci_host_common_d3cold_possible() unconditionally, since it's also how
> pme_capable gets set, but ignore its return value and force L2 entry
> regardless when force is set.

This is already queued up and barring disaster will be included in
v7.5.

But I am concerned about the direction this is going.  My
understanding (possibly incorrect because I'm pretty naive about power
management) is that on x86/ACPI, there are cases where PCI devices are
left in D0 during system suspend.  But I think the link typically
stays up in those cases.

I think it makes good sense to want the link to be in L2 and host
controller power turned off for system suspend, but I think this
should be done by having the endpoint drivers suspend devices to
D3hot first.

I don't think drivers that think their devices are staying in D0 will
be happy when the link goes down.

> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
> ---
>  drivers/pci/controller/dwc/pci-imx6.c             | 2 +-
>  drivers/pci/controller/dwc/pci-layerscape.c       | 2 +-
>  drivers/pci/controller/dwc/pcie-designware-host.c | 9 ++++-----
>  drivers/pci/controller/dwc/pcie-designware.h      | 4 ++--
>  drivers/pci/controller/dwc/pcie-dw-rockchip.c     | 2 +-
>  drivers/pci/controller/dwc/pcie-eswin.c           | 2 +-
>  drivers/pci/controller/dwc/pcie-nxp-s32g.c        | 2 +-
>  drivers/pci/controller/dwc/pcie-qcom.c            | 2 +-
>  drivers/pci/controller/dwc/pcie-rcar-gen4.c       | 2 +-
>  drivers/pci/controller/dwc/pcie-stm32.c           | 2 +-
>  drivers/pci/controller/dwc/pcie-ultrarisc.c       | 2 +-
>  11 files changed, 15 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controller/dwc/pci-imx6.c
> index 865438ffde87..5a410e89534f 100644
> --- a/drivers/pci/controller/dwc/pci-imx6.c
> +++ b/drivers/pci/controller/dwc/pci-imx6.c
> @@ -1788,7 +1788,7 @@ static int imx_pcie_suspend_noirq(struct device *dev)
>  		imx_pcie_assert_perst(imx_pcie, true);
>  		imx_pcie->drvdata->enable_ref_clk(imx_pcie, false);
>  	} else {
> -		return dw_pcie_suspend_noirq(imx_pcie->pci);
> +		return dw_pcie_suspend_noirq(imx_pcie->pci, false);
>  	}
>  
>  	return 0;
> diff --git a/drivers/pci/controller/dwc/pci-layerscape.c b/drivers/pci/controller/dwc/pci-layerscape.c
> index 7c9fb3bef682..8481fe5a0bf0 100644
> --- a/drivers/pci/controller/dwc/pci-layerscape.c
> +++ b/drivers/pci/controller/dwc/pci-layerscape.c
> @@ -370,7 +370,7 @@ static int ls_pcie_suspend_noirq(struct device *dev)
>  	if (!pcie->drvdata->pm_support)
>  		return 0;
>  
> -	return dw_pcie_suspend_noirq(pcie->pci);
> +	return dw_pcie_suspend_noirq(pcie->pci, false);
>  }
>  
>  static int ls_pcie_resume_noirq(struct device *dev)
> diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
> index ab343ed53ba5..0837bb9e67e0 100644
> --- a/drivers/pci/controller/dwc/pcie-designware-host.c
> +++ b/drivers/pci/controller/dwc/pcie-designware-host.c
> @@ -1229,23 +1229,22 @@ static int dw_pcie_pme_turn_off(struct dw_pcie *pci)
>  	return 0;
>  }
>  
> -int dw_pcie_suspend_noirq(struct dw_pcie *pci)
> +int dw_pcie_suspend_noirq(struct dw_pcie *pci, bool force)
>  {
> -	bool d3cold, pme_capable = false;
> +	bool d3cold_possible, pme_capable = false;
>  	int ret = 0;
>  	u32 val;
>  
>  	if (!dw_pcie_link_up(pci))
>  		goto stop_link;
>  
> -	d3cold = pci_host_common_d3cold_possible(pci->pp.bridge, &pme_capable);
> -
>  	/*
>  	 * Enter L2 if D3cold is possible, or if the platform loses RC power
>  	 * during suspend (in which case L2 entry is required to notify
>  	 * endpoints before power loss, regardless of D3cold support).
>  	 */
> -	if (!d3cold && !pci->pp.suspend_poweroff)
> +	d3cold_possible = pci_host_common_d3cold_possible(pci->pp.bridge, &pme_capable);
> +	if (!d3cold_possible && !force && !pci->pp.suspend_poweroff)
>  		return 0;
>  
>  	if (pci->pp.ops->pme_turn_off) {
> diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/controller/dwc/pcie-designware.h
> index 0ece9c433229..f774fc6d2a24 100644
> --- a/drivers/pci/controller/dwc/pcie-designware.h
> +++ b/drivers/pci/controller/dwc/pcie-designware.h
> @@ -902,7 +902,7 @@ static inline enum dw_pcie_ltssm dw_pcie_get_ltssm(struct dw_pcie *pci)
>  const char *dw_pcie_ltssm_status_string(enum dw_pcie_ltssm ltssm);
>  
>  #ifdef CONFIG_PCIE_DW_HOST
> -int dw_pcie_suspend_noirq(struct dw_pcie *pci);
> +int dw_pcie_suspend_noirq(struct dw_pcie *pci, bool force);
>  int dw_pcie_resume_noirq(struct dw_pcie *pci);
>  void dw_handle_msi_irq(struct dw_pcie_rp *pp);
>  void dw_pcie_msi_init(struct dw_pcie_rp *pp);
> @@ -915,7 +915,7 @@ int dw_pcie_allocate_msi_domains(struct dw_pcie_rp *pp);
>  void __iomem *dw_pcie_own_conf_map_bus(struct pci_bus *bus, unsigned int devfn,
>  				       int where);
>  #else
> -static inline int dw_pcie_suspend_noirq(struct dw_pcie *pci)
> +static inline int dw_pcie_suspend_noirq(struct dw_pcie *pci, bool force)
>  {
>  	return 0;
>  }
> diff --git a/drivers/pci/controller/dwc/pcie-dw-rockchip.c b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> index 1ce5f700b9cd..10c508f96ec5 100644
> --- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> +++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> @@ -1047,7 +1047,7 @@ static int rockchip_pcie_suspend(struct device *dev)
>  	if (rockchip->data->mode == DW_PCIE_EP_TYPE)
>  		return 0;
>  
> -	ret = dw_pcie_suspend_noirq(pci);
> +	ret = dw_pcie_suspend_noirq(pci, false);
>  	if (ret)
>  		return ret;
>  
> diff --git a/drivers/pci/controller/dwc/pcie-eswin.c b/drivers/pci/controller/dwc/pcie-eswin.c
> index d08277e8cc69..04fe45e137b9 100644
> --- a/drivers/pci/controller/dwc/pcie-eswin.c
> +++ b/drivers/pci/controller/dwc/pcie-eswin.c
> @@ -367,7 +367,7 @@ static int eswin_pcie_suspend_noirq(struct device *dev)
>  {
>  	struct eswin_pcie *pcie = dev_get_drvdata(dev);
>  
> -	return dw_pcie_suspend_noirq(&pcie->pci);
> +	return dw_pcie_suspend_noirq(&pcie->pci, false);
>  }
>  
>  static int eswin_pcie_resume_noirq(struct device *dev)
> diff --git a/drivers/pci/controller/dwc/pcie-nxp-s32g.c b/drivers/pci/controller/dwc/pcie-nxp-s32g.c
> index 386e44dd0477..cb9cc9327d85 100644
> --- a/drivers/pci/controller/dwc/pcie-nxp-s32g.c
> +++ b/drivers/pci/controller/dwc/pcie-nxp-s32g.c
> @@ -365,7 +365,7 @@ static int s32g_pcie_suspend_noirq(struct device *dev)
>  	struct s32g_pcie *s32g_pp = dev_get_drvdata(dev);
>  	struct dw_pcie *pci = &s32g_pp->pci;
>  
> -	return dw_pcie_suspend_noirq(pci);
> +	return dw_pcie_suspend_noirq(pci, false);
>  }
>  
>  static int s32g_pcie_resume_noirq(struct device *dev)
> diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
> index a6a0e3ecd921..532779295734 100644
> --- a/drivers/pci/controller/dwc/pcie-qcom.c
> +++ b/drivers/pci/controller/dwc/pcie-qcom.c
> @@ -2480,7 +2480,7 @@ static int qcom_pcie_suspend_noirq(struct device *dev)
>  	if (!pcie)
>  		return 0;
>  
> -	ret = dw_pcie_suspend_noirq(pcie->pci);
> +	ret = dw_pcie_suspend_noirq(pcie->pci, false);
>  	if (ret)
>  		return ret;
>  
> diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
> index ba8e6b297674..e3807da316c8 100644
> --- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
> +++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
> @@ -1071,7 +1071,7 @@ static int rcar_gen4_pcie_suspend_noirq(struct device *dev)
>  	if (rcar->drvdata->mode != DW_PCIE_RC_TYPE)
>  		return 0;
>  
> -	return dw_pcie_suspend_noirq(&rcar->dw);
> +	return dw_pcie_suspend_noirq(&rcar->dw, false);
>  }
>  
>  static int rcar_gen4_pcie_resume_noirq(struct device *dev)
> diff --git a/drivers/pci/controller/dwc/pcie-stm32.c b/drivers/pci/controller/dwc/pcie-stm32.c
> index 349618ea5b9c..7b3a8c1b04a4 100644
> --- a/drivers/pci/controller/dwc/pcie-stm32.c
> +++ b/drivers/pci/controller/dwc/pcie-stm32.c
> @@ -78,7 +78,7 @@ static int stm32_pcie_suspend_noirq(struct device *dev)
>  	struct stm32_pcie *stm32_pcie = dev_get_drvdata(dev);
>  	int ret;
>  
> -	ret = dw_pcie_suspend_noirq(&stm32_pcie->pci);
> +	ret = dw_pcie_suspend_noirq(&stm32_pcie->pci, false);
>  	if (ret)
>  		return ret;
>  
> diff --git a/drivers/pci/controller/dwc/pcie-ultrarisc.c b/drivers/pci/controller/dwc/pcie-ultrarisc.c
> index 514e08a12b5a..8cf8b81a0de1 100644
> --- a/drivers/pci/controller/dwc/pcie-ultrarisc.c
> +++ b/drivers/pci/controller/dwc/pcie-ultrarisc.c
> @@ -187,7 +187,7 @@ static int ultrarisc_pcie_suspend_noirq(struct device *dev)
>  	if (pci->suspended)
>  		return 0;
>  
> -	ret = dw_pcie_suspend_noirq(pci);
> +	ret = dw_pcie_suspend_noirq(pci, false);
>  	if (ret)
>  		return ret;
>  
> 
> -- 
> 2.34.1
> 
