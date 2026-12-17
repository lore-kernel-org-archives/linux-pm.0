Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503467;
	b=QYuDYqLAwTRcX/ngXaNzbpPv/LpgyPoit0mnor9YSwjwvTjl0F/BD4c6i8lxKSnZZmgY
	 ca2O/3zo5JdtnOhrHC+5GoiHWIu1cMiV7hfOz5rB14n64wngb17nj++aNlfuXWpUPzoXe
	 5S8f1g4VDKfFyq5GUNX/Rzt2FGaohsM1IDtvNyfHk9kpj3pxlA0Y9OcNkPqi8JXlpiSqR
	 lUKT26w7FvcD//lODXrNcqo3AREV07Y9Ds2SgXlbotZw4COqL9OY0Rcp1EC4kd+fViImS
	 EDigLzQBsk/Z5eAoEVi7itXexoVd9avKefWPINp6xUe9aEvkadIA70JpBM+beInx4Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503467;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GyJ8NA9l53YaYWbbMU8Qjz8CLkcvlqEMb/q1hfEI8Rk=;
	b=kb3Dex+NzeOj2z2wCZtqem/tPQBnuIhbewvyOWkAUz2XsB4MaFNGzMbMXi2lc49gxQNr
	 oKmf2ZUrlK1LgC/oDTjXq5C6Lb1dVFWzJaxjhPL7fFuG7rCZh0rp5XSoprYsKaBc1BLqF
	 uPJPsGjEUr5rUS5nYjccKtTQXpUHQXNkVWvQIqjuoMMdp6+dRZBDlzRaP7iz9axuRaaAO
	 U1qPDsV2XaDj9k8Te5SK31pXZKlbP19S5ZRI/k1zilW6QsTs4QkugyVqhT6RFS0aSHZg0
	 Lr7hvusYP+qYBn0ulTCkl0CEVqC3e0CiRLO/1lqPVDtA1gloTWLh2YhmeE0DqRJvmaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AS4QaAm2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cd2SFyei;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4077C606A32C
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 10:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4077C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AS4QaAm2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cd2SFyei
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bkU11417597
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 10:31:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=GyJ8NA9l53YaYWbbMU8Qjz
	8CLkcvlqEMb/q1hfEI8Rk=; b=AS4QaAm2ZFyeuveG1dBo5FQxN1AETuPjEHSnXK
	oNX5qU8V6RV8HudRledw0dT1mdRQIuJRHOYSakpzozRz4GpLvxix5e5t7yhEHqsA
	5EbL2cD+mjxeCAKgpYYC+ENH3JkHN5VjsH7sK83PI7hi0wMZWhfh9/1FbzWSReo3
	i2xwfQjGI/UW4ZU1ABZse56ku9tDR6yBleg7LwpE47N7+Ay7RMmjjHwMPeUiA2q4
	raBRVr6sMALHmPspW8R9CCPbgk5r0HJvuJUZq/lbCp10GEE66UeKqxhYqMQhGGjC
	LAQ8gqySzmw8xi56houTC8Zg9p6XgLPLQDA6cwWb/kYfE6zA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxs5pe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 10:31:04 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdaf2073b0cso449072a12.0
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 02:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797503464; x=1798108264; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GyJ8NA9l53YaYWbbMU8Qjz8CLkcvlqEMb/q1hfEI8Rk=;
        b=Cd2SFyeiYyIeqMeD/vZvkaSmDmai3i8mw74/IecRVmFqIvlus7agiRPODIMe2Ws4yR
         wV1jA+QQmaLEefgE9rDja2LMAUAkQDVZdRJKgXKZKmF5wvjt496KQLlzVLL6R4A8rQrs
         wENqXK9+TUjUHzJOaiqKbp5iRVEZZhbGQpe9uckZxFOhZFP0423xfPjSB3jXQDtEcGD7
         Oa37h+PutmYfo3XtrrWGs0qH0r/2UW1xDfjBBKB0pXYaahRqtQtvI1W4AUxMw+bAstDc
         EQdC/plmmyLJn9jODEQm/gMH6fIYQjlSw9CKG0aeEwYz/8zSUvFNHB2gXlxpsG/7OboO
         2How==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503464; x=1798108264;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GyJ8NA9l53YaYWbbMU8Qjz8CLkcvlqEMb/q1hfEI8Rk=;
        b=hKx+VeXZ3d10X9YW4paKs/ojkylSsx2hz3wUf024UKDKfOBZm4Cf62Y1REW9/btQqr
         cDNOsrEVfi1RlJPX6Emnzwur1NB9AFmBf6x1vaehXmP1kMLxtRsoJoP0FdnXgaj3I8I+
         BKqHePQcm5yCPRmbosCItoDyxccP/q4l4atsIGDvCVyZtFVSwy0AVewiey21L7AwBqXb
         rZymbIq/t4hBT8h9Y5LS1oAWYS55OCqNYdtGDAtq3z4GXgmlWeR19lGEYfVzeZJKjCY2
         fODqnVd4U/NLpe/hMv44h8Jqhaa+ZjYN0p/r6DyKpQJ3k9GL4EZPOudkIjcoyKC4jgHJ
         D5Og==
