Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245675;
	b=23TmDJxfvxrvR2yGfyEbJ3thwwpt9ZAeZ/o9yGieSWoh2J0P0kFlrtaGYTYcHvMGThrw
	 MXmphKFQd+6yLBFuL5/ZvhU7Zo3PzyXIytuLg2AzODM3B/3BisJRA29cQ7jUPrf1YL+1J
	 qq5ezq5C7s9rts8o//QQ/vUOx0I9jUuUi2kOwCdwIlIMoT+TcEzz9HzQTGm0oRj8OjihA
	 yXakoDwFqt7J1Ejv+v0YkzjXm8v0o/JMQZqf7PDGuWG39RmD5CrK03BxFkhQ1PZhlUcGH
	 LAAlsfmHpSwizMaotQchMsAxcteZI90qw/ZGoY89pnchoT/0sBwedm6ngYS98jwusvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245675;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=c0AULu9uLITXEMUj3dZbpb6eb6eFCwYSrBrLEwuMCaw=;
	b=E1g3jTaZib8WK4wvB4zuTrSZFp/8aTjjjR0c2OzozZrfIqOmU+Sy2oNIo+7Y1tNtjv9E
	 FlHqQQOgDcs4AuJB84eqx0gFf2IIGE/UdmoMzNVIEzfs4nnAs7LYg5hFo8Ya3gBnPH1nT
	 1hlenkMEdCEHBgYlkFo753ekDxzZUpbflhphcc9qKxUFNZsCNqgjL8HflN1wdi2+OMiJ0
	 qX+tRFM5BWL9hkAUGN5GRF7kKRtjnv1Pj8lrCJM8rYXf9mT88C4jSS+OUxV4dM6zGRZE4
	 4pS+pIYbH0kXDMWclvwrLcAQgeT0QiDNRMmxYO2/Imoe5wdNMvbtUBnCz7d1022OPPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=SZvQNTnL;
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D64A606A329;
	Mon, 14 Dec 2026 10:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D64A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=SZvQNTnL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797245631;
	bh=c0AULu9uLITXEMUj3dZbpb6eb6eFCwYSrBrLEwuMCaw=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=SZvQNTnL05ReNQ3VH4Awkl5alzXEvUa98Hh/EmWTtC/rTeBjVHM5PMvq/7jrhBQtw
	 4RU77NzcbEYChkZhj1jIJXdPnPPHif6cdPf37dQOeG1No1ZSuxynr6A2N38iigKDeD
	 +HvZvrcMkaW+Kzy9JNKGyEGiBREnuu7drFrhGBjA=
X-QQ-mid: zesmtpsz1t1797245620t17a5d6e8
X-QQ-Originating-IP: 8HptgLtgIKdzp0B76wHIUHbIPUrAA+yiWJEqH+xSYXw=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 14 Dec 2026 18:53:39 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 4905699172707037777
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
Subject: [RFC PATCH v1 2/4] irqchip/gic-v3-its: factor out per-RD LPI table programming
Date: Mon, 14 Dec 2026 18:52:08 +0800
Message-Id: <20261214105210.669966-3-liujiangtao@uniontech.com>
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
X-QQ-XMAILINFO: MSl7GSxpsVvsJxgTdp2Wa0PJQTClNaITKVksmsB2uMUPw+H7zXMlj0NH
	vDGn1OWwufhRL5ayqTs+RDH/x4x9l7MNJXvRFQkGI7nR4QjNUc0WOAIlD9bccH94Z+C9dJi
	XUaVOaqNSdSnhMOFDvLYZmpnlNT4lz+Cgtuga1R/wxrsetY4D6kzIwHYeoFBcFbXwIocI1z
	OSLzKe8XmbqorT2OVEbuoaQA3uc6v9ZKO0eDWxhPPtLeJUG4oJBDslcadVK+n+1HyMgjSg6
	8+oCX/AFbHs2YInt/I1NZSw7yLlrmn+onKK1V7GEOMXtjt+uVibPAMUtUTT95NPUNlCkTMG
	pFLBGGZx3fhaaXFgnHHFfKF4qRBb0XbrsTgJcHYJmBd/hqYxJPfH9FRh+Tbzpwv8ZEMLuAI
	gEbc3xYrwS7/jSnlPyG6mi8SO0L0wX9NnoY/jPMJ9AUgQmKXyYf51zF3wm+bLcEqM5FALZ5
	p/Mm0lLfWWX1mR4GQu/LMsWUQvuqxcriQgwkKz+fIDZkDxUH9Oi/AVOzsUfauaW7LFcWPcv
	3qo0LlZTtGoibry6KDH+5KDB5/z7ZOxyEDLkZarXm/k7YOUguHdBOhaeH3GAMFkIH0K+hbK
	7eFltq2mPdPaQCEjmw516sJ08p10JkwLzGb2JNlT+LpRlWBJpzSqbkSaiMpJDQO3lFxZi2M
	DcIgp3NAUimyGanSjW+nxJ4XN39T2RX2YCaTCpb3XljPUq1A+mZGyL+i/0PpDN0nS1GD9LL
	65m/gN2bZW+8UnYtYEAlTVphPw3i/S04DbCeijjGODGHQ2rEQK9kJY3DDx7niG3ty5d9pz0
	BHlVJHhAoT8+q/xhAyx5W/OlwmGo4nFpuyR7mihbl3ppMLIYIx9spyTHga2QD/qxakH14rK
	d0TEpLjjEHE0CJYdMrxnfTRWE8S6aj4+u4pKyuNrYAbyHpWGLqFwdabqk0SoiV8y3Dmros5
	IPsSRuS6RujperOlG9SCp0K8xP0uv0gLyobXJTNYIVlE5/NlZHkjEce6e1mWR6gopBdXx/k
	kZnfDG8jLMK0s2vIPUdOCFyxBlb4HcvXE1VxYlWxCXv85kYSED3wyENmGHI6lylEKhhFYVZ
	knPv+vUDgLf8iMzEofUF8I2N8/q+FlVt5CqTiQdpzsHtIRL7hTICEHNPS18V6mFwwTNTUnJ
	ST1q
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

