Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582018;
	b=wk23Y3Pkx6RusR68RzN2zhdYz3K6+uscIbgGZKRJgcVGT8SVxwdW5OVKrnpjlNGK672T
	 Md6xo2dqx3xR50p59SV1+vRJgdLLeKcm5Rt/tdp+pBFhAbO9kFs+CfAX5xvru2FTmrBYP
	 SKxDj6CV6lHZT7t2SWus4O09Ief2EQpo2nqPfY37xiP+rn21bNIpSPmXvEFb772HZlbSA
	 6fTqz4tdZMYNBT0VNBrQYG1L2tsz0MXcGIOkiLu+lzGBMbYolPEwK2ein0MehrLwCog2/
	 TGyiuw/Zyp6gk9jIC27Jm0KbkLS1xJQJ2U6KMbdrMW/G6oosBD/1YIvcOEstT/GJOUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582018;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=SxyRIkCQ/VYloav1CDTaGDXNXfPkUUZbQDzSfB9y/II=;
	b=OWE5UpGzZrwMMW38wsxVUl53QOZIJoIongwQLX080DDMHAmpYt2kIL+ob/KDZPetyC2v
	 Y87OarVk9LwQ8rWxIeGQt+4QhKB7WtaFY0sGemt3hDkk8HHy/gQIc5f1CHMwFAbTOYeRV
	 xq806gVZxv18f05130rGX2TOY+sL8vey0R+cCjlT9xN4G1RpMfjjn0zKNDGTND6nYgdwd
	 wWKYfA6UjN8NYcC0MftbGOiLA9dQHPnExYm66yQ3g+EN9407R1xDCH0fV+KGOA7lGaR1J
	 DMWuF+kqzbvr62lCLeRGoTBbMf5QxayvJktr3thi9ys2Quik5MMXU1Ipmz2r8xFJAwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jukyg9Vu;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79468606A684;
	Fri, 18 Dec 2026 08:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79468606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jukyg9Vu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797582018; x=1829118018;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=SxyRIkCQ/VYloav1CDTaGDXNXfPkUUZbQDzSfB9y/II=;
  b=Jukyg9VuUA02X58xu6PPosIMdcAtXU+kYKxk8ef2VvXSe4kPzrStMR/g
   QMKHtoWpbKhBdZgfd6NslfQ5AiHke/AC+aSq4PwXhCwfEmbbMvZnPcAVy
   RTIkbo6dpK3Qv2T2I7MPr6SpwivPnMICYIGolqzqLCT31WGA57+0cMUIy
   GOIhx1LR0c908tR/bMKNHdHG4thecxaqYrgnVghHVtOztuYESlogogI3g
   fK9BuSAnBTGDRFKd/p5jb5ca+TBHIXDZj/m27zQVBLGAwckNB1/l3PQ7l
   xRpiMA4aXZIhtzKCdS7QJGKQj0kI9fBQJVpAWF10R/6HNt/2EQwG3SG91
   Q==;
X-CSE-ConnectionGUID: YnvpCb/BSuqHaiY+8KzoZw==
X-CSE-MsgGUID: on9Ud49XRPGZ7HiMD+b6Hg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6761326"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6761326"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:18:56 -0800
X-CSE-ConnectionGUID: 6Vuy1x+xQTqCUXw5acyUVg==
X-CSE-MsgGUID: AbRDaoYSQVGFmyUynGtnWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18007474"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 18 Dec 2026 00:18:53 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeTAx-000000004VV-0RbB;
	Fri, 18 Dec 2026 08:18:51 +0000
Date: Fri, 18 Dec 2026 09:18:18 +0100
From: kernel test robot <lkp@intel.com>
To: Peter Kaestle <peter@piie.net>, hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: oe-kbuild-all@lists.linux.dev, platform-driver-x86@vger.kernel.org,
	rafael@kernel.org, daniel.lezcano@kernel.org, rui.zhang@intel.com,
	lukasz.luba@arm.com, linux-pm@vger.kernel.org, corbet@lwn.net,
	skhan@linuxfoundation.org, rdunlap@infradead.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 6/7] tools/thermal: Add interactive acerhdf hardware test
Message-ID: <20261218091818.WQhRU7gN-lkp@intel.com>
References: <20261216222238.58175-7-peter@piie.net>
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
In-Reply-To: <20261216222238.58175-7-peter@piie.net>

Hi Peter,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 0c96cc29d5403fd53da416cbb3689282fecf5b24]

url:    https://github.com/intel-lab-lkp/linux/commits/Peter-Kaestle/platform-x86-acerhdf-Restore-polling-and-apply-fan-thresholds-at-load/20261216-232230
base:   0c96cc29d5403fd53da416cbb3689282fecf5b24
patch link:    https://lore.kernel.org/r/20261216222238.58175-7-peter%40piie.net
patch subject: [PATCH 6/7] tools/thermal: Add interactive acerhdf hardware test
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
docutils: docutils (Docutils 0.23.1, Python 3.13.5, on linux)
sphinx: sphinx-build 9.2.0
reproduce: (https://download.01.org/0day-ci/archive/20261218/20261218091818.WQhRU7gN-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218091818.WQhRU7gN-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Using alabaster theme
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:364; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:234
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/os_mode_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:373; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:243
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:636; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:252
   WARNING: /sys/bus/usb/devices/<busnum>-<devnum>:<config num>.<interface num>/<hid-bus>:<vendor-id>:<product-id>.<num>/touchpad/enabled_index is defined 2 times: Documentation/ABI/testing/sysfs-driver-hid-lenovo-go:645; Documentation/ABI/testing/sysfs-driver-hid-lenovo-go-s:261
>> Documentation/admin-guide/thermal/acerhdf.rst:4: WARNING: Title underline too short.


vim +4 Documentation/admin-guide/thermal/acerhdf.rst

     2	
     3	Acer Aspire One fan control
   > 4	==========================
     5	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