X-Forwarded-Encrypted: i=1; AL+hErEkihvB8q7Ax5M/N6qRLkkPrmqT+3RexfopWuGpOE8HTFeuCr1H6go2kWbsB2RoTjNbuP1yBnkl4w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGsR874yLvlP3rdNsj+oK7mNYRusTf2e6lynjYyxmoN22bP4jRB
	5hgLwucCk6h0GqMB1QujBfBNf/tlCglDqal8x+OV4zB2IJYSLeWTPoRK5fX2ohTuXF/ECnxd+kB
	ZdT2PfxKWcxE0yc5e2wosYag1aiTPTfSVzi18S1oGLQzeKvMnZI7NY4XfSmkMZg==
X-Gm-Gg: AZFdTZdLk1pF4F2Cxi/P/Jw9qt0BHtsP+V8kCyYvNdP2dJQYa/EUkaCPhLJ06dZLz6C
	e+/T8rw050/Qb5fDedj6C462ltyIYttYTJDAXRCPBXwshlreAVu5yF88OtSeCTeQ5KYO+derL4H
	S1DsXn06vecCz24jaEbVONhd7hQOTcnmWvmip89J/YBoxhn39sCRq0Q/e06iUBYtA0OoXrDUd/4
	hONbTdy0O/I3zO8C8Uict+PCihKTbpvzzfNVrKWq7j2VHO4nBLUrfrrMFs1/BRi83VQHEtnSRSx
	DHHKGD3jy+h37vWCcGiJVM1IqJgy6fz+QBQ21AHwDKp2CMDeIQmHnuxkyhyiFflrHk84K1gmQme
	4k/v9rpYcFty5SRuDlxgs92dtOQobSqvoCIvQTDch+Cr2aaqaa34hRpfNqSBo3jh590vTL3BiMG
	hl+LnVuZ+cWWo=
X-Received: by 2002:a05:6a21:6104:b0:41b:8232:60db with SMTP id adf61e73a8af0-429e8f8cbf5mr1566984637.38.1797503463512;
        Thu, 17 Dec 2026 02:31:03 -0800 (PST)
X-Received: by 2002:a05:6a21:6104:b0:41b:8232:60db with SMTP id adf61e73a8af0-429e8f8cbf5mr1566936637.38.1797503462462;
        Thu, 17 Dec 2026 02:31:02 -0800 (PST)
Received: from QCOM-utBXLfHQRa.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm5533964a12.7.2026.12.17.02.30.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:31:02 -0800 (PST)
From: Guo Chen <guo.chen@oss.qualcomm.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Lukasz Luba <lukasz.luba@arm.com>, Pavel Machek <pavel@kernel.org>,
        Len Brown <lenb@kernel.org>,
        Vincent Donnefort <vincent.donnefort@arm.com>,
        Matthias Kaehlcke <mka@chromium.org>
