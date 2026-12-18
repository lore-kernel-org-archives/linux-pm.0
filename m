Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597565;
	b=Qcp01oeFE/C7SifteeSw2cVZOx32Ji7oBGgYbaKa7P2OxQjijXLoW+LaFsDpGMyZR08y
	 vqHtz8NUPWIpRwvDdODsGcRmagWj2P9muzGeEqtrxfuQozuwdWr1Jp8Nwfg3hVqi2dXgD
	 Jc8X6aH5aKqXM2hWEaca+KpoZCXgin51A3blmD5TS8oVL7NC6g5p2huTe1t6HHGe+A4GV
	 78MTB36geYjzc4E80NQ9HJ8cre7UfPE7F/dhpuLydgx3g+LTkXVW5DmaDmZYtUqws7YGz
	 3XjtATgL9WHvd4VaQPa03sW2ssyrvX5VbpdhGQ0m5doBR0MRq9McMvoTE9doxpVjFsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597565;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7WKCCmDvgbzi2Viqyt89Wkq1ocqdZCFsc+sCLFi1X6U=;
	b=kbwhpnUibJFlPymmx7AtJXDpMESkpXCO/Gvg+vMo0DtBY66Y5sxxXvZgcSlaHSHoDTZy
	 08P522mPMvRiWSJMsIgnBiJ2kCaJvbiP9CZIaodvSsuHx1VFjl9qlj2B/cG5tH+GG4vC2
	 poP6iwq74HSZ9jLqXdKXpqL1ApNqCffYYIBbZecYosMtaP5dPNzJRPzX36J3JD5C3lw08
	 fbVTaLeg9DAtth5r7IcNPEGk8fj/pYZ7FtlzdLNAMovFwg/7DP1EqHzgCOnRP9fDtpRff
	 cLtWVp3vxVfzY0ME4RypC9Sia3r8YJADHXGDUTXsj6qdn+20Beo5oHD+j8Wnx+SOKqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="nj/5YjSa";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dYRu+jtK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB32606A6A5
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 12:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB32606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nj/5YjSa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dYRu+jtK
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBflbc3460754
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 12:39:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7WKCCmDvgbzi2Viqyt89Wkq1ocqdZCFsc+sCLFi1X6U=; b=nj/5YjSaY6l/8FVD
	FhV2PNc8UudGGbzN/SXNt7j3LdK1UNT0QrD3R0kU7c+AwNonVNQ7rgcqA9KqKsk1
	9T/v+9+aFhqjkMkQ8St3QOuZxnbUExcQILGgBwd+bNkhuKkydqiMnHh43Z6dYpcN
	OdJk6aBeBSS+TKZ/drIJcXRU8tHJIE3T3+1oMYF3GdI4eOKwysfmrRfeEUM427Xi
	77xFtzCVt2y8/lICudmeEX26/Q708QBSgQQTxmzO0J/weRSoCVP8kebGMRvByDl7
	UCR4cHUPKxEmiLYeoS81HKhVbO9E4uzqIXgjC/F4q7I+DfExf3xL48TdJobH/OpL
	Mn/xjg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9gcb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 12:39:22 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f02c63901aso19076265ad.3
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 04:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597561; x=1798202361; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7WKCCmDvgbzi2Viqyt89Wkq1ocqdZCFsc+sCLFi1X6U=;
        b=dYRu+jtKwUGdPm/aSXaVmNSHZFZ88FP3EANcw041LSZOzXE/9JPeo0+KQ0TZicAhsb
         LXsKCTFm/FKOIIFJbbwDCKgmxEC2YuL6bfjTxUarBJweJS59quP0hIh1erK5619G/41r
         JrWSBzkM750FONndToJWLhRwAw+FOi5uZZJpexbJWIzI1Oczsyt83TtYWyDEGXfV1G4G
         freW9S1MZeaZbS57UmRgrksl8EWdXn5gJP5fMbO+L0bxogOcn+QbQ72BT0bp+a8O0nc7
         y+Z4jEv7XHPyrUwhlbvB/jWj/kW27OLZLNghclSX+3hdaw4WjQmWMe9f9hNtpKHW05uh
         yPLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597561; x=1798202361;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7WKCCmDvgbzi2Viqyt89Wkq1ocqdZCFsc+sCLFi1X6U=;
        b=OnyO/30mpMDNeG8iTFQJ6R7I7byfhAvJmKsYw/B5QF5JuTXp1Pa42ANn2Bh067t/CP
         E9KSydjGFIaRx+TxIHtrhbWJ/LlgyN/1upHourcb5VhNzyD1Uom7et7C6vSC38joOVKW
         CY6hNoS/KIXCRZNsdcQEjF3ueBJ6n7jpuPQDBSKkGwfTpX5MktwrBaTQhBXR+Dc70TzD
         Xf8orPbd3t1RkfOhMF4JArjMvgYJ1YBMq4tO9bL/q8KXVEJQAmTTPkojqWVaiDaqwBRZ
         psB6f94iLck+Ug3UjamxlYFgGOsnrkLpjbVzh004T6LcREludsSGLmvEyo10y8geqHR+
         ZdqQ==
