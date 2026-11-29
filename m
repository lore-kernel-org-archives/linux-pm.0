Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912598;
	b=vF83f2UW6TohDMhQ6y1/FcDq8x9PZQVEAH1QJnQ9OkrD678oaJDDRWc9yG32nMSPJ3CI
	 dd07OrUEvZGer7/DBrjgqJmxs7jYiCi1VyDOmP35IFymAdGMzzwUVP/gATquhfxrgnt55
	 be9/7zq8mNN0NAPbcVKaPgi78glnz04S1JBiZVDaz+TJk0eoDnENgh/R27BAgClJo6sxw
	 lhwz7JKN8UfgDPKH+1c8K/FBJeEmnLSF6hemJom4KyI533jsV+mglfZ3P6dSw8qtZNKWO
	 5tKBUCP1DSwGN+e9C5/JnUW+okIcHEqq0CFQIvhbHi9q6H4GHzl8uQ3LJFtER1oOPEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912598;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+fzp2/88NdYkpwUPKKl8KDmXyevdtAxoMSKmzUw4sME=;
	b=Lv5uoGvLGS7JKoVhjiAJEVApx/NsbyY/JL/3+H0PukcVQEBBorqAt5xH79cF13biYab+
	 Iu23jYieScbMOvgmBv2mI+cpfLmMngiTouJRHxBeMay/0Gh/QtcGm65yiA9CaOas/KMcW
	 lVtS4Q7v/7vNbPzsijvlL00FX73pdAGx+P82SxDHVNKf7Br6dsje5YY3sIHOb94VaStGI
	 klouzPJImfLrYKwaxlBBTlVBPN2P4HmeN4Xxg//uwwWgpiS/5iE6MhmHKq6uFIQB/Swo8
	 qtOAj8NBlX67mOvQ+PRO8MPJ7xiR7VMa3zleCWop1iYp4fuaABXmqh2AU2bleBnJ7uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LZ7cQ0kf;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F916606A324;
	Sun, 29 Nov 2026 00:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F916606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LZ7cQ0kf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795912599; x=1827448599;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=8XvjrPCC9wQqod3MJciZh24ynHhqd+2hT/B5wzQ3DaA=;
  b=LZ7cQ0kf2PG6T8hImuLH/ufpFVAVgtUMXuIDcwsUloP1qMUXWg+ZzwWZ
   1S0XEIo+t04cVBAq2bo2aK1Uji9Rrb6Lzi+P/hciCai2rM6/PQk6US2lk
   UOKwrfT0lqntNVqAOj6sOWNla3vFbphd4mPEwgFq8MdUDO6PpktSMUMBb
   IVlCmj3zUNKVEZdw6HJes5rvy0wZoys9yl0oVoY33gGapIE0xRXXG+s8a
   YzPKehxmlVNyr0BPKEsfuBRtlhRYcXVqsW1jPqm9wgYaSf0SYZ2vTgTTp
   4mhPEgzhQIQA4aryiQd28vKq3hNJrOgarsSr3W9oHasZyt3E0TTd6dWlI
   Q==;
X-CSE-ConnectionGUID: cR85wi00SzqP1OOt77HF+Q==
X-CSE-MsgGUID: rZEIXPojTam0rc707X/7uw==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4624070"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4624070"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 16:36:38 -0800
X-CSE-ConnectionGUID: fuQxkAxmQ4mcyre/431kqA==
X-CSE-MsgGUID: 33P1xuPpQGWzS2jmbhLG/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="12774911"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa005.fm.intel.com with ESMTP; 28 Nov 2026 16:36:35 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXSu8-00000001YBh-0Txn;
	Sun, 29 Nov 2026 00:36:32 +0000
Date: Sun, 29 Nov 2026 08:36:04 +0800
From: kernel test robot <lkp@intel.com>
To: Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH v2 2/7] pmdomain: st: add STM32MP power domain
Message-ID: <20261129082229.8EW1ds3V-lkp@intel.com>
References: <20261127191823.v2.2.I59b2ea87f07947037b772c49c277092c887f4310@changeid>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127191823.v2.2.I59b2ea87f07947037b772c49c277092c887f4310@changeid>

Hi Patrick,

kernel test robot noticed the following build errors:

