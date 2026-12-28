Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491572;
	b=b5xzAeyqZDmeMeNUtjbZ9L9cfv2qI6VHw7LEoUKH0TG4T+u2Tyhi+M+RITWrZu1F2a33
	 Ph2OSfeMeTRPzeP+8vKMcVSCFLug0KBfJ8etGd7kU//3hXlX/oxjrvdwwIQO4tZzDdQcN
	 oIjBqHmyxa2dTAv+LAsoc/mdro7IQZEyAhN7uXe+9a67ZO2sZiUW08gI8sHBKHiYoE/dr
	 QqlnRYWV+dDp4NwtUc3gWfDfoXojXy2u+6UECwkSbi0J0VjjoYC8lrnh3ESiz+5Pg7vVi
	 KsZ8lSsJegaXaB/88TeQrhIBCTLwEk0yaBKSkX0027v0RXnhNumEWPbOwyxF5sKA0Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qm82tpr1Ou3ZU34+sRh/bWboKoFsY6ZiIf4HtWeBoqY=;
	b=Gkfi8/2TsJl81M9IooqD1ZwTwioHFSIQaJWmAr6aCTLIaMi6BMmt0XjRwGMl/3InGwia
	 v5zfNiIrhM3i8qfBgkdS0K8MdCnE580FA4mznjWkzVoA71jdWXQQMAlD9SJRhqM9PbHwn
	 QbVD8FbAVsDeteA7vDp9XzaSjstJr/6ADQpZ8sAto+RDuLCaw5v5QSLrDWMBeelxF+dD+
	 4I/FMLZp1Fp8f6d+Z0hausyDqZ1noesqWCng4ujnuryKkMdAMv0ZMu86kw8/lNIpj9V5L
	 zN94FftnHj+EQBf+tQv9K59UgwQ98p8YHxl14nifoz1R0DXDRTPgDJVY/UnDI1WHhrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j+aLUUs8;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8366606A335
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 20:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8366606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j+aLUUs8
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8dfd7870927so3299752b3a.1
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 12:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491570; x=1799096370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qm82tpr1Ou3ZU34+sRh/bWboKoFsY6ZiIf4HtWeBoqY=;
        b=j+aLUUs8ZQ7PwoYz6P6WSm2u9Bw4sW8yFhqxyBpy5hjI7Ebwm0YP9s0o+P9dAlFUG+
         nNDb9p8zYUPTgqQnzyCxacwJRD65idl0hJLEkW6E7+yvOZLQcgZtgSwQhdHENqYqwnJo
         jAM+5uNxxIzgpDfbdbYF4Coytbl/F0bAldAAmORAzhWwH4VojGRUjD5lw1wP3o8N3CPr
         YFh93jIPu0zxQ11ilPXP6Brw/1QgDN2Vaj8PjqFqKlrVSTws8aJJ3ezzK+AEi/6KwIPz
         CfAW9LGkcKh/8y8eAXve2TgdRe1A/k4E2SV5sBuMsfsalVk8dVsplEJ/GIhwKPlWAL/R
         6ryA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491570; x=1799096370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qm82tpr1Ou3ZU34+sRh/bWboKoFsY6ZiIf4HtWeBoqY=;
        b=LD6EKonZMYNv7XfAG4Z5OR5EK/lnmJgEdj4S030z4fMx46VT+ljJlqlJZ1EFJZwDC5
         zwm2fr/Q4miCF0q383ANmFq0gv3zDi4yXwVkN3Nm3eARbTNjBhKse9MQ9cwjp3+o3qSg
         jVxpUYs2M1nf/OHfBzlgmV6YJuyAVTceyVz3HfisNHfsjqkvoUDFI33pUc0WboMl9eYS
         7h5bzEgJ6FElVK31yojQDxjY4VUEEQCJBxIRXkNiCTTCTrvIcENqOigwn2P8SsgnvZV5
         hXCS0IQSgQxP9bThXMhZtiVcXXoOp8dH1YcoP85MGBGkNEawCYWe0wsOswImvD6w2vE5
         BiQg==
X-Forwarded-Encrypted: i=1; AL+hErGvm1pzoJ05SMt1AC+NywC4VWMTmWAp/s39XdjJLBZFSO15CnobRDoguewJQrpDqwaUCZSsohn36g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFEd3w8Cd10SMUO7ynKP5SO2kPrIZei7yesisDRPEN7VUPppCxw
	KEc/CGgWPb09t7B+l1yG7/6wwAjrnWSjDBZLyksNbQgx2xGELes0NedC
