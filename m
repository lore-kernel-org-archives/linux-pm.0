Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011426;
	b=IPD1RLmnSkEEv+Y5CVrUiAEJgdamffyezjWXGtr5llaFnFtJ3YSSDbqcRMk9tuTB9337
	 H7JKP33/re0uSxUj+4Ow+aWWtK6xVYH++4VRjVldo+MuRytK414MMfbbmkZNNx8L9tukD
	 IRm5I+dw4heOTFmBw8coL6UoWBC2FezFP3vlm4uId4/6Tb7NoE5fK1e64zKcY07MUyEMz
	 nn6C/ikUdYnG7txjLVX14xxkANWmm1BWzLcfG4QHJDEYxm+Qi8xiYsIBXR4+jOMdxFP/r
	 4sD1Gnzm3QFO9loaHfylSYbJtleBqJfvqv0MsI6/qFiGRwZDGThPJ9EYl+Ky0OUstxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011426;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VX8PJq5jgTugT796K5ReeHJe91mJTR7f9Ugt2Msbwws=;
	b=js3FHfHCJHKZHL2KNd1yVoGBbE+UjVLHnvTWJWpDtUCAnaBf0iYgp/gqU+JtnuU6gAwH
	 hiAhW8fK+rBJLXyDrf640sfitAjxSAKAIKSeWP/TN8pgNCUsLt7HdXM7XlbheCuSqL5KF
	 6bLUg9ObAGdkrnFrbA7mftKKIx4LewQrcNJ3b2Dze2ZjgerAf4W8/9NZUFbpQ76vSJyPd
	 KGuMlPaLnDD5KEBXlaluY3jxI+ZaFVTnTNZt22aw2cBl/+PcFLCZukr3wYZ0xy9NUTSmK
	 00tUNBLyWfFn2JPWYIx/0WlgsLDOFr/Zb41ULImSfIZW0NIqIgpkaCqQW7+emdAp4ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZtJpFp91;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48CA606A329
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E48CA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZtJpFp91
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797011426; x=1828547426;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=VX8PJq5jgTugT796K5ReeHJe91mJTR7f9Ugt2Msbwws=;
  b=ZtJpFp91GBrRgnSNoP2qpJ3sUW7CH7yutAJPKB+DAVtqTmSzUVMmQvF6
   7/GDTJHlCfGZaMWF3WcoEP+vhfb3WjbowEBNLoHHp7ItodidHB9Ty5uJG
   6ThbjThC8GkWQkQK+68hHTJcv5XMT/OIhrmV7GsMbrFMgrdFH36DG3WWP
   R6ZJmFpw0D32WNFZDKjlLDKwMQ9tCWrufGrqgD6R6wzipmVPnZbRw9wiW
   N3HyeKzk1oDQCooLrycg3T4TIAeEMgTE0PXEYV0CVeLTSrsdo4go4l8+l
   IzNFxGz3pm4ezukaU3VS2vGJNEqvBMvouQ4MJzPDQcYNegMrEEuvlx9Lo
   Q==;
X-CSE-ConnectionGUID: YtCXBSVsTqOqWlhZfCIi2g==
X-CSE-MsgGUID: xglqlrIlRYq3oLN2m6NLVA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5986578"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5986578"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:50:26 -0800
X-CSE-ConnectionGUID: sgIzw+O5QWGHGlIA4Em6DQ==
X-CSE-MsgGUID: NF+oL1hYSCGs2rwXs1naXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="7425818"
Received: from spandruv-desk.jf.intel.com ([10.54.55.20])
  by orviesa010.jf.intel.com with ESMTP; 11 Dec 2026 09:50:26 -0800
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: rafael@kernel.org
Cc: linux-pm@vger.kernel.org,
	sathyanarayanan.kuppuswamy@linux.intel.com,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Subject: [PATCH] powercap: intel_rapl: Use package scope for MSR RAPL on Intel except CLX-AP
Date: Fri, 11 Dec 2026 09:50:09 -0800
Message-ID: <20261211175009.1149184-1-srinivas.pandruvada@linux.intel.com>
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

This also makes rp->id consistent with the PMU helpers
set_pmu_cpumask() and is_rp_pmu_cpu(). They match CPUs against rp->id
using topology_physical_package_id(), which differs from the logical
die ID previously stored on Intel.

TPMI and MMIO RAPL are not affected because they do not use CPU-based
package IDs.

Signed-off-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
---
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
2.56.0

