Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836260;
	b=0PrZSkaqZ1pdJQo9kFSXY9zljkwguDtpeYlMx5bbl7qvcbYhy5yODAc3cnwhVSSJBhf3
	 G7U2sDv9AzNGGmUrHO6x9LB+Hiay6MutiWULHVDIBFdc71URkjFgJU12q3mJ9gAnJyS+V
	 xpqtcsM6FME4KBXyE7DtBQAVyoWTiIABDcOPNyf+A5OS9deG3hcqouSJ1YuBXcjKzsPXs
	 nV2BtU/xJERcFIR57YiNQIRlcFu/PN/OgdsZbDa8E1Rr+JlBwJj6TTeIaziDK98+y0ZDo
	 7mSiK0DGCbEvorkHnMDF4pwJWMO4t2uVhQc+c+xjO5+s2EN5gb/6xnXZ5nlHdwY+jfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836260;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nVdcpijhrqF03Nx7HY5al9EKJ4uF1p16SwI0eQc6M/4=;
	b=SM8dbZ+4B/I/pwqZvh/+CBNH7dnNgVfQOdFIcymDuNsnrldNRVrIqDEJMY9hYd4L499O
	 B3beYHeFjAbpC1nS8P4bLjrlX6Tr71GaHrrxECiy60FCw2rTY+kEclNjWCMdAfwfVk8Bf
	 HK8Ynp1iau7adiuysIWAjUQheUEWeR+C65AEZrOtfKqGU73Qaic4ScnBmg+jtSAkLKjJs
	 5TmGI6fLYfYcM/kMTbxfhX5iC/BX2vsKIvt9fPHQ5l5aMBvyDDUz3wVkYbQWp2ZDo8YUc
	 1UdQmZDYzxX/3WlVybtc2LdwYk+ZOQiiu+Jo+MTaLy00juXrIP3E3riqG1Pwzsob1EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=yi1wHGK+;
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E248E606A334;
	Mon, 21 Dec 2026 06:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E248E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=yi1wHGK+
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797836250; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=nVdcpijhrqF03Nx7HY5al9EKJ4uF1p16SwI0eQc6M/4=;
	b=yi1wHGK+BvqeU413XGC7dk7+4+EJglUTJvHnquf6pEQ0Er3M0xrXqm+c49aH71UkkECy23vst3JdQR6q3gIZTz1aNNE3PdBxY/kZ5F2Z44g7mVLH/pkei3arM3WkOAoWYBIDE2UyOD0t9nW8jrzeG3TLRMkl1zNYprdf2lCcBIM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068066194;MF=qinyuntan@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XHnHUIK_1797836249;
