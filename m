Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997316;
	b=HfYAYRQIIBMvTmtkhegIEAUxnZVd/tJCYfKmBTx3wjlYhB6z7wE65xkopoiSD61xYsLy
	 nu+vwd0MTyKEl8iVXiUrFSvBJEXYUBOCXENx2y7MaWQTKBFt731tihsXzUp8LM3+TwWnM
	 OThqPcaRMTsZWFzmpDJVnuIIiDYLqDkIWW/ZgFiDXq99+6iCHjpcUkXf4H27J47FKZH7A
	 ghDe5K0id0VfV5Ugvrk9RlWa/CuHL6Zf+m0QGtqcjOjinwKa5ygYtkCGZLl/v1fvV68Uv
	 AOp9Qb/IMxQJ784g87r//jpfUoXSfO+yN1N18HKy91SjFjMfRF5CZSa/cDE1Npu9Qfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997316;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a+aV1klxgfA9mkWMUw/tA74w+XyeQkGxCyjcKIhAqas=;
	b=ObjYEliWqx6NcPVE4h7NeWW33O2QOxOtso7wZzAMqsSDO4xgm/VUfs5iqB6EGiqDxNuv
	 FNSJ0alQofksZ6/VruxigjecLiVpVy+UtNaGmHrTbDrmZ21xeyXqgqXlxywfYTwgCp+Uw
	 qjr+6+gUbb7Jtsrs15paJn9eimJlSxDBX0nRLUhzxGwBwA+bVKzcBBnnUNslFK2rbckC5
	 s1bHnOztpQiybLTLA8F/O5pJc2CZBCdkEk6W8LJqytuRt9pqy//3yTSSRdz7Ot3zfrRRy
	 jMMXj1Tu5OefZvjjEWvVqBKc3w7bQabP1Pi52Jm2WDz9YHxNd3ycdN2voI6IkU28Mww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=P5arSv2S;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FA5606A68B
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 03:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1FA5606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=P5arSv2S
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797997307; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=a+aV1klxgfA9mkWMUw/tA74w+XyeQkGxCyjcKIhAqas=;
	b=P5arSv2Sa2+JGMvRVHySlsqiKVsVsKnSDj0+KfZoZ9QEqZm4BKuBLSDBo5hNRWHd9qkuSYcHGRpGSfMLeqzpH7GJBD/CpkdgqjN4Fj8IT34F9DqOERD/vvz4fnLgHbwXQKskkRvgVjpb4KGYIlsP2O2NWFcXQsCFvm8HF2a5oRQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XICkW49_1797997306;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XICkW49_1797997306 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 11:41:47 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: rafael@kernel.org,
	viresh.kumar@linaro.org
Cc: zhanjie9@hisilicon.com,
	zhenglifeng1@huawei.com,
	christian.loehle@arm.com,
	sumitg@nvidia.com,
	linux-pm@vger.kernel.org,
	jiangtianfeng@linux.alibaba.com
Subject: [PATCH] cpufreq: CPPC: Harden autonomous mode rollback
Date: Wed, 23 Dec 2026 11:41:44 +0800
Message-ID: <20261223034144.256953-1-jiangtianfeng@linux.alibaba.com>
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

Restoring the previous autonomous mode can itself fail after a bounds
update error. The existing rollback ignores that reverse callback failure
and always caches the old mode, which can diverge from the actual hardware
state.

Check the reverse callback, warn when it fails and read the actual mode
back. If the readback also fails, retain the requested mode as the
best-effort cached state. Preserve the original bounds error and the
previous min/max limits. This does not claim transactional recovery of the
hardware state.

Qoder, an AI coding assistant, helped analyze the rollback and develop the
fault-injection coverage.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
Validation:
- Direct-production store_auto_select() A/B harness: the base reproduced
  stale cached mode in two reverse-failure cases; the patched function
  passed all six scenarios, including reverse restore failure, readback
  failure, actual disabled state, restore success and initial errors.
- ARM64 W=1 drivers/cpufreq/cppc_cpufreq.o build passed.
- No real hardware autonomous-mode transition or power effect was tested.

 drivers/cpufreq/cppc_cpufreq.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/cpufreq/cppc_cpufreq.c b/drivers/cpufreq/cppc_cpufreq.c
index b2af24ae5008..fc8ae6728e64 100644
--- a/drivers/cpufreq/cppc_cpufreq.c
+++ b/drivers/cpufreq/cppc_cpufreq.c
@@ -933,10 +933,22 @@ static ssize_t store_auto_select(struct cpufreq_policy *policy,
 
 		ret = cppc_set_perf(policy->cpu, &cpu_data->perf_ctrls);
 		if (ret) {
+			bool actual_auto_sel;
+			int restore_ret;
+
 			cpu_data->perf_ctrls.min_perf = old_min_perf;
 			cpu_data->perf_ctrls.max_perf = old_max_perf;
-			cppc_set_auto_sel(policy->cpu, old_auto_sel);
-			cpu_data->perf_ctrls.auto_sel = old_auto_sel;
+			restore_ret = cppc_set_auto_sel(policy->cpu, old_auto_sel);
+			if (restore_ret) {
+				pr_warn_ratelimited("Failed to restore autonomous selection on CPU%u: %d\n",
+						    policy->cpu, restore_ret);
+				if (!cppc_get_auto_sel(policy->cpu, &actual_auto_sel))
+					cpu_data->perf_ctrls.auto_sel = actual_auto_sel;
+				else
+					cpu_data->perf_ctrls.auto_sel = val;
+			} else {
+				cpu_data->perf_ctrls.auto_sel = old_auto_sel;
+			}
 			return ret;
 		}
 	}
-- 
2.47.3