[auto build test ERROR on 9437ee8b6cf607e883b36e44bd755968daaebd48]

url:    https://github.com/intel-lab-lkp/linux/commits/Patrick-Delaunay/dt-bindings-power-st-add-STM32MP-PM-domain/20261127-191825
base:   9437ee8b6cf607e883b36e44bd755968daaebd48
patch link:    https://lore.kernel.org/r/20261127191823.v2.2.I59b2ea87f07947037b772c49c277092c887f4310%40changeid
patch subject: [PATCH v2 2/7] pmdomain: st: add STM32MP power domain
config: i386-buildonly-randconfig-1005-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129082229.8EW1ds3V-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129082229.8EW1ds3V-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129082229.8EW1ds3V-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/pmdomain/core.c:986:13: error: use of undeclared identifier 'pm_wq'
     986 |         queue_work(pm_wq, &genpd->power_off_work);
         |                    ^~~~~
>> drivers/pmdomain/core.c:1247:26: error: no member named 'ignore_children' in 'struct dev_pm_info'
    1247 |                 if (!dev || dev->power.ignore_children)
         |                             ~~~~~~~~~~ ^
>> drivers/pmdomain/core.c:3915:17: error: no member named 'runtime_error' in 'struct dev_pm_info'
    3915 |         if (dev->power.runtime_error)
         |             ~~~~~~~~~~ ^
>> drivers/pmdomain/core.c:3917:22: error: no member named 'disable_depth' in 'struct dev_pm_info'
    3917 |         else if (dev->power.disable_depth)
         |                  ~~~~~~~~~~ ^
>> drivers/pmdomain/core.c:3919:22: error: no member named 'runtime_status' in 'struct dev_pm_info'
    3919 |         else if (dev->power.runtime_status < ARRAY_SIZE(status_lookup))
         |                  ~~~~~~~~~~ ^
   drivers/pmdomain/core.c:3920:32: error: no member named 'runtime_status' in 'struct dev_pm_info'
    3920 |                 p = status_lookup[dev->power.runtime_status];
         |                                   ~~~~~~~~~~ ^
   6 errors generated.
--
>> drivers/pmdomain/governor.c:90:18: error: no member named 'ignore_children' in 'struct dev_pm_info'
      90 |         if (!dev->power.ignore_children)
         |              ~~~~~~~~~~ ^
   1 error generated.

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for PM_GENERIC_DOMAINS
   Depends on [n]: PM [=n]
   Selected by [y]:
   - STM32MP_PM_DOMAIN [=y] && (ARCH_STM32 || COMPILE_TEST [=y])


vim +/pm_wq +986 drivers/pmdomain/core.c

c8f0ea45169c57 drivers/base/power/domain.c Geert Uytterhoeven 2014-11-10  976  
29e47e2173349e drivers/base/power/domain.c Ulf Hansson        2015-09-02  977  /**
86e12eac1f7f84 drivers/base/power/domain.c Ulf Hansson        2016-12-08  978   * genpd_queue_power_off_work - Queue up the execution of genpd_power_off().
a3d09c73492e57 drivers/base/power/domain.c Moritz Fischer     2016-01-27  979   * @genpd: PM domain to power off.
29e47e2173349e drivers/base/power/domain.c Ulf Hansson        2015-09-02  980   *
86e12eac1f7f84 drivers/base/power/domain.c Ulf Hansson        2016-12-08  981   * Queue up the execution of genpd_power_off() unless it's already been done
29e47e2173349e drivers/base/power/domain.c Ulf Hansson        2015-09-02  982   * before.
29e47e2173349e drivers/base/power/domain.c Ulf Hansson        2015-09-02  983   */
29e47e2173349e drivers/base/power/domain.c Ulf Hansson        2015-09-02  984  static void genpd_queue_power_off_work(struct generic_pm_domain *genpd)
29e47e2173349e drivers/base/power/domain.c Ulf Hansson        2015-09-02  985  {
29e47e2173349e drivers/base/power/domain.c Ulf Hansson        2015-09-02 @986  	queue_work(pm_wq, &genpd->power_off_work);
29e47e2173349e drivers/base/power/domain.c Ulf Hansson        2015-09-02  987  }
29e47e2173349e drivers/base/power/domain.c Ulf Hansson        2015-09-02  988  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
