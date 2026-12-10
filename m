Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917165;
	b=ojZATpRZZ5fOPQrys5HsUkPDY4R9Ee74i33IJb9dZpJOVQIalXZGdDvgRm9LKpE93R7b
	 19x9E/dkWX2kAxtBjfGyeFmUyVRSeRZkDFqJB5t1EyUcjVk6zNtnU4ABbQoCHz3GpeyCg
	 nzfK/u6Ipep7avuxaBMO423+3N3zhBy+MCMQHEi2qk4kZDQZGtvZIc1kGufNvoIJr2qju
	 uJm4ilWh3+5yRTuv6zsjikJRrnbrml8eVm0muSn7MvL+2/qDWGIrwZKn1ZhQ9HuxQs73B
	 Sglc8JjYzjRoUzdjEIl3H0FYAkWxXkWrG6+b8FYCLa7g8BOO6lq9sYsCnIBtfSXoZCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917165;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=tr3gNVn2HQ3umkV9D37d2nQOrWn2GWXxEIJXTrdKE1k=;
	b=raS2RYKA2ZaowLmPW6lGDC+IQmUCHjQhFcMm8+gldHzRqB4nkoVMpF6m+tDF/SOSkhw5
	 8Wg6kBNKa00etbpAPYO9MceGBbtnqlAzS8cyAGEAJRn4WypyY7tpuSfOcNliXYVoQFjYN
	 s30H3y31vZqAA9YrIt6Cysv/Sry7kBiRQKal9Xd8RkDFTmmHvjLaRysmRCVMZRha2gPvu
	 krlHt9UNKQZltPGG3zIWKhvYirFBHSUv42KubPrDMa5lJYNLwol7tDe3tzHPl+2dXQkqn
	 lf/9RkR9+u2kpOCQLPA30dvjohAcGUHZ2Eh9Zd6/ti0OxlWzKmQuItat5Cyc7nRbjDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EknrHy7i;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F35606A31A;
	Thu, 10 Dec 2026 15:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F35606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EknrHy7i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917164; x=1828453164;
  h=date:from:to:cc:subject:message-id;
  bh=tr3gNVn2HQ3umkV9D37d2nQOrWn2GWXxEIJXTrdKE1k=;
  b=EknrHy7ibVXQe++D7in0dSluvtdMfMWYmc+Fl95bz8MFMYU9yO4AaAm5
   +guCxV6haDQa+uI9pVkUe15EQThvlYk5ROzNIVNSLhtmsM1yUmwWiR2Pq
   7crCaVTD2TJAYreHaHXLuw598v6pczMglFU7lJ8yo5XL7yJo/7xtr6DfD
   u4QWLq6oVczu1bXYf2O9h3LODiQZQCLCKLRVjNzFs9LV4K9kt0R3C7Ueo
   pVeuCCkPjWrnwRdVw9Cz8k4IXAbN4Gix3B+s9oid1s7Gig2cvCzc5Ua5d
   HAnTfwUleobujMmroFcXwmlnazj+XRV63EGNs247PKSMsI3Jsdtop4ytV
   A==;
X-CSE-ConnectionGUID: EkPVwu34T0iqAZyk+cxS9Q==
X-CSE-MsgGUID: UwCC0xBoS5ywqy7c0pcLuA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5831246"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5831246"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:39:23 -0800
X-CSE-ConnectionGUID: f7e07Ld6RxmzJJ65/c9uFA==
X-CSE-MsgGUID: 7vUuv55FR2GwHa+VRtwsNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15400099"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 10 Dec 2026 07:39:22 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbgEp-000000006UQ-2HlE;
	Thu, 10 Dec 2026 15:39:19 +0000
Date: Thu, 10 Dec 2026 23:38:35 +0800
From: kernel test robot <lkp@intel.com>
To: "Rafael J. Wysocki" <rjw@rjwysocki.net>
Cc: linux-acpi@vger.kernel.org, linux-pm@vger.kernel.org
Subject: [rafael-pm:bleeding-edge] BUILD SUCCESS
 fe5785d9140b616c1d9d76157d316e07938b86fe
Message-ID: <20261210233835.dHM4eQA1-lkp@intel.com>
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
branch HEAD: fe5785d9140b616c1d9d76157d316e07938b86fe  Merge branch 'pm-tools' into linux-next

elapsed time: 1552m

