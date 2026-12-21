Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881092;
	b=Km7MEl9MfqXMrPjMjOSFGASrtw1NFlkNXESb4YVRyR7/a+zLgm1Y5/APF10tV1e3zZCZ
	 +aVP8zun0kf7P6BdRAs+DaZ5QS8VECyIB9xzhLCDDRGDmLA2h5BsTSw2AS6LZBulk+09w
	 91l1oSjtt4HxsurvZ4Fx7aRw6wsYbx7os7w0w39TIgpDqytKG5pOo44m/0zrqeFwjRWU6
	 qEhaBqXvdy4OPtV94qsIwOOso8yy4AardbH5LZTeW4XhtgPk2LY97Sc8b0WqKrHYySpK3
	 VZk8r7WoRMJM/dslTlSsDJAFzTSrDoQQxjGqXwUTFOTjLWN+sn8SANENrzkDd7tZTeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881092;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=O6oyPV330yGSxg3F2sTA7jNzy82/rFbGIBdLIW1MxTE=;
	b=TCkwAyfl2Psjv3GUsEwEkGH+6JwoK/Ets1KoZtZLHKJlwzy2TgvDhPOHpj/e/4xjRHOX
	 nIeBUxyvH6IryMi+1ZuEjBKmSQLd9KYNmMXeTVpxdja/TrBqkMUJQjx6lShOQYJoYl1Tp
	 CoXGxDlOVwXrbAZNKCFNyLuBSt4xDrNt1ZZz85tpRFclcD+sg03BzEJR3KoVoQJaW6nc7
	 0zKLHb1mYAARgtmbE8ikx5uuAFIA/w7JW1VFKt14iTD9P+iqA3pZNM1AtZPg1twjpYh/1
	 bUaC6GzZidfUqMlMYNFcuL95Ap7KiicpKl39FlWNoUwmPDIHBUjModeihoBSW2LBsCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MaMaCN/B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 223DE606A31A;
	Mon, 21 Dec 2026 19:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MaMaCN/B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDB981F000D9;
	Mon, 21 Dec 2026 19:24:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881092;
	bh=O6oyPV330yGSxg3F2sTA7jNzy82/rFbGIBdLIW1MxTE=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=MaMaCN/BhMr6Wm7uKIVMz1KjFQvmxYPoWxoAQSxzCWr+iroub5l1FcGn8vCK6TBha
	 GlT20XC+gjLOJiDQuLbZ/RlqFhbL1TGepS8eWVlwREsfStVbJI1PhH5lhuP0O1Brfv
	 n1/F5Pa/2s9r0qAzjO9aF7j1fX6u4M98aIS+uZPDFE7C/4D7n5Lsjwv59TyLpjWIU6
	 5q+zsDEau5EaRv55D1AVJ4667GqEaFgshIHCitgq8Sc0vtInyI7rl7d9AsEv+kaiWk
	 MyUEixxqYL6ONd3XFyKoDyAaox1aoqi+OF5gTsvMH9XYgXg6x+qBU3VM23XERoOOCS
	 HOOU8pbU689kg==
Date: Mon, 21 Dec 2026 13:24:50 -0600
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
Message-ID: <20261221192450.GA3205223@bhelgaas>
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
In-Reply-To: <949d9185-78d3-4523-99f3-f488e5a9a72b@oss.qualcomm.com>

On Mon, Dec 21, 2026 at 09:09:25AM +0530, Krishna Chaitanya Chundru wrote:
> On 12/19/2026 3:44 AM, Bjorn Helgaas wrote:
> > On Thu, Nov 26, 2026 at 10:47:00AM +0530, Krishna Chaitanya Chundru wrote:
> >> dw_pcie_suspend_noirq() normally calls pci_host_common_d3cold_possible()
> >> to check whether every downstream endpoint can be put into D3cold before
> >> bothering to move the link to L2. If no endpoint supports it, the
> >> function returns early and leaves the link up.
> >>
> >> Querying D3cold support during shutdown is actively harmful, not just
> >> slow: pci_host_common_d3cold_possible() requires every active endpoint
> >> to already be in PCI_D3hot, and returns false otherwise. If any endpoint
> >> is still in D0 -- which is common, since endpoint drivers aren't
> >> guaranteed to have suspended by the time the host's shutdown path runs
> >> the check fails and dw_pcie_suspend_noirq() returns early without ever
> >> moving the link to L2, leaving it up right up to the point where the
> >> system cuts power/clocks to the controller.
> >>
> >> Add a force parameter to dw_pcie_suspend_noirq() that callers set
> >> explicitly to force this behavior, still call
> >> pci_host_common_d3cold_possible() unconditionally, since it's also how
> >> pme_capable gets set, but ignore its return value and force L2 entry
> >> regardless when force is set.
> >
> > This is already queued up and barring disaster will be included in
> > v7.5.
> >
> > But I am concerned about the direction this is going.  My
> > understanding (possibly incorrect because I'm pretty naive about power
> > management) is that on x86/ACPI, there are cases where PCI devices are
> > left in D0 during system suspend.  But I think the link typically
> > stays up in those cases.
> >
> > I think it makes good sense to want the link to be in L2 and host
> > controller power turned off for system suspend, but I think this
> > should be done by having the endpoint drivers suspend devices to
> > D3hot first.
> >
> > I don't think drivers that think their devices are staying in D0 will
> > be happy when the link goes down.
> 
> The patch is needed only in shutdown case, when the kernel comes
> later it will be fresh kernel start.
>
> we are not going to use this in suspend resume case.

