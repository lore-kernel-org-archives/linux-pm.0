Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865289;
	b=Jyqi/WcTS1PaQsuzzF7gaKzsPvhcE25JtcvY00uymqj1nxoI3ncLL8Gdv309MZDMfmXo
	 DVi0xQYlSqojonqtoFMzce+ekHf++RMgrr2Fv9F+rW6dP9sffPYk1KGHzwGKtZDPcFFbH
	 SER9X5OH9Hs5V33TfUkWXDpT++8+nSl251D/zHY+cJXVdrtJii+DcsPUPNFm8w3guN4Qa
	 CfP+VfkX2OUdFZ8xPQlGnnelEt1P2Z+LfVcTH4iBgAo8PGf3oKkGIC3sCJL4lm4RTMdUw
	 VyqZwv2Vy9U5+ATmzFZVtU4QS1u7mU0nufk7GFVEiagUMs0ZlWY/xPBcBCcPQ4Wv1aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865289;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BTDfq4mZVuPxKeEZt1yYpOtA3fLmraq4h6m7nCw5vbs=;
	b=mVFr1gWFafacbvaPm2xLew+jNXZ6IYjaaAsNxREwRtg5Rx3vyxMzRCWWYDnXibzioAvR
	 9PopAXWoxmqCJpSnG3waO/wqSwzBI8VTRnPOdPIiDYkwAOQ2W1c824vnuPtK5rSZni6a2
	 6O38NLsoV5b75vc4ZS4fzsaB3hvU7woPxEb/SBXnqUoK8bBh1wcu5EvViMANZew0T0Ulz
	 z8hzQzrNSKZpVvUmFwdofJo90p8j/1IIjrI6VoUzmPuxs0ApQzDPfiVu1+yYxiMJ4QxLE
	 KFAaaGerF8fFcSPIodVAO/XHzXvE0NM4YHcbKTN0jr2G8PHnKjpd3rspUJON3ACawVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xzjtFe+W;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3AA1606A31A
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 15:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3AA1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xzjtFe+W
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797865279; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=BTDfq4mZVuPxKeEZt1yYpOtA3fLmraq4h6m7nCw5vbs=;
	b=xzjtFe+WFdUEzbgHk9btPg1OtALyPPcU3W0Ip174ogdViQpN3mxhvHiu7iL3qe8WPh807f867NC05mrlCSonwcNpmImUjch4YZUSwCbkVlc8TCz1EKiQAWVr8jukOGJI/dVMJd8BRw4smq5f8RbEiSYAmduDt/+XKPqx4sXf84A=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=4;SR=0;TI=SMTPD_---0XHvWX8j_1797865277;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHvWX8j_1797865277 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 23:01:18 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: rafael@kernel.org,
	viresh.kumar@linaro.org
Cc: linux-pm@vger.kernel.org,
	jiangtianfeng@linux.alibaba.com
Subject: [PATCH v3] cpufreq: Harden boost state rollback
Date: Mon, 21 Dec 2026 23:01:15 +0800
Message-ID: <20261221150115.3387424-1-jiangtianfeng@linux.alibaba.com>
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

Validation: v1 ARM64 W=1 object and complete Image builds passed. An
isolated KVM fake-driver A/B exercised the unfixed and fixed core. The fake
driver's set_boost callback invoked the real
cpufreq_boost_set_sw() and then returned an injected error after the
frequency-table refresh. This
synthetic fault injection reproduced the stale cpuinfo max on the unfixed
base and verified restoration of the local flag and cpuinfo min/max
with the fix. Successful policies and global state from the partial-enable
series were preserved. It does not demonstrate a current in-tree driver or
platform hitting the path. v2 only initialized saved_cpuinfo at its
declaration and did not repeat that A/B; v3 changes only the commit
message.
QoS-failure injection, reverse-callback failure, concurrency and real
hardware validation were not run.

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Link: https://lore.kernel.org/linux-pm/20261221063353.2460905-1-jiangtianfeng@linux.alibaba.com/
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
Changes since v2:
- Reframe both paths as defensive hardening with no identified in-tree trigger.
- Explain the synthetic fake-driver fault injection and drop the Fixes tag.
- Rename the subject and update only the commit message; code is unchanged.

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

