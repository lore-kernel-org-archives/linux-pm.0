Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245674;
	b=npAa9Aj5MljRJYrEjPQMRlBbRPITTu5+dIXGQD6WbemVZSVO5bLKb+Jed5Dlg3qS0Kog
	 MdzHVqQVTsQ0KlFzX9fp1EcqnGBopRDaY3B/NYS+qj8cBOplyhUfTpD0v5FA99Bt17o6b
	 YNnwHYPECk2esQnBbKqeveNIfL+3evlFK+CukZhTfP57EztfPRMH8H1k0jubBwYp02gCB
	 3tR4P9g7o5nyHn3KXutZPdLoHlHE16rMsqq5wLbpiT7KhXb2UNZluaQouJnTshgffRo3K
	 u/wOUSdwlEdfSUWOEXl1VJnsHpvBs0O4o89WrjPoeGUXNx6bA23sl2ogZZ2sNoMQ75g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245674;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=5LgZEJ+Lvf/+A8nIRIN50gdk0uyu02ZHvCQaRFriLc0=;
	b=Y35g3LLs8jzpx16T1KO2t/1BztjgPFq77maR5iiflGJBWxd032lE9AaaD8y02PLpjSJi
	 QYTR/r7dL8X4zy2qiMyuRH699Y4TUM5qiwdzzJjsWfKX9W42EQ/ot1Rfgz4W41MUjxbWa
	 ga7GxXOSY1K5FMbSVBBznOmrnRn280AusurO2fRv/gd/1C+buHmr5tmW2Fr+QMWD7AJdZ
	 c2OHGR3oT3qnNQV1yzPGAqvKO6Lpz6mduClN0A8uBnZ8WrXX5yRZ41/6JFHGOe5hHkArj
	 UXjSx8nikPwQDAPMFDnuZsF2eIbWhChneVIVnBYUByg/Ryhtp7GdIOJPtBQgC+BjN1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=JNCBuZa1;
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB7D606A31D;
	Mon, 14 Dec 2026 10:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB7D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=JNCBuZa1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797245638;
	bh=5LgZEJ+Lvf/+A8nIRIN50gdk0uyu02ZHvCQaRFriLc0=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=JNCBuZa1yJL6djaKd2bOJUZkdhW3xVJlrI8eYEz6RwK3EU6jC0kUFrinoYk/1vJql
	 1iPTAINPU8Ct6zOelF/2PkcDuNdiGBBKxf6/D2x/KfB3Vl4nP4PqRZgIUZFjdm0fIW
	 Fr0oV1WRCifc7n5WNrFyjzp5vpNuO2j4+x3Hlq6I=
X-QQ-mid: zesmtpsz1t1797245627t4ef5acad
X-QQ-Originating-IP: 1aD1Z15yPyoX9ULIBRMRlky4nuVUykqTDLdEldoKWR4=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 14 Dec 2026 18:53:46 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 13144860503461005499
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
Subject: [RFC PATCH v1 4/4] irqchip/gic-v3-its: Restore LPI tables after hibernation
Date: Mon, 14 Dec 2026 18:52:10 +0800
Message-Id: <20261214105210.669966-5-liujiangtao@uniontech.com>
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
X-QQ-XMAILINFO: M3vsSVZjMVo6YSBf/Vize0DUHQRCUv2nPB9ytCX0XcWmKLySpn9pjlBQ
	Yk8HroCCvqT0s5EZsacPKwjur2/rL98eW+0Un1PURWWI/gHBm0+/OqjAfnbcJI88q/pOkZo
	sOmVf1+9g1NWn1IN/3uiTP6xZFhAAJslt9Jsz/u2E4UaS06Cp4iKDYe88gA34iLD2iM1+qs
	0RhoK74rqUC85/BDl/1/lFesgf5rpZM1/CUfIj5T6syUZ+UuNXexBUBrxyioxRe09hnDv9d
	vG2ryxIEIsKheW3Vhvhne54BfowAK3lnZmbUZV05k8sVz2EPuJRzFjEyujnBC4qgYO5yRdn
	gK+88D9bqlWaKfH336mKyfGEvdoWk9d+tf4Awr8h6TcZLLXfjMV1BfQJ1ef8Qkv6/SORWwR
	OtLVebHsmMI0eNwvtWUEY5JQ3cjy21jG/EzjS6R6qstlTgmu0Z/oJ1R6liZB3ek1YPgk/t9
	jLFyTS22GJNe+cZjbGhouu1Jd/xgvoyPDka9IjfZk1BaBzdR9GcGUtydHf+1Z4BDBvskE9L
	iiWtZ4SY3+HoOvsObYw+ZK79puuZ2+Eoc5IHu3wyUYI0li4IF6DUnq2uiYkqO8nMM50Yc7j
	jKVh50pYLusdAr+hgMFH2A0YOXkD/XCi9yWzF7BhIQFjbQ6n00RTUr5gTO17OdkqRxcw++7
	tQLLDWWj1G1hCq/LdKHKwh33sAGVaIW9z8O3EhUVSsoyVy8Q6zjI6ki4TU0l9xGmxpBxz3Q
	lukuBKeY2pJTjg8Fb5w+RjPd0m2UtVKSj6mAxzH2H0BJGqB1llLhpO3anG0vapVtLuaQDR1
	tghqHZApT+nszyR/uwxR7UbVD02m/JuS6XB/xbMCEwpNS4mre0AlRgXQUYar3RdKiJIvmS6
	plDQtEhfczA/0ismnFThjRiU7eT7wZNzjTnpx/5uXNG81lHmeaiMxYKkZw1pTCXSb0xFdLH
	6kRUPn6u2ef/dzdudQw7j8lysUCuiu9mj4tLuIgeYCAhDoq3+PmXy75k5Ql1djgsRQ0kz8J
	BY6zf4hg7h54lQa/jvHRc53SMx3Noqfrt0pH97nYJcGWj8GVvGxSj9oFoPDQO5hcyJwFjr1
	GiGE46EuzKHvpAiRBBlwrJqJjiTru2bTATfFAymlRYzGe2hzWtTaHrNOgSK0Lp4ereu3+qS
	mNJGSIgNKBzGYmc=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

