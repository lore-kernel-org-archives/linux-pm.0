Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317058;
	b=pzp2oZj6TAWWOHr/e5yaPOk1B0DzAhNOo6Yw9XXd0I4w+vvSJoeg6pwoZlc37/zTmMoA
	 +tiDhRIriFM+UiRdsNpiaofAyTcHtjoP8KtPifeHXD4xKfZZ7hx6cshfa1UdUv2n8VGqj
	 7lIQfubZ4jHovdaLoH/5rJn8t/alEDKJWtsTbO+4cstZiFv2JpFFEenSCxF6j1Pz25CGT
	 Aqy4oCT56WHfyX/TTwBrWsjodk8ZKHjbl5pf43vhhrWnLlGZpiVL4BvY3cX8K7ZKrxj+Y
	 Z7pNbYF5tBjUm7g/il9X3jDlzypkA2krGd3MnyiCzX7PwvLN67MBGSwZePbkjGH/3oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317058;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VhVXZF0D99rNP9lOTfPdcjomU/v+inLGl0XCUB8j2Y4=;
	b=cu6k1VzTdZ+bdZDmH8g68ziY25RmsAaSBCmkLh0/lWluHMe2/bSiivaj8ERyXhFGs0Um
	 PlUdAKeLYOK06Ai2rmgOBSIJNvZDDSbUF6VCaMOMIRFhUpK5/o7Gm6/5yaxoEmBY2W2NU
	 nre9zTZq0frczkroOlr5FmCfxksmM9sNJLtabhrRXx0kptOWu4Qw/wyqCnk+rHtxnpdC/
	 fYYmgLWYSVqk4JOI5YNb3oer/RVOkGOBjx5yO/7H/OQMlCQXN0t7AOeH8vG4sS9WfvnwH
	 ZVRh9ZBN/gDoYA1RTSf0pgBFPApKt571e5uSzh8RKwY3TGG7bm6I/9aLvvkWKxlBxnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QmUUarmw;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B90C606A32C
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 16:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B90C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QmUUarmw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796317057; x=1827853057;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=VhVXZF0D99rNP9lOTfPdcjomU/v+inLGl0XCUB8j2Y4=;
  b=QmUUarmwCzVaxSlOhzCrGjSP7S7/8RUPuogykpon0VQw1WL6cjSFFyF3
   j+QIfZmCISKJHjZAXhugA084VOsBqPZpLxoQLyOjUAzOP4BbeaIGgXj97
   sJRQrGpqZl9NWifrqIgsHiPc4DLdxXnob3emTHI7J0sgIoOx9ukH1L93y
   S7QDHK8j3Skx5I3NIG58MPfZVb/TET51/axqsbfVMcBMPzyLSUC0CZUp0
   QmLyulYcYVVitgO/DE0mFYL7rw0SlPxHKkUQ1hS2C80SpQGFTkIm8K+2B
   AfEc+dyIrRkxVk74AEtbqSfsRLmb2w+3cahsH8dedvf+JZHQBwfmhLWPh
   w==;
X-CSE-ConnectionGUID: rBS3OUAFSJmIaCf2Vc+zMQ==
X-CSE-MsgGUID: ayAcZH2zQ6SN8+fE/ezj6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5391159"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5391159"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:57:37 -0800
X-CSE-ConnectionGUID: hpQO8UYjSTSvZP9VwFmgXw==
X-CSE-MsgGUID: h+/yomioQYu8MhBI+QM3vg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13687554"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa004.jf.intel.com with ESMTP; 03 Dec 2026 08:57:36 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id D7D0A98; Thu, 03 Dec 2026 17:57:34 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-pm@vger.kernel.org
Cc: Sebastian Reichel <sre@kernel.org>
Subject: [PATCH v1 1/1] power: supply: charger-manager: Unify the close of the comment block
Date: Thu,  3 Dec 2026 17:57:33 +0100
Message-ID: <20261203165733.1734052-1-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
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

Drop unneeded blank line and unify the close of the comment block.

Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 include/linux/power/charger-manager.h | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/include/linux/power/charger-manager.h b/include/linux/power/charger-manager.h
index 45e228b353ea..ff4d912af5c5 100644
--- a/include/linux/power/charger-manager.h
+++ b/include/linux/power/charger-manager.h
@@ -7,8 +7,7 @@
  * This framework enables to control and multiple chargers and to
  * monitor charging even in the context of suspend-to-RAM with
  * an interface combining the chargers.
- *
-**/
+ */
 
 #ifndef _CHARGER_MANAGER_H
 #define _CHARGER_MANAGER_H
-- 
2.50.1

