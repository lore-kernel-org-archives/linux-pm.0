Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836253;
	b=JcYHIZ20rYiCyrI5d3E0pcqIDYcQ0ats1nZGUF9ntzP4Yxm0rn9/2jmEVtgae+pvEkwl
	 TndKiPAdWAx+ocUJ9WFvDXeIvOGfve1HRNpgd7GojkCp04FJAjZCzbysn/BZkfiotNVf0
	 2Q1ZlAMTUW+/LvRR/j8fskNmFii+QoGNWCyltEY170H9cwOcst8r0ZfPSuY+QOmSWBruC
	 xKnMZD+d6OLUvUZi0yqConL3EQ8VLGWtB+k88wV700TrX7Wkm33+p1FpbvA2hM0JNVjDm
	 vg2dljwzL7UFrJI+PYEWaTA3SoaV0DI0MdzuL3Sfwo5PVajUIFVwjFQ85rPRPXo193Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836253;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mVC/ayb4x8pFMLQterBRzPGSWv1R7ZCGYvvSucLsmmQ=;
	b=GQ6qR/qd6EFgzbQNgsc2sBnMc+J6ggulbHZPpFfV0zjk9p1d4xu4ON3pqbwB2zkSUs/D
	 R8WbyqtJM5Iw/ag6b4FPtk/RdemSZqus8CO42R0aenTcSrOVSrcOSJdJV3cx5V5rTL1Xx
	 eqk4+5yrFvL0KtMwSVe57J/m/BbjStcZ8fq44Bp2u+Rr++Zh8hQLec+JZRuKFPFTG9iHu
	 Ew62nDGEVfJKNQjm1siGOvXW6BLbalon7Ot9sOZBneCJGwpHfSmg1DvPCeaWtLuQeVpHA
	 nYY1Guuabgx4+kH/ObRr3ipFXtut5TMwTiUts8zwcRVNOIqpsiuG7IjBudgK07MBCgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=I6hGsQdv;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38EEF606A333;
	Mon, 21 Dec 2026 06:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38EEF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=I6hGsQdv
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797836250; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=mVC/ayb4x8pFMLQterBRzPGSWv1R7ZCGYvvSucLsmmQ=;
	b=I6hGsQdveDJFMcEcNb9VmlW+YPkOQ+MweaKPfcTDNCJy32Ka10d8Uj5dBtsz/qMUblzhI+Jq3AX7Xl7Ijo0BQClcVF/PRbBj4Myxwobsf2IbN/mtIiysTBy4oagn+Y69qnPkZ3JI1JfaUibTDvzP96cG3FbexBH0FPVicq2qDLI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=qinyuntan@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XHnHUI5_1797836249;
Received: from banye.tbsite.net(mailfrom:qinyuntan@linux.alibaba.com fp:SMTPD_---0XHnHUI5_1797836249 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 14:57:29 +0800
From: Qinyun Tan <qinyuntan@linux.alibaba.com>
To: lenb@kernel.org
Cc: rui.zhang@intel.com,
	patryk.wlazlyn@linux.intel.com,
	michael.hebenstreit@intel.com,
	artem.bityutskiy@linux.intel.com,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	xlpang@linux.alibaba.com,
	qinyuntan@linux.alibaba.com
Subject: [PATCH v2 1/4] tools/power turbostat: Fix clearing of PMT counters
Date: Mon, 21 Dec 2026 14:57:21 +0800
Message-ID: <20261221065724.620430-2-qinyuntan@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261221065724.620430-1-qinyuntan@linux.alibaba.com>
References: <20261221065724.620430-1-qinyuntan@linux.alibaba.com>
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

clear_counters() passes the number of PMT counters to memset() as
the byte count. Each counter is an unsigned long long, so most of
the array retains values from the previous summary.

For example, if two CPUs report 40 and 120 for the fourth raw PMT
counter in consecutive intervals, the first summary shows 80. The
next summary includes the previous 80 and reports 120.

Use sizeof() to clear the full PMT arrays at thread, core and
package scope, as for perf counters.

Fixes: f0e4ed752fda ("tools/power turbostat: Add early support for PMT counters")
Signed-off-by: Qinyun Tan <qinyuntan@linux.alibaba.com>
---
 tools/power/x86/turbostat/turbostat.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/power/x86/turbostat/turbostat.c b/tools/power/x86/turbostat/turbostat.c
index 123078926131..c9221d5985be 100644
--- a/tools/power/x86/turbostat/turbostat.c
+++ b/tools/power/x86/turbostat/turbostat.c
@@ -4209,9 +4209,9 @@ void clear_counters(PER_THREAD_PARAMS)
 	memset(&c->perf_counter[0], 0, sizeof(c->perf_counter));
 	memset(&p->perf_counter[0], 0, sizeof(p->perf_counter));
 
-	memset(&t->pmt_counter[0], 0, ARRAY_SIZE(t->pmt_counter));
-	memset(&c->pmt_counter[0], 0, ARRAY_SIZE(c->pmt_counter));
-	memset(&p->pmt_counter[0], 0, ARRAY_SIZE(p->pmt_counter));
+	memset(&t->pmt_counter[0], 0, sizeof(t->pmt_counter));
+	memset(&c->pmt_counter[0], 0, sizeof(c->pmt_counter));
+	memset(&p->pmt_counter[0], 0, sizeof(p->pmt_counter));
 }
 
 void rapl_counter_accumulate(struct rapl_counter *dst, const struct rapl_counter *src)
-- 
2.55.0

