Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183693;
	b=cmuprhUisSs5JxY02YFW9E3Ltx53yTB9i4cB0jnUbM4lnAJEirXsF1WmSD7suz24KR0H
	 Q72tPordR2xVc8CZPw1Tr+CJaucQZ5do9XHEeGVJJnRQAkftAI+rk2ecDdI5+PM9JrvKG
	 ztka3crVZl3/JHGgNxMKdOu1CMla+NHSs+2XWCQd8jjhg6BRlnscN9qLFa6SFmI2hz7Ax
	 6SO7MFYgGRToSwEPzLntIxQDfAC4ftsZ/0LTs1y8JeQHamOLs0k3GE1p7+gujjG0Uh4Jp
	 P/IBMAQk9oBjUtOwwPHH6bmnsAttB92S7C+dfxDBxUQ3+giLpMR5UOrNBgohJsKCjsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183693;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ZsVvJfh3EYqFlgae2y/WMBL0G5tNWv4ODbTKh232p4w=;
	b=EphZyoSP6n763Pdz6ANCpmAzmKUpJVX+ny+pJ+SfW0rjAUq2aqvGHglRDs+79OAKUBQE
	 kmhsmhTRX+XsLTOOwT1RYOYM8VsY9rNrKMd8u+zdfOwm26HRLSw6eGVtntVQCRFRd3UBx
	 pn4H6ZZyAKZznP4lEmWXikCe2vbMuWeP2miG1Wn0VszgFkCIrYhsUsT30hYxV8KZFtO1B
	 3wfhYLosZTKBbUPPJ7TGon56turUUef5txBEMYBN8QA3Ykf00NCsfKx7yxaGjmUt/FCrP
	 7z3grDtL/PACr8Qpo0ENY3j+jB9RGPBPngjCEjDIwtIt5NYWuLirpbhHg1TfIrjuI/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MQhzC+tZ;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9F9606A31A
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 03:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB9F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MQhzC+tZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796183692; x=1827719692;
  h=date:from:to:cc:subject:message-id;
  bh=ZsVvJfh3EYqFlgae2y/WMBL0G5tNWv4ODbTKh232p4w=;
  b=MQhzC+tZbMLtFRkZ/6efbAzbZ+jhmssVpsJWqoaxyVf6MRb9KYOWhgRQ
   wl47mW0IVLXPjxIcdz28lY72rAKVtCDEnKgcUoZEGWm2XQwrdyPK2ZGN8
   m5SwFY0D10qM0Mw8kRgVghXekr3dJaMjzrCy6Hv7RxPYiQvRrBys2dws5
   e0tyVy3oj98JuCIRIlQ3K8Z8OG2AbLnPzDrH0Dilhq3nNek4ZvvAVZ7Wj
   JKP2laCf6e5pQjm8AePQc2HIZHVspupSY9VGgC7/GXdzEl20z97X7N1nM
   P5QBcwyrVyrNW8ZvC/5H2CdfMQuEKIZhO0VPjjsVbE5sitLtJjeW2yj67
   w==;
X-CSE-ConnectionGUID: T/9NeUlfQ9mDGdFDU0gLaQ==
X-CSE-MsgGUID: 2HsL/z2oQhSkdxx1j641Og==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5126809"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5126809"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 19:54:51 -0800
X-CSE-ConnectionGUID: 8+095FycR7C1GY3CsK2g0g==
X-CSE-MsgGUID: CnKzD6oxTR+F3fG2ja2ITA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13256333"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 01 Dec 2026 19:54:50 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYbQd-00000001eTN-2Fsw;
	Wed, 02 Dec 2026 03:54:47 +0000
Date: Wed, 02 Dec 2026 11:54:06 +0800
From: kernel test robot <lkp@intel.com>
To: Mario Limonciello <superm1@kernel.org>
Cc: linux-pm@vger.kernel.org
Subject: [amd-pstate:bleeding-edge] BUILD SUCCESS
 320d3b0a3b950c87c555333965895bb368b0bc06
Message-ID: <20261202115406.TMmE9Ncn-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/superm1/linux.git bleeding-edge
branch HEAD: 320d3b0a3b950c87c555333965895bb368b0bc06  cpufreq: amd-pstate: Preserve names for aliased EPP values

elapsed time: 984m