Received: from banye.tbsite.net(mailfrom:qinyuntan@linux.alibaba.com fp:SMTPD_---0XHnHUIK_1797836249 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 14:57:30 +0800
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
Subject: [PATCH v2 2/4] tools/power turbostat: Fix average format for perf and PMT counters
Date: Mon, 21 Dec 2026 14:57:22 +0800
Message-ID: <20261221065724.620430-3-qinyuntan@linux.alibaba.com>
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

The average format uses the latest reading for each counter and
averages those readings in the summary. CPU and core perf counters
and raw PMT fields at all three scopes use the interval delta instead.

Use a common helper to preserve raw and average readings for added
MSR, perf and PMT counters. Keep taking the delta for PMT residency
counters with format=average, since the percentage calculation needs
the ticks elapsed during the sampling interval.

Fixes: dcd1c379b0f1 ("tools/power turbostat: add format "average" for external attributes")
Suggested-by: Zhang Rui <rui.zhang@intel.com>
Link: https://lore.kernel.org/r/766176a7044fcb1886bf65b3a908c7f0a354fd6a.camel@intel.com
Signed-off-by: Qinyun Tan <qinyuntan@linux.alibaba.com>
---
 tools/power/x86/turbostat/turbostat.8 |  12 ++--
 tools/power/x86/turbostat/turbostat.c | 100 +++++++++++---------------
 2 files changed, 50 insertions(+), 62 deletions(-)

diff --git a/tools/power/x86/turbostat/turbostat.8 b/tools/power/x86/turbostat/turbostat.8
index c905198d0501..3242b5f817f5 100644
--- a/tools/power/x86/turbostat/turbostat.8
+++ b/tools/power/x86/turbostat/turbostat.8
@@ -64,13 +64,17 @@ name as necessary to disambiguate it from others is necessary.  Note that option
 	name="name_string"
 		For column header.
 
-	type={\fBraw\fP}
+	type={\fBraw\fP | \fBtxtal_time\fP | \fBtcore_clock\fP}
 		'raw' shows the counter contents in hex.
+		'txtal_time' and 'tcore_clock' show percent residency.
 		default: raw
 
-	format={\fBraw\fP | \fBdelta\fP}
-		'raw' shows the counter contents in hex.
-		'delta' shows the difference in values during the measurement interval.
+	format={\fBraw\fP | \fBdelta\fP | \fBaverage\fP}
+		'raw' uses the latest reading.
+		'delta' uses the change over the measurement interval.
+		'average' shows the latest reading for type=raw and the
+		mean across domains in the summary.  For residency
+		counters, it uses the interval delta.
 		default: raw
 
 	domain={\fBcpu%u\fP | \fBcore%u\fP | \fBpackage%u\fP}
diff --git a/tools/power/x86/turbostat/turbostat.c b/tools/power/x86/turbostat/turbostat.c
index c9221d5985be..f93ff1caae42 100644
--- a/tools/power/x86/turbostat/turbostat.c
+++ b/tools/power/x86/turbostat/turbostat.c
@@ -3847,6 +3847,24 @@ void format_all_counters(PER_THREAD_PARAMS)
 #define DELTA_WRAP32(new, old)			\
 	old = ((((unsigned long long)new << 32) - ((unsigned long long)old << 32)) >> 32);
 
+static unsigned long long delta_counter(unsigned long long new, unsigned long long old,
+					enum counter_format format)
+{
+	if (format == FORMAT_RAW || format == FORMAT_AVERAGE)
+		return new;
+
+	return new - old;
+}
+
+static enum counter_format pmt_delta_format(const struct pmt_counter *pmt)
+{
+	/* Residency percentages use the ticks elapsed during the interval. */
+	if (pmt->type != PMT_TYPE_RAW && pmt->format == FORMAT_AVERAGE)
+		return FORMAT_DELTA;
+
+	return pmt->format;
+}
+
 int delta_package(struct pkg_data *new, struct pkg_data *old)
 {
 	int i;
@@ -3904,30 +3922,16 @@ int delta_package(struct pkg_data *new, struct pkg_data *old)
 	old->rapl_pkg_perf_status.raw_value = new->rapl_pkg_perf_status.raw_value - old->rapl_pkg_perf_status.raw_value;
 	old->rapl_dram_perf_status.raw_value = new->rapl_dram_perf_status.raw_value - old->rapl_dram_perf_status.raw_value;
 
-	for (i = 0, mp = sys.pp; mp; i++, mp = mp->next) {
-		if (mp->format == FORMAT_RAW)
-			old->counter[i] = new->counter[i];
-		else if (mp->format == FORMAT_AVERAGE)
-			old->counter[i] = new->counter[i];
-		else
-			old->counter[i] = new->counter[i] - old->counter[i];
-	}
+	for (i = 0, mp = sys.pp; mp; i++, mp = mp->next)
+		old->counter[i] = delta_counter(new->counter[i], old->counter[i], mp->format);
 
-	for (i = 0, pp = sys.perf_pp; pp; i++, pp = pp->next) {
-		if (pp->format == FORMAT_RAW)
-			old->perf_counter[i] = new->perf_counter[i];
-		else if (pp->format == FORMAT_AVERAGE)
-			old->perf_counter[i] = new->perf_counter[i];
-		else
-			old->perf_counter[i] = new->perf_counter[i] - old->perf_counter[i];
-	}
+	for (i = 0, pp = sys.perf_pp; pp; i++, pp = pp->next)
+		old->perf_counter[i] = delta_counter(new->perf_counter[i], old->perf_counter[i],
+						     pp->format);
 
-	for (i = 0, ppmt = sys.pmt_pp; ppmt; i++, ppmt = ppmt->next) {
-		if (ppmt->format == FORMAT_RAW)
-			old->pmt_counter[i] = new->pmt_counter[i];
-		else
-			old->pmt_counter[i] = new->pmt_counter[i] - old->pmt_counter[i];
-	}
+	for (i = 0, ppmt = sys.pmt_pp; ppmt; i++, ppmt = ppmt->next)
+		old->pmt_counter[i] = delta_counter(new->pmt_counter[i], old->pmt_counter[i],
+						    pmt_delta_format(ppmt));
 
 	return 0;
 }
@@ -3948,26 +3952,16 @@ void delta_core(struct core_data *new, struct core_data *old)
 
 	DELTA_WRAP32(new->core_energy.raw_value, old->core_energy.raw_value);
 
-	for (i = 0, mp = sys.cp; mp; i++, mp = mp->next) {
-		if (mp->format == FORMAT_RAW || mp->format == FORMAT_AVERAGE)
-			old->counter[i] = new->counter[i];
-		else
-			old->counter[i] = new->counter[i] - old->counter[i];
-	}
+	for (i = 0, mp = sys.cp; mp; i++, mp = mp->next)
+		old->counter[i] = delta_counter(new->counter[i], old->counter[i], mp->format);
 
-	for (i = 0, pp = sys.perf_cp; pp; i++, pp = pp->next) {
-		if (pp->format == FORMAT_RAW)
-			old->perf_counter[i] = new->perf_counter[i];
-		else
-			old->perf_counter[i] = new->perf_counter[i] - old->perf_counter[i];
-	}
+	for (i = 0, pp = sys.perf_cp; pp; i++, pp = pp->next)
+		old->perf_counter[i] = delta_counter(new->perf_counter[i], old->perf_counter[i],
+						     pp->format);
 
-	for (i = 0, ppmt = sys.pmt_cp; ppmt; i++, ppmt = ppmt->next) {
-		if (ppmt->format == FORMAT_RAW)
-			old->pmt_counter[i] = new->pmt_counter[i];
-		else
-			old->pmt_counter[i] = new->pmt_counter[i] - old->pmt_counter[i];
-	}
+	for (i = 0, ppmt = sys.pmt_cp; ppmt; i++, ppmt = ppmt->next)
+		old->pmt_counter[i] = delta_counter(new->pmt_counter[i], old->pmt_counter[i],
+						    pmt_delta_format(ppmt));
 }
 
 int soft_c1_residency_display(int bic)
