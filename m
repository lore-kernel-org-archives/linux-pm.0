Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.194.254.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245675;
	b=W/xYb+bERPtcZQL+rCjwyWrnF4xa6T2o/kjnj55Y4h72DfN9SDEpLS0WPR3eUeeApSa+
	 +pFUkffa0jAoR+li832YnYs/oeQRVyQrHpK2iO2sXzwZLld8zpwT0Ainu4dnw7l+lPIkG
	 aRHMEnFo1ikbtGBvgpY7RoEz6aWvBTKanJ2gAp+99wl35zrP02u/39j4ceOO4ba7juwru
	 mHSU/4svZiGo9HyawduR4D1E5iGoP841DiG+CfS82f4HQonofwvn5NS5GL/RWYFavao+c
	 8+taE1YMeXPGaIJW1obX6Zo7Q8+39VutBc98p3n0sUoMWkTK1wXLxbe7hcGSH6EH9tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245675;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=dcwf9kzu+SmC0nQ4MC0kEAc1x/YeZxs2tD0fUC48kI8=;
	b=QnvQHPkuJoiw2bhDagqfnc0L66als3NI4fUYZn/U6t30zJM2BksVMmsvLL6A69CXHvrc
	 Jdd3PkhOSTceNyFDBBu0oqH7D+dofVGhxzN+EtN8BbUYxPqz1DGkNesWJn4BnklHHma6t
	 Y+b9/E8j01NgBJQ1P0ag88n/BY/9aV7iAIt71EfthNNmXq+NPxdAi52Btghb7Z8NvAYxz
	 Hz8FxiABjphO5n5ankZPJpktoLNFL6UOapkCQFeJEICXVXBtOcZpB6dn7zAnDXMGcNv0D
	 KcaY4S4iBfXku0XhZzIGLR43/zmsCdjYNdythsSYG8rKI0Ssafs+prNLcELbcIgAVnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=e80tYTwf;
	arc=none smtp.remote-ip=18.194.254.142
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D01606A327;
	Mon, 14 Dec 2026 10:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33D01606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=e80tYTwf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797245627;
	bh=dcwf9kzu+SmC0nQ4MC0kEAc1x/YeZxs2tD0fUC48kI8=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=e80tYTwfc9TRoilZnhMWdGpVyBt7Jylti0+XI5kZjx6e+s4PWDXUflxbUwW5zAzyM
	 6nCL/KvNst08N2l/WKFbd8oWgQZyZtAdvs0NrmV6ZkoM3F4ouvT9XvqIILT9Z10G9P
	 jnSNe38tmA7IOpW9s1YI8xZ6Bawan8i26brGtCVs=