X-Gm-Gg: AZFdTZcvahQShJaV9FJJ972/g+XXtmA1X8CnA0O34UvJrwOb3VdGKZtj4sPVHSp93Iy
	JYn/pAiomvIMc0p5WSfyblmZ4qBLALwz3lPL5qYF8qXEJiNa1sZdtjc3tWFEZ2r+jo+ue+rB0V8
	CJDiwnSUTv30L8iShq2ZTGF/1SqX3bMfZONYXHmfDxQRdsRs9wL411qTY6yBh3xsUeP9tNPOkpr
	IAWO+7TG3ECpWc/ww8/fpuIy7unq9MIAYxE7k9WJ+gHjibJbsyk0Upqjo0ysOAcz1W2HZvREgut
	KZgsx4Dz8b8c5pXMYtkp4WjBNV2fAHN3Xbyy9hLvZrB36v3ImVxSfzP/gCfA7ny0wJpm0Ljuh6J
	YcDI07tq0YzapugSS7mGmxlrACMDodzis3lsWzsOVD3cIuv3ER0MYrsid/ho6p9SYwn19jA3CN+
	8a90xMWnEunEmC1rnTDrvRCexhtV62i+ycRfXUvEuwKrJ1e5VhG/VD71ASuBHHdmGoT5W08pe6g
	AfsHIVg5qravDA1YOu8cfjO5ri9y+xTwl7TX+oORI2ylJlGtJ8bOXMv4CFnZ5NVUvNIDfwDeLmr
	O9oLNd6p0mAPv+d9TzVA/QDNFPlwIqdNb3RqZRoJQGJz1J2Qq+aC1X+BJAnJ3srvI+OHv2sYDoe
	w
X-Received: by 2002:a05:6a00:2307:b0:8e2:bb9c:e932 with SMTP id d2e1a72fcca58-8f274e234c0mr17395389b3a.49.1798491569697;
        Mon, 28 Dec 2026 12:59:29 -0800 (PST)
Received: from fedora ([2409:40e3:4e:ea22:8249:a55f:bfb0:d4cf])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm21346986b3a.35.2026.12.28.12.59.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 12:59:29 -0800 (PST)
From: Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
To: Mario Limonciello <mario.limonciello@amd.com>,
	Huang Rui <ray.huang@amd.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: Perry Yuan <perry.yuan@amd.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>
Subject: [PATCH v2 1/2] cpufreq/amd-pstate: Drop refresh_frequency_limits() from set_boost
Date: Tue, 29 Dec 2026 02:29:04 +0530
Message-ID: <20261228205905.23305-2-farrukh13hasan31@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228205905.23305-1-farrukh13hasan31@gmail.com>
References: <20261203130758.38506-1-farrukh13hasan31@gmail.com>
 <20261228205905.23305-1-farrukh13hasan31@gmail.com>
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

Commit 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request") moved
the boost QoS update into policy_set_boost() after calling ->set_boost().

Because amd_pstate_set_boost() still calls refresh_frequency_limits(),
it evaluates policy limits before policy->boost_freq_req is updated.
Drop the redundant call, matching cppc_cpufreq_set_boost().

Fixes: 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request")
Signed-off-by: Farrukh Seyer Hasan <farrukh13hasan31@gmail.com>
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Link: https://lore.kernel.org/r/20261203130758.38506-2-farrukh13hasan31@gmail.com
---
 drivers/cpufreq/amd-pstate.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index aafafdd..d2d7c11 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -903,17 +903,13 @@ static int amd_pstate_cpu_boost_update(struct cpufreq_policy *policy, bool on)
 static int amd_pstate_set_boost(struct cpufreq_policy *policy, int state)
 {
 	struct amd_cpudata *cpudata = policy->driver_data;
-	int ret;
 
 	if (!cpudata->boost_supported) {
 		pr_err("Boost mode is not supported by this processor or SBIOS\n");
 		return -EOPNOTSUPP;
 	}
 
-	ret = amd_pstate_cpu_boost_update(policy, state);
-	refresh_frequency_limits(policy);
-
-	return ret;
+	return amd_pstate_cpu_boost_update(policy, state);
 }
 
 static int amd_pstate_init_boost_support(struct amd_cpudata *cpudata)
-- 
2.98.0

