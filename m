Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796333261;
	b=Qt7ayA8jItomqgsqkxgZu+6NW/I5mYEKMVbdy7GbJI4cihZbp9NScWmZx/KUhyzbyu1C
	 8yS+WYXx1shhZH6hv99rNiwNHLjcqVofuIRPLtYo3pUF0U59vUZyh+qpNuG60rl5HNm0l
	 TpVh3w5OLCwAF+4rrhpRJPS93fUneXQZYx1SVSBILcO94xCKmBvTY/QosoPFyQ2RhgPli
	 MK6Y11md+hHzrOzZCBtJ6fIFQu/M5rwPPtgIs6zmqAGmymh0Lrufh/SFdp4Dmyg51mVSF
	 U0aQ5GtOJ3YXYKLmFeZ6xFfv84kz2JuFxOwJ3/UR+N2l6GH+Gmj5uh+2N/06k2v7fLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796333261;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/EtGDnchNkYlKn0S4abpHnjoWaZ4OglzFolaRje8ULo=;
	b=tgCN22wQXP2BS/ZvQRClV1DuSsGJ/InsszbhCCgXtenQuwrbAouAHuWiYhEwbXv4lut5
	 BU+/m5AkT7khQ92E6mmDXJb2VH6Yc0U1dsP7jJfkYpbdkw/DcH+zvB65GgrhGXR0JKM8r
	 VSd4cQaHzWUiCCK18snydYs4aAfRmXoI0IycA2pBs17NryGEVjpAl7qYjVf2Zz53GvXvG
	 oVT0KFlZm6cgK74tamajx55CaoTaVOlagZBeAw/ecIiLBO9kjWn3lFeQbb1PVRmEaAUCK
	 GpNAS7SZsRD06ay6BfgJF5xfdgpoPqPdFw38JwPtPQf2ncd5Yp+i7OJjzhxCe9qOt7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="muLAEQ/j";
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A59D9606A322;
	Thu,  3 Dec 2026 21:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A59D9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=muLAEQ/j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796333260; x=1827869260;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=/EtGDnchNkYlKn0S4abpHnjoWaZ4OglzFolaRje8ULo=;
  b=muLAEQ/j85UabmOBu6/IA1gmrR0M+BGvZaWktX6WG1b/2Ipmfi6KghaB
   X8FjZRLWl8mXmJeh4YKydYLVAJeOvPPiKDKVIRKOCNMkub45arC1JekCC
   w513GdhtnRA8K3nvwEZsrqLivl+TzSGsxyxA7h77J4TaWfzMX0xf9IXYA
   //XYGljldACax5Uj9n7vMGTJAegy3a7yq0bWT9nkFLb0IPGoYUup5RxEA
   r9djHQU8oLB62qG4HHcf3akLtAb3KsvpB9Tl/DIth/JC/y5tMyrY1ZJ5s
   TqKVLyN5FYOhXIO5gCjLvwwNXqDpHXNg3r8lgTlNnmfdRgwsOng46qo0I
   Q==;
X-CSE-ConnectionGUID: jBJwq1ahTUW1kdO78gWGQw==
X-CSE-MsgGUID: UFCuVjTpRUa0hhH5cE+hfg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5315003"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5315003"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:27:40 -0800
X-CSE-ConnectionGUID: rYhg1rDARryhNxsE0tjMZQ==
X-CSE-MsgGUID: biogNCcuTe26hNADL1v80w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14153770"
Received: from skuppusw-desk2.jf.intel.com ([10.165.154.101])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:27:40 -0800
From: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Len Brown <lenb@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1] cpufreq: intel_pstate: Add Coral Rapids OOB mode support
Date: Thu,  3 Dec 2026 13:27:37 -0800
Message-ID: <20261203212737.1038294-1-sathyanarayanan.kuppuswamy@linux.intel.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Prevent intel_pstate from loading when Out-of-Band (OOB) P-states mode
is enabled.

The OOB identification mechanism for Coral Rapids servers is the same
as for prior generation CPUs such as Diamond Rapids. Add the Coral
Rapids CPU model to intel_pstate_cpu_oob_ids[] to ensure correct OOB
handling.

Reviewed-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Signed-off-by: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
---
 drivers/cpufreq/intel_pstate.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/cpufreq/intel_pstate.c b/drivers/cpufreq/intel_pstate.c
index f07739d187ac..805d47f352fb 100644
--- a/drivers/cpufreq/intel_pstate.c
+++ b/drivers/cpufreq/intel_pstate.c
@@ -2732,6 +2732,7 @@ static const struct x86_cpu_id intel_pstate_cpu_oob_ids[] __initconst = {
 	X86_MATCH(INTEL_ATOM_CRESTMONT_X,	core_funcs),
 	X86_MATCH(INTEL_ATOM_DARKMONT_X,	core_funcs),
 	X86_MATCH(INTEL_DIAMONDRAPIDS_X,	core_funcs),
+	X86_MATCH(INTEL_CORALRAPIDS_X,		core_funcs),
 	{}
 };
 #endif
-- 
2.43.0

