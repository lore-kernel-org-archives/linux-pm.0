Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136640;
	b=R3GoW8/c6bLpBialtwPI/3xwpXHuojte6ZNDqxC6sMjm8mIOmaSdMFNT7djwL3TQ1Ybz
	 /KXd+G8J8wMnbB6x5cI62ceiWKYgxN627mufoDqsS3x6e7royUYu/uLOA8RdktMv5comJ
	 d2ic1JxoYHAt1l7HqnI8nIphXNpieATiypVWPfXN7jDwgXlE1TFraMdoRpXdMiPovbisn
	 u/LfPaOEREMU01Ib2L7ySXNATM/DUvMSfzEKF6BqX2VvLC64sp7tFyZUbeyYvbZM9GN4L
	 43zwXK/I1+xxsz3fYkjpc0YE6ZldvHKRacDsYSe8akkIw2PdHdkOFsI/3N2DJOMjSFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136640;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=bDtZW7oOBKFY/2ei25HZoXi/HRva59TSeiMguXvE348=;
	b=sSzI4vpm/oKzCb1dd0bZpjaqcquhb6CGJoGFlaZa9kA7i+jxBfyZWwLgIMzN+eV/ybOY
	 JGbD2vw9yQ4XN3PbB8r02wM9iyo38onKTbg+UAbDmHe1StFPZsFW7s0DwGwzbyzIj3hpH
	 W/Uj5DAFfb3Hw7EtE+PLyxuEhgpcyEy0hBaJ8s5psiAwV88ETlrPWRzaHN0VhT8mSzLuv
	 ljiRR1qr8/TTgsndddBRPN3GlO4DiOQm2aBgnibd2tJ1p36pFeNcFINFTJNwyRoZumx2X
	 HO0z4Hw7Y7hc1C0yo2088NLPMvcF2hJ13RtnlZ6cz6XubbFrQwNgTSNXO0xEnwOZT1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZL4YHuBZ;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E5A606A68C;
	Tue,  1 Dec 2026 14:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8E5A606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZL4YHuBZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796136640; x=1827672640;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=bDtZW7oOBKFY/2ei25HZoXi/HRva59TSeiMguXvE348=;
  b=ZL4YHuBZQrHqVedw7yc92zcO7H9gajjl5Hh0I2CQFel9D945ArCB+JCj
   N8DSh+yTOa3tDUeTKrBiSWTMSba58PRUVnwQ4Twqi54mpMQmbSDZ8SEIE
   VkdRJemysuYmzPNY8f2kaCtVglBbRQXBDAXCq6lZLoYwJjq22Kx2eSE/i
   /1AiHRS8hf5pP3DCg/2Tj/pv2Y7s+zWUCfVr5OyNphO7KzoUoMl/mHXPt
   sSRpvguuIF4YfMIVVmVIzKpO5KM3QETHBE/x4KbPXncGxQGPnrA8uHIzh
   Ol9uUUNZgeJB4qoKzQj/R1SMUCJfxqbZE8X8+RuYYZIYONZR7GXK4yubX
   Q==;
X-CSE-ConnectionGUID: +MFhLJMpT4qbf73xYsSpTQ==
X-CSE-MsgGUID: YyALUWocQmCriOZQWHU1vQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4922636"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4922636"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:50:40 -0800
X-CSE-ConnectionGUID: yf7vXnmcR5Gqogjq7Gan5Q==
X-CSE-MsgGUID: VdIIjoIMTDG0iYTRkFYIuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13491351"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:50:36 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: hansg@kernel.org, Armin Wolf <W_Armin@gmx.de>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 bifangknt@qq.com, nicokessler@icloud.com, sre@kernel.org, 
 linux-pm@vger.kernel.org, wse@tuxedocomputers.com
In-Reply-To: <20261110165318.631010-1-W_Armin@gmx.de>
References: <20261110165318.631010-1-W_Armin@gmx.de>
Subject: Re: [PATCH v2 0/9] platform/x86: uniwill-laptop: Complete battery
 support
Message-Id: <179613663014.15932.3472381666245610193.b4-ty@b4>
Date: Tue, 01 Dec 2026 16:50:30 +0200
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Tue, 10 Nov 2026 17:50:01 +0100, Armin Wolf wrote:

> According to the work item for upstreaming the out-of-tree
> tuxedo-drivers package, the mainline uniwill-laptop driver still does
> not allow userspace to read the cycle count and raw capacity of the
> battery, preventing Tuxedo Computers from switching over to the
> mainline driver (among other things).
> 
> This patch series aims to add the missing battery-related bits. The
> first two patches extend the power supply subsystem, while the third
> patch uses the new API to expose the battery cycle count on devices
> where this not already being done by the ACPI firmware itself. The
> fourth patch also exposes the raw battery capacity using a custom
> sysfs attribute below the battery power supply device. The fifth
> patch only does some generic sysfs-related cleanup, while the last
> three patches add support for new devices based on user reports.
> 
> [...]

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/9] power: supply: core: Add power_supply_has_property_direct()
      commit: 96da94ed9f797cb321b19b1426e574ad4da97c46
[2/9] power: supply: Enable struct power_supply_ext to be construct dynamically
      commit: 0a5c3cb2db75977d42578f9036ad644f9fd86146
[3/9] platform/x86: uniwill-laptop: Report battery cycle count
      commit: 1498e7b84d927a40dd591c41e119b777c682cba4
[4/9] platform/x86: uniwill-laptop: Expose battery health and cycle count on all devices
      commit: 6deeee91f4c90d55fb71d09d0b46015720ae311f
[5/9] platform/x86: uniwill-laptop: Expose raw battery capacity to userspace
      commit: 781e13fcbe23fad2306193bea667ebde4cc88fe3
[6/9] platform/x86: uniwill-laptop: Mark sysfs attributes as const
      commit: a38f5af3193a7eb32c4bb9f2666214921feae221
[7/9] platform/x86: uniwill-laptop: Add support for MECHREVO Yilong15Pro
      commit: ce1d614080afb563e98bf0d55ee0cec332e17f76
[8/9] platform/x86: uniwill-laptop: Add MECHREVO JIAOLONG Series-X6xR55xK
      commit: 86fe4a255edc288a9023022879dec029b5b9df36
[9/9] platform/x86: uniwill-laptop: Add support for XMG EVO 14 (E25)
      commit: f09fec5a32d43dd3f9e32d531d05422a9f6191d0

--
 i.

