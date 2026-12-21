Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832503;
	b=zfwfaKuMDKe2ES2g3aN/lEGaQPnmWAs9JMfkmbpo7PQCIRqv4KjYgd07kzpt0FRlhA8X
	 3hgnkdTi5P+hJCwechAifwF80FKfK8T22Z/oll6H/ixNWczLFj/RQrSRuTF0rWQES+/yE
	 YCVjeg4X6FJ+c+KZHNa7GNkFDKxczuiP6Ar7/9QHJdFG5kDiWzpKmOaMPt8+dnVuhJLza
	 gI4wQ0FMmw+dCd6P3SGEXlqJgrQDtam0NPHGzfqOe88RpCcr9Citdck1gJv2SvPCytycq
	 tw+wFVA2DL5nOcTEOS8NExihirgQStglLK2Qq5AEQ+BEugu59xJMkOMVZ/FbAPRIIDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832503;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=jmI/+QXIbympAoquGujpBDdUQFekZ71WTaai1q/B+Sc=;
	b=OVI23u9vCbjlInInj9nPxkT6LzeAQO9/lgsP047oxBbOj8jCO/1o/791iCNbCWKeYbC/
	 DmhslgMfY/NLg71/CeUJV+G/In3h0gUHujl3IToNFttockx8rwXr9sr1JRAFnQ8moLvrk
	 AdgSInw/BYph4kZ7CfekW0EY5kye/wg4xmNAg0T3PdSMzsgKmym3Z1stR3ztc2AaOCTP2
	 NENvzNKYrNljP29euYcH2UL94OXpHBEdy3IiAPGpfFwvcyTI90gdpOFsdu8EX3jy6Fntk
	 qjmM8yGuGNMiZf7W/1dCEJe1DNxwLfGANqEbFLdw0Dt5a+ZR8pbv/cyC5+Wb4vDTJjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="E1/wCPCL";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D34E606A333;
	Mon, 21 Dec 2026 05:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D34E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E1/wCPCL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797832502; x=1829368502;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=jmI/+QXIbympAoquGujpBDdUQFekZ71WTaai1q/B+Sc=;
  b=E1/wCPCLnmzTL2R2aCJE95dJczUU7Hz6sfW4Cxkjr3bRKX9XcsPQvLC2
   BWsKTArBV6xGdOCHKFmgVff/KJoboUjPpChvPog5/h/8eFhCc0Mve2fAq
   6vDdn6RuZR0c3+MTBkMwMDIwR79AsgAypFPoZeyKNxjTMHmy7tCiOITMg
   OkUemLvHsgnBvjhJjqKlN0/TgLEc9u2mBUBGeCORz8DIfrQfCJts35j0P
   RSwDmSmTxkX+DUVZPuSTA4zWK0duAnCb7HobmbdacXbmeL4TVayq/SgE3
   HAdOKqgGIDSgvFMzwgfqtkRLk/JtWq5Pl4NqY7iF6v/Em+5AXZ9c3XYkV
   Q==;
X-CSE-ConnectionGUID: 4adOi+SATAWUux5apMnVqg==
X-CSE-MsgGUID: 9WZfw6mtRjeljY5SAWlTgg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6871504"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6871504"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 21:55:02 -0800
X-CSE-ConnectionGUID: pxjOtzWVSaGYwkk88F3kxQ==
X-CSE-MsgGUID: otSsyoM6QCGKxOjGuGlaEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18921230"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 20 Dec 2026 21:54:59 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfWML-000000000KZ-0NnI;
	Mon, 21 Dec 2026 05:54:57 +0000
Date: Mon, 21 Dec 2026 06:54:09 +0100
From: kernel test robot <lkp@intel.com>
To: =?iso-8859-1?Q?Ram=F3n_Jes=FAs?= Miranda <ramonjesusmiranda@gmail.com>,
	Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>
Cc: oe-kbuild-all@lists.linux.dev, "Rafael J . Wysocki" <rafael@kernel.org>,
	linux-nvme@lists.infradead.org, linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: Re: [PATCH 1/2] nvme-pci: do not shut the controller down before a
 hibernation restore
Message-ID: <20261221065023.sb0P3e8h-lkp@intel.com>
References: <20261220075435.1269722-2-ramonjesusmiranda@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261220075435.1269722-2-ramonjesusmiranda@gmail.com>

Hi Ramón,

kernel test robot noticed the following build warnings:

[auto build test WARNING on next-20261218]
[also build test WARNING on linus/master v7.4]
[cannot apply to linux-nvme/for-next v7.4-rc7 v7.4-rc6 v7.4-rc5]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Ram-n-Jes-s-Miranda/nvme-pci-do-not-shut-the-controller-down-before-a-hibernation-restore/20261220-075434
base:   next-20261218
patch link:    https://lore.kernel.org/r/20261220075435.1269722-2-ramonjesusmiranda%40gmail.com
patch subject: [PATCH 1/2] nvme-pci: do not shut the controller down before a hibernation restore
config: i386-randconfig-2200-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221065023.sb0P3e8h-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221065023.sb0P3e8h-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221065023.sb0P3e8h-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/nvme/host/pci.c:4187:13: warning: variable 'nvme_pm_restoring' set but not used [-Wunused-but-set-global]
    4187 | static bool nvme_pm_restoring;
         |             ^
   1 warning generated.


vim +/nvme_pm_restoring +4187 drivers/nvme/host/pci.c

  4182	
  4183	/*
  4184	 * Set between PM_RESTORE_PREPARE and PM_POST_RESTORE, i.e. while the boot
  4185	 * kernel quiesces devices before jumping to the hibernation image.
  4186	 */
> 4187	static bool nvme_pm_restoring;
  4188	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