Cc: "Rafael J . Wysocki" <rafael.j.wysocki@intel.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] cpufreq: Do not mark the highest non-boost frequency inefficient
Date: Thu, 17 Dec 2026 18:30:56 +0800
Message-ID: <20261217-em-rank-boost-separately-v3-1-77890e92fa36@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261029-em-rank-boost-separately-a7e7c7d78058
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23b9e8 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=IcNG6acmrR8L3l7dkBAA:9
 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: lBEX0c3K49lEWwuhlklL_p9lzo9GxfJy
X-Proofpoint-GUID: lBEX0c3K49lEWwuhlklL_p9lzo9GxfJy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX4D5oZNK5Gz1v
 lMe9yfnkHyAlZGkDJ3GlbvEmHWRCva4p9m3qzKYidMKN5KHCImLorBctQUiIeRN21xdj/S7HSVt
 D6VOx0yfPWg86TdcMnwEZ64afOc2NvlSfV8U2BII1NblDt51wUnvn9bcsuqdDDGegqSLcrrpxeP
 TcYRrMGDh4S2AQNuBMSe4hEtY7wdHHs0Vlgm+tvZmZnV1rbcYLH6hvdEBfcVxjce8Kjy6GiGh3H
 qmx/yppeOThlv66WDdO04yADO9HhX+KZJ8JiCbjL9YUfpOgPW5hgiK/LSqoQ+nBsbCgKRVlmZ0E
 v9GVPR+8wmuGpu6PWs3A+Sr7yf2wrRr3DWfz+f8v4a8EFF18KyrmM1M6Vlyi8gD5Hiy154aosOX
 TWre8+JjOhQthnAMsBUCq6gYSqAgreLOCt+pOb7eQ/BgckYca9Dm4+vaMTuI2VMlnA8VH9hRyIw
 L2z4Q+w303KjiMRW+sg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX/09Z8ALigWj0
 bpHD25udSS5C/P3PuTwSYD233qKwW9gEbY4IsR54bvlS5Kn1FvgC35NprNxkeaPu7l6Scf2hpKv
 3qVN0LWRfj8n0dkX7LbrOJaDhkkcZyw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170041

The energy model ranks the whole frequency table, boost frequencies
included, so a non-boost frequency can be reported inefficient only
because a faster boost frequency has a lower or equal cost, e.g.

  3.9 GHz  4.0 GHz (cost C)  4.1 GHz (boost, cost C)

With boost disabled 4.1 GHz cannot be selected, but 4.0 GHz, the best
selectable frequency, is still skipped by governors that round down to
efficient frequencies (e.g. ondemand with CPUFREQ_RELATION_HE), which
land on 3.9 GHz instead.

Make cpufreq_table_set_inefficient() refuse to mark the highest non-boost
frequency inefficient, returning -EOPNOTSUPP. It can only be inefficient
because of a boost frequency. In em_cpufreq_update_efficiencies() clear
EM_PERF_STATE_INEFFICIENT for the refused state so the EM view, used by
EAS, stays consistent with the CPUFreq one.

Fixes: c8ed99533dbc ("PM: EM: Mark inefficient states")
Signed-off-by: Guo Chen <guo.chen@oss.qualcomm.com>
---
Changes in v3:
- Fix it in CPUFreq instead of the EM, as suggested by Rafael:
  cpufreq_table_set_inefficient() now refuses (-EOPNOTSUPP) to mark the
  highest non-boost frequency. Drop cpufreq_table_max_nonboost_freq()
  and the CPUFreq lookup in em_compute_costs(), so the EM no longer
  reads CPUFreq boost data.
- Clear EM_PERF_STATE_INEFFICIENT for the refused state in
  em_cpufreq_update_efficiencies(), so the EM view used by EAS stays
  consistent with CPUFreq.
