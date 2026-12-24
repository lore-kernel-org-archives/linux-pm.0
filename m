Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103024;
	b=fpgCzKnNpGPvPHyWWFgxdD3Gw4sv7t3fGEVWUUwyZQXOl5rWtyeaoCy2YCy2Tv29kNNE
	 MJpCGQq2msg2xchhtBoSzhlpLt9D3J9E6WMSiXkkauLpsTOlZILZy+e2oIhSQ4NvUGClS
	 U47xd68PMyZw5u1pDpscBshBijiWkNNzOerUG3LiZHVlreLvyOC7qRpceqmyqEv3hEM1h
	 p7G5TQK2wv5DAJvKGlkhMPXss3R4plaJ0O3BprvnyZzYvVKjbtx5kxRJGwKp9oz7lq/+O
	 odPm9mQrbdRoklT9Btcd6+TYXYK9x+3PMans5AbRX0KMnkpPFDLuNMGQWXlHpTDIbGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103024;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7WKCCmDvgbzi2Viqyt89Wkq1ocqdZCFsc+sCLFi1X6U=;
	b=noysH382rLni6QK4+3bkQeYulsj4F/t2yvVOJ8b0Vhd6ncPPQz7Zcbgkp3B0yPfk6ue9
	 D8J/b+yimVTOC614bOpjGt2lvcXjtJacRDc+x3CIzo180rqrrM78BQTK08JP+5bgdCPaN
	 T0beEGb16kZ/Hx283d/eUGVH1O80vgi2V+aD5Y2uubcy03p/T6jY0ehdrd5g+y1UFVDMx
	 jQFhHPn1ZSZ+cn6+o5IcNlx8DOOE3bS1IYly5q/e5B5GZkFCTS5x806cVtV++3NDApnYB
	 fVp2fXnxaGkKeElYxSkU/5/YJ5FlZCEKNjJq+XHCDYes8wzLAFwf4G/RBYI18AE24TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ThleU9xH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SYwzXUBJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE78606A31A
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 09:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AE78606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ThleU9xH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SYwzXUBJ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93PP11222242
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 09:03:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7WKCCmDvgbzi2Viqyt89Wkq1ocqdZCFsc+sCLFi1X6U=; b=ThleU9xHHbBKeCVf
	qM7s9MR5gPC3s9mttNLJEFJaK5lRoyScywv9lFp6LTGfN7dPKKicbmcjdWzVQ7Bv
	ABGJlivxAy8mNgbUUACE7UE8EAfm3lS3n6M2QZYJcU7q+vmD7mzYnr/HtLSvWeT8
	U9EmX6XiJtKRgVBAJl75ActWhh8SyIltyCNZ5qPND1S4XjwDKnm7e/uiF28hc7Lv
	2/PfbwSjS2EytQLCdZve/kGSUxrLvNLBSi1HDgjQ+XW55mi2JTTiF0WAVwL0dv+K
	mtMezgQ4z1X3aQN2NzYs2UZ+u0GonFB6RBx3V8xTglEjIZWqBXezG0bRzHPDKkQx
	yGzkAA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnk050-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 09:03:43 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d6036854so1128366c88.1
        for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 01:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798103023; x=1798707823; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7WKCCmDvgbzi2Viqyt89Wkq1ocqdZCFsc+sCLFi1X6U=;
        b=SYwzXUBJIbSNX2ynRPRp7tOcrmccozY+JdDETsGmsAzd8ldhA7f1XEo/YmAhG5mNCJ
         3nxoxtGzgjhg40wJt8b3tcgzthSWv8RQLTLORNfCAEcMv57MBmaXGQPNF9z0HFSaldVz
         TpDiAcPhKINtZBk4T3Z2u0fFXzFxt0UND0VLTcfpcHYGHBFWqe5uUEFsyuhTYN0eSGrc
         fgaz/QIlaSBWmZFH6uOZXmYHk7pYbg6OP8BdMhaEsXe1ffQ4KUDQ2K4X8fpCcrY0J7zm
         2/rAj40cObfF4yL5MNrh0QR6Krx52OquAFxfMOZMavTKM790tTvboMxn+FV2bvkks8w6
         IWXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103023; x=1798707823;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7WKCCmDvgbzi2Viqyt89Wkq1ocqdZCFsc+sCLFi1X6U=;
        b=st4sgGv2j59QS4JHFxDVchv7HhTERW3E3xjftZ9jCskCBPGeYIqrWp2NlND8Mrqp8j
         9OQvl0vk+aEv6+7zxPAPiD2gFXVL/OTnTZGRN4VVZoIK1G16qNql+E5dIaUsHO0rf5C5
         LTeRIhz9BbexW7TD48rhMoUtqDUIHf2FxhNWyvXzFmgZAcm8AUk8LyMdXUzdENwM/nS/
         eFharYZXAz80zaDKR5H78dvO344gbwy+cQPSX2mCI25ANuE6mZUBIGG9NEyr1FFT9daP
         clvPf7GAZab2H7Nrd93xuSMs2RYC+dXP//dj1Ube6/NX/bRkIUQ/3nHvSZ1TLagaTO/Z
         hIEw==
