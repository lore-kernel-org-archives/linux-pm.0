Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848329;
	b=qr+k4W6oWocuPVfGQzFzzV2aXew+/F/qe4Ji44Q+QjovHzn4ITiRD7aeo6m+YYE61HOS
	 /IIKL6zMbwsVJXRymZi15TXEU3Wnb999r+hOu7cxf7qKFiqwdg2WQS+ofF/5cpFP92rmA
	 4nZqpphCtBf+762HI0EKkB2eVRhmZw6n5qRsA/cG4leUsY6AcWAxm9YOFjIxtW78XPgVl
	 lo/d5yAw5jjJLQ+nMs+exkxpoh0awYQsWMAbUkPHXUFr474pXxh2XNHldhsJDcvEjcpj+
	 /1jSavtD4h7udTTEly9s4dgwgi7XAHXvpNOwf7WU/SfzJBgeVrv6dEDaObeHisLYr5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848329;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=CJNNX5MuhyFgDsekgUP8ou1zeiK0NYrerPvDhjOMeFE=;
	b=uibmGc9eQd84rI+rFehjUE0wHxBqbvN0xOwImQsGYgEWXPufzA6xJyUvfaaIlWjSOK3i
	 YW02VZDNqcJ7koQw3zB83oLm6U13+9dEQ4aJ/dPkQ4UWUCcSEIp7tvE4VpOox6crCCGxs
	 2kWSG/Z8mc8jxOeFH/CDgV7fZnr49vFC+47jwxtDreXxlFSVnnnIZVQQF1gv47hjmv4Mh
	 RQlVZF6ebt0ct0DrVomch0d1CyngHEDFmvSQEqj8MMx8ZrX4a/txp0seHzvdWrnV9qZM1
	 qJtuGg2MVGK6t/eEvYrSbUHi43UQ1GbUktljBBzUt6MpcRyExA4uRT9MBSm7kUuH6Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=d+n3ETSg;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53026606A685;
	Mon, 21 Dec 2026 10:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53026606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=d+n3ETSg
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D091A1576;
	Mon, 21 Dec 2026 02:18:45 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2C2973F85F;
	Mon, 21 Dec 2026 02:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797848328; bh=Fawr7PcG0FLht/E1DvmtJ68tf1II4p/YjT8oUFqJQaA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=d+n3ETSgCfEO2Q66I67XK/ld/md398HOdwOcjJBJh9wTxJ/lRQZZRsz1jlhrwSY7b
	 9Gui8mlhgWMiGLBFfqgobTIIccKLMyLnQmJ4LTps080VcUChvyGbwc/DbznVr5imCa
	 KfN3//LpPveNa09A4p//x7h3fDqZpf8z9IdO6urg=
Date: Mon, 21 Dec 2026 10:18:46 +0000
From: Leo Yan <leo.yan@arm.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Frank Li <Frank.Li@nxp.com>, coresight@lists.linaro.org,
	regressions@lists.linux.dev,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>, James Clark <james.clark@linaro.org>,
	linux-pm@vger.kernel.org, Mike Leach <mike.leach@arm.com>,
	Christian Loehle <christian.loehle@arm.com>,
	linux-amarula@amarulasolutions.com, Peng Fan <peng.fan@nxp.com>,
	michael@amarulasolutions.com, Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawnguo@kernel.org>, devicetree@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] arm64: dts: imx8mp: Set arm,primecell-periphid in the
 ETM nodes
Message-ID: <20261221101846.GO7232@e132581.arm.com>
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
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
In-Reply-To: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>

Hi Dario,

