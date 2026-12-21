Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836255;
	b=Xp3JOeRsKaLtFRqgL/HKCrWTgbjR22Ldg9b3hnJuT3d8lKcSDCvIvckC6U1uPHtsq3cY
	 7DgV28mtfo28rVIdCFf8P51B/uVZMEUYRXCYb0W24BR7iwWX/HYoqYjAWNFSzzgWg+Yd2
	 Dd+Y79YqMzWpNuK+Cs77TvzhJpKZopm+2dHFTwUUdGcyZ6yu4IRMV2IKqJRra7ItG+s9D
	 1Eod8+tXwTf/SRPxDHtZcneKeU2BkhcA2AD5+0GwrkzYbC9khtR4mA342X5W2+jFF9bTY
	 FgnP1MwpAP0LX68Au9tCCnPTN62765N3BQR6SEOFy9uQgpaRX18xwGo81TglTp4ziOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836255;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j6r9OLHn68dfCqvazS+lb37l2qH1MOqpbQ/s4BFSLK4=;
	b=YcQLqmfqXWA98CPPVTeiKIkGG5+RU3M8uggZwoDZSJkJGCDpA+QLKKmWez/r/icc8+4I
	 pJFvXFK1l70JIIfA8qYPLwwqnVRJ2m7mgUNH1PeBIrD2D5GwZ0LgaqZb7bVZMQs12AJx3
	 a5F9euvTK9C6yJxFknkqWAY23euSZ1kuJxOHAEubWuBTst5/FVg2/oJZOtNHvrsQ2tx4q
	 +lANsdT7Tjhjrmm+4djHa/PWGvk8Bdn61KLvW3OD9ersjXOTVC7tslao1Sw3xkET9mujA
	 UGPlqSP7NT8jYXU5Y9wBClmfprBtb/X2LakDlFmQmCET7K/fISUKv1NdqGCoDl8h6gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=KduPNNAd;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A290606A685;
	Mon, 21 Dec 2026 06:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A290606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=KduPNNAd
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797836252; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=j6r9OLHn68dfCqvazS+lb37l2qH1MOqpbQ/s4BFSLK4=;
	b=KduPNNAd8MB0s4k3eoOyDrITMAzpSwQxzZb/Xjc/3vXJRprASx0I4v0zvZMFTYUfXqwlseE/pk3LCEYYHLdoz11SPXlT3sjGI0edt/5cKHQenDwwKDNXn9SPtitSzyEHkgzaUOrCxFsiqv5MRe6U6ABTfsiv7/rAhldU5Xv9ZnM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R901e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=qinyuntan@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XHnHUIx_1797836251;
