Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324091;
	b=mhT/JJymC3EqfMrEH3ZNWHeS2Eq6A7LgqORTMzUvftw+y4jwglOwuuyMRSTI8ThPwspy
	 ha4hCrElH7v/QR5leeWgDcGDFxbIgEMG20r7sJHj90Ybksiag1e1kElwgR+zETC69Lqot
	 w7HoJgBSM0jYLmPJaA60g83KNgXoDwY+LzIgqG+CGCc3XdqbG2gaG/7fnCDv66S11beIG
	 j7MnII3lUK35tsyjW+dm5fCnPJSZ/dwZXHomQmu7EnP+jZXMF5Ya8JmYj6EfMomyZvuFk
	 4vciGpn/PzqCyCydvR307S+GB2bV2dzh7j+xhtgzV9RrPaS1utP10HzBdYt0ZJ65mKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324091;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bwgXjnXI6OW2eWtH3bAEkARjWuvLGyrFx/tq2tHlOhc=;
	b=4DuQ0IhfcnZQFivLwtMS5qENWQs6WZV6u29JoZOxomN1i18CGY5cWmeg62f1y/W7uNA/
	 T7W4NxL5XbTt+TFxbcADGJGAL98KT5PQ2h2z1pr8oFq6tofakUpIZ6p5BNOTdAd9ghqEw
	 p2124BVIaavtY7n27FTgLIQSFC71miO2i3QYtT1yABqMHypOyUPzWYsIzugUT3Iy6cDBf
	 EGfTP6cTBkzdNOv1t5grVNfPNrgLzHvxG67tQR1o4ZL314RtdBla300wg4cQeeaKjl9om
	 xzPo7yDtWUafKTtWoJG4oJezOsvYs8kt8GmIkTf3JLjQ3tvCbc1boROtNPWLTOACaKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cn2F+Uj/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UqoteU+r;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56838606A33B
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56838606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cn2F+Uj/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UqoteU+r
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nGsk1748712
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:41:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bwgXjnXI6OW2eWtH3bAEkARjWuvLGyrFx/tq2tHlOhc=; b=cn2F+Uj/hIPBWW6X
	cfuIQVheh76hZhY8d8wi9IhAxQAUIgubEXXsz7ba5gf0p1SCbJ+4wIhXCPHhH19Q
	Vt5u2OHv9ML/+ES51jGD5Y4ZTCxYLevPn0ty6RLhDT/+6ZKmh4ORyCil02g2kvJc
	E3u1zY+wB4QsDxRjABj5vfIJCrIzcxrkjq3njqBvtttd6uNVQhMGscDMP+ksI+JU
	NvhmQ/PpBMOwrrAA6KButeUwKSYRVjexzJfTcfaTMj4VOZHymANBW2NF4GEvwIpD
	D7SY1Zh/Cxzq5NO3WnQYJ0yj7scBQPdEkpHvLn4DrXs10DqOmIZVQ7suEjeA2HZT
	42NGZQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma0eh4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:41:30 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f022026e60so7680945ad.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 00:41:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324089; x=1797928889; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bwgXjnXI6OW2eWtH3bAEkARjWuvLGyrFx/tq2tHlOhc=;
        b=UqoteU+rsDlKEFJ/qXM4FxOMne4MAN3P1DWqDv8gFv8USv3Tkace9GbZXYzxawHEJ4
         RdBudu/H4TouLfCV8uPvMNMSQFqvu35EuNKNamgx8fGWnXL4fMIOhGYUsyOPXb+ong0g
         jXkY8eEEXLyRIobyb+l3/99SdJAuxzhxdaVXnhE2y5s/bfOYK+bSFeWmzY0fD0gjP1g3
         PUJN0b9uElYmwtY4g1tCsplb3UxzGMk/DODbPgO+sSoRj/N6wK/Px1uaWnGb8xOxNaQW
         2OozcPt6zwgDjQbCujZlfSiVQnTrrbwfvOfSmRSrIjScHCn3DgV5D3LyQ/GakpmR/ime
         c/Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324089; x=1797928889;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bwgXjnXI6OW2eWtH3bAEkARjWuvLGyrFx/tq2tHlOhc=;
        b=Vnhu1LvgrzcXeP/aBJ3MK5EcfY3b7n4MKkRSIxaLHPUvxUsX8x/0F/tOx9vZR1E7Ab
         kN89ticKpWGRYSFMenYyeXXNLNCWwCq1Jim1xy9gh99j+iVYGB1Pjip/Ye2d/MR/tx1Q
         htC6lh1eTbxvBbjyR8YwGbWfgJTh2fW5ORRwzRyia/jdlU8ZIUqxR3rEoI5rAAgH+6Hi
         cjZxxQNBd3T2Mccxl9KiuvjyEPVAOyKihHahSGtTdl9a4Ub5zPoYqgIj/ZQSWC3uLB1d
         fyqUCnxSxiTRz4tB6vDMh0bGA5VLhfWVVk23WyWxIOjl+jVv6FmAnj/CPPd5nc5SZ5I8
         n05Q==
