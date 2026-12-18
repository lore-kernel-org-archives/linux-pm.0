Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605313;
	b=Q36TSwURhS+xJ3UKMx+quBcXx0mYIhMBXUUozbefqrxKNwU7Dh51CjrFedn80ZNdfRQk
	 RoqJGRfSqRdjHtGvue4lEn6uM9BZ+yI4p8wHmSeuU+VAKrk4FXbPN9CSpZ0R2IBuKEoJK
	 Zu6C+L+BKNgm2am7tAM4rQj1IQHM96qixNiQ1TCyl5kdiBuqidhD6lkzb+mAs9zBDMxv0
	 E3f8OwBfIiZqAKA7jyDsXFa7Z7HZJMdLQRFnw4PevejzKUGldy4WiA0Sz/TWBvcDnWGMk
	 rJTA9B1YqVbd6iqdiIUBn2YuhO94e1wa1iLFWcEQjyWHca1c6Fr20QOxK6pAoIwJMlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605313;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=chi6+m4wctltiDWXe/ZnFGe20wm/X4+ey9D6t7yvyao=;
	b=rWm5ky0mjqwwWBbdwiuhUYSJSLsTfdJNssIdtm7MmJ/yGXX6fvNwV7WlXBYhihI3uvOf
	 JaK+P0WueTliKDDUVCkrWZ0HraSjgiCsySk1dHDu8LHaQAqV8BuB5O8cKwlFtoRytPQ7O
	 L+PzbxvwOfuPcfgQV9YlV8CLz3+Y6jb4k2AjwflPe0/j3GC3RQYVdeEyrWWa8/hvQgmOg
	 S1QZMPH1o5mGmHah/u0KWVlr9QYxFKwSH/88hqZDwQDRfkIwCvTX/MHGnQ8bZpR4j/z0S
	 qJpfl4nnJHw9pH4EES6F5Lo6Nc5qwWRFJalqUmi3WdkJweiXx+IkwHN3n7+ToBhJ9HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=UWQesjf3;
	arc=none smtp.remote-ip=115.124.30.97
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63958606A32D
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63958606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=UWQesjf3
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797605302; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=chi6+m4wctltiDWXe/ZnFGe20wm/X4+ey9D6t7yvyao=;
	b=UWQesjf31KZ6TLomVX+r1cOwXtEydNKhvAADWaAlzgO/ve5KS6cJetl5DFrGOMfgkrPPU7nypctEX9rhJKhNizdmkzD/N1MFeN25yoe1HDoDUa5Ts/OKQwymV+kSkEA1/87Wy1X1yqloEmzQEpqjt1JF020VZf1of1rDhbXt8Bo=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R861e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=4;SR=0;TI=SMTPD_---0XHefFq6_1797605291;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHefFq6_1797605291 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 22:48:21 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH] cpufreq: Restore cpuinfo when set_boost fails
Date: Fri, 18 Dec 2026 22:48:08 +0800
Message-ID: <20261218144808.2655706-1-jiangtianfeng@linux.alibaba.com>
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

cpufreq_boost_set_sw() rescans the policy frequency table and updates
cpuinfo. If the driver callback fails after changing that state,
policy_set_boost() restores only boost_enabled and leaves the modified
cpuinfo frequency range behind.

Save the complete cpuinfo before invoking the callback and restore it on
failure. Also restore it when the subsequent QoS update fails, and report a
failed reverse driver callback without replacing the original QoS error.
This keeps the local flag and the frequency range consistent with the state
before the failed operation; it does not guarantee recovery of arbitrary
driver-private hardware state.

Qoder, an AI coding assistant, helped analyze the state transition and
prepare this fix.

Validation: ARM64 W=1 object and complete Image builds passed. An isolated
KVM fake-driver A/B on thermal/linux-next reproduced the stale cpuinfo max
on the unfixed base and restored the local flag and cpuinfo min/max with
this patch, while preserving the successful policies and global state from
the partial-enable series. QoS-failure injection, reverse-callback failure,
concurrency and real hardware validation were not run.

Fixes: 218a06a79d9a ("cpufreq: Support per-policy performance boost")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/cpufreq/cpufreq.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 48b2ccaa8c0b..038d4f372c97 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -581,6 +581,7 @@ static ssize_t show_local_boost(struct cpufreq_policy *policy, char *buf)
 
 static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
 {
+	struct cpufreq_cpuinfo saved_cpuinfo;
 	int ret;
 
 	lockdep_assert_held_write(&policy->rwsem);
@@ -588,18 +589,27 @@ static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
 	if (policy->boost_enabled == enable)
 		return 0;
 
+	saved_cpuinfo = policy->cpuinfo;
 	policy->boost_enabled = enable;
 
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
+			pr_err("%s: Failed to restore BOOST for CPU%d after QoS error: %d\n",
+			       __func__, policy->cpu, restore_ret);
+		policy->cpuinfo = saved_cpuinfo;
 		return ret;
 	}
 

base-commit: daf3a6de9acc6b1a219992d432a93eb5a74e0053
-- 
2.47.3

