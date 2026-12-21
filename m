Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849682;
	b=CZmqDt64Io3n3KU9+97HxF5WUI3FTCFTcBEQb/+0vZI7glRvoAwBP++L3E8CiLwZAAiZ
	 AjQG63YMKh0ck4vd51XWMxs0OmvfoVMc6xILk6UPNwd42bcgKXjGWjRXK9WFLWadZpOwY
	 bzGLM5v2a2aJj06xhpq4GtdYJLY362jyf2jlNGOm7V+p8Q1Bz/B1wAsUUt0uhEnE55t1F
	 Arv9dyddWQFMhE9l/JB1gdqlF7caR+f0OY3NzfTQFStm5sryyOpXpBBOUENylgVjW9QIe
	 eGvK3Sw+Q1VgIzFnIPeDECWdh+mve6nTjt6HfpO6SQWOpEHJDBH7DICWKhW4TjhbP0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849682;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hvaccs3bUjlEXOGizbOmijCDNJfhEiSHI+yJ6ATKv6E=;
	b=U9Mk5NDgiADo7Z/cOAt69ddb4mv3aqOJSvV49gD91bPQU7kph6DorOWUhAW0XgBzyo0C
	 hhm72VACSI+4yYIFfD4NM95m8FnuBt3Nuqs+LPl29wyP7H+N5tkNxg+sIDxZymNjq83pw
	 bH5CDPG9Jn38ffhhvpEip+oNu2OvMMAi19czzpZGbdRSru1Mxyhh6zNeKhk24MZgP2stD
	 7aqEsw0n1gZNFZyULquzUskHpl1WvOyFyyGnQJd2p/yWRjGh2xJ2n3G5RllTzelpKOk/t
	 JMCaEhY6PMxc12RKyM898iHhqqMdKlivjYq/sJNRLe4Zpd+axRj0XR4yyCd/KnfXWhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="H4BiWMf/";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74ACB606A31A;
	Mon, 21 Dec 2026 10:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74ACB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=H4BiWMf/
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E69CD1576;
	Mon, 21 Dec 2026 02:41:18 -0800 (PST)
Received: from [10.57.34.110] (unknown [10.57.34.110])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E9E163F85F;
	Mon, 21 Dec 2026 02:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797849681; bh=6LD8uQBkJ2MC35xRShJj2nrUL6YR5pcla21NrBUfS/E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=H4BiWMf//p/Cz7HpTfcKWzRUEgoYYqO9AXWo5nyWbyDtbijwrYIwsSSCB8/JromBb
	 u1e+unlA8d68bHmpIoTFf2TWnZmoI3XyFhQfKoZKEMtRd08ApMlTHMlCsdO8ZJhDq+
	 0hGuWBXnndtoUWwhaICKLYYZoPDnPXPOh+mnWAa8=
Message-ID: <058746b6-6b46-49b5-95d5-173fb9fb24be@arm.com>
Date: Mon, 21 Dec 2026 10:41:16 +0000
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] arm64: dts: imx8mp: Set arm,primecell-periphid in the
 ETM nodes
Content-Language: en-GB
To: Leo Yan <leo.yan@arm.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Frank Li <Frank.Li@nxp.com>, coresight@lists.linaro.org,
 regressions@lists.linux.dev, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Thorsten Leemhuis <regressions@leemhuis.info>,
 Sudeep Holla <sudeep.holla@kernel.org>,
 "Rafael J . Wysocki" <rafael@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
 James Clark <james.clark@linaro.org>, linux-pm@vger.kernel.org,
 Mike Leach <mike.leach@arm.com>, Christian Loehle
 <christian.loehle@arm.com>, linux-amarula@amarulasolutions.com,
 Peng Fan <peng.fan@nxp.com>, michael@amarulasolutions.com,
 Conor Dooley <conor+dt@kernel.org>, Fabio Estevam <festevam@gmail.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>,
 Shawn Guo <shawnguo@kernel.org>, devicetree@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261221101846.GO7232@e132581.arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Leo

On 21/12/2026 10:18, Leo Yan wrote:
> Hi Dario,
> 
> On Sat, Dec 19, 2026 at 08:50:48AM +0100, Dario Binacchi wrote:
>> With CPU0 powered down, a read of the peripheral ID registers of the
>> ETMs blocks until CPU0 is powered up again.
>>
>> Since commit 65705b18162b ("cpuidle: psci: Move initialization a bit
>> earlier in the boot sequence") CPU0 may already be in cpu-pd-wait when
>> the AMBA bus reads them. The boot then stalls or hangs until the
>> watchdog resets the board.
> 
> Thanks for tracking this down.
> 
>> Provide the peripheral ID in the device tree, as it was before commit
>> ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm
>> nodes"), so that the registers are no longer read at boot.
> 
> Restoring arm,primecell-periphid would avoid the read. Could we handle
> this in the AMBA bus driver so the fix also works with existing DTBs?
> 
> On i.MX8MP, the ETM nodes have a "cpu" phandle but no "power-domains"
> property. AMBA enables apb_pclk, but that alone doesn't keep the
> associated CPU awake.

While this is true, there are a wide variety of AMBA devices and they
each have their own bindings. "cpu" is what the ETM uses to bind it
to the CPU where it belongs, but another device could have :

a) A different "property" to the CPU
b) A different meaning for "cpu" property.

