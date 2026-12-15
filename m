Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324102;
	b=WS5hNCuF+VGwPiGRGRsoyMySclBZEUgOV31DVbA/Zpyf2fiKQ9OUMjtCxd3LH8OCimwl
	 pFlBaZdQlrdTtkRmSvL/5HPohOH46CSXGgnr+f6PIXAs9DG9fuKKa10wmlaHtV2i0ODvS
	 pQCSQXfTTqgewYKqg5YXbZlsl8hRPOLEA/gOzGtWfAG9K29Rsb4wFaKzzoeFVTLvP2SbX
	 wc0WsRaL5W/8K7bLKebnLOV2Y5QLNM7me7kkzbY3R20ftvOge/yqqRRObCfYUl7MWr5lF
	 y+lZFQtrpsP1JvrKqsW8b8F8zeJMqqr5pLTZaAb9xlGx/PKyaMvdBtEPJaueKeIMIcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324102;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xIoRg5t/6xSEjBb31kJ2wQ32hj38g8CgVZ9UV7+pj/A=;
	b=ZdRArPAedgrFpJRjDBSsdyKkYgVLxCc21GN7Lff/nqkCnAnRIRdZCcF7yRKPDkYz2H9d
	 c2VThvCYkPIET99wbV9QQKcPe/Ci716isPomMEkh1z+GMa+TMGBwlcZGB7uEt8chltDPS
	 59HWN1xI2yCFJtUYC+jAe7brjiXrCC2LLA7kXOIknqhTOpEWz2wuSuokFr3Mw9Ch2H34d
	 +3++Bf999vc3M8N1oi/Vp5WnPdVcWjvcZSZZABK3bjF4pL2TCZwMpP5m/lsOHoMJBuJPu
	 SSgAdKAKYyECUEwL1GrH+VNTihkGEGV2AP5IUQg1XTejmBROTwlBzkiFNd4/guV7+0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AiPYBLPb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EirgysU0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB66606A329
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FB66606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AiPYBLPb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EirgysU0
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53FfE144709
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:41:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xIoRg5t/6xSEjBb31kJ2wQ32hj38g8CgVZ9UV7+pj/A=; b=AiPYBLPbVG13yoa5
	rJFJUKCqA8XhM3NbpBVBE/ov4CM1qMI/EERnjdi5nyr9k6/M+4KVZ55ROtO8t5cE
	mQk26OGsTeVxoHNMef42QdB092eljjWjrrfMElVQG+05ScCoss1dDX7YClttKs8L
	YRYXS3Uo/rQ1e+9R0e1EkUjsWwPdyEGQNx2UV68yaotIFhwVXk+JLpSftapeXTu1
	2ZsT6SqtDXXsJq+g5k9288hNf/+6A3oJ+FkuTBXLYtBq7+htjx7KUHM+rM8DOeHO
	egNWDgs5fnMplDfk1YeoJ9JPcUD+kciNChr+N56MhHBxumb4T8nLDmm8uitIj06z
	4xpTIQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mgt6x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:41:40 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f05b674e3eso6851555ad.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 00:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324100; x=1797928900; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xIoRg5t/6xSEjBb31kJ2wQ32hj38g8CgVZ9UV7+pj/A=;
        b=EirgysU0EJ3haiumNz1eQgEs+iCNcAEfqGYnlbSOq5RW8f3CQE3iSbro79YChbkCYF
         hY6xsSk8BsgxyDK/Ja6pu6NtnbkNX/4MrGS+ctpoIx18VIipdGju2O/LCbLuc6VkZNf4
         ZWE7a74wBPpB5H7ZG7pexJfVIjvBgM3AoMqZGgk3ujHsgb2LpuMEhewM4p5opYDFk8nQ
         NWW+TKHAx3dbhUHgIX+L7EbOkHTl5ml1rrcXudtfm9yXxHs66Gwx2r6s5m9+s3kZMWQO
         HI4CE/XESaKzhq/gVD4BEiZoTeSD/jS5EBtnDQXupjNheo9q5GP8ZOLMTNErKwLWXgDG
         fINQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324100; x=1797928900;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xIoRg5t/6xSEjBb31kJ2wQ32hj38g8CgVZ9UV7+pj/A=;
        b=QqpQR0BRYTvmhQ5cWiwl71OP4yDbusNF6olkWARj2977NWS10dhf/zl6hg2lEgE4PD
         0Z+isVnAAei4eGtnR6TXC9q4FJ05xQ8eXHYCyTOuqJdhUNmVUgP0K0cImg6H0osSzXE+
         ELvt6lIZ4zH0ikJTco/9MkntM+QNB/uSAKVC4yDZkl3iTYbktijpef0ga9/xtS762siB
         cH4RiHSI6uhyIq0XDphgIswqSWn5E0FXBu4vvzN7fDWAv6N9EGUL74fe5mQrSw1F4goo
         Q9Uv1WSk8rQuaTBzSDeZNtc3Wg6/4YStFjdJD3k4XJPNxvSyvCzA3bVg2cC4IMchXPtH
         pnJw==
X-Forwarded-Encrypted: i=1; AL+hErFU8U4njr4N3g0lNSwcgiPkGBPIk6v9wJgxpPcigPxoxIlEEWuERbUmf5HVQl/q3tqq95EvON1pKQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHdJOccjrTlzFWMSQSVwBgnq3v8TO5bgtssQCiFgh/1dV71yP3n
	pwnxluyJ3njDSLyPPX4QCnX2WZ7k/4J5TYSQwOBeBYGLRzoADDZ6W0KB8yC0wAhht0AxY3Rpz0t
	m+fDTzzu+XFD7N2vAL+PHOrDklkKQFqGuN6DjVdG4H75iQpzjhqj1SFR0Rib3Bwcbaul3uA==
