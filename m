Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278464;
	b=FpJDTNm2GhVp1RE5h4ztVVT4af/bwtzSqLXLZrIeEHSaclfhEWjipEHHie8CiFXhEs39
	 f9Vaq4cPHs+njYnwSUGMlo/TkWsLj+jglDh45m1xWPJOwDJx4+GSgwDrpoeH3KF5EQ7fl
	 wDhYhBmAokxxNhXh1EJqvkNFFGgFsMeglAwS2WAZ27CY6lJXtATUOZ2DvMvA3bVaMomrg
	 dt6GuzViK1ujenVe7toFQlorjjOG3EYbMvzSF+ih8y8IPskYt1dVWEo7zgwK9F7SIQ4BH
	 C/5DawWprggS1+KyTjoLgSN9RqQJPyQNkPOhYnG3WQw5AZvALBxR15/1imcxkqU2vdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:Date:Subject:To:CC:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6HgcbXBkGT59+sondB7c22nCucRhlXTqgP1BXz6STx0=;
	b=L+YwgndwOh8cWxmnTeT0Wd2TJd5/YQb0kQkiNR3fnuhXredMh9moeGzvmDsGlLBz0zp+
	 PI73KKZ3euw89eqD/6N1MSb7iVkYHcRRvbs+oE8nT18H2FKYZisWunusHPvLkXbDK5+XL
	 lCEpCZ9vjfie+2bL52X/2cNtcqvT6mroNkh0zDCoGLhuviWMEj24AxAgTHOSGewwHic9p
	 T2VQm/z61XBLAv25npG8pIrDtuhYx5zadCFm4baZ2her485TBgekNXqoo2ow3w7S3sha1
	 Tjl6cZVoHSNnWtDMhlbTKNw4Yj3edtuxAUzM4zROOY8xmehUHNdrR8L0LH6TS4lmXMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBPNzWQi;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96FC2606A321
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 20:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96FC2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBPNzWQi
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso280791fa.1
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 12:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278462; x=1797883262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:cc:to:subject
         :date:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6HgcbXBkGT59+sondB7c22nCucRhlXTqgP1BXz6STx0=;
        b=yBPNzWQihwAcTZNh5iYDQwxI105ZyMkxs2ATCUxlyFNdDPaWvVDnPOo9Mkat4qQfnE
         OwBdn/6CrqUTPQRifDLlSjRMzJ9ucdev7OlF9spxKrJWoKub22URhGPykNKL6a30SN6W
         ul6VzyIiYs3IBrrSuB8OHR6ztGRZTHyUHzri4bxldn0svyR6W0tzxpO2TICiBYzkmi6G
         fA1a432WooYevwlsW60+u6V+jN9peF5LRbunJ83i6KfH510ODrpL/vA5G/oXsueKqGYT
         b2zpYhFXrGc50i/uPBogymZXKVF/Isn8YHjumN9NKmqRJdxChXuI793/QySDwmjqJqKy
         ulIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278462; x=1797883262;
        h=content-transfer-encoding:content-type:mime-version:cc:to:subject
         :date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6HgcbXBkGT59+sondB7c22nCucRhlXTqgP1BXz6STx0=;
        b=fQeAuhKsVddKY9KcXwrzSSrql1mjBVizN0J22tAEPJ4MPjYVdF9b4qgyNpav0wuz3r
         YRn3ckfLRixnmypA4G8GipAmEJoA+0sB6UKMlyz5jmsxNDEbGvXfVOaT53BN19hdMCwC
         ppdgZ/OX0sTpFggH214ZY4aA+J+cmV6xKsjNZH59w/lYf2qPHFvbdwisSDBjTKhSoPZe
         AT4IRafBxZlxonWE02uk3xEgkj91zSFafx201ren6qRWYG6JBLlujqkMIbc2hZzLVDlS
         y22IA+cnFVofNWbefd3cYon+i13NMNkGpyoaWogWlGnM5iJFA6YKQ7bZvqC4CzH5GyLm
         z/fg==
X-Forwarded-Encrypted: i=1; AL+hErH1iHvUDRRce+CPbYa+T4Q4Q7UI+qsKJc137ozT2rGASKM5ZEujLsDBdTRl/hUUtoK2Gxf3vPDYDw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEqRHEzb3I+EprCinq42E0ez2kIIQY3WEhtR5ejTQEhwykpv5S5
	9mffi4P0xksDk7qp0+MVKmoSYyR6iqueo8PR/Y7Y/0CwGsKWv5zxrEE8
