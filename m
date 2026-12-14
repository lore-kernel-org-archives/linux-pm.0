Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253446;
	b=JoLfeEC0SI8kjGMgTMubi0hXsJxupQpEagc0MtL+vrmokztxjN4niDI7HjtU5G9paR66
	 B2jnCVoyJ7i3dc5DfLpAW4QcjVUlKj/lVM3JZVT6BxwW0bAk8rfmqRo4EeDRlhcnAB+/S
	 /WlvEVEKb53+IFENCdjlhsc5Lw0WMEMBZkgzqfjuwfsE9BucYUXCA+J4qhrSYBbfG1X78
	 SScCubGs0IdCvrp5ocYWwkXW820xR94QtfogbLjx/VvWs+RC8jsFl43fUopPGAzC8kO6W
	 fYBvtfUMTygpnWV76Rb5XT77SNV4pHP7aeUSzCdIeTB/9B736azDXcTT7PQKn5bOLbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253446;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=SbuS/singuwIxZiQ0d54R0K+jHLr74voKrJXoSAtT5o=;
	b=0/yhPS3qgHdgNicXSYqHE0AYbFpNKjo3vyTaOaLKyOl877lt1oX66mSa/rsAduRO+TEX
	 Rx08gVnwFcK9Z6vlY723E4APSG1csBKpwgdIObGuck+QjZlTRUK6VlVraPunifrQGtwpY
	 hToRTgQcQCjusb66lu0UsjWD8FTA8aCixrIWB/DRpMs/M6BLjYbTCdlUQncFJ+otnCTg6
	 Mtu+e+4XGdu9PHaW7RFa3yXyqIIiPKg6RGEbLbeCmORTuX/4XQbmK9iHMjtrYZKQhdZT1
	 DQttMeSfvgVM157WtcJb8CRHBwmzAvYuy/AG4qLjwRYkXs801K4+4W+mruT85+5vzUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=zcSmxgwM;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA61C606A31D;
	Mon, 14 Dec 2026 13:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA61C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=zcSmxgwM
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=SbuS/singuwIxZiQ0d54R0K+jHLr74voKrJXoSAtT5o=;
	b=zcSmxgwMR1YsOSnOylrcg8KdEJv9WKmKDpbTGEL9pcPIx249n34w16qtRyQvABZzMCIvJP5hV
	fijwmOTYsd0JUDPXlvqJUfYBOaU28clLC3+/rUc9LpV15k6W+bLSTVdc6EnytWTUj8ihAbUts0G
	dcmZY5bQe+lXUG14P1MehO0=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jp0hQ53Z5zRhT3;
	Mon, 14 Dec 2026 21:02:30 +0800 (CST)
Received: from kwepemr200004.china.huawei.com (unknown [7.202.195.241])
	by mail.maildlp.com (Postfix) with ESMTPS id A9B0F4057D;
	Mon, 14 Dec 2026 21:04:02 +0800 (CST)
Received: from huawei.com (10.50.163.32) by kwepemr200004.china.huawei.com
 (7.202.195.241) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 21:04:01 +0800
From: Pengjie Zhang <zhangpengjie2@huawei.com>
To: <rafael@kernel.org>, <christian.loehle@arm.com>, <lenb@kernel.org>
CC: <linux-acpi@vger.kernel.org>, <linux-pm@vger.kernel.org>,
	<linuxarm@huawei.com>, <zhanjie9@hisilicon.com>, <prime.zeng@hisilicon.com>,
	<wanghuiqiang@huawei.com>, <xuwei5@huawei.com>, <zhenglifeng1@huawei.com>,
	<yubowen8@huawei.com>, <zhangpengjie2@huawei.com>, <wangzhi12@huawei.com>,
	<mojunjun4@huawei.com>
Subject: [PATCH] ACPI: CPPC: Tolerate a zero Guaranteed Performance value
Date: Mon, 14 Dec 2026 21:04:01 +0800
Message-ID: <20261214130401.2124360-1-zhangpengjie2@huawei.com>
X-Mailer: git-send-email 2.33.0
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemr200004.china.huawei.com (7.202.195.241)

Commit 32299b29a887 ("ACPI: CPPC: Validate _CPC entry and control
semantics") added a range check for Guaranteed Performance when the
corresponding register is present.

However, on some systems, _CPC provides a non-NULL descriptor for
the Guaranteed Performance register, but the register reads as zero.
This causes cppc_get_perf_caps() to return -EFAULT and prevents the
cppc_cpufreq driver from initializing.

Since cppc_get_perf_caps() already reports zero for Guaranteed
Performance when the register is absent, treat a zero readback the
same way and only validate nonzero values.

Fixes: 32299b29a887 ("ACPI: CPPC: Validate _CPC entry and control semantics")
Signed-off-by: Pengjie Zhang <zhangpengjie2@huawei.com>
---
 drivers/acpi/cppc_acpi.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/acpi/cppc_acpi.c b/drivers/acpi/cppc_acpi.c
index f6b457c21b25..d2395023bbf9 100644
--- a/drivers/acpi/cppc_acpi.c
+++ b/drivers/acpi/cppc_acpi.c
@@ -2963,8 +2963,7 @@ int cppc_get_perf_caps(int cpunum, struct cppc_perf_caps *perf_caps)
 	    high > U32_MAX || low > U32_MAX || guaranteed > U32_MAX ||
 	    nom > U32_MAX || ref > U32_MAX || min_nonlinear > U32_MAX ||
 	    high < min_nonlinear || min_nonlinear < low ||
-	    (CPC_SUPPORTED(guaranteed_reg) &&
-	     (guaranteed < low || guaranteed > high))) {
+	    (guaranteed && (guaranteed < low || guaranteed > high))) {
 		ret = -EFAULT;
 		goto out_err;
 	}
-- 
2.33.0

