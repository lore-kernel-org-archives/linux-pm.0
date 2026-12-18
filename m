Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597570;
	b=G+N/i93O48NmR4V9akdLZXPUwoxcNW10CGZgBADnNSHkgXpPsvBgAwlyl9npsw7s0qJW
	 JPB9teJDd+5ChMGur05xBDZTkJYp74zh1L7aeCcrg5IF8uYkJKg2svhbVRIa7Ok3n6haH
	 zvvMoSppe/ecmpBvpQdtpBylokYzN/4cJWMr6sqCjo2yIjRJWKszP8VrZZHUd4exBEQjO
	 s1gBkgz8tu6Z3w/Yvy1V7nO2XrYZt88dmYoTkLkcHEuDEtMFqX9RfZXIYglhSvU7lUTf3
	 wzch9Ww738QSIQ6PJ79icCpzH2V8XfgpT5bbbj+oRZQqTrOdopLKewgND83Agmg84NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597570;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HIt8OyqzV4U28YyZ6H85xnAGxwMrtY3JAnpx5M5aQwc=;
	b=dvTHQCD2ei36sV4X8iTkvG373ejlrMwW28jBgl62Mnxq/TuW2Daz2dCCAL53f81iLoTy
	 5ZaDtSOSV0SNYKPY4SA/LonrU/xA/E9mh/+aniTkZnSo61LBzyCJYnm3oXtPWNTK7WO28
	 koVM1C1QNskdtvDVuBtPkl2vXdGSd+jYfVgr2Rqnj3zKoEybyGS7GekreIeeOc5blUq+9
	 flDzJDAMxwkunYsV7X2A7wh8lkXk/WMW9Kt10SmyPtsP66o85hBqKIW+4b8mZ1I/HTThq
	 GAj3GlKmHQqNKED7SYh38xwFvAySfji1V/4fnMvf1YwZBtMVrN6r8FLMA+bPtkVIwow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nY3O8aU9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HaThnoGZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D668C606A699
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 12:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D668C606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nY3O8aU9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HaThnoGZ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfqpF2454430
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 12:39:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HIt8OyqzV4U28YyZ6H85xnAGxwMrtY3JAnpx5M5aQwc=; b=nY3O8aU9Fib0Zode
	O2IP4LJOnnfx3cYwfm6h/SFRYQXQ9AVB1XpvfeZRnuvt4TX22g7p7BYfhBauvHqk
	WA0jnDw9717oEE9ui0/QcqjPPHBhrhJTPr8TMouy6MKDCZ+HQwMiNNn+mfmeELiQ
	/AqkbMAp7ze4XIyxG5dAIWyJMXr9UoyFAyDG9J5OHusbBhNgwvZaRSJpca2/xMe2
	UrzH5H8ctJTjA1pf6gP5PEbBaaHW+He53mVoNJ5HCs+GS0+I76wAW5Uas7siPGta
	fUO5bb/79IW5Wy/Z67BrqWNg4KV21ptp4XW2YebdN63bVIzyWeCc+qzR5ikBR588
	JYExDw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp1h75-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 12:39:27 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f533b196e9so23310415ad.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 04:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597567; x=1798202367; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIt8OyqzV4U28YyZ6H85xnAGxwMrtY3JAnpx5M5aQwc=;
        b=HaThnoGZ+03bwjIf1G0HHOn7akYMtwb2U82D8dyIaXwAxYl4tycOu1nfYwGP425aCO
         vPJXkbEiT2WkuMDrmFK1UMfT88Iw1hblg+HIKOlhG3q6vofdT/SMvIctQi6JkWshSyR+
         HaL0oMCJDr6LKpmCVzLgA0Mq5IbCUy3ywwIzNugXkV1Rn2t6bAjTW7gUwUZK2CEOhwnu
         Y2x5MwI/bwUhZt56822g7UW9VeRvRdQL0Aj5Ww5HrMnL6R2FJxs0hArbvUe+//pXlN+v
         9/e3nz2Pk5j1+JtuZ3lJfkz4e4Lo9Ft5SUqyL8zuY6SeyyFeIomE1YEAfC8I5x7wtTIh
         bnoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597567; x=1798202367;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HIt8OyqzV4U28YyZ6H85xnAGxwMrtY3JAnpx5M5aQwc=;
        b=E3GvF0XDWGaVOCyuaodRqXApQo6y3iAB3DfmZNwb/7Tkd1bjPHO9mZHOQekSqsYcUZ
         3HmciWmdP794zjpYUP8/5kGvsCsFTDoyqw7FjF/ut+wrin8ElNnXASZCiWZbOT2zlhuu
         C+abKSWZTW7t1zE08yrC3AUXZASPFeNHUHwHColqS9fVw8R/96aKdCFV8ZpXMZizsmfv
         sj7JCsKV0GIFwi0KoOlCHughdWYk8g/chaxQxAQAhivpuvpMvR14f3+RIKgy/1nfSPIT
         hg7GTednJrmiUvf2MFUCvf+J7V0D5wPwEbvxHuMSkmLzfcbEDB9WHqc3Uq5HLNM+7XPn
         kCwA==