X-Gm-Gg: AZFdTZc8Vih56OnWzZ3wiCtbvoZIevcO6kYrWQrdvx1dg8hriR/bQPTHc/IvszEQtkb
	oEs8IQ14Wn5DkQsd3eolmNUQeT1u+SkkMpITf9v7ar5AxjGEbur9XdELXW5kZx7n5QH9V4AO8Zz
	kkUvu2gkUl+XrMArGxEn2BITxwa5D/Z/hyMK1q0PKtMfJx0eGeOn+UHCcz26dRS6Uga8yfimUvx
	IVms53mpwI1EecRBylQ+x4QTBmvxEtdLm1qKP62Ss7kZldk+ToyLCCjg8SQ+JNWPaUzwMybwRfa
	IwaTIYN8KV1mqQQ1XSgx5Y+TR0FftetBhZCZEx13OmUJ9IDXQ7qPCOHQC4mddM86i60MlHQgSgD
	ET/4pybAwR2uTboJg1iLsgyiPaECytw2Fk9xFJjRrZNYtVqn0DMLPJzT2S30dKYoBr5ksJ+OKGs
	VRuv6oOaQv0q04IywdFvSU4PvdqQbf5Kt5Y819esZdY4YvqjU6AUo8tUEocnCk7iVq
X-Received: by 2002:a17:902:f54a:b0:2f0:2361:6da1 with SMTP id d9443c01a7336-2f50416dda7mr15350515ad.0.1797324099929;
        Tue, 15 Dec 2026 00:41:39 -0800 (PST)
X-Received: by 2002:a17:902:f54a:b0:2f0:2361:6da1 with SMTP id d9443c01a7336-2f50416dda7mr15350215ad.0.1797324099251;
        Tue, 15 Dec 2026 00:41:39 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b3c8sm13356525ad.42.2026.12.15.00.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:41:38 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:11:06 +0530
Subject: [PATCH v4 3/3] cpufreq: Refresh pressure after CPU capacity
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
Message-Id: <20261215-schedutil-boost-frequency-handling-v4-3-815d46bee40f@oss.qualcomm.com>
References: <20261215-schedutil-boost-frequency-handling-v4-0-815d46bee40f@oss.qualcomm.com>
In-Reply-To: <20261215-schedutil-boost-frequency-handling-v4-0-815d46bee40f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797324078; l=3428;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=0BYND7uGPcvkOCfELQkBLrelGXhkrsmGXgTohIGZYXs=;
 b=4iwF7rnxMOU4QC0E8TGMQmxJ1p0LA9lBl3Og6q/kdSzGOZtApgVdefYnr7g0I7JSMmGfHNXsJ
 i35I/NF8q1LAGcgOvZjxzywkn5GDmv5g9+9z7NXQHx/sLFV2H7wPcQ3
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-GUID: 4_EIkhlfqIgdGjZeQzv1nwPj7LqxkdWc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfXxWKmr/1c71zD
 l655iaWTVqmKxJgI7RaWJs7Aus9/b3gw16xQlnXZo7drLiXHQ5HfuqmSZzF06rbby8KgX2yOCkT
 BssZ0qCVxQWk2Wv9ECogJsYAs0Mq77df9MtWsDdmY19LF1Y0xqs0ooFFmYvGuyyJgBDr7AiN/YM
 f9BzRyegFQdP9mZ+fukrchJ4Ojar15WtZIKZklUrIEaYXxV678dvqY0LGzaLzxKuZatPb08p1Vc
 iA4dbpW4kZy3h2Yt6jZlvRcX/3AsAjRrjLOVRwRy6kFapcK/eM7dWIyDyoSv2n1VpC6nm6jNNpO
 fe8EYCX3npg8x5jt+wRdAa2Ak1XpjCX4xkJaY1MAVVPvzPVqseVIHyrCwDGSljgdS7yAnPTHUxD
 XG8qE01LwhxubKqLJ9eDarwclW8XldDegtaoaitPdW3aNgdXbW7s+VPUHWCe2snRunwLCJB71Pa
 scKqltZWiOwuOFtGj7w==
X-Proofpoint-ORIG-GUID: 4_EIkhlfqIgdGjZeQzv1nwPj7LqxkdWc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX0k9LwgMt5D15
 ZfogvDL/Csu5u8mJ8js4ctmU8uJSfimhmOZlwh0ry7mMi5LTqKCCq1fgyOl5F3Ebjm/XPBzrlvR
 v9bknMLiMKwgNKzgdiq63dylgAuz2JA=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b20fd45 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=qFLU298fBmxsBV3Lb-0A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150034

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
index f3f455b656b3..71bcb188805c 100644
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
index 80c3f6b8c3c9..0fd94b0ec79c 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2685,6 +2685,30 @@ static void cpufreq_update_pressure(struct cpufreq_policy *policy)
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
index 061a5bfeec54..0a115a20a4bb 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -257,6 +257,7 @@ u64 get_cpu_idle_time(unsigned int cpu, u64 *wall, int io_busy);
 void refresh_frequency_limits(struct cpufreq_policy *policy);
 void cpufreq_update_policy(unsigned int cpu);
 void cpufreq_update_limits(unsigned int cpu);
+void cpufreq_refresh_pressure_all(void);
 bool have_governor_per_policy(void);
 bool cpufreq_supports_freq_invariance(void);
 struct kobject *get_governor_parent_kobj(struct cpufreq_policy *policy);

-- 
2.43.0

