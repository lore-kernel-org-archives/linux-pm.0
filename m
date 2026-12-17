Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491222;
	b=0/9ZZLVM02pG2KatjQcHWlD/zMUJmn2Fox+jI4zomqDMeaY0X014N++9VJBNOQnzTnGf
	 FLt4Xg5qfZv3uCS6IADLQ0zKAUNWfsCNQ8yQNvqwZi7FPxxoPu84JA1IfFmWF5E1qF+xK
	 yq1wEsBLSPL8s3oGFIgT570qvGfe0Gc9Ivj+51KkVpm1SfjyjgA6q17GV5hSfClJCCUUE
	 SnWo8dgCL2uwS8TMXMhB4voF98al8ZrHob/VaprSe+ZLd9k8BLiL6a9HlxKoR4wqKWYuD
	 5/DIvpigxbsVwlRMzgxNITC98DLKsatOVx2dd7V+dhuyE/6AyLogkmHmm4rK2HAj8yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491222;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Originating-IP:X-ClientProxiedBy:Content-Type:
	 Content-Transfer-Encoding;
	bh=4yhIdiM8uv11OsojO/O3jadPtdp1oR/y2vGkf/LJ49Y=;
	b=KAlMyUU3BdMSaeVsdcV/uLvp1/vMCEPUvWRv8c+BgVT3awFq0JMTuGbNMMHm6vpF/5UO
	 UkS9XWe/69oEr1WI9CiWQDXSggTLUkCpsq7m13kSP9lftdPzK8Zb6xellGiIA3ir3Kh3J
	 13sfpj7V8M7TP8qzJzT+af2rBTNAS47xSj/znL1l4h1p1UYidztQZ96bIeaXnRDDDnacX
	 IJHOrVF8YHRfOEtgnMZv6cPfyctDEmlHoScAs+b0B5XOnuF0M982Bz18QCkStljp5duC8
	 P8cEP9J4DFTsvMTNdMri4QlTq2pMOLlZihPmxhr5/6bWIMPNRLLDFMOKvfCR4L87f0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=TJk5y3++;
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E47606A31D;
	Thu, 17 Dec 2026 07:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E47606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=TJk5y3++
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797491222; x=1829027222;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=4yhIdiM8uv11OsojO/O3jadPtdp1oR/y2vGkf/LJ49Y=;
  b=TJk5y3+++sKKv7MxEXr12Pmunp4cUsHmIBms7XBCUY+mVIK+JYx1QbwF
   E+bmj23LteSTSC75hpn54vcMqLqRTDwLU8HmPDSGxlAGl+roKRp17FCnw
   hEvuTLI3g4cYWwe2ND4njYektLXF/j9t8uFE5KUf1vYOD/Gh/pyMK+cmI
   +pjWTrGxjZKT0EoLZkSq4Zz0mubXz2ySA+chHpQW2R+3JrsGH6w606aN9
   IYTAIxhm9T1V1BWXs058poXyjuHkTa2fbJ/7Q7hKkjMG65QwGem6fLkV0
   zaDa64lk6pe2bt0UidwPC/dOii3rkgk8W6AUfc0/8sr6AUBhm/Go1sWVJ
   A==;
X-CSE-ConnectionGUID: QXe0FkVEScKoaJl/dMBB/A==
X-CSE-MsgGUID: b/B9NggVT4izt6KuxvwU4Q==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37209812"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 07:06:57 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:2459]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.70:2525] with esmtp (Farcaster)
 id e9071335-cce2-4fa6-a719-d2602a959bbd; Thu, 17 Dec 2026 07:06:57 +0000 (UTC)
X-Farcaster-Flow-ID: e9071335-cce2-4fa6-a719-d2602a959bbd
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 07:06:57 +0000
Received: from dev-dsk-sieberf-metal-1a-7543e84d.eu-west-1.amazon.com
 (172.19.116.227) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 17 Dec 2026
 07:06:55 +0000
From: Fernand Sieber <sieberf@amazon.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>, Daniel Lezcano
	<daniel.lezcano@kernel.org>
CC: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	<linux-pm@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<nh-open-source@amazon.com>, Anselm Busse <abusse@amazon.de>, Emily Ehlert
	<ehemily@amazon.de>, Fernand Sieber <sieberf@amazon.com>
Subject: [PATCH] thermal: intel: therm_throt: Initialize therm_work once at init time
Date: Thu, 17 Dec 2026 09:06:37 +0200
Message-ID: <20261217070637.20750-1-sieberf@amazon.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

