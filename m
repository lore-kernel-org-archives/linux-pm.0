Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798180037;
	b=5Ug1lCVi2xCElRmyb3OhXlCgTTcVQk7PkdIxQDPLJJNEqQWODy6HoJ/zNvduKc8wCKeO
	 w4LZMEA/U4LjS8NuX6GaNwuL000H247CvgGvIWHE0ybb5YffxBauzukhpusunrYFm25y7
	 IBha02q1Z1CFz0nUJv7oj+DIlTo18lGAxQo7ojOJxSLfrdxkROkrIAaz6Zp9rQcmHyo26
	 fNFuUOSMsqJ/GlGf3mAUP2e02mKXF/G56P/6h3bhRsJg7qjkd38y7zTFeUGS1QKDATsxY
	 ua+AZwajur5FC+lQV4c1ZxHp1dRLZ79zLBQpPuvg/DPGIArli+NqpuUThPB1PcaO15Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798180037;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e/5Kgxv0Xiuy+PDZbQbs25huzv6xEJFWjJBQ88Grng0=;
	b=vDZofRAsMULX69jq2ni/g+/f7E/47AGV7+ymu7KVcaLVd4oisvoU+exAvuXSEX7/IwyX
	 qPWx2r7MVKsg3kfxoJaPkNkGWCxUnmsjehovaxXXjwvERgLWXX9p08m2ff6Q4Fy1tafJ7
	 Bzi8ue2/7jVwZcMHfEliiCm7s9+IGx9zt6xigCg75ZBS6+Qq9NdEBxJ2wYiYwxGSDEmPa
	 6/K5qy2jUAnWr+/VNJp06GdC0yqmrNLpGr+izRcSq5gKGwREzfFT9Gf+WHDM5wU6/l4Li
	 rF7nmipFCTtG2DUY/qyBoO95azEYDTFGde2XRGG2eLJle/LBe/2M3vCGWZ15ZKdprBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="EbPbQkb/";
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9982E606A31A;
	Fri, 25 Dec 2026 06:27:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9982E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=EbPbQkb/
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798180031; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=e/5Kgxv0Xiuy+PDZbQbs25huzv6xEJFWjJBQ88Grng0=;
	b=EbPbQkb/zohTR8S8GxgVWo3dMur6HqNbB0N4/dar5DYCwccVtlpIlY8CiyBLaCOL3yC8qF0/+zQdBV2DUtkJ7hVD4DgKriU4FFfd+gY/ZW3fmVYyTNfZOPf4mC5GOmVv42LsvXjtUmwid4GkUNAV91wFBPoW1UK7bCiXsu5PwSg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XIapOOY_1798180020;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIapOOY_1798180020 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 25 Dec 2026 14:27:11 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: rafael@kernel.org,
	viresh.kumar@linaro.org
Cc: linux-pm@vger.kernel.org,
	zhongqiu.han@oss.qualcomm.com,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	ananthu.cv@oss.qualcomm.com,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>,
	stable@vger.kernel.org
Subject: [PATCH] cpufreq: Fix boost_freq_req not dropping to non-boost max on disable
Date: Fri, 25 Dec 2026 14:26:58 +0800
Message-ID: <20261225062658.117675-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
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

policy_set_boost() updates boost_freq_req from policy->cpuinfo.max_freq
after invoking the driver's set_boost() callback.  For drivers using
cpufreq_boost_set_sw(), that callback calls
cpufreq_frequency_table_cpuinfo(), which only raises cpuinfo.max_freq
(to preserve driver-set values above the table maximum, as introduced
by 538b0188da46).  After boost is disabled, cpuinfo.max_freq therefore
still holds the previous boost ceiling, so boost_freq_req is updated
to the stale boost value instead of the non-boost maximum.

On a subsequent limit refresh, cpufreq_set_policy() reads the aggregated
QoS maximum (which includes boost_freq_req) and can restore policy->max
to the boost ceiling even though boost is now disabled.

For cpufreq_boost_set_sw() users, compute the boost ceiling directly
from the frequency table when boost entries are present, instead of
trusting the one-way-guarded cpuinfo.max_freq.  On enable, use the
highest table frequency (including boost entries); on disable, use the
highest non-boost frequency.  When no non-boost entries exist (all-boost
table), fall back to the full table maximum.  Policies with a private
set_boost() callback, without a frequency table, or without boost
entries keep using cpuinfo.max_freq, preserving the behavior of CPPC,
amd-pstate and acpi-cpufreq (MSR).

This is an alternative implementation of the fix proposed by Ananthu C V
in the schedutil boost-frequency series, without adding a max_base_freq
field to struct cpufreq_cpuinfo.

Link: https://lore.kernel.org/all/20260929-schedutil-boost-frequency-handling-v3-2-68de169498c7@oss.qualcomm.com/
Fixes: 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request")
Cc: stable@vger.kernel.org
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
Validation:
- Build: W=1 drivers/cpufreq/cpufreq.o on ARM64, no warnings.
- Direct production-function A/B harness (56 checks):
  - Base arm: boost_freq_req stays at 3000000 and policy.max resurrects
    to 3000000 after mixed-table boost disable (2 failures).
  - Fixed arm: 28/28 PASS, covering mixed-table enable/disable/refresh,
    user-cap interaction, no-boost-table, CPPC-like no-table,
    private-callback preservation and all-boost disable failure paths.
- Independent adversarial review: no Critical/High findings.

 drivers/cpufreq/cpufreq.c | 38 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 48b2ccaa8c0b..f20d00fd325b 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -581,6 +581,7 @@ static ssize_t show_local_boost(struct cpufreq_policy *policy, char *buf)
 
 static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
 {
+	unsigned int max_freq;
 	int ret;
 
 	lockdep_assert_held_write(&policy->rwsem);
@@ -596,7 +597,42 @@ static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
 		return ret;
 	}
 
-	ret = freq_qos_update_request(&policy->boost_freq_req, policy->cpuinfo.max_freq);
+	if (cpufreq_driver->set_boost == cpufreq_boost_set_sw &&
+	    policy->freq_table) {
+		struct cpufreq_frequency_table *pos;
+		unsigned int max_base = 0, max_all = 0;
+		bool has_boost = false;
+
+		/*
+		 * cpufreq_boost_set_sw() updates cpuinfo.max_freq via
+		 * cpufreq_frequency_table_cpuinfo(), which only raises
+		 * the field to preserve driver-set values above the
+		 * table maximum.  After boost disable the field may
+		 * therefore still hold the previous boost ceiling.
+		 * Compute the correct ceiling from the table instead.
+		 */
+		cpufreq_for_each_valid_entry(pos, policy->freq_table) {
+			if (pos->flags & CPUFREQ_BOOST_FREQ)
+				has_boost = true;
+			if (pos->frequency > max_all)
+				max_all = pos->frequency;
+			if (!(pos->flags & CPUFREQ_BOOST_FREQ) &&
+			    pos->frequency > max_base)
+				max_base = pos->frequency;
+		}
+
+		if (has_boost) {
+			max_freq = enable ? max_all : max_base;
+			if (!max_freq)
+				max_freq = max_all;
+		} else {
+			max_freq = policy->cpuinfo.max_freq;
+		}
+	} else {
+		max_freq = policy->cpuinfo.max_freq;
+	}
+
+	ret = freq_qos_update_request(&policy->boost_freq_req, max_freq);
 	if (ret < 0) {
 		policy->boost_enabled = !policy->boost_enabled;
 		cpufreq_driver->set_boost(policy, policy->boost_enabled);
-- 
2.47.3

