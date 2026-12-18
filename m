Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575306;
	b=Lxvy8dMC3gVXv24BpR80MumSLK+RQeZi4Tq7BOgOy56b3aLKPLwD/HlV4TpVl9I0+12V
	 MlNzuAnuc+qcM0fmE8cSeLqSkrh5fIPYH8n9dKN5hw0IK0ou1nYsCY8cXQ08YShq6VaqS
	 siojyYQDJrty3yHuX6/SE7G//J4LE+UF0gd8RDN1UZ8uenyDBEQPRZOVabbdBlPBkPPBE
	 DjRGf17MreVmkV3M9WdPSjL8mNjhHgs/qUiYXLFzeF3hTconvu2qzazP3UNxojaTM3D1u
	 ruoBo2i2MDNWavys7ABqUm8vnqHnZolAQErQTRkwteYhwUZ5bNDcFvvb5kGbeV1FVjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575306;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=JblM+ukqiw6IRdvjgrqMN/19/b+GWgEDi/FcXpoMj5o=;
	b=BAuU4QAbdOl/OjYAZbXP4Y9wJI29qCCRiTh21A7cQUOxZbqKq7xxQ5Ord3waxbtggQ1J
	 ob6wGces+d0ChK451TZAzISHbRVIelMoiwedUYULuvuwGa9eR/P5kdVZHltLW4KT8oKta
	 m1GtqKnhU2BYYDXZmrD/jhBTOqhC99D7Od8Rkblt59jZl6tfhmUKUHdFtLzpDsPjVOTP8
	 LMxv9blXzm8vRbeZ/zF+5tPfMLTTj8ALs5J6hUlHYZrPpxA4lYk3ldTK73uNNo3uirWiI
	 eAonJ8IX33KCU+5PK6XGCYSZMRI7tL1L+9wg54E9ms6SRaFvpOwM9uP8tMBSgDDpOdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BtFq8z0j;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B48606A33E;
	Fri, 18 Dec 2026 06:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35B48606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BtFq8z0j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797575306; x=1829111306;
  h=date:from:to:cc:subject:message-id;
  bh=JblM+ukqiw6IRdvjgrqMN/19/b+GWgEDi/FcXpoMj5o=;
  b=BtFq8z0jcf3J3UFIX7sLD/jVWcOWA5lmJqVz9nbhsXpv4JGIPY5CYHT8
   2cIDHVXseWH3BcfG126lpaSZH54CN2ZxDkX/e05u9CNTPAqTJN58RvBmh
   dTkicW1eqCL1JS/zR4A+awjm3fpDU+VCR/Kc2MtWSjDrZxtApaBchcDjp
   AOGayx2n3XaMp+Llq+gPQ9g5YF3kZeLHntspEt8Cv2hz4NNF6Dm0x53PM
   c37iWbz+gl/Ov0fswxxVoF7nXk/Z+LZ0hYgVgqBJcpVPbgeWTAxJcBBG5
   h/sWWYN51tG/vLgxA8d4DRL56vnMODmexDqeuIMhRyYPyv5CWqHOei5nQ
   w==;
X-CSE-ConnectionGUID: kY5BwaIsTlKUJLtabLo3+w==
X-CSE-MsgGUID: tTK/IiIPRje5e7EDvAJuLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6753111"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6753111"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:28:25 -0800
X-CSE-ConnectionGUID: y2hPY4AmTcinjuDfkfryFQ==
X-CSE-MsgGUID: oyd+HmNiQUOm6aiaMy0yKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9440289"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa010.jf.intel.com with ESMTP; 17 Dec 2026 22:28:22 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeRS0-00000000PhJ-3J7y;
	Fri, 18 Dec 2026 06:28:20 +0000
Date: Fri, 18 Dec 2026 14:27:52 +0800
From: kernel test robot <lkp@intel.com>
To: "Rafael J. Wysocki" <rjw@rjwysocki.net>
Cc: linux-acpi@vger.kernel.org, linux-pm@vger.kernel.org
Subject: [rafael-pm:bleeding-edge] BUILD SUCCESS
 7161004595a766697526af856704f9cebad77ff6
Message-ID: <20261218142752.Ws9KQ3YA-lkp@intel.com>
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
branch HEAD: 7161004595a766697526af856704f9cebad77ff6  Merge branch 'thermal-next' into linux-next

elapsed time: 1716m

