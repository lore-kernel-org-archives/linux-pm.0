Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496065;
	b=1gRCT7qLbD8O1RRzDw4SMgZewgjIwixXFi8EUY99QduK+vP9bARu/5wcssmSOpWZ5bkx
	 4AGqXdSaPdwmmu7F/DNkAHbTHX4NKtsSOLKc28VpAroRgkEz3tJCw/yCEZLs5ahY9nbFs
	 TpJClhOUI0Sq9X4m49aYkg2/My3LRytIulKUwwvEuSYBJRPK28yuInTc+/FL1xc1QyU1I
	 YhsJfuN4FBR9ZZHgEMuayrPuCOXmouiw8lS43eJ5XTXIh/7+Lf6GjDF1gUBdpy1Y6hb5a
	 q5xBhYg8eKerGk93uqMjouTQoAN8XgzIrW7FpSnPSqt7DhFbAm2ufH3AUgOzv5fNAaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496065;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=a9jTvlLL+FkYWURCDHR22rkcvrhf5+0kpyi/Kc4LgGY=;
	b=EV6Xn2rCGR0k7bUUeSRgfgSf0U1eE42Lyyu2/zvxC3JAkmmVVvMl5NUy7Pzw6v7Wpudr
	 jY2QOeef5qZO95++XYQdsRzEqh6xr8GVb8WY7MYKUf1e/sLsjSaZAoi9585Uq2SSIDYxL
	 GzLYUwCcCfBHEHn6clX7E9Mk/9mAUlcMEYQ4bTL+BiMaaF/PjkUxP5PPhvKVuTqj+xLRa
	 77zbYRCAYb3FyNWP2NZmLliY/mIn0SV19IYyoRTSZp2ZZRbUh6vP0IS7hi6kc1LfnhYWi
	 oEao3BZVhFUPcc69ppsWEsxDS/pn7mZsFnaxJ1N8rrbe65XwA2g4STCD3A9bweJKvNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hisilicon.com;
	spf=pass smtp.mailfrom=hisilicon.com;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF1E606A682
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 08:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF1E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hisilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hisilicon.com
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jqkQ15jwDzRhQR;
	Thu, 17 Dec 2026 16:26:01 +0800 (CST)
Received: from dggpemr500004.china.huawei.com (unknown [7.185.36.175])
	by mail.maildlp.com (Postfix) with ESMTPS id 72E9D40572;
	Thu, 17 Dec 2026 16:27:35 +0800 (CST)
Received: from whupemq100014.china.huawei.com (7.152.185.23) by
 dggpemr500004.china.huawei.com (7.185.36.175) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 16:27:35 +0800
Received: from localhost.localdomain (10.50.163.32) by
 whupemq100014.china.huawei.com (7.152.185.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 16:27:33 +0800
From: Jie Zhan <zhanjie9@hisilicon.com>
To: <cwchoi00@gmail.com>, <cw00.choi@samsung.com>, <myungjoo.ham@samsung.com>,
	<kyungmin.park@samsung.com>, <linux-pm@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>
CC: <linuxarm@huawei.com>, <tianyaxiong@kylinos.cn>, <zhanjie9@hisilicon.com>,
	<zhenglifeng1@huawei.com>, <zhangpengjie2@huawei.com>,
	<mojunjun4@huawei.com>, <prime.zeng@hisilicon.com>
Subject: [PATCH v5 2/4] devfreq: Use mutex guard in devfreq_add/remove_governor()
Date: Thu, 17 Dec 2026 16:24:55 +0800
Message-ID: <20261217082457.36761-3-zhanjie9@hisilicon.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217082457.36761-1-zhanjie9@hisilicon.com>
References: <20261217082457.36761-1-zhanjie9@hisilicon.com>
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
 whupemq100014.china.huawei.com (7.152.185.23)

Use mutex guard in devfreq_add/remove_governor() so as to simplify the
locking logic.

No functional impact intended.

Signed-off-by: Jie Zhan <zhanjie9@hisilicon.com>
Reviewed-by: Yaxiong Tian <tianyaxiong@kylinos.cn>
Reviewed-by: Lifeng Zheng <zhenglifeng1@huawei.com>
---
 drivers/devfreq/devfreq.c | 22 +++++++---------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/drivers/devfreq/devfreq.c b/drivers/devfreq/devfreq.c
index 9dd9ccc14714..836d83162266 100644
--- a/drivers/devfreq/devfreq.c
+++ b/drivers/devfreq/devfreq.c
@@ -1265,28 +1265,23 @@ void devfreq_resume(void)
 int devfreq_add_governor(struct devfreq_governor *governor)
 {
 	struct devfreq_governor *g;
-	int err = 0;
 
 	if (!governor) {
 		pr_err("%s: Invalid parameters.\n", __func__);
 		return -EINVAL;
 	}
 
-	mutex_lock(&devfreq_list_lock);
+	guard(mutex)(&devfreq_list_lock);
 	g = find_devfreq_governor(governor->name);
 	if (!IS_ERR(g)) {
 		pr_err("%s: governor %s already registered\n", __func__,
 		       g->name);
-		err = -EINVAL;
-		goto err_out;
+		return -EINVAL;
 	}
 
 	list_add(&governor->node, &devfreq_governor_list);
 
-err_out:
-	mutex_unlock(&devfreq_list_lock);
-
-	return err;
+	return 0;
 }
 EXPORT_SYMBOL(devfreq_add_governor);
 
@@ -1324,21 +1319,20 @@ int devfreq_remove_governor(struct devfreq_governor *governor)
 {
 	struct devfreq_governor *g;
 	struct devfreq *devfreq;
-	int err = 0;
 
 	if (!governor) {
 		pr_err("%s: Invalid parameters.\n", __func__);
 		return -EINVAL;
 	}
 
-	mutex_lock(&devfreq_list_lock);
+	guard(mutex)(&devfreq_list_lock);
 	g = find_devfreq_governor(governor->name);
 	if (IS_ERR(g)) {
 		pr_err("%s: governor %s not registered\n", __func__,
 		       governor->name);
-		err = PTR_ERR(g);
-		goto err_out;
+		return PTR_ERR(g);
 	}
+
 	list_for_each_entry(devfreq, &devfreq_list, node) {
 		int ret;
 		struct device *dev = devfreq->dev.parent;
@@ -1360,10 +1354,8 @@ int devfreq_remove_governor(struct devfreq_governor *governor)
 	}
 
 	list_del(&governor->node);
-err_out:
-	mutex_unlock(&devfreq_list_lock);
 
-	return err;
+	return 0;
 }
 EXPORT_SYMBOL(devfreq_remove_governor);
 
-- 
2.43.0