X-Gm-Gg: AZFdTZec1INWW+N85bNSdNArfPdsAspUoSCcdKX2fj/mBeUjOHP0mqM/dfo94twkvIg
	5UiGZUeDennRhIhFmWDnWlL5w7HjiCprexdTuV3Q3NFvRSdK/GmN64K8p3j2DGQHyUItXzaXRaT
	/yKpfzeQMgDApObcfmhDTtuTmxrjh3Iqbaa9sotY8cwWnRokpMCJsbgj4m9caazFwmGyLq+sKyV
	/gTXj7UFeZ66zZciW78tqS0RLjZQvkgbws3hCuLjBeKOtsqdj2nvdpt8Qod9gvyUB+liJHLUCbP
	VJVOB//LYFKM8faQQRFYtqhc3b3/im0ZJ6+V3+SAPKjarqNGBs3dQBpKTHRPV2sWKC83agu4e6k
	OtJI39+MiaEbzbKZPFwWwUz76oDSMeuXrj1Dsn8nViKUtQfXTW1s97/zOdwhKUJiWjBUmYdOQm8
	lIFvnn40Dd5mps8ImP5HlcZtXF2Mcm37K+mnSyVUeCYPEQHHqxlHPLAN1wLwyEp97AlIGiM6Q6g
	Ei/5yXN+1ailtsWY7yici/0Vx0Jr79LJxzpr0ipulJizM1QCD1GW64LxldcqZSbRnMYYT8SC+Ln
	HZonTTLTT5Fo8G7mt6l/sPK8n/t1RdCga/RAdw==
X-Received: by 2002:a05:6512:108b:b0:5c3:98d3:242f with SMTP id 2adb3069b0e04-5c5189509aemr1778791e87.40.1797278461398;
        Mon, 14 Dec 2026 12:01:01 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51b012e79sm1565244e87.84.2026.12.14.12.00.59
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:01:00 -0800 (PST)
Message-ID: <6b204afc.9fa2c45b.2241e9.e8ef@mx.google.com>
From: Nikolay Vostrikov <anergo@gmail.com>
Date: Mon, 14 Dec 2026 23:59:52 +0800
Subject: [RFC PATCH] pmdomain: rockchip: Keep the RK3528 VO bus active
To: Ulf Hansson <ulfh@kernel.org>
CC: Heiko Stuebner <heiko@sntech.de>, Jonas Karlman <jonas@kwiboo.se>, 
 linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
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
Content-Transfer-Encoding: 7bit

On the NanoPi NEO3 Plus, the kernel can take a synchronous external
abort while genpd tries to idle the VO bus during boot. The fault
occurs in the MMIO read while polling for the idle acknowledgment.
This prevents the board from reaching userspace.

VO on RK3528 is an idle-only domain. Keep it active with
GENPD_FLAG_ALWAYS_ON and leave the other domains unchanged.

If firmware left the bus idle, bring it up before registering the
domain. Do this before setting up the QoS buffers so that the first
power-on cannot restore register values that were never saved.
Check the return value of pm_genpd_init() before publishing the
domain, as genpd rejects an always-on domain that is still off.

Signed-off-by: Nikolay Vostrikov <anergo@gmail.com>
---
Hi Ulf, Heiko and Jonas,

I can reproduce an early boot failure on a NanoPi NEO3 Plus
(RK3528A, PCB 2601) with both v7.4-rc7 and OpenWrt on Linux 6.18.67.
With VO kept active, the board reached userspace on every attempt.

Is there a VO consumer that needs to hold a reference across probe
deferral? Would it make sense to try clearing GENPD_FLAG_NO_STAY_ON
for VO first? This workaround keeps VO active on all RK3528 boards
even with no users. I have only tested this board and have not measured
the power cost. The cause of the abort is still unclear.

I booted from microSD with U-Boot 2026.10. Within each pair I used
the same DTB and kernel command line. A keeps VO active. B uses the
kernel's normal VO policy. Each successful series includes one warm
reboot with a USB SSD attached. The counts are boots to userspace.

  Kernel                    A (VO kept active)    B (unchanged VO)
  v7.4-rc7                         5/5                  0/3
  OpenWrt, Linux 6.18.67           4/4                  0/3

For v7.4-rc7 I used the same arm64 config and BusyBox rootfs for
both kernels. B was built from unmodified v7.4-rc7. A had only the
VO change. The board DTS came from the Rockchip v7.5-armsoc/dts64
branch with a separate change titled "arm64: dts: rockchip: Fix USB
Type-A wiring on NanoPi NEO3 Plus". Both pairs used DWC3 in host
mode with phy-supply on usb2phy_otg.