@@ -4071,26 +4065,16 @@ int delta_thread(struct thread_data *new, struct thread_data *old, struct core_d
 	if (DO_BIC(BIC_L2_HIT))
 		old->l2.hits = new->l2.hits - old->l2.hits;
 
-	for (i = 0, mp = sys.tp; mp; i++, mp = mp->next) {
-		if (mp->format == FORMAT_RAW || mp->format == FORMAT_AVERAGE)
-			old->counter[i] = new->counter[i];
-		else
-			old->counter[i] = new->counter[i] - old->counter[i];
-	}
+	for (i = 0, mp = sys.tp; mp; i++, mp = mp->next)
+		old->counter[i] = delta_counter(new->counter[i], old->counter[i], mp->format);
 
-	for (i = 0, pp = sys.perf_tp; pp; i++, pp = pp->next) {
-		if (pp->format == FORMAT_RAW)
-			old->perf_counter[i] = new->perf_counter[i];
-		else
-			old->perf_counter[i] = new->perf_counter[i] - old->perf_counter[i];
-	}
+	for (i = 0, pp = sys.perf_tp; pp; i++, pp = pp->next)
+		old->perf_counter[i] = delta_counter(new->perf_counter[i], old->perf_counter[i],
+						     pp->format);
 
-	for (i = 0, ppmt = sys.pmt_tp; ppmt; i++, ppmt = ppmt->next) {
-		if (ppmt->format == FORMAT_RAW)
-			old->pmt_counter[i] = new->pmt_counter[i];
-		else
-			old->pmt_counter[i] = new->pmt_counter[i] - old->pmt_counter[i];
-	}
+	for (i = 0, ppmt = sys.pmt_tp; ppmt; i++, ppmt = ppmt->next)
+		old->pmt_counter[i] = delta_counter(new->pmt_counter[i], old->pmt_counter[i],
+						    pmt_delta_format(ppmt));
 
 	return 0;
 }
-- 
2.55.0

