Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944839;
	b=Cx1cncVobq2bfsnImpQLz952+y47uUbk4jcYitZMwKeG8ZRLvy/aoB3deVP4b+qowl2J
	 HEoh32YFJySSOKrdmR7P5yeMOQJ6xymZWAvWwsiq0UaRVVfU40bS3OWwSOSoA7b4Aic5l
	 LiPznd2u2ZYVKJr0BJjGfaxXGI1GYKkHLLzpeOXaro0HbU/PLJyurIsM1/e44jR9Xf/yx
	 odYBuFgv1PZX+9YmPurkfVj/BzA7yUT/Emg4AJUi57VZvDo4RveOflo5P6KaFgTLj8Ep+
	 Eff8Hfe/de0jxwuP8wgj4P1qYHQj94ldDA4KMtuSu2fQc1LWFsivJZtlR68/gbwuZAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944839;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qWXEaIRgi+Lk4/MKhkc4j35I2UI35fNcDuh8/Tdc7iY=;
	b=5JASRUSgFVEafXxogcHEwAm8dFFCQvT21fMUYkBW1X67448mHuAFC3PhSdE9emH4+uzC
	 p92txzcA9XWw5Z4KplrA6euOa4uF/dqdK/x7TCfuTxFooq9q5516r4xmF4uGTBuCfDJEE
	 X3mFaxvpBZ/9bArfwwHcmBwfnTGiilXgIDHA1c9Ao85DmmFYtkehlTQ3GpspRWZ1warx1
	 w5YXZ5W5uLTvPYREzgfLMg+7PuWBL+JZ+vvzW/8SFhcBbHHkcPMg5dEV6dgGI/ssrIX2E
	 nxm8opWcTiqBHvHIW57lr6z6OyfJw3rv5ByP2wdkctaHN/Gq2M6J6jMPfSIXSNAmBqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="G/wSsWIF";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3170E606A31A;
	Tue, 22 Dec 2026 13:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3170E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G/wSsWIF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797944839; x=1829480839;
  h=date:from:to:cc:subject:message-id;
  bh=qWXEaIRgi+Lk4/MKhkc4j35I2UI35fNcDuh8/Tdc7iY=;
  b=G/wSsWIFrmLRKo6EUPQ8ULdG3p62ehuTXRWPziDqvCBFVQhklkFBcyKD
   Bliwt/iwKX43vY+f9oeS4ZuQYtHnCPcSs3wR+2TUH2uZhQZR4wjvskcQb
   WmzU13YcB/p8Fncx9wjKUT3bxsHxNwTnGfdewyua93FQBL1/syMtdsOEt
   cRHO6f5uj3ZQBrb40XcaTwwvAJSY284FwwMgx66U//89bi6YlA82ldeD0
   R7GlCrB4RGOtwCFTyvte4GO5xjtdVXhcAM+PYGWCHZBUWHJawBA8XjtBs
   v+OBJeurjPP9bc9LLdTsJwgIzpNl06vVxfIwak6N6G6IHaGEmpNtdjNcG
   Q==;
X-CSE-ConnectionGUID: 3M9puaS8SNOmwAYQLO+Omw==
X-CSE-MsgGUID: hzgpaj2HRJ6MYi5TTaJRkw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7011744"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7011744"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 05:07:18 -0800
X-CSE-ConnectionGUID: Azr6G+99QMyz7jBpgaaqRQ==
X-CSE-MsgGUID: bWYBsZmsSkep+nrY7F/a5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19763304"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa010.fm.intel.com with ESMTP; 22 Dec 2026 05:07:16 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfzaD-000000004C1-07l6;
	Tue, 22 Dec 2026 13:07:13 +0000
Date: Tue, 22 Dec 2026 21:06:32 +0800
From: kernel test robot <lkp@intel.com>
To: "Rafael J. Wysocki" <rjw@rjwysocki.net>
Cc: linux-acpi@vger.kernel.org, linux-pm@vger.kernel.org
Subject: [rafael-pm:bleeding-edge] BUILD SUCCESS
 84d19c0118f14e2bee6c4d11f19de15fb0096694