- Retitle accordingly.
- Link to v2: https://patch.msgid.link/20261103-em-rank-boost-separately-v2-1-5a13d1b38d37@oss.qualcomm.com

Changes in v2:
- Drop prev_boost and keep all boost states efficient by resetting
  prev_cost for them, as suggested by Lukasz.
- Retitle the patch and reword the commit message.
- Link to v1: https://lore.kernel.org/all/20261030-em-rank-boost-separately-v1-1-238a6b2bb888@oss.qualcomm.com/
---
 include/linux/cpufreq.h     | 30 ++++++++++++++++++++++--------
 kernel/power/energy_model.c |  7 ++++++-
 2 files changed, 28 insertions(+), 9 deletions(-)

diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index d3d0d9d02aa4..5dcbf0ed403f 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -1131,28 +1131,42 @@ static inline int cpufreq_table_count_valid_entries(const struct cpufreq_policy
  *
  * The &struct cpufreq_policy must use a sorted frequency table
  *
- * Return:	%0 on success or a negative errno code
+ * Return:	%0 on success, %-EOPNOTSUPP if the frequency is the highest
+ *		non-boost one, which is never marked inefficient, or %-EINVAL
+ *		otherwise
  */
 
 static inline int
 cpufreq_table_set_inefficient(struct cpufreq_policy *policy,
 			      unsigned int frequency)
 {
-	struct cpufreq_frequency_table *pos;
+	struct cpufreq_frequency_table *pos, *target = NULL;
+	unsigned int max_nonboost = 0;
 
 	/* Not supported */
 	if (policy->freq_table_sorted == CPUFREQ_TABLE_UNSORTED)
 		return -EINVAL;
 
 	cpufreq_for_each_valid_entry(pos, policy->freq_table) {
-		if (pos->frequency == frequency) {
-			pos->flags |= CPUFREQ_INEFFICIENT_FREQ;
-			policy->efficiencies_available = true;
-			return 0;
-		}
+		if (!target && pos->frequency == frequency)
+			target = pos;
+
+		if (!(pos->flags & CPUFREQ_BOOST_FREQ) &&
+		    pos->frequency > max_nonboost)
+			max_nonboost = pos->frequency;
 	}
 
-	return -EINVAL;
+	if (!target)
+		return -EINVAL;
+
+	if (!(target->flags & CPUFREQ_BOOST_FREQ) &&
+	    target->frequency == max_nonboost)
+		return -EOPNOTSUPP;
+
+	target->flags |= CPUFREQ_INEFFICIENT_FREQ;
+	policy->efficiencies_available = true;
+
+	return 0;
 }
 
 static inline int parse_perf_domain(int cpu, const char *list_name,
diff --git a/kernel/power/energy_model.c b/kernel/power/energy_model.c
index d19a65461ae8..ca4b369e3e07 100644
--- a/kernel/power/energy_model.c
+++ b/kernel/power/energy_model.c
@@ -510,11 +510,16 @@ em_cpufreq_update_efficiencies(struct device *dev, struct em_perf_state *table)
 	}
 
 	for (i = 0; i < pd->nr_perf_states; i++) {
+		int ret;
+
 		if (!(table[i].flags & EM_PERF_STATE_INEFFICIENT))
 			continue;
 
-		if (!cpufreq_table_set_inefficient(policy, table[i].frequency))
+		ret = cpufreq_table_set_inefficient(policy, table[i].frequency);
+		if (!ret)
 			found++;
+		else if (ret == -EOPNOTSUPP)
+			table[i].flags &= ~EM_PERF_STATE_INEFFICIENT;
 	}
 
 	cpufreq_cpu_put(policy);

---
base-commit: f1ac44c32cba88ad65dcecd4a279661d14e93651
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
change-id: 20261029-em-rank-boost-separately-a7e7c7d78058

Best regards,
--  
Guo Chen <guo.chen@oss.qualcomm.com>
