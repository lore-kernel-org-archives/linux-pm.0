Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559712;
	b=ELGdnijbnzhyP/LpY7oKMTA8UStDz05wVOA06JnPPQ+b5yB2p9nGPnDXk8d9kENx7+Aj
	 A8ORSjRtB/DhBMrAb+1h1n94DAjxl1rKHf6K08WpRTfuEjC5HuaHaq+uek3CEs1PryiLN
	 x+/uHHcBkdr+YzTb6wCYs5Hkx3hY3wcL9hPiz8YFHAOSJDVErZ2Y/uRRNCaebh/hl2AoY
	 5BjEpSlROQZWb59DrzgmRF5fXfXibo674OUHo5F+WyhZp5VSAQ/1P3doxTeMRdERUZzCK
	 CjVF0ovSIYohaokIORunzAh6zQayxPUs55BmeCHyhCniLtrs1EQu0vPBzZj6QcGfaLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559712;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dp8KxLKmlYsOb2yRju9X6AaaYxWW62SFcnEMNkVhNdY=;
	b=bpA4fSPf09F82ryvQ5BnFsEVP1h0/A+vKfdd58GUM3QgazMKHJwWBou+dqS6SVqNoNjq
	 0sX5kJrFQluaNWygyvqlvDIIsZBoAQMOZViJ06jK1rxgGXLki3EtLLAJjxY1WT/qZ2iJo
	 2r0WWhzebJedfkqiw6j2FqacRaRQgewgrKsU7Yuk1aP+EtNZ9bMvuoHmtKG937H2MrBiQ
	 76IyVzy72NdQc70GvvldSiSmr4nPk/SSdD4DlrDLti8LYqKQlJxpvikwJNeO8H8n3xKa/
	 CxcKm9LO22bEOZf2/HV7Bg4vTt6pTElCkodRX7Bw0xtFzoYlKo/sa08dYaPP8MTJO8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=kGa2XaGV;
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0155A606A6AB;
	Fri, 18 Dec 2026 02:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0155A606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=kGa2XaGV
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797559696; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Dp8KxLKmlYsOb2yRju9X6AaaYxWW62SFcnEMNkVhNdY=;
	b=kGa2XaGVG5//sqL0IamVTocuPzUNOwOfed9h34ZELQKCyeOrfpTcrrMxWYfuxCGzTzAKlWoM7Lde2VwuLW7xSDA/BlI7W4m7XnKWv3OstIIhfIQ8dAqBFW6Q8/Dfov5osHYnUAxrIUmSG9KJgucH7oRlf9U376RsHAku/+JQnAE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R221e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XHcuMqP_1797559685;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHcuMqP_1797559685 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 10:08:16 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Ananthu C V <ananthu.cv@oss.qualcomm.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] cpufreq: Handle tables with only boost frequencies
Date: Fri, 18 Dec 2026 10:08:03 +0800
Message-ID: <20261218020803.3984944-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260929-schedutil-boost-frequency-handling-v3-2-68de169498c7@oss.qualcomm.com>
References: <20260929-schedutil-boost-frequency-handling-v3-2-68de169498c7@oss.qualcomm.com>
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

cpufreq_frequency_table_cpuinfo() skips boost entries when boost is
disabled.  If every valid entry is a boost frequency, min_freq remains ~0,
max_freq remains 0 and the helper returns -EINVAL.

A fresh policy starts with its local boost flag clear and validates the
table before the final boost synchronization.  Normal fresh online of an
all-boost table therefore fails before QoS initialization even when global
boost is enabled.

If an enabled all-boost policy is nevertheless constructed, a dynamic
disable also exposes inconsistent rollback: policy_set_boost() restores
policy->boost_enabled after the error, but the cpuinfo range written by the
failed helper is not restored.  The policy can therefore remain
boost-enabled with cpuinfo.min_freq set to ~0.  This dynamic state issue
currently has synthetic-state evidence; normal fresh online fails earlier.

Track the minimum and maximum across all valid entries and use them only if
boost filtering removed every valid entry.  Empty and all-invalid tables
still fail, and mixed tables do not use the fallback.

This is an RFC because the disable semantics for an all-boost table need
confirmation.  Keeping the full range makes disable succeed, but does not
impose a lower non-boost QoS ceiling when no such entry exists.  If such a
table should instead be rejected, the error path must preserve the previous
cpuinfo/policy/QoS state rather than adopting this fallback.

The pending boost series linked below independently uses the full-table
maximum for its all-boost QoS fallback.  That fallback is after set_boost
and therefore does not itself avoid the earlier generic SW helper error.
This patch does not implement the series' separate max_base_freq handling
for mixed tables.

The OPP DT binding does not require a non-turbo entry, and SCMI marks OPPs
above the reported sustained frequency as turbo, so this input is
constructible through production code.  No specific real platform with an
all-boost table has been confirmed.

A real fake-driver A/B confirmed that base fresh online fails for both
global boost settings, while this patch lets it succeed.  Local/global
disable and re-enable also succeeded, but disable left the QoS ceiling and
an actual 4000000 kHz target unchanged.  The original fresh-online failure
left no active policy or QoS request behind.

The v3-only arm still returned -ENODEV for fresh all-boost online, while
the combined arm passed all 39 checks.  Both v3-containing arms lowered
mixed-table QoS/policy/target from 3000000 to 2000000 kHz on disable and
restored them directly on re-enable; cpuinfo.max_freq remained 3000000 kHz.
No real hardware frequency, power or headroom effect is claimed.

Link: https://lore.kernel.org/all/20260929-schedutil-boost-frequency-handling-v3-2-68de169498c7@oss.qualcomm.com/
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/cpufreq/freq_table.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/cpufreq/freq_table.c b/drivers/cpufreq/freq_table.c
index ea994647abc8..33d8f596852c 100644
--- a/drivers/cpufreq/freq_table.c
+++ b/drivers/cpufreq/freq_table.c
@@ -32,12 +32,19 @@ int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
 {
 	struct cpufreq_frequency_table *pos, *table = policy->freq_table;
 	unsigned int min_freq = ~0;
+	unsigned int min_table_freq = ~0;
+	unsigned int max_table_freq = 0;
 	unsigned int max_freq = 0;
 	unsigned int freq, i;
 
 	cpufreq_for_each_valid_entry_idx(pos, table, i) {
 		freq = pos->frequency;
 
+		if (freq < min_table_freq)
+			min_table_freq = freq;
+		if (freq > max_table_freq)
+			max_table_freq = freq;
+
 		if ((!cpufreq_boost_enabled() || !policy->boost_enabled)
 		    && (pos->flags & CPUFREQ_BOOST_FREQ))
 			continue;
@@ -49,6 +56,12 @@ int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
 			max_freq = freq;
 	}
 
+	/* A disabled all-boost table still needs a valid frequency range. */
+	if (min_freq == ~0) {
+		min_freq = min_table_freq;
+		max_freq = max_table_freq;
+	}
+
 	policy->cpuinfo.min_freq = min_freq;
 	/*
 	 * If the driver has set its own cpuinfo.max_freq above max_freq, leave
-- 
2.47.3