Message-ID: <20261222210632.3MnlSUQ5-lkp@intel.com>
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
branch HEAD: 84d19c0118f14e2bee6c4d11f19de15fb0096694  Merge branch 'platform-profile' into testing

elapsed time: 1473m

configs tested: 494
configs skipped: 8

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261221    gcc-11.5.0
alpha        randconfig-2000-20261222    gcc-16.2.0
alpha        randconfig-2001-20261221    gcc-11.5.0
alpha        randconfig-2001-20261222    gcc-16.2.0
alpha        randconfig-2200-20261221    gcc-11.5.0 smatch
alpha        randconfig-2200-20261222    gcc-12.5.0 smatch
alpha       randconfig-r2101-20261222    gcc-16.2.0 cocci
alpha       randconfig-r2103-20261222    gcc-16.2.0 cocci
arc                      alldefconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                         defconfig    clang-22
arc          randconfig-2000-20261221    gcc-8.5.0
arc          randconfig-2000-20261222    gcc-8.5.0
arc          randconfig-2001-20261221    gcc-8.5.0
arc          randconfig-2001-20261222    gcc-8.5.0
arc          randconfig-2002-20261221    gcc-8.5.0
arc          randconfig-2002-20261222    gcc-8.5.0
arc          randconfig-2003-20261221    gcc-8.5.0
arc          randconfig-2003-20261222    gcc-8.5.0
arc          randconfig-2004-20261221    gcc-8.5.0
arc          randconfig-2004-20261222    gcc-8.5.0
arc          randconfig-2005-20261221    gcc-8.5.0
arc          randconfig-2005-20261222    gcc-8.5.0
arc          randconfig-2006-20261221    gcc-8.5.0
arc          randconfig-2006-20261222    clang-24
arc          randconfig-2007-20261221    gcc-8.5.0
arc          randconfig-2007-20261222    clang-24
arc          randconfig-2200-20261221    gcc-11.5.0 smatch
arc          randconfig-2200-20261222    gcc-16.2.0 smatch
arc         randconfig-r2300-20261222    gcc-9.5.0  sparse
arc         randconfig-r2303-20261222    gcc-16.2.0 sparse
arc         randconfig-r2305-20261222    gcc-16.2.0 sparse
arm                       allnoconfig    gcc-16.2.0
arm               aspeed_g5_defconfig    gcc-16.2.0
arm                  collie_defconfig    gcc-16.2.0
arm                         defconfig    clang-22
arm                  ep93xx_defconfig    gcc-16.2.0
arm               imx_v4_v5_defconfig    gcc-16.2.0
arm                keystone_defconfig    gcc-16.2.0
arm                 lpc18xx_defconfig    gcc-16.2.0
arm                 lpc32xx_defconfig    gcc-16.2.0
arm                multi_v7_defconfig    clang-24
arm          randconfig-2000-20261221    clang-24
arm          randconfig-2000-20261222    gcc-13.5.0
arm          randconfig-2001-20261221    clang-24
arm          randconfig-2001-20261222    gcc-13.5.0
arm          randconfig-2002-20261221    clang-24
arm          randconfig-2002-20261222    gcc-13.5.0
arm          randconfig-2003-20261221    gcc-8.5.0
arm          randconfig-2003-20261222    clang-24
arm          randconfig-2004-20261221    gcc-8.5.0
arm          randconfig-2004-20261222    clang-24
arm          randconfig-2005-20261221    gcc-8.5.0
arm          randconfig-2005-20261222    clang-24
arm          randconfig-2006-20261221    gcc-8.5.0
arm          randconfig-2006-20261222    clang-24
arm          randconfig-2200-20261221    clang-24   smatch
arm          randconfig-2200-20261222    gcc-10.5.0 smatch
arm         randconfig-r2105-20261222    gcc-16.2.0 cocci
arm                   sama5_defconfig    gcc-16.2.0
arm                spear3xx_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    clang-22
arm64        randconfig-2000-20261221    clang-24
arm64        randconfig-2000-20261222    gcc-13.5.0
arm64        randconfig-2001-20261221    clang-24
arm64        randconfig-2001-20261222    gcc-13.5.0
arm64        randconfig-2002-20261221    clang-24
arm64        randconfig-2002-20261222    gcc-13.5.0
arm64        randconfig-2003-20261221    gcc-15.3.0
arm64        randconfig-2003-20261222    gcc-12.5.0
arm64        randconfig-2004-20261221    gcc-15.3.0
arm64        randconfig-2004-20261222    gcc-12.5.0
arm64        randconfig-2005-20261221    gcc-15.3.0
arm64        randconfig-2005-20261222    gcc-12.5.0
arm64        randconfig-2006-20261221    gcc-15.3.0
arm64        randconfig-2006-20261222    gcc-12.5.0
arm64        randconfig-2200-20261221    gcc-12.5.0 smatch
arm64        randconfig-2200-20261222    gcc-8.5.0  smatch
arm64       randconfig-r2110-20261222    gcc-14.4.0 cocci
arm64       randconfig-r2302-20261222    gcc-16.2.0 sparse
arm64       randconfig-r2306-20261222    gcc-14     sparse
arm64       randconfig-r2307-20261222    clang-24   sparse
arm64       randconfig-r2309-20261221    gcc-8.5.0  sparse
csky                     alldefconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky         randconfig-2000-20261222    gcc-8.5.0
csky         randconfig-2001-20261222    gcc-8.5.0
csky         randconfig-2002-20261221    gcc-15.3.0
csky         randconfig-2002-20261222    gcc-12.5.0
csky         randconfig-2003-20261221    gcc-15.3.0
csky         randconfig-2003-20261222    gcc-12.5.0
csky         randconfig-2200-20261221    gcc-11.5.0 smatch
csky         randconfig-2200-20261222    gcc-12.5.0 smatch
csky        randconfig-r2111-20261222    gcc-13.5.0 cocci
csky        randconfig-r2111-20261222    gcc-14.4.0 cocci
csky        randconfig-r2306-20261221    gcc-8.5.0  sparse
csky        randconfig-r2307-20261221    gcc-8.5.0  sparse
csky        randconfig-r2308-20261221    gcc-8.5.0  sparse
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261222    gcc-8.5.0
hexagon      randconfig-2001-20261222    gcc-8.5.0
hexagon      randconfig-2002-20261221    gcc-11.5.0
hexagon      randconfig-2002-20261222    gcc-8.5.0
hexagon      randconfig-2003-20261221    gcc-11.5.0
hexagon      randconfig-2003-20261222    gcc-8.5.0
hexagon      randconfig-2200-20261221    clang-24   smatch
hexagon      randconfig-2200-20261222    clang-17   smatch
hexagon     randconfig-r2104-20261221    clang-23   cocci
hexagon     randconfig-r2105-20261222    gcc-8.5.0  cocci
hexagon     randconfig-r2107-20261222    gcc-14.4.0 cocci
hexagon     randconfig-r2111-20261222    gcc-10.5.0 cocci
hexagon     randconfig-r2310-20261221    gcc-8.5.0  sparse
i386                      allnoconfig    gcc-16.2.0
i386                        defconfig    clang-22
i386         randconfig-2000-20261221    gcc-14
i386         randconfig-2000-20261222    gcc-14
i386         randconfig-2001-20261221    gcc-14
i386         randconfig-2001-20261222    gcc-14
i386         randconfig-2002-20261221    gcc-14
i386         randconfig-2002-20261222    gcc-14
i386         randconfig-2003-20261221    gcc-14
i386         randconfig-2003-20261222    gcc-14
i386         randconfig-2004-20261221    gcc-14
i386         randconfig-2004-20261222    gcc-14
i386         randconfig-2005-20261221    gcc-14
i386         randconfig-2005-20261222    gcc-14
i386         randconfig-2006-20261221    gcc-14
i386         randconfig-2006-20261222    clang-23
i386         randconfig-2007-20261221    gcc-14
i386         randconfig-2007-20261222    clang-23
i386         randconfig-2008-20261221    gcc-14
i386         randconfig-2008-20261222    clang-23
i386         randconfig-2009-20261221    gcc-14
i386         randconfig-2009-20261222    clang-23
i386         randconfig-2010-20261221    gcc-14
i386         randconfig-2010-20261222    clang-23
i386         randconfig-2011-20261221    gcc-14
i386         randconfig-2011-20261222    clang-23
i386         randconfig-2012-20261221    gcc-14
i386         randconfig-2012-20261222    clang-23
i386         randconfig-2100-20261221    gcc-14     cocci
i386         randconfig-2100-20261222    clang-23   cocci
i386         randconfig-2101-20261221    gcc-14     cocci
i386         randconfig-2101-20261222    clang-23   cocci
i386         randconfig-2102-20261221    gcc-14     cocci
i386         randconfig-2102-20261222    clang-23   cocci
i386         randconfig-2103-20261221    gcc-14     cocci
i386         randconfig-2103-20261222    clang-23   cocci
i386         randconfig-2104-20261221    gcc-14     cocci
i386         randconfig-2104-20261222    clang-23   cocci
i386         randconfig-2105-20261221    gcc-14     cocci
i386         randconfig-2105-20261222    clang-23   cocci
i386         randconfig-2200-20261221    clang-23   smatch
i386         randconfig-2200-20261222    clang-23   smatch
i386         randconfig-2300-20261221    clang-23   sparse
i386         randconfig-2300-20261222    clang-23   sparse
i386         randconfig-2301-20261221    clang-23   sparse
i386         randconfig-2301-20261222    clang-23   sparse
i386         randconfig-2302-20261221    clang-23   sparse
i386         randconfig-2302-20261222    clang-23   sparse
i386        randconfig-r2301-20261222    gcc-9.5.0  sparse
i386        randconfig-r2310-20261222    gcc-14     sparse
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    gcc-16.2.0
loongarch    randconfig-2000-20261221    gcc-8.5.0
loongarch    randconfig-2000-20261222    gcc-8.5.0
loongarch    randconfig-2001-20261221    gcc-8.5.0
loongarch    randconfig-2001-20261222    gcc-8.5.0
loongarch    randconfig-2002-20261221    gcc-11.5.0
loongarch    randconfig-2002-20261222    gcc-8.5.0
loongarch    randconfig-2003-20261221    gcc-11.5.0
loongarch    randconfig-2003-20261222    gcc-8.5.0
loongarch    randconfig-2200-20261221    clang-24   smatch
loongarch    randconfig-2200-20261222    gcc-16.2.0 smatch
loongarch   randconfig-r2104-20261222    gcc-8.5.0  cocci
loongarch   randconfig-r2109-20261222    gcc-14.4.0 cocci
loongarch   randconfig-r2110-20261222    gcc-13.5.0 cocci
loongarch   randconfig-r2306-20261222    clang-24   sparse
loongarch   randconfig-r2310-20261222    clang-24   sparse
m68k                     alldefconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                 apollo_defconfig    gcc-16.2.0
m68k                        defconfig    gcc-16.2.0
m68k                mvme147_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261221    gcc-11.5.0
m68k         randconfig-2000-20261222    gcc-16.2.0
m68k         randconfig-2001-20261221    gcc-11.5.0
m68k         randconfig-2001-20261222    gcc-16.2.0
m68k         randconfig-2200-20261221    gcc-10.5.0 smatch
m68k         randconfig-2200-20261222    gcc-13.5.0 smatch
m68k        randconfig-r2311-20261221    gcc-8.5.0  sparse
microblaze                allnoconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261221    gcc-11.5.0
microblaze   randconfig-2000-20261222    gcc-16.2.0
microblaze   randconfig-2001-20261221    gcc-11.5.0
microblaze   randconfig-2001-20261222    gcc-16.2.0
microblaze   randconfig-2200-20261221    gcc-15.3.0 smatch
microblaze   randconfig-2200-20261222    gcc-16.2.0 smatch
microblaze  randconfig-r2109-20261222    gcc-10.5.0 cocci
microblaze  randconfig-r2303-20261222    gcc-9.5.0  sparse
microblaze  randconfig-r2305-20261222    gcc-9.5.0  sparse
mips                      allnoconfig    gcc-16.2.0
mips                 bigsur_defconfig    gcc-16.2.0
mips          decstation_64_defconfig    gcc-16.2.0
mips                maltaup_defconfig    gcc-16.2.0
mips                qi_lb60_defconfig    gcc-16.2.0
mips         randconfig-2000-20261221    gcc-13.5.0
mips         randconfig-2000-20261222    gcc-10.5.0
mips         randconfig-2001-20261221    gcc-13.5.0
mips         randconfig-2001-20261222    gcc-10.5.0
mips         randconfig-2002-20261221    gcc-13.5.0
mips         randconfig-2002-20261222    gcc-10.5.0
mips         randconfig-2200-20261221    gcc-9.5.0  smatch
mips         randconfig-2200-20261222    clang-17   smatch
mips        randconfig-r2102-20261222    gcc-16.2.0 cocci
mips        randconfig-r2102-20261222    gcc-8.5.0  cocci
mips        randconfig-r2309-20261222    gcc-14     sparse
nios2                 10m50_defconfig    gcc-16.2.0
nios2                    allmodconfig    gcc-16.2.0
nios2                     allnoconfig    gcc-16.2.0
nios2                       defconfig    gcc-16.2.0
nios2        randconfig-2000-20261221    gcc-8.5.0
nios2        randconfig-2000-20261222    gcc-8.5.0
nios2        randconfig-2001-20261221    gcc-8.5.0
nios2        randconfig-2001-20261222    gcc-8.5.0
nios2        randconfig-2002-20261221    gcc-11.5.0
nios2        randconfig-2002-20261222    gcc-8.5.0
nios2        randconfig-2003-20261221    gcc-11.5.0
nios2        randconfig-2003-20261222    gcc-8.5.0
nios2        randconfig-2200-20261221    gcc-8.5.0  smatch
nios2        randconfig-2200-20261222    gcc-11.5.0 smatch
nios2       randconfig-r2100-20261222    gcc-16.2.0 cocci
nios2       randconfig-r2104-20261222    gcc-16.2.0 cocci
nios2       randconfig-r2311-20261222    clang-24   sparse
nios2       randconfig-r2311-20261222    gcc-14     sparse
openrisc                 allmodconfig    gcc-16.2.0
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261221    gcc-13.5.0
openrisc     randconfig-2000-20261222    gcc-10.5.0
openrisc     randconfig-2001-20261221    gcc-13.5.0
openrisc     randconfig-2001-20261222    gcc-10.5.0
openrisc     randconfig-2002-20261221    gcc-13.5.0
openrisc     randconfig-2002-20261222    gcc-10.5.0
openrisc     randconfig-2200-20261221    gcc-15.3.0 smatch
openrisc     randconfig-2200-20261222    gcc-12.5.0 smatch
openrisc    randconfig-r2105-20261221    clang-23   cocci
openrisc    randconfig-r2107-20261222    gcc-13.5.0 cocci
openrisc    randconfig-r2108-20261222    gcc-13.5.0 cocci
openrisc    randconfig-r2308-20261222    gcc-14     sparse
openrisc         simple_smp_defconfig    gcc-16.2.0
parisc                    allnoconfig    gcc-16.2.0
parisc                      defconfig    gcc-16.2.0
parisc        generic-32bit_defconfig    gcc-16.2.0
parisc       randconfig-2000-20261221    gcc-8.5.0
parisc       randconfig-2000-20261222    gcc-8.5.0
parisc       randconfig-2001-20261221    gcc-8.5.0
parisc       randconfig-2001-20261222    gcc-8.5.0
parisc       randconfig-2002-20261221    clang-24
parisc       randconfig-2002-20261222    gcc-10.5.0
parisc       randconfig-2003-20261221    clang-24
parisc       randconfig-2003-20261222    gcc-10.5.0
parisc       randconfig-2200-20261221    gcc-9.5.0  smatch
parisc       randconfig-2200-20261222    gcc-10.5.0 smatch
parisc      randconfig-r2100-20261222    gcc-8.5.0  cocci
parisc      randconfig-r2101-20261222    gcc-8.5.0  cocci
parisc      randconfig-r2105-20261222    gcc-16.2.0 cocci
parisc64                    defconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc                cell_defconfig    clang-24
powerpc                  g5_defconfig    gcc-16.2.0
powerpc             kmeter1_defconfig    gcc-16.2.0
powerpc         mpc836x_rdk_defconfig    gcc-16.2.0
powerpc          mpc885_ads_defconfig    gcc-16.2.0
powerpc                 ps3_defconfig    clang-24
powerpc      randconfig-2000-20261221    gcc-8.5.0
powerpc      randconfig-2000-20261222    gcc-10.5.0
powerpc      randconfig-2001-20261221    gcc-8.5.0
powerpc      randconfig-2001-20261222    gcc-10.5.0
powerpc      randconfig-2002-20261221    gcc-8.5.0
powerpc      randconfig-2002-20261222    gcc-10.5.0
powerpc      randconfig-2003-20261221    clang-24
powerpc      randconfig-2003-20261222    gcc-10.5.0
powerpc      randconfig-2004-20261221    clang-24
powerpc      randconfig-2004-20261222    gcc-10.5.0
powerpc      randconfig-2200-20261221    clang-17   smatch
powerpc      randconfig-2200-20261222    clang-17   smatch
powerpc     randconfig-r2106-20261222    gcc-13.5.0 cocci
powerpc     randconfig-r2306-20261222    gcc-14     sparse
powerpc64    randconfig-2000-20261221    gcc-8.5.0
powerpc64    randconfig-2000-20261222    gcc-10.5.0
powerpc64    randconfig-2001-20261221    gcc-8.5.0
powerpc64    randconfig-2001-20261222    gcc-10.5.0
powerpc64    randconfig-2002-20261221    gcc-8.5.0
powerpc64    randconfig-2002-20261222    gcc-10.5.0
powerpc64    randconfig-2003-20261221    clang-24
powerpc64    randconfig-2003-20261222    gcc-10.5.0
powerpc64    randconfig-2004-20261221    clang-24
powerpc64    randconfig-2004-20261222    gcc-10.5.0
powerpc64    randconfig-2200-20261222    clang-24   smatch
powerpc64   randconfig-r2100-20261221    clang-23   cocci
powerpc64   randconfig-r2102-20261222    gcc-16.2.0 cocci
powerpc64   randconfig-r2104-20261222    gcc-16.2.0 cocci
powerpc64   randconfig-r2307-20261222    gcc-14     sparse
powerpc64   randconfig-r2308-20261222    clang-24   sparse
powerpc64   randconfig-r2309-20261222    gcc-14     sparse
riscv                     allnoconfig    gcc-16.2.0
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261221    clang-17
riscv        randconfig-2000-20261222    clang-24
riscv        randconfig-2001-20261221    clang-17
riscv        randconfig-2001-20261222    clang-24
riscv        randconfig-2002-20261221    clang-17
riscv        randconfig-2002-20261222    clang-24
riscv        randconfig-2003-20261221    clang-17
riscv        randconfig-2003-20261222    clang-24
riscv        randconfig-2004-20261221    clang-17
riscv        randconfig-2004-20261222    clang-24
riscv        randconfig-2005-20261221    clang-17
riscv        randconfig-2005-20261222    clang-24
riscv        randconfig-2006-20261221    gcc-16.2.0
riscv        randconfig-2006-20261222    gcc-12.5.0
riscv        randconfig-2007-20261221    gcc-16.2.0
riscv        randconfig-2007-20261222    gcc-12.5.0
riscv        randconfig-2200-20261221    gcc-8.5.0  smatch
riscv        randconfig-2200-20261222    gcc-13.5.0 smatch
riscv       randconfig-r2101-20261221    clang-23   cocci
riscv       randconfig-r2103-20261221    clang-23   cocci
s390                      allnoconfig    gcc-16.2.0
s390                        defconfig    clang-24
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261221    clang-17
s390         randconfig-2000-20261222    gcc-13.5.0
s390         randconfig-2001-20261221    clang-17
s390         randconfig-2001-20261222    gcc-13.5.0
s390         randconfig-2002-20261221    clang-17
s390         randconfig-2002-20261222    gcc-13.5.0
s390         randconfig-2003-20261221    clang-17
s390         randconfig-2003-20261222    gcc-13.5.0
s390         randconfig-2004-20261221    clang-17
s390         randconfig-2004-20261222    gcc-13.5.0
s390         randconfig-2005-20261221    clang-17
s390         randconfig-2005-20261222    gcc-13.5.0
s390         randconfig-2006-20261221    gcc-16.2.0
s390         randconfig-2006-20261222    gcc-12.5.0
s390         randconfig-2007-20261221    gcc-16.2.0
s390         randconfig-2007-20261222    gcc-12.5.0
s390         randconfig-2200-20261221    clang-17   smatch
s390         randconfig-2200-20261222    clang-24   smatch
s390        randconfig-r2107-20261222    gcc-10.5.0 cocci
s390        randconfig-r2108-20261222    gcc-10.5.0 cocci
s390        randconfig-r2108-20261222    gcc-14.4.0 cocci
s390        randconfig-r2302-20261222    gcc-9.5.0  sparse
sh                        allnoconfig    gcc-16.2.0
sh                apsh4ad0a_defconfig    gcc-16.2.0
sh                          defconfig    clang-24
sh           randconfig-2000-20261221    gcc-16.2.0
sh           randconfig-2000-20261222    gcc-16.2.0
sh           randconfig-2001-20261221    gcc-16.2.0
sh           randconfig-2001-20261222    gcc-16.2.0
sh           randconfig-2002-20261221    gcc-16.2.0
sh           randconfig-2002-20261222    gcc-16.2.0
sh           randconfig-2003-20261221    gcc-16.2.0
sh           randconfig-2003-20261222    gcc-16.2.0
sh           randconfig-2004-20261221    gcc-16.2.0
sh           randconfig-2004-20261222    gcc-16.2.0
sh           randconfig-2005-20261221    gcc-16.2.0
sh           randconfig-2005-20261222    gcc-16.2.0
sh           randconfig-2006-20261221    gcc-16.2.0
sh           randconfig-2006-20261222    gcc-12.5.0
sh           randconfig-2007-20261221    gcc-16.2.0
sh           randconfig-2007-20261222    gcc-12.5.0
sh           randconfig-2200-20261221    gcc-16.2.0 smatch
sh           randconfig-2200-20261222    gcc-16.2.0 smatch
sh          randconfig-r2103-20261222    gcc-16.2.0 cocci
sh          randconfig-r2106-20261222    gcc-10.5.0 cocci
sh          randconfig-r2106-20261222    gcc-14.4.0 cocci
sh          randconfig-r2300-20261222    gcc-16.2.0 sparse
sh          randconfig-r2301-20261222    gcc-16.2.0 sparse
sh          randconfig-r2310-20261222    gcc-14     sparse
sh           sh7770_generic_defconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261221    gcc-14
sparc        randconfig-2000-20261222    gcc-14
sparc        randconfig-2001-20261221    gcc-14
sparc        randconfig-2001-20261222    gcc-14
sparc        randconfig-2002-20261221    gcc-8.5.0
sparc        randconfig-2003-20261221    gcc-8.5.0
sparc        randconfig-2200-20261221    gcc-11.5.0 smatch
sparc        randconfig-2200-20261222    gcc-12.5.0 smatch
sparc       randconfig-r2100-20261222    gcc-16.2.0 cocci
sparc       randconfig-r2101-20261222    gcc-16.2.0 cocci
sparc       randconfig-r2103-20261222    gcc-8.5.0  cocci
sparc               sparc64_defconfig    gcc-16.2.0
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261221    gcc-14
sparc64      randconfig-2000-20261222    gcc-14
sparc64      randconfig-2001-20261221    gcc-14
sparc64      randconfig-2001-20261222    gcc-14
sparc64      randconfig-2002-20261221    gcc-8.5.0
sparc64      randconfig-2003-20261221    gcc-8.5.0
sparc64      randconfig-2200-20261221    clang-21   smatch
sparc64      randconfig-2200-20261222    clang-20   smatch
sparc64     randconfig-r2109-20261222    gcc-13.5.0 cocci
sparc64     randconfig-r2304-20261222    gcc-9.5.0  sparse
sparc64     randconfig-r2308-20261222    gcc-14     sparse
um                        allnoconfig    gcc-16.2.0
um                          defconfig    clang-24
um                     i386_defconfig    clang-24
um           randconfig-2000-20261221    gcc-14
um           randconfig-2000-20261222    gcc-14
um           randconfig-2001-20261221    gcc-14
um           randconfig-2001-20261222    gcc-14
um           randconfig-2002-20261221    gcc-8.5.0
um           randconfig-2003-20261221    gcc-8.5.0
um           randconfig-2200-20261221    clang-24   smatch
um           randconfig-2200-20261222    gcc-14     smatch
um          randconfig-r2102-20261221    clang-23   cocci
um          randconfig-r2307-20261222    gcc-14     sparse
um          randconfig-r2311-20261222    gcc-14     sparse
um                   x86_64_defconfig    clang-24
x86_64                    allnoconfig    gcc-16.2.0
x86_64                      defconfig    clang-24
x86_64                          kexec    gcc-14
x86_64       randconfig-2000-20261221    clang-23
x86_64       randconfig-2000-20261222    gcc-14
x86_64       randconfig-2001-20261221    clang-23
x86_64       randconfig-2001-20261222    gcc-14
x86_64       randconfig-2002-20261221    clang-23
x86_64       randconfig-2002-20261222    gcc-14
x86_64       randconfig-2003-20261221    clang-23
x86_64       randconfig-2003-20261222    gcc-14
x86_64       randconfig-2004-20261221    clang-23
x86_64       randconfig-2004-20261222    gcc-14
x86_64       randconfig-2005-20261221    clang-23
x86_64       randconfig-2005-20261222    gcc-14
x86_64       randconfig-2006-20261221    clang-23
x86_64       randconfig-2006-20261222    gcc-14
x86_64       randconfig-2007-20261221    clang-23
x86_64       randconfig-2007-20261222    gcc-14
x86_64       randconfig-2008-20261221    clang-23
x86_64       randconfig-2008-20261222    gcc-14
x86_64       randconfig-2009-20261221    clang-23
x86_64       randconfig-2009-20261222    gcc-14
x86_64       randconfig-2010-20261221    clang-23
x86_64       randconfig-2010-20261222    gcc-14
x86_64       randconfig-2011-20261221    clang-23
x86_64       randconfig-2011-20261222    gcc-14
x86_64       randconfig-2100-20261221    gcc-12     cocci
x86_64       randconfig-2100-20261222    clang-23   cocci
x86_64       randconfig-2101-20261221    gcc-12     cocci
x86_64       randconfig-2101-20261222    clang-23   cocci
x86_64       randconfig-2102-20261221    gcc-12     cocci
x86_64       randconfig-2102-20261222    clang-23   cocci
x86_64       randconfig-2103-20261221    gcc-12     cocci
x86_64       randconfig-2103-20261222    clang-23   cocci
x86_64       randconfig-2104-20261221    gcc-12     cocci
x86_64       randconfig-2104-20261222    clang-23   cocci
x86_64       randconfig-2105-20261221    gcc-12     cocci
x86_64       randconfig-2105-20261222    clang-23   cocci
x86_64       randconfig-2200-20261221    clang-23   smatch
x86_64       randconfig-2200-20261222    gcc-12     smatch
x86_64       randconfig-2300-20261221    clang-23   sparse
x86_64       randconfig-2300-20261222    clang-23   sparse
x86_64       randconfig-2301-20261221    clang-23   sparse
x86_64       randconfig-2301-20261222    clang-23   sparse
x86_64       randconfig-2302-20261221    clang-23   sparse
x86_64       randconfig-2302-20261222    clang-23   sparse
x86_64      randconfig-r2304-20261222    gcc-16.2.0 sparse
x86_64      randconfig-r2309-20261222    clang-24   sparse
x86_64                       rhel-9.4    gcc-14
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    gcc-14
x86_64            rhel-9.4-kselftests    gcc-14
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa                   allyesconfig    gcc-16.2.0
xtensa       randconfig-2000-20261222    gcc-8.5.0
xtensa       randconfig-2001-20261222    gcc-8.5.0
xtensa       randconfig-2002-20261221    gcc-8.5.0
xtensa       randconfig-2003-20261221    gcc-8.5.0
xtensa       randconfig-2200-20261221    gcc-13.5.0 smatch
xtensa       randconfig-2200-20261222    gcc-14.4.0 smatch
xtensa      randconfig-r2110-20261222    gcc-10.5.0 cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