Factor the PROPBASER/PENDBASER programming sequence out of
its_cpu_init_lpis() into its_rd_program_lpis(). This will be reused by
the hibernation resume path which needs to reprogram the per-RD LPI
tables after restoring the hibernation image.

No functional change.

Signed-off-by: Jiangtao Liu <liujiangtao@uniontech.com>
---
 drivers/irqchip/irq-gic-v3-its.c |   71 +++++++++++++++++++++-----------------
 1 file changed, 39 insertions(+), 32 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index aa78cfd..587ad9e 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -3171,40 +3171,10 @@ static int its_rd_wait_for_rwp(void __iomem *rbase, int cpu,
 	return 0;
 }
 
-static void its_cpu_init_lpis(void)
+static void its_rd_program_lpis(void __iomem *rbase, phys_addr_t pend_pa)
 {
-	void __iomem *rbase = gic_data_rdist_rd_base();
-	struct page *pend_page;
-	phys_addr_t paddr;
 	u64 val, tmp;
 
-	if (gic_data_rdist()->flags & RD_LOCAL_LPI_ENABLED)
-		return;
-
-	val = readl_relaxed(rbase + GICR_CTLR);
-	if ((gic_rdists->flags & RDIST_FLAGS_RD_TABLES_PREALLOCATED) &&
-	    (val & GICR_CTLR_ENABLE_LPIS)) {
-		/*
-		 * Check that we get the same property table on all
-		 * RDs. If we don't, this is hopeless.
-		 */
-		paddr = gicr_read_propbaser(rbase + GICR_PROPBASER);
-		paddr &= GENMASK_ULL(51, 12);
-		if (WARN_ON(gic_rdists->prop_table_pa != paddr))
-			add_taint(TAINT_CRAP, LOCKDEP_STILL_OK);
-
-		paddr = gicr_read_pendbaser(rbase + GICR_PENDBASER);
-		paddr &= GENMASK_ULL(51, 16);
-
-		WARN_ON(!gic_check_reserved_range(paddr, LPI_PENDBASE_SZ));
-		gic_data_rdist()->flags |= RD_LOCAL_PENDTABLE_PREALLOCATED;
-
-		goto out;
-	}
-
-	pend_page = gic_data_rdist()->pend_page;
-	paddr = page_to_phys(pend_page);
-
 	/* set PROPBASE */
 	val = (gic_rdists->prop_table_pa |
 	       GICR_PROPBASER_InnerShareable |
@@ -3234,7 +3204,7 @@ static void its_cpu_init_lpis(void)
 	}
 
 	/* set PENDBASE */
-	val = (page_to_phys(pend_page) |
+	val = (pend_pa |
 	       GICR_PENDBASER_InnerShareable |
 	       GICR_PENDBASER_RaWaWb);
 
@@ -3254,6 +3224,43 @@ static void its_cpu_init_lpis(void)
 		val |= GICR_PENDBASER_nC;
 		gicr_write_pendbaser(val, rbase + GICR_PENDBASER);
 	}
+}
+
+static void its_cpu_init_lpis(void)
+{
+	void __iomem *rbase = gic_data_rdist_rd_base();
+	struct page *pend_page;
+	phys_addr_t paddr;
+	u64 val;
+
+	if (gic_data_rdist()->flags & RD_LOCAL_LPI_ENABLED)
+		return;
+
+	val = readl_relaxed(rbase + GICR_CTLR);
+	if ((gic_rdists->flags & RDIST_FLAGS_RD_TABLES_PREALLOCATED) &&
+	    (val & GICR_CTLR_ENABLE_LPIS)) {
+		/*
+		 * Check that we get the same property table on all
+		 * RDs. If we don't, this is hopeless.
+		 */
+		paddr = gicr_read_propbaser(rbase + GICR_PROPBASER);
+		paddr &= GENMASK_ULL(51, 12);
+		if (WARN_ON(gic_rdists->prop_table_pa != paddr))
+			add_taint(TAINT_CRAP, LOCKDEP_STILL_OK);
+
+		paddr = gicr_read_pendbaser(rbase + GICR_PENDBASER);
+		paddr &= GENMASK_ULL(51, 16);
+
+		WARN_ON(!gic_check_reserved_range(paddr, LPI_PENDBASE_SZ));
+		gic_data_rdist()->flags |= RD_LOCAL_PENDTABLE_PREALLOCATED;
+
+		goto out;
+	}
+
+	pend_page = gic_data_rdist()->pend_page;
+	paddr = page_to_phys(pend_page);
+
+	its_rd_program_lpis(rbase, paddr);
 
 	/* Enable LPIs */
 	val = readl_relaxed(rbase + GICR_CTLR);
-- 
2.43.4