All three v7.4-rc7 failures occurred about 149 ms into boot. Here
are selected lines from the first failure, with timestamps omitted.

  Internal error: synchronous external abort: 0000000096000010 [#1]  SMP
  SError Interrupt on CPU2, code 0x00000000bf000000 -- SError
  Workqueue: events_unbound deferred_probe_work_func
  pc : __srcu_read_unlock+0x8/0x44
  lr : reset_control_assert+0x80/0x1f8
  Kernel panic - not syncing: Asynchronous SError Interrupt

The PC and LR above are from the subsequent asynchronous SError.
The log has no call trace for the initial abort on v7.4-rc7.

On 6.18.67 the second failed boot captured the synchronous abort
in the genpd power-off worker. Selected lines from that boot follow.

  Internal error: synchronous external abort: 0000000096000010 [#1]  SMP
  Workqueue: pm genpd_power_off_work_fn
  pc : regmap_mmio_read32le+0x8/0x20
  Call trace:
   regmap_mmio_read32le+0x8/0x20 (P)
   _regmap_bus_reg_read+0x6c/0xb0
   _regmap_read+0x60/0xe0
   regmap_read+0x4c/0x80
   rockchip_pmu_set_idle_request+0x84/0x170
   rockchip_pd_power+0x134/0x59c
   rockchip_pd_power_off+0x1c/0x80
   genpd_power_off.part.0+0x1d8/0x2e0
   genpd_power_off+0x48/0x60
   genpd_power_off_work_fn+0x34/0x60

On v7.4-rc7 with the change, genpd reported VO on after boot and
again after 30 seconds in all five runs. I tested USB hotplug at
480 and 5000 Mbit/s and read 64 MiB from the SSD before and after
the warm reboot. On OpenWrt I also tested boot and sysupgrade with
both ext4 and SquashFS images.

This RFC is based on linux-pm/next at c27fbf5a02c3. I built the
driver for arm64 with W=1 on that tree and on v7.4-rc7. The driver
edits are identical apart from patch context. I have not booted
linux-pm/next on the board.

I used OpenAI Codex to help analyze the UART traces, draft this
workaround and commit message, and compare the A/B results.

A similar issue was reported on the NanoPi Zero2 [1].

[1] https://lkml.iu.edu/hypermail/linux/kernel/2604.0/07434.html

Thanks,
Nikolay

 drivers/pmdomain/rockchip/pm-domains.c | 38 ++++++++++++++++++++------
 1 file changed, 29 insertions(+), 9 deletions(-)

diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index e56651de84a3..3d19f3b5650d 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -837,6 +837,7 @@ static int rockchip_pm_add_one_domain(struct rockchip_pmu *pmu,
 	const struct rockchip_domain_info *pd_info;
 	struct rockchip_pm_domain *pd;
 	struct device_node *qos_node;
+	bool is_off;
 	int i, j;
 	u32 id;
 	int error;
@@ -895,6 +896,28 @@ static int rockchip_pm_add_one_domain(struct rockchip_pmu *pmu,
 		goto err_put_clocks;
 	}
 
+	if (pd->info->name)
+		pd->genpd.name = pd->info->name;
+	else
+		pd->genpd.name = kbasename(node->full_name);
+
+	pd->genpd.flags = GENPD_FLAG_PM_CLK | GENPD_FLAG_NO_STAY_ON;
+	if (id == RK3528_PD_VO &&
+	    of_device_is_compatible(pmu->dev->of_node, "rockchip,rk3528-power-controller")) {
+		/*
+		 * Idling the VO bus during boot can cause an external abort.
+		 * Wake it before registering it as always on and before
+		 * allocating QoS buffers that have never been saved.
+		 */
+		if (!rockchip_pmu_domain_is_on(pd)) {
+			error = rockchip_pd_power(pd, true);
+			if (error)
+				goto err_unprepare_clocks;
+		}
+
+		pd->genpd.flags |= GENPD_FLAG_ALWAYS_ON;
+	}
+
 	pd->num_qos = of_count_phandle_with_args(node, "pm_qos",
 						 NULL);
 
@@ -935,11 +958,6 @@ static int rockchip_pm_add_one_domain(struct rockchip_pmu *pmu,
 		}
 	}
 
-	if (pd->info->name)
-		pd->genpd.name = pd->info->name;
-	else
-		pd->genpd.name = kbasename(node->full_name);
-
 	/*
 	 * power domain's needing a regulator should default to off, since
 	 * the regulator state is unknown at probe time. Also the regulator
@@ -960,12 +978,14 @@ static int rockchip_pm_add_one_domain(struct rockchip_pmu *pmu,
 	pd->genpd.power_on = rockchip_pd_power_on;
 	pd->genpd.attach_dev = rockchip_pd_attach_dev;
 	pd->genpd.detach_dev = rockchip_pd_detach_dev;
-	pd->genpd.flags = GENPD_FLAG_PM_CLK | GENPD_FLAG_NO_STAY_ON;
 	if (pd_info->active_wakeup)
 		pd->genpd.flags |= GENPD_FLAG_ACTIVE_WAKEUP;
-	pm_genpd_init(&pd->genpd, NULL,
-		      pd->off_at_probe || !rockchip_pmu_domain_is_on(pd) ||
-		      (pd->info->mem_status_mask && !rockchip_pmu_domain_is_mem_on(pd)));
+
+	is_off = pd->off_at_probe || !rockchip_pmu_domain_is_on(pd) ||
+		 (pd->info->mem_status_mask && !rockchip_pmu_domain_is_mem_on(pd));
+	error = pm_genpd_init(&pd->genpd, NULL, is_off);
+	if (error)
+		goto err_unprepare_clocks;
 
 	pmu->genpd_data.domains[id] = &pd->genpd;
 	return 0;

base-commit: c27fbf5a02c3b0fb7834cc0561a9764e283b67e9

