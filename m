Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860090;
	b=2zWAD/8gPKaNHWkUzh2ay9+e0/5q/BVel0IrqGAZWTsBTRX7JTVXi69JsLD8oPZSYynM
	 fL4Qc3r3Mtvi2aDpU1Y0x2Y9M2AqJzLJq9XoaQ1Wk8OmHmzfHdEVbcJ5lNSBY6mM08wRF
	 Wyhfhv/osTqBDvhiwXNqHUEOpu0KWzoThVaXx1/XPnGeBMjum4VK1fx7T3ebJ8b7W2+vD
	 c58oxMUkJuG5qmxX3KEurS169QzHMK4voo0ZBU9uXF+8A1AwFu229kzn1AGNxOrsWylvV
	 CaIHi1RZN5i2iQIQAnsaTlRNFp/ouj6E0ZjjoXIYmTpJ8rSQDN5xKCnkhBLgwaMftRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860090;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=l/FMBsixs0T98IGP1EeekRhz8Rn0PkIYLoJNMGksPVw=;
	b=cQTcncysm/i10fF/gjSotUHvBkzcHM/x4S5N4uEZAvBAedLxPpKIM5SKUFy9vCytW4aP
	 LvTrX9t9nAtuboBctBBNoJFngQnM7go1aBPJ0+bVoAoKxWvLMHMjRH52XbxrJijtZEEj3
	 I7mKTOuREYKZDDy3JmfyCaju0PviFv2fay0unqvzrzxAFeBw27UAKjK7Yi7PuKSpjvo85
	 S4HwFnwB54hhYAvVWvZCJ7y4cEnoGLHgRV3OapKs7vnkSGaY6HmEuOm3K0lJS4aDAESiW
	 2O4YCIM9XhGisC+ayzklieIqqD4EE3CUs5Z6lkKmWDPdDPcwhs5tBIprIlAdwLUmtQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ca3ygcQP;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43FBA606A333;
	Mon, 21 Dec 2026 13:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43FBA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ca3ygcQP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797860088; x=1829396088;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=l/FMBsixs0T98IGP1EeekRhz8Rn0PkIYLoJNMGksPVw=;
  b=ca3ygcQPgGAKtxVswd6C82yFgElnL4nMYAGf/pygR+ZV5oi5Yr5eLFJH
   tF1UU7cN6u0S0dh5NTPGdF8mFqNLe7gqOR2bS7x2Uzdqlb99w4I8HSNHB
   54Oixd6q4euKnu3Y90iVpKyCY3L72h00oYRHlXNkWRREYQvKpl1m0+qx8
   CPOrIKUyOPEOikJwMQtSr97XjVZumcTGkNRh7SeSSiviUUia5NGGpq8s5
   bUFJEohbtwgBkpOqtdSRWVzKxT2lCu+qbOjOSrBYzXY3gaundQwt0ow+A
   /IlNzxoYuWsSVpTM9K0b7NqL+5SFHxPtd8kkKSjOrMTOntX51FKN9yIpk
   A==;
X-CSE-ConnectionGUID: UzSGIuG3T7exKrMO4I88cQ==
X-CSE-MsgGUID: 0s5EYTaeSJy7zJyDdSlvwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6956832"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6956832"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 05:34:46 -0800
X-CSE-ConnectionGUID: xh+CYUi6QX+U0NfY+DTqsg==
X-CSE-MsgGUID: DZV4CaD8TpeZHBu5xp7/Wg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="10292260"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 21 Dec 2026 05:34:43 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfdXE-000000000PT-2T43;
	Mon, 21 Dec 2026 13:34:40 +0000
Date: Mon, 21 Dec 2026 14:34:34 +0100
From: kernel test robot <lkp@intel.com>
To: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>,
	Sebastian Reichel <sre@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Hans de Goede <hansg@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	Purism Kernel Team <kernel@puri.sm>, Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, Erik Peterson <emcp@enser.io>
Subject: Re: [PATCH 5/5] power: supply: max17042_battery: Read the
 temperature from an io-channel
Message-ID: <20261221143153.4RxlZlcX-lkp@intel.com>
References: <20261221-b4-max17042-v1-5-90ae61a26cc5@enser.io>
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
In-Reply-To: <20261221-b4-max17042-v1-5-90ae61a26cc5@enser.io>

Hi Erik,

kernel test robot noticed the following build errors:

[auto build test ERROR on 1c7085b7b1c1af7a491a7c8275f02acb853e4045]

url:    https://github.com/intel-lab-lkp/linux/commits/Erik-Peterson-via-B4-Relay/power-supply-max17042_battery-Treat-a-missing-platform-IRQ-as-no-IRQ/20261221-074825
base:   1c7085b7b1c1af7a491a7c8275f02acb853e4045
patch link:    https://lore.kernel.org/r/20261221-b4-max17042-v1-5-90ae61a26cc5%40enser.io
patch subject: [PATCH 5/5] power: supply: max17042_battery: Read the temperature from an io-channel
config: riscv-randconfig-2000-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221143153.4RxlZlcX-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221143153.4RxlZlcX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221143153.4RxlZlcX-lkp@intel.com/

All errors (new ones prefixed by >>):

>> riscv64-linux-ld: drivers/power/supply/max17042_battery.o:(.text.max17042_get_temperature.isra.0+0x10): undefined reference to `iio_read_channel_processed'
   riscv64-linux-ld: drivers/power/supply/max17042_battery.o: in function `max17042_init_defaults':
>> drivers/power/supply/max17042_battery.c:1287:(.text.max17042_probe+0x230): undefined reference to `devm_iio_channel_get'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
