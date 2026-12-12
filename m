Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111793;
	b=FBRhP5fLKm1VAs/QuhnV6/fuG2tlUJRBVIZqTxgpUkwfWXhZ+QELYH/EU213wkcWdy8S
	 JOSg4MVSvLd7xuPnfz+8GBFTjHmiciiA5vbyz6uvHgjWJkSX7XbX45XXgVIqWxRIm9pFk
	 RV4NCujWXyYvSDn7tEPQVy0zj+r45VeoSnCMlh44oUQbFZzpLcZdqhzP4b/5qwllgX6va
	 TWTKqQhUy5F1a/XALDtTGvhdO78PwvffccPWYElWQlT5KYIhX4QfNjXIPWI35Y9/ExKEh
	 q220aS81hZRKrrWjsRWcDGmAzZ7+8BSMiCiRJl0LM4XAF2D7yZh63VksRD4G25HRNUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111793;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Rh22DVtgFfa2bSAbr2VI2arU22Ik9Gb0LTEVjPFDUP0=;
	b=RR4Eias5hCuO7+9Q7jE/GZfi3h85XGBlrsE0Rqt1ouzF3Oaxhbwd55x2GW22D6QiS0Ds
	 EhXtpgBnLRt1lilX5g3Vr5/4XYfQZik9GMx4cn+j89jbxGgAoELCGl4RnY9mvlAyZOTiE
	 9F3tyYWV6JAvBMgXwepRj4rYCpA+tyjPzeWBxJ3gWgzHu93XBJkOs+60A7KreJnlOwaXh
	 gXgcPbAn/9bURT7729kMs9hBC4evTDr4vcJiy1sipdhTY+QKkxoIYVReDx4/NRSi508C6
	 kzRqJtvdd7iAqO1sXikIVyBDFbQtGn+sIbzgHIs8x7VB36lDcbc9/g+tTXVTnJPcTZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y2KTPcIK;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D428606A31A;
	Sat, 12 Dec 2026 21:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D428606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y2KTPcIK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797111791; x=1828647791;
  h=date:from:to:cc:subject:message-id;
  bh=Rh22DVtgFfa2bSAbr2VI2arU22Ik9Gb0LTEVjPFDUP0=;
  b=Y2KTPcIK6r2FQPxGYfI0YOAf+b4e8fEhzxrMXcghDIC3XXhcwWMWLfa4
   ZfrlQ/C14X2HD9v/YJkXVxNj9T9wYMrkcI3wlwgLIqv7AU27W9xlz/EJP
   gLFFNFiDfiVEHf3jAhTxA1ZVa2EOxgm8Nf4WcQ3Xi3jLJPXrey3vGYxXE
   xXs1goRNufr0XEfZDqD8ZC1Mf4Hp3i0CLk7LuoUfcIY1h9hxHCw8SRu4r
   1sHqYIOhydzpI/8uHsWBYGq0zJ6h+eIsChTBs6d6qcsSFPy+RrX3fPOGc
   89UUuJgaRHnNxbMnQ+sgp8r2Bo5ZIMOv0monLAJ3AK1O9su6gceZJL2m9
   g==;
X-CSE-ConnectionGUID: HPA2MBJGTMKmxtbCpflwRg==
X-CSE-MsgGUID: 7my/km5IT0mc6PLYPsDk0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6169651"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6169651"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 13:43:10 -0800
X-CSE-ConnectionGUID: rPo2dvkgRLSnOLMkaBHcAg==
X-CSE-MsgGUID: Feb7gEyoQnaieC/yhVlonw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16241067"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 12 Dec 2026 13:43:09 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcUry-00000000Dh9-3frL;
	Sat, 12 Dec 2026 21:43:06 +0000
Date: Sun, 13 Dec 2026 05:42:33 +0800
From: kernel test robot <lkp@intel.com>
To: "Rafael J. Wysocki" <rjw@rjwysocki.net>
Cc: linux-acpi@vger.kernel.org, linux-pm@vger.kernel.org
Subject: [rafael-pm:bleeding-edge] BUILD SUCCESS
 59fb3340cfcc33cda3be11170d36e5a84f02a568
Message-ID: <20261213054233.jK3pvdgG-lkp@intel.com>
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
branch HEAD: 59fb3340cfcc33cda3be11170d36e5a84f02a568  Merge branch 'acpi-ec' into bleeding-edge

elapsed time: 1543m

