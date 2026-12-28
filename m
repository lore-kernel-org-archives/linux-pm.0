Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455055;
	b=Wi6rfsV9dtr3L03XVOWnU7T9tCD6QU5GFwQrnP5+TchQhgA2fHPBobJcCi4+19q8rOhI
	 5njRq/O4sG0dDUrLiLvp7X+9OqvlYcygjVB8mSygobc/fiY+owCfDrh63BtrRHCYsd+L4
	 DP3hmpWcypXPb2ppE6YEzMt88wQF3xuaHsYTxKoCi4sQ1nABoBFfya5VExTolctSXbsWt
	 faiPzVZgmk0hVntikNxb+wg/1rj/lTjo7sZf6wYO4kye5zSlUEYfli6z2GzcZg5ezZJds
	 g9vcO7Zdk5crdMRg4z/in7sl5WZx/lkPm8M8jnvjj4bEAKriWRS1xALWAt1DpsiOlTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455055;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=q4dVotk/GO67fPINLcZ1ToOaoBO6RzX7CgKC46DgQUg=;
	b=ppGRQiLtHvzcUwjwIZK5a4w98QBKDnkbxC0JhGGXp4Y91r2ydo87ITK1UMEiu+KTlKuA
	 kxkAOqz4vm9nl/6mmG03L//9tyzcFCUzXiR3aSy9orXRMId1aEDGPX2xBZ2V6tfWIwOFt
	 j+oyx2i5rVKcW2xo1ZqKbvHyPrUUjm417QVcROIgvNery3dHNgpnip8C62svkjTMaRhWc
	 BAVQp4UDWoagW5NH5pqAUkhhJWReV5Ly0Y6d6QoTxg3K336O/YjB6LdEwn/FxFkXKzkeD
	 eB8SQhmdzyFZ+NxT20083iSJNNReH1JpTYIqdl2tt6bRMf+J00tEcPTicVkriAHdILQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jiBK1rmp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kI11A1nP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F2CC606A683
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 10:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F2CC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jiBK1rmp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kI11A1nP
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pEhC2109735
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 10:50:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=q4dVotk/GO67fPINLcZ1ToOaoBO6RzX7CgK
	C46DgQUg=; b=jiBK1rmpRUPtmf7DzbY3ekWL+sJyJw+NfcjZwHfmcei45gniGED
	Dt4i4mtegonnrsbRseTQfax3B1qW/yCvo28sbgUD6gVXCmy4OzrdvUJH8JvWuX3O
	HVcLIR/bje92ZSy1bwzLqUx/uHXMig+qddvP4+Lla30ny9mtrTbOrNL4/iRn4k1S
	0F4qcEmL8Cfg8c1ubMYEAFdNtPdOJmiKHiR97wutYuRnK/bhbX1NxxW7LOROSUIX
	lZVvN0BCO8y/375xUNRvLAOUHHOJQjYHXFzUcO+pYJhcTaJTZ2T4xbOecBvM03Ci
	4piNqIZd5SzO0LJu2ePPTbdT1PqJXUvtsyw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7mx8s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 10:50:54 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2283d705fso2891014b3a.3
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 02:50:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798455053; x=1799059853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q4dVotk/GO67fPINLcZ1ToOaoBO6RzX7CgKC46DgQUg=;
        b=kI11A1nPuaPtp7EsrCgyeedyDiGjPUYdXdXVHwfvniSeHZ1q8IoXngRaLjzp87+dSO
         7qLQhhjpFBovbv+5yzESc3DdbowhOebS+/u8XwRgJSsmDrzUKumTQn06u9W40DLHSsdz
         nu152qwMov7do35fjuMlo2LzGo/NgmlYLplY7HyTME77Y4larzHYfHjrJUX2r7J0RbKy
         lV6ArF3Cbb6nj/SDzCAkjnoGlN5Z2lHQk8vM/vd70hNIv3Ic8u2T7htaeqXJLoi5XHJt
         vZ6BPmbSxSYDiGM+pLA3Bm+OS2VWvq+p0o47nBMXtpStkqFxgjSKv8wNxu1jkolj16df
         LsXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455053; x=1799059853;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q4dVotk/GO67fPINLcZ1ToOaoBO6RzX7CgKC46DgQUg=;
        b=jlVQ9DwoZ5Jjwo2hYokUNiCTX39I7Ef+3+AWYOATS+AlToE/fZ8VsI012muZoGz7u1
         JuhNyzrquYHKH9astpi5RlIFTFmkpFzaBpIKmxrAGr3V4HuA9L9DNU3T89FE4SqFaIbI
         M4umuKvw9IYC8nd3wa3KBOYJWW5l2omoToDt/J/hfQYKf0qsnVZTtigT2Zwux+OncCY2
         wweGENHx92XIvP5MbM06SLO8rP6i6+hcYYAuZylzzxEctWfTv4B90QI/9/Zwgz9ZXoGH
         +sJ+IFDgPvZ93DWLwVkMigwd1XlFcIx9sRlk5MatcZa0Gx6vnvIf7uOg41VGzmSaLSHJ
         dHlg==
