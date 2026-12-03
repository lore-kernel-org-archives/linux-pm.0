Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317309;
	b=XV69TzC9YlJPsNncgkd5jCM7PN+Ds60c/NA7Y4tRF2CtCnXEC8yMG+8SIgcHpKseMXCN
	 EsjYgrt8xFZNJLUvueSAPqUqpB/ABcYmfRzo2xma1wc18ZciLx7SF/KAU3xeHEN4Zsn3I
	 tGydKL1qsVEVqVfTSRirFLyt3wT4myyKzLVJo4GnlCtv+M6ls872U3FCucA2MZL3AKTMc
	 cr8EiLobGqqPMYIQnwuF5Du8C90Gr+gist0rnvJHb3UA0J3eLc12tdVREawLBdHy0E1xE
	 tu6lfsiewMhYlxQkMrXAE3/MUxOh5b22Z5DUh6HaSYS26gGXb6G2JmEweD39c6/oz/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317309;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AOg+DAFv83529Vltb1x3aOUX3d9NpbDFwmH8vvnVmPg=;
	b=yPGRwEmTHOy1VfsBLTlMkEYtOdcwOLZ8wNGSZtRHMcNoWy7ugdFUIauRgCbX4mpTwXan
	 4lXuYbH9jL6h27Vv/ekorB/RYyY3ea/nz4hDJ1U6OWaK7aUyg4hdDxO8GFl3pVxi2t6dh
	 7rckH2MHLqLlr6NPD2jLJpwNAyAsPqCCp9bt2l6mSjeWqN5HJNvM00uZ5YowzIxCFn/qE
	 dhWelibaD4VFk0yUkQcbtFPiNcHZb+6Oksx7NUHSVVTRAdG0h7flmON0lW0BaO9l+oJ7o
	 bZgh0eNDwgkz6WkjQFaTr3GU0cis3rLkOEJflFEJQiNXdunNViQi/+2fW8MDvta6/9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jR8NpTP1;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF28606A322
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 17:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF28606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jR8NpTP1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796317309; x=1827853309;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=AOg+DAFv83529Vltb1x3aOUX3d9NpbDFwmH8vvnVmPg=;
  b=jR8NpTP1SDGxe+jjMhSmyS7da7NMDgVzc/hh5kQV1o+zFvXPGCufq5Uy
   69wWxCIVJUEZjwE4Lok2wGZhGRroqWiV9Ocqsq53LCreTl1xtzMHpNiZq
   jUAID354PmRnavPkW4wFI3nCeNMOdq5fwnYgg2rzn9g9p18qk6xQsyN0i
   86yzH8PZv9fRogmvyXyPfwvUDmG+Yk3UFkbbFzw5M1cy735Mt9/FQMFmw
   zy+DP0MRvswd1YDg6piHx7EzhPH6ucXJSE3alx385z8fz9enq5TbFltRx
   bP68X5PW/V8VA+O7VgaeQ2Lh2SEzxVny9mEJ179FcblGdBx1nQkO0Li5u
   Q==;
X-CSE-ConnectionGUID: bUsvOblvRJGbsvhoUfq+hg==
X-CSE-MsgGUID: Q3p/ERBQTjClqzYVqLFlBA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5302317"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5302317"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:01:48 -0800
X-CSE-ConnectionGUID: 8tOkSLKSRWS9efwpG9ftiw==
X-CSE-MsgGUID: TJcd0yLSRq613yGhw1DK1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13693125"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa005.jf.intel.com with ESMTP; 03 Dec 2026 09:01:46 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 28AD298; Thu, 03 Dec 2026 18:01:45 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-pm@vger.kernel.org
Cc: Sebastian Reichel <sre@kernel.org>
Subject: [PATCH v2 1/1] power: supply: charger-manager: Unify the close of the comment block
Date: Thu,  3 Dec 2026 18:01:29 +0100
Message-ID: <20261203170143.1734631-1-andriy.shevchenko@linux.intel.com>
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

v2: also fixed C file

 drivers/power/supply/charger-manager.c | 3 +--
 include/linux/power/charger-manager.h  | 3 +--
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/power/supply/charger-manager.c b/drivers/power/supply/charger-manager.c
index b688623a20d0..2c67d7bc3491 100644
--- a/drivers/power/supply/charger-manager.c
+++ b/drivers/power/supply/charger-manager.c
@@ -7,8 +7,7 @@
  * during suspend-to-mem.
  * Charger manager depends on other devices. Register this later than
  * the depending devices.
- *
-**/
+ */
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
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

