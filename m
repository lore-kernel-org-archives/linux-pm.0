Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422866;
	b=VD1L/Hm7HgJHapkhRRrpVR0slSzBWrTmi5BqP0LFqhPfOqBGZgSzF5hzVENreTNUA9xO
	 Fp93HrxF2lCibqfekIob9ZcpkAnpqt2Zf3PD2VWpZO/39UMfLQLF+Mqpf7Pt/p51eW2Wb
	 EFrEQTt7A5KipwrcCrHVXULFPyZ+b042nCKDY7ddooyqAFHkhfpIzaDLq6PAXq6TRB+xQ
	 K+E08xwRe3YI8KnoxKivjt8mWGXpISZ2C0lqfWeqTNcLp5U4rMZNFZ1D0PKT27vAU1ES+
	 Zy3gDHszuJNhBB5KZXxVpg4gg47nswrZwDN9I9ZDFy1uA57iwEmEfxMX1UEkfBRKCVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422866;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6rl6iVJpie3zPV9P0RKjejCFWX1m9nT4IwRo6k69xfE=;
	b=REoiwlf9gcxsmct9ym32iAtM3+LIdN+5OkrQqB35dT8dGPfcq/+cMNRsdB38ne9O6gu0
	 qAXnecckGZyNQ3w/EO0NbWzULqYo0bu4D+xNqJ5AplerMxBcuSt5tQWoEcQ6fmdx0zeU5
	 ES1b3GsVCXtycdmfSJTRTmX5kGhnHdYMZwKrvjr+Ym5/nZNzZQchtH+VSKt2eDbVk03HP
	 /nGb9ghb9r8Cg8fgp0uqfM7sMRll1JHH+W2/jUrFHZyQ1cfw+nS7FpkBWgQoeMf6So8TJ
	 8eSkMDutTa77iSEIN3IKDBfKDborqYK8mhYSXhEKhkh3Zj3vGhVJrJp0GGP3E0JQSYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHmesejd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35327606A324;
	Wed, 16 Dec 2026 12:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHmesejd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AF1A1F01562;
	Wed, 16 Dec 2026 12:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422866;
	bh=6rl6iVJpie3zPV9P0RKjejCFWX1m9nT4IwRo6k69xfE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DHmesejdf3mY/6n3+z6i8gtvB2t23JtT5BV7Unw2oQKfI6Ax2D0n9bVG5CEAoscoz
	 5BU4ywSgzXLkoK/L9DABHWQHiOMw6A4yD5/nrq8XaHeGzn98t9noB/HW4/ZabW1wN+
	 UrsnmUvuENbt5iTdUczn7EUniy9qyv+HrVwr6vxizOt+HpWvAr0nxrrkEn1luR9Zzj
	 M6A0sBEXM8l97yvq3fluVyE+vDss2B7ZeKwWh7+6JR8bBKpzXcU9HIhlDEmHNAx9Cr
	 OPlVNLCVoZvnkcGtptpiXezogUh9HGYvOh2h79oLMu0UOb4fCHW+Z6bxZFi2+uXIeB
	 zNWM5VPpewZfg==
Subject: Re: [PATCH net-next v12 5/5] net: phy: postpone PHY interrupts during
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
Date: Wed, 16 Dec 2026 12:07:43 +0000
Message-ID: <179742286398.3136.6946468936288340244@kernel.org>
In-Reply-To: <20261214-b4-phylib-mac-pm-irq-v3-v12-5-8fef3c4163a2@iav.lv>
References: <20261214-b4-phylib-mac-pm-irq-v3-v12-5-8fef3c4163a2@iav.lv>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 6 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mdio_bus_phy_suspend_noirq() undoes the wakeup suppression
  that phy_interrupt() adds for mac_managed_pm PHYs, so a MAC-caused…
- [Medium] On an edge-triggered, wake-armed line, a PHY interrupt in the
  prepare..noirq window (Wake-on-LAN or link change) can leave a…
- [Medium] net: phy: prepare-to-complete postponement starves shared IRQ
  users
- [Medium] net: phy: enable_irq() in noirq PM bypasses irqchip PM
  contract
- [Medium] net: phy: shared IRQ depth unbalance across MAC-managed PHY
  sleep
- [Medium] net: phy: mdio_bus_phy_suspend_noirq() skips nested-threaded
  wake IRQs
- [Low] net: phy: data race between phy_interrupt() and
  mdio_bus_phy_suspend_noirq()

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but it is
  related.

--

net: phy: postpone PHY interrupts during sleep with MAC-managed PM

