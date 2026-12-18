Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.70.160.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558166;
	b=A1lz/Hvv3qOY6QF+WAscDVweQWfVcKSTqYJA6Jlibo703NjfgXj08S/3mVrFwiIJ9Sq5
	 hFCfKxXR0sSeuA48kpQDdivRRK4BRpI5b2nMLtSufYZbliVqKi4nKwXbNrMpeRyv96l6l
	 uyVUgMUQN8FdsTafchNWk1HxLf2K0cPrNGDfHruLFqPAgnlKjRs2uNbCSBrahRO+Fb9Xn
	 mpb6i/y4NUE4Yr75LS4O6DduWajSTsttZso6wMNdmFMexvDbBDHkP+hqzl650ws0OgoL8
	 PR2mD+xXRj1U3XLDWeY5Ob87zK58U5dP4vB2gDG3HkfBm6eG760Ww0QCJOctyIxkZEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558166;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Ykg6voiuZenIwKUM0B4On+1LTJhrryNm4y0v6AQze9g=;
	b=baDp2rQS+yLlGH1yMUwRbqvroRWoOMNAF9ikkK0/zuY7IbplpB2sYzHUgkVNiXxZ+6v5
	 0FrUCLsze7AFPTWlR2QpgfaDhES1JrGVHmNl5t+u2GV1dXA3AGiLZ1zb4mTpe+eiZsKuG
	 zpzojx0aOQAYuMRKYkyuVJ03oMzVmV/z2/RCNPtxg0nQRiS7GHvAqFYPSypqLSMIQ4ysE
	 Htl5it8gpbC96HIZFrrwagdlddZas/IMs6RDIg8Kh3leaEa1qNJnYQ0CzCJ6pAP4PJdXN
	 SxBDQoGm3UFQOuDQ0rM4lnAJIAWj1PZ/0/na8XxwJQhjtV5IiNgWG+pTwGzBbooNGDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=honor.com;
	spf=pass smtp.mailfrom=honor.com;
	dkim=pass header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b="kGUFpk/E";
	arc=none smtp.remote-ip=81.70.160.142
Received: from mta21.hihonor.com (mta21.hihonor.com [81.70.160.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03F7606A31D;
	Fri, 18 Dec 2026 01:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B03F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=honor.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=honor.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=kGUFpk/E
dkim-signature: v=1; a=rsa-sha256; d=honor.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=To:From;
	bh=Ykg6voiuZenIwKUM0B4On+1LTJhrryNm4y0v6AQze9g=;
	b=kGUFpk/E1qH9K5F28d6Gfn0SGZp4WlYGZMDaPMOuRWMwMLHDszubi7wqMH5kAwwjwy/+uKW7A
	HGF6f8KKXTj2ZkwAAIt2+RUKFgKJYXKbvYRJyVmL11PeO/iln1dIjrsViY3M+NF7DNIpKOcJDF8
	Oeo+YYZNKXKB50xAl5fwxJc=
Received: from TW005.hihonor.com (unknown [10.72.0.123])
	by mta21.hihonor.com (SkyGuard) with ESMTPS id 4jr9Q35slBzYsFWl;
	Fri, 18 Dec 2026 09:42:35 +0800 (CST)
Received: from TA002.hihonor.com (10.77.230.8) by TW005.hihonor.com
 (10.72.0.123) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 09:42:35 +0800
Received: from localhost.localdomain (10.144.6.68) by TA002.hihonor.com
 (10.77.230.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 09:42:27 +0800
From: ZhangCan <zhangcan6@honor.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>
CC: Len Brown <lenb@kernel.org>, Pavel Machek <pavel@kernel.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, Danilo Krummrich
	<dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	<linux-pm@vger.kernel.org>, <driver-core@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, ZhangCan <zhangcan6@honor.com>
Subject: [RFC PATCH] PM: wakeup: export wakeup_sources_stats_open() for in-kernel consumers
Date: Fri, 18 Dec 2026 09:42:32 +0800
Message-ID: <20261218014232.3439197-1-zhangcan6@honor.com>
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
Content-Type: text/plain
X-ClientProxiedBy: TW006-1.hihonor.com (10.77.215.153) To TA002.hihonor.com
 (10.77.230.8)

Wakeup source statistics are currently only provided through the
debugfs file, as text.

This patch makes the open callback used by that file,
wakeup_sources_stats_open() in wakeup.c, globally visible and exports
it with EXPORT_SYMBOL_GPL(), so that in-kernel consumers can reuse the
seq_file implementation.

Use case: our kernel modules read the per-source counters
(active_count, event_count, total_time, max_time) to analyze standby
power consumption and to take different actions for different wakeup
sources at runtime.

Why not the existing interfaces: on commercial devices the
wakeup_sources information cannot be obtained: the debugfs node is not
accessible to unprivileged userspace, so a userspace process cannot
read it and the data cannot be forwarded from userspace either.
Reading the file from the module itself requires filp_open() plus text
parsing, and that textual format is not a stable input interface.

Would exporting this open callback be acceptable? Is there any better
suggestion?

Please let us know the preferred direction; we will update the patch
accordingly.

Signed-off-by: ZhangCan <zhangcan6@honor.com>
---
 drivers/base/power/wakeup.c | 3 ++-
 include/linux/pm_wakeup.h   | 2 ++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/base/power/wakeup.c b/drivers/base/power/wakeup.c
index 80b497de2deb..e8fc6c666021 100644
--- a/drivers/base/power/wakeup.c
+++ b/drivers/base/power/wakeup.c
@@ -1155,10 +1155,11 @@ static const struct seq_operations wakeup_sources_stats_seq_ops = {
 	.show  = wakeup_sources_stats_seq_show,
 };
 
-static int wakeup_sources_stats_open(struct inode *inode, struct file *file)
+int wakeup_sources_stats_open(struct inode *inode, struct file *file)
 {
 	return seq_open_private(file, &wakeup_sources_stats_seq_ops, sizeof(int));
 }
+EXPORT_SYMBOL_GPL(wakeup_sources_stats_open);
 
 static const struct file_operations wakeup_sources_stats_fops = {
 	.owner = THIS_MODULE,
diff --git a/include/linux/pm_wakeup.h b/include/linux/pm_wakeup.h
index 41e8f344a205..631722a73317 100644
--- a/include/linux/pm_wakeup.h
+++ b/include/linux/pm_wakeup.h
@@ -259,4 +259,6 @@ static inline int devm_device_init_wakeup(struct device *dev)
 	return devm_add_action_or_reset(dev, device_disable_wakeup, dev);
 }
 
+int wakeup_sources_stats_open(struct inode *inode, struct file *file);
+
 #endif /* _LINUX_PM_WAKEUP_H */
-- 
2.34.1