configs tested: 618
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261211    gcc-8.5.0
alpha        randconfig-2000-20261212    gcc-8.5.0
alpha        randconfig-2001-20261211    gcc-8.5.0
alpha        randconfig-2001-20261212    gcc-8.5.0
alpha        randconfig-2200-20261211    gcc-8.5.0  smatch
alpha        randconfig-2200-20261212    gcc-10.5.0 smatch
alpha       randconfig-r2104-20261211    gcc-12.5.0 cocci
alpha       randconfig-r2105-20261212    gcc-8.5.0  cocci
alpha       randconfig-r2107-20261212    clang-24   cocci
arc                       allnoconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc                nsim_700_defconfig    clang-17
arc          randconfig-2000-20261211    gcc-8.5.0
arc          randconfig-2000-20261212    gcc-14.4.0
arc          randconfig-2001-20261211    gcc-8.5.0
arc          randconfig-2001-20261212    gcc-14.4.0
arc          randconfig-2002-20261211    gcc-8.5.0
arc          randconfig-2002-20261212    gcc-14.4.0
arc          randconfig-2003-20261211    gcc-8.5.0
arc          randconfig-2003-20261212    gcc-14.4.0
arc          randconfig-2004-20261211    gcc-8.5.0
arc          randconfig-2004-20261212    gcc-14.4.0
arc          randconfig-2005-20261211    gcc-8.5.0
arc          randconfig-2005-20261212    gcc-14.4.0
arc          randconfig-2006-20261211    clang-19
arc          randconfig-2006-20261212    gcc-8.5.0
arc          randconfig-2007-20261211    clang-19
arc          randconfig-2007-20261212    gcc-8.5.0
arc          randconfig-2200-20261212    gcc-8.5.0  smatch
arc         randconfig-r2103-20261212    gcc-9.5.0  cocci
arc         randconfig-r2307-20261212    clang-18   sparse
arc                   tb10x_defconfig    clang-21
arc                vdk_hs38_defconfig    gcc-16.2.0
arm                       allnoconfig    gcc-16.2.0
arm                 bcm2835_defconfig    clang-17
arm                         defconfig    gcc-16.2.0
arm                  exynos_defconfig    clang-17
arm              footbridge_defconfig    clang-17
arm           milbeaut_m10v_defconfig    clang-21
arm                 mv78xx0_defconfig    gcc-16.2.0
arm                   omap1_defconfig    gcc-16.2.0
arm               omap2plus_defconfig    gcc-16.2.0
arm                     pxa_defconfig    gcc-16.2.0
arm          randconfig-2000-20261211    clang-21
arm          randconfig-2000-20261212    gcc-9.5.0
arm          randconfig-2001-20261211    clang-21
arm          randconfig-2001-20261212    gcc-9.5.0
arm          randconfig-2002-20261211    clang-21
arm          randconfig-2002-20261212    gcc-9.5.0
arm          randconfig-2003-20261211    clang-19
arm          randconfig-2003-20261212    gcc-8.5.0
arm          randconfig-2004-20261211    clang-19
arm          randconfig-2004-20261212    gcc-8.5.0
arm          randconfig-2005-20261211    clang-19
arm          randconfig-2005-20261212    gcc-8.5.0
arm          randconfig-2006-20261211    clang-19
arm          randconfig-2006-20261212    gcc-8.5.0
arm          randconfig-2200-20261211    gcc-8.5.0  smatch
arm          randconfig-2200-20261212    clang-17   smatch
arm          randconfig-2200-20261212    clang-24   smatch
arm         randconfig-r2101-20261212    gcc-8.5.0  cocci
arm         randconfig-r2104-20261212    gcc-8.5.0  cocci
arm         randconfig-r2104-20261212    gcc-9.5.0  cocci
arm         randconfig-r2111-20261211    gcc-11.5.0 cocci
arm         randconfig-r2310-20261212    clang-18   sparse
arm                     rpc_defconfig    gcc-16.2.0
arm                 socfpga_defconfig    gcc-16.2.0
arm                   spitz_defconfig    gcc-16.2.0
arm                   u8500_defconfig    clang-17
arm                vexpress_defconfig    clang-21
arm                vexpress_defconfig    gcc-16.2.0
arm64                    alldefconfig    clang-17
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261211    clang-21
arm64        randconfig-2000-20261212    gcc-9.5.0
arm64        randconfig-2001-20261211    clang-21
arm64        randconfig-2001-20261212    gcc-9.5.0
arm64        randconfig-2002-20261211    clang-21
arm64        randconfig-2002-20261212    gcc-9.5.0
arm64        randconfig-2003-20261211    gcc-9.5.0
arm64        randconfig-2003-20261212    gcc-14.4.0
arm64        randconfig-2004-20261211    gcc-9.5.0
arm64        randconfig-2004-20261212    gcc-14.4.0
arm64        randconfig-2005-20261211    gcc-9.5.0
arm64        randconfig-2005-20261212    gcc-14.4.0
arm64        randconfig-2006-20261211    gcc-9.5.0
arm64        randconfig-2006-20261212    gcc-14.4.0
arm64        randconfig-2200-20261212    gcc-8.5.0  smatch
arm64       randconfig-r2100-20261212    gcc-11.5.0 cocci
arm64       randconfig-r2102-20261212    gcc-11.5.0 cocci
arm64       randconfig-r2102-20261212    gcc-9.5.0  cocci
arm64       randconfig-r2108-20261212    gcc-14     cocci
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261211    gcc-11.5.0
csky         randconfig-2000-20261212    gcc-16.2.0
csky         randconfig-2001-20261211    gcc-11.5.0
csky         randconfig-2001-20261212    gcc-16.2.0
csky         randconfig-2002-20261211    gcc-9.5.0
csky         randconfig-2002-20261212    gcc-14.4.0
csky         randconfig-2003-20261211    gcc-9.5.0
csky         randconfig-2003-20261212    gcc-14.4.0
csky         randconfig-2200-20261211    gcc-9.5.0  smatch
csky         randconfig-2200-20261212    gcc-10.5.0 smatch
csky        randconfig-r2102-20261212    gcc-10.5.0 cocci
csky        randconfig-r2103-20261211    gcc-12.5.0 cocci
csky        randconfig-r2105-20261211    gcc-12.5.0 cocci
csky        randconfig-r2107-20261212    gcc-14     cocci
csky        randconfig-r2108-20261212    gcc-11.5.0 cocci
csky        randconfig-r2109-20261212    gcc-15.3.0 cocci
csky        randconfig-r2305-20261212    gcc-11.5.0 sparse
csky        randconfig-r2308-20261212    gcc-16.2.0 sparse
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261211    gcc-11.5.0
hexagon      randconfig-2000-20261212    gcc-16.2.0
hexagon      randconfig-2001-20261211    gcc-11.5.0
hexagon      randconfig-2001-20261212    gcc-16.2.0
hexagon      randconfig-2002-20261211    clang-24
hexagon      randconfig-2002-20261212    clang-24
hexagon      randconfig-2003-20261211    clang-24
hexagon      randconfig-2003-20261212    clang-24
hexagon      randconfig-2200-20261211    clang-20   smatch
hexagon      randconfig-2200-20261212    clang-17   smatch
hexagon      randconfig-2200-20261212    clang-24   smatch
hexagon     randconfig-r2101-20261212    clang-24   cocci
hexagon     randconfig-r2103-20261212    gcc-8.5.0  cocci
hexagon     randconfig-r2106-20261212    gcc-11.5.0 cocci
hexagon     randconfig-r2109-20261212    gcc-14     cocci
hexagon     randconfig-r2300-20261212    clang-24   sparse
hexagon     randconfig-r2308-20261212    gcc-8.5.0  sparse
hexagon     randconfig-r2311-20261212    clang-18   sparse
i386                      allnoconfig    gcc-16.2.0
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261211    clang-22
i386         randconfig-2000-20261212    clang-22
i386         randconfig-2000-20261212    clang-23
i386         randconfig-2001-20261211    clang-22
i386         randconfig-2001-20261212    clang-22
i386         randconfig-2001-20261212    clang-23
i386         randconfig-2002-20261211    clang-22
i386         randconfig-2002-20261212    clang-22
i386         randconfig-2002-20261212    clang-23
i386         randconfig-2003-20261211    clang-22
i386         randconfig-2003-20261212    clang-22
i386         randconfig-2003-20261212    clang-23
i386         randconfig-2004-20261211    clang-22
i386         randconfig-2004-20261212    clang-22
i386         randconfig-2004-20261212    clang-23
i386         randconfig-2005-20261211    clang-22
i386         randconfig-2005-20261212    clang-22
i386         randconfig-2005-20261212    clang-23
i386         randconfig-2006-20261211    gcc-14
i386         randconfig-2006-20261212    clang-22
i386         randconfig-2006-20261212    clang-23
i386         randconfig-2007-20261211    gcc-14
i386         randconfig-2007-20261212    clang-22
i386         randconfig-2007-20261212    clang-23
i386         randconfig-2008-20261211    gcc-14
i386         randconfig-2008-20261212    clang-22
i386         randconfig-2008-20261212    clang-23
i386         randconfig-2009-20261211    gcc-14
i386         randconfig-2009-20261212    clang-22
i386         randconfig-2009-20261212    clang-23
i386         randconfig-2010-20261211    gcc-14
i386         randconfig-2010-20261212    clang-22
i386         randconfig-2010-20261212    clang-23
i386         randconfig-2011-20261211    gcc-14
i386         randconfig-2011-20261212    clang-22
i386         randconfig-2011-20261212    clang-23
i386         randconfig-2012-20261211    gcc-14
i386         randconfig-2012-20261212    clang-22
i386         randconfig-2012-20261212    clang-23
i386         randconfig-2100-20261211    clang-22   cocci
i386         randconfig-2100-20261212    clang-22   cocci
i386         randconfig-2100-20261212    clang-23   cocci
i386         randconfig-2101-20261211    clang-22   cocci
i386         randconfig-2101-20261212    clang-22   cocci
i386         randconfig-2101-20261212    clang-23   cocci
i386         randconfig-2102-20261211    clang-22   cocci
i386         randconfig-2102-20261212    clang-22   cocci
i386         randconfig-2102-20261212    clang-23   cocci
i386         randconfig-2103-20261211    clang-22   cocci
i386         randconfig-2103-20261212    clang-22   cocci
i386         randconfig-2103-20261212    clang-23   cocci
i386         randconfig-2104-20261211    clang-22   cocci
i386         randconfig-2104-20261212    clang-22   cocci
i386         randconfig-2104-20261212    clang-23   cocci
i386         randconfig-2105-20261211    clang-22   cocci
i386         randconfig-2105-20261212    clang-22   cocci
i386         randconfig-2105-20261212    clang-23   cocci
i386         randconfig-2200-20261211    clang-22   smatch
i386         randconfig-2200-20261212    gcc-14     smatch
i386         randconfig-2300-20261211    gcc-14     sparse
i386         randconfig-2300-20261212    clang-22   sparse
i386         randconfig-2301-20261211    gcc-14     sparse
i386         randconfig-2301-20261212    clang-22   sparse
i386         randconfig-2302-20261211    gcc-14     sparse
i386         randconfig-2302-20261212    clang-22   sparse
i386        randconfig-r2103-20261212    gcc-11.5.0 cocci
i386        randconfig-r2105-20261212    gcc-11.5.0 cocci
i386        randconfig-r2110-20261212    gcc-14     cocci
i386        randconfig-r2305-20261212    clang-24   sparse
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    clang-24
loongarch    randconfig-2000-20261211    gcc-9.5.0
loongarch    randconfig-2000-20261212    gcc-10.5.0
loongarch    randconfig-2001-20261211    gcc-9.5.0
loongarch    randconfig-2001-20261212    gcc-10.5.0
loongarch    randconfig-2002-20261211    clang-24
loongarch    randconfig-2002-20261212    clang-24
loongarch    randconfig-2003-20261211    clang-24
loongarch    randconfig-2003-20261212    clang-24
loongarch    randconfig-2200-20261211    clang-21   smatch
loongarch    randconfig-2200-20261212    clang-24   smatch
loongarch   randconfig-r2102-20261212    clang-24   cocci
loongarch   randconfig-r2106-20261211    gcc-11.5.0 cocci
loongarch   randconfig-r2106-20261212    gcc-15.3.0 cocci
loongarch   randconfig-r2107-20261212    gcc-15.3.0 cocci
loongarch   randconfig-r2109-20261212    clang-24   cocci
loongarch   randconfig-r2111-20261212    gcc-14     cocci
loongarch   randconfig-r2310-20261212    gcc-8.5.0  sparse
m68k                      allnoconfig    gcc-16.2.0
m68k                 amcore_defconfig    gcc-16.2.0
m68k                        defconfig    clang-24
m68k                  hp300_defconfig    gcc-16.2.0
m68k                m5272c3_defconfig    gcc-16.2.0
m68k               m5275evb_defconfig    gcc-16.2.0
m68k               m5329evb_defconfig    clang-17
m68k                    mac_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261211    gcc-8.5.0
m68k         randconfig-2000-20261212    gcc-8.5.0
m68k         randconfig-2001-20261211    gcc-8.5.0
m68k         randconfig-2001-20261212    gcc-8.5.0
m68k         randconfig-2200-20261211    gcc-16.2.0 smatch
m68k         randconfig-2200-20261212    gcc-15.3.0 smatch
m68k        randconfig-r2101-20261212    gcc-10.5.0 cocci
m68k        randconfig-r2101-20261212    gcc-11.5.0 cocci
m68k        randconfig-r2105-20261212    clang-24   cocci
m68k        randconfig-r2111-20261212    gcc-8.5.0  cocci
microblaze                allnoconfig    gcc-16.2.0
microblaze                  defconfig    clang-24
microblaze   randconfig-2000-20261211    gcc-8.5.0
microblaze   randconfig-2000-20261212    gcc-8.5.0
microblaze   randconfig-2001-20261211    gcc-8.5.0
microblaze   randconfig-2001-20261212    gcc-8.5.0
microblaze   randconfig-2200-20261211    gcc-9.5.0  smatch
microblaze   randconfig-2200-20261212    gcc-8.5.0  smatch
microblaze  randconfig-r2100-20261211    gcc-12.5.0 cocci
microblaze  randconfig-r2103-20261212    gcc-10.5.0 cocci
microblaze  randconfig-r2301-20261212    clang-24   sparse
mips                      allnoconfig    gcc-16.2.0
mips             cu1000-neo_defconfig    clang-17
mips             cu1000-neo_defconfig    clang-21
mips                   ip30_defconfig    gcc-16.2.0
mips                   ip32_defconfig    clang-21
mips        malta_qemu_32r6_defconfig    gcc-16.2.0
mips              maltaaprp_defconfig    clang-17
mips            maltaup_xpa_defconfig    gcc-16.2.0
mips                omega2p_defconfig    clang-17
mips         randconfig-2000-20261211    gcc-15.3.0
mips         randconfig-2000-20261212    clang-22
mips         randconfig-2000-20261212    clang-24
mips         randconfig-2001-20261211    gcc-15.3.0
mips         randconfig-2001-20261212    clang-22
mips         randconfig-2001-20261212    clang-24
mips         randconfig-2002-20261211    gcc-15.3.0
mips         randconfig-2002-20261212    clang-22
mips         randconfig-2002-20261212    clang-24
mips         randconfig-2200-20261211    clang-24   smatch
mips         randconfig-2200-20261212    clang-20   smatch
mips        randconfig-r2100-20261212    gcc-10.5.0 cocci
mips        randconfig-r2102-20261212    gcc-8.5.0  cocci
mips        randconfig-r2107-20261212    clang-18   cocci
mips        randconfig-r2110-20261212    gcc-11.5.0 cocci
mips        randconfig-r2110-20261212    gcc-15.3.0 cocci
mips        randconfig-r2110-20261212    gcc-8.5.0  cocci
mips                  rb532_defconfig    clang-21
mips                 rt305x_defconfig    gcc-16.2.0
nios2                 10m50_defconfig    clang-21
nios2                     allnoconfig    clang-24
nios2                       defconfig    clang-24
nios2        randconfig-2000-20261211    gcc-9.5.0
nios2        randconfig-2000-20261212    gcc-10.5.0
nios2        randconfig-2001-20261211    gcc-9.5.0
nios2        randconfig-2001-20261212    gcc-10.5.0
nios2        randconfig-2002-20261211    clang-24
nios2        randconfig-2002-20261212    clang-24
nios2        randconfig-2003-20261211    clang-24
nios2        randconfig-2003-20261212    clang-24
nios2        randconfig-2200-20261211    gcc-8.5.0  smatch
nios2        randconfig-2200-20261212    gcc-10.5.0 smatch
nios2       randconfig-r2107-20261212    gcc-8.5.0  cocci
nios2       randconfig-r2109-20261212    gcc-11.5.0 cocci
nios2       randconfig-r2304-20261212    gcc-9.5.0  sparse
nios2       randconfig-r2305-20261212    gcc-9.5.0  sparse
nios2       randconfig-r2309-20261212    clang-18   sparse
nios2       randconfig-r2311-20261212    gcc-8.5.0  sparse
openrisc                  allnoconfig    clang-24
openrisc           de0_nano_defconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc            or1ksim_defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261211    gcc-15.3.0
openrisc     randconfig-2000-20261212    clang-22
openrisc     randconfig-2000-20261212    clang-24
openrisc     randconfig-2001-20261211    gcc-15.3.0
openrisc     randconfig-2001-20261212    clang-22
openrisc     randconfig-2001-20261212    clang-24
openrisc     randconfig-2002-20261211    gcc-15.3.0
openrisc     randconfig-2002-20261212    clang-22
openrisc     randconfig-2002-20261212    clang-24
openrisc     randconfig-2200-20261211    gcc-9.5.0  smatch
openrisc     randconfig-2200-20261212    gcc-14.4.0 smatch
openrisc    randconfig-r2104-20261212    gcc-10.5.0 cocci
openrisc    randconfig-r2106-20261212    clang-18   cocci
openrisc    randconfig-r2300-20261212    gcc-9.5.0  sparse
openrisc    randconfig-r2302-20261212    gcc-11.5.0 sparse
openrisc    randconfig-r2307-20261212    gcc-8.5.0  sparse
openrisc    randconfig-r2309-20261212    gcc-8.5.0  sparse
parisc                    allnoconfig    clang-24
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261211    gcc-9.5.0
parisc       randconfig-2000-20261212    gcc-10.5.0
parisc       randconfig-2001-20261211    gcc-9.5.0
parisc       randconfig-2001-20261212    gcc-10.5.0
parisc       randconfig-2002-20261211    gcc-10.5.0
parisc       randconfig-2002-20261212    clang-20
parisc       randconfig-2002-20261212    clang-24
parisc       randconfig-2003-20261211    gcc-10.5.0
parisc       randconfig-2003-20261212    clang-20
parisc       randconfig-2003-20261212    clang-24
parisc       randconfig-2200-20261211    gcc-15.3.0 smatch
parisc       randconfig-2200-20261212    gcc-12.5.0 smatch
parisc      randconfig-r2101-20261212    gcc-9.5.0  cocci
parisc      randconfig-r2302-20261212    gcc-9.5.0  sparse
parisc64                    defconfig    clang-24
powerpc            adder875_defconfig    gcc-16.2.0
powerpc                   allnoconfig    clang-24
powerpc         canyonlands_defconfig    gcc-16.2.0
powerpc               eiger_defconfig    gcc-16.2.0
powerpc          iss476-smp_defconfig    gcc-16.2.0
powerpc              mgcoge_defconfig    clang-21
powerpc         mpc837x_rdb_defconfig    gcc-16.2.0
powerpc              pcm030_defconfig    gcc-16.2.0
powerpc              ppc44x_defconfig    clang-17
powerpc              ppc64e_defconfig    clang-17
powerpc      randconfig-2000-20261211    gcc-16.2.0
powerpc      randconfig-2000-20261212    gcc-8.5.0
powerpc      randconfig-2001-20261211    gcc-16.2.0
powerpc      randconfig-2001-20261212    gcc-8.5.0
powerpc      randconfig-2002-20261211    gcc-16.2.0
powerpc      randconfig-2002-20261212    gcc-8.5.0
powerpc      randconfig-2003-20261211    gcc-10.5.0
powerpc      randconfig-2003-20261212    clang-20
powerpc      randconfig-2003-20261212    clang-24
powerpc      randconfig-2004-20261211    gcc-10.5.0
powerpc      randconfig-2004-20261212    clang-20
powerpc      randconfig-2004-20261212    clang-24
powerpc      randconfig-2200-20261211    clang-17   smatch
powerpc     randconfig-r2108-20261212    gcc-8.5.0  cocci
powerpc     randconfig-r2110-20261211    gcc-11.5.0 cocci
powerpc     randconfig-r2307-20261212    gcc-16.2.0 sparse
powerpc     randconfig-r2309-20261212    gcc-16.2.0 sparse
powerpc            sam440ep_defconfig    gcc-16.2.0
powerpc             sequoia_defconfig    gcc-16.2.0
powerpc             tqm8555_defconfig    clang-17
powerpc             tqm8555_defconfig    gcc-16.2.0
powerpc                warp_defconfig    clang-17
powerpc64    randconfig-2000-20261211    gcc-16.2.0
powerpc64    randconfig-2000-20261212    gcc-8.5.0
powerpc64    randconfig-2001-20261211    gcc-16.2.0
powerpc64    randconfig-2001-20261212    gcc-8.5.0
powerpc64    randconfig-2002-20261211    gcc-16.2.0
powerpc64    randconfig-2002-20261212    gcc-8.5.0
powerpc64    randconfig-2003-20261211    gcc-10.5.0
powerpc64    randconfig-2003-20261212    clang-20
powerpc64    randconfig-2003-20261212    clang-24
powerpc64    randconfig-2004-20261211    gcc-10.5.0
powerpc64    randconfig-2004-20261212    clang-20
powerpc64    randconfig-2004-20261212    clang-24
powerpc64    randconfig-2200-20261211    clang-24   smatch
powerpc64    randconfig-2200-20261212    gcc-8.5.0  smatch
powerpc64   randconfig-r2106-20261212    gcc-8.5.0  cocci
powerpc64   randconfig-r2109-20261211    gcc-11.5.0 cocci
powerpc64   randconfig-r2109-20261212    clang-18   cocci
powerpc64   randconfig-r2111-20261212    clang-18   cocci
powerpc64   randconfig-r2111-20261212    clang-24   cocci
powerpc64   randconfig-r2306-20261212    clang-18   sparse
riscv                     allnoconfig    clang-24
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261211    clang-24
riscv        randconfig-2000-20261212    gcc-11.5.0
riscv        randconfig-2001-20261211    clang-24
riscv        randconfig-2001-20261212    gcc-11.5.0
riscv        randconfig-2002-20261211    clang-24
riscv        randconfig-2002-20261212    gcc-11.5.0
riscv        randconfig-2003-20261211    clang-24
riscv        randconfig-2003-20261212    gcc-11.5.0
riscv        randconfig-2004-20261211    clang-24
riscv        randconfig-2004-20261212    gcc-11.5.0
riscv        randconfig-2005-20261211    clang-24
riscv        randconfig-2005-20261212    gcc-11.5.0
riscv        randconfig-2006-20261211    clang-24
riscv        randconfig-2006-20261212    gcc-11.5.0
riscv        randconfig-2007-20261211    clang-24
riscv        randconfig-2007-20261212    gcc-11.5.0
riscv        randconfig-2200-20261212    gcc-15.3.0 smatch
riscv       randconfig-r2101-20261211    gcc-12.5.0 cocci
riscv       randconfig-r2104-20261212    gcc-11.5.0 cocci
riscv       randconfig-r2105-20261212    gcc-10.5.0 cocci
riscv       randconfig-r2106-20261212    clang-24   cocci
riscv       randconfig-r2108-20261211    gcc-11.5.0 cocci
riscv       randconfig-r2304-20261212    clang-24   sparse
riscv       randconfig-r2306-20261212    gcc-16.2.0 sparse
s390                      allnoconfig    clang-24
s390                  debug_defconfig    clang-17
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261211    gcc-14.4.0
s390         randconfig-2000-20261212    gcc-13.5.0
s390         randconfig-2001-20261211    gcc-14.4.0
s390         randconfig-2001-20261212    gcc-13.5.0
s390         randconfig-2002-20261211    gcc-14.4.0
s390         randconfig-2002-20261212    gcc-13.5.0
s390         randconfig-2003-20261211    gcc-14.4.0
s390         randconfig-2003-20261212    gcc-13.5.0
s390         randconfig-2004-20261211    gcc-14.4.0
s390         randconfig-2004-20261212    gcc-13.5.0
s390         randconfig-2005-20261211    gcc-14.4.0
s390         randconfig-2005-20261212    gcc-13.5.0
s390         randconfig-2006-20261211    clang-24
s390         randconfig-2006-20261212    gcc-11.5.0
s390         randconfig-2007-20261211    clang-24
s390         randconfig-2007-20261212    gcc-11.5.0
s390         randconfig-2200-20261211    gcc-8.5.0  smatch
s390         randconfig-2200-20261212    clang-19   smatch
s390        randconfig-r2100-20261212    gcc-9.5.0  cocci
s390        randconfig-r2104-20261212    clang-24   cocci
s390        randconfig-r2107-20261211    gcc-11.5.0 cocci
sh                        allnoconfig    clang-24
sh                          defconfig    gcc-14
sh                  r7785rp_defconfig    gcc-16.2.0
sh           randconfig-2000-20261211    gcc-16.2.0
sh           randconfig-2000-20261212    gcc-16.2.0
sh           randconfig-2001-20261211    gcc-16.2.0
sh           randconfig-2001-20261212    gcc-16.2.0
sh           randconfig-2002-20261211    gcc-16.2.0
sh           randconfig-2002-20261212    gcc-16.2.0
sh           randconfig-2003-20261211    gcc-16.2.0
sh           randconfig-2003-20261212    gcc-16.2.0
sh           randconfig-2004-20261211    gcc-16.2.0
sh           randconfig-2004-20261212    gcc-16.2.0
sh           randconfig-2005-20261211    gcc-16.2.0
sh           randconfig-2005-20261212    gcc-16.2.0
sh           randconfig-2006-20261211    clang-24
sh           randconfig-2006-20261212    gcc-11.5.0
sh           randconfig-2007-20261211    clang-24
sh           randconfig-2007-20261212    gcc-11.5.0
sh           randconfig-2200-20261211    gcc-13.5.0 smatch
sh           randconfig-2200-20261212    gcc-10.5.0 smatch
sh          randconfig-r2108-20261212    clang-18   cocci
sh          randconfig-r2110-20261212    clang-24   cocci
sh          randconfig-r2302-20261212    clang-24   sparse
sh          randconfig-r2303-20261212    gcc-9.5.0  sparse
sh                  sdk7786_defconfig    gcc-16.2.0
sh                   se7619_defconfig    gcc-16.2.0
sh                   se7721_defconfig    gcc-16.2.0
sh             sh7710voipgw_defconfig    gcc-16.2.0
sh          sh7785lcr_32bit_defconfig    clang-17
sh          sh7785lcr_32bit_defconfig    gcc-16.2.0
sh                      ul2_defconfig    gcc-16.2.0
sh                  urquell_defconfig    gcc-16.2.0
sparc                     allnoconfig    clang-24
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261211    clang-24
sparc        randconfig-2000-20261212    gcc-8.5.0
sparc        randconfig-2001-20261211    clang-24
sparc        randconfig-2001-20261212    gcc-8.5.0
sparc        randconfig-2002-20261211    clang-24
sparc        randconfig-2002-20261212    clang-24
sparc        randconfig-2003-20261211    clang-24
sparc        randconfig-2003-20261212    clang-24
sparc        randconfig-2200-20261211    gcc-13.5.0 smatch
sparc        randconfig-2200-20261212    gcc-16.2.0 smatch
sparc       randconfig-r2100-20261212    clang-24   cocci
sparc       randconfig-r2102-20261211    gcc-12.5.0 cocci
sparc       randconfig-r2110-20261212    clang-18   cocci
sparc       randconfig-r2111-20261212    gcc-11.5.0 cocci
sparc       randconfig-r2303-20261212    clang-24   sparse
sparc               sparc64_defconfig    gcc-16.2.0
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261211    clang-24
sparc64      randconfig-2000-20261212    gcc-8.5.0
sparc64      randconfig-2001-20261211    clang-24
sparc64      randconfig-2001-20261212    gcc-8.5.0
sparc64      randconfig-2002-20261211    clang-24
sparc64      randconfig-2002-20261212    clang-24
sparc64      randconfig-2003-20261211    clang-24
sparc64      randconfig-2003-20261212    clang-24
sparc64      randconfig-2200-20261211    gcc-16.2.0 smatch
sparc64      randconfig-2200-20261212    clang-20   smatch
sparc64      randconfig-2200-20261212    clang-24   smatch
sparc64     randconfig-r2300-20261212    gcc-11.5.0 sparse
sparc64     randconfig-r2303-20261212    gcc-11.5.0 sparse
sparc64     randconfig-r2308-20261212    clang-18   sparse
sparc64     randconfig-r2310-20261212    gcc-16.2.0 sparse
um                        allnoconfig    clang-24
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261211    clang-24
um           randconfig-2000-20261212    gcc-8.5.0
um           randconfig-2001-20261211    clang-24
um           randconfig-2001-20261212    gcc-8.5.0
um           randconfig-2002-20261211    clang-24
um           randconfig-2002-20261212    clang-24
um           randconfig-2003-20261211    clang-24
um           randconfig-2003-20261212    clang-24
um           randconfig-2200-20261211    gcc-14     smatch
um           randconfig-2200-20261212    clang-24   smatch
um          randconfig-r2106-20261212    gcc-14     cocci
um          randconfig-r2301-20261212    gcc-9.5.0  sparse
um          randconfig-r2304-20261212    gcc-11.5.0 sparse
um          randconfig-r2306-20261212    gcc-8.5.0  sparse
um                   x86_64_defconfig    gcc-14
um                   x86_64_defconfig    gcc-16.2.0
x86_64                    allnoconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-22
x86_64       randconfig-2000-20261211    gcc-14
x86_64       randconfig-2000-20261212    clang-22
x86_64       randconfig-2000-20261212    clang-23
x86_64       randconfig-2001-20261211    gcc-14
x86_64       randconfig-2001-20261212    clang-22
x86_64       randconfig-2001-20261212    clang-23
x86_64       randconfig-2002-20261211    gcc-14
x86_64       randconfig-2002-20261212    clang-22
x86_64       randconfig-2002-20261212    clang-23
x86_64       randconfig-2003-20261211    gcc-14
x86_64       randconfig-2003-20261212    clang-22
x86_64       randconfig-2003-20261212    clang-23
x86_64       randconfig-2004-20261211    gcc-14
x86_64       randconfig-2004-20261212    clang-22
x86_64       randconfig-2004-20261212    clang-23
x86_64       randconfig-2005-20261211    gcc-14
x86_64       randconfig-2005-20261212    clang-22
x86_64       randconfig-2005-20261212    clang-23
x86_64       randconfig-2006-20261211    clang-22
x86_64       randconfig-2006-20261212    clang-22
x86_64       randconfig-2007-20261211    clang-22
x86_64       randconfig-2007-20261212    clang-22
x86_64       randconfig-2008-20261211    clang-22
x86_64       randconfig-2008-20261212    clang-22
x86_64       randconfig-2009-20261211    clang-22
x86_64       randconfig-2009-20261212    clang-22
x86_64       randconfig-2010-20261211    clang-22
x86_64       randconfig-2010-20261212    clang-22
x86_64       randconfig-2011-20261211    clang-22
x86_64       randconfig-2011-20261212    clang-22
x86_64       randconfig-2100-20261211    gcc-14     cocci
x86_64       randconfig-2100-20261212    clang-22   cocci
x86_64       randconfig-2100-20261212    clang-23   cocci
x86_64       randconfig-2101-20261211    gcc-14     cocci
x86_64       randconfig-2101-20261212    clang-22   cocci
x86_64       randconfig-2101-20261212    clang-23   cocci
x86_64       randconfig-2102-20261211    gcc-14     cocci
x86_64       randconfig-2102-20261212    clang-22   cocci
x86_64       randconfig-2102-20261212    clang-23   cocci
x86_64       randconfig-2103-20261211    gcc-14     cocci
x86_64       randconfig-2103-20261212    clang-22   cocci
x86_64       randconfig-2103-20261212    clang-23   cocci
x86_64       randconfig-2104-20261211    gcc-14     cocci
x86_64       randconfig-2104-20261212    clang-22   cocci
x86_64       randconfig-2104-20261212    clang-23   cocci
x86_64       randconfig-2105-20261211    gcc-14     cocci
x86_64       randconfig-2105-20261212    clang-22   cocci
x86_64       randconfig-2105-20261212    clang-23   cocci
x86_64       randconfig-2200-20261211    gcc-14     smatch
x86_64       randconfig-2200-20261212    clang-22   smatch
x86_64       randconfig-2200-20261212    clang-23   smatch
x86_64       randconfig-2300-20261211    gcc-14     sparse
x86_64       randconfig-2300-20261212    clang-22   sparse
x86_64       randconfig-2301-20261211    gcc-14     sparse
x86_64       randconfig-2301-20261212    clang-22   sparse
x86_64       randconfig-2302-20261211    gcc-14     sparse
x86_64       randconfig-2302-20261212    clang-22   sparse
x86_64      randconfig-r2105-20261212    gcc-9.5.0  cocci
x86_64      randconfig-r2108-20261212    clang-24   cocci
x86_64      randconfig-r2108-20261212    gcc-15.3.0 cocci
x86_64      randconfig-r2109-20261212    gcc-8.5.0  cocci
x86_64      randconfig-r2311-20261212    gcc-16.2.0 sparse
x86_64                       rhel-9.4    clang-22
x86_64                   rhel-9.4-bpf    clang-22
x86_64                   rhel-9.4-bpf    gcc-14
x86_64                  rhel-9.4-func    clang-22
x86_64            rhel-9.4-kselftests    clang-22
x86_64                 rhel-9.4-kunit    clang-22
x86_64                 rhel-9.4-kunit    gcc-14
x86_64                   rhel-9.4-ltp    clang-22
x86_64                   rhel-9.4-ltp    gcc-14
x86_64                  rhel-9.4-rust    clang-22
xtensa                    allnoconfig    clang-24
xtensa               common_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261211    gcc-11.5.0
xtensa       randconfig-2000-20261212    gcc-16.2.0
xtensa       randconfig-2001-20261211    gcc-11.5.0
xtensa       randconfig-2001-20261212    gcc-16.2.0
xtensa       randconfig-2002-20261211    clang-24
xtensa       randconfig-2002-20261212    clang-24
xtensa       randconfig-2003-20261211    clang-24
xtensa       randconfig-2003-20261212    clang-24
xtensa       randconfig-2200-20261212    gcc-8.5.0  smatch
xtensa      randconfig-r2100-20261212    gcc-8.5.0  cocci
xtensa      randconfig-r2103-20261212    clang-24   cocci
xtensa      randconfig-r2107-20261212    gcc-11.5.0 cocci
xtensa      randconfig-r2111-20261212    gcc-15.3.0 cocci
xtensa      randconfig-r2301-20261212    gcc-11.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
