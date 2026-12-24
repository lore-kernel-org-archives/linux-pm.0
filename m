Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103031;
	b=PMAsWf0EZF4ODVzX9iye8e3pLSGlxLCmS8srE+RhE+WffkNgcGDG5e/ZiaATcSZN03Lm
	 fCk2Ccr1WbVOQoOdjl3XjPFhDiplO56K/S8cgRKZR1gwdnbUDWwhku4HrqX56xsi/spc8
	 UupP/S++sD7LGeBTMgXBGQ1qzw9AvOtVgSgGhDixsB/Vrmx7sBL5XRq12vr3S1qjD3sNY
	 jVF8SlDtW2nNlGottAQmmefQ9aqmuwYq+maLm7gjiORqd/f4sgc3Cm9Tm5OqsjZqAy6Uf
	 JC3tmi3q6YIu4vzPMvrCR6COQs079RwQYFX4T7nBIMhAKqO7J7eEUXLUSHucJVfxfHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103031;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HIt8OyqzV4U28YyZ6H85xnAGxwMrtY3JAnpx5M5aQwc=;
	b=tkScZcaKEMPMzCHZ/4Y/V9OP9nEg+k20JHGnCfPTCOziID5W4dWRe2B1o8HCe7NAb37X
	 6HciBMb+lEPso+vfEy5tVa/W2GJZnwK78ATOh57svsQ7tlcZ4Qnx+dOKFN5wxgSMaz/mY
	 BnyNcYk176ucgqkpE5BFhQzC0zgxSwhjJXrY0cUoRurc1oc1OdUB+a9pG/ZYQFYZIkqBi
	 Dd0OrxzrbN7zgcKro5s1l+rlQjeyTntTsGfVFeNsyBWW7IX5yaIeQKp10BHQ0/KcURT2k
	 UBOYI1JKlmnP2JwS2ZBUWpICuYZ6SXH2WlXbg5NI0IQPBPPQZW3hW111uNq0ED5Lj3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VlcjdsiQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tu1rqMxu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA432606A31A
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 09:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA432606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VlcjdsiQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tu1rqMxu
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93Tbu1950883
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 09:03:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HIt8OyqzV4U28YyZ6H85xnAGxwMrtY3JAnpx5M5aQwc=; b=VlcjdsiQvYZi65am
	YnU3Jge+xfbSSuxvdlWATOaGL0DGX0p6WX7Y00YJgW4WJups01xX6/dm94afnKPc
	KpCkCS1arMSDGpxWdLP0vUn8WQ5ZZIdGbtpJihNPUfCHVp5N354bxj6QMvnQ92fU
	cb0o6sHH7FFmambKYQxtWX+OZDE1qUryzhxDRow4h1164FkpAzw9b088lKK4HS2t
	u8iDzqo00SLI433HueufTj9uK78B3T4RsWJrahLSP7x58X+9ZbKl1375y27QZX/p
	j7GJP5RUGxVaDXwD2eZZNo7HTzlHc0TzLawmYmsGpbGcQSt015XpYRU21vv8qj8R
	Nv6pOg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpd9ew2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 09:03:49 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f0e191so1718741c88.0
        for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 01:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798103029; x=1798707829; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIt8OyqzV4U28YyZ6H85xnAGxwMrtY3JAnpx5M5aQwc=;
        b=Tu1rqMxuRDzQ5JDvVWjd2eEvTs0i/btkiflGJlW/sGeCBNldgHTNfxsp8iGA4EbGvP
         1wXiUORlRg+/CgDvMEJs+xcid/1HOOQrsU/lnTOI5ffKNscJ5heQwG/CfaucEJAMkiOj
         Q8rhW1t5i0eXkXdieqrN6PIVykSxWDv4PvpjrSp4PVed1lJJsHd/GmFwF6SyCCEM4TM0
         5/yQVdT5E04jhsUW8Vr0tNfz1dFqbdKBxCrBj/pXXjDF/w4vFEO0ly/GT8jWFnfxVUQn
         Q5X+PMAOONsWUFUnhoJHCNZjJJkoGeQlHFmxl9gfr7PFv+ExqQ4QIuk8qJ64ScjhRmMP
         Ll+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103029; x=1798707829;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HIt8OyqzV4U28YyZ6H85xnAGxwMrtY3JAnpx5M5aQwc=;
        b=VBqcTkD0+MqL84Fj3wJFI2QQaUpAKm9BliVnFHiBwpLIeAVcl/IyaiV7K+PSWP98uM
         uHGs6lc33xtbBpHVqMXhcnxF5eSqvmnMvRDtXCXEs0/yBjnaA+BQSrpLsRW4dTV5oUnG
         prlv6apCORZDvwqRmNpG/rR+ZVLZ6bgb3mEu85G0BpExjYXoVORQzChOQPqQt93/IOJP
         RDPtxCKTdwHjbSQn4LBKh8hESadAxLNtjTFDUTMyvxSjz3D7NM4WVvked8N7q6ojogVv
         b1jZFYtqHc97/XvygCi4PlrfsmWoi/rJgnzBhAumwJUBZhNTiQcV3WKTlIgvuYfQ6nvX
         H3ow==