X-Forwarded-Encrypted: i=1; AL+hErEaxz5Qt9Hq/bfVrahVzVouuIzn+XlCrYaUDpPW5HVDuXf3Smrfumg0AZEoYDKdc3zgUi2UFODvFg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFr2istHXNb0HBr+tp+H2KtHaz3HqmnZypR8adouzJneNk2fLrs
	ZkLcP80dNdM5r+Pldj6kijvk84PDrv/2D4Co80FXsahkbBg1BNBWNmgpWKFJWgIIh3efpJVqxYZ
	TNCxGlSPb4KNTcwrYxUjW6IufDo/zdHI5pGxb5jDETXO2/MqLhglB2nDS0Tk5Dw==
X-Gm-Gg: AZFdTZd9qIeXcilGIYbHYTNdXq/pQKwvgFFdpTwqZu5P85OAihkUsY76kI57xa6gH0B
	6kFEQNu2EvKDbcB0eawW4nBlEHeDF/bqjkebAGSB6JE+aI1qHpJjl4hpjIEBql4CnMfD+WH0Pc2
	Zce/z2gPMOzi82GtszeiArCKPfeiWBys2wNWByxF0v6st6ag/wTq31cZNloyuQKV0s5IcQnutR8
	P0Nd+atGQvdCanBJ0DjxK+qgGjTaiPHpwyHRvy9XnAz4L5aKa1mIZsuk6XS8Inkyfo7tuMzF3ex
	K99LYoesCbLMRZa6qaYJZu/PicHEYzkezuA6LjgK6g+ibeGN+KZj964Ql60aOMTFVbWgxrA+J1X
	i09yLwcGwP9A+7YgsV3RUhF9Mul05iVEoHCN7DdFL+vIKXn799DLQJ5nekiyVZ+AM1RrHUEKeC0
	XFdvRqmmXJ0e9Gwid75vEVJrg7pFeFqsQQWo1H3MA94a5GE61BpRpdMoX/uGLw6dO1+OqC2Bq9m
	aY=
X-Received: by 2002:a17:903:18c:b0:2ed:2c40:6273 with SMTP id d9443c01a7336-2f549021364mr45499915ad.40.1797597561081;
        Fri, 18 Dec 2026 04:39:21 -0800 (PST)
X-Received: by 2002:a17:903:18c:b0:2ed:2c40:6273 with SMTP id d9443c01a7336-2f549021364mr45499615ad.40.1797597560577;
        Fri, 18 Dec 2026 04:39:20 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f53583882dsm55746325ad.2.2026.12.18.04.39.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:39:19 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:08:49 +0530
Subject: [PATCH v5 2/3] arch_topology: seed capacity_freq_ref with highest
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
Message-Id: <20261218-schedutil-boost-frequency-handling-v5-2-9724fe992c7d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597543; l=2377;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=UQRyJnTmR2xKD+veZQt0G7dgLVfpRjRN8g5mD9AvK3Y=;
 b=9hMmeazQgbUEAWD4OC9CoSlPOvdSzmdEE9HqsbX/C82/Mg4fMkvFfWayve58HM7L2weWH/+IN
 8Vp0nq3nhUBDWmcTP5KU0g4o8b2QufvxieR//5A2iS4jc8AGt8pqkD6
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-GUID: Va4Thk477AOHMCsiCUA29ZfqaXe3irwe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX3e3X42PS9M75
 9/fT0bYBPgW3EMmpfSR4neNJBhqbqJWha6A0UZaKOj1d4AZE+/PUiZe8qkkUdRbwstsO3eGdGAX
 6aU4aP1HnoERHrsPDYVrql03CYkYS+o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX7KmqQdLs+sJO
 pE9GKGgHfWaozX0gDWoVMmtfS9DVQwrMwvzSH7i21dZuAa2vEcdyaL6Tn5K2CGoo7Ez6uGLw2WL
 PDnNxRfQo8xde4lmsSCIbbuooIjmNM5HNS28LYgwLq5YPUYBOL1mVWiqGtETHGvURANRXcA4N2C
 rvBzOrKoQS+cZf0Hj6xICLT+0gigGkvaG5ZaTsZUpSJOtwjfL61sKubY7whEnBhIjBg/Tx/jt9r
 39KibQnAoqJqK4mQ1/bT/S1Q/G3TQAb/D/kdKuaWjgj7JZIcN3X2lx5bJE2vaNjX6UAJZnE3a9b
 A2pfPD2lvDSlL3bqH+H1i+ewSUYdSWpdlAner79AtL3kwdEQiGSS5kbRWSc+ULCqqbgH84CLpo0
 95IPzcmYpC4A2A151Tl3UJFHZ0O7gna6zGZTxP1yJwdLskgf5q+9AQu6Pz2qzSROvmIhd+tku4w
 iYKbEEKOXljvkol3vLQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25297a cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=TcNSCKXCNKdZ_9qoEdwA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: Va4Thk477AOHMCsiCUA29ZfqaXe3irwe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180050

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