X-Forwarded-Encrypted: i=1; AL+hErG9mYJXYz0MtEv0kynkJhvzJA8idSA5GmUQBAYljE0nypda/LzLv/IoDCeQBRMNPHps5gs558W1sA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHuT6s/VKiUcj6xQui5w1fvrLyv9MtjJ/qrIL63jinf1uU4w3dY
	HCAKZ5oDAZVai4Tj5LiZMelxFoZoQ3WT4lcub9BOXBo+uaFm/6tfgq/0KVbhdeNTK6dHB1UBL5g
	FEjAdgto/JXaCMjtDPSF4ejBRhwOc2Y1xkZ8MhY8gwGmoVy2w3A+GB5UqwBfmyw==
X-Gm-Gg: AZFdTZfxIfB1JqbXEM0NnmBmYRUkO4bFrYNQaEmPuAVsnWFSwCEFykb4HkDEbWl3AQR
	Pz3TW8MjoO8cmOHJ5v1tiU7AVxux0YRKljWzietKyevjin8T+0co70qLVzrKJJwHvT7I/9KfF6i
	/S+KGgoNAxajnA5ls0FgseUVtzTFlr40/gKPftCkG2aHPG4wsfkp4Dz2P5pLIVV+X9cVXshhcMl
	eDbd51qOBzUmV8jAFGxZKfVMa95h6RyOaD5i7H5cPp2Y6AIfj6eZh31mmQE6t4zmJhyyLqrhItT
	QlD+WvWStFfR3SN+Lb7YWnu04UeZLJow/305Mknt8xas8tNj/vTutF2g6AG4xuO/XEWYsvlAgor
	u1bMi4iR18nYWSui/fsqDt4HZymEN/qHUaPcdTyAkxwmzRNCzeTTeyvoVqpoJj5jFd3FKYVc84G
	A2cO2Mk2NFqYHKiM/t1u5PPsyHM8Wmq5AmpErux4GIohx1hmSINGuR7uD2zPvjeJ4FJT812R0XD
	FE=
X-Received: by 2002:a17:903:1b66:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f56b51be8amr20984615ad.18.1797597566781;
        Fri, 18 Dec 2026 04:39:26 -0800 (PST)
X-Received: by 2002:a17:903:1b66:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f56b51be8amr20984295ad.18.1797597566300;
        Fri, 18 Dec 2026 04:39:26 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f53583882dsm55746325ad.2.2026.12.18.04.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:39:25 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:08:50 +0530
Subject: [PATCH v5 3/3] cpufreq: Refresh pressure after CPU capacity
 normalization
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-schedutil-boost-frequency-handling-v5-3-9724fe992c7d@oss.qualcomm.com>
References: <20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com>
In-Reply-To: <20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>,
        Ananthu C V <ananthu.cv@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597543; l=3428;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=0zCz3E2Q1WXoZNNUGjUt5loUyJ9TwKPCZlT4c3Nzo8Q=;
 b=FwhPPkOcZ4saXQJkncc12GssJ7J0g6S9oDWhVIAgcbFb9nCpNPVFQlZDOM30wTwnmJtJa1DVK
 CEeGiJWeUy8DyEQKYq2A6wDFEQuJkJGdm7pBQHIbzMCk6jfBw7FcZZo
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-GUID: RWQ5xFjKgsbEjfbFtjgwegMOq3hclr4a
X-Proofpoint-ORIG-GUID: RWQ5xFjKgsbEjfbFtjgwegMOq3hclr4a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX24y71UtXm+9f
 b4EZTj9k2gVqwUlZ+7dKl44JLqTk51wgJs6RZx75lq1GEAfhB9nmUYE3uTpdwLD/NwOd6GwVBHg
 ROt6TnPJfGUTFivqpYivcd9PQkxf5HsMS0fTNnx21UTZwJPwCywKXXegss3JSz9yrmCedpG6BpC
 UHB+iWhy79qYasiFMJnWlODniYktOZ6c4/L+o/w+vTqs1sHFs0wexBS1L7/dyyKeDqpgJPY6Wxr
 Rlpfjo9jnS0igbyIk+aIuZpGc/78lQ20TW3BZj68StSNEWUSOtT3WIQzBTHwyhQdWRChTZhfGpH
 1l6Q1G67swpLRoQYCyEjKxFftzmrnH6P4jirxJmqdns/kJKKK4J1Cjp+IdWlm6ggouoPKjfYqeV
 j9Oq0Ym54Y3reVWCpcQAcPRSUKDzKvNp7PG2ktMS8n8kFgl68L1auTKsaTuiqNsbuFvgVbNYfXM
 BEZl6HdpFj0kqVSrtYA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX7dlsQXxKrScT
 EKXMxNMpNwHSI+Y/613ldKpZJbY+7LfWnmPBMvQYusF6msNDOVvb4OBfpsXPqgmtx2AhPlBTFyj
 HD2a/E1zs6anD7M9Is3/gfDv8HSlr1s=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b25297f cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=qFLU298fBmxsBV3Lb-0A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180050

