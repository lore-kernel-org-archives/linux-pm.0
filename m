Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928753;
	b=g7PU1rT9ORJfNaBtUwADbc64pN2zBVcwwSLn88GTVvj0qo1XkNJyXAZnGBIrfQSNWyGM
	 VKyrfqKIC4p/ZwaHnc2Pzx4hzvy3QXaBI6vEfX/Wc8pf4oSgr0TzY9e+J3bXs1EJEIn59
	 RjllTNNwX3TWOssVieC8R/rx/QkoCHw3hbN4/XUlBSzs2C4LS+fvUTeggRCpppKKDXpAc
	 C71hmw5qme3bV/bO0aXLE4hdtTSMKRFSNcFXm/9EJH5XuNGhCoEzpu8Xbh5O9N3QPloKs
	 1CQ+u6Vjebnru/cRohw2pTs3MfP/oalFh75j1/uf8q+eYZ4zBBegpYizOdT6Jw7D0gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928753;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JnoSI9Iv5ZHgM6XNSn/Zi0HLzdJsW46acyjU1GazVzY=;
	b=GcwBYC4Uikute1/l+e+My6ZNs/+jXiRRYZ4fwDbez1ne6VJ7bJaxOlyY2waWxUf7AWRJ
	 1NLOLnE/LZDauqH9m+qPF6FoYcnizgkr5+X2sswWlRLVOWA2zb9cWxyQwCPqwmor+LYLG
	 U/Qgg+bPvjAIXT5s4DxatuGe8L6BPyG1wWkFIVmM8Hm+22xeebLwuIibzjeLTu1Y4oiSq
	 9HJf8H3CbcQqXAmo3P/PiK1zsr4iQObXBtjpOkDaVQ6CA4rJ4PON+qLtXp/6FII5JY+2B
	 TVudJArqgSPaE/MKCImBX+LVLjfgHlE62If+QozTz4KBoJK/CynwQeGd4cCrURn09UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=BLQuZZ9p;
	arc=none smtp.remote-ip=115.124.28.5
Received: from out28-5.mail.aliyun.com (out28-5.mail.aliyun.com [115.124.28.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E5A1606A31A;
	Tue, 22 Dec 2026 08:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E5A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=BLQuZZ9p
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797928743; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=JnoSI9Iv5ZHgM6XNSn/Zi0HLzdJsW46acyjU1GazVzY=;
	b=BLQuZZ9p2HhW7GieEhrORAd/adjb42WtkjtNy+rKAaUUHIha2pNzSlKl88YtljPsARikNrsUZUi0LRP8joh0efk8u+QReGDmzjPAnjz4I9ml0PPI+7YGRO0Ij/3/goiyrXpQAKccOtYe/GU6eCrUjGFshPE2Q77+BwuWKO0NQ4E=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1165467|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00829907-0.00115607-0.990545;FP=13267133623219287904|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024148021;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kTV6s7H_1797928742;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kTV6s7H_1797928742 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 16:39:03 +0800
From: Liu Weibin <liuwb@xiaopeng.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] power: supply: ds2760: compare rated capacity index as unsigned byte
Date: Tue, 22 Dec 2026 16:39:02 +0800
Message-ID: <20261222083902.884772-1-liuwb@xiaopeng.com>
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

The rated capacity index is stored in a char array. On architectures
with signed char, values above 127 become negative and pass the bounds
check against rated_capacities[], then sign-extend to a large unsigned
index and read past the table.

Cast the index to u8 before the comparison and lookup.

No hardware testing was possible; verified with a userspace replica of
the affected code path in QEMU.

Fixes: fe0e3153acfe ("[BATTERY] 1-Wire ds2760 chip battery driver")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/power/supply/ds2760_battery.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/power/supply/ds2760_battery.c b/drivers/power/supply/ds2760_battery.c
index 49184fce26ea..5bd7f172a911 100644
--- a/drivers/power/supply/ds2760_battery.c
+++ b/drivers/power/supply/ds2760_battery.c
@@ -306,9 +306,9 @@ static int ds2760_battery_read_status(struct ds2760_device_info *di)
 
 	/* At least some battery monitors (e.g. HP iPAQ) store the battery's
 	 * maximum rated capacity. */
-	if (di->raw[DS2760_RATED_CAPACITY] < ARRAY_SIZE(rated_capacities))
+	if ((u8)di->raw[DS2760_RATED_CAPACITY] < ARRAY_SIZE(rated_capacities))
 		di->rated_capacity = rated_capacities[
-			(unsigned int)di->raw[DS2760_RATED_CAPACITY]];
+			(u8)di->raw[DS2760_RATED_CAPACITY]];
 	else
 		di->rated_capacity = di->raw[DS2760_RATED_CAPACITY] * 10;
 
-- 
2.50.1