X-Forwarded-Encrypted: i=1; AL+hErHYkJyMoOwmimB9iY+D0/yPPNY6MhnWNDUcBwu5pVi8PBF0v2OhyIW5QMJqNStjOKUWgJYrWviLEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEMMrZVQQTosFX83t1pWnqWyTSzDIojOzIEqAlPX/N6jHIT+ovM
	0o5n7wjIJCN7s++oJYjJqbw1UgTJZeIY1NBNVMJJgNGf7K+clkFlY2Q/HywhWVc+6Es/nmeuld3
	7/pP3ARg8dxKG+c+gwBPbYA6uzJFVNlr2Gh5wg/vNr8ageYn3uaYefvfM0B6dzw==
X-Gm-Gg: AZFdTZfoEfYPLVftwABWpmfTDujGpUwZeh1ikqYWNWjV/LVX4mybSv5A9GelG04dJse
	6xw2QmfMneTMK0EsWiyVSO6K0zHjSNEb1oqu4oAKnaorPtV8Yy+EyRi8euYhGsuEfrgZehnaZD4
	qZOkSX4mcNiPen9Z7mMiluntjubMI2MezCqiGNmlbuG9V5JwV/wtd+w2c00zf5OxgqhLn1zmoBT
	66kSxDnTYD7d/I9X5uDa5/Cxy34+vgj8Ku1jPBkb9ssWXUumuwqmQSYnntcWEkKkXc5w/EjikKh
	nXbDUDfUUCc2lJgP9419XhbwJT3WpBjohtjlgG4Ns4opL7y5ZObm4/N0nAp6BU6w8SZRNRVWFz6
	4WFI5QQ4PQKdn0hZPeHEZYGelE2WbHaYLjXRzCcvasjts06374byJJ75Jd68jnj2liYrLVua4Bv
	bXPnkuevDh66bICRnufxNt6BmamN7OtvHNH7nsEyBZx7mTKibZUIyY1fBIhERpWLkuozotEL+QT
	vU=
X-Received: by 2002:a05:701a:6949:20b0:1b7:5dfe:be32 with SMTP id a92af1059eb24-1c9b76faceamr7517989c88.9.1798103022595;
        Thu, 24 Dec 2026 01:03:42 -0800 (PST)
X-Received: by 2002:a05:701a:6949:20b0:1b7:5dfe:be32 with SMTP id a92af1059eb24-1c9b76faceamr7517965c88.9.1798103022134;
        Thu, 24 Dec 2026 01:03:42 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm46607037c88.9.2026.12.24.01.03.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:03:41 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 14:33:07 +0530