If we only want this for shutdown/reboot, and not for suspend/resume,
I think the problem is naming.  Using "dw_pcie_suspend_noirq()" with a
"force" parameter doesn't convey any information about this being a
shutdown path, and controller drivers might misuse it in the future.

Maybe this should be done with a "shutdown" helper?  Something like
this?

  static int dw_pcie_enter_l2(struct dw_pcie *pci, bool pme_capable)
  {
      if (pci->pp.ops->pme_turn_off) {
          pci->pp.ops->pme_turn_off(&pci->pp);
      } else {
          ret = dw_pcie_pme_turn_off(pci);
          if (ret)
              return ret;
      }

      /* ... existing L2 wait / stop_link / PME handling ... */

      return ret;
  }

  int dw_pcie_suspend_noirq(struct dw_pcie *pci)
  {
      if (!dw_pcie_link_up(pci))
          goto stop_link;

      d3cold_possible = pci_host_common_d3cold_possible(pci->pp.bridge,
                                                        &pme_capable);

      /*
       * Enter L2 if D3cold is possible, or if the platform loses RC power
       * during suspend (regardless of D3cold support).
       */
      if (!d3cold_possible && !pci->pp.suspend_poweroff)
          return 0;

      return dw_pcie_enter_l2(pci, pme_capable);

  stop_link:
      dw_pcie_stop_link(pci);
      return 0;
  }

  void dw_pcie_shutdown(struct dw_pcie *pci)
  {
      if (!dw_pcie_link_up(pci)) {
          dw_pcie_stop_link(pci);
          return;
      }

      /*
       * During shutdown/reboot, all endpoint ->shutdown() callbacks have
       * already run, so skip the pci_host_common_d3cold_possible() check
       * and force L2 entry unconditionally.
       */
      dw_pcie_enter_l2(pci, false);
  }