For PHYs with mac_managed_pm, this patch postpones PHY interrupts from a
new prepare callback and replays them from a new complete callback. While
interrupts are postponed, phy_interrupt() no longer reports a wakeup for
these PHYs. A new noirq suspend callback re-enables a line that a
postponed interrupt disabled, if the irq core armed that line for wakeup.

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
>  			struct device *parent = netdev->dev.parent;
>  
>  			if (netdev->ethtool->wol_enabled)

[Severity: Medium]
If the PHY uses an edge-triggered line armed for wakeup, can a
mac_managed_pm PHY lose the ability to wake the system for the whole
sleep?

>From mdio_bus_phy_prepare() on, this postpone branch does not read the
PHY status. For these PHYs it also no longer calls pm_system_wakeup(). A
PHY that latches its INT pin keeps the pin asserted.

mdio_bus_phy_suspend_noirq() then only calls enable_irq(). The postponed
interrupt already consumed the edge, so check_irq_resend() finds no
IRQS_PENDING to replay. The asserted pin produces no new edge. Later
magic packets only set status bits that are already set, so the pin
never toggles.

Before this patch, on boards where the MDIO bus stays reachable, the
handler of a mac_managed_pm PHY ran during this window. It read the
status and released the pin.

The commit message says Wake-on-LAN "can be lost for that sleep cycle",
but the patch has no fallback for this case. Could the suspend be aborted
for a wake-armed line that is not level-triggered and has irq_rerun set?
Or could IRQCHIP_STATE_LINE_LEVEL be checked?

Some PHYs clear their status in their suspend callback, for example
rtl8211f_suspend(), which reads INSR. Those are only exposed to events
after that callback. Others are exposed for the whole window, for example
bcm54xx_suspend(), which only acks BCM54XX_WOL_INT_STATUS.

[ ... ]

> diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
> index 9c716bca306c5..60b8fbb22f6bf 100644
> --- a/drivers/net/phy/phy_device.c
> +++ b/drivers/net/phy/phy_device.c

[ ... ]

> @@ -372,6 +374,34 @@ static void mdio_bus_phy_resume_irq(struct phy_device *phydev)
>  	mutex_unlock(&phydev->irq_pm_lock);
>  }
>  
> +static int mdio_bus_phy_prepare(struct device *dev)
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
> +static void mdio_bus_phy_complete(struct device *dev)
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

[Severity: Medium]
Can the deferred enable_irq() in mdio_bus_phy_resume_irq() hit a line
whose depth was reset in the meantime?

Some MACs with mac_managed_pm free and request the PHY interrupt across
sleep. Without Wake-on-LAN, ravb_suspend() calls ravb_close(), which
ends in phy_disconnect() and phy_free_interrupt(). Its resume path
connects the PHY again through phy_request_interrupt(). With this
patch, such a PHY is postponed from mdio_bus_phy_prepare() on.

Take a line shared by devA and devB, registered in that order. devB
drives a mac_managed_pm PHY, and both free and request the line across
sleep:

1. An interrupt arrives after mdio_bus_phy_prepare() and before devB
   suspends. phy_interrupt() sets irq_rerun and calls
   disable_irq_nosync().
2. devB suspends first. phy_free_interrupt() keeps irq_rerun set,
   because devA still has an action on the line.
3. devA suspends and frees the last action, so __free_irq() shuts the
   line down.
4. devA resumes first and requests the line. irq_startup() sets
   desc->depth to 0, and the disable from step 1 is gone.
5. devB resumes. phy_request_interrupt() finds devA's action on the
   line and keeps the stale irq_rerun.
6. mdio_bus_phy_complete() calls enable_irq() on a depth that no
   longer holds its disable. That hits the "Unbalanced enable for
   IRQ" warning, or undoes a disable that devA holds.

The comment in phy_request_interrupt() covers a line that this PHY
restarts itself. It does not cover one that another user restarted
first.

The PHY device may also go away after phy_free_interrupt() kept
irq_rerun and before mdio_bus_phy_complete() runs. Then its disable is
never balanced, and the line stays disabled for the other users.

Once phy_free_interrupt() has given up its action, should it balance
its own disable there rather than defer it to the complete callback?

[Severity: Medium]
>From mdio_bus_phy_prepare() on, how long can a shared line stay
disabled for its other users?

phy_request_interrupt() requests the line with IRQF_SHARED and a NULL
primary handler. So irq_default_primary_handler() wakes phy_interrupt()
for every interrupt on the line, whichever device raised it. While
irq_suspended is set, phy_interrupt() cannot check whether the PHY was
the source. It calls disable_irq_nosync() and returns IRQ_HANDLED.

For a mac_managed_pm PHY the line is only enabled again from
mdio_bus_phy_complete(), after dpm_resume() has finished for every
device. If mdio_bus_phy_suspend_noirq() enabled it across the noirq
phase, mdio_bus_phy_resume_noirq() disables it again.

