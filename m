Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864686;
	b=lFKZCmcEjuaCPuiMUtQFQK0dZ/J3uchCXc8PvGIRAOH9QVwt8lwBEjstPDuZeKi/MgNT
	 qDBFNq0zMqLwef4xvrtX+CxtQK2AtxyTccUuUWDBeUniCIeTqPpmbLJXiwcJx6036L2T5
	 g/lNA2gA8qGye3iRTNhO4vGz6K5l700wQynXR3raQZGcyCT6NlUCQBlHobJJn3Ly6VJlh
	 MoR5+1difY91zcThFXDR1KNRfyV7U60WOx6jacBFiJAqVRZKNcFcRxs6Jl6Zvv6Y0UJw7
	 DZN1UVL8nIW2vhkSa4GYUvcLdL+g0M6PQNRfuuILOqd3wCxOyqIjX44q5PAC875ba6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864686;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fKdOzOLCSUwqU7UkwO0rQo11LSm/r4G29z9BCTJQITI=;
	b=NyblxpQVbfPxYcdA/6vHqkUa9oVh48mCLrIX2Na9kPomfnsRqtPjiRwK8nsagFZ5kQzZ
	 Ru7+EGV1DtL/dkmk6/tZ3zj0IdPgDkaZroEUUi/ByGnqi9dITT+X6K2Qt4mtG/wSGvEXN
	 yh/vcpweoRBa13eAgPa6Ut2tPek4tL32295+Po0bdQN8i4au+ZhK4zkSLqIUDjuyp8dRl
	 BtQWAACaXZSAGsredSzLAn1i56Q03+s/fx43t4Fc+cbm3QduuFf5VB76udru3+CeRTCyV
	 B1/JAz6HktBnEt9a9HlzdUOF2lnTVI4r3/EBWq84IjKHFuD6A5xql/LLsrRoygeFD4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QojS7Llw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B54606A335;
	Thu, 10 Dec 2026 01:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QojS7Llw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B6A01F00A11;
	Thu, 10 Dec 2026 01:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796864686;
	bh=fKdOzOLCSUwqU7UkwO0rQo11LSm/r4G29z9BCTJQITI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QojS7LlwFy2E3bMncXxrk5zpALvBUhpuJOcmVPI59f/qoFPuWix1Ja+RQx8aF279B
	 D7r4Ce6FY55jtW/UCfgFzv2PokOQPamCtTyAZ2jNtP54giM1eG5BdOxQb4AloDgf4T
	 jWe4jmoF1zQkN3sJP3/wPHiIS84fTTl+PLNGW7Qvp71LSytr3gI7WflbTsmMacT4wn
	 8qcdcG/RREERs9tK0pQ0OMIl9rxWA3ZJuZVEV3N/loi07rZWPHDP+zrRXR/5UkD9K/
	 zYPGQ6JEJVKY/ZO4Oiq606a9ldz0wLIpZijieVrPMbdxH5xNYxcPyvTpF5wIhmHkXj
	 cb/gWyHPTykLw==
Subject: Re: [PATCH net-next v11 5/5] net: phy: postpone PHY interrupts during
 sleep with MAC-managed PM
From: netdev-bot+sashiko@kernel.org
To: iav@iav.lv
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 tglx@kernel.org, linux-pm@vger.kernel.org, maxime.chevallier@bootlin.com,
 lukas@wunner.de, rafael.j.wysocki@intel.com, wei.fang@nxp.com,
 niklas.soderlund@ragnatech.se, paul@pbarker.dev,
 florian.fainelli@broadcom.com, opendmb@gmail.com, Thangaraj.S@microchip.com,
 shenwei.wang@nxp.com, Haoning.CHENG@cn.bosch.com, willemb@google.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 01:04:44 +0000
Message-ID: <179686468417.3148.2264277631929683725@kernel.org>
In-Reply-To: <20261207-b4-phylib-mac-pm-irq-v3-v11-5-599e85d37092@iav.lv>
References: <20261207-b4-phylib-mac-pm-irq-v3-v11-5-599e85d37092@iav.lv>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mdio_bus_phy_suspend_noirq() (drivers/net/phy/phy_device.c)
  re-enables the PHY interrupt line that a postponed interrupt disabled,…
- [Medium] For a PHY with mac_managed_pm, mdio_bus_phy_prepare() sets
  irq_suspended.
- [Medium] net: phy: mdio_bus_phy_prepare() disables shared IRQ lines for
  active devices

--

net: phy: postpone PHY interrupts during sleep with MAC-managed PM

For PHYs with mac_managed_pm, PHY interrupts are now postponed from the
prepare callback and replayed in the complete callback. Postponed
interrupts of such PHYs no longer report a wakeup. New noirq suspend and
resume callbacks re-enable a line that a postponed interrupt disabled
while it is armed for wakeup, and disable it again on resume.

> diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
> index 48c3dc87291ff..bf2a5795bf33b 100644
> --- a/drivers/net/phy/phy.c
> +++ b/drivers/net/phy/phy.c
> @@ -1421,12 +1421,16 @@ static irqreturn_t phy_interrupt(int irq, void *phy_dat)
>  	irqreturn_t ret;
>  
>  	/* Wakeup interrupts may occur during a system sleep transition.
> -	 * Postpone handling until the PHY has resumed.
> +	 * Postpone handling until the PHY has resumed, or with MAC-managed
> +	 * PM until the complete callback.
>  	 */
>  	if (IS_ENABLED(CONFIG_PM_SLEEP) && READ_ONCE(phydev->irq_suspended)) {
>  		struct net_device *netdev = phydev->attached_dev;
>  
> -		if (netdev) {
> +		/* With MAC-managed PM, a postponed interrupt cannot tell
> +		 * Wake-on-LAN from a link change the MAC causes.
> +		 */
> +		if (netdev && !phydev->mac_managed_pm) {

[Severity: Medium]
For a PHY with mac_managed_pm, mdio_bus_phy_prepare() now sets
irq_suspended. Every PHY interrupt from prepare until
mdio_bus_phy_complete() therefore takes this path. Can a Wake-on-LAN
event that arrives in that window get lost?

The driver's handle_interrupt() is the only code that tells a PME apart
from a link change and reports the wakeup. For example:

drivers/net/phy/realtek/realtek_main.c:rtl8211f_handle_interrupt() {
    ...
	if (irq_status & RTL8211F_INER_PME) {
		pm_wakeup_event(&phydev->mdio.dev, 0);
		return IRQ_HANDLED;
	}
    ...
}

an8801r_handle_interrupt() in drivers/net/phy/air_an8801.c does the same
for AN8801_IRQ_WAKE_MAGICPKT.

With this change, that handler runs only from the replay in
mdio_bus_phy_complete(), after the system has already resumed. The PME
therefore no longer aborts the transition.

The only fallback seems to be the enable_irq() in
mdio_bus_phy_suspend_noirq(). That works only if the line is
level-triggered and still asserted. Two cases look like they miss it.

In the first case, the PME arrives before the MAC path suspends the PHY
(phylink_stop()->phy_stop()->phy_suspend()). rtl8211f_suspend() then
clears the latch:

	/* Read the INSR to clear any pending interrupt */
	phy_read(phydev, RTL8211F_INSR);

so nothing is pending by the noirq phase.

In the second case, the line is edge-triggered. The postponed thread has
already used up the edge, so no IRQS_PENDING is left to resend. The pin
also stays asserted, because nothing reads the status register.

In that second case, can later magic packets still generate a new edge
during that sleep cycle?

Before this patch, on boards where MDIO stays accessible, the handler of
a MAC-managed PHY ran during the transition, and pm_wakeup_event()
aborted the suspend.

[ ... ]

> diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
> index 328a3c8c47b53..3bddc3e5feb3e 100644
> --- a/drivers/net/phy/phy_device.c
> +++ b/drivers/net/phy/phy_device.c

[ ... ]

> @@ -446,8 +476,48 @@ static __maybe_unused int mdio_bus_phy_resume(struct device *dev)
>  	return 0;
>  }
>  
> -static SIMPLE_DEV_PM_OPS(mdio_bus_phy_pm_ops, mdio_bus_phy_suspend,
> -			 mdio_bus_phy_resume);
> +static __maybe_unused int mdio_bus_phy_suspend_noirq(struct device *dev)
> +{
> +	struct phy_device *phydev = to_phy_device(dev);
> +	struct irq_data *d;
> +
> +	mutex_lock(&phydev->irq_pm_lock);
> +	/* We enable the line a postponed interrupt disabled if the irq core
> +	 * armed it for wakeup, so that it wakes the system.
> +	 */
> +	if (phydev->irq_rerun) {
> +		d = irq_get_irq_data(phydev->irq_rerun_line);
> +		if (d && irqd_irq_disabled(d) && irqd_is_wakeup_armed(d)) {
> +			enable_irq(phydev->irq_rerun_line);
> +			phydev->irq_wake_enabled = true;
> +		}

[Severity: Medium]
Is it safe to unmask this line before the PHY's latched interrupt has
been acknowledged?

The postponed path in phy_interrupt() only calls disable_irq_nosync().
It never runs drv->handle_interrupt(), so nothing reads the PHY status
register (RTL8211F INSR, BCM54xx MII_BCM54XX_ISR, and so on). Whether
INT_N is still asserted here depends on the PHY driver's own suspend
clearing it.

RTL8211F is fine because rtl8211f_suspend() reads INSR itself.
bcm54xx_suspend(), however, reads only the WoL status and returns early
when WoL is enabled:

drivers/net/phy/broadcom.c:bcm54xx_suspend() {
    ...
	/* Acknowledge any Wake-on-LAN interrupt prior to suspend */
	ret = bcm_phy_read_exp(phydev, BCM54XX_WOL_INT_STATUS);
    ...
	if (phydev->wol_enabled)
		return bcm54xx_set_wakeup_irq(phydev, true);
    ...
}

bcm_phy_set_wol() still arms phydev->irq with enable_irq_wake(), so
these PHYs reach this enable_irq() path.

Take a level-triggered line that is still asserted. After enable_irq(),
the flow handler would see IRQD_WAKEUP_ARMED, and
irq_pm_handle_wakeup()->pm_system_irq_wakeup() would abort the suspend
or hibernation.

For a MAC-managed PHY, this seems to go against the commit message's
statement that a postponed interrupt "reports no wakeup". A latched link
change that the MAC causes would become a hardware wakeup. One example
is phylink_speed_down() after phylink_stop() on stmmac with
wol_phy_speed_ctrl set.

If the MAC causes that link change on every attempt, could suspend never
complete while WoL is armed?

On an edge-triggered line, the postponed handler has already used up
the edge, and enable_irq() has nothing to resend. The pin also stays
asserted until something reads the status over MDIO.

Can later WoL events still wake the system in that case?

The commit message says:

    For any PHY, enable the line a postponed interrupt
    disabled in the noirq suspend callback while it is armed for wakeup

Does this only hold for PHY drivers that clear their latch before the
noirq phase? The generic code does not seem to check or enforce that.

[ ... ]

> @@ -372,6 +374,34 @@ static __maybe_unused void mdio_bus_phy_resume_irq(struct phy_device *phydev)
>  	mutex_unlock(&phydev->irq_pm_lock);
>  }
>  
> +static __maybe_unused int mdio_bus_phy_prepare(struct device *dev)
> +{
> +	struct phy_device *phydev = to_phy_device(dev);
> +
> +	/* The MAC can suspend the PHY or power the MDIO bus down before our
> +	 * suspend callback runs, so we postpone interrupts from here on.
> +	 */
> +	if (phydev->mac_managed_pm) {
> +		mdio_bus_phy_suspend_irq(phydev);
> +		phydev->irq_prepared = true;
> +	}
> +
> +	return 0;
> +}
> +
> +static __maybe_unused void mdio_bus_phy_complete(struct device *dev)
> +{
> +	struct phy_device *phydev = to_phy_device(dev);
> +
> +	/* With a device link the MAC resumes after the PHY, so we rerun the
> +	 * postponed interrupt only once all devices have resumed.
> +	 */
> +	if (phydev->irq_prepared) {
> +		phydev->irq_prepared = false;
> +		mdio_bus_phy_resume_irq(phydev);
> +	}
> +}
> +
>  static __maybe_unused int mdio_bus_phy_suspend(struct device *dev)
>  {
>  	struct phy_device *phydev = to_phy_device(dev);

[Severity: Medium]
For a MAC-managed PHY, this moves the start of the postponed window
from mdio_bus_phy_suspend() to dpm_prepare(). It also moves the end
from mdio_bus_phy_resume() to dpm_complete(). Does that let a shared
line stay disabled for the whole sleep transition?

phy_request_interrupt() requests phydev->irq with IRQF_ONESHOT |
IRQF_SHARED and no primary handler. irq_default_primary_handler()
therefore wakes phy_interrupt() for every interrupt on the line,
including ones raised by another device.

While irq_suspended is set, phy_interrupt() does not check whether
this PHY asserted anything, and it cannot without MDIO access. It
calls disable_irq_nosync() on the first interrupt and returns
IRQ_HANDLED. The line then stays disabled until mdio_bus_phy_complete()
calls mdio_bus_phy_resume_irq().

Between prepare and complete, other devices on the same line stay
fully active for a long time. That covers the rest of dpm_prepare(),
every suspend callback in dpm_suspend() that runs before theirs, and
every resume callback in dpm_resume() that runs after theirs.

For hibernation, hibernation_snapshot() calls dpm_prepare(PMSG_FREEZE)
before hibernate_preallocate_memory() and freeze_kernel_threads().
Memory reclaim and writeback can therefore run with the line already
disabled.

The other device could be a second PHY in the same package sharing
INT_N, a switch, or any peripheral on the same GPIO. It gets no
interrupts for that whole window, so its suspend or resume handshakes
could time out, or its I/O could stall.

A sharing PHY without mac_managed_pm also gets no link interrupts
until the other PHY's complete callback. Its own
mdio_bus_phy_resume_irq() sees its irq_rerun as false and never
enables the line.

Before this patch, the same disable could only happen between a
PHY's own suspend and resume callbacks. It did not happen at all for
MAC-managed PHYs, because both callbacks returned early.

Is a dead shared line across prepare..complete intended? If not,
could the PHY quiesce its own interrupt source in prepare, while MDIO
is still reachable, instead of disabling the line?

Alternatively, could the line disable for an IRQF_SHARED line wait
until the MAC has actually suspended? I'm not sure either option
works with Wake-on-LAN signalled through the same pin.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-b4-phylib-mac-pm-irq-v3-v11-0-599e85d37092%40iav.lv