X-Forwarded-Encrypted: i=1; AL+hErFNtdD0kzw5lm6wzOA73qqC+OExAbOxmnkgtGRUofqnGeEfONzEQ7Ck9bCfaVEsRUFdYdKx4CKDIA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFD1A8Rf74ihgmXy7zz38bc/BnRmQH4I6T14dZUT6jewpfLre0a
	JcmMcSs9ii/gEA3ozcWvPXksuauJhZC73z2mbaYLatoG8K8yE6PwLepFmTfRcEgM3Vb9g/CWIch
	rLd8+2nnG48oLsjknjRK/T2lX7TWZ2PIkbm7+oo0KCEpEQFc0rxnA6rXl+++ov/35Roo1jQ==
X-Gm-Gg: AZFdTZd85XswcKrcxDJDbRMlLiJrfentEQNuetylUl9OLTqB/UPAIA0OBr1oSdgVzej
	KFO2qsTbvfNERfUC+xa8D4xaMr2MLQ/t2Z3384ZE/R5w2433+0Da7enGvLrcVFO8zL+hDgsdu/J
	AYr8vNR5zk1EmQbPYh5ziWASg6Pp3EteSoVenHz2Q4Ppn6mYDMPe+jeP1UqlvUx8hgPWiu1eEiz
	V+kZzxjoEH2zbuBTJOgiDavP7vLR2TA754PCG2vAehOZweh/RyD+ntw3OX3BVaNJ6M58vwQqdUS
	97yHF/tWvoGlNV5mIZMy2UOd4+MaOFH3fp8RIxrCd7Y7Xup50Cnnquipc+vGR4p2rDfhwoq+zrc
	YsaXyAF34Mk5Q3UsKFT3T7MJk3eOZSFHnruIN4uqxZSOzmElW7M4ycClEnJtAehcQTF0oS+fPYR
	e338gVRHTyJWmIN955+pSpVZQ98nQcvP+TnBzbRQtfwFEio5bgK3fzHquwgIE62u41
X-Received: by 2002:a17:903:1ac3:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f5041968cemr10201455ad.42.1797324089045;
        Tue, 15 Dec 2026 00:41:29 -0800 (PST)
X-Received: by 2002:a17:903:1ac3:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f5041968cemr10201195ad.42.1797324088440;
        Tue, 15 Dec 2026 00:41:28 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b3c8sm13356525ad.42.2026.12.15.00.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:41:28 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:11:04 +0530
Subject: [PATCH v4 1/3] cpufreq: fix policy max not returning to non-boost
 freq on boost disable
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
Message-Id: <20261215-schedutil-boost-frequency-handling-v4-1-815d46bee40f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797324078; l=4703;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=dAfrOzAopkz2USbKFPsq1jIcGEY27FHE7oqAgt0vN2I=;
 b=WW9gf+6kWxapZh9UPpqnLIRlEXGfnBSeNloZsQa0X1/1rRtIvP0RdGPgKBUq6Zg88JHcOUiwR
 Ho9TLX/ne0GAP43OGwNL5x1qyZH3lGSBIJ/QdE2BTUxxcH8nruEDPih
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX1nGOPhOF8x79
 0he6Wg5UzG0FfAAd1qcnBEiQ2nUTtny3nUNabZE43gwhH/Xckkm7JPOSVqsBASBvvROHUPPrJ/m
 cbmhXh9NDwa1IQm/y5IwHwgaZanIjcs=
X-Proofpoint-GUID: sTS_e5jVY_j5D5jWusGgxACloIwStuBx
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b20fd3a cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=2yvpktbjYSEXaF6n4vkA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfXzl2WILLHtn0L
 knKNDuxQHchrFvoQDr6DB3+C273BNxBXl55CEP0s7s+n1WGic+GBvxjsNoba1vx0l+PM14ZYHC9
 NFnc5QRTM6oBY4/W2E6hhcjZYlYNZoaUVD29v+yJBnB+ddcUqrrIaqQVqUTxalXHqmtndKAhr+T
 4VeP+sfpY0loPavSLJ7D+pcElhxZ0BYYLYVwn5DvX/dRc9MtNFHaLtBwdbY/smHZ96wFcdEPQCU
 ygxdcVg9XhY1kp33XjCP+IPl9OM9d+cvYl+j6APq+MDI6l2oV1Jcld50NWu3MDA9O8NW4cCgpQ9
 3czF4eIYbf5FWT/NFrGW4laCeVfpcgqHN5DLjiWMbJp+0iOuXRyFxcZL7raqzgSutXhc4FC1eMW
 YLA1ORLGk0ynqPXnWnw/ei+kZEUFTqATOiQTuw18AcVLg0rth5adendTvf2PuCXgJgFcJdpbCtw
 +LLYNwNYrrpc7pG7LPQ==
X-Proofpoint-ORIG-GUID: sTS_e5jVY_j5D5jWusGgxACloIwStuBx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150034