X-QQ-mid: zesmtpsz1t1797245617t0f633749
X-QQ-Originating-IP: wDdBXM5xNf0rioJayecQmUjXnwHnqX8/Vl+SbpxUhXw=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 14 Dec 2026 18:53:35 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 15630026794937484528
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
Subject: [RFC PATCH v1 1/4] irqchip/gic-v3-its: factor out RWP wait helper
Date: Mon, 14 Dec 2026 18:52:07 +0800
Message-Id: <20261214105210.669966-2-liujiangtao@uniontech.com>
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
X-QQ-XMAILINFO: OWetTbhfR/zwtS5PzSggC+ItC6rlAhTQAIf3AfLuDifXMBHt1tCV69t3
	ZHh3DHp/zBVh9GfcWNtYDuMU7dZjoX6n9+IqOX/VJWeO9eO55ny8i98LSA8MTCdQ963gp9V
	1OQ/u/jvOY3d+H+uT2PNoWn2UMdd4Ce2Pyh8eGnhvVN0fWR6SAbsG3lDIRDOafc2PrzODmc
	KpOMmvMslEnICuuAZARmpdBo4qQ2eYsR3rqlIBhXhWH2ILBW0jKfDG1I3ux++SGpnrUBCCw
	4Pnq701vp5XE4jxeMZDrR1G1taBQeKYw+cAY6PSx4+4VHZRGjQ6Z9m0CnLWOzSpRD46P6fK
	4Yp4ifKHBmHc/fVMDCZI51aeNCk1tLp5GtphSk3b8glMbXRSQFiDmWLxNzwOsAJOl2D/9zw
	ndIjym1sOb2amynPIa410qHxBPCUHrSKMUgF5mPLNsts9Wtm0IEjUyd1oWAIQGbq6V+PXWC
	R+CAeAmT24s4McUtB0cK9blUB4cqsRAFblLM3m+of2C9bGdyrnYcX+GYnaJhZbUvUl5VR3X
	noy+URpkt787Qg0EwDE7Hh6PC7ASF+Rq+x/ChmNT8DAAVI0l3abRqDWDOEMmFo81Hy+TAQZ
	s6qUAOuV9rzV8eeEsyjQ56B2um5idoSOctRZSQDQCOCwY815JweRdXcpPdXBGeISamcsdnE
	9cMlW77rsAf4vsTxduw3okdST9WeM8Ig5e2WWmUx0b2j31NPafZRBlTRwuDcaL//OGNHjlU
	r8wDdenMYKVC71qly5HL5tjdho4fScQ7VxOHgFUGQxW/kXvdquhoDZT0YkMpr76TuJInEDs
	TBCLXGU9ybhy9CY9fV+jqo6GHCIlGBsZwwsGl5D2WSQSsLCWb/4m5DdEk+PlM5Uv+QAOD/o
	hTGGnAz+rEY9UGNwHHqgWRLW1iXGE13gjwie0zOJqBH1WhIGNN43riwVHDaqfBeAd5tDEbE
	LlRKAjg5HtljD9K6+VppYLrybdbgiarHNjQkqvr9tkhSa4+n3M9P5Oz5e9ICRtBai0GG45A
	KuTlQ6awe8K2gMPN83YYcLxBm7y9qEiQRRqkDwDIBBqMxXeVz7OK/JYFuvCoql+pHTmJIPD
	waoiIwfH79iEmOB+KKlqfzdvFRJ8SPn8+2hu4quyy/I
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

Factor the GICR_CTLR.RWP polling loop out of redist_disable_lpis() into
its_rd_wait_for_rwp(). The hibernation resume path also needs to wait
for RWP after toggling EnableLPIs.

No functional change.

Signed-off-by: Jiangtao Liu <liujiangtao@uniontech.com>
---
 drivers/irqchip/irq-gic-v3-its.c |   31 +++++++++++++++++++++----------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index 86222ce..aa78cfd 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -3153,6 +3153,24 @@ static u64 its_clear_vpend_valid(void __iomem *vlpi_base, u64 clr, u64 set)
 	return val;
 }
 
+static int its_rd_wait_for_rwp(void __iomem *rbase, int cpu,
+			       const char *when)
+{
+	u64 timeout = USEC_PER_SEC;
+
+	while (readl_relaxed(rbase + GICR_CTLR) & GICR_CTLR_RWP) {
+		if (!timeout) {
+			pr_err("GICv3: CPU%d: timeout waiting for RWP %s\n",
+			       cpu, when);
+			return -ETIMEDOUT;
+		}
+		udelay(1);
+		timeout--;
+	}
+
+	return 0;
+}
+
 static void its_cpu_init_lpis(void)
 {
 	void __iomem *rbase = gic_data_rdist_rd_base();
@@ -5377,7 +5395,6 @@ static bool gic_rdists_supports_plpis(void)
 static int redist_disable_lpis(void)
 {
 	void __iomem *rbase = gic_data_rdist_rd_base();
-	u64 timeout = USEC_PER_SEC;
 	u64 val;
 
 	if (!gic_rdists_supports_plpis()) {
@@ -5419,15 +5436,9 @@ static int redist_disable_lpis(void)
 	 * from 1 to 0 before programming GICR_PEND{PROP}BASER registers.
 	 * Error out if we time out waiting for RWP to clear.
 	 */
-	while (readl_relaxed(rbase + GICR_CTLR) & GICR_CTLR_RWP) {
-		if (!timeout) {
-			pr_err("CPU%d: Timeout while disabling LPIs\n",
-			       smp_processor_id());
-			return -ETIMEDOUT;
-		}
-		udelay(1);
-		timeout--;
-	}
+	if (its_rd_wait_for_rwp(rbase, smp_processor_id(),
+				"while disabling LPIs"))
+		return -ETIMEDOUT;
 
 	/*
 	 * After it has been written to 1, it is IMPLEMENTATION
-- 
2.43.4