That window covers every suspend and resume callback of the other
users of the line. For hibernation it also covers
hibernate_preallocate_memory(). hibernation_snapshot() calls it after
dpm_prepare(PMSG_FREEZE) and before freeze_kernel_threads(), while
reclaim and writeback still run.

A storage, I2C or SPI controller on the same line may wait for its own
interrupt in that window. It times out even if the interrupt is only
delayed, and a failing suspend or resume callback can abort the whole
transition.

The commit message says that a shared line delivers no interrupts to
its other users in this window. But the window is much wider than for
a PHY without mac_managed_pm, where mdio_bus_phy_resume() ends it.

Is that acceptable for a PHY that shares its line, or can the window
be narrowed for it?

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but it
is related to the new complete callback. When phy_init_hw() or
phy_resume() fails, mdio_bus_phy_resume() returns before the no_resume
label:

drivers/net/phy/phy_device.c:mdio_bus_phy_resume() {
    ...
	ret = phy_init_hw(phydev);
	if (ret < 0)
		return ret;

	ret = phy_resume(phydev);
	if (ret < 0)
		return ret;
no_resume:
	mdio_bus_phy_resume_irq(phydev);
    ...
}

For PHYs without mac_managed_pm, irq_suspended then stays true, and every
later interrupt is postponed. A line that a postponed interrupt disabled
also stays disabled. On a shared line, that includes its other users.

mdio_bus_phy_complete() only acts when irq_prepared is set, and only
mac_managed_pm PHYs set it. So it does not recover these PHYs.

An earlier patch in this series, "net: phy: stop postponing PHY
interrupts when phy_suspend() fails", says this is intended: "The error
returns of mdio_bus_phy_resume() keep postponing: the handler must not
run on a PHY that did not resume."

Is it also intended that a shared line stays disabled for its other users
on this path?

[ ... ]

> @@ -446,8 +476,48 @@ static int mdio_bus_phy_resume(struct device *dev)
>  	return 0;
>  }
>  
> -static DEFINE_SIMPLE_DEV_PM_OPS(mdio_bus_phy_pm_ops, mdio_bus_phy_suspend,
> -			 mdio_bus_phy_resume);
> +static int mdio_bus_phy_suspend_noirq(struct device *dev)
> +{
> +	struct phy_device *phydev = to_phy_device(dev);
> +	struct irq_data *d;
> +
> +	mutex_lock(&phydev->irq_pm_lock);
> +	/* We enable the line a postponed interrupt disabled if the irq core
> +	 * armed it for wakeup, so that it can wake the system.
> +	 */
> +	if (phydev->irq_rerun) {
> +		d = irq_get_irq_data(phydev->irq_rerun_line);
> +		if (d && irqd_irq_disabled(d) && irqd_is_wakeup_armed(d)) {
> +			enable_irq(phydev->irq_rerun_line);
> +			phydev->irq_wake_enabled = true;
> +		}
> +	}
> +	mutex_unlock(&phydev->irq_pm_lock);
> +
> +	return 0;
> +}

[Severity: Medium]
Does this cover a PHY whose interrupt is a nested threaded line?

suspend_device_irqs() skips descriptors with
irq_settings_is_nested_thread() set. So suspend_device_irq() never
sets IRQD_WAKEUP_ARMED on them. For such a line, irqd_is_wakeup_armed()
is always false here. A line that a postponed interrupt disabled is
then never enabled again before the system sleeps.

regmap-irq marks its children nested in regmap_irq_map(). There the
disable_irq_nosync() in phy_interrupt() goes through
regmap_irq_disable(), and regmap_irq_sync_unlock() writes the mask bit
to the chip over I2C or SPI. The PHY interrupt then stays masked in
hardware for the whole sleep, and Wake-on-LAN through that line is
lost.

The commit message says that, for any PHY, the noirq suspend callback
enables the line a postponed interrupt disabled if it is armed for
wakeup. Checking irqd_is_wakeup_set() instead would not be safe
either. The I2C or SPI controller behind the line may already be
suspended in the noirq phase.

Should nested threaded lines be handled before the bus controller
suspends? Or should the code and the commit message at least say that
they are not covered?

[Severity: Medium]
Is it safe to call enable_irq() on an arbitrary irqchip from a noirq
suspend callback?

suspend_device_irq() re-enables a disabled wakeup line only when the
chip sets IRQCHIP_ENABLE_WAKEUP_ON_SUSPEND. Even then it only uses
__enable_irq() under the descriptor lock. enable_irq() and
disable_irq_nosync() also take the chip bus lock. So here they call
irq_bus_lock(), irq_unmask() or irq_mask() and irq_bus_sync_unlock()
on a chip that has not opted in.

By the noirq phase, device_suspend_late() has called
pm_runtime_disable() on every device. Chips with late sleep callbacks
are already idle.

