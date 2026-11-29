Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795993381;
	b=JUdrojo+rOhM+oHTkeyXXyXtur9T760/DE9zf5vinNu1p2oOwOkxt5YIyvK2ZOEE+CaO
	 Meais6L40bw5NEwCS6uwNP3f5UlD/xvbF8GszLutxBH8W1cnLLB5efGnYmcsnNnvdU4Xx
	 7yFIYFzoNDHMCnatfVstRO6zLTNdIJU43c+29cm5GodcCLPJ80R4iFL5Um1E3mpTTp08X
	 JjUFQKpCi1JvIaT7pqh8K0AtDvwm+yG8kLcJjS+U49iYFDMMa+ctEBZoKyzYEXMZf1wGA
	 R5hub5kppsyeT/7NnN5Vw/v071p6cwNsciDPVHKdLZ1WuuAsIRCaCQHZKj9BjufsAOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795993381;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ofB7Mq2rXor/SEmoAFBT6XaC8EJWxOh+6PUZubk3fqI=;
	b=LAL8UNTXopxhys/c2XGv8t0zyqHPRU3CBiBXAs8NWNV+Y2U+/tF5nlScqOOLKq25VW2F
	 rSYZBAqyLj8aHVs9JCjZ+NqtN5XgMihF253wH0CoLYsLzdFghUFZ5m2NzXOMYLBRLms1U
	 g6OuTKwK0pOy6dDZqWjOF8NQyTEuYVVbRkm1UcwK5ECt02TLUGd/4RpSz6I8Ruzly+Sms
	 iznqFN4jJMUIJ5N3PIHryirVuJ984rTVPU31ErK2tlVMl/HmmQkd/CxyBtnX2Q8G/uwhM
	 XpUt7rZfGDeJAigpsSsyrYfN3rM2Md6nY8gLmby6eSpBlGaTs211pKM+YX+b7yxTacQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LxUjwU5o;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DBE0606A31C;
	Sun, 29 Nov 2026 23:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DBE0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LxUjwU5o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795993375; x=1827529375;
  h=date:from:to:cc:subject:message-id;
  bh=y7YBlp/NKRxo6ANLH+bLhHV5Bx3sRpjjxJlDM4WkaM0=;
  b=LxUjwU5ottZPgYkpvpcR8gWlt3hPyvGSk7FDd9ddb0fgyQ/0RSm2V+f9
   bIJBYfwClneRbZc0XiOD0F6NVrbQQDw7R1zfn8jeDL1phhX6BINPeaCdp
   RFN60AdYo/Vx1DRl+NwZFbUw7YlcFbo5KCKCDxzS4fsYbdEeZor5FILH9
   3pmP4O1Z9lV4t0URIjmGkjgDBlRorhJl2VTA96OgD+na7t2mS2v2kAAXr
   JafXP4j3D34waOp0uDI80fzhBQk+rH36Rx0IHTjnOs6/MrOvLwX3YzqQ4
   1hXYMytefH/EoOfmTwiThwNAyroXklalwbFM7/trpVKyDZtYFAw2QAEzD
   A==;
X-CSE-ConnectionGUID: vHQufz+bQpmG5cQ3/8DMMA==
X-CSE-MsgGUID: e9C508B0R4adFhWh0v8BtA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4704965"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4704965"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 15:02:54 -0800
X-CSE-ConnectionGUID: NgpTrZjiQpCjIPWOD6Q16w==
X-CSE-MsgGUID: +PIYrDmhQj2OmF++lLKh9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="13195840"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa009.fm.intel.com with ESMTP; 29 Nov 2026 15:02:51 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXnuy-00000001Zeh-3MLt;
	Sun, 29 Nov 2026 23:02:48 +0000
Date: Mon, 30 Nov 2026 07:02:25 +0800
From: kernel test robot <lkp@intel.com>
To: "Rafael J. Wysocki" <rjw@rjwysocki.net>
Cc: linux-acpi@vger.kernel.org, linux-pm@vger.kernel.org
Subject: [rafael-pm:bleeding-edge] BUILD SUCCESS
 6be5ee0eb4db2ff2b2ef3967950a9561ced9de66
Message-ID: <20261130070225.nM5H4q9A-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git bleeding-edge
branch HEAD: 6be5ee0eb4db2ff2b2ef3967950a9561ced9de66  Merge branch 'pm-cpuidle' into bleeding-edge

elapsed time: 1012m