Received: from banye.tbsite.net(mailfrom:qinyuntan@linux.alibaba.com fp:SMTPD_---0XHnHUIx_1797836251 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 14:57:31 +0800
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
Subject: [PATCH v2 4/4] tools/power turbostat: Fix --cpu summary description
Date: Mon, 21 Dec 2026 14:57:24 +0800
Message-ID: <20261221065724.620430-5-qinyuntan@linux.alibaba.com>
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

The man page says the summary always includes all CPUs. A numeric
--cpu list also selects which CPUs contribute to per-CPU statistics
in the summary. The core and package keywords only filter output rows.

Clarify the scope of per-CPU statistics and distinguish them from
shared counters such as SysWatt, which still measures platform power.

Fixes: 0fe375290137 ("tools/power/turbostat: Obey allowed CPUs for system summary")
Signed-off-by: Qinyun Tan <qinyuntan@linux.alibaba.com>
---
 tools/power/x86/turbostat/turbostat.8 | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/power/x86/turbostat/turbostat.8 b/tools/power/x86/turbostat/turbostat.8
index 3242b5f817f5..129180225a24 100644
--- a/tools/power/x86/turbostat/turbostat.8
+++ b/tools/power/x86/turbostat/turbostat.8
@@ -96,7 +96,7 @@ name as necessary to disambiguate it from others is necessary.  Note that option
 		'%x' hex identifier of the PMT MMIO region.
 .fi
 .PP
-\fB--cpu cpu-set\fP limit output to system summary plus the specified cpu-set.  If cpu-set is the string "core", then the system summary plus the first CPU in each core are printed -- eg. subsequent HT siblings are not printed.  Or if cpu-set is the string "package", then the system summary plus the first CPU in each package is printed.  Otherwise, the system summary plus the specified set of CPUs are printed.  The cpu-set is ordered from low to high, comma delimited with ".." and "-" permitted to denote a range. eg. 1,2,8,14..17,21-44  Multiple invocations of --cpu are OR'd together.
+\fB--cpu cpu-set\fP select CPUs to monitor or limit the rows displayed.  If cpu-set is the string "core", then the system summary plus the first CPU in each core are printed -- eg. subsequent HT siblings are not printed.  Or if cpu-set is the string "package", then the system summary plus the first CPU in each package is printed.  A numeric cpu-set limits which CPUs are monitored and included in per-CPU summary statistics.  The cpu-set is ordered from low to high, comma delimited with ".." and "-" permitted to denote a range. eg. 1,2,8,14..17,21-44  Repeated numeric --cpu options select the union of the sets.  For example, --cpu 1 --cpu 3 selects CPUs 1 and 3.  Selected CPUs must be present at startup, and only those allowed by the effective cpuset are monitored.  Numeric sets cannot be combined with "core" or "package".
 .PP
 \fB--hide column\fP do not show the specified built-in columns.  May be invoked multiple times, or with a comma-separated list of column names.
 .PP
@@ -142,7 +142,7 @@ The \fBcommand\fP parameter forks \fBcommand\fP, and upon its exit,
 displays the statistics gathered since it was forked.
 .PP
 .SH ROW DESCRIPTIONS
-The system configuration dump (if --quiet is not used) is followed by statistics.  The first row of the statistics labels the content of each column (below).  The second row of statistics is the system summary line.  The system summary line has a '-' in the columns for the Package, Core, and CPU.  The contents of the system summary line depends on the type of column.  Columns that count items (eg. IRQ) show the sum across all CPUs in the system.  Columns that show a percentage show the average across all CPUs in the system.  Columns that dump raw MSR values simply show 0 in the summary.  After the system summary row, each row describes a specific Package/Core/CPU.  Note that if the --cpu parameter is used to limit which specific CPUs are displayed, turbostat will still collect statistics for all CPUs in the system and will still show the system summary for all CPUs in the system.
+The system configuration dump (if --quiet is not used) is followed by statistics.  The first row of the statistics labels the content of each column (below).  The second row of statistics is the system summary line.  The system summary line has a '-' in the columns for the Package, Core, and CPU.  The contents of the system summary line depend on the column.  For per-CPU statistics, "all CPUs" below means all CPUs monitored by turbostat (see --cpu).  For example, IRQ is the sum of interrupts across the monitored CPUs.  Core, package and platform counters retain their respective scopes.  Columns that dump raw per-CPU MSR values show 0 in the summary.  After the system summary row, each row describes a specific Package/Core/CPU.
 .SH COLUMN DESCRIPTIONS
 .PP
 \fBusec\fP For each CPU, the number of microseconds elapsed during counter collection, including thread migration -- if any.  This counter is disabled by default, and is enabled with "--enable usec", or --debug.  On the summary row, usec refers to the total elapsed time to snapshot the procfs/sysfs and collect the counters on all cpus.
@@ -181,7 +181,7 @@ The system configuration dump (if --quiet is not used) is followed by statistics
 .PP
 \fBC1-, C2-, C3-...\fP The idle governor idle state misprediction statistics. Indicates the number times Linux requested the C1, C2, C3 idle state during the measurement interval, but should have requested a shallower idle state (if it exists and enabled). These statistics come from the /sys/devices/system/cpu/cpu*/cpuidle/state*/above file.  These counters are in the "cpuidle" group, which is disabled, by default.
 .PP
-\fBC1%, C2%, C3%\fP The residency percentage that Linux requested C1, C2, C3....  The system summary is the average of all CPUs in the system.  Note that these are software, reflecting what was requested.  The hardware counters reflect what was actually achieved.  These counters are in the "pct_idle" group, which is enabled by default.
+\fBC1%, C2%, C3%\fP The residency percentage that Linux requested C1, C2, C3....  The system summary is the average over the monitored CPUs.  Note that these are software, reflecting what was requested.  The hardware counters reflect what was actually achieved.  These counters are in the "pct_idle" group, which is enabled by default.
 .PP
 \fBCPU%c1, CPU%c3, CPU%c6, CPU%c7\fP show the percentage residency in hardware core idle states.  These numbers are from hardware residency counters and are in the "hwidle" group, which is enabled, by default.
 .PP
-- 
2.55.0

