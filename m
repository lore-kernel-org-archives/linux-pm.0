Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079429;
	b=A63mhwgcATlswKfe+VDhAB2qr+DfdusmRem5t5Hw8uFBm3bKe1O6mrAig33kciv0bgx5
	 GszEMk25MmSEQKBFlyR9DBjdrYGTRQfzyt4LqlHbH7le1qOabF3rBREhEw3Rgs+3bx3jg
	 UF9x3AmyWFf5Dve/3wosEfWS1N8LgPQb++wzIo2b7z6HbPKUIyZNWxIUaTpWOM8fXpy9b
	 0aIltbTvsV6Gg/62irD1HCOwjR0mtJVkProg+VllCGdiQyO8WscaLC2qRvc4IeKgWLVa8
	 70oZj78Mh4OQzRz8mPs41NG1LGBEyuaavxMLm1WrJEoYbZ8kmxo1SrZwtdH7cfjra6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079429;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BvAOmW47gCaVhJ9Ssb9ZuLCHn2NpH09U1H/mvfQ1Quo=;
	b=PRP87NX0EXHCfoOFO+prA2jx/mFR0vAVdH7R5OT+iohLhvJh6JcYWMUn0D/x43Qm7+43
	 PaK9GABzA1DrXTYNT3iaVgynnDKJCspen7UlqpDMLBOsRZ9s6AEFOVuOGyCkAup0BKXcS
	 pEVPihsJZaD1OV1VMdIAmM+Z4izOfxIKN/7SdN1INbB2VeHkFmV/wfO1rQwjT2QKj0Md/
	 4cqOkZkUn6ZgXoZGHAM69N2QpBBo14lccoCkBXmKsOxTKuQt36RSjxCcs5Qkg2fcWXP8Q
	 yHxN7C4jkrRWpQAKR/G1it+nxmWhjwRE/KME4WHh3k81nxuOFVRGMErWviWXXJj1XMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=wCqdUJHO;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B02CF606A31A
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 02:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B02CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=wCqdUJHO
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798079425; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=BvAOmW47gCaVhJ9Ssb9ZuLCHn2NpH09U1H/mvfQ1Quo=;
	b=wCqdUJHOEUjIF9ipuHHZbo7goIMsem1UdTh8MpJ0T/PHmKZoIyAQwTZIhKsfUCMXoR34cbR50lkDRP8IMdMg4Tc0FTweMZTgvGHFpiNLRb6EMZ1CPVRtN80OyQdHycmXW7XRsrEm0B79aUs+o3O4oOn/IIrcoWZ2yCWeDP4Ypys=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XIMu4vH_1798079418;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIMu4vH_1798079418 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 10:30:25 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: rafael@kernel.org,
	viresh.kumar@linaro.org
Cc: linux-pm@vger.kernel.org,
	zhongqiu.han@oss.qualcomm.com,
	jiangtianfeng@linux.alibaba.com,
	Christian Loehle <christian.loehle@arm.com>
Subject: [PATCH v6] cpufreq: Harden boost state rollback
Date: Thu, 24 Dec 2026 10:30:15 +0800
Message-ID: <20261224023015.780099-1-jiangtianfeng@linux.alibaba.com>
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
Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Reviewed-by: Christian Loehle <christian.loehle@arm.com>
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
Changes since v5:
- Remove the blank line between Reviewed-by and the backporter's SoB.
- Add Christian Loehle's Reviewed-by.
- No code changes.

Changes in v5:
- Drop the previous-version Link from the commit trailers.
- Add Zhongqiu Han's Reviewed-by.
- No code changes.

Changes in v4:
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
- v4 changed only the format specifier and patch presentation, and did not
  repeat A/B.
- v5 changed only the commit trailers and did not repeat A/B.
- v6 changes only the Reviewed-by formatting and does not repeat A/B.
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

