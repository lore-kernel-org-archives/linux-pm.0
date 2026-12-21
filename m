Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834848;
	b=iUrPjuVDUJ6XuGRWVrVhZZ1WgE6x7U7Du9iUsQ94MkCWPOxWD38crA1NzzGAm8YV1Jpe
	 PQU+hzZDcHVPPqEJPma1pMAmsAWg6wfhC+nd0ZCySoZwBYWjblsCJaafHM9jsGoQxiCAn
	 V5FsvB50A0vSwWTvFERC1vph3tFhPnEeYE92u+aqNRt2EmEfXFotXfkCbb4TeY/oZEwFt
	 Yf70Tq9d6sTix/yYt3NwxuuKA0tKx+foqakyQrhlfpMLXHhL3zqmMzukf909m3bm/DR5i
	 vUhp7oV6UTxsM6mQ33ECjBuBEetivsxWlgfrXO0Y6+miuJJD8F3pMNmnLepCgq/j4hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834848;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OoSj914Xmq2xcmk4nnscN3FeOPrfnkIEK4tkg59ptP4=;
	b=BQYQmVwV2ahdqQyS4+fod7OxIwz0peMyVHP8sLqZeiTBpQklHWlc09fHZZ70jMPQFAyG
	 0Xm9CYgk5KKu6EZfHnR6RCKkEJ6mFsGue2dLOFTblH2zSo9IKnpozRFxB/U+oQOfJ0rMp
	 I48U+dJTsQqlHxdbO4HeiW4uO8DImaLVIZ1Q/Bo+KdqnpPqG65qChkKMSwaGh5eQM1aTV
	 4kfMQdjFR2A/AkJNP5c17gXhOLpNeRJ2lVpV1QqhNNyIJr8qIWyr8Y/tdYelQY3CDZvog
	 tEjk+hGOMcrF98y35g2Jd7WY7wPFvygj4d1zkgyr8TT0x+18KOWGnbyg2NwgT74gapQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=j2G5dlIU;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07212606A31A
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 06:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07212606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=j2G5dlIU
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797834844; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=OoSj914Xmq2xcmk4nnscN3FeOPrfnkIEK4tkg59ptP4=;
	b=j2G5dlIUrJP4n4AIFU1Xb0W/aBeHc7oHiRrYqsgH11LbM1AMY1edqO1RccTPhCmDZu1T44nVKHeweH5mVM6ifODKTx1adcGLW5vYcKjZb6Yby8usEjQegE8ayjVmqz5Cuk1Zjd00YjuEVSMxeXDVzLxD8pQ3zl7aAlsA0PaYTRE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068066194;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=4;SR=0;TI=SMTPD_---0XHm9vTO_1797834835;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHm9vTO_1797834835 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 14:34:04 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: rafael@kernel.org,
	viresh.kumar@linaro.org
Cc: linux-pm@vger.kernel.org,
	jiangtianfeng@linux.alibaba.com
Subject: [PATCH v2] cpufreq: Restore cpuinfo when set_boost fails
Date: Mon, 21 Dec 2026 14:33:53 +0800
Message-ID: <20261221063353.2460905-1-jiangtianfeng@linux.alibaba.com>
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

Validation: v1 ARM64 W=1 object and complete Image builds passed. An
isolated KVM fake-driver A/B on thermal/linux-next reproduced the stale
cpuinfo max on the unfixed base and restored the local flag and cpuinfo
min/max with the fix, while preserving the successful policies and global
state from the partial-enable series. v2 only initializes saved_cpuinfo at
its declaration and does not repeat that A/B. QoS-failure injection,
reverse-callback failure, concurrency and real hardware validation were not
run.

Link: https://lore.kernel.org/linux-pm/20261218144808.2655706-1-jiangtianfeng@linux.alibaba.com/
Fixes: 218a06a79d9a ("cpufreq: Support per-policy performance boost")
Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
Changes since v1:
- Initialize saved_cpuinfo at its declaration as suggested by Viresh.
- Carry Viresh's Acked-by.

 drivers/cpufreq/cpufreq.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 48b2ccaa8c0b..ac6d37b65a05 100644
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
+			pr_err("%s: Failed to restore BOOST for CPU%d after QoS error: %d\n",
+			       __func__, policy->cpu, restore_ret);
+		policy->cpuinfo = saved_cpuinfo;
 		return ret;
 	}
 

base-commit: daf3a6de9acc6b1a219992d432a93eb5a74e0053
-- 
2.47.3