Subject: [PATCH v6 2/3] arch_topology: seed capacity_freq_ref with highest
 available frequency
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
Message-Id: <20261224-schedutil-boost-frequency-handling-v6-2-25e79e59ffb1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798103002; l=2377;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=UQRyJnTmR2xKD+veZQt0G7dgLVfpRjRN8g5mD9AvK3Y=;
 b=YvT54fFQ0f7WlNl3/U1gKc4JNNbZ3kA8LEoOlqKUjcu+EmjXSKc+Ycj7CLxquI99MDcw8dZRs
 6TXnUO1l6nSAXP5oz8vveYNCLBkKQflzx2qOvWxvOkvhKL1qS7gCN9i
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-GUID: zCt7RmxeWifW54uj4t2ZTgjLh2ZJ2AQI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX6OD5GPL4WcX7
 bhFuWy0lEK8tUplfebQ83mf29GqW998I6L+Qu3Z7O8ovIEiuapCqp4Ts2pIFworRS3zmfFjulmv
 JHDVrMLNKmW2jcNc9VLwaytwOErGfQGVBgJpK7aJrWa1/xX5g1hr4Rn2JBmqz+8+V33zIsU5IDE
 P7xk5RgKes5PTD0m2BFFkOiBuPimirGbvCbWQD+B863J3Py9RRrHFfIJtjdIkHzRBO9vv5B6vF9
 ylsntGbfEiqIx09eaF8eK10FZJ99Z/WMYyr3/NUoi/Np+9uEXhU9/btc8w31ahQl6gU9H/Wmlj2
 K3kiMuLymxMQGqdtkWE0lVQFQOgTJpadzmTtUfyXr0NyYMaEs4AU6PJIbuAr0ezPh1dOqbxhfYB
 QGUtsFz91SqnA35ssECKHiUHzIU7Ex1bTqrPgord7fh85wK3CsuN71iPK9acHwbP/Lj6RXNrhF8
 jxdNcIZTY6GAlcu2bSA==
X-Proofpoint-ORIG-GUID: zCt7RmxeWifW54uj4t2ZTgjLh2ZJ2AQI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfXxLw9Uknypwzg
 kD2lpI+/rwH/p+S1L51ajEkRAPW76Su4ODLLeNLXKn8tDOZ0Mi/YTCojiHN7KGzzx9jMiSvWW7A
 Y9uxnZMUlaXtoPXyzNlFQ7A6UGD2sOQ=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2cdfef cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=TcNSCKXCNKdZ_9qoEdwA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240035

capacity_freq_ref, the per-CPU frequency-invariance reference used by
schedutil, is seeded from policy->cpuinfo.max_freq at policy creation.
If boost isn't enabled yet at boot, max_freq reflects only the
non-boost ceiling, so capacity_freq_ref never learns about boost
frequencies for the policy's lifetime. Enabling boost later raises
policy->max, but capacity_freq_ref stays stale, leaving schedutil
unable to scale utilization or target a frequency above the non-boost
maximum.

Seed capacity_freq_ref with the highest available frequency regardless
of whether boost is enabled. Runtime enforcement, still handled by
policy->max, is unaffected.

Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
---
 drivers/base/arch_topology.c |  3 ++-
 include/linux/cpufreq.h      | 14 ++++++++++++++
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
index e51fc9f5e976..dd5bd1b73c43 100644
--- a/drivers/base/arch_topology.c
+++ b/drivers/base/arch_topology.c
@@ -402,7 +402,8 @@ init_cpu_capacity_callback(struct notifier_block *nb,
 	cpumask_andnot(cpus_to_visit, cpus_to_visit, policy->related_cpus);
 
 	for_each_cpu(cpu, policy->related_cpus) {
-		per_cpu(capacity_freq_ref, cpu) = policy->cpuinfo.max_freq;
+		per_cpu(capacity_freq_ref, cpu) = max(policy->cpuinfo.max_freq,
+						      cpufreq_frequency_table_max(policy));
 		freq_inv_set_max_ratio(cpu,
 				       per_cpu(capacity_freq_ref, cpu) * HZ_PER_KHZ);
 	}
diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index 17beab6eac69..67629bcab646 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -1113,6 +1113,20 @@ static inline int cpufreq_frequency_table_target(struct cpufreq_policy *policy,
 	return idx;
 }
 
+static inline unsigned int cpufreq_frequency_table_max(struct cpufreq_policy *policy)
+{
+	struct cpufreq_frequency_table *pos;
+	unsigned int max_freq = 0;
+
+	if (!policy->freq_table)
+		return 0;
+
+	cpufreq_for_each_valid_entry(pos, policy->freq_table)
+		max_freq = max(max_freq, pos->frequency);
+
+	return max_freq;
+}
+
 static inline int cpufreq_table_count_valid_entries(const struct cpufreq_policy *policy)
 {
 	struct cpufreq_frequency_table *pos;

-- 
2.43.0

