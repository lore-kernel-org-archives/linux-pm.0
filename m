Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112079;
	b=ChR2DITdh6tFPha4MdgRNLpkALXebIPD8T2MzBB3c/xNjZIsWSOt5PExv2PfbqJCkJHS
	 En+f0KbCsqctVmGvBbKZ97QblsIbjOK1vuRG6vzBpuo+Jn7zavERlci85ppJT384F1ANq
	 qwGoJa+HsDZI4O24QUHCDrBd9pwciafn7Iq1Twv516LXeuzM41no7YKQ3XEkterEJM2vm
	 gzSC/c6nxv5T9LMLHIHClCW8z5TyYmtvnoHlFteXN6RaXi8uaAOHZWiLoS4fWLB80Xn3L
	 S+/xKHsLsrhW10h6fCS6VqDWQedhIqqdRJ4yEQugrejzhI4KxVPsEKPigWqZFqqap2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112079;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nzOy7Ci5HRQdYokSjdxT+bg1h8VBbeuUjsqmJHYPvvk=;
	b=s1Y05CodBjsNzsLXG2NyRqRBSiwUW12g7rdU53ATon7SUM/ty+VyjzomnGcASLDEBIsF
	 ohMgiezoXAGukmtcPu943EPkwZv6GyhJ99vwhgVxV1Ru/cf6D90+8Q4HM6MtAPH6xvfjU
	 u7k/l/uxX45EnT3z+Mp/i+xTXqFfETeTPKXg8fYTWoFxLFoiYjv0tUPIe294PkBOLzyit
	 SFumpmct4B6anHzyN89oiQoV6VSZbimaIVI5faGNcoswziJqtaUJ1z6cRLrf3yFTbtTjI
	 HUk+rWiJWA29eJnBI8pboBXEBi9NGikOQ1RRA3h8CBnD7rQ3CKuOYy/WZ/eGwDLDuYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="DZqBE/k/";
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2618D606A31A
	for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 21:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2618D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DZqBE/k/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797112079; x=1828648079;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=nzOy7Ci5HRQdYokSjdxT+bg1h8VBbeuUjsqmJHYPvvk=;
  b=DZqBE/k/mdrRFrD2rC2jRpUo/ZPTsbfrVEk8E1H8gk3c+2/3/K2lNdTq
   /476H8qUtc86l/0/5FqAbWM7IjHDermXbYtmdAuAWXXghNIb1kKGyd/rB
   oVDBonj/4FYhl1gD/K5loPLHvBg9wWthdmv0YVBjMwOCJ2FgG+D5fXByh
   9yQ8OnlBpkMoyd5mKDEhbwjXchYWdTmQCFGZzF5m9/EXC7++m0olHGMAY
   AShzOoMwh0bVpQ0vVLvfVYShvXQuUwNvhQFUOw0QXuLte328KGa8TIgHo
   56UMSmKSPnZVIuRJMeJmw1j2QKps6zhPC7083lS3dqa+tuqV+p5s4MNqH
   w==;
X-CSE-ConnectionGUID: AVTJwU3CSqCO0XZRh0nZ9w==
X-CSE-MsgGUID: TYSflGG8T3ugPCN8G3q0vA==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6040102"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6040102"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 13:47:58 -0800
X-CSE-ConnectionGUID: FkRqYyXGRresKTp50FtfhA==
X-CSE-MsgGUID: lL+RcFKtSoq0JjFxPUhA7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="18197345"
Received: from spandruv-desk.jf.intel.com ([10.54.55.20])
  by fmviesa013.fm.intel.com with ESMTP; 12 Dec 2026 13:47:58 -0800
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: rafael@kernel.org
Cc: linux-pm@vger.kernel.org,
	sathyanarayanan.kuppuswamy@linux.intel.com,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Subject: [PATCH v2] powercap: intel_rapl: Use package scope for MSR RAPL on Intel except CLX-AP
Date: Sat, 12 Dec 2026 13:47:28 -0800
Message-ID: <20261212214728.1741725-1-srinivas.pandruvada@linux.intel.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The RAPL package energy counter scope is currently decided by vendor:
AMD/Hygon are treated as per-package and all Intel platforms as per-die.
The per-die choice exists because of CLX-AP, which is multi-die and has
per-die RAPL MSRs. For every other Intel platform the assumption was
that the system has a single die, so die and package scope are the same.

That assumption no longer holds. Some newer Intel platforms enumerate
multiple dies per package, but their RAPL MSRs are package scoped.
Treating them as per-die creates a separate RAPL package for each die.
Each of those reads and programs the same package-wide MSRs, and gets a
"package-X-die-Y" name.

Make MSR RAPL package scoped by default and use die scope only for
CLX-AP, identified as INTEL_SKYLAKE_X with more than one die per
package. Single-die Skylake-X/Cascade Lake parts are not affected, since
die and package scope are the same there.

This also makes rp->id consistent with the PMU helpers get_pmu_cpu()
and is_rp_pmu_cpu(). They match CPUs against rp->id using
topology_physical_package_id(), which differs from the logical die ID
previously stored on Intel.

TPMI and MMIO RAPL are not affected because they do not use CPU-based
package IDs.

Fixes: 32fb480e0a2c ("powercap/intel_rapl: Support multi-die/package")
Reviewed-by: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
Signed-off-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
---
v2:
- Add Fixes tag.
- Replace set_pmu_cpumask() with get_pmu_cpu() in commit log.

 drivers/powercap/intel_rapl_common.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/powercap/intel_rapl_common.c b/drivers/powercap/intel_rapl_common.c
index f58649ff4f53..383b5bc5a22a 100644
--- a/drivers/powercap/intel_rapl_common.c
+++ b/drivers/powercap/intel_rapl_common.c
@@ -1726,15 +1726,16 @@ EXPORT_SYMBOL_NS_GPL(rapl_remove_package, "INTEL_RAPL");
  * 1. AMD/HYGON platforms use per-PKG package energy counter
  * 2. For Intel platforms
  *	2.1 CLX-AP platform has per-DIE package energy counter
- *	2.2 Other platforms that uses MSR RAPL are single die systems so the
- *          package energy counter can be considered as per-PKG/per-DIE,
- *          here it is considered as per-DIE.
+ *	2.2 Other platforms that use MSR RAPL have per-PKG package energy
+ *	    counter, even if they enumerate multiple dies per package.
  *	2.3 New platforms that use TPMI RAPL doesn't care about the
  *	    scope because they are not MSR/CPU based.
  */
-#define rapl_msrs_are_pkg_scope()				\
-	(boot_cpu_data.x86_vendor == X86_VENDOR_AMD ||	\
-	 boot_cpu_data.x86_vendor == X86_VENDOR_HYGON)
+#define rapl_msrs_are_die_scope()				\
+	(boot_cpu_data.x86_vfm == INTEL_SKYLAKE_X &&		\
+	 topology_max_dies_per_package() > 1)
+
+#define rapl_msrs_are_pkg_scope()	(!rapl_msrs_are_die_scope())
 
 /* caller to ensure CPU hotplug lock is held */
 struct rapl_package *rapl_find_package_domain_cpuslocked(int id, struct rapl_if_priv *priv,
-- 
2.55.0