configs tested: 791
configs skipped: 15

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                        defconfig    gcc-16.2.0
alpha         randconfig-2000-20261216    gcc-10.5.0
alpha         randconfig-2000-20261217    gcc-8.5.0
alpha         randconfig-2000-20261218    gcc-16.2.0
alpha         randconfig-2001-20261216    gcc-10.5.0
alpha         randconfig-2001-20261217    gcc-8.5.0
alpha         randconfig-2001-20261218    gcc-16.2.0
alpha         randconfig-2200-20261216    gcc-14.4.0 smatch
alpha         randconfig-2200-20261217    gcc-15.3.0 smatch
alpha         randconfig-2200-20261218    gcc-12.5.0 smatch
alpha        randconfig-r2104-20261217    clang-23   cocci
alpha        randconfig-r2105-20261216    clang-24   cocci
alpha        randconfig-r2108-20261217    gcc-8.5.0  cocci
alpha        randconfig-r2302-20261216    gcc-11.5.0 sparse
alpha        randconfig-r2304-20261216    clang-24   sparse
alpha        randconfig-r2306-20261217    gcc-8.5.0  sparse
alpha        randconfig-r2309-20261217    gcc-8.5.0  sparse
alpha        randconfig-r2311-20261217    gcc-8.5.0  sparse
arc                   axs103_defconfig    clang-24
arc                          defconfig    gcc-16.2.0
arc           randconfig-2000-20261216    gcc-14.4.0
arc           randconfig-2000-20261217    gcc-11.5.0
arc           randconfig-2000-20261218    gcc-8.5.0
arc           randconfig-2001-20261216    gcc-14.4.0
arc           randconfig-2001-20261217    gcc-11.5.0
arc           randconfig-2001-20261218    gcc-8.5.0
arc           randconfig-2002-20261216    gcc-14.4.0
arc           randconfig-2002-20261217    gcc-11.5.0
arc           randconfig-2002-20261218    gcc-8.5.0
arc           randconfig-2003-20261216    gcc-14.4.0
arc           randconfig-2003-20261217    gcc-11.5.0
arc           randconfig-2003-20261218    gcc-8.5.0
arc           randconfig-2004-20261216    gcc-14.4.0
arc           randconfig-2004-20261217    gcc-11.5.0
arc           randconfig-2004-20261218    gcc-8.5.0
arc           randconfig-2005-20261216    gcc-14.4.0
arc           randconfig-2005-20261217    gcc-11.5.0
arc           randconfig-2005-20261218    gcc-8.5.0
arc           randconfig-2006-20261216    clang-17
arc           randconfig-2006-20261217    clang-24
arc           randconfig-2006-20261218    clang-24
arc           randconfig-2007-20261216    clang-17
arc           randconfig-2007-20261217    clang-24
arc           randconfig-2007-20261218    clang-24
arc           randconfig-2200-20261216    gcc-10.5.0 smatch
arc           randconfig-2200-20261217    gcc-8.5.0  smatch
arc           randconfig-2200-20261218    gcc-12.5.0 smatch
arc          randconfig-r2100-20261216    gcc-8.5.0  cocci
arc          randconfig-r2100-20261218    gcc-13.5.0 cocci
arc          randconfig-r2101-20261216    gcc-8.5.0  cocci
arc          randconfig-r2104-20261216    clang-24   cocci
arc          randconfig-r2106-20261217    gcc-16.2.0 cocci
arc          randconfig-r2109-20261216    clang-24   cocci
arc          randconfig-r2301-20261217    gcc-16.2.0 sparse
arc          randconfig-r2303-20261217    gcc-16.2.0 sparse
arc          randconfig-r2306-20261217    gcc-12.5.0 sparse
arc          randconfig-r2311-20261216    gcc-8.5.0  sparse
arc                    tb10x_defconfig    gcc-16.2.0
arm                          defconfig    gcc-16.2.0
arm                   exynos_defconfig    gcc-16.2.0
arm                     hisi_defconfig    clang-24
arm               integrator_defconfig    clang-24
arm               jornada720_defconfig    clang-24
arm            milbeaut_m10v_defconfig    gcc-16.2.0
arm                 mvebu_v5_defconfig    clang-17
arm                 mvebu_v7_defconfig    gcc-16.2.0
arm                  nhk8815_defconfig    clang-24
arm                   pxa910_defconfig    gcc-16.2.0
arm                      pxa_defconfig    gcc-16.2.0
arm           randconfig-2000-20261216    gcc-8.5.0
arm           randconfig-2000-20261217    clang-17
arm           randconfig-2000-20261218    clang-18
arm           randconfig-2001-20261216    gcc-8.5.0
arm           randconfig-2001-20261217    clang-17
arm           randconfig-2001-20261218    clang-18
arm           randconfig-2002-20261216    gcc-8.5.0
arm           randconfig-2002-20261217    clang-17
arm           randconfig-2002-20261218    clang-18
arm           randconfig-2003-20261216    clang-17
arm           randconfig-2003-20261217    clang-24
arm           randconfig-2003-20261218    clang-24
arm           randconfig-2004-20261216    clang-17
arm           randconfig-2004-20261217    clang-24
arm           randconfig-2004-20261218    clang-24
arm           randconfig-2005-20261216    clang-17
arm           randconfig-2005-20261217    clang-24
arm           randconfig-2005-20261218    clang-24
arm           randconfig-2006-20261216    clang-17
arm           randconfig-2006-20261217    clang-24
arm           randconfig-2006-20261218    clang-24
arm           randconfig-2200-20261216    gcc-16.2.0 smatch
arm           randconfig-2200-20261217    gcc-13.5.0 smatch
arm           randconfig-2200-20261218    gcc-10.5.0 smatch
arm          randconfig-r2101-20261217    clang-23   cocci
arm          randconfig-r2109-20261216    gcc-10.5.0 cocci
arm          randconfig-r2300-20261216    clang-24   sparse
arm          randconfig-r2301-20261216    clang-24   sparse
arm          randconfig-r2301-20261217    clang-24   sparse
arm          randconfig-r2310-20261216    gcc-9.5.0  sparse
arm                      rpc_defconfig    clang-24
arm                  s3c6400_defconfig    clang-17
arm                    sama5_defconfig    clang-24
arm                  socfpga_defconfig    clang-24
arm                spear13xx_defconfig    clang-24
arm                 vexpress_defconfig    clang-24
arm                  wpcm450_defconfig    clang-24
arm                  wpcm450_defconfig    gcc-16.2.0
arm64                        defconfig    gcc-16.2.0
arm64         randconfig-2000-20261216    gcc-8.5.0
arm64         randconfig-2000-20261217    clang-17
arm64         randconfig-2000-20261218    clang-18
arm64         randconfig-2001-20261216    gcc-8.5.0
arm64         randconfig-2001-20261217    clang-17
arm64         randconfig-2001-20261218    clang-18
arm64         randconfig-2002-20261216    gcc-8.5.0
arm64         randconfig-2002-20261217    clang-17
arm64         randconfig-2002-20261218    clang-18
arm64         randconfig-2003-20261216    gcc-14.4.0
arm64         randconfig-2003-20261217    gcc-16.2.0
arm64         randconfig-2003-20261218    gcc-16.2.0
arm64         randconfig-2004-20261216    gcc-14.4.0
arm64         randconfig-2004-20261217    gcc-16.2.0
arm64         randconfig-2004-20261218    gcc-16.2.0
arm64         randconfig-2005-20261216    gcc-14.4.0
arm64         randconfig-2005-20261217    gcc-16.2.0
arm64         randconfig-2005-20261218    gcc-16.2.0
arm64         randconfig-2006-20261216    gcc-14.4.0
arm64         randconfig-2006-20261217    gcc-16.2.0
arm64         randconfig-2006-20261218    gcc-16.2.0
arm64         randconfig-2200-20261216    gcc-13.5.0 smatch
arm64         randconfig-2200-20261217    gcc-12.5.0 smatch
arm64         randconfig-2200-20261218    gcc-11.5.0 smatch
arm64        randconfig-r2100-20261216    gcc-8.5.0  cocci
arm64        randconfig-r2103-20261217    clang-17   cocci
arm64        randconfig-r2105-20261216    gcc-8.5.0  cocci
arm64        randconfig-r2106-20261216    gcc-8.5.0  cocci
arm64        randconfig-r2109-20261218    gcc-8.5.0  cocci
arm64        randconfig-r2111-20261216    gcc-8.5.0  cocci
arm64        randconfig-r2302-20261216    clang-24   sparse
arm64        randconfig-r2302-20261217    clang-24   sparse
arm64        randconfig-r2305-20261217    clang-24   sparse
arm64        randconfig-r2307-20261217    gcc-8.5.0  sparse
arm64        randconfig-r2308-20261216    gcc-9.5.0  sparse
arm64        randconfig-r2309-20261216    gcc-8.5.0  sparse
csky                         defconfig    gcc-16.2.0
csky          randconfig-2000-20261216    gcc-12.5.0
csky          randconfig-2000-20261217    gcc-13.5.0
csky          randconfig-2000-20261218    gcc-16.2.0
csky          randconfig-2001-20261216    gcc-12.5.0
csky          randconfig-2001-20261217    gcc-13.5.0
csky          randconfig-2001-20261218    gcc-16.2.0
csky          randconfig-2002-20261216    gcc-14.4.0
csky          randconfig-2002-20261217    gcc-16.2.0
csky          randconfig-2002-20261218    gcc-16.2.0
csky          randconfig-2003-20261216    gcc-14.4.0
csky          randconfig-2003-20261217    gcc-16.2.0
csky          randconfig-2003-20261218    gcc-16.2.0
csky          randconfig-2200-20261216    gcc-16.2.0 smatch
csky          randconfig-2200-20261217    gcc-11.5.0 smatch
csky          randconfig-2200-20261218    gcc-16.2.0 smatch
csky         randconfig-r2101-20261217    clang-17   cocci
csky         randconfig-r2103-20261216    clang-24   cocci
csky         randconfig-r2104-20261216    gcc-13.5.0 cocci
csky         randconfig-r2107-20261216    gcc-8.5.0  cocci
csky         randconfig-r2108-20261217    clang-23   cocci
csky         randconfig-r2302-20261216    gcc-14.4.0 sparse
csky         randconfig-r2305-20261216    gcc-14.4.0 sparse
csky         randconfig-r2307-20261216    gcc-9.5.0  sparse
csky         randconfig-r2307-20261217    gcc-12.5.0 sparse
csky         randconfig-r2311-20261217    gcc-8.5.0  sparse
hexagon                      defconfig    gcc-16.2.0
hexagon       randconfig-2000-20261216    gcc-12.5.0
hexagon       randconfig-2000-20261217    gcc-13.5.0
hexagon       randconfig-2000-20261218    gcc-16.2.0
hexagon       randconfig-2001-20261216    gcc-12.5.0
hexagon       randconfig-2001-20261217    gcc-13.5.0
hexagon       randconfig-2001-20261218    gcc-16.2.0
hexagon       randconfig-2002-20261216    clang-24
hexagon       randconfig-2002-20261217    clang-24
hexagon       randconfig-2002-20261218    clang-24
hexagon       randconfig-2003-20261216    clang-24
hexagon       randconfig-2003-20261217    clang-24
hexagon       randconfig-2003-20261218    clang-24
hexagon       randconfig-2200-20261216    clang-24   smatch
hexagon       randconfig-2200-20261217    clang-24   smatch
hexagon       randconfig-2200-20261218    clang-24   smatch
hexagon      randconfig-r2100-20261216    clang-24   cocci
hexagon      randconfig-r2102-20261217    gcc-8.5.0  cocci
hexagon      randconfig-r2103-20261216    gcc-8.5.0  cocci
hexagon      randconfig-r2107-20261216    gcc-10.5.0 cocci
hexagon      randconfig-r2107-20261217    gcc-8.5.0  cocci
hexagon      randconfig-r2109-20261217    clang-23   cocci
hexagon      randconfig-r2109-20261217    gcc-8.5.0  cocci
hexagon      randconfig-r2110-20261216    gcc-8.5.0  cocci
hexagon      randconfig-r2306-20261216    gcc-16.2.0 sparse
hexagon      randconfig-r2309-20261216    gcc-9.5.0  sparse
i386                         defconfig    gcc-16.2.0
i386          randconfig-2000-20261216    gcc-14
i386          randconfig-2000-20261217    gcc-14
i386          randconfig-2000-20261218    clang-23
i386          randconfig-2001-20261216    gcc-14
i386          randconfig-2001-20261217    gcc-14
i386          randconfig-2001-20261218    clang-23
i386          randconfig-2002-20261216    gcc-14
i386          randconfig-2002-20261217    gcc-14
i386          randconfig-2002-20261218    clang-23
i386          randconfig-2003-20261216    gcc-14
i386          randconfig-2003-20261217    gcc-14
i386          randconfig-2003-20261218    clang-23
i386          randconfig-2004-20261216    gcc-14
i386          randconfig-2004-20261217    gcc-14
i386          randconfig-2004-20261218    clang-23
i386          randconfig-2005-20261216    gcc-14
i386          randconfig-2005-20261217    gcc-14
i386          randconfig-2005-20261218    clang-23
i386          randconfig-2006-20261216    clang-23
i386          randconfig-2006-20261217    gcc-14
i386          randconfig-2006-20261218    gcc-14
i386          randconfig-2007-20261216    clang-23
i386          randconfig-2007-20261217    gcc-14
i386          randconfig-2007-20261218    gcc-14
i386          randconfig-2008-20261216    clang-23
i386          randconfig-2008-20261217    gcc-14
i386          randconfig-2008-20261218    gcc-14
i386          randconfig-2009-20261216    clang-23
i386          randconfig-2009-20261217    gcc-14
i386          randconfig-2009-20261218    gcc-14
i386          randconfig-2010-20261216    clang-23
i386          randconfig-2010-20261217    gcc-14
i386          randconfig-2010-20261218    gcc-14
i386          randconfig-2011-20261216    clang-23
i386          randconfig-2011-20261217    gcc-14
i386          randconfig-2011-20261218    gcc-14
i386          randconfig-2012-20261216    clang-23
i386          randconfig-2012-20261217    gcc-14
i386          randconfig-2012-20261218    gcc-14
i386          randconfig-2100-20261216    clang-23   cocci
i386          randconfig-2100-20261217    gcc-14     cocci
i386          randconfig-2101-20261216    clang-23   cocci
i386          randconfig-2101-20261217    gcc-14     cocci
i386          randconfig-2102-20261216    clang-23   cocci
i386          randconfig-2102-20261217    gcc-14     cocci
i386          randconfig-2103-20261216    clang-23   cocci
i386          randconfig-2103-20261217    gcc-14     cocci
i386          randconfig-2104-20261216    clang-23   cocci
i386          randconfig-2104-20261217    gcc-14     cocci
i386          randconfig-2105-20261216    clang-23   cocci
i386          randconfig-2105-20261217    gcc-14     cocci
i386          randconfig-2200-20261216    gcc-14     smatch
i386          randconfig-2200-20261217    gcc-14     smatch
i386          randconfig-2200-20261218    gcc-14     smatch
i386          randconfig-2300-20261216    gcc-14     sparse
i386          randconfig-2300-20261217    gcc-14     sparse
i386          randconfig-2301-20261216    gcc-14     sparse
i386          randconfig-2301-20261217    gcc-14     sparse
i386          randconfig-2302-20261216    gcc-14     sparse
i386          randconfig-2302-20261217    gcc-14     sparse
i386         randconfig-r2101-20261217    gcc-8.5.0  cocci
i386         randconfig-r2107-20261217    clang-23   cocci
i386         randconfig-r2110-20261217    gcc-16.2.0 cocci
i386         randconfig-r2301-20261216    clang-23   sparse
i386         randconfig-r2303-20261216    clang-24   sparse
i386         randconfig-r2303-20261217    clang-24   sparse
i386         randconfig-r2306-20261217    gcc-8.5.0  sparse
i386         randconfig-r2308-20261217    gcc-8.5.0  sparse
i386         randconfig-r2310-20261216    gcc-9.5.0  sparse
i386         randconfig-r2310-20261217    gcc-8.5.0  sparse
loongarch                    defconfig    clang-22
loongarch     randconfig-2000-20261216    gcc-10.5.0
loongarch     randconfig-2000-20261217    gcc-8.5.0
loongarch     randconfig-2001-20261216    gcc-10.5.0
loongarch     randconfig-2001-20261217    gcc-8.5.0
loongarch     randconfig-2002-20261216    clang-24
loongarch     randconfig-2002-20261217    clang-24
loongarch     randconfig-2002-20261218    clang-24
loongarch     randconfig-2003-20261216    clang-24
loongarch     randconfig-2003-20261217    clang-24
loongarch     randconfig-2003-20261218    clang-24
loongarch     randconfig-2200-20261216    gcc-13.5.0 smatch
loongarch     randconfig-2200-20261217    gcc-16.2.0 smatch
loongarch     randconfig-2200-20261218    gcc-16.2.0 smatch
loongarch    randconfig-r2103-20261218    gcc-13.5.0 cocci
loongarch    randconfig-r2105-20261217    gcc-8.5.0  cocci
loongarch    randconfig-r2106-20261216    clang-24   cocci
loongarch    randconfig-r2106-20261217    gcc-8.5.0  cocci
loongarch    randconfig-r2108-20261217    clang-23   cocci
loongarch    randconfig-r2109-20261217    gcc-16.2.0 cocci
loongarch    randconfig-r2110-20261216    clang-24   cocci
loongarch    randconfig-r2302-20261217    clang-24   sparse
loongarch    randconfig-r2303-20261216    gcc-11.5.0 sparse
loongarch    randconfig-r2305-20261216    clang-24   sparse
m68k                         defconfig    clang-22
m68k                m5275evb_defconfig    gcc-16.2.0
m68k                 mvme147_defconfig    gcc-16.2.0
m68k                     q40_defconfig    clang-24
m68k          randconfig-2000-20261216    gcc-10.5.0
m68k          randconfig-2000-20261217    gcc-8.5.0
m68k          randconfig-2000-20261218    gcc-16.2.0
m68k          randconfig-2001-20261216    gcc-10.5.0
m68k          randconfig-2001-20261217    gcc-8.5.0
m68k          randconfig-2001-20261218    gcc-16.2.0
m68k          randconfig-2200-20261216    gcc-11.5.0 smatch
m68k          randconfig-2200-20261217    gcc-10.5.0 smatch
m68k          randconfig-2200-20261218    gcc-13.5.0 smatch
m68k         randconfig-r2102-20261216    gcc-14.4.0 cocci
m68k         randconfig-r2105-20261218    gcc-13.5.0 cocci
m68k         randconfig-r2300-20261216    gcc-12.5.0 sparse
m68k         randconfig-r2302-20261217    gcc-16.2.0 sparse
m68k         randconfig-r2305-20261216    gcc-12.5.0 sparse
m68k         randconfig-r2306-20261216    gcc-9.5.0  sparse
m68k                   sun3x_defconfig    gcc-16.2.0
microblaze                   defconfig    clang-22
microblaze               mmu_defconfig    gcc-16.2.0
microblaze    randconfig-2000-20261216    gcc-10.5.0
microblaze    randconfig-2000-20261217    gcc-8.5.0
microblaze    randconfig-2000-20261218    gcc-16.2.0
microblaze    randconfig-2001-20261216    gcc-10.5.0
microblaze    randconfig-2001-20261217    gcc-8.5.0
microblaze    randconfig-2001-20261218    gcc-16.2.0
microblaze    randconfig-2200-20261216    gcc-8.5.0  smatch
microblaze    randconfig-2200-20261217    gcc-15.3.0 smatch
microblaze   randconfig-r2104-20261216    gcc-8.5.0  cocci
microblaze   randconfig-r2106-20261216    gcc-8.5.0  cocci
microblaze   randconfig-r2109-20261217    gcc-8.5.0  cocci
microblaze   randconfig-r2111-20261216    gcc-8.5.0  cocci
microblaze   randconfig-r2300-20261217    clang-24   sparse
microblaze   randconfig-r2302-20261216    gcc-12.5.0 sparse
microblaze   randconfig-r2306-20261216    gcc-8.5.0  sparse
microblaze   randconfig-r2307-20261217    gcc-8.5.0  sparse
microblaze   randconfig-r2310-20261217    gcc-8.5.0  sparse
mips                    ci20_defconfig    clang-24
mips                  cobalt_defconfig    clang-24
mips              cu1830-neo_defconfig    gcc-16.2.0
mips                    gcw0_defconfig    clang-24
mips               loongson3_defconfig    gcc-16.2.0
mips           maltasmvp_eva_defconfig    gcc-16.2.0
mips                    mtx1_defconfig    gcc-16.2.0
mips          randconfig-2000-20261216    clang-24
mips          randconfig-2000-20261217    gcc-9.5.0
mips          randconfig-2000-20261218    clang-24
mips          randconfig-2001-20261216    clang-24
mips          randconfig-2001-20261217    gcc-9.5.0
mips          randconfig-2001-20261218    clang-24
mips          randconfig-2002-20261216    clang-24
mips          randconfig-2002-20261217    gcc-9.5.0
mips          randconfig-2002-20261218    clang-24
mips          randconfig-2200-20261216    clang-23   smatch
mips          randconfig-2200-20261217    clang-24   smatch
mips          randconfig-2200-20261218    clang-21   smatch
mips         randconfig-r2100-20261217    clang-17   cocci
mips         randconfig-r2101-20261216    gcc-13.5.0 cocci
mips         randconfig-r2104-20261216    gcc-8.5.0  cocci
mips         randconfig-r2108-20261216    gcc-10.5.0 cocci
mips         randconfig-r2108-20261216    gcc-8.5.0  cocci
mips         randconfig-r2111-20261217    gcc-8.5.0  cocci
mips         randconfig-r2302-20261216    clang-24   sparse
mips         randconfig-r2305-20261217    clang-24   sparse
mips         randconfig-r2307-20261216    gcc-8.5.0  sparse
mips                    xway_defconfig    clang-24
nios2                  10m50_defconfig    gcc-16.2.0
nios2                        defconfig    clang-22
nios2         randconfig-2000-20261216    gcc-10.5.0
nios2         randconfig-2000-20261217    gcc-8.5.0
nios2         randconfig-2001-20261216    gcc-10.5.0
nios2         randconfig-2001-20261217    gcc-8.5.0
nios2         randconfig-2002-20261216    clang-24
nios2         randconfig-2002-20261217    clang-24
nios2         randconfig-2002-20261218    clang-24
nios2         randconfig-2003-20261216    clang-24
nios2         randconfig-2003-20261217    clang-24
nios2         randconfig-2003-20261218    clang-24
nios2         randconfig-2200-20261216    gcc-8.5.0  smatch
nios2         randconfig-2200-20261217    gcc-8.5.0  smatch
nios2         randconfig-2200-20261218    gcc-8.5.0  smatch
nios2        randconfig-r2102-20261216    gcc-8.5.0  cocci
nios2        randconfig-r2102-20261218    gcc-13.5.0 cocci
nios2        randconfig-r2104-20261217    clang-17   cocci
nios2        randconfig-r2106-20261216    clang-23   cocci
nios2        randconfig-r2107-20261216    clang-23   cocci
nios2        randconfig-r2108-20261217    gcc-8.5.0  cocci
nios2        randconfig-r2301-20261216    gcc-14.4.0 sparse
nios2        randconfig-r2304-20261216    gcc-14.4.0 sparse
nios2        randconfig-r2308-20261216    gcc-8.5.0  sparse
nios2        randconfig-r2309-20261216    gcc-8.5.0  sparse
nios2        randconfig-r2311-20261216    gcc-9.5.0  sparse
openrisc                     defconfig    gcc-16.2.0
openrisc      randconfig-2000-20261216    clang-24
openrisc      randconfig-2000-20261217    gcc-9.5.0
openrisc      randconfig-2000-20261218    clang-24
openrisc      randconfig-2001-20261216    clang-24
openrisc      randconfig-2001-20261217    gcc-9.5.0
openrisc      randconfig-2001-20261218    clang-24
openrisc      randconfig-2002-20261216    clang-24
openrisc      randconfig-2002-20261217    gcc-9.5.0
openrisc      randconfig-2002-20261218    clang-24
openrisc      randconfig-2200-20261216    gcc-16.2.0 smatch
openrisc      randconfig-2200-20261217    gcc-15.3.0 smatch
openrisc      randconfig-2200-20261218    gcc-12.5.0 smatch
openrisc     randconfig-r2100-20261216    gcc-14.4.0 cocci
openrisc     randconfig-r2104-20261216    gcc-14.4.0 cocci
openrisc     randconfig-r2107-20261216    gcc-8.5.0  cocci
openrisc     randconfig-r2109-20261216    gcc-8.5.0  cocci
openrisc     randconfig-r2300-20261217    gcc-16.2.0 sparse
openrisc     randconfig-r2303-20261217    clang-24   sparse
openrisc     randconfig-r2306-20261216    gcc-9.5.0  sparse
openrisc     randconfig-r2306-20261217    gcc-8.5.0  sparse
openrisc     randconfig-r2307-20261217    gcc-8.5.0  sparse
openrisc     randconfig-r2309-20261217    gcc-12.5.0 sparse
openrisc     randconfig-r2310-20261216    gcc-16.2.0 sparse
openrisc     randconfig-r2311-20261216    gcc-9.5.0  sparse
parisc                       defconfig    gcc-16.2.0
parisc         generic-32bit_defconfig    clang-17
parisc        randconfig-2000-20261216    gcc-10.5.0
parisc        randconfig-2000-20261217    gcc-8.5.0
parisc        randconfig-2001-20261216    gcc-10.5.0
parisc        randconfig-2001-20261217    gcc-8.5.0
parisc        randconfig-2002-20261216    gcc-13.5.0
parisc        randconfig-2002-20261217    clang-24
parisc        randconfig-2002-20261218    clang-18
parisc        randconfig-2003-20261216    gcc-13.5.0
parisc        randconfig-2003-20261217    clang-24
parisc        randconfig-2003-20261218    clang-18
parisc        randconfig-2200-20261216    gcc-8.5.0  smatch
parisc        randconfig-2200-20261217    gcc-13.5.0 smatch
parisc        randconfig-2200-20261218    gcc-8.5.0  smatch
parisc       randconfig-r2100-20261216    gcc-13.5.0 cocci
parisc       randconfig-r2100-20261217    clang-23   cocci
parisc       randconfig-r2101-20261216    gcc-14.4.0 cocci
parisc       randconfig-r2103-20261216    gcc-8.5.0  cocci
parisc       randconfig-r2300-20261216    gcc-11.5.0 sparse
parisc       randconfig-r2301-20261216    gcc-11.5.0 sparse
parisc       randconfig-r2304-20261217    clang-24   sparse
parisc       randconfig-r2306-20261216    gcc-8.5.0  sparse
parisc       randconfig-r2309-20261216    gcc-9.5.0  sparse
parisc       randconfig-r2311-20261217    gcc-8.5.0  sparse
parisc64                     defconfig    clang-22
powerpc          canyonlands_defconfig    clang-24
powerpc                eiger_defconfig    clang-17
powerpc                 fsp2_defconfig    clang-24
powerpc             gamecube_defconfig    gcc-16.2.0
powerpc              kmeter1_defconfig    gcc-16.2.0
powerpc            lite5200b_defconfig    clang-17
powerpc               mgcoge_defconfig    clang-17
powerpc              mpc5200_defconfig    gcc-16.2.0
powerpc          mpc836x_rdk_defconfig    clang-24
powerpc           mpc885_ads_defconfig    gcc-16.2.0
powerpc              powernv_defconfig    clang-24
powerpc              powernv_defconfig    gcc-16.2.0
powerpc               ppc6xx_defconfig    clang-24
powerpc       randconfig-2000-20261216    gcc-11.5.0
powerpc       randconfig-2000-20261217    clang-17
powerpc       randconfig-2001-20261216    gcc-11.5.0
powerpc       randconfig-2001-20261217    clang-17
powerpc       randconfig-2002-20261216    gcc-11.5.0
powerpc       randconfig-2002-20261217    clang-17
powerpc       randconfig-2003-20261216    gcc-13.5.0
powerpc       randconfig-2003-20261217    clang-24
powerpc       randconfig-2003-20261218    clang-18
powerpc       randconfig-2004-20261216    gcc-13.5.0
powerpc       randconfig-2004-20261217    clang-24
powerpc       randconfig-2004-20261218    clang-18
powerpc       randconfig-2200-20261216    clang-24   smatch
powerpc       randconfig-2200-20261217    clang-21   smatch
powerpc       randconfig-2200-20261218    clang-24   smatch
powerpc      randconfig-r2106-20261217    gcc-8.5.0  cocci
powerpc      randconfig-r2109-20261216    clang-23   cocci
powerpc      randconfig-r2300-20261216    clang-23   sparse
powerpc      randconfig-r2303-20261216    clang-24   sparse
powerpc      randconfig-r2304-20261216    clang-24   sparse
powerpc      randconfig-r2308-20261217    gcc-12.5.0 sparse
powerpc      randconfig-r2310-20261217    gcc-12.5.0 sparse
powerpc      randconfig-r2311-20261216    gcc-8.5.0  sparse
powerpc             socrates_defconfig    gcc-16.2.0
powerpc              tqm8541_defconfig    clang-24
powerpc               tqm8xx_defconfig    clang-17
powerpc                 warp_defconfig    clang-24
powerpc64     randconfig-2000-20261216    gcc-11.5.0
powerpc64     randconfig-2000-20261217    clang-17
powerpc64     randconfig-2001-20261216    gcc-11.5.0
powerpc64     randconfig-2001-20261217    clang-17
powerpc64     randconfig-2002-20261216    gcc-11.5.0
powerpc64     randconfig-2002-20261217    clang-17
powerpc64     randconfig-2003-20261216    gcc-13.5.0
powerpc64     randconfig-2003-20261217    clang-24
powerpc64     randconfig-2003-20261218    clang-18
powerpc64     randconfig-2004-20261216    gcc-13.5.0
powerpc64     randconfig-2004-20261217    clang-24
powerpc64     randconfig-2004-20261218    clang-18
powerpc64     randconfig-2200-20261216    gcc-8.5.0  smatch
powerpc64     randconfig-2200-20261217    clang-17   smatch
powerpc64     randconfig-2200-20261218    gcc-8.5.0  smatch
powerpc64    randconfig-r2103-20261217    gcc-8.5.0  cocci
powerpc64    randconfig-r2105-20261217    clang-17   cocci
powerpc64    randconfig-r2106-20261218    gcc-8.5.0  cocci
powerpc64    randconfig-r2305-20261217    gcc-16.2.0 sparse
powerpc64    randconfig-r2308-20261217    gcc-8.5.0  sparse
powerpc64    randconfig-r2309-20261217    gcc-8.5.0  sparse
riscv                        defconfig    gcc-16.2.0
riscv                        defconfig    gcc-16.2.0
riscv         randconfig-2000-20261216    gcc-15.3.0
riscv         randconfig-2000-20261217    gcc-8.5.0
riscv         randconfig-2000-20261218    clang-17
riscv         randconfig-2001-20261216    gcc-15.3.0
riscv         randconfig-2001-20261217    gcc-8.5.0
riscv         randconfig-2001-20261218    clang-17
riscv         randconfig-2002-20261216    gcc-15.3.0
riscv         randconfig-2002-20261217    gcc-8.5.0
riscv         randconfig-2002-20261218    clang-17
riscv         randconfig-2003-20261216    gcc-15.3.0
riscv         randconfig-2003-20261217    gcc-8.5.0
riscv         randconfig-2003-20261218    clang-17
riscv         randconfig-2004-20261216    gcc-15.3.0
riscv         randconfig-2004-20261217    gcc-8.5.0
riscv         randconfig-2004-20261218    clang-17
riscv         randconfig-2005-20261216    gcc-15.3.0
riscv         randconfig-2005-20261217    gcc-8.5.0
riscv         randconfig-2005-20261218    clang-17
riscv         randconfig-2006-20261216    gcc-8.5.0
riscv         randconfig-2006-20261217    clang-21
riscv         randconfig-2006-20261218    gcc-9.5.0
riscv         randconfig-2007-20261216    gcc-8.5.0
riscv         randconfig-2007-20261217    clang-21
riscv         randconfig-2007-20261218    gcc-9.5.0
riscv         randconfig-2200-20261216    gcc-8.5.0  smatch
riscv         randconfig-2200-20261217    clang-21   smatch
riscv         randconfig-2200-20261218    clang-17   smatch
riscv        randconfig-r2101-20261216    clang-24   cocci
riscv        randconfig-r2102-20261216    gcc-8.5.0  cocci
riscv        randconfig-r2104-20261217    gcc-8.5.0  cocci
riscv        randconfig-r2105-20261216    gcc-14.4.0 cocci
riscv        randconfig-r2107-20261218    gcc-8.5.0  cocci
riscv        randconfig-r2111-20261216    gcc-10.5.0 cocci
riscv        randconfig-r2111-20261217    clang-23   cocci
riscv        randconfig-r2305-20261216    clang-24   sparse
riscv        randconfig-r2307-20261216    gcc-8.5.0  sparse
riscv        randconfig-r2307-20261216    gcc-9.5.0  sparse
riscv        randconfig-r2309-20261216    gcc-16.2.0 sparse
s390                         defconfig    clang-17
s390                         defconfig    gcc-16.2.0
s390          randconfig-2000-20261216    clang-20
s390          randconfig-2000-20261217    gcc-8.5.0
s390          randconfig-2001-20261216    clang-20
s390          randconfig-2001-20261217    gcc-8.5.0
s390          randconfig-2002-20261216    clang-20
s390          randconfig-2002-20261217    gcc-8.5.0
s390          randconfig-2003-20261216    clang-20
s390          randconfig-2003-20261217    gcc-8.5.0
s390          randconfig-2004-20261216    clang-20
s390          randconfig-2004-20261217    gcc-8.5.0
s390          randconfig-2005-20261216    clang-20
s390          randconfig-2005-20261217    gcc-8.5.0
s390          randconfig-2006-20261216    gcc-8.5.0
s390          randconfig-2006-20261217    clang-21
s390          randconfig-2006-20261218    gcc-9.5.0
s390          randconfig-2007-20261216    gcc-8.5.0
s390          randconfig-2007-20261217    clang-21
s390          randconfig-2007-20261218    gcc-9.5.0
s390          randconfig-2200-20261216    gcc-11.5.0 smatch
s390          randconfig-2200-20261217    gcc-10.5.0 smatch
s390          randconfig-2200-20261218    clang-17   smatch
s390         randconfig-r2102-20261217    clang-23   cocci
s390         randconfig-r2110-20261216    gcc-8.5.0  cocci
s390         randconfig-r2300-20261216    clang-24   sparse
s390         randconfig-r2308-20261216    gcc-16.2.0 sparse
s390         randconfig-r2309-20261217    gcc-8.5.0  sparse
sh                  ap325rxa_defconfig    clang-24
sh                           defconfig    gcc-14
sh                 dreamcast_defconfig    clang-24
sh          kfr2r09-romimage_defconfig    gcc-16.2.0
sh                   kfr2r09_defconfig    gcc-16.2.0
sh                   landisk_defconfig    clang-17
sh                   lboxre2_defconfig    gcc-16.2.0
sh                     migor_defconfig    clang-24
sh            randconfig-2000-20261216    gcc-16.2.0
sh            randconfig-2000-20261217    gcc-9.5.0
sh            randconfig-2000-20261218    gcc-10.5.0
sh            randconfig-2001-20261216    gcc-16.2.0
sh            randconfig-2001-20261217    gcc-9.5.0
sh            randconfig-2001-20261218    gcc-10.5.0
sh            randconfig-2002-20261216    gcc-16.2.0
sh            randconfig-2002-20261217    gcc-9.5.0
sh            randconfig-2002-20261218    gcc-10.5.0
sh            randconfig-2003-20261216    gcc-16.2.0
sh            randconfig-2003-20261217    gcc-9.5.0
sh            randconfig-2003-20261218    gcc-10.5.0
sh            randconfig-2004-20261216    gcc-16.2.0
sh            randconfig-2004-20261217    gcc-9.5.0
sh            randconfig-2004-20261218    gcc-10.5.0
sh            randconfig-2005-20261216    gcc-16.2.0
sh            randconfig-2005-20261217    gcc-9.5.0
sh            randconfig-2005-20261218    gcc-10.5.0
sh            randconfig-2006-20261216    gcc-8.5.0
sh            randconfig-2006-20261217    clang-21
sh            randconfig-2006-20261218    gcc-9.5.0
sh            randconfig-2007-20261216    gcc-8.5.0
sh            randconfig-2007-20261217    clang-21
sh            randconfig-2007-20261218    gcc-9.5.0
sh            randconfig-2200-20261216    gcc-10.5.0 smatch
sh            randconfig-2200-20261217    gcc-16.2.0 smatch
sh            randconfig-2200-20261218    gcc-16.2.0 smatch
sh           randconfig-r2103-20261216    gcc-14.4.0 cocci
sh           randconfig-r2106-20261216    gcc-10.5.0 cocci
sh           randconfig-r2106-20261217    clang-23   cocci
sh           randconfig-r2108-20261217    gcc-16.2.0 cocci
sh           randconfig-r2110-20261216    gcc-10.5.0 cocci
sh           randconfig-r2110-20261218    gcc-8.5.0  cocci
sh           randconfig-r2305-20261216    clang-23   sparse
sh           randconfig-r2307-20261216    gcc-16.2.0 sparse
sh                   rsk7201_defconfig    gcc-16.2.0
sh                   rsk7264_defconfig    gcc-16.2.0
sh               rts7751r2d1_defconfig    clang-24
sh                    se7751_defconfig    gcc-16.2.0
sh                    sh2007_defconfig    gcc-16.2.0
sparc                        defconfig    gcc-16.2.0
sparc         randconfig-2000-20261216    clang-24
sparc         randconfig-2000-20261217    clang-24
sparc         randconfig-2001-20261216    clang-24
sparc         randconfig-2001-20261217    clang-24
sparc         randconfig-2002-20261216    clang-24
sparc         randconfig-2002-20261217    gcc-14
sparc         randconfig-2002-20261218    clang-17
sparc         randconfig-2003-20261216    clang-24
sparc         randconfig-2003-20261217    gcc-14
sparc         randconfig-2003-20261218    clang-17
sparc         randconfig-2200-20261216    gcc-16.2.0 smatch
sparc         randconfig-2200-20261217    gcc-11.5.0 smatch
sparc         randconfig-2200-20261218    gcc-8.5.0  smatch
sparc        randconfig-r2101-20261218    gcc-13.5.0 cocci
sparc        randconfig-r2102-20261216    gcc-13.5.0 cocci
sparc        randconfig-r2103-20261217    clang-23   cocci
sparc        randconfig-r2107-20261216    clang-24   cocci
sparc        randconfig-r2108-20261218    gcc-8.5.0  cocci
sparc        randconfig-r2109-20261216    gcc-8.5.0  cocci
sparc        randconfig-r2111-20261216    clang-24   cocci
sparc        randconfig-r2300-20261216    gcc-14.4.0 sparse
sparc        randconfig-r2301-20261216    gcc-12.5.0 sparse
sparc        randconfig-r2302-20261216    clang-23   sparse
sparc        randconfig-r2304-20261216    clang-23   sparse
sparc        randconfig-r2304-20261216    gcc-11.5.0 sparse
sparc        randconfig-r2304-20261217    clang-24   sparse
sparc        randconfig-r2310-20261216    gcc-8.5.0  sparse
sparc        randconfig-r2310-20261217    gcc-8.5.0  sparse
sparc                sparc64_defconfig    gcc-16.2.0
sparc64                      defconfig    gcc-14
sparc64       randconfig-2000-20261216    clang-24
sparc64       randconfig-2000-20261217    clang-24
sparc64       randconfig-2001-20261216    clang-24
sparc64       randconfig-2001-20261217    clang-24
sparc64       randconfig-2002-20261216    clang-24
sparc64       randconfig-2002-20261217    gcc-14
sparc64       randconfig-2002-20261218    clang-17
sparc64       randconfig-2003-20261216    clang-24
sparc64       randconfig-2003-20261217    gcc-14
sparc64       randconfig-2003-20261218    clang-17
sparc64       randconfig-2200-20261216    gcc-15.3.0 smatch
sparc64       randconfig-2200-20261217    gcc-14.4.0 smatch
sparc64       randconfig-2200-20261218    gcc-8.5.0  smatch
sparc64      randconfig-r2102-20261216    clang-24   cocci
sparc64      randconfig-r2106-20261217    clang-23   cocci
sparc64      randconfig-r2108-20261216    clang-24   cocci
sparc64      randconfig-r2300-20261217    clang-24   sparse
sparc64      randconfig-r2301-20261217    clang-24   sparse
sparc64      randconfig-r2303-20261216    gcc-12.5.0 sparse
sparc64      randconfig-r2303-20261216    gcc-14.4.0 sparse
sparc64      randconfig-r2304-20261216    gcc-12.5.0 sparse
sparc64      randconfig-r2304-20261217    gcc-16.2.0 sparse
um                           defconfig    gcc-14
um                      i386_defconfig    gcc-14
um            randconfig-2000-20261216    clang-24
um            randconfig-2000-20261217    clang-24
um            randconfig-2001-20261216    clang-24
um            randconfig-2001-20261217    clang-24
um            randconfig-2002-20261216    clang-24
um            randconfig-2002-20261217    gcc-14
um            randconfig-2002-20261218    clang-17
um            randconfig-2003-20261216    clang-24
um            randconfig-2003-20261217    gcc-14
um            randconfig-2003-20261218    clang-17
um            randconfig-2200-20261216    clang-24   smatch
um            randconfig-2200-20261217    gcc-14     smatch
um            randconfig-2200-20261218    clang-17   smatch
um           randconfig-r2102-20261217    clang-17   cocci
um           randconfig-r2103-20261216    gcc-13.5.0 cocci
um           randconfig-r2107-20261217    clang-23   cocci
um           randconfig-r2107-20261217    gcc-16.2.0 cocci
um           randconfig-r2109-20261217    clang-23   cocci
um           randconfig-r2110-20261217    clang-23   cocci
um           randconfig-r2110-20261217    gcc-8.5.0  cocci
um           randconfig-r2311-20261216    gcc-16.2.0 sparse
um                    x86_64_defconfig    gcc-14
x86_64                       defconfig    gcc-14
x86_64                           kexec    clang-23
x86_64        randconfig-2000-20261216    gcc-14
x86_64        randconfig-2000-20261217    clang-23
x86_64        randconfig-2001-20261216    gcc-14
x86_64        randconfig-2001-20261217    clang-23
x86_64        randconfig-2002-20261216    gcc-14
x86_64        randconfig-2002-20261217    clang-23
x86_64        randconfig-2003-20261216    gcc-14
x86_64        randconfig-2003-20261217    clang-23
x86_64        randconfig-2004-20261216    gcc-14
x86_64        randconfig-2004-20261217    clang-23
x86_64        randconfig-2005-20261216    gcc-14
x86_64        randconfig-2005-20261217    clang-23
x86_64        randconfig-2006-20261216    clang-23
x86_64        randconfig-2006-20261217    gcc-14
x86_64        randconfig-2007-20261216    clang-23
x86_64        randconfig-2007-20261217    gcc-14
x86_64        randconfig-2008-20261216    clang-23
x86_64        randconfig-2008-20261217    gcc-14
x86_64        randconfig-2009-20261216    clang-23
x86_64        randconfig-2009-20261217    gcc-14
x86_64        randconfig-2010-20261216    clang-23
x86_64        randconfig-2010-20261217    gcc-14
x86_64        randconfig-2011-20261216    clang-23
x86_64        randconfig-2011-20261217    gcc-14
x86_64        randconfig-2100-20261216    gcc-13     cocci
x86_64        randconfig-2100-20261217    gcc-12     cocci
x86_64        randconfig-2100-20261218    clang-23   cocci
x86_64        randconfig-2101-20261216    gcc-13     cocci
x86_64        randconfig-2101-20261217    gcc-12     cocci
x86_64        randconfig-2101-20261218    clang-23   cocci
x86_64        randconfig-2102-20261216    gcc-13     cocci
x86_64        randconfig-2102-20261217    gcc-12     cocci
x86_64        randconfig-2102-20261218    clang-23   cocci
x86_64        randconfig-2103-20261216    gcc-13     cocci
x86_64        randconfig-2103-20261217    gcc-12     cocci
x86_64        randconfig-2103-20261218    clang-23   cocci
x86_64        randconfig-2104-20261216    gcc-13     cocci
x86_64        randconfig-2104-20261217    gcc-12     cocci
x86_64        randconfig-2104-20261218    clang-23   cocci
x86_64        randconfig-2105-20261216    gcc-13     cocci
x86_64        randconfig-2105-20261217    gcc-12     cocci
x86_64        randconfig-2105-20261218    clang-23   cocci
x86_64        randconfig-2200-20261216    clang-23   smatch
x86_64        randconfig-2200-20261217    clang-23   smatch
x86_64        randconfig-2200-20261218    clang-23   smatch
x86_64        randconfig-2300-20261216    gcc-14     sparse
x86_64        randconfig-2300-20261217    gcc-14     sparse
x86_64        randconfig-2301-20261216    gcc-14     sparse
x86_64        randconfig-2301-20261217    gcc-14     sparse
x86_64        randconfig-2302-20261216    gcc-14     sparse
x86_64        randconfig-2302-20261217    gcc-14     sparse
x86_64       randconfig-r2100-20261217    gcc-8.5.0  cocci
x86_64       randconfig-r2101-20261216    gcc-8.5.0  cocci
x86_64       randconfig-r2105-20261216    gcc-13.5.0 cocci
x86_64       randconfig-r2105-20261217    clang-23   cocci
x86_64       randconfig-r2107-20261217    gcc-8.5.0  cocci
x86_64       randconfig-r2108-20261216    gcc-8.5.0  cocci
x86_64       randconfig-r2110-20261216    clang-23   cocci
x86_64       randconfig-r2111-20261216    clang-23   cocci
x86_64       randconfig-r2111-20261217    clang-23   cocci
x86_64       randconfig-r2111-20261217    gcc-16.2.0 cocci
x86_64       randconfig-r2111-20261217    gcc-8.5.0  cocci
x86_64       randconfig-r2303-20261216    clang-23   sparse
x86_64       randconfig-r2308-20261216    gcc-9.5.0  sparse
x86_64       randconfig-r2310-20261216    gcc-8.5.0  sparse
x86_64       randconfig-r2311-20261217    gcc-12.5.0 sparse
x86_64                        rhel-9.4    clang-23
x86_64                    rhel-9.4-bpf    clang-23
x86_64                   rhel-9.4-func    clang-23
x86_64             rhel-9.4-kselftests    clang-23
x86_64                  rhel-9.4-kunit    clang-23
x86_64                    rhel-9.4-ltp    clang-23
x86_64                   rhel-9.4-rust    clang-23
xtensa                    alldefconfig    clang-24
xtensa         generic_kc705_defconfig    gcc-16.2.0
xtensa                   iss_defconfig    clang-24
xtensa        randconfig-2000-20261216    gcc-12.5.0
xtensa        randconfig-2000-20261217    gcc-13.5.0
xtensa        randconfig-2000-20261218    gcc-16.2.0
xtensa        randconfig-2001-20261216    gcc-12.5.0
xtensa        randconfig-2001-20261217    gcc-13.5.0
xtensa        randconfig-2001-20261218    gcc-16.2.0
xtensa        randconfig-2002-20261216    clang-24
xtensa        randconfig-2002-20261217    gcc-14
xtensa        randconfig-2002-20261218    clang-17
xtensa        randconfig-2003-20261216    clang-24
xtensa        randconfig-2003-20261217    gcc-14
xtensa        randconfig-2003-20261218    clang-17
xtensa        randconfig-2200-20261216    gcc-16.2.0 smatch
xtensa        randconfig-2200-20261217    gcc-13.5.0 smatch
xtensa        randconfig-2200-20261218    gcc-8.5.0  smatch
xtensa       randconfig-r2104-20261218    gcc-13.5.0 cocci
xtensa       randconfig-r2105-20261216    gcc-8.5.0  cocci
xtensa       randconfig-r2108-20261216    clang-23   cocci
xtensa       randconfig-r2111-20261218    gcc-8.5.0  cocci
xtensa       randconfig-r2305-20261216    gcc-11.5.0 sparse
xtensa       randconfig-r2308-20261217    gcc-8.5.0  sparse
xtensa             smp_lx200_defconfig    gcc-16.2.0
xtensa                  virt_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
