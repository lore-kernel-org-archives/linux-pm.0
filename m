Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795910538;
	b=fm6LpSAWFf8UjObg7d8ZOwq6LFlKPmFCty9bjhQVTKVSyqJ0Fuab0pz7DF9bv25IZMdb
	 FE9NN2jWS+VVcwKbIRF29POxBUeMtnJ8Idrl6pbawLTPiiN+vZ5+lNLM7u8ImLKdenyn0
	 iTCdJYsq9RRHy9iuef+AaDlSPz4A7E5zf6w538NVL50o6JPytdWpuAa/fuXY9f0V4PGLU
	 MOhxR0TqPxUSDNW0svArWJuy5fugbNUCMgmrMMtY6TghAtZTvmqRZ+OfSyzmuZRVScqBH
	 tctOjTXO2fcmzLSgR6vIwUKSHelvf2WK6jq/gLZCkzKIi/SzO2eTw9qUzVnNCn5S9Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795910538;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=OFubHepaawuayIuUKgcxbXZajcnbmZkYNCBXiH3SIMU=;
	b=idhGN3eHtGdQeFMNeUwaGFLkGdHwFTw1rwCyg1OjZe7qmwyAK3OVyO8NFfTj7mC0Soui
	 x01+zfZXgZlsofzXQmVEoFemQeZG6057FIdRTr6yK0XkndAKyP3+vPTEZjAbL3r8L9Kal
	 TaPAhPlcTbT783ydxTRrsO2r4mEePnt4gtNB75E0gDsiReph+vT59WFYICpKTjjVd1UD6
	 VM5HalkPnB0Z0bEN/q4UmSO0O6WBTf3omhtu1xAjFYziYL07JDJIC4uDHGxI/l/Boay8b
	 ElWJZetYnZ31OXMsIoZgqDjdfwvNUkIDaSZ/eNewrB36PvkPUPB+t/qHb/pH4Wz+3Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mR0gxldF;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD13606A321;
	Sun, 29 Nov 2026 00:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDD13606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mR0gxldF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795910536; x=1827446536;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=0L6iVDZeKh5lns4E3nc/q6tftzw/UiQV37U9wm98JeY=;
  b=mR0gxldFOJ3E8r+2TcOnU89FCBV/OFrBcdlUJ/wFCmQe1Ua8AxkkDLma
   fPmN7oOqsNPhow9iRcb9yA4JUGTxLL5lg7wafxlfQNb64Jl8JVI5sbo/p
   LeVjcXeyMaBv5lXwZzG/tBVdIYo4O1RufT51RvVRqrL+/uXuknPps9a1y
   a5DqlKkn0PchhY8BmIKhJPKIGUDqliZi3qfHd15VisU1E37qjQZFX3oWx
   boifJy3GtcbotvbtPL69ZoQoR32zFQjL8qa/E7MCSeasy7HtemK0KeBuC
   /QTZhN4/qjsM+dWuE0K3SN6Tcr67YzvMJzEt0dUjIqAVfosAdYsthabi/
   w==;
X-CSE-ConnectionGUID: fmfyUm/gRRGkH4nFeTpwOw==
X-CSE-MsgGUID: sKH5gwEzSHm3LHkjXwFGjg==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4700191"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4700191"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 16:02:16 -0800
X-CSE-ConnectionGUID: slIwfL/pTxO21u09PIidVg==
X-CSE-MsgGUID: exdmiExvQouzIXl0EzsjXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="12420715"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 28 Nov 2026 16:02:14 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXSMt-00000001Y9S-1rTk;
	Sun, 29 Nov 2026 00:02:11 +0000
Date: Sun, 29 Nov 2026 08:01:37 +0800
From: kernel test robot <lkp@intel.com>
To: Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH v2 2/7] pmdomain: st: add STM32MP power domain
Message-ID: <20261129074739.N82dAQss-lkp@intel.com>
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
config: arc-randconfig-1001-20261128 (https://download.01.org/0day-ci/archive/20261129/20261129074739.N82dAQss-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129074739.N82dAQss-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129074739.N82dAQss-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/pmdomain/core.c: In function 'genpd_queue_power_off_work':
>> drivers/pmdomain/core.c:986:13: error: 'pm_wq' undeclared (first use in this function)
     queue_work(pm_wq, &genpd->power_off_work);
                ^~~~~
   drivers/pmdomain/core.c:986:13: note: each undeclared identifier is reported only once for each function it appears in
   drivers/pmdomain/core.c: In function 'genpd_dev_pm_qos_notifier':
>> drivers/pmdomain/core.c:1247:25: error: 'struct dev_pm_info' has no member named 'ignore_children'
      if (!dev || dev->power.ignore_children)
                            ^
   drivers/pmdomain/core.c: In function 'rtpm_status_str':
>> drivers/pmdomain/core.c:3915:16: error: 'struct dev_pm_info' has no member named 'runtime_error'
     if (dev->power.runtime_error)
                   ^
>> drivers/pmdomain/core.c:3917:21: error: 'struct dev_pm_info' has no member named 'disable_depth'
     else if (dev->power.disable_depth)
                        ^
>> drivers/pmdomain/core.c:3919:21: error: 'struct dev_pm_info' has no member named 'runtime_status'
     else if (dev->power.runtime_status < ARRAY_SIZE(status_lookup))
                        ^
   drivers/pmdomain/core.c:3920:31: error: 'struct dev_pm_info' has no member named 'runtime_status'
      p = status_lookup[dev->power.runtime_status];
                                  ^
--
   drivers/pmdomain/governor.c: In function 'default_suspend_ok':
>> drivers/pmdomain/governor.c:90:17: error: 'struct dev_pm_info' has no member named 'ignore_children'
     if (!dev->power.ignore_children)
                    ^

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
