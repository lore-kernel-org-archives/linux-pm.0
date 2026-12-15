Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347969;
	b=zBPav3aR0KGvQGdcIWqigFahauHSDd2oRCfO65GonyOi5OQEN+US6cE7BtCWNCBi/Lms
	 oGqB2UMObvv7od7cMQqBZySPAgCCkcZ3BObTChtricfp7rAeYD2dr6e89n5BPVwa88LxN
	 OGlkB0JQniemlxF9gcQC53Si3QLNN2j/M7+wAJolFV3p6vy7yIMQg+3+kl+rYu/KdRwL/
	 PbZ9uJkwEQOstYXJhVtv9FIbvqaiz1cvjgpmhpqNNPcpWcKmUWhTzK3S+hdzwg+A81Td+
	 v6F0RAcRAB5p2snVbUPGWRYVUVt9IeGXpVRFpkQpdS2+KfsNdvnOK9E4dpR/Q/GhRZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347969;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=FG4Q1D5CuW7gf9eifbN5GjQyNVvfe6uEfcET1wv3rSc=;
	b=wnizK4ZeJa2+IJfnuez3sSnYak0UORsuAy2aVPCMRvH+i+OmEeAtJW+wBVmsTFyBMB60
	 bqnmzsTABI2TCjZRftTzOgMhp6xEFiQMgfudA7jgMqOW7y30ekOZTzF5c78PPI88a6MdD
	 I84HzDFH0FbvPdVmFBegHpIOALI3w8KRIvcmw/VqHlROjt4cXkTtIgp/1H0bBO/rK3Ni4
	 dlCUFC4m50asWo7m89OJHd64B0NfpCFFzGgkaeU2ee2oKpnmgvNy5Pe7A5cMcXWf5RJ+L
	 QkzZXy5JB1Pea/j/njfH1jSsAPcC/YtKPsayzeQE3POneFPJgbku9FVEuQ+uTk1Bm1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aTSOlm8r;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4406606A32F;
	Tue, 15 Dec 2026 15:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4406606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aTSOlm8r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797347969; x=1828883969;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=FG4Q1D5CuW7gf9eifbN5GjQyNVvfe6uEfcET1wv3rSc=;
  b=aTSOlm8rdxgv1YPZ0LWQPJ4yn2+fSCAwWrC9kVQ6yuRBpIPKnAuXFLfk
   ew2m9FHoMCU1MbCPgTO9TiJNOtxLs8oePajruoETkLtSXEyzDfH6XE1Ky
   kxYek1R/fUMK31dbezyTHZclPbUTVLmP1JUwmoYgUP27FePrNmpNXfJj8
   t113F+U5zc1HC4FwRc4k0pO7hSyQlLAupHEm5lYg238QekIh7nE3gAoyB
   oaCYL5BI7AQz9vjB5kOGOFQWdIIk4mHu5Uw1mMc3xzZB2DTHD0qtbeLJa
   A1IesllStJA/4jN0iMG2qlslK+F8VT36oDuZROxWIb0e3HzbDFPgtLH2A
   g==;
X-CSE-ConnectionGUID: 4Qp/6TI3ScG+ctNa5AYgzA==
X-CSE-MsgGUID: ah0g0gHrQtmrKPSx0UBbvA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6423126"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6423126"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 07:19:28 -0800
X-CSE-ConnectionGUID: 4yi4oK0GT1asGlzOrFXSCA==
X-CSE-MsgGUID: yoTsSfShQwi/9PUKS+HqtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16945710"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 07:19:21 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdUJB-00000000JGt-2kNh;
	Tue, 15 Dec 2026 15:19:17 +0000
Date: Tue, 15 Dec 2026 23:18:28 +0800
From: kernel test robot <lkp@intel.com>
To: Geert Uytterhoeven <geert@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	David Lechner <david@lechnology.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Nishanth Menon <nm@ti.com>,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Michal Simek <monstr@monstr.eu>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Dong Aisheng <aisheng.dong@nxp.com>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	Wolfram Sang <wsa-dev@sang-engineering.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH treewide] pmdomain: Pass genpdspec to .attach_dev()
 callback
Message-ID: <20261215231242.4MT4KdDa-lkp@intel.com>
References: <20261211100733.562390-1-geert@kernel.org>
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
In-Reply-To: <20261211100733.562390-1-geert@kernel.org>

Hi Geert,

kernel test robot noticed the following build warnings:

[auto build test WARNING on next-20261210]
[cannot apply to geert-renesas-drivers/renesas-clk clk/clk-next geert-renesas-devel/next rockchip/for-next xilinx-xlnx/master rafael-pm/linux-next rafael-pm/bleeding-edge linus/master v7.4-rc6 v7.4-rc5 v7.4-rc4 v7.4-rc7]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Geert-Uytterhoeven/pmdomain-Pass-genpdspec-to-attach_dev-callback/20261211-110733
base:   next-20261210
patch link:    https://lore.kernel.org/r/20261211100733.562390-1-geert%40kernel.org
patch subject: [PATCH treewide] pmdomain: Pass genpdspec to .attach_dev() callback
config: arm64-allmodconfig (https://download.01.org/0day-ci/archive/20261215/20261215231242.4MT4KdDa-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 432a0c601f9dbe23e4409593f687fb4d472f7c53)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215231242.4MT4KdDa-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215231242.4MT4KdDa-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/pmdomain/xilinx/zynqmp-pm-domains.c:154 function parameter 'genpdspec' not described in 'zynqmp_gpd_attach_dev'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