The kernel loading a hibernation image may leave redistributors pointing
at different LPI tables. Restoring the ITS alone then leaves software
and hardware using different memory and can cause NVMe I/O timeouts.

Quiesce all ITS instances before restoring initialized redistributors.
Synchronize the shared property table even when its address is unchanged.
Leave matching live pending tables alone. Otherwise wait for RWP before
programming both bases and check them before enabling LPIs.

Rebuild internal collections on the resume CPU with MAPC and INVALL.
External collections are already mapped in the restored table. Send
only INVALL for these, using the saved target for SYNC. Skip collections
that were never mapped, including those excluded by Cavium 23144.

Stop if the image's tables cannot be restored safely. Preserve the old
per-ITS failure policy for other transitions and preallocated tables.

The OpenCode AI assistant helped draft the restore logic and changelog
and automate the QEMU tests.

Signed-off-by: Jiangtao Liu <liujiangtao@uniontech.com>
---
 drivers/irqchip/irq-gic-v3-its.c | 117 +++++++++++++++++++++++++++++++++++----
 1 file changed, 105 insertions(+), 12 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index 587ad9e..cbbacfd 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -31,6 +31,7 @@
 #include <linux/percpu.h>
 #include <linux/set_memory.h>
 #include <linux/slab.h>
+#include <linux/suspend.h>
 #include <linux/syscore_ops.h>
 
 #include <linux/irqchip.h>
@@ -5075,13 +5076,100 @@ err:
 	return err;
 }
 