On DT systems, CPU capacities are normalized again once all cpufreq
policies have supplied their frequency references. Policies initialized
before this final normalization have already computed their cpufreq
pressure using the previous CPU capacities. Normalizing the capacities
does not refresh that pressure, so the scheduler can continue to see a
capacity reduction calculated with stale values until policy limits are
updated.

This matters when a policy's maximum frequency is below its frequency
reference, for example when the reference includes boost frequencies but
boost is disabled. The resulting nonzero pressure depends on the CPU
capacity and must be recomputed after normalization.

Update cpufreq pressure for all active CPUs after CPU capacity
normalization so that it reflects the final normalized capacities.

Suggested-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
---
 drivers/base/arch_topology.c |  7 +++++++
 drivers/cpufreq/cpufreq.c    | 24 ++++++++++++++++++++++++
 include/linux/cpufreq.h      |  1 +
 3 files changed, 32 insertions(+)

diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
index dd5bd1b73c43..d88f00943ebd 100644
--- a/drivers/base/arch_topology.c
+++ b/drivers/base/arch_topology.c
@@ -456,6 +456,13 @@ static void parsing_done_workfn(struct work_struct *work)
 	cpufreq_unregister_notifier(&init_cpu_capacity_notifier,
 					 CPUFREQ_POLICY_NOTIFIER);
 	free_cpumask_var(cpus_to_visit);
+
+	/*
+	 * The cpufreq pressure of all policies but the last one has been
+	 * computed before topology_normalize_cpu_scale(), so update it now
+	 * that cpu_scale is final.
+	 */
+	cpufreq_refresh_pressure_all();
 }
 
 #else
diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 994888e16708..fd565b7b8fef 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2673,6 +2673,30 @@ static void cpufreq_update_pressure(struct cpufreq_policy *policy)
 		WRITE_ONCE(per_cpu(cpufreq_pressure, cpu), pressure);
 }
 
+/**
+ * cpufreq_refresh_pressure_all() - Recompute cpufreq pressure for all active policies.
+ *
+ * To be called when arch_scale_cpu_capacity() has changed while the limits of
+ * the policies have not.
+ */
+void cpufreq_refresh_pressure_all(void)
+{
+	unsigned int cpu;
+
+	for_each_possible_cpu(cpu) {
+		struct cpufreq_policy *policy __free(put_cpufreq_policy) =
+			cpufreq_cpu_get(cpu);
+
+		if (!policy)
+			continue;
+
+		guard(cpufreq_policy_write)(policy);
+
+		if (!policy_is_inactive(policy))
+			cpufreq_update_pressure(policy);
+	}
+}
+
 /**
  * cpufreq_set_policy - Modify cpufreq policy parameters.
  * @policy: Policy object to modify.
diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index 67629bcab646..62b446daaa3d 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -254,6 +254,7 @@ u64 get_cpu_idle_time(unsigned int cpu, u64 *wall, int io_busy);
 void refresh_frequency_limits(struct cpufreq_policy *policy);
 void cpufreq_update_policy(unsigned int cpu);
 void cpufreq_update_limits(unsigned int cpu);
+void cpufreq_refresh_pressure_all(void);
 bool have_governor_per_policy(void);
 bool cpufreq_supports_freq_invariance(void);
 struct kobject *get_governor_parent_kobj(struct cpufreq_policy *policy);

-- 
2.43.0

