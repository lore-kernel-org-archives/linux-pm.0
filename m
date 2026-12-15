Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334301;
	b=n8KnePZn8nlBH5Sia5nRV66wJa1zjp92/gLxINeETFh5UFIo3pfhhK6ki0LXsoZFSIUB
	 bUQ5Qv7gdEX/+vxbHm6abCOHJ7VB0SBre5c4jQ8rVROAp2RUoyToiSNaz8SByMIuJsvTi
	 8g1tepC8vXnxPp54pPkQcEWy1OvM81xDfG3V468JgJRw1Xb6296Y+M5RPlG4IMRZQjaLT
	 eiPAgweCRUcWSr29Tacg42cIVfLjn0em03pFAUWFWIHqkaTji5BnekHoCdlrPFNyGR0fd
	 TR4oxGfW9mr1ymijW9WcNkZF+gSkHWWxKMPWlRihiKnvVBQaXLjRzflEwGjFal46d7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334301;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=zvSA/3lDf+AJxvzAFw+WCn4+pes7mJY07ll+9HitcHc=;
	b=F/bfuJkzykQCsLA1KFNiNVewHVnOwMSEGbLAcnmfWEXv1Z8KaEEDjrvlW381pTeGLc+7
	 59sC6P1Oph2LfCs6cNr13NHLqzdkU277fXjt3PMFfzuBLvJA2dosvweEDdIRI3WxiK1os
	 e8enGEO/WkzU1TL+gM0VGiL9qMt+X2uB1ZchtZ3E2zGKkUSyBJvb8PCANZ6EaH+BQ+90L
	 ZP/earNU20ys0RssMlQbb0DzaaaWZfsYCPPT7f1khWU6jq1vELYtEJ0rL4zW+RYnb0AVn
	 InckstTotdgzCle7X7TRVWENq2X5JLrFWQY5bUcQkk7w9QvCCd8LL2mJV4rGjmx/MTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=jKFRFcRB;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 668E9606A31D;
	Tue, 15 Dec 2026 11:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 668E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=jKFRFcRB
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=zvSA/3lDf+AJxvzAFw+WCn4+pes7mJY07ll+9HitcHc=;
	b=jKFRFcRBCV5BhnjlEyl2QsjwL7YuTxWSh7nvJ1TsPWH7fe8/+DnbED83QYyBSi7hGFNRb6yxQ
	iCt2FR0C0d4Kd7hM9dGK6ye9170XaWm/4F3OTgaf4a8iZrQrhJimyc9jcGIbLZOdjeiSkB/quh4
	irB2WiAF+0WA8+RMzUpgO8w=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jpZbY4bb9z1T4ft;
	Tue, 15 Dec 2026 19:30:17 +0800 (CST)
Received: from kwepemr200004.china.huawei.com (unknown [7.202.195.241])
	by mail.maildlp.com (Postfix) with ESMTPS id 2E77440588;
	Tue, 15 Dec 2026 19:31:36 +0800 (CST)
Received: from huawei.com (10.50.163.32) by kwepemr200004.china.huawei.com
 (7.202.195.241) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 19:31:35 +0800
From: Pengjie Zhang <zhangpengjie2@huawei.com>
To: <rafael@kernel.org>, <christian.loehle@arm.com>, <lenb@kernel.org>
CC: <linux-acpi@vger.kernel.org>, <linux-pm@vger.kernel.org>,
	<linuxarm@huawei.com>, <zhanjie9@hisilicon.com>, <prime.zeng@hisilicon.com>,
	<wanghuiqiang@huawei.com>, <xuwei5@huawei.com>, <zhenglifeng1@huawei.com>,
	<yubowen8@huawei.com>, <zhangpengjie2@huawei.com>, <wangzhi12@huawei.com>,
	<mojunjun4@huawei.com>
Subject: [PATCH v2] ACPI: CPPC: Tolerate a zero Guaranteed Performance value
Date: Tue, 15 Dec 2026 19:31:35 +0800
Message-ID: <20261215113135.1983020-1-zhangpengjie2@huawei.com>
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
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemr200004.china.huawei.com (7.202.195.241)

Commit 32299b29a887 ("ACPI: CPPC: Validate _CPC entry and control
semantics") added a range check for Guaranteed Performance when the
corresponding register is present.

On Huawei Kunpeng servers, _CPC provides a non-NULL SystemMemory
descriptor for the Guaranteed Performance register. Firmware leaves
the register uninitialized. It reads as zero, which is below
Lowest Performance. As a result, cppc_get_perf_caps() returns -EFAULT
and the cppc_cpufreq driver fails to initialize.

Since cppc_get_perf_caps() already reports zero for Guaranteed
Performance when the register is absent, treat a zero readback the
same way and only validate nonzero values.

Fixes: 32299b29a887 ("ACPI: CPPC: Validate _CPC entry and control semantics")
Signed-off-by: Pengjie Zhang <zhangpengjie2@huawei.com>
---
Changes in v2:
- Describe the firmware behavior on Huawei Kunpeng servers in the
  commit message.
v1: https://lore.kernel.org/r/20261214130401.2124360-1-zhangpengjie2@huawei.com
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

