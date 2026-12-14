Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.19.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245685;
	b=1vc07/wX7waWhgaJFFmHdo45kFg8MBrHo8xb6tGe3AzivynpW8/dA+rJCsPoex3PodpB
	 qW0F0fqFAByaNAA5hMQBYxb2nuHijeVUGmYOGOt7sIYhvZfEZLrH+7dW6JgFR9E2SgO3F
	 I8j/CcHide7g+yMwAGEnMbBsA/l+rS+kAdPkQ+tiWYd5Iw2bhx98MlakiwQLnxatLFHB3
	 ZEHNuRpXUjn06fyh6rGyvnTdgAFcBBQu31NHIBzrPASUmlulm2B9jp/dTQNL0iX57G72Q
	 ZTk31HNXVkw1vMcOft+QpYGNwCNhMNHbHSipr6YG8kJbR+NPVfhDBDFUVeW1uokZ/5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245685;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=PHehhX4yeUBWaEn/JBu+rdG9cbi2mLysU1LnVXzjQT4=;
	b=jJmdJjlK2/KxLgNjgw2BTKqLifmIK3NR/yx2TxEnVZws/9i9fgA60Z2ltzExuyquJd8M
	 NvVSsl1mbfQ1cAkXwZvc4T62vgYHM/HaSYriQhVMsR3AEMimMFvsXXa3cgIz3o6NMkzBQ
	 dYMh9tTCu45P8kXJJBgC0tWOdqV3VW3OBvaOT5ghjcoVeZ7dg1znsRfghNNG0h2JFh1V2
	 VO9pYjuGrsHheN9a2NwpKnw81cE6DeCwMyjPl41vQ6x2wLZ8zxNyxlU7T/3X15KS47Q6G
	 59PeLqvvAe/jUUF7PG8GaCVP84SZ9Np6SlDIsOJMf/akzT0vHlC2+iubCKvyIVDYhHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=EYYqOTyf;
	arc=none smtp.remote-ip=54.207.19.206
Received: from smtpbgbr1.qq.com (smtpbgbr1.qq.com [54.207.19.206])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6012C606A31D;
	Mon, 14 Dec 2026 10:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6012C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=EYYqOTyf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797245635;
	bh=PHehhX4yeUBWaEn/JBu+rdG9cbi2mLysU1LnVXzjQT4=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=EYYqOTyfIiOOgcn6aXa8fYoO2k7yDmA4bT1xvH1TRw/HL5noV2qZpFeZRtduO6iDi
	 1ljGxaTRPkSQoLnwvpPUHFwyDcNcBo1rEdCqrwpz+zq7AexS9B4i1kZ4IqSkLALQEc
	 XxCB0gLcdRlAZigbDjjE04xX2vyFc2ccllSH88FQ=
X-QQ-mid: zesmtpsz1t1797245624t75d75afa
X-QQ-Originating-IP: 0osbGQr2k4Mv/ZdTcfi5Ql6g/KaIFGD3d0YM7detQ1Y=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 14 Dec 2026 18:53:42 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 8745609092574754491
EX-QQ-RecipientCnt: 10
From: Jiangtao Liu <liujiangtao@uniontech.com>
To: Marc Zyngier <maz@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>
Cc: Radu Rendec <radu@rendec.net>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@uniontech.com
Subject: [RFC PATCH v1 3/4] PM: hibernate: Identify syscore resume in the restored image
Date: Mon, 14 Dec 2026 18:52:09 +0800
Message-Id: <20261214105210.669966-4-liujiangtao@uniontech.com>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20261214105210.669966-1-liujiangtao@uniontech.com>
References: <20261214105210.669966-1-liujiangtao@uniontech.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: Oe7TB2hVfwKul0YZrXxeNHHzI3rIva0bqG/y8LjBrMAi4/8DoqjBFlBG
	cFPKC5Eq8uW9K0cBVKyEBq+g9B8TgCJ6FRPJFpNDxiamRiu+GMGCv1MSwhukr5yBVax80s6
	V3iyp6ncSBSlfoR5afvFEz34fSDWa27521qLcmCsZ8nnmTrKNvPCyRL6utUBs/x/dlCZEKG
	xKZFy7jzKuD70cEs0lepqi9gTt7/NC8zTL1cLDOW6p3V3r9ObawOhlJa3vcVq4xBU6pYUuv
	5y4JeI3gFQLP7ZR68WxlynIQJHcjIxtEZKlostC1FuYKgBxBeyD/mxnkiDaAMmJ9NqDU5r1
	nruSGOjna03arRRN5BflfygbHrud2Y/EkOvuaUQ+VCiPVnj7GkCBUmHzieQECljZAuv/HS0
	CI1n+qHGTioyMKIWVyJLeGye/s73fXKMstYbNvLmmRr/oy2RBEE0IHMxmYjQz4BIEwUfPG+
	BpqHidapUN57RGDFFDnjCyGipO1iKgmDdGgIjk+NKfshZ8RCG7XD3HCLhUayfMqpd6D9kcU
	VD+ipIsXHXoMRlrcIsKAt3/s1GWA4o8xo2z8GkfDKowobKaBWDpR2G5AxJng4gmsg6DihJ6
	/Jp9O8QNYygKWHTJwA9UTX56zAzivufnHiABF5uWP/+R+NN0TLA+pxOvequAKN4XHOoH3sQ
	hWSOs03TEPznBu6vO60akyO9M4KrD5DgSGaWNZ0Upgqy9/34z5+kALmJs27G2PYhD+KhkRX
	Fp+FsMbzb/KXaCZiaDqz0B8JfPOQmL5+HYLTefvXMtJnogQ10+j+JTqGZNFAMFaFD50zebv
	EkXJk0JmRDthRrH3IC6vjcrlgIanXUIBVOON7kYubhIbHzvQ8HpIijQ9h4CvMBNmEX24Zng
	n+O2GywZQFmKRxqKoE408zTsecIKDHiDoxl5kvyDi/TnNwKM+V1kL/SlqEtIQpWFmBed9Po
	gB3uf67RRE10r1dFz2D4kOzCZU/pBw3xTq2OCSj4E6GEj817ElyjEdRkxg3996tL+2iQdhw
	USPnJHjPLdPMVNTgSgUJ8jcZasOu7RoE1KZ3llWtHfU0gZXW8YeDsMoAlt/eAIdj3MGsxZ6
	2qtxQwjC1Gpk2G3bPyM+8N+PyipT39tw65cEhk6txdO1/6YadwrJ3BUzXp8Efybv5V1XaYl
	1KiP
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