thermal_throttle_online() re-initializes the per-CPU package and core
therm_work every time a CPU comes online, without checking whether the
work is already queued. If a thermal interrupt queues the work before
the online callback runs, the timer ends up on the timer list twice and
__run_timers() crashes when it expires.

A CPU can come online with a thermal interrupt already pending in its
local APIC, for example one left by the previous kernel across kexec,
which setup_local_APIC() reports as "APIC: Stale IRR". That interrupt
fires as soon as the CPU enables interrupts, before the online callback.

The timeline below describes the issue on a secondary CPU:

  Setup. The package keeps raising thermal interrupts, and one is
  pending in the local APIC of a secondary CPU that is coming online.

  t0, start_secondary() enables interrupts. The pending interrupt fires
  and therm_throt_process() queues the package therm_work, which puts
  its timer on the timer list.

  t1, the cpuhp thread runs thermal_throttle_online(), which calls
  INIT_DELAYED_WORK(). This is only safe on an idle work item: it
  clears the pending bit and the timer's list pointers, but leaves the
  timer on the list. The work now looks idle.

  t2, online unmasks the thermal interrupt. The next interrupt queues
  the work again, and its timer is added in front of the first entry of
  the same list. That entry is the timer itself, so the timer's next
  pointer now points back to the timer.

  t3, the timer expires. __run_timers() removes it, runs it, finds it on
  the list again through that pointer, and writes through the NULL
  pointer the first removal left.

Initialize the works once for all possible CPUs before registering the
hotplug callbacks, and drop the re-initialization from the online
callback. Offline already masks the thermal interrupt and cancels the
works. At t2 the interrupt then sees the work queued and does not add
the timer again.

Fixes: f6656208f04e ("x86/mce/therm_throt: Optimize notifications of thermal throttle")
Signed-off-by: Fernand Sieber <sieberf@amazon.com>
---
 drivers/thermal/intel/therm_throt.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/thermal/intel/therm_throt.c b/drivers/thermal/intel/therm_throt.c
index 59520cac6cc80..30e5d9dc06d07 100644
--- a/drivers/thermal/intel/therm_throt.c
+++ b/drivers/thermal/intel/therm_throt.c
@@ -795,9 +795,6 @@ static int thermal_throttle_online(unsigned int cpu)
 	state->package_throttle.level = PACKAGE_LEVEL;
 	state->core_throttle.level = CORE_LEVEL;
 
-	INIT_DELAYED_WORK(&state->package_throttle.therm_work, throttle_active_work);
-	INIT_DELAYED_WORK(&state->core_throttle.therm_work, throttle_active_work);
-
 	/*
 	 * The first CPU coming online will enable the HFI. Usually this causes
 	 * hardware to issue an HFI thermal interrupt. Such interrupt will reach
@@ -810,7 +807,7 @@ static int thermal_throttle_online(unsigned int cpu)
 		cleanup_directed_pkg_thermal_intr();
 	}
 
-	/* Unmask the thermal vector after the above workqueues are initialized. */
+	/* Unmask the thermal vector, the works were initialized at init time. */
 	l = apic_read(APIC_LVTTHMR);
 	apic_write(APIC_LVTTHMR, l & ~APIC_LVT_MASKED);
 
@@ -843,11 +840,25 @@ static int thermal_throttle_offline(unsigned int cpu)
 
 static __init int thermal_throttle_init_device(void)
 {
+	unsigned int cpu;
 	int ret;
 
 	if (!atomic_read(&therm_throt_en))
 		return 0;
 
+	/*
+	 * Initialize the works once, not in the online callback: a thermal
+	 * interrupt still pending in the IRR is delivered as soon as a CPU
+	 * coming online enables interrupts, before its online callback runs,
+	 * and may queue a work that a re-initialization would then corrupt.
+	 */
+	for_each_possible_cpu(cpu) {
+		struct thermal_state *state = &per_cpu(thermal_state, cpu);
+
+		INIT_DELAYED_WORK(&state->package_throttle.therm_work, throttle_active_work);
+		INIT_DELAYED_WORK(&state->core_throttle.therm_work, throttle_active_work);
+	}
+
 	init_directed_pkg_intr();
 
 	intel_hfi_init();

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.47.3




Amazon Development Centre (South Africa) (Proprietary) Limited
29 Gogosoa Street, Observatory, Cape Town, Western Cape, 7925, South Africa
Registration Number: 2004 / 034463 / 07

