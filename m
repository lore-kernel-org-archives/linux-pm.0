Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951064;
	b=YjnqYN79Vw4VJTMHDZSrG8JSstUyPdG+BGHacFYWdScmsvkk//zObTlCmccgDnPVq8Kn
	 +ChOG5hkKkihJ2OItFloD0nbuLMwX1DWqk9IEkdjwpiSupXFSLM7N52eEcTzRU5Bb4c2F
	 IjVyV0VuwpYmv4lPZHkmEnMToceLailEKgWzlVGy+HefHPw4iPBl86dBpFIFpbmnX7qkl
	 6POaE3l8Lc5xm0KkNLD4re95YanSK+jmFp6MnWTOSo24idrgFllqPpcA3yieDuO7PLvBS
	 IvZfD2DS/dIaksztmUXOOgiZ/RsXecRPr0KvPIJdx6sAfNnGlqViXqO46m+DiCpGORQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951064;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3Y1+GkQItes5/km2Ck48+nL/z2vEv2Jftj82O8GfQHg=;
	b=46aHw8CHBMsU5xrA3unfDWrcfWOAYQVizd/Zbubl9k75qBts6+/troWB4XWf/89uNeGS
	 /JBRupjSkBw/USc9mZbteR4UZvFB+tFaNSnQm76ALKYurYssxRn2k7NxVv0vSShr8QsbU
	 9DCUm1AeB8QTSFfrLv7tcU8Y5UIpVyHk9607JH7yjtToHaTX4K37t6ZcScAq1IMSeihxl
	 hjHroNFhiTMRt8dSBkSeuTXkWqvttg+mpJeeiiOgtTnfYCwvAjYDplb+nssv3AoagOnKS
	 ozfWQrphNGTImUKUH/LBQpIIfV5/2jMskUM4GWOslmwld+NFXwl1u1wj1irOaepZYyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=J0PSGxys;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432E2606A31A
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 14:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 432E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=J0PSGxys
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797951056; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=3Y1+GkQItes5/km2Ck48+nL/z2vEv2Jftj82O8GfQHg=;
	b=J0PSGxysk6jfkwJnZ3U0suljAKJWxHbzM2aL9aVwKPqmFTF41/ZI4hGPiD50Evc0g2nyAT2ArUzmNF/Yu364wjIgtOrhdt6tq6tFuiDiq0jlV5R7AIBi9ogyV61fsAX+g1JNiytKN7oQLDc9+u1tmS5CljgzK93EnOZRgeEAF20=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XI6uEMl_1797951054;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XI6uEMl_1797951054 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 22:50:56 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: rafael@kernel.org,
	viresh.kumar@linaro.org
Cc: linux-pm@vger.kernel.org,
	zhongqiu.han@oss.qualcomm.com,
	jiangtianfeng@linux.alibaba.com
Subject: [PATCH v4] cpufreq: Harden boost state rollback
Date: Tue, 22 Dec 2026 22:50:51 +0800
Message-ID: <20261222145052.2474667-1-jiangtianfeng@linux.alibaba.com>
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

A ->set_boost() callback can refresh policy->cpuinfo through
cpufreq_boost_set_sw() before reporting an error. Save the complete cpuinfo
before invoking the callback and restore it together with the local boost
flag if the callback fails. Also restore cpuinfo if updating boost_freq_req
fails after a successful callback, and report a failed reverse callback
without replacing the original QoS error.

No current in-tree driver has been identified that leaves cpuinfo modified
when ->set_boost() fails, and normal live policies do not provide a known
reachable boost_freq_req update failure. Treat both paths as defensive
state-consistency hardening for the callback contract, not as fixes for a
demonstrated driver or platform failure.

Qoder, an AI coding assistant, helped analyze the state transition and
prepare this hardening.

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Link: https://lore.kernel.org/linux-pm/20261221150115.3387424-1-jiangtianfeng@linux.alibaba.com/
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
Changes since v3:
- Use %u for policy->cpu in the reverse-callback error log.
- Move Validation and the complete version history into patch notes.

Changes in v3:
- Reframe both paths as defensive hardening with no identified in-tree trigger.
- Explain the synthetic fake-driver fault injection and drop the Fixes tag.
- Rename the subject and update only the commit message; code is unchanged.
Link: https://lore.kernel.org/linux-pm/20261221150115.3387424-1-jiangtianfeng@linux.alibaba.com/

Changes in v2:
- Initialize saved_cpuinfo at its declaration without changing either rollback path.
- Retain Viresh's Acked-by and link to v1.
Link: https://lore.kernel.org/linux-pm/20261221063353.2460905-1-jiangtianfeng@linux.alibaba.com/

Changes in v1:
- Save and restore complete cpuinfo on set_boost and QoS failures.
- Report a failed reverse callback without replacing the original QoS error.
Link: https://lore.kernel.org/linux-pm/20261218144808.2655706-1-jiangtianfeng@linux.alibaba.com/

Validation:
- v1 ARM64 W=1 object and complete Image builds passed.
- The v1 isolated KVM fake-driver A/B exercised the unfixed and fixed core.
  The fake callback invoked the real cpufreq_boost_set_sw() and then returned
  an injected error after the frequency-table refresh. This synthetic fault
  injection reproduced stale cpuinfo.max on the unfixed base and verified
  restoration of the local flag and cpuinfo min/max with the fix. Successful
  policies and global state from the partial-enable series were preserved.
  It does not demonstrate a current in-tree driver or platform hitting the path.
- v2 only initialized saved_cpuinfo at its declaration and did not repeat A/B.
- v3 changed only the commit message and did not repeat A/B.
- v4 changes only the format specifier and patch presentation, and does not
  repeat A/B.
- QoS-failure injection, reverse-callback failure, concurrency and real
  hardware validation were not run.

 drivers/cpufreq/cpufreq.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 48b2ccaa8c0b..f5b1d6a84132 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -581,6 +581,7 @@ static ssize_t show_local_boost(struct cpufreq_policy *policy, char *buf)
 
 static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
 {
+	struct cpufreq_cpuinfo saved_cpuinfo = policy->cpuinfo;
 	int ret;
 
 	lockdep_assert_held_write(&policy->rwsem);
@@ -593,13 +594,21 @@ static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
 	ret = cpufreq_driver->set_boost(policy, enable);
 	if (ret) {
 		policy->boost_enabled = !policy->boost_enabled;
+		policy->cpuinfo = saved_cpuinfo;
 		return ret;
 	}
 
 	ret = freq_qos_update_request(&policy->boost_freq_req, policy->cpuinfo.max_freq);
 	if (ret < 0) {
+		int restore_ret;
+
 		policy->boost_enabled = !policy->boost_enabled;
-		cpufreq_driver->set_boost(policy, policy->boost_enabled);
+		restore_ret = cpufreq_driver->set_boost(policy,
+						       policy->boost_enabled);
+		if (restore_ret)
+			pr_err("%s: Failed to restore BOOST for CPU%u after QoS error: %d\n",
+			       __func__, policy->cpu, restore_ret);
+		policy->cpuinfo = saved_cpuinfo;
 		return ret;
 	}
 

base-commit: daf3a6de9acc6b1a219992d432a93eb5a74e0053
-- 
2.47.3