configs tested: 661
configs skipped: 5

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261127    gcc-16.2.0
alpha                 randconfig-2000-20261128    gcc-13.5.0
alpha                 randconfig-2001-20261127    gcc-16.2.0
alpha                 randconfig-2001-20261128    gcc-13.5.0
alpha                 randconfig-2200-20261127    gcc-12.5.0 smatch
alpha                 randconfig-2200-20261128    gcc-11.5.0 smatch
alpha                randconfig-r2105-20261128    gcc-8.5.0  cocci
alpha                randconfig-r2106-20261128    gcc-11.5.0 cocci
alpha                randconfig-r2106-20261128    gcc-9.5.0  cocci
alpha                randconfig-r2301-20261128    clang-24   sparse
alpha                randconfig-r2303-20261128    gcc-10.5.0 sparse
alpha                randconfig-r2305-20261128    clang-24   sparse
alpha                randconfig-r2307-20261128    gcc-8.5.0  sparse
alpha                randconfig-r2308-20261128    gcc-8.5.0  sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                           axs103_defconfig    clang-17
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261129    gcc-11.5.0
arc                   randconfig-1001-20261129    gcc-11.5.0
arc                   randconfig-2000-20261127    gcc-16.2.0
arc                   randconfig-2000-20261128    gcc-15.3.0
arc                   randconfig-2001-20261127    gcc-16.2.0
arc                   randconfig-2001-20261128    gcc-15.3.0
arc                   randconfig-2002-20261127    gcc-16.2.0
arc                   randconfig-2002-20261128    gcc-15.3.0
arc                   randconfig-2003-20261127    gcc-16.2.0
arc                   randconfig-2003-20261128    gcc-15.3.0
arc                   randconfig-2004-20261127    gcc-16.2.0
arc                   randconfig-2004-20261128    gcc-15.3.0
arc                   randconfig-2005-20261127    gcc-16.2.0
arc                   randconfig-2005-20261128    gcc-15.3.0
arc                   randconfig-2200-20261127    gcc-16.2.0 smatch
arc                   randconfig-2200-20261128    gcc-15.3.0 smatch
arc                  randconfig-r2102-20261127    gcc-15.3.0 cocci
arc                  randconfig-r2104-20261128    gcc-13.5.0 cocci
arc                  randconfig-r2105-20261128    gcc-13.5.0 cocci
arc                  randconfig-r2110-20261127    gcc-11.5.0 cocci
arc                  randconfig-r2111-20261128    gcc-14     cocci
arc                  randconfig-r2301-20261128    gcc-10.5.0 sparse
arc                  randconfig-r2310-20261128    gcc-15.3.0 sparse
arc                     vdk_hs38_smp_defconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                        imx_v6_v7_defconfig    gcc-16.2.0
arm                         multi_v5_defconfig    gcc-16.2.0
arm                   randconfig-1000-20261129    gcc-11.5.0
arm                   randconfig-1001-20261129    gcc-11.5.0
arm                   randconfig-1002-20261129    gcc-11.5.0
arm                   randconfig-1003-20261129    gcc-11.5.0
arm                   randconfig-2000-20261127    gcc-10.5.0
arm                   randconfig-2000-20261128    clang-24
arm                   randconfig-2001-20261127    gcc-10.5.0
arm                   randconfig-2001-20261128    clang-24
arm                   randconfig-2002-20261127    gcc-10.5.0
arm                   randconfig-2002-20261128    clang-24
arm                   randconfig-2200-20261127    gcc-10.5.0 smatch
arm                   randconfig-2200-20261128    clang-24   smatch
arm                   randconfig-2200-20261129    clang-17   smatch
arm                  randconfig-r2105-20261128    gcc-8.5.0  cocci
arm                  randconfig-r2108-20261128    gcc-14     cocci
arm                  randconfig-r2110-20261127    gcc-14.4.0 cocci
arm                  randconfig-r2110-20261129    gcc-11.5.0 cocci
arm                  randconfig-r2301-20261128    clang-22   sparse
arm                  randconfig-r2302-20261128    clang-22   sparse
arm                  randconfig-r2302-20261128    gcc-10.5.0 sparse
arm                  randconfig-r2305-20261128    gcc-10.5.0 sparse
arm                  randconfig-r2311-20261128    gcc-13.5.0 sparse
arm                            u8500_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261129    clang-20
arm64                 randconfig-1001-20261129    clang-20
arm64                 randconfig-1002-20261129    clang-20
arm64                 randconfig-1003-20261129    clang-20
arm64                 randconfig-2000-20261127    gcc-10.5.0
arm64                 randconfig-2000-20261128    clang-24
arm64                 randconfig-2001-20261127    gcc-10.5.0
arm64                 randconfig-2001-20261128    clang-24
arm64                 randconfig-2002-20261127    gcc-10.5.0
arm64                 randconfig-2002-20261128    clang-24
arm64                 randconfig-2200-20261127    clang-24   smatch
arm64                 randconfig-2200-20261128    clang-24   smatch
arm64                randconfig-r2102-20261127    gcc-15.3.0 cocci
arm64                randconfig-r2103-20261127    gcc-15.3.0 cocci
arm64                randconfig-r2108-20261128    clang-24   cocci
arm64                randconfig-r2300-20261128    gcc-10.5.0 sparse
arm64                randconfig-r2305-20261128    clang-24   sparse
arm64                randconfig-r2311-20261127    clang-24   sparse
arm64                randconfig-r2311-20261128    gcc-8.5.0  sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261129    clang-20
csky                  randconfig-1001-20261129    clang-20
csky                  randconfig-2000-20261127    gcc-10.5.0
csky                  randconfig-2000-20261127    gcc-12.5.0
csky                  randconfig-2000-20261128    gcc-16.2.0
csky                  randconfig-2000-20261129    gcc-16.2.0
csky                  randconfig-2001-20261127    gcc-12.5.0
csky                  randconfig-2001-20261128    gcc-16.2.0
csky                  randconfig-2001-20261129    gcc-16.2.0
csky                  randconfig-2200-20261127    gcc-16.2.0 smatch
csky                  randconfig-2200-20261128    gcc-11.5.0 smatch
csky                 randconfig-r2106-20261128    clang-24   cocci
csky                 randconfig-r2111-20261128    gcc-9.5.0  cocci
csky                 randconfig-r2301-20261128    clang-24   sparse
csky                 randconfig-r2303-20261127    gcc-9.5.0  sparse
csky                 randconfig-r2304-20261127    gcc-9.5.0  sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261129    gcc-8.5.0
hexagon               randconfig-1000-20261130    clang-17
hexagon               randconfig-1001-20261129    gcc-8.5.0
hexagon               randconfig-1001-20261130    clang-17
hexagon               randconfig-2000-20261127    clang-24
hexagon               randconfig-2000-20261127    gcc-12.5.0
hexagon               randconfig-2000-20261128    gcc-16.2.0
hexagon               randconfig-2000-20261129    gcc-16.2.0
hexagon               randconfig-2001-20261127    clang-17
hexagon               randconfig-2001-20261127    gcc-12.5.0
hexagon               randconfig-2001-20261128    gcc-16.2.0
hexagon               randconfig-2001-20261129    gcc-16.2.0
hexagon               randconfig-2200-20261127    clang-24   smatch
hexagon               randconfig-2200-20261128    clang-24   smatch
hexagon              randconfig-r2104-20261128    gcc-8.5.0  cocci
hexagon              randconfig-r2109-20261129    gcc-11.5.0 cocci
hexagon              randconfig-r2111-20261128    gcc-11.5.0 cocci
hexagon              randconfig-r2306-20261127    gcc-15.3.0 sparse
hexagon              randconfig-r2308-20261127    gcc-15.3.0 sparse
hexagon              randconfig-r2309-20261128    gcc-8.5.0  sparse
hexagon              randconfig-r2310-20261127    gcc-14     sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261129    clang-22
i386        buildonly-randconfig-1000-20261130    gcc-14
i386        buildonly-randconfig-1001-20261129    clang-22
i386        buildonly-randconfig-1001-20261130    gcc-14
i386        buildonly-randconfig-1002-20261129    clang-22
i386        buildonly-randconfig-1002-20261130    gcc-14
i386        buildonly-randconfig-1003-20261129    clang-22
i386        buildonly-randconfig-1003-20261130    gcc-14
i386        buildonly-randconfig-1004-20261129    clang-22
i386        buildonly-randconfig-1004-20261130    gcc-14
i386        buildonly-randconfig-1005-20261129    clang-22
i386        buildonly-randconfig-1005-20261130    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261129    clang-22
i386                  randconfig-1001-20261129    clang-22
i386                  randconfig-1002-20261129    clang-22
i386                  randconfig-1003-20261129    clang-22
i386                  randconfig-1004-20261129    clang-22
i386                  randconfig-1005-20261129    clang-22
i386                  randconfig-1006-20261129    clang-22
i386                  randconfig-2000-20261127    gcc-14
i386                  randconfig-2000-20261128    clang-22
i386                  randconfig-2001-20261127    clang-22
i386                  randconfig-2001-20261127    gcc-14
i386                  randconfig-2001-20261128    clang-22
i386                  randconfig-2002-20261127    gcc-14
i386                  randconfig-2002-20261128    clang-22
i386                  randconfig-2003-20261127    clang-22
i386                  randconfig-2003-20261127    gcc-14
i386                  randconfig-2003-20261128    clang-22
i386                  randconfig-2004-20261127    clang-22
i386                  randconfig-2004-20261127    gcc-14
i386                  randconfig-2004-20261128    clang-22
i386                  randconfig-2005-20261127    gcc-14
i386                  randconfig-2005-20261128    clang-22
i386                  randconfig-2100-20261127    clang-22   cocci
i386                  randconfig-2100-20261128    gcc-14     cocci
i386                  randconfig-2101-20261127    clang-22   cocci
i386                  randconfig-2101-20261128    gcc-14     cocci
i386                  randconfig-2102-20261127    clang-22   cocci
i386                  randconfig-2102-20261128    gcc-14     cocci
i386                  randconfig-2103-20261127    clang-22   cocci
i386                  randconfig-2103-20261128    gcc-14     cocci
i386                  randconfig-2104-20261127    clang-22   cocci
i386                  randconfig-2104-20261128    gcc-14     cocci
i386                  randconfig-2105-20261127    clang-22   cocci
i386                  randconfig-2105-20261128    gcc-14     cocci
i386                  randconfig-2200-20261127    gcc-14     smatch
i386                  randconfig-2200-20261128    gcc-14     smatch
i386                  randconfig-2200-20261129    gcc-14     smatch
i386                  randconfig-2300-20261127    gcc-13     sparse
i386                  randconfig-2300-20261128    gcc-14     sparse
i386                  randconfig-2301-20261127    gcc-13     sparse
i386                  randconfig-2301-20261128    gcc-14     sparse
i386                  randconfig-2302-20261127    gcc-13     sparse
i386                  randconfig-2302-20261128    gcc-14     sparse
i386                 randconfig-r2110-20261128    gcc-9.5.0  cocci
i386                 randconfig-r2304-20261128    clang-24   sparse
i386                 randconfig-r2305-20261127    gcc-9.5.0  sparse
i386                 randconfig-r2310-20261127    gcc-15.3.0 sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261129    gcc-8.5.0
loongarch             randconfig-1000-20261130    clang-17
loongarch             randconfig-1001-20261129    gcc-8.5.0
loongarch             randconfig-1001-20261130    clang-17
loongarch             randconfig-2000-20261127    clang-24
loongarch             randconfig-2000-20261128    clang-18
loongarch             randconfig-2001-20261127    clang-24
loongarch             randconfig-2001-20261128    clang-18
loongarch             randconfig-2200-20261127    clang-18   smatch
loongarch             randconfig-2200-20261128    clang-22   smatch
loongarch             randconfig-2200-20261129    gcc-16.2.0 smatch
loongarch            randconfig-r2101-20261127    gcc-15.3.0 cocci
loongarch            randconfig-r2101-20261128    gcc-13.5.0 cocci
loongarch            randconfig-r2105-20261128    gcc-8.5.0  cocci
loongarch            randconfig-r2300-20261128    clang-24   sparse
loongarch            randconfig-r2302-20261128    clang-24   sparse
loongarch            randconfig-r2303-20261127    gcc-16.2.0 sparse
loongarch            randconfig-r2303-20261128    clang-24   sparse
loongarch            randconfig-r2306-20261128    gcc-13.5.0 sparse
m68k                              alldefconfig    clang-17
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                         m5407c3_defconfig    clang-17
m68k                  randconfig-2000-20261127    gcc-16.2.0
m68k                  randconfig-2000-20261128    gcc-13.5.0
m68k                  randconfig-2001-20261127    gcc-16.2.0
m68k                  randconfig-2001-20261128    gcc-13.5.0
m68k                  randconfig-2200-20261127    gcc-9.5.0  smatch
m68k                  randconfig-2200-20261128    gcc-8.5.0  smatch
m68k                  randconfig-2200-20261129    gcc-8.5.0  smatch
m68k                 randconfig-r2100-20261128    gcc-13.5.0 cocci
m68k                 randconfig-r2102-20261128    gcc-8.5.0  cocci
m68k                 randconfig-r2308-20261128    gcc-13.5.0 sparse
m68k                 randconfig-r2309-20261128    gcc-13.5.0 sparse
m68k                 randconfig-r2310-20261128    gcc-13.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261127    gcc-16.2.0
microblaze            randconfig-2000-20261128    gcc-13.5.0
microblaze            randconfig-2001-20261127    gcc-16.2.0
microblaze            randconfig-2001-20261128    gcc-13.5.0
microblaze            randconfig-2200-20261127    gcc-16.2.0 smatch
microblaze            randconfig-2200-20261128    gcc-11.5.0 smatch
microblaze           randconfig-r2102-20261127    gcc-15.3.0 cocci
microblaze           randconfig-r2103-20261128    gcc-8.5.0  cocci
microblaze           randconfig-r2104-20261127    gcc-15.3.0 cocci
microblaze           randconfig-r2105-20261127    gcc-15.3.0 cocci
microblaze           randconfig-r2109-20261127    gcc-14.4.0 cocci
microblaze           randconfig-r2300-20261128    clang-22   sparse
microblaze           randconfig-r2301-20261127    gcc-9.5.0  sparse
microblaze           randconfig-r2306-20261128    gcc-15.3.0 sparse
microblaze           randconfig-r2311-20261127    gcc-15.3.0 sparse
microblaze           randconfig-r2311-20261128    gcc-15.3.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                       bmips_stb_defconfig    clang-17
mips                           eyeq5_defconfig    clang-17
mips                  randconfig-2000-20261127    gcc-14.4.0
mips                  randconfig-2000-20261128    gcc-16.2.0
mips                  randconfig-2000-20261129    gcc-16.2.0
mips                  randconfig-2001-20261127    gcc-14.4.0
mips                  randconfig-2001-20261128    gcc-16.2.0
mips                  randconfig-2001-20261129    gcc-16.2.0
mips                  randconfig-2002-20261127    gcc-14.4.0
mips                  randconfig-2002-20261128    gcc-16.2.0
mips                  randconfig-2002-20261129    gcc-16.2.0
mips                  randconfig-2200-20261127    clang-24   smatch
mips                  randconfig-2200-20261128    clang-17   smatch
mips                  randconfig-2200-20261129    gcc-12.5.0 smatch
mips                 randconfig-r2101-20261128    gcc-8.5.0  cocci
mips                 randconfig-r2102-20261128    gcc-13.5.0 cocci
mips                 randconfig-r2103-20261128    gcc-13.5.0 cocci
mips                 randconfig-r2104-20261127    gcc-15.3.0 cocci
mips                 randconfig-r2109-20261128    clang-24   cocci
mips                 randconfig-r2304-20261127    gcc-16.2.0 sparse
mips                 randconfig-r2306-20261127    gcc-14     sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261129    gcc-8.5.0
nios2                 randconfig-1000-20261130    clang-17
nios2                 randconfig-1001-20261129    gcc-8.5.0
nios2                 randconfig-1001-20261130    clang-17
nios2                 randconfig-2000-20261127    clang-24
nios2                 randconfig-2000-20261128    clang-18
nios2                 randconfig-2001-20261127    clang-24
nios2                 randconfig-2001-20261128    clang-18
nios2                 randconfig-2200-20261127    gcc-8.5.0  smatch
nios2                 randconfig-2200-20261128    gcc-8.5.0  smatch
nios2                 randconfig-2200-20261129    gcc-8.5.0  smatch
nios2                randconfig-r2102-20261128    gcc-8.5.0  cocci
nios2                randconfig-r2106-20261127    gcc-14.4.0 cocci
nios2                randconfig-r2107-20261128    gcc-11.5.0 cocci
nios2                randconfig-r2108-20261128    gcc-11.5.0 cocci
nios2                randconfig-r2111-20261128    gcc-12.5.0 cocci
nios2                randconfig-r2307-20261128    gcc-8.5.0  sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261127    gcc-14.4.0
openrisc              randconfig-2000-20261128    gcc-16.2.0
openrisc              randconfig-2000-20261129    gcc-16.2.0
openrisc              randconfig-2001-20261127    gcc-14.4.0
openrisc              randconfig-2001-20261128    gcc-16.2.0
openrisc              randconfig-2001-20261129    gcc-16.2.0
openrisc              randconfig-2002-20261127    gcc-14.4.0
openrisc              randconfig-2002-20261128    gcc-16.2.0
openrisc              randconfig-2002-20261129    gcc-16.2.0
openrisc              randconfig-2200-20261127    gcc-12.5.0 smatch
openrisc              randconfig-2200-20261128    gcc-11.5.0 smatch
openrisc              randconfig-2200-20261129    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261128    gcc-8.5.0  cocci
openrisc             randconfig-r2108-20261127    gcc-11.5.0 cocci
openrisc             randconfig-r2108-20261129    gcc-11.5.0 cocci
openrisc             randconfig-r2109-20261128    gcc-12.5.0 cocci
openrisc             randconfig-r2111-20261129    gcc-11.5.0 cocci
openrisc             randconfig-r2301-20261127    gcc-16.2.0 sparse
openrisc             randconfig-r2306-20261128    gcc-8.5.0  sparse
openrisc             randconfig-r2310-20261128    gcc-8.5.0  sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261129    gcc-14.4.0
parisc                randconfig-1000-20261130    gcc-11.5.0
parisc                randconfig-1001-20261129    gcc-14.4.0
parisc                randconfig-1001-20261130    gcc-11.5.0
parisc                randconfig-2000-20261127    clang-24
parisc                randconfig-2000-20261128    clang-18
parisc                randconfig-2001-20261127    clang-24
parisc                randconfig-2001-20261128    clang-18
parisc                randconfig-2200-20261127    gcc-10.5.0 smatch
parisc                randconfig-2200-20261128    gcc-9.5.0  smatch
parisc                randconfig-2200-20261129    gcc-12.5.0 smatch
parisc               randconfig-r2100-20261128    gcc-8.5.0  cocci
parisc               randconfig-r2101-20261128    gcc-8.5.0  cocci
parisc               randconfig-r2103-20261128    gcc-8.5.0  cocci
parisc               randconfig-r2104-20261127    gcc-15.3.0 cocci
parisc               randconfig-r2104-20261128    gcc-8.5.0  cocci
parisc               randconfig-r2107-20261128    gcc-12.5.0 cocci
parisc               randconfig-r2109-20261127    gcc-11.5.0 cocci
parisc               randconfig-r2110-20261128    clang-24   cocci
parisc               randconfig-r2305-20261127    gcc-16.2.0 sparse
parisc               randconfig-r2307-20261127    gcc-15.3.0 sparse
parisc64                             defconfig    clang-24
powerpc                      akebono_defconfig    clang-17
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc               randconfig-1000-20261129    gcc-14.4.0
powerpc               randconfig-1000-20261130    gcc-11.5.0
powerpc               randconfig-1001-20261129    gcc-14.4.0
powerpc               randconfig-1001-20261130    gcc-11.5.0
powerpc               randconfig-2000-20261127    gcc-15.3.0
powerpc               randconfig-2000-20261128    clang-24
powerpc               randconfig-2001-20261127    gcc-15.3.0
powerpc               randconfig-2001-20261128    clang-24
powerpc               randconfig-2002-20261127    gcc-15.3.0
powerpc               randconfig-2002-20261128    clang-24
powerpc               randconfig-2200-20261127    clang-24   smatch
powerpc               randconfig-2200-20261128    clang-24   smatch
powerpc              randconfig-r2100-20261127    gcc-15.3.0 cocci
powerpc              randconfig-r2106-20261128    gcc-12.5.0 cocci
powerpc              randconfig-r2107-20261128    gcc-9.5.0  cocci
powerpc              randconfig-r2304-20261128    clang-24   sparse
powerpc              randconfig-r2304-20261128    gcc-10.5.0 sparse
powerpc              randconfig-r2307-20261127    clang-24   sparse
powerpc              randconfig-r2308-20261128    gcc-8.5.0  sparse
powerpc                     sam440ep_defconfig    clang-17
powerpc                     socrates_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261129    gcc-14.4.0
powerpc64             randconfig-1000-20261130    gcc-11.5.0
powerpc64             randconfig-1001-20261129    gcc-14.4.0
powerpc64             randconfig-1001-20261130    gcc-11.5.0
powerpc64             randconfig-2000-20261127    gcc-15.3.0
powerpc64             randconfig-2000-20261128    clang-24
powerpc64             randconfig-2001-20261127    gcc-15.3.0
powerpc64             randconfig-2001-20261128    clang-24
powerpc64             randconfig-2002-20261127    gcc-15.3.0
powerpc64             randconfig-2002-20261128    clang-24
powerpc64             randconfig-2200-20261127    gcc-15.3.0 smatch
powerpc64             randconfig-2200-20261128    clang-22   smatch
powerpc64            randconfig-r2100-20261127    gcc-15.3.0 cocci
powerpc64            randconfig-r2101-20261128    gcc-8.5.0  cocci
powerpc64            randconfig-r2103-20261129    gcc-11.5.0 cocci
powerpc64            randconfig-r2110-20261128    gcc-12.5.0 cocci
powerpc64            randconfig-r2300-20261127    gcc-16.2.0 sparse
powerpc64            randconfig-r2303-20261127    clang-22   sparse
powerpc64            randconfig-r2306-20261127    clang-24   sparse
powerpc64            randconfig-r2309-20261127    clang-24   sparse
powerpc64            randconfig-r2309-20261127    gcc-14     sparse
powerpc64            randconfig-r2310-20261127    clang-24   sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261130    gcc-10.5.0
riscv                 randconfig-1001-20261130    gcc-10.5.0
riscv                 randconfig-2000-20261127    clang-17
riscv                 randconfig-2000-20261128    clang-24
riscv                 randconfig-2000-20261129    gcc-13.5.0
riscv                 randconfig-2001-20261127    clang-17
riscv                 randconfig-2001-20261128    clang-24
riscv                 randconfig-2001-20261129    gcc-13.5.0
riscv                 randconfig-2002-20261127    clang-17
riscv                 randconfig-2002-20261128    clang-24
riscv                 randconfig-2002-20261129    gcc-13.5.0
riscv                 randconfig-2003-20261127    clang-17
riscv                 randconfig-2003-20261128    clang-24
riscv                 randconfig-2003-20261129    gcc-13.5.0
riscv                 randconfig-2004-20261127    clang-17
riscv                 randconfig-2004-20261128    clang-24
riscv                 randconfig-2004-20261129    gcc-13.5.0
riscv                 randconfig-2005-20261127    clang-17
riscv                 randconfig-2005-20261128    clang-24
riscv                 randconfig-2005-20261129    gcc-13.5.0
riscv                 randconfig-2200-20261127    gcc-13.5.0 smatch
riscv                 randconfig-2200-20261128    clang-24   smatch
riscv                randconfig-r2102-20261129    gcc-11.5.0 cocci
riscv                randconfig-r2103-20261127    gcc-15.3.0 cocci
riscv                randconfig-r2108-20261127    gcc-14.4.0 cocci
riscv                randconfig-r2308-20261127    clang-24   sparse
riscv                randconfig-r2309-20261128    gcc-15.3.0 sparse
riscv                randconfig-r2309-20261128    gcc-8.5.0  sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261130    gcc-10.5.0
s390                  randconfig-1001-20261130    gcc-10.5.0
s390                  randconfig-2000-20261127    clang-24
s390                  randconfig-2000-20261128    clang-17
s390                  randconfig-2000-20261129    gcc-13.5.0
s390                  randconfig-2001-20261127    clang-24
s390                  randconfig-2001-20261128    clang-17
s390                  randconfig-2001-20261129    gcc-13.5.0
s390                  randconfig-2002-20261127    clang-24
s390                  randconfig-2002-20261128    clang-17
s390                  randconfig-2002-20261129    gcc-13.5.0
s390                  randconfig-2003-20261127    clang-24
s390                  randconfig-2003-20261128    clang-17
s390                  randconfig-2003-20261129    gcc-13.5.0
s390                  randconfig-2004-20261127    clang-24
s390                  randconfig-2004-20261128    clang-17
s390                  randconfig-2004-20261129    gcc-13.5.0
s390                  randconfig-2005-20261127    clang-24
s390                  randconfig-2005-20261128    clang-17
s390                  randconfig-2005-20261129    gcc-13.5.0
s390                  randconfig-2200-20261127    clang-18   smatch
s390                  randconfig-2200-20261128    clang-24   smatch
s390                  randconfig-2200-20261129    clang-24   smatch
s390                 randconfig-r2100-20261129    gcc-11.5.0 cocci
s390                 randconfig-r2101-20261129    gcc-11.5.0 cocci
s390                 randconfig-r2105-20261127    gcc-15.3.0 cocci
s390                 randconfig-r2301-20261127    clang-22   sparse
s390                 randconfig-r2307-20261127    gcc-14     sparse
s390                 randconfig-r2308-20261128    gcc-15.3.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                    randconfig-1000-20261130    gcc-10.5.0
sh                    randconfig-1001-20261130    gcc-10.5.0
sh                    randconfig-2000-20261127    gcc-12.5.0
sh                    randconfig-2000-20261128    gcc-15.3.0
sh                    randconfig-2000-20261129    gcc-16.2.0
sh                    randconfig-2001-20261127    gcc-12.5.0
sh                    randconfig-2001-20261128    gcc-15.3.0
sh                    randconfig-2001-20261129    gcc-16.2.0
sh                    randconfig-2002-20261127    gcc-12.5.0
sh                    randconfig-2002-20261128    gcc-15.3.0
sh                    randconfig-2002-20261129    gcc-16.2.0
sh                    randconfig-2003-20261127    gcc-12.5.0
sh                    randconfig-2003-20261128    gcc-15.3.0
sh                    randconfig-2003-20261129    gcc-16.2.0
sh                    randconfig-2004-20261127    gcc-12.5.0
sh                    randconfig-2004-20261128    gcc-15.3.0
sh                    randconfig-2004-20261129    gcc-16.2.0
sh                    randconfig-2005-20261127    gcc-12.5.0
sh                    randconfig-2005-20261128    gcc-15.3.0
sh                    randconfig-2005-20261129    gcc-16.2.0
sh                    randconfig-2200-20261127    gcc-16.2.0 smatch
sh                    randconfig-2200-20261128    gcc-11.5.0 smatch
sh                   randconfig-r2104-20261129    gcc-11.5.0 cocci
sh                   randconfig-r2107-20261127    gcc-14.4.0 cocci
sh                   randconfig-r2110-20261128    gcc-14     cocci
sh                   randconfig-r2300-20261128    clang-24   sparse
sh                   randconfig-r2302-20261127    clang-22   sparse
sh                   randconfig-r2302-20261128    clang-24   sparse
sh                   randconfig-r2305-20261127    clang-22   sparse
sh                      sh7710voipgw_defconfig    gcc-16.2.0
sh                             titan_defconfig    clang-17
sparc                             alldefconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261129    gcc-14
sparc                 randconfig-1001-20261129    gcc-14
sparc                 randconfig-2000-20261127    gcc-13.5.0
sparc                 randconfig-2000-20261128    gcc-10.5.0
sparc                 randconfig-2001-20261127    gcc-13.5.0
sparc                 randconfig-2001-20261128    gcc-10.5.0
sparc                 randconfig-2200-20261127    gcc-12.5.0 smatch
sparc                 randconfig-2200-20261128    gcc-8.5.0  smatch
sparc                randconfig-r2307-20261128    gcc-13.5.0 sparse
sparc                randconfig-r2311-20261127    gcc-14     sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261129    gcc-14
sparc64               randconfig-1001-20261129    gcc-14
sparc64               randconfig-2000-20261127    gcc-13.5.0
sparc64               randconfig-2000-20261128    gcc-10.5.0
sparc64               randconfig-2001-20261127    gcc-13.5.0
sparc64               randconfig-2001-20261128    gcc-10.5.0
sparc64               randconfig-2200-20261127    clang-20   smatch
sparc64               randconfig-2200-20261128    clang-24   smatch
sparc64              randconfig-r2100-20261128    gcc-8.5.0  cocci
sparc64              randconfig-r2101-20261127    gcc-15.3.0 cocci
sparc64              randconfig-r2103-20261128    gcc-8.5.0  cocci
sparc64              randconfig-r2105-20261127    gcc-15.3.0 cocci
sparc64              randconfig-r2107-20261129    gcc-11.5.0 cocci
sparc64              randconfig-r2111-20261127    gcc-14.4.0 cocci
sparc64              randconfig-r2303-20261128    clang-22   sparse
sparc64              randconfig-r2311-20261128    gcc-8.5.0  sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261129    gcc-14
um                    randconfig-1001-20261129    gcc-14
um                    randconfig-2000-20261127    gcc-13.5.0
um                    randconfig-2000-20261128    gcc-10.5.0
um                    randconfig-2001-20261127    gcc-13.5.0
um                    randconfig-2001-20261128    gcc-10.5.0
um                    randconfig-2200-20261127    clang-24   smatch
um                    randconfig-2200-20261128    gcc-12     smatch
um                   randconfig-r2106-20261127    gcc-11.5.0 cocci
um                   randconfig-r2107-20261128    clang-24   cocci
um                   randconfig-r2108-20261128    gcc-12.5.0 cocci
um                   randconfig-r2109-20261128    gcc-14     cocci
um                   randconfig-r2300-20261127    gcc-9.5.0  sparse
um                   randconfig-r2306-20261128    gcc-8.5.0  sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261129    gcc-14
x86_64      buildonly-randconfig-1000-20261130    gcc-14
x86_64      buildonly-randconfig-1001-20261129    gcc-14
x86_64      buildonly-randconfig-1001-20261130    gcc-14
x86_64      buildonly-randconfig-1002-20261129    gcc-14
x86_64      buildonly-randconfig-1002-20261130    gcc-14
x86_64      buildonly-randconfig-1003-20261129    gcc-14
x86_64      buildonly-randconfig-1003-20261130    gcc-14
x86_64      buildonly-randconfig-1004-20261129    gcc-14
x86_64      buildonly-randconfig-1004-20261130    gcc-14
x86_64      buildonly-randconfig-1005-20261129    gcc-14
x86_64      buildonly-randconfig-1005-20261130    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261129    clang-22
x86_64                randconfig-1000-20261130    clang-22
x86_64                randconfig-1001-20261129    clang-22
x86_64                randconfig-1001-20261130    clang-22
x86_64                randconfig-1002-20261129    clang-22
x86_64                randconfig-1002-20261130    clang-22
x86_64                randconfig-1003-20261129    clang-22
x86_64                randconfig-1003-20261130    clang-22
x86_64                randconfig-1004-20261129    clang-22
x86_64                randconfig-1004-20261130    clang-22
x86_64                randconfig-1005-20261129    clang-22
x86_64                randconfig-1005-20261130    clang-22
x86_64                randconfig-2000-20261127    gcc-14
x86_64                randconfig-2000-20261128    gcc-14
x86_64                randconfig-2001-20261127    gcc-14
x86_64                randconfig-2001-20261128    gcc-14
x86_64                randconfig-2002-20261127    gcc-14
x86_64                randconfig-2002-20261128    gcc-14
x86_64                randconfig-2003-20261127    gcc-14
x86_64                randconfig-2003-20261128    gcc-14
x86_64                randconfig-2004-20261127    gcc-14
x86_64                randconfig-2004-20261128    gcc-14
x86_64                randconfig-2005-20261127    gcc-14
x86_64                randconfig-2005-20261128    gcc-14
x86_64                randconfig-2100-20261127    clang-22   cocci
x86_64                randconfig-2100-20261128    clang-22   cocci
x86_64                randconfig-2101-20261127    clang-22   cocci
x86_64                randconfig-2101-20261128    clang-22   cocci
x86_64                randconfig-2102-20261127    clang-22   cocci
x86_64                randconfig-2102-20261128    clang-22   cocci
x86_64                randconfig-2103-20261127    clang-22   cocci
x86_64                randconfig-2103-20261128    clang-22   cocci
x86_64                randconfig-2104-20261127    clang-22   cocci
x86_64                randconfig-2104-20261128    clang-22   cocci
x86_64                randconfig-2105-20261127    clang-22   cocci
x86_64                randconfig-2105-20261128    clang-22   cocci
x86_64                randconfig-2200-20261127    gcc-14     smatch
x86_64                randconfig-2200-20261128    clang-22   smatch
x86_64                randconfig-2300-20261127    gcc-13     sparse
x86_64                randconfig-2300-20261128    gcc-14     sparse
x86_64                randconfig-2301-20261127    gcc-13     sparse
x86_64                randconfig-2301-20261128    gcc-14     sparse
x86_64                randconfig-2302-20261127    gcc-13     sparse
x86_64                randconfig-2302-20261128    gcc-14     sparse
x86_64               randconfig-r2102-20261128    gcc-8.5.0  cocci
x86_64               randconfig-r2105-20261129    gcc-11.5.0 cocci
x86_64               randconfig-r2106-20261128    gcc-14     cocci
x86_64               randconfig-r2106-20261129    gcc-11.5.0 cocci
x86_64               randconfig-r2107-20261128    gcc-14     cocci
x86_64               randconfig-r2108-20261128    gcc-9.5.0  cocci
x86_64               randconfig-r2109-20261128    gcc-9.5.0  cocci
x86_64               randconfig-r2110-20261128    gcc-11.5.0 cocci
x86_64               randconfig-r2111-20261127    gcc-11.5.0 cocci
x86_64               randconfig-r2304-20261127    clang-22   sparse
x86_64               randconfig-r2304-20261128    clang-22   sparse
x86_64               randconfig-r2307-20261128    gcc-15.3.0 sparse
x86_64               randconfig-r2308-20261127    gcc-14     sparse
x86_64               randconfig-r2310-20261128    gcc-8.5.0  sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-1000-20261129    gcc-14
xtensa                randconfig-1001-20261129    gcc-14
xtensa                randconfig-2000-20261127    gcc-12.5.0
xtensa                randconfig-2000-20261127    gcc-8.5.0
xtensa                randconfig-2000-20261128    gcc-16.2.0
xtensa                randconfig-2000-20261129    gcc-16.2.0
xtensa                randconfig-2001-20261127    gcc-12.5.0
xtensa                randconfig-2001-20261128    gcc-16.2.0
xtensa                randconfig-2001-20261129    gcc-16.2.0
xtensa                randconfig-2200-20261127    gcc-10.5.0 smatch
xtensa                randconfig-2200-20261128    gcc-8.5.0  smatch
xtensa                randconfig-2200-20261129    gcc-16.2.0 smatch
xtensa               randconfig-r2104-20261128    gcc-8.5.0  cocci
xtensa               randconfig-r2107-20261127    gcc-11.5.0 cocci
xtensa               randconfig-r2109-20261128    gcc-11.5.0 cocci
xtensa               randconfig-r2111-20261128    clang-24   cocci
xtensa               randconfig-r2300-20261127    clang-22   sparse
xtensa               randconfig-r2302-20261127    gcc-16.2.0 sparse
xtensa               randconfig-r2302-20261127    gcc-9.5.0  sparse
xtensa               randconfig-r2305-20261128    clang-22   sparse
xtensa               randconfig-r2309-20261127    gcc-15.3.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
