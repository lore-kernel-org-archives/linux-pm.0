Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796500660;
	b=xPes+xg0irD/bj5JL5GsNNk0uwliPaEFrlhPgCByyBE0qe1oe2AVCnMEKpluE+FP+fcj
	 nVIrFgoGVqjMieDHxwVpxH2BsFsDWG1mHZE5Rwqo3Db8qNurjrRlHIjcbU9FDT9U/w4mX
	 E8K3RXqODKYx+z5+RfkVYKfJwxYWbjbMp3YH3+EKMiJn6Zpep1nS1BwEPkrLJj1ju3JWt
	 MAp4UTWgjsyv7nxcT4QPZLhdH53XUBm1hnTj03kTBN/d+xXYX4FlhUzOhIQ+KcvoV7+9I
	 SxTKCZIrSVfIfkLqWcjUwzUK5XpJGgo0XvDyDKnI071KAEP9OI/V4Yub6wOxHUhFdBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796500660;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=WnGvYyaGAIjx4kzOSTP2ANwAzhlidKUJyQbClDeFfms=;
	b=Z9Kxzuqx3rGNQO8xztBCkNg/4gmbboSGLX+tyJgWdQBLIzpoM/PD5fGja4nAzeBDyQjh
	 y0Ps+Aun5cnPwT/8a6TECAvwD5q6UYUeM+9+QzfwE74XXPw/TmWmZnI0whJwoycPiKd/a
	 57p3PYhsCONdjf3S4e6hRK50BBo0Z9GQiRN8jSCNHe7vePgv+XyDuun8Lg+wwhNlGLqHo
	 LHbBnoOgXik8pnygNxpsYN78ZYnib0EMzHf9+2fyvQWqxIZnr7j5l8gNnYQSTlJvfPe+k
	 F8pu5lThGojnthpRy+RDKpPWC2ooWjQ+zEcdYbOK7yC/bLyVpDUH6//eHkKAX939gSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A3gg7FzF;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1579B606A31F
	for <linux-pm@vger.kernel.org>; Sat,  5 Dec 2026 19:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1579B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A3gg7FzF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796500660; x=1828036660;
  h=date:from:to:cc:subject:message-id;
  bh=WnGvYyaGAIjx4kzOSTP2ANwAzhlidKUJyQbClDeFfms=;
  b=A3gg7FzF3QgKtUK2ij6mS1gB0nF8t8y1LsiIqBwDSkS4dOVyM9PmPDvP
   VYpyODFTaarBQfu0qDKGhpmbH0yA3tygDRdRFt4KXm55brsARC8KKtaJi
   yEsAmyPxr1gTP+imptaJ9XjYQ9TCJ/FT9Ux2y8KQmWIL+w3J6faSECfZj
   MnVjWaQXkjMURcXG5oqz1tO7LDzycRG/ybwm5h5q334aQ3FKH7UWNI6Bz
   5OQ8S985GjXlK+p8O6jc6gkQsmaM1kZyHKT7bqjNfmfMJ7KJMUbqG3jkk
   XZKy+z9OSrEnx+zuNYSLMSP9KU31N8aaMjK8/GHs5DLiSmvrPAPzMF2SJ
   Q==;
X-CSE-ConnectionGUID: fe48XZ66SHuItk0V014k2g==
X-CSE-MsgGUID: i0QesAL8TjaiyD0wjiVD8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5319144"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5319144"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:57:39 -0800
X-CSE-ConnectionGUID: LHOZGJC2SjuWSmfAQzUPEw==
X-CSE-MsgGUID: Dqc6BxkJT4GnGsVJk409tw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14383995"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa005.fm.intel.com with ESMTP; 05 Dec 2026 11:57:39 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZvt1-00000001mtp-3Phl;
	Sat, 05 Dec 2026 19:57:35 +0000
Date: Sun, 06 Dec 2026 03:57:33 +0800
From: kernel test robot <lkp@intel.com>
To: Mario Limonciello <superm1@kernel.org>
Cc: linux-pm@vger.kernel.org
Subject: [amd-pstate:bleeding-edge] BUILD SUCCESS
 bb1657f1ea989aa892fb68dd0ffb7e591ab176fa
Message-ID: <20261206035733.9dxBKtn7-lkp@intel.com>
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
branch HEAD: bb1657f1ea989aa892fb68dd0ffb7e591ab176fa  cpufreq/amd-pstate: Drop refresh_frequency_limits() from set_boost

elapsed time: 801m