So, generalizing this to the AMBA driver doesn't sound like a good idea
to me

Cheers
Suzuki

> 
> The change below uses a CPU hotplug callback to read the ID on that
> CPU, either at device registration or when the CPU comes online.
> Could you confirm if it can fix the issue?
> 
> Thanks,
> Leo
> 
> ---8<---
> 
>  From f60968200404de93a4864cc70ef1378c8fba228f Mon Sep 17 00:00:00 2001
> From: Leo Yan <leo.yan@arm.com>
> Date: Fri, 18 Dec 2026 22:04:18 +0000
> Subject: [PATCH] amba: Read ID registers on the associated CPU
> 
> Since commit 65705b18162b ("cpuidle: psci: Move initialization a bit
> earlier in the boot sequence"), PSCI idle initialization has run at the
> subsys_initcall level. A CPU can now enter deep idle and power down
> its CoreSight ETM before AMBA reads the ID registers. Accessing the
> powered-down ETM from another CPU can hang the bus.
> 
> For devices with a DT "cpu" phandle and no predefined ID, read the
> ID on the associated CPU to keep it awake during the access. Use a
> hotplug callback to do this at registration or when the CPU comes
> online. Skip subsequent reads once the ID is cached.
> 
> Defer matching until the ID is available. The callback can cache the
> ID after amba_device_add() suppresses KOBJ_ADD, so send the deferred
> uevent on the next match.
> 
> Remove the embedded hotplug node on registration failure or before
> device teardown so the callback cannot race with device release.
> 
> Fixes: 65705b18162b ("cpuidle: psci: Move initialization a bit earlier in the boot sequence")
> Signed-off-by: Leo Yan <leo.yan@arm.com>
> ---
>   drivers/amba/bus.c       | 106 +++++++++++++++++++++++++++++++++++++--
>   include/linux/amba/bus.h |   2 +
>   2 files changed, 104 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/amba/bus.c b/drivers/amba/bus.c
> index d721d64a98580..0f14f05bfbc4c 100644
> --- a/drivers/amba/bus.c
> +++ b/drivers/amba/bus.c
> @@ -6,6 +6,7 @@
>    */
>   #include <linux/module.h>
>   #include <linux/init.h>
> +#include <linux/cpuhotplug.h>
>   #include <linux/device.h>
>   #include <linux/string.h>
>   #include <linux/slab.h>
> @@ -103,6 +104,8 @@ static struct attribute *amba_dev_attrs[] = {
>   };
>   ATTRIBUTE_GROUPS(amba_dev);
>   
> +static int amba_hp_state __ro_after_init = CPUHP_INVALID;
> +
>   static int amba_read_periphid(struct amba_device *dev)
>   {
>   	struct reset_control *rstc;
> @@ -177,6 +180,74 @@ static int amba_read_periphid(struct amba_device *dev)
>   	return ret;
>   }
>   
> +static int amba_cpu_online(unsigned int cpu, struct hlist_node *node)
> +{
> +	struct amba_device *dev = hlist_entry(node, struct amba_device, hp_node);
> +
> +	/* The peripheral ID does not change across CPU hotplug cycles */
> +	if (cpu != dev->cpu || dev->periphid)
> +		return 0;
> +
> +	guard(mutex)(&dev->periphid_lock);
> +	amba_read_periphid(dev);
> +	return 0;
> +}
> +
> +static int amba_get_cpu(struct amba_device *dev, int *cpu)
> +{
> +	struct device_node *np __free(device_node) = NULL;
> +	int id;
> +
> +	if (!of_property_present(dev->dev.of_node, "cpu")) {
> +		*cpu = -1;
> +		return 0;
> +	}
> +
> +	np = of_parse_phandle(dev->dev.of_node, "cpu", 0);
> +	if (!np)
> +		return -EINVAL;
> +
> +	id = of_cpu_node_to_id(np);
> +	if (id < 0)
> +		return id;
> +
> +	*cpu = id;
> +	return 0;
> +}
> +
> +static int amba_init_periphid(struct amba_device *dev)
> +{
> +	int ret;
> +
> +	ret = amba_get_cpu(dev, &dev->cpu);
> +	if (ret)
> +		return ret;
> +
> +	if (dev->cpu < 0)
> +		return amba_read_periphid(dev);
> +
> +	if (amba_hp_state < 0)
> +		return amba_hp_state;
> +
> +	/*
> +	 * CPU idle can power down CPU-associated devices such as ETMs.
> +	 * Read the IDs on that CPU, either now or when it comes online.
> +	 */
> +	ret = cpuhp_state_add_instance(amba_hp_state, &dev->hp_node);
> +	if (ret)
> +		return ret;
> +
> +	return dev->periphid ? 0 : -EPROBE_DEFER;
> +}
> +
> +static void amba_remove_cpu(struct amba_device *dev)
> +{
> +	if (hlist_unhashed_lockless(&dev->hp_node))
> +		return;
> +
> +	cpuhp_state_remove_instance_nocalls(amba_hp_state, &dev->hp_node);
> +}
> +
>   static int amba_match(struct device *dev, const struct device_driver *drv)
>   {
>   	struct amba_device *pcdev = to_amba_device(dev);
> @@ -185,7 +256,8 @@ static int amba_match(struct device *dev, const struct device_driver *drv)
>   
>   	mutex_lock(&pcdev->periphid_lock);
>   	if (!pcdev->periphid) {
> -		ret = amba_read_periphid(pcdev);
> +		/* CPU-associated devices get their IDs in amba_cpu_online() */
> +		ret = pcdev->cpu >= 0 ? -EPROBE_DEFER : amba_read_periphid(pcdev);
>   
>   		/*
>   		 * Returning any error other than -EPROBE_DEFER from bus match
> @@ -197,6 +269,14 @@ static int amba_match(struct device *dev, const struct device_driver *drv)
>   			mutex_unlock(&pcdev->periphid_lock);
>   			return -EPROBE_DEFER;
>   		}
> +	}
> +
> +	/*
> +	 * amba_cpu_online() can read the ID after amba_device_add() has
> +	 * suppressed KOBJ_ADD. Send the deferred uevent even when the ID
> +	 * is already cached.
> +	 */
> +	if (dev_get_uevent_suppress(dev)) {
>   		dev_set_uevent_suppress(dev, false);
>   		kobject_uevent(&dev->kobj, KOBJ_ADD);
>   	}
> @@ -430,7 +510,22 @@ EXPORT_SYMBOL_GPL(dev_is_amba);
>   
>   static int __init amba_init(void)
>   {
> -	return bus_register(&amba_bustype);
> +	int ret;
> +
> +	ret = bus_register(&amba_bustype);
> +	if (ret)
> +		return ret;
> +
> +	if (of_have_populated_dt()) {
> +		amba_hp_state = cpuhp_setup_state_multi(CPUHP_AP_ONLINE_DYN,
> +							"amba:online",
> +							amba_cpu_online, NULL);
> +		if (amba_hp_state < 0)
> +			pr_warn("amba: failed to register CPU online callback: %d\n",
> +				amba_hp_state);
> +	}
> +
> +	return 0;
>   }
>   
>   postcore_initcall(amba_init);
> @@ -547,13 +642,15 @@ int amba_device_add(struct amba_device *dev, struct resource *parent)
>   		 * generation of uevents until we can read the pid and cid
>   		 * registers.  See also amba_match().
>   		 */
> -		if (amba_read_periphid(dev))
> +		if (amba_init_periphid(dev))
>   			dev_set_uevent_suppress(&dev->dev, true);
>   	}
>   
>   	ret = device_add(&dev->dev);
> -	if (ret)
> +	if (ret) {
> +		amba_remove_cpu(dev);
>   		release_resource(&dev->res);
> +	}
>   
>   	return ret;
>   }
> @@ -639,6 +736,7 @@ EXPORT_SYMBOL_GPL(amba_device_put);
>    */
>   void amba_device_unregister(struct amba_device *dev)
>   {
> +	amba_remove_cpu(dev);
>   	device_unregister(&dev->dev);
>   }
>   EXPORT_SYMBOL(amba_device_unregister);
> diff --git a/include/linux/amba/bus.h b/include/linux/amba/bus.h
> index 80a74cd2da7ec..aae0738a753b2 100644
> --- a/include/linux/amba/bus.h
> +++ b/include/linux/amba/bus.h
> @@ -68,6 +68,8 @@ struct amba_device {
>   	struct device_dma_parameters dma_parms;
>   	unsigned int		periphid;
>   	struct mutex		periphid_lock;
> +	struct hlist_node	hp_node;
> +	int			cpu;
>   	unsigned int		cid;
>   	struct amba_cs_uci_id	uci;
>   	unsigned int		irq[AMBA_NR_IRQS];

