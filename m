Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358027;
	b=DaF7y1Q9AWO9Rfkadw4ZfYPDiGr8w4HjUMgpj56IXAZOP2iDaS59W+TQ3mcGVx/oryJ+
	 wvbIUAslVv6k7Hyn0EuYKWNEoeSvtbYG3g6amb9C60ONhK4CQ6cboDmt2t5KTyWAnGJws
	 gWAw8i3yhT3XeJcT7++zAkW4znc/VgPEsUzyttvDARJb039CAL9gnlk+eh0qX0LZSwZ8z
	 Rx9CKVNPJw/qqkLL9liCoXFWYXc/CuGQMRxrVzUmfLCiH15NVx001PRZiebrwth7e1tjo
	 D5n4O3DnarIgXTPJIkvqbBLj+0b7EgF3UxH72Pq4LZhDKSLqpbv+3rr5WMob7cVylwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358027;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CaivbwWyd5nZ1J+SJeJNSGtlEGtA61fUdtIppqQHuPM=;
	b=NeMoQJRoFfCIwtLDuUrdfU1fImD+q5GnPPbrNMXcVSHGfZJ5dFtnty0yV+T07EcVEVQZ
	 Me7jPJ70dXDEO32Y1AhTSNvBpHvzAzTbmXKmsgUeeH0GK2/ucTQnv844y7twyJfEimhWR
	 BDxcNV//mcWLxIlUGd2lE3vQORnDAQySQCLnAZLGLJMDuMS2xbmzxKuf4KvsXK0IgakTP
	 Mu7vYWiwIZVkgtKInWI5jFynvmjmKYZpVXCVt40UkHeFiAaEMf6ZuHYx2e2UDcQRXGZOB
	 oCrg20ro0ybRqElI2pot6pTyToiZpW5JqL3U50pGAXNGXjg6wkVy67gF71raCJiSWsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GpeguLzt;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F9F4606A69E;
	Fri,  4 Dec 2026 04:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F9F4606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GpeguLzt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796358026; x=1827894026;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=CaivbwWyd5nZ1J+SJeJNSGtlEGtA61fUdtIppqQHuPM=;
  b=GpeguLztE57UIH/sXeK7rOk236oM5jL1h7n36wX5Xml6Oc6jsum4ztLf
   spEMFSciI7oXWaMIWIzjmHitHCgWSv8MHcPNxPz0oh9TSYturutLaDd4G
   eoIXNQ5c/L6lnm1XVbaVBGZNayBVDE4XNqFROTcKLeP9P1rRFFDr7koVr
   lgcY00Zzxx9pvP5GCEElfZ/t2gXs8ct/ytum2+zunaPaEK97MaEltDpwY
   tAkGcYE8b5KYo2Mv08+mhDZGiSDXXGUI1SWf9EkL9OciM/nanDXjaim17
   Aq6HeWshZVMQFKXydCWu1LGLbVDoYmlT7e2zNbwNCSmDgktqfRIz4LF6+
   g==;
X-CSE-ConnectionGUID: 1cMhXS+MTuape1PQHdKyzw==
X-CSE-MsgGUID: kGaAqTvSTEqrf3LkyK85jQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5247002"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5247002"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 20:20:25 -0800
X-CSE-ConnectionGUID: IM+DF04LScqiMSw8qedFpA==
X-CSE-MsgGUID: zjJZRIocTlii6koVS7JKbQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13845113"
Received: from senthil-nuc10i7fnh.iind.intel.com ([10.223.163.42])
  by orviesa003.jf.intel.com with ESMTP; 03 Dec 2026 20:20:24 -0800
From: Saranya Gopal <saranya.gopal@intel.com>
To: platform-driver-x86@vger.kernel.org
Cc: xi.pardee@linux.intel.com,
	david.e.box@linux.intel.com,
	irenic.rajneesh@gmail.com,
	ilpo.jarvinen@linux.intel.com,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH] platform/x86/intel/pmc: Update NVL PCD-H LPM telemetry GUID
Date: Fri,  4 Dec 2026 09:48:56 +0530
Message-Id: <20261204041856.848729-1-saranya.gopal@intel.com>
X-Mailer: git-send-email 2.34.1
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

The PCD-H telemetry GUID changed for the updated platform firmware.
The older internal firmware lacked support for s0ix-blocker/
substate-requirement output. When this issue got fixed in the
updated firmware, the GUID was also updated as per the client
GUID revision rule.

Update the NVL PCD-H LPM telemetry GUID in PMC driver to match with the
updated platform firmware.

Fixes: 41354f4c8a79 ("platform/x86/intel/pmc: Add Nova Lake support to intel_pmc_core driver")
Signed-off-by: Saranya Gopal <saranya.gopal@intel.com>
---
 - Tested this patch with the latest firmware and verified that
   s0ix-blocker and substate-requirement output are available as per
   Xi's suggestion.
 - The older firmware which had previous GUID is internal and not
   supported anymore. NVL mobile will support only the current firmware
   with this updated GUID.

 drivers/platform/x86/intel/pmc/nvl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/x86/intel/pmc/nvl.c b/drivers/platform/x86/intel/pmc/nvl.c
index 1ed02332dbfc..b8238c3dbcd5 100644
--- a/drivers/platform/x86/intel/pmc/nvl.c
+++ b/drivers/platform/x86/intel/pmc/nvl.c
@@ -12,7 +12,7 @@
 #include "core.h"
 
 /* PMC SSRAM PMT Telemetry GUIDS */
-#define PCDH_LPM_REQ_GUID 0x01093101
+#define PCDH_LPM_REQ_GUID 0x01093102
 #define PCHS_LPM_REQ_GUID 0x01092101
 #define PCDS_LPM_REQ_GUID 0x01091103
 
-- 
2.34.1