X-Forwarded-Encrypted: i=1; AL+hErGMqQXR6UBuoev/bMzQgI0OOl0wqWvJX2LYz4bRBqnstp03lKi/3HAg/wzacqYSAxjU/MMnuRi/7g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGid7mnyvVp/LnNIuhVe9zxQ+jdI2ISpxlcF/niDMPgx93EkyWe
	ghXaY+iQirvkHrCnqyrrgRC8KheoAUoisD0jcQWt68Ig6EgsT1CBkP2442KQ31Vqj6vCRcBb4zK
	rT9hGnl5bp0w9d0ZLleO+SZRZkQB/H+yOrHO3HXA7bqlvwgZJrIjU471AMpbhGw==
X-Gm-Gg: AZFdTZfVxf6W8q6WMmC5OY5zrM34YFdelGIwkdJw7DMsww4JkZVyDwS2gY430QqNKi6
	uof5miTgqLLwxHJcprhSCPqnw2/69en9+i9X9AYYiCJz3hFSu4g9ro4SCOCfnQpArKLQLqK/2BD
	MVmAGxSsLI5BHEI/b9xT5UgFVZLezbhzy+Ue/ro0ilvPNYbKEgb8KvWhlNOlQLGqpkqTjF1nrj0
	gWMHbOARcCaRcteyaHWbQ+vXh6sHc3jHlVCp+NvWI10PnOV6Pnz2CIb0+PD2L0ddZszPbn0omd6
	/TkvuATrNt1I2f1X+aljtuIH1sb4y1GcFwUQemgDlhdbFXUa6e5uVd4H/CiEnBAhzvGM1XlMN0b
	2div1/xHt5DOggPyHAinghf0ISD4C5XyE//G3QzoXWwBTvAcIwhw78Ggk1ca+PrupwTe4qu5Pzm
	VM00RmAxc+fp+cSLmByZ3xVhB5IFVOIIy37lDq1VknsB4dVt7qyzpxnk/EU293Jv/wypIaFZ50Q
	Q==
X-Received: by 2002:a05:6a00:2e1a:b0:8f2:2c14:9e9d with SMTP id d2e1a72fcca58-8f274e0250dmr15398075b3a.35.1798455053207;
        Mon, 28 Dec 2026 02:50:53 -0800 (PST)
X-Received: by 2002:a05:6a00:2e1a:b0:8f2:2c14:9e9d with SMTP id d2e1a72fcca58-8f274e0250dmr15398059b3a.35.1798455052631;
        Mon, 28 Dec 2026 02:50:52 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm19938614b3a.12.2026.12.28.02.50.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:50:52 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>
Cc: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Lifeng Zheng <zhenglifeng1@huawei.com>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Christian Loehle <christian.loehle@arm.com>, linux-pm@vger.kernel.org,
        Ananthu C V <ananthu.cv@oss.qualcomm.com>