configs tested: 775
configs skipped: 23

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261130    gcc-8.5.0
alpha                 randconfig-2000-20261201    gcc-8.5.0
alpha                 randconfig-2001-20261130    gcc-8.5.0
alpha                 randconfig-2001-20261201    gcc-8.5.0
alpha                 randconfig-2200-20261130    gcc-14.4.0 smatch
alpha                 randconfig-2200-20261201    gcc-16.2.0 smatch
alpha                randconfig-r2102-20261130    gcc-13.5.0 cocci
alpha                randconfig-r2103-20261201    gcc-16.2.0 cocci
alpha                randconfig-r2106-20261201    gcc-14     cocci
alpha                randconfig-r2106-20261201    gcc-8.5.0  cocci
alpha                randconfig-r2108-20261201    gcc-14     cocci
alpha                randconfig-r2301-20261130    gcc-16.2.0 sparse
alpha                randconfig-r2304-20261201    gcc-16.2.0 sparse
arc                               allmodconfig    clang-24
arc                               allmodconfig    gcc-16.2.0
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                               allyesconfig    gcc-16.2.0
arc                       axs103_smp_defconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261201    clang-24
arc                   randconfig-1000-20261202    gcc-12.5.0
arc                   randconfig-1001-20261201    clang-24
arc                   randconfig-1001-20261202    gcc-12.5.0
arc                   randconfig-2000-20261130    gcc-8.5.0
arc                   randconfig-2000-20261201    gcc-8.5.0
arc                   randconfig-2001-20261130    gcc-8.5.0
arc                   randconfig-2001-20261201    gcc-8.5.0
arc                   randconfig-2002-20261130    gcc-8.5.0
arc                   randconfig-2002-20261201    gcc-8.5.0
arc                   randconfig-2003-20261130    gcc-8.5.0
arc                   randconfig-2003-20261201    gcc-8.5.0
arc                   randconfig-2004-20261130    gcc-8.5.0
arc                   randconfig-2004-20261201    gcc-8.5.0
arc                   randconfig-2005-20261130    gcc-8.5.0
arc                   randconfig-2005-20261201    gcc-8.5.0
arc                   randconfig-2200-20261130    gcc-14.4.0 smatch
arc                   randconfig-2200-20261201    gcc-16.2.0 smatch
arc                  randconfig-r2100-20261130    gcc-13.5.0 cocci
arc                  randconfig-r2101-20261130    gcc-14     cocci
arc                  randconfig-r2101-20261201    gcc-16.2.0 cocci
arc                  randconfig-r2101-20261201    gcc-9.5.0  cocci
arc                  randconfig-r2104-20261130    gcc-16.2.0 cocci
arc                  randconfig-r2106-20261130    clang-22   cocci
arc                  randconfig-r2110-20261130    clang-22   cocci
arc                  randconfig-r2110-20261130    gcc-14     cocci
arc                  randconfig-r2300-20261130    gcc-16.2.0 sparse
arc                  randconfig-r2302-20261130    clang-22   sparse
arc                  randconfig-r2304-20261130    clang-24   sparse
arc                  randconfig-r2306-20261130    gcc-13.5.0 sparse
arc                  randconfig-r2306-20261201    gcc-14     sparse
arc                  randconfig-r2310-20261130    gcc-11.5.0 sparse
arc                  randconfig-r2311-20261201    clang-24   sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                          nhk8815_defconfig    clang-24
arm                             qcom_defconfig    clang-20
arm                   randconfig-1000-20261201    clang-24
arm                   randconfig-1000-20261202    gcc-12.5.0
arm                   randconfig-1001-20261201    clang-24
arm                   randconfig-1001-20261202    gcc-12.5.0
arm                   randconfig-1002-20261201    clang-24
arm                   randconfig-1002-20261202    gcc-12.5.0
arm                   randconfig-1003-20261201    clang-24
arm                   randconfig-1003-20261202    gcc-12.5.0
arm                   randconfig-2000-20261130    gcc-8.5.0
arm                   randconfig-2000-20261201    gcc-10.5.0
arm                   randconfig-2001-20261130    gcc-8.5.0
arm                   randconfig-2001-20261201    gcc-10.5.0
arm                   randconfig-2002-20261130    gcc-8.5.0
arm                   randconfig-2002-20261201    gcc-10.5.0
arm                   randconfig-2200-20261130    gcc-8.5.0  smatch
arm                   randconfig-2200-20261201    clang-24   smatch
arm                  randconfig-r2100-20261130    gcc-16.2.0 cocci
arm                  randconfig-r2104-20261201    gcc-8.5.0  cocci
arm                  randconfig-r2106-20261201    gcc-13.5.0 cocci
arm                  randconfig-r2108-20261201    gcc-8.5.0  cocci
arm                  randconfig-r2111-20261201    clang-24   cocci
arm                  randconfig-r2300-20261130    gcc-13.5.0 sparse
arm                  randconfig-r2301-20261130    clang-22   sparse
arm                  randconfig-r2302-20261130    gcc-16.2.0 sparse
arm                  randconfig-r2304-20261201    gcc-8.5.0  sparse
arm                  randconfig-r2307-20261201    gcc-15.3.0 sparse
arm                  randconfig-r2309-20261201    clang-24   sparse
arm                  randconfig-r2311-20261130    clang-22   sparse
arm                         spear3xx_defconfig    clang-20
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261201    gcc-16.2.0
arm64                 randconfig-1000-20261202    clang-20
arm64                 randconfig-1001-20261201    gcc-16.2.0
arm64                 randconfig-1001-20261202    clang-20
arm64                 randconfig-1002-20261201    gcc-16.2.0
arm64                 randconfig-1002-20261202    clang-20
arm64                 randconfig-1003-20261201    gcc-16.2.0
arm64                 randconfig-1003-20261202    clang-20
arm64                 randconfig-2000-20261130    gcc-8.5.0
arm64                 randconfig-2000-20261201    gcc-10.5.0
arm64                 randconfig-2001-20261130    gcc-8.5.0
arm64                 randconfig-2001-20261201    gcc-10.5.0
arm64                 randconfig-2002-20261130    gcc-8.5.0
arm64                 randconfig-2002-20261201    gcc-10.5.0
arm64                 randconfig-2200-20261130    gcc-13.5.0 smatch
arm64                 randconfig-2200-20261201    gcc-8.5.0  smatch
arm64                randconfig-r2103-20261201    gcc-14     cocci
arm64                randconfig-r2103-20261201    gcc-16.2.0 cocci
arm64                randconfig-r2110-20261201    gcc-8.5.0  cocci
arm64                randconfig-r2305-20261130    gcc-13.5.0 sparse
arm64                randconfig-r2306-20261201    clang-24   sparse
arm64                randconfig-r2307-20261130    gcc-13.5.0 sparse
arm64                randconfig-r2307-20261130    gcc-16.2.0 sparse
arm64                randconfig-r2310-20261130    clang-24   sparse
arm64                randconfig-r2310-20261130    gcc-13.5.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    clang-20
csky                                 defconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261201    gcc-16.2.0
csky                  randconfig-1000-20261202    clang-20
csky                  randconfig-1001-20261201    gcc-16.2.0
csky                  randconfig-1001-20261202    clang-20
csky                  randconfig-2000-20261130    gcc-8.5.0
csky                  randconfig-2000-20261201    clang-22
csky                  randconfig-2001-20261130    gcc-8.5.0
csky                  randconfig-2001-20261201    clang-22
csky                  randconfig-2200-20261130    gcc-16.2.0 smatch
csky                  randconfig-2200-20261201    gcc-16.2.0 smatch
csky                 randconfig-r2100-20261201    gcc-16.2.0 cocci
csky                 randconfig-r2101-20261130    gcc-13.5.0 cocci
csky                 randconfig-r2101-20261201    gcc-14     cocci
csky                 randconfig-r2102-20261201    gcc-16.2.0 cocci
csky                 randconfig-r2105-20261130    gcc-14     cocci
csky                 randconfig-r2107-20261201    gcc-9.5.0  cocci
csky                 randconfig-r2109-20261201    gcc-9.5.0  cocci
csky                 randconfig-r2300-20261201    clang-20   sparse
csky                 randconfig-r2307-20261201    gcc-10.5.0 sparse
csky                 randconfig-r2308-20261130    gcc-16.2.0 sparse
csky                 randconfig-r2310-20261201    gcc-10.5.0 sparse
csky                 randconfig-r2310-20261201    gcc-8.5.0  sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261201    gcc-9.5.0
hexagon               randconfig-1000-20261202    gcc-8.5.0
hexagon               randconfig-1001-20261201    gcc-9.5.0
hexagon               randconfig-1001-20261202    gcc-8.5.0
hexagon               randconfig-2000-20261130    gcc-8.5.0
hexagon               randconfig-2000-20261201    clang-22
hexagon               randconfig-2001-20261130    gcc-8.5.0
hexagon               randconfig-2001-20261201    clang-22
hexagon               randconfig-2200-20261130    clang-19   smatch
hexagon               randconfig-2200-20261201    clang-24   smatch
hexagon              randconfig-r2104-20261130    clang-24   cocci
hexagon              randconfig-r2108-20261201    clang-24   cocci
hexagon              randconfig-r2109-20261130    clang-22   cocci
hexagon              randconfig-r2109-20261130    gcc-14     cocci
hexagon              randconfig-r2304-20261130    clang-22   sparse
hexagon              randconfig-r2306-20261130    gcc-11.5.0 sparse
hexagon              randconfig-r2310-20261201    clang-24   sparse
hexagon              randconfig-r2311-20261130    gcc-11.5.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261201    clang-22
i386        buildonly-randconfig-1000-20261202    gcc-14
i386        buildonly-randconfig-1001-20261201    clang-22
i386        buildonly-randconfig-1001-20261202    gcc-14
i386        buildonly-randconfig-1002-20261201    clang-22
i386        buildonly-randconfig-1002-20261202    gcc-14
i386        buildonly-randconfig-1003-20261201    clang-22
i386        buildonly-randconfig-1003-20261202    gcc-14
i386        buildonly-randconfig-1004-20261201    clang-22
i386        buildonly-randconfig-1004-20261202    gcc-14
i386        buildonly-randconfig-1005-20261201    clang-22
i386        buildonly-randconfig-1005-20261202    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261201    clang-22
i386                  randconfig-1000-20261202    gcc-14
i386                  randconfig-1001-20261201    clang-22
i386                  randconfig-1001-20261202    gcc-14
i386                  randconfig-1002-20261201    clang-22
i386                  randconfig-1002-20261202    gcc-14
i386                  randconfig-1003-20261201    clang-22
i386                  randconfig-1003-20261202    gcc-14
i386                  randconfig-1004-20261201    clang-22
i386                  randconfig-1004-20261202    gcc-14
i386                  randconfig-1005-20261201    clang-22
i386                  randconfig-1005-20261202    gcc-14
i386                  randconfig-1006-20261201    clang-22
i386                  randconfig-1006-20261202    gcc-14
i386                  randconfig-2000-20261130    gcc-14
i386                  randconfig-2000-20261201    gcc-14
i386                  randconfig-2001-20261130    gcc-14
i386                  randconfig-2001-20261201    gcc-14
i386                  randconfig-2002-20261130    gcc-14
i386                  randconfig-2002-20261201    gcc-14
i386                  randconfig-2003-20261130    gcc-14
i386                  randconfig-2003-20261201    gcc-14
i386                  randconfig-2004-20261130    gcc-14
i386                  randconfig-2004-20261201    gcc-14
i386                  randconfig-2005-20261130    gcc-14
i386                  randconfig-2005-20261201    gcc-14
i386                  randconfig-2100-20261130    clang-22   cocci
i386                  randconfig-2100-20261201    gcc-14     cocci
i386                  randconfig-2101-20261130    clang-22   cocci
i386                  randconfig-2101-20261201    gcc-14     cocci
i386                  randconfig-2102-20261130    clang-22   cocci
i386                  randconfig-2102-20261201    gcc-14     cocci
i386                  randconfig-2103-20261130    clang-22   cocci
i386                  randconfig-2103-20261201    gcc-14     cocci
i386                  randconfig-2104-20261130    clang-22   cocci
i386                  randconfig-2104-20261201    gcc-14     cocci
i386                  randconfig-2105-20261130    clang-22   cocci
i386                  randconfig-2105-20261201    gcc-14     cocci
i386                  randconfig-2200-20261130    gcc-14     smatch
i386                  randconfig-2300-20261130    clang-22   sparse
i386                  randconfig-2300-20261201    clang-22   sparse
i386                  randconfig-2301-20261130    clang-22   sparse
i386                  randconfig-2301-20261201    clang-22   sparse
i386                  randconfig-2302-20261130    clang-22   sparse
i386                  randconfig-2302-20261201    clang-22   sparse
i386                 randconfig-r2101-20261130    gcc-14     cocci
i386                 randconfig-r2102-20261201    gcc-16.2.0 cocci
i386                 randconfig-r2109-20261201    clang-24   cocci
i386                 randconfig-r2111-20261130    gcc-16.2.0 cocci
i386                 randconfig-r2300-20261130    clang-22   sparse
i386                 randconfig-r2300-20261130    gcc-14     sparse
i386                 randconfig-r2300-20261201    gcc-16.2.0 sparse
i386                 randconfig-r2301-20261130    gcc-16.2.0 sparse
i386                 randconfig-r2303-20261201    gcc-8.5.0  sparse
i386                 randconfig-r2307-20261201    clang-24   sparse
i386                 randconfig-r2308-20261130    clang-22   sparse
i386                 randconfig-r2309-20261201    gcc-11.5.0 sparse
i386                 randconfig-r2311-20261201    gcc-14.4.0 sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261201    gcc-9.5.0
loongarch             randconfig-1000-20261202    gcc-8.5.0
loongarch             randconfig-1001-20261201    gcc-9.5.0
loongarch             randconfig-1001-20261202    gcc-8.5.0
loongarch             randconfig-2000-20261130    gcc-10.5.0
loongarch             randconfig-2000-20261201    gcc-16.2.0
loongarch             randconfig-2001-20261130    gcc-10.5.0
loongarch             randconfig-2001-20261201    gcc-16.2.0
loongarch             randconfig-2200-20261130    gcc-16.2.0 smatch
loongarch             randconfig-2200-20261201    clang-19   smatch
loongarch            randconfig-r2102-20261130    gcc-8.5.0  cocci
loongarch            randconfig-r2104-20261130    clang-24   cocci
loongarch            randconfig-r2104-20261201    gcc-16.2.0 cocci
loongarch            randconfig-r2105-20261201    gcc-16.2.0 cocci
loongarch            randconfig-r2106-20261130    gcc-16.2.0 cocci
loongarch            randconfig-r2110-20261201    gcc-14     cocci
loongarch            randconfig-r2300-20261201    gcc-16.2.0 sparse
loongarch            randconfig-r2302-20261201    gcc-16.2.0 sparse
loongarch            randconfig-r2307-20261201    gcc-8.5.0  sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                              allyesconfig    gcc-16.2.0
m68k                           atari_defconfig    gcc-16.2.0
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261130    gcc-8.5.0
m68k                  randconfig-2000-20261201    gcc-8.5.0
m68k                  randconfig-2001-20261130    gcc-8.5.0
m68k                  randconfig-2001-20261201    gcc-8.5.0
m68k                  randconfig-2200-20261130    gcc-11.5.0 smatch
m68k                  randconfig-2200-20261201    gcc-9.5.0  smatch
m68k                 randconfig-r2100-20261130    gcc-13.5.0 cocci
m68k                 randconfig-r2100-20261130    gcc-14     cocci
m68k                 randconfig-r2102-20261130    gcc-16.2.0 cocci
m68k                 randconfig-r2102-20261201    gcc-16.2.0 cocci
m68k                 randconfig-r2102-20261201    gcc-8.5.0  cocci
m68k                 randconfig-r2103-20261201    gcc-16.2.0 cocci
m68k                 randconfig-r2105-20261130    clang-24   cocci
m68k                 randconfig-r2105-20261130    gcc-16.2.0 cocci
m68k                 randconfig-r2111-20261130    clang-22   cocci
m68k                 randconfig-r2301-20261201    gcc-16.2.0 sparse
m68k                 randconfig-r2304-20261130    gcc-16.2.0 sparse
m68k                 randconfig-r2307-20261130    gcc-16.2.0 sparse
m68k                 randconfig-r2307-20261201    gcc-14.4.0 sparse
m68k                 randconfig-r2311-20261130    gcc-16.2.0 sparse
m68k                           sun3x_defconfig    gcc-16.2.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze                       mmu_defconfig    gcc-16.2.0
microblaze            randconfig-2000-20261130    gcc-8.5.0
microblaze            randconfig-2000-20261201    gcc-8.5.0
microblaze            randconfig-2001-20261130    gcc-8.5.0
microblaze            randconfig-2001-20261201    gcc-8.5.0
microblaze            randconfig-2200-20261130    gcc-14.4.0 smatch
microblaze            randconfig-2200-20261201    gcc-12.5.0 smatch
microblaze           randconfig-r2101-20261201    gcc-16.2.0 cocci
microblaze           randconfig-r2103-20261130    clang-24   cocci
microblaze           randconfig-r2106-20261130    gcc-8.5.0  cocci
microblaze           randconfig-r2107-20261130    gcc-8.5.0  cocci
microblaze           randconfig-r2111-20261130    gcc-14     cocci
microblaze           randconfig-r2301-20261130    gcc-14     sparse
microblaze           randconfig-r2303-20261130    clang-24   sparse
microblaze           randconfig-r2311-20261201    gcc-11.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                        bmips_be_defconfig    gcc-16.2.0
mips                      cu1000-neo_defconfig    gcc-16.2.0
mips                      cu1830-neo_defconfig    clang-24
mips                      eyeq6lplus_defconfig    clang-24
mips                            jazz_defconfig    gcc-16.2.0
mips                      loongson2k_defconfig    gcc-16.2.0
mips                           malta_defconfig    clang-24
mips                  randconfig-2000-20261130    gcc-16.2.0
mips                  randconfig-2000-20261201    gcc-16.2.0
mips                  randconfig-2001-20261130    gcc-16.2.0
mips                  randconfig-2001-20261201    gcc-16.2.0
mips                  randconfig-2002-20261130    gcc-16.2.0
mips                  randconfig-2002-20261201    gcc-16.2.0
mips                  randconfig-2200-20261130    clang-20   smatch
mips                  randconfig-2200-20261201    clang-24   smatch
mips                 randconfig-r2101-20261201    gcc-16.2.0 cocci
mips                 randconfig-r2103-20261201    gcc-8.5.0  cocci
mips                 randconfig-r2105-20261130    gcc-13.5.0 cocci
mips                 randconfig-r2107-20261130    gcc-15.3.0 cocci
mips                 randconfig-r2110-20261130    gcc-15.3.0 cocci
mips                 randconfig-r2110-20261130    gcc-8.5.0  cocci
mips                 randconfig-r2111-20261130    clang-24   cocci
mips                 randconfig-r2302-20261130    gcc-16.2.0 sparse
mips                 randconfig-r2303-20261130    gcc-14     sparse
mips                 randconfig-r2306-20261130    gcc-16.2.0 sparse
mips                 randconfig-r2309-20261130    gcc-13.5.0 sparse
mips                            rs90_defconfig    gcc-16.2.0
mips                         vocore2_defconfig    clang-20
nios2                          10m50_defconfig    clang-20
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261201    gcc-9.5.0
nios2                 randconfig-1000-20261202    gcc-8.5.0
nios2                 randconfig-1001-20261201    gcc-9.5.0
nios2                 randconfig-1001-20261202    gcc-8.5.0
nios2                 randconfig-2000-20261130    gcc-10.5.0
nios2                 randconfig-2000-20261201    gcc-16.2.0
nios2                 randconfig-2001-20261130    gcc-10.5.0
nios2                 randconfig-2001-20261201    gcc-16.2.0
nios2                 randconfig-2200-20261130    gcc-11.5.0 smatch
nios2                 randconfig-2200-20261201    gcc-8.5.0  smatch
nios2                randconfig-r2101-20261130    clang-24   cocci
nios2                randconfig-r2101-20261201    gcc-16.2.0 cocci
nios2                randconfig-r2103-20261130    gcc-8.5.0  cocci
nios2                randconfig-r2107-20261201    gcc-13.5.0 cocci
nios2                randconfig-r2109-20261130    gcc-16.2.0 cocci
nios2                randconfig-r2111-20261130    gcc-8.5.0  cocci
nios2                randconfig-r2300-20261130    clang-24   sparse
nios2                randconfig-r2304-20261130    gcc-13.5.0 sparse
nios2                randconfig-r2307-20261201    gcc-14     sparse
nios2                randconfig-r2308-20261130    gcc-11.5.0 sparse
nios2                randconfig-r2311-20261201    gcc-10.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261130    gcc-16.2.0
openrisc              randconfig-2000-20261201    gcc-16.2.0
openrisc              randconfig-2001-20261130    gcc-16.2.0
openrisc              randconfig-2001-20261201    gcc-16.2.0
openrisc              randconfig-2002-20261130    gcc-16.2.0
openrisc              randconfig-2002-20261201    gcc-16.2.0
openrisc              randconfig-2200-20261130    gcc-16.2.0 smatch
openrisc              randconfig-2200-20261201    gcc-16.2.0 smatch
openrisc             randconfig-r2101-20261130    clang-24   cocci
openrisc             randconfig-r2102-20261201    gcc-9.5.0  cocci
openrisc             randconfig-r2104-20261130    gcc-14     cocci
openrisc             randconfig-r2105-20261130    gcc-13.5.0 cocci
openrisc             randconfig-r2110-20261201    clang-24   cocci
openrisc             randconfig-r2300-20261130    gcc-16.2.0 sparse
openrisc             randconfig-r2306-20261201    gcc-11.5.0 sparse
openrisc             randconfig-r2308-20261201    gcc-8.5.0  sparse
openrisc             randconfig-r2309-20261201    clang-24   sparse
openrisc             randconfig-r2310-20261201    gcc-14.4.0 sparse
openrisc             randconfig-r2311-20261130    gcc-16.2.0 sparse
openrisc             randconfig-r2311-20261201    clang-24   sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261202    gcc-11.5.0
parisc                randconfig-1001-20261202    gcc-11.5.0
parisc                randconfig-2000-20261130    gcc-10.5.0
parisc                randconfig-2000-20261201    gcc-16.2.0
parisc                randconfig-2001-20261130    gcc-10.5.0
parisc                randconfig-2001-20261201    gcc-16.2.0
parisc                randconfig-2200-20261130    gcc-12.5.0 smatch
parisc                randconfig-2200-20261201    gcc-10.5.0 smatch
parisc               randconfig-r2100-20261201    gcc-16.2.0 cocci
parisc               randconfig-r2100-20261201    gcc-8.5.0  cocci
parisc               randconfig-r2102-20261201    gcc-16.2.0 cocci
parisc               randconfig-r2104-20261201    gcc-9.5.0  cocci
parisc               randconfig-r2105-20261201    gcc-16.2.0 cocci
parisc               randconfig-r2105-20261201    gcc-8.5.0  cocci
parisc               randconfig-r2106-20261130    clang-24   cocci
parisc               randconfig-r2109-20261130    gcc-15.3.0 cocci
parisc               randconfig-r2110-20261130    clang-24   cocci
parisc               randconfig-r2302-20261130    gcc-13.5.0 sparse
parisc               randconfig-r2305-20261130    gcc-16.2.0 sparse
parisc               randconfig-r2306-20261201    clang-24   sparse
parisc               randconfig-r2306-20261201    gcc-10.5.0 sparse
parisc               randconfig-r2310-20261130    clang-22   sparse
parisc               randconfig-r2311-20261201    gcc-15.3.0 sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                      ksi8560_defconfig    clang-20
powerpc                  mpc837x_rdb_defconfig    clang-24
powerpc                       ppc44x_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261202    gcc-11.5.0
powerpc               randconfig-1001-20261202    gcc-11.5.0
powerpc               randconfig-2000-20261130    clang-24
powerpc               randconfig-2000-20261130    gcc-11.5.0
powerpc               randconfig-2000-20261201    clang-24
powerpc               randconfig-2001-20261130    gcc-11.5.0
powerpc               randconfig-2001-20261201    clang-24
powerpc               randconfig-2002-20261130    gcc-11.5.0
powerpc               randconfig-2002-20261201    clang-24
powerpc               randconfig-2200-20261130    clang-24   smatch
powerpc               randconfig-2200-20261201    gcc-13.5.0 smatch
powerpc              randconfig-r2100-20261130    gcc-14     cocci
powerpc              randconfig-r2107-20261201    clang-24   cocci
powerpc              randconfig-r2108-20261130    clang-17   cocci
powerpc              randconfig-r2108-20261130    gcc-16.2.0 cocci
powerpc              randconfig-r2305-20261130    clang-24   sparse
powerpc              randconfig-r2308-20261201    gcc-14.4.0 sparse
powerpc              randconfig-r2309-20261130    gcc-11.5.0 sparse
powerpc              randconfig-r2311-20261130    clang-24   sparse
powerpc              randconfig-r2311-20261130    gcc-13.5.0 sparse
powerpc64                         alldefconfig    clang-24
powerpc64             randconfig-1000-20261202    gcc-11.5.0
powerpc64             randconfig-1001-20261202    gcc-11.5.0
powerpc64             randconfig-2000-20261130    gcc-11.5.0
powerpc64             randconfig-2000-20261201    clang-24
powerpc64             randconfig-2001-20261130    gcc-11.5.0
powerpc64             randconfig-2001-20261201    clang-24
powerpc64             randconfig-2002-20261130    gcc-11.5.0
powerpc64             randconfig-2002-20261201    clang-24
powerpc64             randconfig-2200-20261130    gcc-10.5.0 smatch
powerpc64             randconfig-2200-20261201    gcc-15.3.0 smatch
powerpc64            randconfig-r2101-20261201    gcc-8.5.0  cocci
powerpc64            randconfig-r2102-20261130    clang-24   cocci
powerpc64            randconfig-r2102-20261130    gcc-13.5.0 cocci
powerpc64            randconfig-r2104-20261130    gcc-13.5.0 cocci
powerpc64            randconfig-r2105-20261130    clang-24   cocci
powerpc64            randconfig-r2106-20261201    clang-24   cocci
powerpc64            randconfig-r2107-20261130    clang-17   cocci
powerpc64            randconfig-r2108-20261130    gcc-8.5.0  cocci
powerpc64            randconfig-r2301-20261201    clang-20   sparse
powerpc64            randconfig-r2302-20261130    clang-24   sparse
powerpc64            randconfig-r2305-20261130    gcc-14     sparse
powerpc64            randconfig-r2306-20261130    clang-24   sparse
powerpc64            randconfig-r2307-20261130    gcc-11.5.0 sparse
powerpc64            randconfig-r2308-20261130    clang-24   sparse
powerpc64            randconfig-r2309-20261130    clang-24   sparse
powerpc64            randconfig-r2310-20261201    gcc-14     sparse
riscv                             alldefconfig    clang-20
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261202    gcc-12.5.0
riscv                 randconfig-1001-20261202    gcc-12.5.0
riscv                 randconfig-2000-20261130    gcc-15.3.0
riscv                 randconfig-2000-20261201    gcc-8.5.0
riscv                 randconfig-2001-20261130    gcc-15.3.0
riscv                 randconfig-2001-20261201    gcc-8.5.0
riscv                 randconfig-2002-20261130    gcc-15.3.0
riscv                 randconfig-2002-20261201    gcc-8.5.0
riscv                 randconfig-2003-20261130    gcc-15.3.0
riscv                 randconfig-2003-20261201    gcc-8.5.0
riscv                 randconfig-2004-20261130    gcc-15.3.0
riscv                 randconfig-2004-20261201    gcc-8.5.0
riscv                 randconfig-2005-20261130    gcc-15.3.0
riscv                 randconfig-2005-20261201    gcc-8.5.0
riscv                 randconfig-2200-20261130    gcc-8.5.0  smatch
riscv                 randconfig-2200-20261201    gcc-8.5.0  smatch
riscv                randconfig-r2101-20261130    gcc-13.5.0 cocci
riscv                randconfig-r2101-20261130    gcc-8.5.0  cocci
riscv                randconfig-r2102-20261201    gcc-14     cocci
riscv                randconfig-r2103-20261130    gcc-13.5.0 cocci
riscv                randconfig-r2103-20261201    gcc-9.5.0  cocci
riscv                randconfig-r2104-20261201    gcc-16.2.0 cocci
riscv                randconfig-r2105-20261130    gcc-14     cocci
riscv                randconfig-r2108-20261130    clang-24   cocci
riscv                randconfig-r2108-20261201    gcc-13.5.0 cocci
riscv                randconfig-r2301-20261201    gcc-8.5.0  sparse
riscv                randconfig-r2303-20261130    gcc-13.5.0 sparse
riscv                randconfig-r2304-20261130    gcc-16.2.0 sparse
riscv                randconfig-r2304-20261201    clang-20   sparse
riscv                randconfig-r2305-20261201    clang-20   sparse
riscv                randconfig-r2305-20261201    gcc-16.2.0 sparse
riscv                randconfig-r2305-20261201    gcc-8.5.0  sparse
riscv                randconfig-r2308-20261201    gcc-11.5.0 sparse
riscv                randconfig-r2308-20261201    gcc-15.3.0 sparse
riscv                randconfig-r2309-20261130    clang-22   sparse
riscv                randconfig-r2309-20261130    gcc-16.2.0 sparse
riscv                randconfig-r2309-20261201    gcc-8.5.0  sparse
riscv                randconfig-r2310-20261201    clang-24   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261202    gcc-12.5.0
s390                  randconfig-1001-20261202    gcc-12.5.0
s390                  randconfig-2000-20261130    gcc-8.5.0
s390                  randconfig-2000-20261201    clang-24
s390                  randconfig-2001-20261130    gcc-8.5.0
s390                  randconfig-2001-20261201    clang-24
s390                  randconfig-2002-20261130    gcc-8.5.0
s390                  randconfig-2002-20261201    clang-24
s390                  randconfig-2003-20261130    gcc-8.5.0
s390                  randconfig-2003-20261201    clang-24
s390                  randconfig-2004-20261130    gcc-8.5.0
s390                  randconfig-2004-20261201    clang-24
s390                  randconfig-2005-20261130    gcc-8.5.0
s390                  randconfig-2005-20261201    clang-24
s390                  randconfig-2200-20261130    gcc-11.5.0 smatch
s390                  randconfig-2200-20261201    clang-19   smatch
s390                 randconfig-r2106-20261130    gcc-14     cocci
s390                 randconfig-r2108-20261130    gcc-15.3.0 cocci
s390                 randconfig-r2108-20261201    gcc-9.5.0  cocci
s390                 randconfig-r2109-20261130    gcc-8.5.0  cocci
s390                 randconfig-r2109-20261201    gcc-8.5.0  cocci
s390                 randconfig-r2110-20261130    gcc-16.2.0 cocci
s390                 randconfig-r2111-20261201    gcc-8.5.0  cocci
s390                 randconfig-r2302-20261201    gcc-8.5.0  sparse
s390                 randconfig-r2303-20261201    gcc-16.2.0 sparse
s390                 randconfig-r2306-20261130    gcc-16.2.0 sparse
s390                 randconfig-r2308-20261130    gcc-16.2.0 sparse
s390                 randconfig-r2308-20261201    clang-24   sparse
s390                 randconfig-r2311-20261201    gcc-14     sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                         edosk7760_defconfig    gcc-16.2.0
sh                             hp6xx_defconfig    clang-24
sh                  kfr2r09-romimage_defconfig    gcc-16.2.0
sh                    randconfig-1000-20261202    gcc-12.5.0
sh                    randconfig-1001-20261202    gcc-12.5.0
sh                    randconfig-2000-20261130    gcc-16.2.0
sh                    randconfig-2000-20261201    gcc-14.4.0
sh                    randconfig-2001-20261130    gcc-16.2.0
sh                    randconfig-2001-20261201    gcc-14.4.0
sh                    randconfig-2002-20261130    gcc-16.2.0
sh                    randconfig-2002-20261201    gcc-14.4.0
sh                    randconfig-2003-20261130    gcc-16.2.0
sh                    randconfig-2003-20261201    gcc-14.4.0
sh                    randconfig-2004-20261130    gcc-16.2.0
sh                    randconfig-2004-20261201    gcc-14.4.0
sh                    randconfig-2005-20261130    gcc-16.2.0
sh                    randconfig-2005-20261201    gcc-14.4.0
sh                    randconfig-2200-20261130    gcc-16.2.0 smatch
sh                    randconfig-2200-20261201    gcc-16.2.0 smatch
sh                   randconfig-r2100-20261130    gcc-8.5.0  cocci
sh                   randconfig-r2100-20261201    gcc-14     cocci
sh                   randconfig-r2100-20261201    gcc-9.5.0  cocci
sh                   randconfig-r2103-20261130    gcc-14     cocci
sh                   randconfig-r2103-20261130    gcc-16.2.0 cocci
sh                   randconfig-r2104-20261130    gcc-8.5.0  cocci
sh                   randconfig-r2105-20261201    gcc-16.2.0 cocci
sh                   randconfig-r2106-20261130    clang-17   cocci
sh                   randconfig-r2106-20261130    gcc-15.3.0 cocci
sh                   randconfig-r2106-20261201    gcc-9.5.0  cocci
sh                   randconfig-r2107-20261130    gcc-16.2.0 cocci
sh                   randconfig-r2107-20261201    gcc-8.5.0  cocci
sh                   randconfig-r2110-20261201    gcc-13.5.0 cocci
sh                   randconfig-r2303-20261130    gcc-16.2.0 sparse
sh                   randconfig-r2309-20261130    gcc-16.2.0 sparse
sh                   randconfig-r2310-20261201    gcc-15.3.0 sparse
sh                           sdk7780_defconfig    clang-20
sh                           sdk7786_defconfig    gcc-16.2.0
sh                    sh7724_generic_defconfig    gcc-16.2.0
sh                    sh7770_generic_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261201    gcc-14
sparc                 randconfig-1000-20261202    gcc-13
sparc                 randconfig-1001-20261201    gcc-14
sparc                 randconfig-1001-20261202    gcc-13
sparc                 randconfig-2000-20261130    clang-22
sparc                 randconfig-2000-20261201    gcc-13
sparc                 randconfig-2001-20261130    clang-22
sparc                 randconfig-2001-20261201    gcc-13
sparc                 randconfig-2200-20261130    gcc-14.4.0 smatch
sparc                 randconfig-2200-20261201    gcc-8.5.0  smatch
sparc                randconfig-r2107-20261201    gcc-14     cocci
sparc                randconfig-r2111-20261130    gcc-15.3.0 cocci
sparc                randconfig-r2300-20261201    gcc-8.5.0  sparse
sparc                randconfig-r2302-20261130    gcc-14     sparse
sparc                randconfig-r2305-20261130    gcc-16.2.0 sparse
sparc                randconfig-r2305-20261201    gcc-16.2.0 sparse
sparc                randconfig-r2306-20261201    gcc-14.4.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261201    gcc-14
sparc64               randconfig-1000-20261202    gcc-13
sparc64               randconfig-1001-20261201    gcc-14
sparc64               randconfig-1001-20261202    gcc-13
sparc64               randconfig-2000-20261130    clang-22
sparc64               randconfig-2000-20261201    gcc-13
sparc64               randconfig-2001-20261130    clang-22
sparc64               randconfig-2001-20261201    gcc-13
sparc64               randconfig-2200-20261130    clang-24   smatch
sparc64               randconfig-2200-20261201    gcc-9.5.0  smatch
sparc64              randconfig-r2100-20261130    clang-24   cocci
sparc64              randconfig-r2103-20261201    gcc-16.2.0 cocci
sparc64              randconfig-r2104-20261130    gcc-14     cocci
sparc64              randconfig-r2110-20261130    clang-17   cocci
sparc64              randconfig-r2110-20261201    gcc-9.5.0  cocci
sparc64              randconfig-r2301-20261130    clang-24   sparse
sparc64              randconfig-r2303-20261130    gcc-16.2.0 sparse
sparc64              randconfig-r2304-20261201    gcc-16.2.0 sparse
sparc64              randconfig-r2307-20261201    clang-24   sparse
sparc64              randconfig-r2308-20261201    gcc-10.5.0 sparse
sparc64              randconfig-r2309-20261201    gcc-14.4.0 sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261201    gcc-14
um                    randconfig-1000-20261202    gcc-13
um                    randconfig-1001-20261201    gcc-14
um                    randconfig-1001-20261202    gcc-13
um                    randconfig-2000-20261130    clang-22
um                    randconfig-2000-20261201    gcc-13
um                    randconfig-2001-20261130    clang-22
um                    randconfig-2001-20261201    gcc-13
um                    randconfig-2200-20261130    clang-17   smatch
um                    randconfig-2200-20261201    gcc-14     smatch
um                   randconfig-r2100-20261130    clang-24   cocci
um                   randconfig-r2100-20261201    gcc-16.2.0 cocci
um                   randconfig-r2102-20261130    clang-24   cocci
um                   randconfig-r2104-20261201    gcc-14     cocci
um                   randconfig-r2107-20261130    gcc-14     cocci
um                   randconfig-r2108-20261130    gcc-14     cocci
um                   randconfig-r2109-20261201    gcc-13.5.0 cocci
um                   randconfig-r2109-20261201    gcc-14     cocci
um                   randconfig-r2111-20261130    clang-17   cocci
um                   randconfig-r2111-20261201    gcc-13.5.0 cocci
um                   randconfig-r2111-20261201    gcc-14     cocci
um                   randconfig-r2111-20261201    gcc-9.5.0  cocci
um                   randconfig-r2301-20261130    gcc-13.5.0 sparse
um                   randconfig-r2303-20261201    clang-20   sparse
um                   randconfig-r2304-20261130    gcc-14     sparse
um                   randconfig-r2306-20261201    gcc-8.5.0  sparse
um                   randconfig-r2309-20261201    gcc-15.3.0 sparse
um                   randconfig-r2310-20261130    gcc-16.2.0 sparse
um                   randconfig-r2311-20261201    gcc-8.5.0  sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261201    clang-22
x86_64      buildonly-randconfig-1000-20261202    gcc-14
x86_64      buildonly-randconfig-1001-20261201    clang-22
x86_64      buildonly-randconfig-1001-20261202    gcc-14
x86_64      buildonly-randconfig-1002-20261201    clang-22
x86_64      buildonly-randconfig-1002-20261202    gcc-14
x86_64      buildonly-randconfig-1003-20261201    clang-22
x86_64      buildonly-randconfig-1003-20261202    gcc-14
x86_64      buildonly-randconfig-1004-20261201    clang-22
x86_64      buildonly-randconfig-1004-20261202    gcc-14
x86_64      buildonly-randconfig-1005-20261201    clang-22
x86_64      buildonly-randconfig-1005-20261202    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261201    clang-22
x86_64                randconfig-1000-20261202    clang-22
x86_64                randconfig-1001-20261201    clang-22
x86_64                randconfig-1001-20261202    clang-22
x86_64                randconfig-1002-20261201    clang-22
x86_64                randconfig-1002-20261202    clang-22
x86_64                randconfig-1003-20261201    clang-22
x86_64                randconfig-1003-20261202    clang-22
x86_64                randconfig-1004-20261201    clang-22
x86_64                randconfig-1004-20261202    clang-22
x86_64                randconfig-1005-20261201    clang-22
x86_64                randconfig-1005-20261202    clang-22
x86_64                randconfig-2000-20261130    gcc-14
x86_64                randconfig-2000-20261201    gcc-14
x86_64                randconfig-2001-20261130    gcc-14
x86_64                randconfig-2001-20261201    gcc-14
x86_64                randconfig-2002-20261130    gcc-14
x86_64                randconfig-2002-20261201    gcc-14
x86_64                randconfig-2003-20261130    gcc-14
x86_64                randconfig-2003-20261201    gcc-14
x86_64                randconfig-2004-20261130    gcc-14
x86_64                randconfig-2004-20261201    gcc-14
x86_64                randconfig-2005-20261130    gcc-14
x86_64                randconfig-2005-20261201    gcc-14
x86_64                randconfig-2100-20261130    clang-22   cocci
x86_64                randconfig-2100-20261201    clang-22   cocci
x86_64                randconfig-2101-20261130    clang-22   cocci
x86_64                randconfig-2101-20261201    clang-22   cocci
x86_64                randconfig-2102-20261130    clang-22   cocci
x86_64                randconfig-2102-20261201    clang-22   cocci
x86_64                randconfig-2103-20261130    clang-22   cocci
x86_64                randconfig-2103-20261201    clang-22   cocci
x86_64                randconfig-2104-20261130    clang-22   cocci
x86_64                randconfig-2104-20261201    clang-22   cocci
x86_64                randconfig-2105-20261130    clang-22   cocci
x86_64                randconfig-2105-20261201    clang-22   cocci
x86_64                randconfig-2200-20261130    gcc-14     smatch
x86_64                randconfig-2200-20261201    gcc-14     smatch
x86_64                randconfig-2300-20261130    clang-22   sparse
x86_64                randconfig-2300-20261201    clang-22   sparse
x86_64                randconfig-2301-20261130    clang-22   sparse
x86_64                randconfig-2301-20261201    clang-22   sparse
x86_64                randconfig-2302-20261130    clang-22   sparse
x86_64                randconfig-2302-20261201    clang-22   sparse
x86_64               randconfig-r2100-20261201    gcc-16.2.0 cocci
x86_64               randconfig-r2102-20261130    gcc-14     cocci
x86_64               randconfig-r2103-20261130    clang-24   cocci
x86_64               randconfig-r2104-20261130    gcc-13.5.0 cocci
x86_64               randconfig-r2105-20261130    gcc-8.5.0  cocci
x86_64               randconfig-r2105-20261201    gcc-14     cocci
x86_64               randconfig-r2107-20261130    clang-22   cocci
x86_64               randconfig-r2107-20261130    clang-24   cocci
x86_64               randconfig-r2108-20261130    clang-22   cocci
x86_64               randconfig-r2109-20261130    clang-17   cocci
x86_64               randconfig-r2302-20261201    clang-20   sparse
x86_64               randconfig-r2302-20261201    gcc-16.2.0 sparse
x86_64               randconfig-r2303-20261130    clang-22   sparse
x86_64               randconfig-r2306-20261130    clang-22   sparse
x86_64               randconfig-r2307-20261130    clang-22   sparse
x86_64               randconfig-r2308-20261201    clang-24   sparse
x86_64               randconfig-r2308-20261201    gcc-14     sparse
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
xtensa                   audio_kc705_defconfig    clang-24
xtensa                randconfig-1000-20261201    gcc-14
xtensa                randconfig-1000-20261202    gcc-13
xtensa                randconfig-1001-20261201    gcc-14
xtensa                randconfig-1001-20261202    gcc-13
xtensa                randconfig-2000-20261130    gcc-8.5.0
xtensa                randconfig-2000-20261201    clang-22
xtensa                randconfig-2001-20261130    gcc-8.5.0
xtensa                randconfig-2001-20261201    clang-22
xtensa                randconfig-2200-20261130    gcc-8.5.0  smatch
xtensa                randconfig-2200-20261201    gcc-10.5.0 smatch
xtensa               randconfig-r2101-20261130    gcc-16.2.0 cocci
xtensa               randconfig-r2102-20261130    gcc-14     cocci
xtensa               randconfig-r2104-20261201    gcc-16.2.0 cocci
xtensa               randconfig-r2105-20261201    gcc-9.5.0  cocci
xtensa               randconfig-r2109-20261130    clang-24   cocci
xtensa               randconfig-r2301-20261201    gcc-16.2.0 sparse
xtensa               randconfig-r2306-20261201    gcc-15.3.0 sparse
xtensa               randconfig-r2307-20261130    clang-24   sparse
xtensa               randconfig-r2307-20261201    gcc-11.5.0 sparse
xtensa               randconfig-r2308-20261130    gcc-13.5.0 sparse
xtensa               randconfig-r2309-20261201    gcc-10.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