+static bool its_rd_lpi_bases_match(void __iomem *rbase, phys_addr_t pend_pa)
+{
+	u64 prop = gicr_read_propbaser(rbase + GICR_PROPBASER);
+	u64 pend = gicr_read_pendbaser(rbase + GICR_PENDBASER);
+
+	return GICR_PROPBASER_ADDRESS(prop) == gic_rdists->prop_table_pa &&
+	       GICR_PENDBASER_ADDRESS(pend) == pend_pa &&
+	       (prop & GICR_PROPBASER_IDBITS_MASK) == LPI_NRBITS - 1;
+}
+
+static int its_restore_rd_lpis(int cpu)
+{
+	void __iomem *rbase = gic_data_rdist_cpu(cpu)->rd_base;
+	struct page *page = gic_data_rdist_cpu(cpu)->pend_page;
+	phys_addr_t pend_pa;
+	u32 ctlr;
+	int ret;
+
+	if (!rbase || !page)
+		return -ENODEV;
+
+	pend_pa = page_to_phys(page);
+	ctlr = readl_relaxed(rbase + GICR_CTLR);
+	if (ctlr & GICR_CTLR_ENABLE_LPIS) {
+		/* Leave a live pending table alone, including on RES1 RDs. */
+		if (its_rd_lpi_bases_match(rbase, pend_pa))
+			return 0;
+
+		writel_relaxed(ctlr & ~GICR_CTLR_ENABLE_LPIS, rbase + GICR_CTLR);
+		dsb(sy);
+	}
+
+	ret = its_rd_wait_for_rwp(rbase, cpu, "before restoring LPI tables");
+	if (ret)
+		return ret;
+	ctlr = readl_relaxed(rbase + GICR_CTLR);
+	if (ctlr & GICR_CTLR_ENABLE_LPIS)
+		return -EBUSY;
+
+	gic_flush_dcache_to_poc(page_address(page), LPI_PENDBASE_SZ);
+	its_rd_program_lpis(rbase, pend_pa);
+	if (!its_rd_lpi_bases_match(rbase, pend_pa))
+		return -EIO;
+
+	writel_relaxed(ctlr | GICR_CTLR_ENABLE_LPIS, rbase + GICR_CTLR);
+	dsb(sy);
+	if (!(readl_relaxed(rbase + GICR_CTLR) & GICR_CTLR_ENABLE_LPIS))
+		return -EIO;
+
+	return 0;
+}
+
+static void its_restore_lpis(void)
+{
+	struct its_node *its;
+	int cpu, ret;
+
+	if (!gic_rdists->prop_table_va)
+		panic("GICv3: no LPI property table in restored image\n");
+
+	list_for_each_entry(its, &its_nodes, entry) {
+		ret = its_force_quiescent(its->base);
+		if (ret)
+			panic("ITS@%pa: cannot quiesce for image restore: %d\n",
+			      &its->phys_base, ret);
+	}
+
+	/* The image can replace the contents without changing the address. */
+	gic_flush_dcache_to_poc(gic_rdists->prop_table_va, LPI_PROPBASE_SZ);
+
+	/* CPU hotplug skips RDs marked as already initialized in the image. */
+	for_each_possible_cpu(cpu) {
+		if (!(gic_data_rdist_cpu(cpu)->flags & RD_LOCAL_LPI_ENABLED))
+			continue;
+
+		ret = its_restore_rd_lpis(cpu);
+		if (ret)
+			panic("GICv3: CPU%d: cannot restore LPI tables: %d\n",
+			      cpu, ret);
+	}
+}
+
 static void its_restore_enable(void *data)
 {
+	bool restore_lpis = hibernation_syscore_restoring() &&
+		!(gic_rdists->flags & RDIST_FLAGS_RD_TABLES_PREALLOCATED);
 	struct its_node *its;
-	int ret;
 
 	raw_spin_lock(&its_lock);
+	if (restore_lpis)
+		its_restore_lpis();
+
 	list_for_each_entry(its, &its_nodes, entry) {
+		struct its_collection *col = &its->collections[smp_processor_id()];
 		void __iomem *base;
 		int i;
 
@@ -5095,12 +5183,16 @@ static void its_restore_enable(void *data)
 		 *
 		 * Firmware resuming with the ITS enabled is terminally broken.
 		 */
-		WARN_ON(readl_relaxed(base + GITS_CTLR) & GITS_CTLR_ENABLE);
-		ret = its_force_quiescent(base);
-		if (ret) {
-			pr_err("ITS@%pa: failed to quiesce on resume: %d\n",
-			       &its->phys_base, ret);
-			continue;
+		if (!restore_lpis) {
+			int ret;
+
+			WARN_ON(readl_relaxed(base + GITS_CTLR) & GITS_CTLR_ENABLE);
+			ret = its_force_quiescent(base);
+			if (ret) {
+				pr_err("ITS@%pa: failed to quiesce on resume: %d\n",
+				       &its->phys_base, ret);
+				continue;
+			}
 		}
 
 		gits_write_cbaser(its->cbaser_save, base + GITS_CBASER);
@@ -5124,13 +5216,14 @@ static void its_restore_enable(void *data)
 		writel_relaxed(its->ctlr_save, base + GITS_CTLR);
 
 		/*
-		 * Reinit the collection if it's stored in the ITS. This is
-		 * indicated by the col_id being less than the HCC field.
-		 * CID < HCC as specified in the GIC v3 Documentation.
+		 * Only internal collections need MAPC. External mappings survive
+		 * in the restored table. Collections skipped for Cavium 23144
+		 * have no SYNC target and must not receive INVALL.
 		 */
-		if (its->collections[smp_processor_id()].col_id <
-		    GITS_TYPER_HCC(gic_read_typer(base + GITS_TYPER)))
+		if (col->col_id < GITS_TYPER_HCC(gic_read_typer(base + GITS_TYPER)))
 			its_cpu_init_collection(its);
+		else if (restore_lpis && col->target_address != ~0ULL && valid_col(col))
+			its_send_invall(its, col);
 	}
 	raw_spin_unlock(&its_lock);
 }
