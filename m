Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308156;
	b=elWPXRcSG/mU+63MRnAHcsmvE9YiS4yWrzBSv3NxRR/N8N3eIirlWD0oBukP/yNFYV6k
	 oHEYHEFZc5z9ZCDExGsAwxifTXRYT05XhkGK54GUz67LeWGfPhEvYi9F4tOLAbdSvNyKK
	 3Bp3vyQe8QpUgYahImyF0r4da+jeNsHqYMX9tsP+ZtWCJYa2RDxgYsVlrFWC4jzcVu+OZ
	 cntCWIpJQsb6SPbimAyOLNLLrw9WHzlWZh/Eq+ki4WCykVKnkbcMooLmPE4ZPP9xBWLTC
	 +m4Il7FgnfBbn6LnswaV4beWbHkH0E3iDX7F05qK73pdMV7FqFfPt7liiTmEUXf87Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308156;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Q7+JDVdtGms4MwxqjfQGPdVcYFcmn6ExrsukvEwCjtE=;
	b=JLi3g2jQUgv/ZAZxZhXLQdqACBEb7HgNX+9kHez0PiSn6iIeCHdcJTtPsSPCWQDR6mou
	 2Cpwpsyhh/+zMv3ZEroCK4LHIubnJAtpFadiTdbCPK3rR7Fu73lQm3oVz7eyWKm+pB+G2
	 401EqdH76MevkGHzoq6+VASQaHhz5Z1ph9y+K79kl56bRJ9ep8i186HeSNYZ/n44NfkLe
	 xzDNnbR34bfkuWaawf1rWef0TVilLZt+KUWlL6rnyjP8vrfg2CNV2lEDxdkl72C5+SZIG
	 f+QPUH8GdImLVVFJTSQMuvY7UiWNgITGrd5ErJFEi9smfNxCt58FRf02KsatFVmc49Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=WUg+d3xi;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D0B606A322
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 14:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4D0B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=WUg+d3xi
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56fe9509a;
	Thu, 3 Dec 2026 22:29:05 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: sre@kernel.org
Cc: krzk@kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH] power: supply: Fix potential work requeue during unregister
Date: Thu,  3 Dec 2026 22:29:04 +0800
Message-Id: <20261203142904.917453-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa23c4f141f03a2kunmd11fe6afabfb
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDT0wdVhpKQ0IYHk4YTUseGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=WUg+d3xixbaJKWYHwZcHM5srYhT7N0663gl3Fp1+tJlC/ahzZd9a3Xc4v01+h1Dj7dbGljbzy0sqRoKIS7rtYUFKs/QCdKZRpSGZoLJW1yjZ5/wPZ6DBb2FTntZouiK4uvDBMbtxzrlxe+oEu2/3srbHGuCMkWrSPQSbk4eD8s4=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=Q7+JDVdtGms4MwxqjfQGPdVcYFcmn6ExrsukvEwCjtE=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

The deferred registration work calls power_supply_changed(), which queues
changed_work. Cancelling changed_work first allows the deferred work to
queue it again before the power supply is released.

Cancel the deferred registration work before cancelling changed_work.

Fixes: 7f1a57fdd6cb ("power_supply: Fix possible NULL pointer dereference on early uevent")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/power/supply/power_supply_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 1cc203f2780b..5a9ae56c14d0 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -1958,8 +1958,8 @@ void power_supply_unregister(struct power_supply *psy)
 	scoped_guard(rwsem_write, &psy->epc_sem)
 		psy->removing = true;
 
-	cancel_work_sync(&psy->changed_work);
 	cancel_delayed_work_sync(&psy->deferred_register_work);
+	cancel_work_sync(&psy->changed_work);
 	sysfs_remove_link(&psy->dev.kobj, "powers");
 	power_supply_remove_hwmon_sysfs(psy);
 	power_supply_remove_triggers(psy);

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.43.0