X-Forwarded-Encrypted: i=1; AL+hErE2SZ3fsZGS4XIuJo/ZsKIq2E4NJikR4em2FDS9nbeuYtX4MOiutJ0crNY3AaNMSpPOIegfmGHb4A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGxg2s2SqnH2EOaqS5FLl1fBSz3g6oqb1q0YONjgbxhovZITav2
	TVbPwj92+p9ixPqrVb+8ASlTV5rGLFKCPP+DtbXiUwRbK1fYWUTpKBoh3Npzj4bj7UvLG1cwgcu
	ERawvN7pImFbILUBF+x22AROSzEJlIMgmbX8xTatRblrejdpi6WnBej2EOvNfJQ==
X-Gm-Gg: AZFdTZfxSKCCMzgiuTQjiJLlCzny1jzRmuM+iBydyx59Lfig9DdRAPp5Nq2qweRnKTt
	XnoeFHgheypFF0qaytM+d/EAO6PWAcIu0oz+8G64ghbtdyY1GW7xgeDdnUAp8vDnNhSQnbs6D1J
	7m8ImVYdJeVIgBQpZNZCkJq/1dDnQuMiejuN/AZiVdbyxMG2+b5qLQ+Eap8sScRx3RXXXbPnVc2
	8OXRNtee/2W4UyOXXDG8Q80z0j6Akaw5TxM2dY5yYm6uUNNaea7zuGRmQzHIOD6/CK27oUX+igG
	F08RqGScw4ZYxESyEa+clKZFTWiJD07VxmJMxeGcNhBlBeAnt+e0PRX8FBghBVIFU7ziqYDWhMR
	ELY9u7uhiIJ1jywbFJrWZrIL/NCHI4D4XGFQSTaxomRDWejtjtrC7BuUY2ZLGp+CytzbZaUW99+
	xTdd2sbLXjJ+zA2QLb2XOIGoK8MZbbyqYgZavh0gmTF1oqJf7ehAs5Wfb1y/Nx/j/yv/Lnd8ur9
	vM=
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1c9b3734a21mr7025190c88.1.1798103029091;
        Thu, 24 Dec 2026 01:03:49 -0800 (PST)
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1c9b3734a21mr7025164c88.1.1798103028544;
        Thu, 24 Dec 2026 01:03:48 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm46607037c88.9.2026.12.24.01.03.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:03:48 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 14:33:08 +0530
Subject: [PATCH v6 3/3] cpufreq: Refresh pressure after CPU capacity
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
Message-Id: <20261224-schedutil-boost-frequency-handling-v6-3-25e79e59ffb1@oss.qualcomm.com>
References: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
In-Reply-To: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Lifeng Zheng <zhenglifeng1@huawei.com>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>,
        Christian Loehle <christian.loehle@arm.com>,
        Ananthu C V <ananthu.cv@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798103002; l=3428;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=0zCz3E2Q1WXoZNNUGjUt5loUyJ9TwKPCZlT4c3Nzo8Q=;
 b=FaExqI1SFM62x0r2CJyIL6t/YRhVl59tdnmrRxR+v9Ml7ddGoK55G82Tsa7SSd7ilUrgsXdRO
 /fykLZmntuGD/ytTQdsbiqnTBCXvrdSwk62gZ3B8NkTBUG1Oof8m+/1
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-ORIG-GUID: qYm-ynX9CLH5cp3OXbsT9W3zHLfGklgg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfXzZRsk2Ui7pFX
 ct/G2LzpSwuu/9yaEIj1lxLkP4SsZWvMG/DLhqXxMSAdFxdDjzwwrBQU319YfNzDkNB/B0w1fmY
 RR+SrcKEHZbuh9KiW/feCt1SeyXYPsCVmU7qEHmxSe4zGPQbtt/zOBT0c1IIUZGv9LvtW4iz6fq
 iKORoWUu4szaXDS+SWAvwByZo6xABB5pE6QpFEuxrlkzSF/rpV+gGCxjIt09RRvgZCauP0KVs1T
 qhLunPX7oDD8Ub61WNnaOqFgGARrooRDGKnz4Ks+nXY++RqkI2mWw1HkdNkF7p6vOM9qZOdxyuZ
 alin149Rjr6yDksiwtXXhyVtPRSQbdWCipGGoNOFNEnCy13Fnb2/GPm0sBpyikuoqmn+BpSG56E
 qh/AIl/l4ncfCURUiBEJijrIWGXTmJHKDmW5iBMKnv6zm9j/G18qpjKx0MbxGZkX2xcHUdDfgSY
 re4YGmhRFJSa+48vLaQ==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2cdff5 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=qFLU298fBmxsBV3Lb-0A:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX/WwJtbDyU9ak
 XgasOkcKKF7Z5RwMw8iQPLLMGWyh1cqiEY7DclfwD0ZWU/Mfxoou5dCMPOwAoTEzA89Mzt+OVS7
 lvhPmvBvzCYTlVmfQb8AAMc81KqJvUY=
X-Proofpoint-GUID: qYm-ynX9CLH5cp3OXbsT9W3zHLfGklgg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240035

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