gpio-omap is one example:

- It does not set IRQCHIP_ENABLE_WAKEUP_ON_SUSPEND.
- It suspends from LATE_SYSTEM_SLEEP_PM_OPS through omap_gpio_idle().
- omap_gpio_irq_bus_lock() calls pm_runtime_get_sync() and ignores the
  result.

With runtime PM disabled, that call cannot bring the bank back. So
omap_gpio_unmask_irq() writes to a bank that is already idle. Boards
such as am335x-mba335x wire their Ethernet PHY interrupts to these
banks.

mdio_bus_phy_resume_noirq() has the same problem with
disable_irq_nosync(), because it runs before device_resume_early()
enables runtime PM again.

The test above also depends on irq core state through
irqd_irq_disabled() and irqd_is_wakeup_armed().

A chip may leave IRQCHIP_ENABLE_WAKEUP_ON_SUSPEND clear because it
cannot be touched at that point. Should this be handled in the irq
core, or before the late suspend phase, instead of overriding the
chip's choice from phylib?

[Severity: Low]
phy_interrupt() stores irq_rerun_line and then irq_rerun with plain
writes and never takes irq_pm_lock. This callback reads both fields
under irq_pm_lock only. Unlike mdio_bus_phy_resume_irq(), it does not
call synchronize_irq() first. Can the two run at the same time?

dpm_suspend_noirq() runs while the secondary CPUs are still online.
suspend_device_irqs() synchronizes most lines before the noirq
callbacks, but it skips nested threaded descriptors. Also,
suspend_device_irq() leaves a parent requested with IRQF_NO_SUSPEND
alone. The child of such a parent keeps running its handler. Examples
are gpio-pmic-eic-sprd, which requests its parent with IRQF_NO_SUSPEND
and dispatches through handle_nested_irq(), and hi655x-pmic through
regmap-irq.

On a weakly ordered architecture such as arm64, this callback can then
see irq_rerun set before the store to irq_rerun_line is visible. It
would then pass a stale line, 0 on the first sleep cycle, to
irq_get_irq_data(). KCSAN would also report the pair.

The practical impact looks small. A nested line is never armed for
wakeup, so enable_irq() is not reached. Still, should phy_interrupt()
pair WRITE_ONCE() of irq_rerun_line and smp_store_release() of
irq_rerun with smp_load_acquire() and READ_ONCE() here? Or should this
callback skip lines whose handler the irq core does not synchronize?

[Severity: Medium]
Does this enable_irq() undo the wakeup suppression that phy_interrupt()
now applies to mac_managed_pm PHYs?

>From mdio_bus_phy_prepare() on, phy_interrupt() takes the postpone branch
for these PHYs. It skips pm_system_wakeup() and never calls
drv->handle_interrupt(). The PHY status is not read, so the INT output
stays asserted. The branch then disables the line and sets irq_rerun.

In dpm_suspend_noirq(), suspend_device_irq() only arms a line that has
wakeup set:

kernel/irq/pm.c:suspend_device_irq() {
    ...
	if (irqd_is_wakeup_set(irqd)) {
		irqd_set(irqd, IRQD_WAKEUP_ARMED);
    ...
}

It neither disables the line nor sets IRQS_SUSPENDED. So
mdio_bus_phy_suspend_noirq() sees a disabled, wake-armed line and calls
enable_irq().

If a level line is still asserted, the next entry into the flow handler
goes through:

irq_can_handle_pm()->irq_pm_handle_wakeup()->pm_system_irq_wakeup()

and the suspend aborts with -EBUSY. An edge line with IRQS_PENDING ends
up in the same place through check_irq_resend().

NOIRQ_SYSTEM_SLEEP_PM_OPS also uses this callback for freeze_noirq and
poweroff_noirq, so a hibernation attempt would roll back the same way.

The commit message says phy_interrupt() reports no wakeup because "it
cannot tell Wake-on-LAN from a link change that the MAC causes". On a
level, wake-armed line, a link change caused by the MAC still aborts the
suspend. The abort only moves from interrupt time to the noirq phase.

Is that the intended behavior?

One example is a Broadcom PHY, where bcm_phy_set_wol() calls
enable_irq_wake(phydev->irq). bcm54xx_suspend() only acknowledges
BCM54XX_WOL_INT_STATUS, not the main interrupt status, so a latched
link-change status is never cleared.

Before this patch, on boards where MDIO stays reachable, the handler ran
during the window and cleared the status, and the suspend went through.
Could this now abort every attempt if the MAC's suspend reliably causes a
PHY event that the PHY's own suspend does not clear?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-b4-phylib-mac-pm-irq-v3-v12-0-8fef3c4163a2%40iav.lv