Subject: [PATCH v7] cpufreq: fix policy max not returning to non-boost freq on boost disable
Date: Mon, 28 Dec 2026 16:20:22 +0530
Message-ID: <20261228105047.1053918-1-ananthu.cv@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: fm8cS1LDlSPnOK5-gdw65A-tUDa7pZed
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX4CJ+Qe6B/ePl
 GWmBU0Sv03YPYfVEEaDV4NRrsnogaBrxT5JlOjckXCy/iyE2MsAwgVhy8ZZOSfDkoyS23FZVL1d
 7up/H/0mGL+mi2V3OeHpGybtyLBLJl7JESHpxzz8/cetJnodl3QMGiRChVQ0XAupvUUhOxpyPs8
 F5yTZi/T79N4nCFzzr0O+LfXCSzHvSBOBtSjExN5a13uvQZGzFli0E4RxMAq2tadywe5Y2zfJIa
 lQTLhB+WzSLPxx14WisX/QGcSZReX6DzojsbDx8r7SoC/jv/JdMnxbQEh2WaFHSZqa+8apNhYtA
 8UquOCC47LOid5BCpuJo5e/P3wBoxQZKHvvUeHxUX1xas9HyhhjPG8m1sVk3nhUfq3OxkKexitg
 sGis6NFq3g2bEh6TzUAdHMhsJBuVmXhddj2fwnaVuTtWX6+0tkWpLrII2ohHwPYh3LtXQADxnJW
 xBsHbN4GJRHG2Ery40A==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b323f0e cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=7CQSdrXTAAAA:8 a=YCB7CNLLhNPaT59f5cwA:9
 a=2VI0MkxyNR6bbpdq8BZq:22 a=cvBusfyB2V15izCimMoJ:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: fm8cS1LDlSPnOK5-gdw65A-tUDa7pZed
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX0XaYq82ysCeS
 dHLycfAz4skrjoYYON+eegq/wZmKMjrVpHjJakaDsCWbNOP4q1FsWg+R1u62VGGbV2ajgPLxsfa
 qzXdApDG0wj0msKiNGgD2QDqytLCTcU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Commit 538b0188da46 ("cpufreq: ACPI: Set cpuinfo.max_freq directly if
max boost is known") made the frequency table scan only raise
cpuinfo.max_freq to preserve driver-provided max above the table
maximum. Commit 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request")
then switched software boost toggles to use cpuinfo.max_freq instead
of policy->max for the QoS limit. As a result, disabling boost after
enabling it leaves the QoS limit at the boost frequency.

The table scan still lowered policy->max directly, so an immediate
read of scaling_max_freq could show the non-boost maximum. A
subsequent policy update could overwrite that value because the boost
QoS request still allowed the boost frequency. Commit db80ad776cd2
("cpufreq: Remove driver default policy->min/max init") removed that
direct assignment, making the stale limit visible immediately.

Add a forced update argument to cpufreq_frequency_table_cpuinfo()
and use it when toggling software boost so cpuinfo.max_freq and the
boost QoS limit can fall to the highest non-boost table frequency.
Keep the existing guard during table validation to preserve
driver-provided maximum frequencies.

Fixes: 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request")
Suggested-by: Viresh Kumar <viresh.kumar@linaro.org>
Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Reviewed-by: Christian Loehle <christian.loehle@arm.com>
Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
---
This patch was split from the following series, it was previously
the patch 1/3:
https://lore.kernel.org/all/20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com/
Changes up to v6 are documented there.
Changes in v7:
  - picked up Reviewed-by from Zhonqiu and Christian
---
 drivers/cpufreq/cpufreq.c    | 2 +-
 drivers/cpufreq/freq_table.c | 6 +++---
 include/linux/cpufreq.h      | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 48b2ccaa8c0b..994888e16708 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2872,7 +2872,7 @@ int cpufreq_boost_set_sw(struct cpufreq_policy *policy, int state)
 	if (!policy->freq_table)
 		return -ENXIO;
 
-	ret = cpufreq_frequency_table_cpuinfo(policy);
+	ret = cpufreq_frequency_table_cpuinfo(policy, true);
 	if (ret)
 		pr_err("%s: Policy frequency update failed\n", __func__);
 
diff --git a/drivers/cpufreq/freq_table.c b/drivers/cpufreq/freq_table.c
index ea994647abc8..2650fa98c263 100644
--- a/drivers/cpufreq/freq_table.c
+++ b/drivers/cpufreq/freq_table.c
@@ -28,7 +28,7 @@ static bool policy_has_boost_freq(struct cpufreq_policy *policy)
 	return false;
 }
 
-int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
+int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced)
 {
 	struct cpufreq_frequency_table *pos, *table = policy->freq_table;
 	unsigned int min_freq = ~0;
@@ -54,7 +54,7 @@ int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
 	 * If the driver has set its own cpuinfo.max_freq above max_freq, leave
 	 * it as is.
 	 */
-	if (policy->cpuinfo.max_freq < max_freq)
+	if (forced || policy->cpuinfo.max_freq < max_freq)
 		policy->cpuinfo.max_freq = max_freq;
 
 	if (min_freq == ~0)
@@ -351,7 +351,7 @@ int cpufreq_table_validate_and_sort(struct cpufreq_policy *policy)
 		return 0;
 	}
 
-	ret = cpufreq_frequency_table_cpuinfo(policy);
+	ret = cpufreq_frequency_table_cpuinfo(policy, false);
 	if (ret)
 		return ret;
 
diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index be1eaa43aeb0..17beab6eac69 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -795,7 +795,7 @@ struct cpufreq_frequency_table {
 		else
 
 
-int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy);
+int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced);
 
 int cpufreq_frequency_table_verify(struct cpufreq_policy_data *policy);
 

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.43.0