Commit 538b0188da46 ("cpufreq: ACPI: Set cpuinfo.max_freq directly if
max boost is known") introduced a guard for cpuinfo max updates to only
increase, to preserve driver-set values above the freq table maximum.
Later commit db80ad776cd2 ("cpufreq: Remove driver default policy->min/max
init") dropped the 'policy->max = max_freq' assignment from
cpufreq_frequency_table_cpuinfo, leaving that one-way-guard to be the only
path for cpuinfo max and consequently policy max to be updated, causing
both values to be stuck at boost frequency even when boost is disabled.

Cache the highest non-boost and boost frequencies after each successful
frequency table validation, before QoS initialization for new policies.
Refresh the cached limits when an existing policy is reinitialized.
Use these cached limits to update the boost QoS request when boost is
toggled, allowing the policy maximum to return to the non-boost limit.
Keep the driver-provided cpuinfo.max_freq for tables without boost entries
and retain the boosted limit for tables containing only boost entries.

Fixes: db80ad776cd2 ("cpufreq: Remove driver default policy->min/max init")
Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
---
 drivers/cpufreq/cpufreq.c    | 14 +++++++++++++-
 drivers/cpufreq/freq_table.c | 20 ++++++++++++++++++++
 include/linux/cpufreq.h      |  4 ++++
 3 files changed, 37 insertions(+), 1 deletion(-)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 48b2ccaa8c0b..80c3f6b8c3c9 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -581,6 +581,7 @@ static ssize_t show_local_boost(struct cpufreq_policy *policy, char *buf)
 
 static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
 {
+	unsigned int max_freq;
 	int ret;
 
 	lockdep_assert_held_write(&policy->rwsem);
@@ -596,7 +597,16 @@ static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
 		return ret;
 	}
 
-	ret = freq_qos_update_request(&policy->boost_freq_req, policy->cpuinfo.max_freq);
+	max_freq = policy->cpuinfo.max_freq;
+
+	if (policy->cpuinfo.max_boost_freq) {
+		max_freq = max(policy->cpuinfo.max_base_freq,
+			       policy->cpuinfo.max_boost_freq);
+		if (!enable && policy->cpuinfo.max_base_freq)
+			max_freq = policy->cpuinfo.max_base_freq;
+	}
+
+	ret = freq_qos_update_request(&policy->boost_freq_req, max_freq);
 	if (ret < 0) {
 		policy->boost_enabled = !policy->boost_enabled;
 		cpufreq_driver->set_boost(policy, policy->boost_enabled);
@@ -1458,6 +1468,8 @@ static int cpufreq_policy_online(struct cpufreq_policy *policy,
 		if (ret)
 			goto out_offline_policy;
 
+		cpufreq_frequency_table_init_limits(policy);
+
 		if (new_policy) {
 			ret = cpufreq_policy_init_qos(policy);
 			if (ret < 0)
diff --git a/drivers/cpufreq/freq_table.c b/drivers/cpufreq/freq_table.c
index ea994647abc8..dcbe55f62627 100644
--- a/drivers/cpufreq/freq_table.c
+++ b/drivers/cpufreq/freq_table.c
@@ -28,6 +28,26 @@ static bool policy_has_boost_freq(struct cpufreq_policy *policy)
 	return false;
 }
 
+/* Cache table limits independently of the current boost state. */
+void cpufreq_frequency_table_init_limits(struct cpufreq_policy *policy)
+{
+	struct cpufreq_frequency_table *pos;
+	unsigned int max_base_freq = 0, max_boost_freq = 0;
+
+	if (!policy->freq_table)
+		return;
+
+	cpufreq_for_each_valid_entry(pos, policy->freq_table) {
+		if (pos->flags & CPUFREQ_BOOST_FREQ)
+			max_boost_freq = max(max_boost_freq, pos->frequency);
+		else
+			max_base_freq = max(max_base_freq, pos->frequency);
+	}
+
+	policy->cpuinfo.max_base_freq = max_base_freq;
+	policy->cpuinfo.max_boost_freq = max_boost_freq;
+}
+
 int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
 {
 	struct cpufreq_frequency_table *pos, *table = policy->freq_table;
diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index be1eaa43aeb0..061a5bfeec54 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -45,6 +45,9 @@ enum cpufreq_table_sorting {
 struct cpufreq_cpuinfo {
 	unsigned int		max_freq;
 	unsigned int		min_freq;
+	/* Highest non-boost and boost frequencies in the table, respectively. */
+	unsigned int		max_base_freq;
+	unsigned int		max_boost_freq;
 
 	/* in 10^(-9) s = nanoseconds */
 	unsigned int		transition_latency;
@@ -796,6 +799,7 @@ struct cpufreq_frequency_table {
 
 
 int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy);
+void cpufreq_frequency_table_init_limits(struct cpufreq_policy *policy);
 
 int cpufreq_frequency_table_verify(struct cpufreq_policy_data *policy);
 

-- 
2.43.0