configs tested: 618
configs skipped: 19

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261205    gcc-16.2.0
alpha                 randconfig-2001-20261205    gcc-16.2.0
alpha                 randconfig-2200-20261205    gcc-12.5.0 smatch
alpha                randconfig-r2100-20261205    clang-22   cocci
alpha                randconfig-r2103-20261205    gcc-14     cocci
alpha                randconfig-r2104-20261205    gcc-8.5.0  cocci
alpha                randconfig-r2105-20261205    gcc-16.2.0 cocci
alpha                randconfig-r2110-20261205    clang-22   cocci
alpha                randconfig-r2111-20261205    gcc-13.5.0 cocci
alpha                randconfig-r2300-20261205    gcc-10.5.0 sparse
alpha                randconfig-r2302-20261205    gcc-16.2.0 sparse
alpha                randconfig-r2302-20261205    gcc-8.5.0  sparse
alpha                randconfig-r2304-20261205    clang-22   sparse
alpha                randconfig-r2307-20261205    clang-17   sparse
alpha                randconfig-r2307-20261205    clang-24   sparse
arc                               alldefconfig    gcc-16.2.0
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                           axs101_defconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                      nsimosci_hs_defconfig    gcc-16.2.0
arc                   randconfig-1000-20261205    gcc-15.3.0
arc                   randconfig-1000-20261206    gcc-8.5.0
arc                   randconfig-1001-20261205    gcc-15.3.0
arc                   randconfig-1001-20261206    gcc-8.5.0
arc                   randconfig-2000-20261205    gcc-14.4.0
arc                   randconfig-2001-20261205    gcc-14.4.0
arc                   randconfig-2002-20261205    gcc-14.4.0
arc                   randconfig-2003-20261205    gcc-14.4.0
arc                   randconfig-2004-20261205    gcc-14.4.0
arc                   randconfig-2005-20261205    gcc-14.4.0
arc                   randconfig-2200-20261205    gcc-12.5.0 smatch
arc                  randconfig-r2100-20261205    gcc-8.5.0  cocci
arc                  randconfig-r2102-20261205    gcc-14     cocci
arc                  randconfig-r2103-20261205    gcc-16.2.0 cocci
arc                  randconfig-r2105-20261205    clang-22   cocci
arc                  randconfig-r2106-20261205    gcc-16.2.0 cocci
arc                  randconfig-r2106-20261205    gcc-8.5.0  cocci
arc                  randconfig-r2107-20261205    gcc-16.2.0 cocci
arc                  randconfig-r2109-20261205    gcc-16.2.0 cocci
arc                  randconfig-r2110-20261205    gcc-16.2.0 cocci
arc                  randconfig-r2300-20261205    gcc-8.5.0  sparse
arc                  randconfig-r2302-20261205    gcc-11.5.0 sparse
arc                  randconfig-r2306-20261205    gcc-11.5.0 sparse
arc                  randconfig-r2307-20261205    gcc-9.5.0  sparse
arc                  randconfig-r2310-20261205    gcc-11.5.0 sparse
arc                     vdk_hs38_smp_defconfig    clang-24
arm                               alldefconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                          at91_dt_defconfig    gcc-16.2.0
arm                         clps711x_defconfig    gcc-16.2.0
arm                      davinci_all_defconfig    clang-24
arm                      davinci_all_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                       integrator_defconfig    gcc-16.2.0
arm                           ixp4xx_defconfig    gcc-16.2.0
arm                             mmp2_defconfig    gcc-16.2.0
arm                         multi_v7_defconfig    gcc-16.2.0
arm                        omap2plus_defconfig    gcc-16.2.0
arm                           pxa168_defconfig    gcc-16.2.0
arm                           pxa910_defconfig    gcc-16.2.0
arm                              pxa_defconfig    gcc-16.2.0
arm                             qcom_defconfig    clang-24
arm                   randconfig-1000-20261205    gcc-15.3.0
arm                   randconfig-1000-20261206    gcc-8.5.0
arm                   randconfig-1001-20261205    gcc-15.3.0
arm                   randconfig-1001-20261206    gcc-8.5.0
arm                   randconfig-1002-20261205    gcc-15.3.0
arm                   randconfig-1002-20261206    gcc-8.5.0
arm                   randconfig-1003-20261205    gcc-15.3.0
arm                   randconfig-1003-20261206    gcc-8.5.0
arm                   randconfig-2000-20261205    clang-18
arm                   randconfig-2001-20261205    clang-18
arm                   randconfig-2002-20261205    clang-18
arm                   randconfig-2200-20261205    gcc-8.5.0  smatch
arm                  randconfig-r2100-20261205    clang-22   cocci
arm                  randconfig-r2100-20261205    gcc-14     cocci
arm                  randconfig-r2111-20261205    gcc-16.2.0 cocci
arm                  randconfig-r2301-20261205    gcc-16.2.0 sparse
arm                  randconfig-r2303-20261205    clang-17   sparse
arm                  randconfig-r2303-20261205    gcc-8.5.0  sparse
arm                  randconfig-r2306-20261205    gcc-16.2.0 sparse
arm                  randconfig-r2307-20261205    gcc-11.5.0 sparse
arm                  randconfig-r2308-20261205    gcc-11.5.0 sparse
arm                  randconfig-r2310-20261205    gcc-16.2.0 sparse
arm                  randconfig-r2311-20261205    gcc-11.5.0 sparse
arm                          s3c6400_defconfig    gcc-16.2.0
arm                          wpcm450_defconfig    gcc-16.2.0
arm64                             alldefconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261205    clang-17
arm64                 randconfig-1001-20261205    clang-17
arm64                 randconfig-1002-20261205    clang-17
arm64                 randconfig-1003-20261205    clang-17
arm64                 randconfig-2000-20261205    clang-18
arm64                 randconfig-2001-20261205    clang-18
arm64                 randconfig-2002-20261205    clang-18
arm64                 randconfig-2200-20261205    clang-24   smatch
arm64                randconfig-r2100-20261205    clang-22   cocci
arm64                randconfig-r2100-20261205    gcc-9.5.0  cocci
arm64                randconfig-r2101-20261205    gcc-9.5.0  cocci
arm64                randconfig-r2102-20261205    clang-21   cocci
arm64                randconfig-r2103-20261205    gcc-8.5.0  cocci
arm64                randconfig-r2105-20261205    clang-21   cocci
arm64                randconfig-r2107-20261205    gcc-11.5.0 cocci
arm64                randconfig-r2300-20261205    clang-20   sparse
arm64                randconfig-r2300-20261205    clang-22   sparse
arm64                randconfig-r2301-20261205    clang-17   sparse
arm64                randconfig-r2302-20261205    clang-17   sparse
arm64                randconfig-r2302-20261205    gcc-10.5.0 sparse
arm64                randconfig-r2303-20261205    clang-22   sparse
arm64                randconfig-r2303-20261205    gcc-10.5.0 sparse
arm64                randconfig-r2305-20261205    gcc-10.5.0 sparse
arm64                randconfig-r2305-20261205    gcc-8.5.0  sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261205    clang-17
csky                  randconfig-1001-20261205    clang-17
csky                  randconfig-2000-20261205    clang-17
csky                  randconfig-2001-20261205    clang-17
csky                  randconfig-2200-20261205    gcc-16.2.0 smatch
csky                 randconfig-r2100-20261205    gcc-16.2.0 cocci
csky                 randconfig-r2102-20261205    gcc-9.5.0  cocci
csky                 randconfig-r2103-20261205    clang-22   cocci
csky                 randconfig-r2103-20261205    gcc-9.5.0  cocci
csky                 randconfig-r2108-20261205    gcc-13.5.0 cocci
csky                 randconfig-r2108-20261205    gcc-8.5.0  cocci
csky                 randconfig-r2111-20261205    gcc-11.5.0 cocci
csky                 randconfig-r2303-20261205    gcc-16.2.0 sparse
csky                 randconfig-r2305-20261205    gcc-10.5.0 sparse
csky                 randconfig-r2311-20261205    gcc-16.2.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261205    gcc-8.5.0
hexagon               randconfig-1000-20261206    gcc-10.5.0
hexagon               randconfig-1001-20261205    gcc-8.5.0
hexagon               randconfig-1001-20261206    gcc-10.5.0
hexagon               randconfig-2000-20261205    clang-17
hexagon               randconfig-2001-20261205    clang-17
hexagon               randconfig-2200-20261205    clang-20   smatch
hexagon              randconfig-r2102-20261205    clang-22   cocci
hexagon              randconfig-r2102-20261205    gcc-9.5.0  cocci
hexagon              randconfig-r2104-20261205    gcc-14     cocci
hexagon              randconfig-r2107-20261205    clang-22   cocci
hexagon              randconfig-r2109-20261205    clang-22   cocci
hexagon              randconfig-r2304-20261205    clang-17   sparse
hexagon              randconfig-r2305-20261205    clang-17   sparse
hexagon              randconfig-r2309-20261205    gcc-11.5.0 sparse
hexagon              randconfig-r2310-20261205    clang-24   sparse
hexagon              randconfig-r2311-20261205    gcc-11.5.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261205    gcc-13
i386        buildonly-randconfig-1001-20261205    gcc-13
i386        buildonly-randconfig-1002-20261205    gcc-13
i386        buildonly-randconfig-1003-20261205    gcc-13
i386        buildonly-randconfig-1004-20261205    gcc-13
i386        buildonly-randconfig-1005-20261205    gcc-13
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261205    gcc-14
i386                  randconfig-1000-20261206    gcc-12
i386                  randconfig-1001-20261205    gcc-14
i386                  randconfig-1001-20261206    gcc-12
i386                  randconfig-1002-20261205    gcc-14
i386                  randconfig-1002-20261206    gcc-12
i386                  randconfig-1003-20261205    gcc-14
i386                  randconfig-1003-20261206    gcc-12
i386                  randconfig-1004-20261205    gcc-14
i386                  randconfig-1004-20261206    gcc-12
i386                  randconfig-1005-20261205    gcc-14
i386                  randconfig-1005-20261206    gcc-12
i386                  randconfig-1006-20261205    gcc-14
i386                  randconfig-1006-20261206    gcc-12
i386                  randconfig-2000-20261205    gcc-14
i386                  randconfig-2001-20261205    gcc-14
i386                  randconfig-2002-20261205    gcc-14
i386                  randconfig-2003-20261205    gcc-14
i386                  randconfig-2004-20261205    gcc-14
i386                  randconfig-2005-20261205    gcc-14
i386                  randconfig-2100-20261205    gcc-14     cocci
i386                  randconfig-2101-20261205    gcc-14     cocci
i386                  randconfig-2102-20261205    gcc-14     cocci
i386                  randconfig-2103-20261205    gcc-14     cocci
i386                  randconfig-2104-20261205    gcc-14     cocci
i386                  randconfig-2105-20261205    gcc-14     cocci
i386                  randconfig-2200-20261205    clang-22   smatch
i386                  randconfig-2300-20261205    gcc-14     sparse
i386                  randconfig-2302-20261205    gcc-14     sparse
i386                 randconfig-r2101-20261205    clang-22   cocci
i386                 randconfig-r2102-20261205    gcc-9.5.0  cocci
i386                 randconfig-r2103-20261205    clang-22   cocci
i386                 randconfig-r2104-20261205    gcc-9.5.0  cocci
i386                 randconfig-r2105-20261205    gcc-8.5.0  cocci
i386                 randconfig-r2108-20261205    gcc-11.5.0 cocci
i386                 randconfig-r2303-20261205    clang-17   sparse
i386                 randconfig-r2305-20261205    clang-22   sparse
i386                 randconfig-r2306-20261205    clang-17   sparse
i386                 randconfig-r2306-20261205    gcc-11.5.0 sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261205    gcc-8.5.0
loongarch             randconfig-1000-20261206    gcc-10.5.0
loongarch             randconfig-1001-20261205    gcc-8.5.0
loongarch             randconfig-1001-20261206    gcc-10.5.0
loongarch             randconfig-2000-20261205    gcc-16.2.0
loongarch             randconfig-2001-20261205    gcc-16.2.0
loongarch             randconfig-2200-20261205    gcc-15.3.0 smatch
loongarch            randconfig-r2101-20261205    gcc-9.5.0  cocci
loongarch            randconfig-r2108-20261205    gcc-16.2.0 cocci
loongarch            randconfig-r2109-20261205    gcc-10.5.0 cocci
loongarch            randconfig-r2300-20261205    clang-17   sparse
loongarch            randconfig-r2301-20261205    clang-22   sparse
loongarch            randconfig-r2308-20261205    gcc-11.5.0 sparse
loongarch            randconfig-r2309-20261205    gcc-16.2.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                          amcore_defconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5208evb_defconfig    gcc-11.5.0
m68k                        m5235evb_defconfig    gcc-16.2.0
m68k                         m5272c3_defconfig    gcc-16.2.0
m68k                        m5275evb_defconfig    gcc-11.5.0
m68k                        m5275evb_defconfig    gcc-16.2.0
m68k                        m5282evb_defconfig    gcc-16.2.0
m68k                         m5407c3_defconfig    gcc-16.2.0
m68k                         mvme147_defconfig    gcc-16.2.0
m68k                          nettel_defconfig    gcc-16.2.0
m68k                             q40_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261205    gcc-16.2.0
m68k                  randconfig-2001-20261205    gcc-16.2.0
m68k                  randconfig-2200-20261205    gcc-9.5.0  smatch
m68k                 randconfig-r2100-20261205    gcc-9.5.0  cocci
m68k                 randconfig-r2101-20261205    clang-22   cocci
m68k                 randconfig-r2101-20261205    gcc-14     cocci
m68k                 randconfig-r2101-20261205    gcc-9.5.0  cocci
m68k                 randconfig-r2102-20261205    clang-22   cocci
m68k                 randconfig-r2102-20261205    gcc-16.2.0 cocci
m68k                 randconfig-r2104-20261205    clang-22   cocci
m68k                 randconfig-r2106-20261205    gcc-10.5.0 cocci
m68k                 randconfig-r2108-20261205    gcc-10.5.0 cocci
m68k                 randconfig-r2110-20261205    gcc-16.2.0 cocci
m68k                 randconfig-r2110-20261205    gcc-8.5.0  cocci
m68k                 randconfig-r2300-20261205    gcc-10.5.0 sparse
m68k                 randconfig-r2302-20261205    clang-17   sparse
m68k                 randconfig-r2305-20261205    gcc-11.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261205    gcc-16.2.0
microblaze            randconfig-2001-20261205    gcc-16.2.0
microblaze           randconfig-r2110-20261205    clang-22   cocci
microblaze           randconfig-r2300-20261205    gcc-16.2.0 sparse
microblaze           randconfig-r2301-20261205    gcc-10.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                           ath25_defconfig    gcc-16.2.0
mips                        bmips_be_defconfig    gcc-16.2.0
mips                   cavium_octeon_defconfig    gcc-16.2.0
mips                            ci20_defconfig    gcc-16.2.0
mips                          cobalt_defconfig    gcc-16.2.0
mips                      decstation_defconfig    gcc-11.5.0
mips                           eyeq6_defconfig    gcc-16.2.0
mips                      eyeq6lplus_defconfig    gcc-16.2.0
mips                            ip22_defconfig    gcc-16.2.0
mips                       maltaaprp_defconfig    gcc-16.2.0
mips                       maltasmvp_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261205    gcc-16.2.0
mips                  randconfig-2001-20261205    gcc-16.2.0
mips                  randconfig-2002-20261205    gcc-16.2.0
mips                  randconfig-2200-20261205    clang-17   smatch
mips                 randconfig-r2101-20261205    gcc-8.5.0  cocci
mips                 randconfig-r2103-20261205    gcc-9.5.0  cocci
mips                 randconfig-r2110-20261205    gcc-10.5.0 cocci
mips                 randconfig-r2111-20261205    gcc-10.5.0 cocci
mips                 randconfig-r2300-20261205    gcc-11.5.0 sparse
mips                 randconfig-r2300-20261205    gcc-8.5.0  sparse
mips                 randconfig-r2302-20261205    gcc-8.5.0  sparse
mips                 randconfig-r2304-20261205    gcc-10.5.0 sparse
mips                 randconfig-r2306-20261205    gcc-9.5.0  sparse
mips                 randconfig-r2308-20261205    gcc-9.5.0  sparse
nios2                          10m50_defconfig    gcc-16.2.0
nios2                             alldefconfig    gcc-11.5.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261205    gcc-8.5.0
nios2                 randconfig-1000-20261206    gcc-10.5.0
nios2                 randconfig-1001-20261205    gcc-8.5.0
nios2                 randconfig-1001-20261206    gcc-10.5.0
nios2                 randconfig-2000-20261205    gcc-16.2.0
nios2                 randconfig-2001-20261205    gcc-16.2.0
nios2                 randconfig-2200-20261205    gcc-8.5.0  smatch
nios2                randconfig-r2105-20261205    gcc-9.5.0  cocci
nios2                randconfig-r2107-20261205    gcc-8.5.0  cocci
nios2                randconfig-r2108-20261205    gcc-8.5.0  cocci
nios2                randconfig-r2109-20261205    gcc-11.5.0 cocci
nios2                randconfig-r2308-20261205    clang-24   sparse
nios2                randconfig-r2309-20261205    gcc-11.5.0 sparse
nios2                randconfig-r2310-20261205    gcc-11.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261205    gcc-16.2.0
openrisc              randconfig-2001-20261205    gcc-16.2.0
openrisc              randconfig-2002-20261205    gcc-16.2.0
openrisc              randconfig-2200-20261205    gcc-16.2.0 smatch
openrisc             randconfig-r2104-20261205    gcc-9.5.0  cocci
openrisc             randconfig-r2106-20261205    gcc-13.5.0 cocci
openrisc             randconfig-r2107-20261205    gcc-16.2.0 cocci
openrisc             randconfig-r2108-20261205    clang-22   cocci
openrisc             randconfig-r2301-20261205    gcc-10.5.0 sparse
openrisc             randconfig-r2302-20261205    clang-22   sparse
openrisc             randconfig-r2307-20261205    gcc-9.5.0  sparse
openrisc             randconfig-r2310-20261205    gcc-11.5.0 sparse
openrisc             randconfig-r2311-20261205    clang-24   sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                 generic-32bit_defconfig    gcc-16.2.0
parisc                randconfig-1000-20261205    gcc-16.2.0
parisc                randconfig-1001-20261205    gcc-16.2.0
parisc                randconfig-2000-20261205    gcc-16.2.0
parisc                randconfig-2001-20261205    gcc-16.2.0
parisc                randconfig-2200-20261205    gcc-14.4.0 smatch
parisc               randconfig-r2100-20261205    clang-21   cocci
parisc               randconfig-r2105-20261205    gcc-9.5.0  cocci
parisc               randconfig-r2106-20261205    gcc-16.2.0 cocci
parisc               randconfig-r2107-20261205    gcc-10.5.0 cocci
parisc               randconfig-r2110-20261205    gcc-8.5.0  cocci
parisc               randconfig-r2111-20261205    gcc-16.2.0 cocci
parisc               randconfig-r2304-20261205    gcc-11.5.0 sparse
parisc               randconfig-r2305-20261205    clang-17   sparse
parisc               randconfig-r2305-20261205    gcc-16.2.0 sparse
parisc               randconfig-r2307-20261205    gcc-11.5.0 sparse
parisc               randconfig-r2309-20261205    clang-17   sparse
parisc               randconfig-r2311-20261205    gcc-11.5.0 sparse
parisc64                             defconfig    clang-24
powerpc                      akebono_defconfig    gcc-16.2.0
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                     amigaone_defconfig    gcc-16.2.0
powerpc                  canyonlands_defconfig    gcc-16.2.0
powerpc                         cell_defconfig    gcc-16.2.0
powerpc                       cm5200_defconfig    gcc-16.2.0
powerpc                    currituck_defconfig    gcc-11.5.0
powerpc                        eiger_defconfig    gcc-11.5.0
powerpc                      ep8248e_defconfig    clang-24
powerpc                      ep8248e_defconfig    gcc-16.2.0
powerpc                     ge_imp3a_defconfig    gcc-16.2.0
powerpc                         icon_defconfig    gcc-16.2.0
powerpc                  mpc832x_rdb_defconfig    gcc-16.2.0
powerpc                       pcm030_defconfig    gcc-16.2.0
powerpc                      powernv_defconfig    gcc-16.2.0
powerpc                      ppa8548_defconfig    clang-24
powerpc                      ppa8548_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261205    gcc-16.2.0
powerpc               randconfig-1001-20261205    gcc-16.2.0
powerpc               randconfig-2000-20261205    gcc-10.5.0
powerpc               randconfig-2001-20261205    gcc-10.5.0
powerpc               randconfig-2002-20261205    gcc-10.5.0
powerpc               randconfig-2200-20261205    clang-17   smatch
powerpc              randconfig-r2102-20261205    clang-22   cocci
powerpc              randconfig-r2104-20261205    gcc-9.5.0  cocci
powerpc              randconfig-r2108-20261205    clang-22   cocci
powerpc              randconfig-r2111-20261205    clang-22   cocci
powerpc              randconfig-r2301-20261205    gcc-11.5.0 sparse
powerpc              randconfig-r2304-20261205    gcc-16.2.0 sparse
powerpc              randconfig-r2304-20261205    gcc-8.5.0  sparse
powerpc                     socrates_defconfig    gcc-16.2.0
powerpc                      tqm8540_defconfig    gcc-16.2.0
powerpc                      tqm8548_defconfig    gcc-16.2.0
powerpc                         warp_defconfig    gcc-16.2.0
powerpc                          wii_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261205    gcc-16.2.0
powerpc64             randconfig-1001-20261205    gcc-16.2.0
powerpc64             randconfig-2000-20261205    gcc-10.5.0
powerpc64             randconfig-2001-20261205    gcc-10.5.0
powerpc64             randconfig-2002-20261205    gcc-10.5.0
powerpc64             randconfig-2200-20261205    clang-24   smatch
powerpc64            randconfig-r2107-20261205    gcc-8.5.0  cocci
powerpc64            randconfig-r2109-20261205    gcc-10.5.0 cocci
powerpc64            randconfig-r2306-20261205    clang-24   sparse
powerpc64            randconfig-r2310-20261205    gcc-9.5.0  sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261205    gcc-15.3.0
riscv                 randconfig-1000-20261206    gcc-16.2.0
riscv                 randconfig-1001-20261205    gcc-15.3.0
riscv                 randconfig-1001-20261206    gcc-16.2.0
riscv                 randconfig-2000-20261205    gcc-11.5.0
riscv                 randconfig-2001-20261205    gcc-11.5.0
riscv                 randconfig-2002-20261205    gcc-11.5.0
riscv                 randconfig-2003-20261205    gcc-11.5.0
riscv                 randconfig-2004-20261205    gcc-11.5.0
riscv                 randconfig-2005-20261205    gcc-11.5.0
riscv                 randconfig-2200-20261205    clang-24   smatch
riscv                randconfig-r2100-20261205    gcc-9.5.0  cocci
riscv                randconfig-r2101-20261205    clang-21   cocci
riscv                randconfig-r2102-20261205    gcc-8.5.0  cocci
riscv                randconfig-r2107-20261205    clang-22   cocci
riscv                randconfig-r2108-20261205    gcc-16.2.0 cocci
riscv                randconfig-r2111-20261205    gcc-8.5.0  cocci
riscv                randconfig-r2303-20261205    clang-20   sparse
riscv                randconfig-r2306-20261205    gcc-11.5.0 sparse
riscv                randconfig-r2307-20261205    gcc-11.5.0 sparse
riscv                randconfig-r2307-20261205    gcc-16.2.0 sparse
riscv                randconfig-r2308-20261205    gcc-11.5.0 sparse
riscv                randconfig-r2308-20261205    gcc-9.5.0  sparse
riscv                randconfig-r2310-20261205    clang-17   sparse
riscv                randconfig-r2311-20261205    gcc-11.5.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                           debug_defconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261205    gcc-15.3.0
s390                  randconfig-1000-20261206    gcc-16.2.0
s390                  randconfig-1001-20261205    gcc-15.3.0
s390                  randconfig-1001-20261206    gcc-16.2.0
s390                  randconfig-2000-20261205    gcc-9.5.0
s390                  randconfig-2001-20261205    gcc-9.5.0
s390                  randconfig-2002-20261205    gcc-9.5.0
s390                  randconfig-2003-20261205    gcc-9.5.0
s390                  randconfig-2004-20261205    gcc-9.5.0
s390                  randconfig-2005-20261205    gcc-9.5.0
s390                  randconfig-2200-20261205    clang-17   smatch
s390                 randconfig-r2101-20261205    gcc-14     cocci
s390                 randconfig-r2103-20261205    clang-22   cocci
s390                 randconfig-r2110-20261205    gcc-11.5.0 cocci
s390                 randconfig-r2111-20261205    clang-22   cocci
s390                 randconfig-r2301-20261205    gcc-8.5.0  sparse
s390                 randconfig-r2309-20261205    clang-24   sparse
s390                 randconfig-r2310-20261205    gcc-11.5.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                          apsh4a3a_defconfig    gcc-16.2.0
sh                                   defconfig    gcc-14
sh                              espt_defconfig    gcc-16.2.0
sh                             hp6xx_defconfig    gcc-16.2.0
sh                           lboxre2_defconfig    gcc-16.2.0
sh                      magicpanelr2_defconfig    gcc-16.2.0
sh                           r7780mp_defconfig    gcc-16.2.0
sh                           r7785rp_defconfig    clang-24
sh                    randconfig-1000-20261205    gcc-15.3.0
sh                    randconfig-1000-20261206    gcc-16.2.0
sh                    randconfig-1001-20261205    gcc-15.3.0
sh                    randconfig-1001-20261206    gcc-16.2.0
sh                    randconfig-2000-20261205    gcc-10.5.0
sh                    randconfig-2001-20261205    gcc-10.5.0
sh                    randconfig-2002-20261205    gcc-10.5.0
sh                    randconfig-2003-20261205    gcc-10.5.0
sh                    randconfig-2004-20261205    gcc-10.5.0
sh                    randconfig-2005-20261205    gcc-10.5.0
sh                    randconfig-2200-20261205    gcc-16.2.0 smatch
sh                   randconfig-r2101-20261205    gcc-16.2.0 cocci
sh                   randconfig-r2103-20261205    clang-21   cocci
sh                   randconfig-r2104-20261205    clang-21   cocci
sh                   randconfig-r2104-20261205    gcc-16.2.0 cocci
sh                   randconfig-r2106-20261205    gcc-11.5.0 cocci
sh                   randconfig-r2301-20261205    gcc-8.5.0  sparse
sh                   randconfig-r2302-20261205    gcc-10.5.0 sparse
sh                   randconfig-r2303-20261205    gcc-10.5.0 sparse
sh                   randconfig-r2304-20261205    gcc-10.5.0 sparse
sh                   randconfig-r2305-20261205    clang-20   sparse
sh                   randconfig-r2307-20261205    gcc-11.5.0 sparse
sh                           rsk7201_defconfig    gcc-16.2.0
sh                    rts7751r2dplus_defconfig    gcc-16.2.0
sh                            se7206_defconfig    gcc-11.5.0
sh                            se7343_defconfig    gcc-16.2.0
sh                            se7750_defconfig    clang-24
sh                    secureedge5410_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261205    clang-24
sparc                 randconfig-1000-20261206    clang-17
sparc                 randconfig-1001-20261205    clang-24
sparc                 randconfig-1001-20261206    clang-17
sparc                 randconfig-2000-20261205    clang-22
sparc                 randconfig-2001-20261205    clang-22
sparc                 randconfig-2200-20261205    gcc-16.2.0 smatch
sparc                randconfig-r2102-20261205    gcc-14     cocci
sparc                randconfig-r2105-20261205    clang-22   cocci
sparc                randconfig-r2108-20261205    gcc-10.5.0 cocci
sparc                randconfig-r2109-20261205    gcc-8.5.0  cocci
sparc                randconfig-r2110-20261205    gcc-10.5.0 cocci
sparc                randconfig-r2110-20261205    gcc-13.5.0 cocci
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261205    clang-24
sparc64               randconfig-1000-20261206    clang-17
sparc64               randconfig-1001-20261205    clang-24
sparc64               randconfig-1001-20261206    clang-17
sparc64               randconfig-2000-20261205    clang-22
sparc64               randconfig-2001-20261205    clang-22
sparc64               randconfig-2200-20261205    clang-20   smatch
sparc64              randconfig-r2103-20261205    gcc-9.5.0  cocci
sparc64              randconfig-r2105-20261205    gcc-14     cocci
sparc64              randconfig-r2105-20261205    gcc-9.5.0  cocci
sparc64              randconfig-r2106-20261205    gcc-10.5.0 cocci
sparc64              randconfig-r2304-20261205    clang-20   sparse
sparc64              randconfig-r2309-20261205    gcc-11.5.0 sparse
sparc64              randconfig-r2311-20261205    clang-17   sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261205    clang-24
um                    randconfig-1000-20261206    clang-17
um                    randconfig-1001-20261205    clang-24
um                    randconfig-1001-20261206    clang-17
um                    randconfig-2000-20261205    clang-22
um                    randconfig-2001-20261205    clang-22
um                    randconfig-2200-20261205    gcc-14     smatch
um                   randconfig-r2103-20261205    gcc-14     cocci
um                   randconfig-r2104-20261205    clang-22   cocci
um                   randconfig-r2104-20261205    gcc-14     cocci
um                   randconfig-r2106-20261205    gcc-8.5.0  cocci
um                   randconfig-r2107-20261205    gcc-13.5.0 cocci
um                   randconfig-r2109-20261205    gcc-8.5.0  cocci
um                   randconfig-r2302-20261205    clang-20   sparse
um                   randconfig-r2308-20261205    gcc-11.5.0 sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261205    gcc-14
x86_64      buildonly-randconfig-1001-20261205    gcc-14
x86_64      buildonly-randconfig-1002-20261205    gcc-14
x86_64      buildonly-randconfig-1003-20261205    gcc-14
x86_64      buildonly-randconfig-1004-20261205    gcc-14
x86_64      buildonly-randconfig-1005-20261205    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261205    gcc-14
x86_64                randconfig-1000-20261206    gcc-14
x86_64                randconfig-1001-20261205    gcc-14
x86_64                randconfig-1001-20261206    gcc-14
x86_64                randconfig-1002-20261205    gcc-14
x86_64                randconfig-1002-20261206    gcc-14
x86_64                randconfig-1003-20261205    gcc-14
x86_64                randconfig-1003-20261206    gcc-14
x86_64                randconfig-1004-20261205    gcc-14
x86_64                randconfig-1004-20261206    gcc-14
x86_64                randconfig-1005-20261205    gcc-14
x86_64                randconfig-1005-20261206    gcc-14
x86_64                randconfig-2000-20261205    gcc-14
x86_64                randconfig-2001-20261205    gcc-14
x86_64                randconfig-2002-20261205    gcc-14
x86_64                randconfig-2003-20261205    gcc-14
x86_64                randconfig-2004-20261205    gcc-14
x86_64                randconfig-2005-20261205    gcc-14
x86_64                randconfig-2100-20261205    clang-22   cocci
x86_64                randconfig-2101-20261205    clang-22   cocci
x86_64                randconfig-2102-20261205    clang-22   cocci
x86_64                randconfig-2103-20261205    clang-22   cocci
x86_64                randconfig-2104-20261205    clang-22   cocci
x86_64                randconfig-2105-20261205    clang-22   cocci
x86_64                randconfig-2200-20261205    clang-22   smatch
x86_64                randconfig-2300-20261205    gcc-14     sparse
x86_64                randconfig-2301-20261205    gcc-14     sparse
x86_64                randconfig-2302-20261205    gcc-14     sparse
x86_64               randconfig-r2100-20261205    gcc-14     cocci
x86_64               randconfig-r2104-20261205    clang-22   cocci
x86_64               randconfig-r2105-20261205    gcc-14     cocci
x86_64               randconfig-r2106-20261205    clang-22   cocci
x86_64               randconfig-r2300-20261205    clang-17   sparse
x86_64               randconfig-r2301-20261205    clang-20   sparse
x86_64               randconfig-r2303-20261205    gcc-8.5.0  sparse
x86_64               randconfig-r2306-20261205    gcc-9.5.0  sparse
x86_64               randconfig-r2308-20261205    clang-17   sparse
x86_64               randconfig-r2309-20261205    gcc-9.5.0  sparse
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
xtensa                            alldefconfig    gcc-16.2.0
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                           iss_defconfig    gcc-16.2.0
xtensa                randconfig-1000-20261205    clang-24
xtensa                randconfig-1000-20261206    clang-17
xtensa                randconfig-1001-20261205    clang-24
xtensa                randconfig-1001-20261206    clang-17
xtensa                randconfig-2000-20261205    clang-17
xtensa                randconfig-2001-20261205    clang-17
xtensa                randconfig-2200-20261205    gcc-14.4.0 smatch
xtensa               randconfig-r2109-20261205    gcc-13.5.0 cocci
xtensa               randconfig-r2111-20261205    gcc-10.5.0 cocci
xtensa               randconfig-r2111-20261205    gcc-8.5.0  cocci
xtensa               randconfig-r2304-20261205    gcc-8.5.0  sparse
xtensa               randconfig-r2306-20261205    gcc-11.5.0 sparse
xtensa               randconfig-r2310-20261205    gcc-11.5.0 sparse
xtensa                          virt_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