Syscore callbacks run both when returning from snapshot creation and
when resuming a restored image. Only the latter may have hardware state
programmed by a different kernel. Testing in_suspend alone also catches
ordinary suspend and early aborts.

Expose a predicate scoped to syscore_resume() after a successful return
into the restored image. Leave it false on the early Power_up path.
The GIC ITS driver will use it to reconcile redistributor table bases.

The OpenCode AI assistant helped draft the implementation and changelog.

Signed-off-by: Jiangtao Liu <liujiangtao@uniontech.com>
---
 include/linux/suspend.h  |  2 ++
 kernel/power/hibernate.c | 10 ++++++++++
 2 files changed, 12 insertions(+)

diff --git a/include/linux/suspend.h b/include/linux/suspend.h
index a381502..aeb2b2c 100644
--- a/include/linux/suspend.h
+++ b/include/linux/suspend.h
@@ -392,6 +392,7 @@ extern u32 swsusp_hardware_signature;
 extern void hibernation_set_ops(const struct platform_hibernation_ops *ops);
 extern int hibernate(void);
 extern bool system_entering_hibernation(void);
+bool hibernation_syscore_restoring(void);
 extern bool hibernation_available(void);
 asmlinkage int swsusp_save(void);
 extern struct pbe *restore_pblist;
@@ -412,6 +413,7 @@ static inline void swsusp_unset_page_free(struct page *p) {}
 static inline void hibernation_set_ops(const struct platform_hibernation_ops *ops) {}
 static inline int hibernate(void) { return -ENOSYS; }
 static inline bool system_entering_hibernation(void) { return false; }
+static inline bool hibernation_syscore_restoring(void) { return false; }
 static inline bool hibernation_available(void) { return false; }
 
 static inline int hibernate_quiet_exec(int (*func)(void *data), void *data) {
diff --git a/kernel/power/hibernate.c b/kernel/power/hibernate.c
index e365e44..e61f2e3 100644
--- a/kernel/power/hibernate.c
+++ b/kernel/power/hibernate.c
@@ -48,6 +48,14 @@ dev_t swsusp_resume_device;
 sector_t swsusp_resume_block;
 __visible int in_suspend __nosavedata;
 
+static bool restoring_syscore;
+
+/* True only for syscore callbacks running in the restored image. */
+bool hibernation_syscore_restoring(void)
+{
+	return restoring_syscore;
+}
+
 static char hibernate_compressor[CRYPTO_MAX_ALG_NAME] = CONFIG_HIBERNATION_DEF_COMP;
 
 /*
@@ -374,9 +382,11 @@ static int create_image(int platform_mode)
 	}
 
 	platform_leave(platform_mode);
+	restoring_syscore = !error && !in_suspend;
 
  Power_up:
 	syscore_resume();
+	restoring_syscore = false;
 
  Enable_irqs:
 	system_state = SYSTEM_RUNNING;