> >> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
> >> ---
> >>  drivers/pci/controller/dwc/pci-imx6.c             | 2 +-
> >>  drivers/pci/controller/dwc/pci-layerscape.c       | 2 +-
> >>  drivers/pci/controller/dwc/pcie-designware-host.c | 9 ++++-----
> >>  drivers/pci/controller/dwc/pcie-designware.h      | 4 ++--
> >>  drivers/pci/controller/dwc/pcie-dw-rockchip.c     | 2 +-
> >>  drivers/pci/controller/dwc/pcie-eswin.c           | 2 +-
> >>  drivers/pci/controller/dwc/pcie-nxp-s32g.c        | 2 +-
> >>  drivers/pci/controller/dwc/pcie-qcom.c            | 2 +-
> >>  drivers/pci/controller/dwc/pcie-rcar-gen4.c       | 2 +-
> >>  drivers/pci/controller/dwc/pcie-stm32.c           | 2 +-
> >>  drivers/pci/controller/dwc/pcie-ultrarisc.c       | 2 +-
> >>  11 files changed, 15 insertions(+), 16 deletions(-)
> >>
> >> diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controller/dwc/pci-imx6.c
> >> index 865438ffde87..5a410e89534f 100644
> >> --- a/drivers/pci/controller/dwc/pci-imx6.c
> >> +++ b/drivers/pci/controller/dwc/pci-imx6.c
> >> @@ -1788,7 +1788,7 @@ static int imx_pcie_suspend_noirq(struct device *dev)
> >>  		imx_pcie_assert_perst(imx_pcie, true);
> >>  		imx_pcie->drvdata->enable_ref_clk(imx_pcie, false);
> >>  	} else {
> >> -		return dw_pcie_suspend_noirq(imx_pcie->pci);
> >> +		return dw_pcie_suspend_noirq(imx_pcie->pci, false);
> >>  	}
> >>  
> >>  	return 0;
> >> diff --git a/drivers/pci/controller/dwc/pci-layerscape.c b/drivers/pci/controller/dwc/pci-layerscape.c
> >> index 7c9fb3bef682..8481fe5a0bf0 100644
> >> --- a/drivers/pci/controller/dwc/pci-layerscape.c
> >> +++ b/drivers/pci/controller/dwc/pci-layerscape.c
> >> @@ -370,7 +370,7 @@ static int ls_pcie_suspend_noirq(struct device *dev)
> >>  	if (!pcie->drvdata->pm_support)
> >>  		return 0;
> >>  
> >> -	return dw_pcie_suspend_noirq(pcie->pci);
> >> +	return dw_pcie_suspend_noirq(pcie->pci, false);
> >>  }
> >>  
> >>  static int ls_pcie_resume_noirq(struct device *dev)
> >> diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
> >> index ab343ed53ba5..0837bb9e67e0 100644
> >> --- a/drivers/pci/controller/dwc/pcie-designware-host.c
> >> +++ b/drivers/pci/controller/dwc/pcie-designware-host.c
> >> @@ -1229,23 +1229,22 @@ static int dw_pcie_pme_turn_off(struct dw_pcie *pci)
> >>  	return 0;
> >>  }
> >>  
> >> -int dw_pcie_suspend_noirq(struct dw_pcie *pci)
> >> +int dw_pcie_suspend_noirq(struct dw_pcie *pci, bool force)
> >>  {
> >> -	bool d3cold, pme_capable = false;
> >> +	bool d3cold_possible, pme_capable = false;
> >>  	int ret = 0;
> >>  	u32 val;
> >>  
> >>  	if (!dw_pcie_link_up(pci))
> >>  		goto stop_link;
> >>  
> >> -	d3cold = pci_host_common_d3cold_possible(pci->pp.bridge, &pme_capable);
> >> -
> >>  	/*
> >>  	 * Enter L2 if D3cold is possible, or if the platform loses RC power
> >>  	 * during suspend (in which case L2 entry is required to notify
> >>  	 * endpoints before power loss, regardless of D3cold support).
> >>  	 */
> >> -	if (!d3cold && !pci->pp.suspend_poweroff)
> >> +	d3cold_possible = pci_host_common_d3cold_possible(pci->pp.bridge, &pme_capable);
> >> +	if (!d3cold_possible && !force && !pci->pp.suspend_poweroff)
> >>  		return 0;
> >>  
> >>  	if (pci->pp.ops->pme_turn_off) {
> >> diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/controller/dwc/pcie-designware.h
> >> index 0ece9c433229..f774fc6d2a24 100644
> >> --- a/drivers/pci/controller/dwc/pcie-designware.h
> >> +++ b/drivers/pci/controller/dwc/pcie-designware.h
> >> @@ -902,7 +902,7 @@ static inline enum dw_pcie_ltssm dw_pcie_get_ltssm(struct dw_pcie *pci)
> >>  const char *dw_pcie_ltssm_status_string(enum dw_pcie_ltssm ltssm);
> >>  
> >>  #ifdef CONFIG_PCIE_DW_HOST
> >> -int dw_pcie_suspend_noirq(struct dw_pcie *pci);
> >> +int dw_pcie_suspend_noirq(struct dw_pcie *pci, bool force);
> >>  int dw_pcie_resume_noirq(struct dw_pcie *pci);
> >>  void dw_handle_msi_irq(struct dw_pcie_rp *pp);
> >>  void dw_pcie_msi_init(struct dw_pcie_rp *pp);
> >> @@ -915,7 +915,7 @@ int dw_pcie_allocate_msi_domains(struct dw_pcie_rp *pp);
> >>  void __iomem *dw_pcie_own_conf_map_bus(struct pci_bus *bus, unsigned int devfn,
> >>  				       int where);
> >>  #else
> >> -static inline int dw_pcie_suspend_noirq(struct dw_pcie *pci)
> >> +static inline int dw_pcie_suspend_noirq(struct dw_pcie *pci, bool force)
> >>  {
> >>  	return 0;
> >>  }
> >> diff --git a/drivers/pci/controller/dwc/pcie-dw-rockchip.c b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> >> index 1ce5f700b9cd..10c508f96ec5 100644
> >> --- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> >> +++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
> >> @@ -1047,7 +1047,7 @@ static int rockchip_pcie_suspend(struct device *dev)
> >>  	if (rockchip->data->mode == DW_PCIE_EP_TYPE)
> >>  		return 0;
> >>  
> >> -	ret = dw_pcie_suspend_noirq(pci);
> >> +	ret = dw_pcie_suspend_noirq(pci, false);
> >>  	if (ret)
> >>  		return ret;
> >>  
> >> diff --git a/drivers/pci/controller/dwc/pcie-eswin.c b/drivers/pci/controller/dwc/pcie-eswin.c
> >> index d08277e8cc69..04fe45e137b9 100644
> >> --- a/drivers/pci/controller/dwc/pcie-eswin.c
> >> +++ b/drivers/pci/controller/dwc/pcie-eswin.c
> >> @@ -367,7 +367,7 @@ static int eswin_pcie_suspend_noirq(struct device *dev)
> >>  {
> >>  	struct eswin_pcie *pcie = dev_get_drvdata(dev);
> >>  
> >> -	return dw_pcie_suspend_noirq(&pcie->pci);
> >> +	return dw_pcie_suspend_noirq(&pcie->pci, false);
> >>  }
> >>  
> >>  static int eswin_pcie_resume_noirq(struct device *dev)
> >> diff --git a/drivers/pci/controller/dwc/pcie-nxp-s32g.c b/drivers/pci/controller/dwc/pcie-nxp-s32g.c
> >> index 386e44dd0477..cb9cc9327d85 100644
> >> --- a/drivers/pci/controller/dwc/pcie-nxp-s32g.c
> >> +++ b/drivers/pci/controller/dwc/pcie-nxp-s32g.c
> >> @@ -365,7 +365,7 @@ static int s32g_pcie_suspend_noirq(struct device *dev)
> >>  	struct s32g_pcie *s32g_pp = dev_get_drvdata(dev);
> >>  	struct dw_pcie *pci = &s32g_pp->pci;
> >>  
> >> -	return dw_pcie_suspend_noirq(pci);
> >> +	return dw_pcie_suspend_noirq(pci, false);
> >>  }
> >>  
> >>  static int s32g_pcie_resume_noirq(struct device *dev)
> >> diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
> >> index a6a0e3ecd921..532779295734 100644
> >> --- a/drivers/pci/controller/dwc/pcie-qcom.c
> >> +++ b/drivers/pci/controller/dwc/pcie-qcom.c
> >> @@ -2480,7 +2480,7 @@ static int qcom_pcie_suspend_noirq(struct device *dev)
> >>  	if (!pcie)
> >>  		return 0;
> >>  
> >> -	ret = dw_pcie_suspend_noirq(pcie->pci);
> >> +	ret = dw_pcie_suspend_noirq(pcie->pci, false);
> >>  	if (ret)
> >>  		return ret;
> >>  
> >> diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
> >> index ba8e6b297674..e3807da316c8 100644
> >> --- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
> >> +++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
> >> @@ -1071,7 +1071,7 @@ static int rcar_gen4_pcie_suspend_noirq(struct device *dev)
> >>  	if (rcar->drvdata->mode != DW_PCIE_RC_TYPE)
> >>  		return 0;
> >>  
> >> -	return dw_pcie_suspend_noirq(&rcar->dw);
> >> +	return dw_pcie_suspend_noirq(&rcar->dw, false);
> >>  }
> >>  
> >>  static int rcar_gen4_pcie_resume_noirq(struct device *dev)
> >> diff --git a/drivers/pci/controller/dwc/pcie-stm32.c b/drivers/pci/controller/dwc/pcie-stm32.c
> >> index 349618ea5b9c..7b3a8c1b04a4 100644
> >> --- a/drivers/pci/controller/dwc/pcie-stm32.c
> >> +++ b/drivers/pci/controller/dwc/pcie-stm32.c
> >> @@ -78,7 +78,7 @@ static int stm32_pcie_suspend_noirq(struct device *dev)
> >>  	struct stm32_pcie *stm32_pcie = dev_get_drvdata(dev);
> >>  	int ret;
> >>  
> >> -	ret = dw_pcie_suspend_noirq(&stm32_pcie->pci);
> >> +	ret = dw_pcie_suspend_noirq(&stm32_pcie->pci, false);
> >>  	if (ret)
> >>  		return ret;
> >>  
> >> diff --git a/drivers/pci/controller/dwc/pcie-ultrarisc.c b/drivers/pci/controller/dwc/pcie-ultrarisc.c
> >> index 514e08a12b5a..8cf8b81a0de1 100644
> >> --- a/drivers/pci/controller/dwc/pcie-ultrarisc.c
> >> +++ b/drivers/pci/controller/dwc/pcie-ultrarisc.c
> >> @@ -187,7 +187,7 @@ static int ultrarisc_pcie_suspend_noirq(struct device *dev)
> >>  	if (pci->suspended)
> >>  		return 0;
> >>  
> >> -	ret = dw_pcie_suspend_noirq(pci);
> >> +	ret = dw_pcie_suspend_noirq(pci, false);
> >>  	if (ret)
> >>  		return ret;
> >>  
> >>
> >> -- 
> >> 2.34.1
> >>
> 