On Sat, Dec 19, 2026 at 08:50:48AM +0100, Dario Binacchi wrote:
> With CPU0 powered down, a read of the peripheral ID registers of the
> ETMs blocks until CPU0 is powered up again.
> 
> Since commit 65705b18162b ("cpuidle: psci: Move initialization a bit
> earlier in the boot sequence") CPU0 may already be in cpu-pd-wait when
> the AMBA bus reads them. The boot then stalls or hangs until the
> watchdog resets the board.

Thanks for tracking this down.

> Provide the peripheral ID in the device tree, as it was before commit
> ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm
> nodes"), so that the registers are no longer read at boot.

Restoring arm,primecell-periphid would avoid the read. Could we handle
this in the AMBA bus driver so the fix also works with existing DTBs?

On i.MX8MP, the ETM nodes have a "cpu" phandle but no "power-domains"
property. AMBA enables apb_pclk, but that alone doesn't keep the
associated CPU awake.

The change below uses a CPU hotplug callback to read the ID on that
CPU, either at device registration or when the CPU comes online.
Could you confirm if it can fix the issue?

Thanks,
Leo

---8<---

From f60968200404de93a4864cc70ef1378c8fba228f Mon Sep 17 00:00:00 2001
From: Leo Yan <leo.yan@arm.com>
Date: Fri, 18 Dec 2026 22:04:18 +0000
Subject: [PATCH] amba: Read ID registers on the associated CPU

Since commit 65705b18162b ("cpuidle: psci: Move initialization a bit
earlier in the boot sequence"), PSCI idle initialization has run at the
subsys_initcall level. A CPU can now enter deep idle and power down
its CoreSight ETM before AMBA reads the ID registers. Accessing the
powered-down ETM from another CPU can hang the bus.

For devices with a DT "cpu" phandle and no predefined ID, read the
ID on the associated CPU to keep it awake during the access. Use a
hotplug callback to do this at registration or when the CPU comes
online. Skip subsequent reads once the ID is cached.

Defer matching until the ID is available. The callback can cache the
ID after amba_device_add() suppresses KOBJ_ADD, so send the deferred
uevent on the next match.

Remove the embedded hotplug node on registration failure or before
device teardown so the callback cannot race with device release.

Fixes: 65705b18162b ("cpuidle: psci: Move initialization a bit earlier in the boot sequence")
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/amba/bus.c       | 106 +++++++++++++++++++++++++++++++++++++--
 include/linux/amba/bus.h |   2 +
 2 files changed, 104 insertions(+), 4 deletions(-)

diff --git a/drivers/amba/bus.c b/drivers/amba/bus.c
index d721d64a98580..0f14f05bfbc4c 100644
--- a/drivers/amba/bus.c
+++ b/drivers/amba/bus.c
@@ -6,6 +6,7 @@
  */
 #include <linux/module.h>
 #include <linux/init.h>
+#include <linux/cpuhotplug.h>
 #include <linux/device.h>
 #include <linux/string.h>
 #include <linux/slab.h>
@@ -103,6 +104,8 @@ static struct attribute *amba_dev_attrs[] = {
 };
 ATTRIBUTE_GROUPS(amba_dev);
 
+static int amba_hp_state __ro_after_init = CPUHP_INVALID;
+
 static int amba_read_periphid(struct amba_device *dev)
 {
 	struct reset_control *rstc;
@@ -177,6 +180,74 @@ static int amba_read_periphid(struct amba_device *dev)
 	return ret;
 }
 
+static int amba_cpu_online(unsigned int cpu, struct hlist_node *node)
+{
+	struct amba_device *dev = hlist_entry(node, struct amba_device, hp_node);
+
+	/* The peripheral ID does not change across CPU hotplug cycles */
+	if (cpu != dev->cpu || dev->periphid)
+		return 0;
+
+	guard(mutex)(&dev->periphid_lock);
+	amba_read_periphid(dev);
+	return 0;
+}
+
+static int amba_get_cpu(struct amba_device *dev, int *cpu)
+{
+	struct device_node *np __free(device_node) = NULL;
+	int id;
+
+	if (!of_property_present(dev->dev.of_node, "cpu")) {
+		*cpu = -1;
+		return 0;
+	}
+
+	np = of_parse_phandle(dev->dev.of_node, "cpu", 0);
+	if (!np)
+		return -EINVAL;
+
+	id = of_cpu_node_to_id(np);
+	if (id < 0)
+		return id;
+
+	*cpu = id;
+	return 0;
+}
+
+static int amba_init_periphid(struct amba_device *dev)
+{
+	int ret;
+
+	ret = amba_get_cpu(dev, &dev->cpu);
+	if (ret)
+		return ret;
+
+	if (dev->cpu < 0)
+		return amba_read_periphid(dev);
+
+	if (amba_hp_state < 0)
+		return amba_hp_state;
+
+	/*
+	 * CPU idle can power down CPU-associated devices such as ETMs.
+	 * Read the IDs on that CPU, either now or when it comes online.
+	 */
+	ret = cpuhp_state_add_instance(amba_hp_state, &dev->hp_node);
+	if (ret)
+		return ret;
+
+	return dev->periphid ? 0 : -EPROBE_DEFER;
+}
+
+static void amba_remove_cpu(struct amba_device *dev)
+{
+	if (hlist_unhashed_lockless(&dev->hp_node))
+		return;
+
+	cpuhp_state_remove_instance_nocalls(amba_hp_state, &dev->hp_node);
+}
+
 static int amba_match(struct device *dev, const struct device_driver *drv)
 {
 	struct amba_device *pcdev = to_amba_device(dev);
@@ -185,7 +256,8 @@ static int amba_match(struct device *dev, const struct device_driver *drv)
 
 	mutex_lock(&pcdev->periphid_lock);
 	if (!pcdev->periphid) {
-		ret = amba_read_periphid(pcdev);
+		/* CPU-associated devices get their IDs in amba_cpu_online() */
+		ret = pcdev->cpu >= 0 ? -EPROBE_DEFER : amba_read_periphid(pcdev);
 
 		/*
 		 * Returning any error other than -EPROBE_DEFER from bus match
@@ -197,6 +269,14 @@ static int amba_match(struct device *dev, const struct device_driver *drv)
 			mutex_unlock(&pcdev->periphid_lock);
 			return -EPROBE_DEFER;
 		}
+	}
+
+	/*
+	 * amba_cpu_online() can read the ID after amba_device_add() has
+	 * suppressed KOBJ_ADD. Send the deferred uevent even when the ID
+	 * is already cached.
+	 */
+	if (dev_get_uevent_suppress(dev)) {
 		dev_set_uevent_suppress(dev, false);
 		kobject_uevent(&dev->kobj, KOBJ_ADD);
 	}
@@ -430,7 +510,22 @@ EXPORT_SYMBOL_GPL(dev_is_amba);
 
 static int __init amba_init(void)
 {
-	return bus_register(&amba_bustype);
+	int ret;
+
+	ret = bus_register(&amba_bustype);
+	if (ret)
+		return ret;
+
+	if (of_have_populated_dt()) {
+		amba_hp_state = cpuhp_setup_state_multi(CPUHP_AP_ONLINE_DYN,
+							"amba:online",
+							amba_cpu_online, NULL);
+		if (amba_hp_state < 0)
+			pr_warn("amba: failed to register CPU online callback: %d\n",
+				amba_hp_state);
+	}
+
+	return 0;
 }
 
 postcore_initcall(amba_init);
@@ -547,13 +642,15 @@ int amba_device_add(struct amba_device *dev, struct resource *parent)
 		 * generation of uevents until we can read the pid and cid
 		 * registers.  See also amba_match().
 		 */
-		if (amba_read_periphid(dev))
+		if (amba_init_periphid(dev))
 			dev_set_uevent_suppress(&dev->dev, true);
 	}
 
 	ret = device_add(&dev->dev);
-	if (ret)
+	if (ret) {
+		amba_remove_cpu(dev);
 		release_resource(&dev->res);
+	}
 
 	return ret;
 }
@@ -639,6 +736,7 @@ EXPORT_SYMBOL_GPL(amba_device_put);
  */
 void amba_device_unregister(struct amba_device *dev)
 {
+	amba_remove_cpu(dev);
 	device_unregister(&dev->dev);
 }
 EXPORT_SYMBOL(amba_device_unregister);
diff --git a/include/linux/amba/bus.h b/include/linux/amba/bus.h
index 80a74cd2da7ec..aae0738a753b2 100644
--- a/include/linux/amba/bus.h
+++ b/include/linux/amba/bus.h
@@ -68,6 +68,8 @@ struct amba_device {
 	struct device_dma_parameters dma_parms;
 	unsigned int		periphid;
 	struct mutex		periphid_lock;
+	struct hlist_node	hp_node;
+	int			cpu;
 	unsigned int		cid;
 	struct amba_cs_uci_id	uci;
 	unsigned int		irq[AMBA_NR_IRQS];
-- 
2.34.1