configs tested: 872
configs skipped: 29

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261208    gcc-8.5.0
alpha                 randconfig-2000-20261209    gcc-16.2.0
alpha                 randconfig-2000-20261210    gcc-12.5.0
alpha                 randconfig-2001-20261208    gcc-8.5.0
alpha                 randconfig-2001-20261209    gcc-16.2.0
alpha                 randconfig-2001-20261210    gcc-12.5.0
alpha                 randconfig-2200-20261208    gcc-9.5.0  smatch
alpha                 randconfig-2200-20261209    gcc-8.5.0  smatch
alpha                 randconfig-2200-20261210    gcc-16.2.0 smatch
alpha                randconfig-r2100-20261209    clang-24   cocci
alpha                randconfig-r2104-20261208    gcc-14     cocci
alpha                randconfig-r2107-20261208    clang-24   cocci
alpha                randconfig-r2108-20261209    gcc-14     cocci
alpha                randconfig-r2110-20261209    gcc-14     cocci
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    gcc-16.2.0
arc                           axs101_defconfig    clang-20
arc                           axs103_defconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                         nsim_700_defconfig    gcc-16.2.0
arc                   randconfig-2000-20261208    gcc-8.5.0
arc                   randconfig-2000-20261209    gcc-8.5.0
arc                   randconfig-2000-20261210    gcc-16.2.0
arc                   randconfig-2001-20261208    gcc-8.5.0
arc                   randconfig-2001-20261209    gcc-8.5.0
arc                   randconfig-2001-20261210    gcc-16.2.0
arc                   randconfig-2002-20261208    gcc-8.5.0
arc                   randconfig-2002-20261209    gcc-8.5.0
arc                   randconfig-2002-20261210    gcc-16.2.0
arc                   randconfig-2003-20261208    gcc-8.5.0
arc                   randconfig-2003-20261209    gcc-8.5.0
arc                   randconfig-2003-20261210    gcc-16.2.0
arc                   randconfig-2004-20261208    gcc-8.5.0
arc                   randconfig-2004-20261209    gcc-8.5.0
arc                   randconfig-2004-20261210    gcc-16.2.0
arc                   randconfig-2005-20261208    gcc-8.5.0
arc                   randconfig-2005-20261209    gcc-8.5.0
arc                   randconfig-2005-20261210    gcc-16.2.0
arc                   randconfig-2006-20261208    gcc-15.3.0
arc                   randconfig-2006-20261209    gcc-8.5.0
arc                   randconfig-2006-20261210    gcc-16.2.0
arc                   randconfig-2007-20261208    gcc-15.3.0
arc                   randconfig-2007-20261209    gcc-8.5.0
arc                   randconfig-2007-20261210    gcc-16.2.0
arc                   randconfig-2200-20261209    gcc-8.5.0  smatch
arc                  randconfig-r2104-20261209    gcc-12.5.0 cocci
arc                  randconfig-r2106-20261209    clang-17   cocci
arc                  randconfig-r2108-20261209    gcc-10.5.0 cocci
arc                  randconfig-r2109-20261208    clang-24   cocci
arc                  randconfig-r2300-20261209    gcc-11.5.0 sparse
arc                  randconfig-r2303-20261209    gcc-11.5.0 sparse
arc                  randconfig-r2304-20261208    clang-24   sparse
arc                  randconfig-r2308-20261209    gcc-15.3.0 sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                          assabet_defconfig    gcc-11.5.0
arm                          bcm2835_defconfig    clang-20
arm                                  defconfig    gcc-16.2.0
arm                           ep93xx_defconfig    clang-24
arm                    milbeaut_m10v_defconfig    clang-24
arm                           moxart_defconfig    clang-24
arm                           moxart_defconfig    gcc-16.2.0
arm                              mxs_defconfig    clang-17
arm                            omap1_defconfig    clang-17
arm                        omap2plus_defconfig    gcc-16.2.0
arm                          orion5x_defconfig    gcc-16.2.0
arm                           pxa910_defconfig    gcc-16.2.0
arm                   randconfig-2000-20261208    gcc-15.3.0
arm                   randconfig-2000-20261209    clang-24
arm                   randconfig-2000-20261210    clang-24
arm                   randconfig-2001-20261208    gcc-15.3.0
arm                   randconfig-2001-20261209    clang-24
arm                   randconfig-2001-20261210    clang-24
arm                   randconfig-2002-20261208    gcc-15.3.0
arm                   randconfig-2002-20261209    clang-24
arm                   randconfig-2002-20261210    clang-24
arm                   randconfig-2003-20261208    gcc-15.3.0
arm                   randconfig-2003-20261209    gcc-8.5.0
arm                   randconfig-2003-20261210    gcc-16.2.0
arm                   randconfig-2004-20261208    gcc-15.3.0
arm                   randconfig-2004-20261209    gcc-8.5.0
arm                   randconfig-2004-20261210    gcc-16.2.0
arm                   randconfig-2005-20261208    gcc-15.3.0
arm                   randconfig-2005-20261209    gcc-8.5.0
arm                   randconfig-2005-20261210    gcc-16.2.0
arm                   randconfig-2006-20261208    gcc-15.3.0
arm                   randconfig-2006-20261209    gcc-8.5.0
arm                   randconfig-2006-20261210    gcc-16.2.0
arm                   randconfig-2200-20261208    gcc-8.5.0  smatch
arm                   randconfig-2200-20261209    gcc-10.5.0 smatch
arm                   randconfig-2200-20261210    gcc-14.4.0 smatch
arm                  randconfig-r2108-20261209    clang-17   cocci
arm                  randconfig-r2304-20261209    clang-23   sparse
arm                  randconfig-r2304-20261209    gcc-11.5.0 sparse
arm                              rpc_defconfig    clang-17
arm                           sp7021_defconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261208    gcc-15.3.0
arm64                 randconfig-2000-20261209    clang-24
arm64                 randconfig-2000-20261210    clang-24
arm64                 randconfig-2001-20261208    gcc-15.3.0
arm64                 randconfig-2001-20261209    clang-24
arm64                 randconfig-2001-20261210    clang-24
arm64                 randconfig-2002-20261208    gcc-15.3.0
arm64                 randconfig-2002-20261209    clang-24
arm64                 randconfig-2002-20261210    clang-24
arm64                 randconfig-2003-20261208    gcc-10.5.0
arm64                 randconfig-2003-20261209    gcc-11.5.0
arm64                 randconfig-2003-20261210    gcc-16.2.0
arm64                 randconfig-2004-20261208    gcc-10.5.0
arm64                 randconfig-2004-20261209    gcc-11.5.0
arm64                 randconfig-2004-20261210    gcc-16.2.0
arm64                 randconfig-2005-20261208    gcc-10.5.0
arm64                 randconfig-2005-20261209    gcc-11.5.0
arm64                 randconfig-2005-20261210    gcc-16.2.0
arm64                 randconfig-2006-20261208    gcc-10.5.0
arm64                 randconfig-2006-20261209    gcc-11.5.0
arm64                 randconfig-2006-20261210    gcc-16.2.0
arm64                 randconfig-2200-20261208    gcc-10.5.0 smatch
arm64                 randconfig-2200-20261209    clang-24   smatch
arm64                 randconfig-2200-20261210    gcc-8.5.0  smatch
arm64                randconfig-r2100-20261209    gcc-16.2.0 cocci
arm64                randconfig-r2102-20261208    gcc-14     cocci
arm64                randconfig-r2109-20261209    gcc-15.3.0 cocci
arm64                randconfig-r2110-20261208    clang-24   cocci
arm64                randconfig-r2110-20261209    clang-17   cocci
arm64                randconfig-r2111-20261209    gcc-15.3.0 cocci
arm64                randconfig-r2300-20261209    gcc-11.5.0 sparse
arm64                randconfig-r2301-20261208    clang-24   sparse
arm64                randconfig-r2305-20261209    clang-23   sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261208    clang-24
csky                  randconfig-2000-20261209    clang-24
csky                  randconfig-2000-20261210    gcc-16.2.0
csky                  randconfig-2001-20261208    clang-24
csky                  randconfig-2001-20261209    clang-24
csky                  randconfig-2001-20261210    gcc-16.2.0
csky                  randconfig-2002-20261208    gcc-10.5.0
csky                  randconfig-2002-20261209    gcc-11.5.0
csky                  randconfig-2002-20261210    gcc-16.2.0
csky                  randconfig-2003-20261208    gcc-10.5.0
csky                  randconfig-2003-20261209    gcc-11.5.0
csky                  randconfig-2003-20261210    gcc-16.2.0
csky                  randconfig-2200-20261208    gcc-13.5.0 smatch
csky                  randconfig-2200-20261209    gcc-12.5.0 smatch
csky                 randconfig-r2103-20261209    gcc-16.2.0 cocci
csky                 randconfig-r2104-20261208    gcc-8.5.0  cocci
csky                 randconfig-r2104-20261209    gcc-16.2.0 cocci
csky                 randconfig-r2106-20261208    gcc-10.5.0 cocci
csky                 randconfig-r2106-20261209    gcc-15.3.0 cocci
csky                 randconfig-r2107-20261209    clang-17   cocci
csky                 randconfig-r2107-20261209    gcc-10.5.0 cocci
csky                 randconfig-r2109-20261209    gcc-16.2.0 cocci
csky                 randconfig-r2302-20261209    clang-22   sparse
csky                 randconfig-r2306-20261208    gcc-16.2.0 sparse
csky                 randconfig-r2308-20261208    gcc-16.2.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261208    clang-24
hexagon               randconfig-2000-20261209    clang-24
hexagon               randconfig-2000-20261210    gcc-16.2.0
hexagon               randconfig-2001-20261208    clang-24
hexagon               randconfig-2001-20261209    clang-24
hexagon               randconfig-2001-20261210    gcc-16.2.0
hexagon               randconfig-2002-20261208    gcc-9.5.0
hexagon               randconfig-2002-20261209    gcc-11.5.0
hexagon               randconfig-2002-20261210    clang-24
hexagon               randconfig-2003-20261208    gcc-9.5.0
hexagon               randconfig-2003-20261209    gcc-11.5.0
hexagon               randconfig-2003-20261210    clang-24
hexagon               randconfig-2200-20261208    clang-24   smatch
hexagon               randconfig-2200-20261209    clang-24   smatch
hexagon               randconfig-2200-20261210    clang-17   smatch
hexagon              randconfig-r2101-20261209    clang-24   cocci
hexagon              randconfig-r2102-20261209    gcc-11.5.0 cocci
hexagon              randconfig-r2103-20261209    gcc-11.5.0 cocci
hexagon              randconfig-r2104-20261209    clang-24   cocci
hexagon              randconfig-r2106-20261209    gcc-10.5.0 cocci
hexagon              randconfig-r2111-20261209    gcc-14     cocci
hexagon              randconfig-r2111-20261210    gcc-12.5.0 cocci
hexagon              randconfig-r2300-20261208    clang-24   sparse
hexagon              randconfig-r2302-20261209    clang-23   sparse
hexagon              randconfig-r2304-20261209    gcc-16.2.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261208    gcc-14
i386                  randconfig-2000-20261209    clang-22
i386                  randconfig-2000-20261209    clang-23
i386                  randconfig-2000-20261210    gcc-14
i386                  randconfig-2001-20261208    gcc-14
i386                  randconfig-2001-20261209    clang-22
i386                  randconfig-2001-20261209    clang-23
i386                  randconfig-2001-20261210    gcc-14
i386                  randconfig-2002-20261208    gcc-14
i386                  randconfig-2002-20261209    clang-22
i386                  randconfig-2002-20261209    clang-23
i386                  randconfig-2002-20261210    gcc-14
i386                  randconfig-2003-20261208    gcc-14
i386                  randconfig-2003-20261209    clang-22
i386                  randconfig-2003-20261209    clang-23
i386                  randconfig-2003-20261210    gcc-14
i386                  randconfig-2004-20261208    gcc-14
i386                  randconfig-2004-20261209    clang-22
i386                  randconfig-2004-20261209    clang-23
i386                  randconfig-2004-20261210    gcc-14
i386                  randconfig-2005-20261208    gcc-14
i386                  randconfig-2005-20261209    clang-22
i386                  randconfig-2005-20261209    clang-23
i386                  randconfig-2005-20261210    gcc-14
i386                  randconfig-2006-20261208    gcc-14
i386                  randconfig-2006-20261209    gcc-14
i386                  randconfig-2006-20261210    gcc-14
i386                  randconfig-2007-20261208    gcc-14
i386                  randconfig-2007-20261209    gcc-14
i386                  randconfig-2007-20261210    gcc-14
i386                  randconfig-2008-20261208    gcc-14
i386                  randconfig-2008-20261209    gcc-14
i386                  randconfig-2008-20261210    gcc-14
i386                  randconfig-2009-20261208    gcc-14
i386                  randconfig-2009-20261209    gcc-14
i386                  randconfig-2009-20261210    gcc-14
i386                  randconfig-2010-20261208    gcc-14
i386                  randconfig-2010-20261209    gcc-14
i386                  randconfig-2010-20261210    gcc-14
i386                  randconfig-2011-20261208    gcc-14
i386                  randconfig-2011-20261209    gcc-14
i386                  randconfig-2011-20261210    gcc-14
i386                  randconfig-2012-20261208    gcc-14
i386                  randconfig-2012-20261209    gcc-14
i386                  randconfig-2012-20261210    gcc-14
i386                  randconfig-2100-20261208    clang-22   cocci
i386                  randconfig-2100-20261209    clang-22   cocci
i386                  randconfig-2100-20261209    clang-23   cocci
i386                  randconfig-2101-20261208    clang-22   cocci
i386                  randconfig-2101-20261209    clang-22   cocci
i386                  randconfig-2101-20261209    clang-23   cocci
i386                  randconfig-2102-20261208    clang-22   cocci
i386                  randconfig-2102-20261209    clang-22   cocci
i386                  randconfig-2102-20261209    clang-23   cocci
i386                  randconfig-2103-20261208    clang-22   cocci
i386                  randconfig-2103-20261209    clang-22   cocci
i386                  randconfig-2103-20261209    clang-23   cocci
i386                  randconfig-2104-20261208    clang-22   cocci
i386                  randconfig-2104-20261209    clang-22   cocci
i386                  randconfig-2104-20261209    clang-23   cocci
i386                  randconfig-2105-20261208    clang-22   cocci
i386                  randconfig-2105-20261209    clang-22   cocci
i386                  randconfig-2105-20261209    clang-23   cocci
i386                  randconfig-2200-20261208    clang-22   smatch
i386                  randconfig-2200-20261209    gcc-14     smatch
i386                  randconfig-2200-20261210    gcc-12     smatch
i386                  randconfig-2300-20261208    clang-22   sparse
i386                  randconfig-2300-20261209    clang-22   sparse
i386                  randconfig-2300-20261209    clang-23   sparse
i386                  randconfig-2301-20261208    clang-22   sparse
i386                  randconfig-2301-20261209    clang-22   sparse
i386                  randconfig-2301-20261209    clang-23   sparse
i386                  randconfig-2302-20261208    clang-22   sparse
i386                  randconfig-2302-20261209    clang-22   sparse
i386                  randconfig-2302-20261209    clang-23   sparse
i386                 randconfig-r2102-20261209    gcc-16.2.0 cocci
i386                 randconfig-r2107-20261210    gcc-12.5.0 cocci
i386                 randconfig-r2111-20261208    clang-24   cocci
i386                 randconfig-r2301-20261209    clang-23   sparse
i386                 randconfig-r2304-20261208    clang-24   sparse
i386                 randconfig-r2304-20261209    clang-22   sparse
i386                 randconfig-r2305-20261209    gcc-14     sparse
i386                 randconfig-r2307-20261209    gcc-15.3.0 sparse
i386                 randconfig-r2307-20261209    gcc-8.5.0  sparse
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261208    gcc-16.2.0
loongarch             randconfig-2000-20261209    clang-19
loongarch             randconfig-2000-20261210    gcc-8.5.0
loongarch             randconfig-2001-20261208    gcc-16.2.0
loongarch             randconfig-2001-20261209    clang-19
loongarch             randconfig-2001-20261210    gcc-8.5.0
loongarch             randconfig-2002-20261208    gcc-9.5.0
loongarch             randconfig-2002-20261209    gcc-11.5.0
loongarch             randconfig-2002-20261210    clang-24
loongarch             randconfig-2003-20261208    gcc-9.5.0
loongarch             randconfig-2003-20261209    gcc-11.5.0
loongarch             randconfig-2003-20261210    clang-24
loongarch             randconfig-2200-20261208    clang-21   smatch
loongarch             randconfig-2200-20261209    gcc-15.3.0 smatch
loongarch             randconfig-2200-20261210    gcc-16.2.0 smatch
loongarch            randconfig-r2106-20261209    gcc-16.2.0 cocci
loongarch            randconfig-r2301-20261209    clang-22   sparse
loongarch            randconfig-r2301-20261209    gcc-11.5.0 sparse
loongarch            randconfig-r2303-20261208    clang-24   sparse
loongarch            randconfig-r2305-20261209    gcc-11.5.0 sparse
loongarch            randconfig-r2308-20261208    gcc-13.5.0 sparse
loongarch            randconfig-r2310-20261208    gcc-16.2.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                          apollo_defconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5208evb_defconfig    clang-20
m68k                         m5272c3_defconfig    clang-24
m68k                        m5282evb_defconfig    clang-24
m68k                        m5329evb_defconfig    gcc-16.2.0
m68k                         mvme147_defconfig    gcc-11.5.0
m68k                             q40_defconfig    clang-24
m68k                  randconfig-2000-20261208    gcc-8.5.0
m68k                  randconfig-2000-20261209    gcc-16.2.0
m68k                  randconfig-2000-20261210    gcc-12.5.0
m68k                  randconfig-2001-20261208    gcc-8.5.0
m68k                  randconfig-2001-20261209    gcc-16.2.0
m68k                  randconfig-2001-20261210    gcc-12.5.0
m68k                  randconfig-2200-20261208    gcc-8.5.0  smatch
m68k                  randconfig-2200-20261209    gcc-8.5.0  smatch
m68k                 randconfig-r2101-20261209    gcc-12.5.0 cocci
m68k                 randconfig-r2101-20261209    gcc-16.2.0 cocci
m68k                 randconfig-r2103-20261209    gcc-12.5.0 cocci
m68k                 randconfig-r2301-20261208    clang-24   sparse
m68k                 randconfig-r2301-20261209    gcc-16.2.0 sparse
m68k                 randconfig-r2305-20261209    gcc-16.2.0 sparse
m68k                 randconfig-r2309-20261208    gcc-13.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze                       mmu_defconfig    gcc-16.2.0
microblaze            randconfig-2000-20261208    gcc-8.5.0
microblaze            randconfig-2000-20261209    gcc-16.2.0
microblaze            randconfig-2000-20261210    gcc-12.5.0
microblaze            randconfig-2001-20261208    gcc-8.5.0
microblaze            randconfig-2001-20261209    gcc-16.2.0
microblaze            randconfig-2001-20261210    gcc-12.5.0
microblaze            randconfig-2200-20261208    gcc-9.5.0  smatch
microblaze            randconfig-2200-20261209    gcc-12.5.0 smatch
microblaze            randconfig-2200-20261210    gcc-8.5.0  smatch
microblaze           randconfig-r2103-20261208    gcc-8.5.0  cocci
microblaze           randconfig-r2300-20261209    gcc-16.2.0 sparse
microblaze           randconfig-r2311-20261209    gcc-11.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                           ath79_defconfig    clang-17
mips                          bigsur_defconfig    gcc-16.2.0
mips                            ci20_defconfig    clang-24
mips                            ip28_defconfig    gcc-16.2.0
mips                            ip32_defconfig    clang-20
mips                            jazz_defconfig    clang-17
mips                        lemote2f_defconfig    clang-24
mips                      loongson2k_defconfig    gcc-16.2.0
mips                         maltaup_defconfig    gcc-16.2.0
mips                       pic32mzda_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261208    gcc-15.3.0
mips                  randconfig-2000-20261209    gcc-10.5.0
mips                  randconfig-2000-20261210    gcc-8.5.0
mips                  randconfig-2001-20261208    gcc-15.3.0
mips                  randconfig-2001-20261209    gcc-10.5.0
mips                  randconfig-2001-20261210    gcc-8.5.0
mips                  randconfig-2002-20261208    gcc-15.3.0
mips                  randconfig-2002-20261209    gcc-10.5.0
mips                  randconfig-2002-20261210    gcc-8.5.0
mips                  randconfig-2200-20261208    clang-17   smatch
mips                  randconfig-2200-20261208    clang-24   smatch
mips                  randconfig-2200-20261209    clang-17   smatch
mips                  randconfig-2200-20261210    gcc-8.5.0  smatch
mips                 randconfig-r2102-20261209    clang-22   cocci
mips                 randconfig-r2302-20261209    gcc-14     sparse
mips                 randconfig-r2310-20261209    gcc-8.5.0  sparse
mips                    sb1250_swarm_defconfig    clang-20
mips                         vocore2_defconfig    clang-24
nios2                          3c120_defconfig    clang-24
nios2                             alldefconfig    gcc-11.5.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-19
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261208    gcc-16.2.0
nios2                 randconfig-2000-20261209    clang-19
nios2                 randconfig-2000-20261210    gcc-8.5.0
nios2                 randconfig-2001-20261208    gcc-16.2.0
nios2                 randconfig-2001-20261209    clang-19
nios2                 randconfig-2001-20261210    gcc-8.5.0
nios2                 randconfig-2002-20261208    gcc-9.5.0
nios2                 randconfig-2002-20261209    gcc-11.5.0
nios2                 randconfig-2002-20261210    clang-24
nios2                 randconfig-2003-20261208    gcc-9.5.0
nios2                 randconfig-2003-20261209    gcc-11.5.0
nios2                 randconfig-2003-20261210    clang-24
nios2                 randconfig-2200-20261208    gcc-11.5.0 smatch
nios2                 randconfig-2200-20261209    gcc-8.5.0  smatch
nios2                 randconfig-2200-20261210    gcc-11.5.0 smatch
nios2                randconfig-r2101-20261209    gcc-11.5.0 cocci
nios2                randconfig-r2105-20261208    gcc-8.5.0  cocci
nios2                randconfig-r2105-20261209    gcc-12.5.0 cocci
nios2                randconfig-r2109-20261209    clang-20   cocci
nios2                randconfig-r2109-20261209    gcc-10.5.0 cocci
nios2                randconfig-r2110-20261210    gcc-12.5.0 cocci
nios2                randconfig-r2111-20261209    gcc-10.5.0 cocci
nios2                randconfig-r2309-20261209    gcc-11.5.0 sparse
nios2                randconfig-r2309-20261209    gcc-14     sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-19
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261208    gcc-15.3.0
openrisc              randconfig-2000-20261209    gcc-10.5.0
openrisc              randconfig-2000-20261210    gcc-8.5.0
openrisc              randconfig-2001-20261208    gcc-15.3.0
openrisc              randconfig-2001-20261209    gcc-10.5.0
openrisc              randconfig-2001-20261210    gcc-8.5.0
openrisc              randconfig-2002-20261208    gcc-15.3.0
openrisc              randconfig-2002-20261209    gcc-10.5.0
openrisc              randconfig-2002-20261210    gcc-8.5.0
openrisc              randconfig-2200-20261208    gcc-13.5.0 smatch
openrisc              randconfig-2200-20261209    gcc-12.5.0 smatch
openrisc              randconfig-2200-20261210    gcc-16.2.0 smatch
openrisc             randconfig-r2102-20261209    clang-17   cocci
openrisc             randconfig-r2104-20261209    clang-22   cocci
openrisc             randconfig-r2105-20261209    clang-17   cocci
openrisc             randconfig-r2306-20261208    gcc-13.5.0 sparse
openrisc             randconfig-r2306-20261209    gcc-14     sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-19
parisc                             allnoconfig    clang-24
parisc                               defconfig    gcc-16.2.0
parisc                 generic-32bit_defconfig    gcc-16.2.0
parisc                randconfig-2000-20261208    gcc-16.2.0
parisc                randconfig-2000-20261209    clang-19
parisc                randconfig-2000-20261210    gcc-8.5.0
parisc                randconfig-2001-20261208    gcc-16.2.0
parisc                randconfig-2001-20261209    clang-19
parisc                randconfig-2001-20261210    gcc-8.5.0
parisc                randconfig-2002-20261208    gcc-13.5.0
parisc                randconfig-2002-20261209    gcc-12.5.0
parisc                randconfig-2002-20261210    gcc-15.3.0
parisc                randconfig-2003-20261208    gcc-13.5.0
parisc                randconfig-2003-20261209    gcc-12.5.0
parisc                randconfig-2003-20261210    gcc-15.3.0
parisc                randconfig-2200-20261208    gcc-8.5.0  smatch
parisc                randconfig-2200-20261209    gcc-8.5.0  smatch
parisc                randconfig-2200-20261210    gcc-8.5.0  smatch
parisc               randconfig-r2100-20261209    gcc-11.5.0 cocci
parisc               randconfig-r2302-20261209    gcc-16.2.0 sparse
parisc               randconfig-r2304-20261209    gcc-11.5.0 sparse
parisc               randconfig-r2307-20261209    gcc-14     sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-19
powerpc                            allnoconfig    clang-24
powerpc                     amigaone_defconfig    clang-20
powerpc                      asp8347_defconfig    clang-24
powerpc                       cm5200_defconfig    clang-24
powerpc                         icon_defconfig    gcc-11.5.0
powerpc                      ksi8560_defconfig    gcc-16.2.0
powerpc                    lite5200b_defconfig    clang-17
powerpc                    microwatt_defconfig    clang-20
powerpc                      mpc512x_defconfig    clang-24
powerpc                       ppc6xx_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261208    clang-24
powerpc               randconfig-2000-20261209    gcc-13.5.0
powerpc               randconfig-2000-20261210    gcc-10.5.0
powerpc               randconfig-2001-20261208    clang-24
powerpc               randconfig-2001-20261209    gcc-13.5.0
powerpc               randconfig-2001-20261210    gcc-10.5.0
powerpc               randconfig-2002-20261208    clang-24
powerpc               randconfig-2002-20261209    gcc-13.5.0
powerpc               randconfig-2002-20261210    gcc-10.5.0
powerpc               randconfig-2003-20261208    gcc-13.5.0
powerpc               randconfig-2003-20261209    gcc-12.5.0
powerpc               randconfig-2003-20261210    gcc-15.3.0
powerpc               randconfig-2004-20261208    gcc-13.5.0
powerpc               randconfig-2004-20261209    gcc-12.5.0
powerpc               randconfig-2004-20261210    gcc-15.3.0
powerpc               randconfig-2200-20261208    gcc-12.5.0 smatch
powerpc               randconfig-2200-20261209    gcc-9.5.0  smatch
powerpc               randconfig-2200-20261210    clang-17   smatch
powerpc              randconfig-r2101-20261208    gcc-8.5.0  cocci
powerpc              randconfig-r2104-20261209    clang-17   cocci
powerpc              randconfig-r2107-20261209    clang-20   cocci
powerpc              randconfig-r2107-20261209    gcc-16.2.0 cocci
powerpc              randconfig-r2108-20261208    clang-24   cocci
powerpc              randconfig-r2108-20261209    clang-20   cocci
powerpc              randconfig-r2109-20261209    clang-17   cocci
powerpc              randconfig-r2307-20261208    gcc-13.5.0 sparse
powerpc              randconfig-r2308-20261209    gcc-8.5.0  sparse
powerpc              randconfig-r2311-20261208    gcc-13.5.0 sparse
powerpc              randconfig-r2311-20261209    gcc-14     sparse
powerpc              randconfig-r2311-20261209    gcc-15.3.0 sparse
powerpc                      skiroot_defconfig    clang-20
powerpc                   storcenter_defconfig    clang-24
powerpc                       tqm8xx_defconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261208    clang-24
powerpc64             randconfig-2000-20261209    gcc-13.5.0
powerpc64             randconfig-2000-20261210    gcc-10.5.0
powerpc64             randconfig-2001-20261208    clang-24
powerpc64             randconfig-2001-20261209    gcc-13.5.0
powerpc64             randconfig-2001-20261210    gcc-10.5.0
powerpc64             randconfig-2002-20261208    clang-24
powerpc64             randconfig-2002-20261209    gcc-13.5.0
powerpc64             randconfig-2002-20261210    gcc-10.5.0
powerpc64             randconfig-2003-20261208    gcc-13.5.0
powerpc64             randconfig-2003-20261209    gcc-12.5.0
powerpc64             randconfig-2003-20261210    gcc-15.3.0
powerpc64             randconfig-2004-20261208    gcc-13.5.0
powerpc64             randconfig-2004-20261209    gcc-12.5.0
powerpc64             randconfig-2004-20261210    gcc-15.3.0
powerpc64             randconfig-2200-20261208    gcc-10.5.0 smatch
powerpc64             randconfig-2200-20261209    clang-22   smatch
powerpc64             randconfig-2200-20261209    clang-24   smatch
powerpc64             randconfig-2200-20261210    gcc-11.5.0 smatch
powerpc64            randconfig-r2100-20261208    gcc-8.5.0  cocci
powerpc64            randconfig-r2101-20261208    gcc-14     cocci
powerpc64            randconfig-r2103-20261209    clang-24   cocci
powerpc64            randconfig-r2305-20261208    clang-24   sparse
powerpc64            randconfig-r2311-20261209    gcc-8.5.0  sparse
riscv                              allnoconfig    clang-19
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261208    clang-24
riscv                 randconfig-2000-20261209    clang-24
riscv                 randconfig-2000-20261210    gcc-13.5.0
riscv                 randconfig-2001-20261208    clang-24
riscv                 randconfig-2001-20261209    clang-24
riscv                 randconfig-2001-20261210    gcc-13.5.0
riscv                 randconfig-2002-20261208    clang-24
riscv                 randconfig-2002-20261209    clang-24
riscv                 randconfig-2002-20261210    gcc-13.5.0
riscv                 randconfig-2003-20261208    clang-24
riscv                 randconfig-2003-20261209    clang-24
riscv                 randconfig-2003-20261210    gcc-13.5.0
riscv                 randconfig-2004-20261208    clang-24
riscv                 randconfig-2004-20261209    clang-24
riscv                 randconfig-2004-20261210    gcc-13.5.0
riscv                 randconfig-2005-20261208    clang-24
riscv                 randconfig-2005-20261209    clang-24
riscv                 randconfig-2005-20261210    gcc-13.5.0
riscv                 randconfig-2006-20261208    gcc-11.5.0
riscv                 randconfig-2006-20261209    gcc-16.2.0
riscv                 randconfig-2006-20261210    clang-24
riscv                 randconfig-2007-20261208    gcc-11.5.0
riscv                 randconfig-2007-20261209    gcc-16.2.0
riscv                 randconfig-2007-20261210    clang-24
riscv                 randconfig-2200-20261208    gcc-12.5.0 smatch
riscv                 randconfig-2200-20261209    clang-17   smatch
riscv                 randconfig-2200-20261209    clang-24   smatch
riscv                 randconfig-2200-20261210    clang-24   smatch
riscv                randconfig-r2100-20261209    clang-17   cocci
riscv                randconfig-r2101-20261209    clang-17   cocci
riscv                randconfig-r2102-20261209    gcc-12.5.0 cocci
riscv                randconfig-r2106-20261210    gcc-12.5.0 cocci
riscv                randconfig-r2107-20261208    gcc-10.5.0 cocci
riscv                randconfig-r2110-20261209    gcc-15.3.0 cocci
riscv                randconfig-r2111-20261208    gcc-10.5.0 cocci
riscv                randconfig-r2300-20261209    gcc-14     sparse
riscv                randconfig-r2302-20261208    clang-24   sparse
riscv                randconfig-r2310-20261208    gcc-13.5.0 sparse
s390                               allnoconfig    clang-19
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261208    clang-17
s390                  randconfig-2000-20261209    gcc-13.5.0
s390                  randconfig-2000-20261210    gcc-11.5.0
s390                  randconfig-2001-20261208    clang-17
s390                  randconfig-2001-20261209    gcc-13.5.0
s390                  randconfig-2001-20261210    gcc-11.5.0
s390                  randconfig-2002-20261208    clang-17
s390                  randconfig-2002-20261209    gcc-13.5.0
s390                  randconfig-2002-20261210    gcc-11.5.0
s390                  randconfig-2003-20261208    clang-17
s390                  randconfig-2003-20261209    gcc-13.5.0
s390                  randconfig-2003-20261210    gcc-11.5.0
s390                  randconfig-2004-20261208    clang-17
s390                  randconfig-2004-20261209    gcc-13.5.0
s390                  randconfig-2004-20261210    gcc-11.5.0
s390                  randconfig-2005-20261208    clang-17
s390                  randconfig-2005-20261209    gcc-13.5.0
s390                  randconfig-2005-20261210    gcc-11.5.0
s390                  randconfig-2006-20261208    gcc-11.5.0
s390                  randconfig-2006-20261209    gcc-16.2.0
s390                  randconfig-2006-20261210    clang-24
s390                  randconfig-2007-20261208    gcc-11.5.0
s390                  randconfig-2007-20261209    gcc-16.2.0
s390                  randconfig-2007-20261210    clang-24
s390                  randconfig-2200-20261208    clang-17   smatch
s390                  randconfig-2200-20261208    clang-24   smatch
s390                  randconfig-2200-20261209    clang-24   smatch
s390                  randconfig-2200-20261210    clang-18   smatch
s390                 randconfig-r2103-20261208    gcc-14     cocci
s390                 randconfig-r2103-20261209    clang-22   cocci
s390                 randconfig-r2105-20261209    clang-22   cocci
s390                 randconfig-r2105-20261209    clang-24   cocci
s390                 randconfig-r2106-20261208    clang-24   cocci
s390                 randconfig-r2106-20261209    gcc-14     cocci
s390                 randconfig-r2108-20261208    gcc-10.5.0 cocci
s390                 randconfig-r2303-20261209    gcc-11.5.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-19
sh                                 allnoconfig    clang-24
sh                                   defconfig    gcc-14
sh                         dreamcast_defconfig    gcc-16.2.0
sh                             migor_defconfig    gcc-16.2.0
sh                    randconfig-2000-20261208    gcc-11.5.0
sh                    randconfig-2000-20261209    gcc-14.4.0
sh                    randconfig-2000-20261210    gcc-10.5.0
sh                    randconfig-2001-20261208    gcc-11.5.0
sh                    randconfig-2001-20261209    gcc-14.4.0
sh                    randconfig-2001-20261210    gcc-10.5.0
sh                    randconfig-2002-20261208    gcc-11.5.0
sh                    randconfig-2002-20261209    gcc-14.4.0
sh                    randconfig-2002-20261210    gcc-10.5.0
sh                    randconfig-2003-20261208    gcc-11.5.0
sh                    randconfig-2003-20261209    gcc-14.4.0
sh                    randconfig-2003-20261210    gcc-10.5.0
sh                    randconfig-2004-20261208    gcc-11.5.0
sh                    randconfig-2004-20261209    gcc-14.4.0
sh                    randconfig-2004-20261210    gcc-10.5.0
sh                    randconfig-2005-20261208    gcc-11.5.0
sh                    randconfig-2005-20261209    gcc-14.4.0
sh                    randconfig-2005-20261210    gcc-10.5.0
sh                    randconfig-2006-20261208    gcc-11.5.0
sh                    randconfig-2006-20261209    gcc-16.2.0
sh                    randconfig-2006-20261210    clang-24
sh                    randconfig-2007-20261208    gcc-11.5.0
sh                    randconfig-2007-20261209    gcc-16.2.0
sh                    randconfig-2007-20261210    clang-24
sh                    randconfig-2200-20261208    gcc-13.5.0 smatch
sh                    randconfig-2200-20261209    gcc-12.5.0 smatch
sh                    randconfig-2200-20261210    gcc-16.2.0 smatch
sh                   randconfig-r2106-20261209    clang-20   cocci
sh                   randconfig-r2108-20261209    gcc-15.3.0 cocci
sh                   randconfig-r2109-20261210    gcc-12.5.0 cocci
sh                   randconfig-r2111-20261209    gcc-16.2.0 cocci
sh                           rsk7264_defconfig    clang-24
sh                           sdk7780_defconfig    clang-24
sh                           sdk7786_defconfig    clang-24
sh                            se7206_defconfig    gcc-11.5.0
sh                            se7343_defconfig    gcc-11.5.0
sh                            se7343_defconfig    gcc-16.2.0
sh                            se7721_defconfig    clang-24
sh                            se7722_defconfig    gcc-16.2.0
sh                            se7724_defconfig    clang-17
sh                            se7751_defconfig    gcc-16.2.0
sh                      sh7710voipgw_defconfig    gcc-16.2.0
sh                    sh7724_generic_defconfig    clang-24
sparc                             alldefconfig    clang-17
sparc                              allnoconfig    clang-19
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261208    clang-17
sparc                 randconfig-2000-20261209    gcc-14
sparc                 randconfig-2000-20261210    gcc-11.5.0
sparc                 randconfig-2001-20261208    clang-17
sparc                 randconfig-2001-20261209    gcc-14
sparc                 randconfig-2001-20261210    gcc-11.5.0
sparc                 randconfig-2002-20261208    gcc-11.5.0
sparc                 randconfig-2002-20261209    gcc-10.5.0
sparc                 randconfig-2002-20261210    clang-17
sparc                 randconfig-2003-20261208    gcc-11.5.0
sparc                 randconfig-2003-20261209    gcc-10.5.0
sparc                 randconfig-2003-20261210    clang-17
sparc                 randconfig-2200-20261208    gcc-16.2.0 smatch
sparc                 randconfig-2200-20261209    gcc-8.5.0  smatch
sparc                 randconfig-2200-20261210    gcc-12.5.0 smatch
sparc                randconfig-r2110-20261208    gcc-10.5.0 cocci
sparc                randconfig-r2301-20261209    gcc-11.5.0 sparse
sparc                randconfig-r2310-20261209    gcc-15.3.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261208    clang-17
sparc64               randconfig-2000-20261209    gcc-14
sparc64               randconfig-2000-20261210    gcc-11.5.0
sparc64               randconfig-2001-20261208    clang-17
sparc64               randconfig-2001-20261209    gcc-14
sparc64               randconfig-2001-20261210    gcc-11.5.0
sparc64               randconfig-2002-20261208    gcc-11.5.0
sparc64               randconfig-2002-20261209    gcc-10.5.0
sparc64               randconfig-2002-20261210    clang-17
sparc64               randconfig-2003-20261208    gcc-11.5.0
sparc64               randconfig-2003-20261209    gcc-10.5.0
sparc64               randconfig-2003-20261210    clang-17
sparc64               randconfig-2200-20261208    clang-24   smatch
sparc64               randconfig-2200-20261209    clang-20   smatch
sparc64               randconfig-2200-20261210    clang-24   smatch
sparc64              randconfig-r2100-20261209    gcc-12.5.0 cocci
sparc64              randconfig-r2102-20261208    gcc-8.5.0  cocci
sparc64              randconfig-r2107-20261209    gcc-15.3.0 cocci
sparc64              randconfig-r2108-20261209    gcc-16.2.0 cocci
sparc64              randconfig-r2109-20261208    gcc-10.5.0 cocci
sparc64              randconfig-r2110-20261209    clang-20   cocci
sparc64              randconfig-r2300-20261208    clang-24   sparse
sparc64              randconfig-r2304-20261209    gcc-14     sparse
sparc64              randconfig-r2305-20261208    clang-24   sparse
sparc64              randconfig-r2306-20261209    gcc-15.3.0 sparse
sparc64              randconfig-r2306-20261209    gcc-8.5.0  sparse
um                                 allnoconfig    clang-19
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261208    clang-17
um                    randconfig-2000-20261209    gcc-14
um                    randconfig-2000-20261210    gcc-11.5.0
um                    randconfig-2001-20261208    clang-17
um                    randconfig-2001-20261209    gcc-14
um                    randconfig-2001-20261210    gcc-11.5.0
um                    randconfig-2002-20261208    gcc-11.5.0
um                    randconfig-2002-20261209    gcc-10.5.0
um                    randconfig-2002-20261210    clang-17
um                    randconfig-2003-20261208    gcc-11.5.0
um                    randconfig-2003-20261209    gcc-10.5.0
um                    randconfig-2003-20261210    clang-17
um                    randconfig-2200-20261208    gcc-14     smatch
um                    randconfig-2200-20261209    gcc-14     smatch
um                    randconfig-2200-20261210    clang-24   smatch
um                   randconfig-r2100-20261208    gcc-14     cocci
um                   randconfig-r2102-20261209    clang-24   cocci
um                   randconfig-r2103-20261209    clang-17   cocci
um                   randconfig-r2105-20261209    gcc-11.5.0 cocci
um                   randconfig-r2303-20261209    clang-22   sparse
um                            x86_64_defconfig    gcc-14
x86_64                             allnoconfig    clang-19
x86_64                             allnoconfig    clang-24
x86_64      buildonly-randconfig-1000-20261210    gcc-13
x86_64      buildonly-randconfig-1001-20261210    gcc-13
x86_64      buildonly-randconfig-1002-20261210    gcc-13
x86_64      buildonly-randconfig-1003-20261210    gcc-13
x86_64      buildonly-randconfig-1004-20261210    gcc-13
x86_64      buildonly-randconfig-1005-20261210    gcc-13
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                                   kexec    clang-23
x86_64                randconfig-2000-20261208    clang-22
x86_64                randconfig-2000-20261208    clang-23
x86_64                randconfig-2000-20261209    gcc-14
x86_64                randconfig-2000-20261210    gcc-14
x86_64                randconfig-2001-20261208    clang-22
x86_64                randconfig-2001-20261208    clang-23
x86_64                randconfig-2001-20261209    gcc-14
x86_64                randconfig-2001-20261210    gcc-14
x86_64                randconfig-2002-20261208    clang-22
x86_64                randconfig-2002-20261208    clang-23
x86_64                randconfig-2002-20261209    gcc-14
x86_64                randconfig-2002-20261210    gcc-14
x86_64                randconfig-2003-20261208    clang-22
x86_64                randconfig-2003-20261208    clang-23
x86_64                randconfig-2003-20261209    gcc-14
x86_64                randconfig-2003-20261210    gcc-14
x86_64                randconfig-2004-20261208    clang-22
x86_64                randconfig-2004-20261208    clang-23
x86_64                randconfig-2004-20261209    gcc-14
x86_64                randconfig-2004-20261210    gcc-14
x86_64                randconfig-2005-20261208    clang-22
x86_64                randconfig-2005-20261208    clang-23
x86_64                randconfig-2005-20261209    gcc-14
x86_64                randconfig-2005-20261210    gcc-14
x86_64                randconfig-2006-20261208    clang-22
x86_64                randconfig-2006-20261209    gcc-12
x86_64                randconfig-2006-20261210    clang-22
x86_64                randconfig-2007-20261208    clang-22
x86_64                randconfig-2007-20261209    gcc-12
x86_64                randconfig-2007-20261210    clang-22
x86_64                randconfig-2008-20261208    clang-22
x86_64                randconfig-2008-20261209    gcc-12
x86_64                randconfig-2008-20261210    clang-22
x86_64                randconfig-2009-20261208    clang-22
x86_64                randconfig-2009-20261209    gcc-12
x86_64                randconfig-2009-20261210    clang-22
x86_64                randconfig-2010-20261208    clang-22
x86_64                randconfig-2010-20261209    gcc-12
x86_64                randconfig-2010-20261210    clang-22
x86_64                randconfig-2011-20261208    clang-22
x86_64                randconfig-2011-20261209    gcc-12
x86_64                randconfig-2011-20261210    clang-22
x86_64                randconfig-2100-20261208    gcc-14     cocci
x86_64                randconfig-2100-20261209    gcc-13     cocci
x86_64                randconfig-2100-20261210    clang-22   cocci
x86_64                randconfig-2101-20261208    gcc-14     cocci
x86_64                randconfig-2101-20261209    gcc-13     cocci
x86_64                randconfig-2101-20261210    clang-22   cocci
x86_64                randconfig-2102-20261208    gcc-14     cocci
x86_64                randconfig-2102-20261209    gcc-13     cocci
x86_64                randconfig-2102-20261210    clang-22   cocci
x86_64                randconfig-2103-20261208    gcc-14     cocci
x86_64                randconfig-2103-20261209    gcc-13     cocci
x86_64                randconfig-2103-20261210    clang-22   cocci
x86_64                randconfig-2104-20261208    gcc-14     cocci
x86_64                randconfig-2104-20261209    gcc-13     cocci
x86_64                randconfig-2104-20261210    clang-22   cocci
x86_64                randconfig-2105-20261208    gcc-14     cocci
x86_64                randconfig-2105-20261209    gcc-13     cocci
x86_64                randconfig-2105-20261210    clang-22   cocci
x86_64                randconfig-2200-20261208    gcc-14     smatch
x86_64                randconfig-2200-20261209    gcc-14     smatch
x86_64                randconfig-2200-20261210    gcc-14     smatch
x86_64                randconfig-2300-20261208    clang-22   sparse
x86_64                randconfig-2300-20261209    clang-22   sparse
x86_64                randconfig-2300-20261209    clang-23   sparse
x86_64                randconfig-2301-20261208    clang-22   sparse
x86_64                randconfig-2301-20261209    clang-22   sparse
x86_64                randconfig-2301-20261209    clang-23   sparse
x86_64                randconfig-2302-20261208    clang-22   sparse
x86_64                randconfig-2302-20261209    clang-22   sparse
x86_64                randconfig-2302-20261209    clang-23   sparse
x86_64               randconfig-r2101-20261209    clang-22   cocci
x86_64               randconfig-r2105-20261208    gcc-14     cocci
x86_64               randconfig-r2108-20261210    gcc-12.5.0 cocci
x86_64               randconfig-r2109-20261209    gcc-14     cocci
x86_64               randconfig-r2110-20261209    gcc-10.5.0 cocci
x86_64               randconfig-r2111-20261209    clang-17   cocci
x86_64               randconfig-r2111-20261209    clang-20   cocci
x86_64               randconfig-r2300-20261209    clang-22   sparse
x86_64               randconfig-r2300-20261209    clang-23   sparse
x86_64               randconfig-r2301-20261209    gcc-14     sparse
x86_64               randconfig-r2302-20261208    clang-24   sparse
x86_64               randconfig-r2307-20261209    gcc-8.5.0  sparse
x86_64               randconfig-r2309-20261209    gcc-8.5.0  sparse
x86_64               randconfig-r2310-20261209    gcc-14     sparse
x86_64               randconfig-r2311-20261208    gcc-16.2.0 sparse
x86_64                                rhel-9.4    clang-22
x86_64                                rhel-9.4    clang-23
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    clang-23
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                           rhel-9.4-func    clang-23
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                     rhel-9.4-kselftests    clang-23
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    clang-23
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    clang-23
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-23
xtensa                             allnoconfig    clang-19
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-2000-20261208    clang-24
xtensa                randconfig-2000-20261209    clang-24
xtensa                randconfig-2000-20261210    gcc-16.2.0
xtensa                randconfig-2001-20261208    clang-24
xtensa                randconfig-2001-20261209    clang-24
xtensa                randconfig-2001-20261210    gcc-16.2.0
xtensa                randconfig-2002-20261208    gcc-11.5.0
xtensa                randconfig-2002-20261209    gcc-10.5.0
xtensa                randconfig-2002-20261210    clang-17
xtensa                randconfig-2003-20261208    gcc-11.5.0
xtensa                randconfig-2003-20261209    gcc-10.5.0
xtensa                randconfig-2003-20261210    clang-17
xtensa                randconfig-2200-20261208    gcc-11.5.0 smatch
xtensa                randconfig-2200-20261209    gcc-10.5.0 smatch
xtensa                randconfig-2200-20261210    gcc-8.5.0  smatch
xtensa               randconfig-r2100-20261209    clang-22   cocci
xtensa               randconfig-r2104-20261209    gcc-11.5.0 cocci
xtensa               randconfig-r2105-20261209    gcc-16.2.0 cocci
xtensa               randconfig-r2107-20261209    gcc-14     cocci
xtensa               randconfig-r2110-20261209    gcc-16.2.0 cocci
xtensa               randconfig-r2302-20261209    gcc-11.5.0 sparse
xtensa               randconfig-r2306-20261209    gcc-8.5.0  sparse
xtensa               randconfig-r2308-20261209    gcc-11.5.0 sparse
xtensa               randconfig-r2311-20261209    gcc-8.5.0  sparse
xtensa                     xip_kc705_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
