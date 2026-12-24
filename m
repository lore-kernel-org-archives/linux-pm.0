Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103018;
	b=HOw1T74Dk3+bdY3cS1ZxWZ07rTC/RuWQsm+rOesGgE/qv0v/n9Cfr+EWktlOPwykKfxn
	 kZ/qNGeVPWBPaYbc0Eo4voD4FAWkDR8rmIjkUdJ/V8wfJjk/Yq5ydNrelRW4CWg35Fjz4
	 Kuu4LGD5nAhETU95ZWHRt3subsM8dZDnN0kmOUn07rpn1ovI9olCSwcU21ObYRsLQbfEj
	 MAFDQ3KMOGmHmKUm4ejZ8QhudFDl75K6ckpJOyACTeSgxL8mn12rcWii8ddE31QJfxfhq
	 QFpbXglvQXJkaqDVfkqok0cro4u1XYXcNnJrLHUhAzXu09Xb9oZ8gJdUvLAw/KozixQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103018;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=a0b3rBl/I23XHSLLGQkHxN+jCa5Yq+FDdM/dDpX108A=;
	b=H4/+Ut6XHQWd3e29SL3/WMxRqTieAy5ZAnA89viikyx1AfSoPYvQZttvczttAf7Vn8KX
	 aLwi4PZvNsCRCIT5nfVULu6GGOHtOCnOQecB9dbr8pKHoOkvxIWhdc31gR8741W1N+VQh
	 HRcOES5/q3xvtl3bH9TQC66JBJOqPi3qdR5S05if7myn3VXiLr629jcDdbZ6UoeTGtJgS
	 zk/mhpmr2GB/lST5rnwwz4vGnh/JzwRIaNalE1oQbzMHSebS/f7UG7XpCn0/4bzcScwP0
	 VLTS74o8CJGreB2nsscw+0SYazjsmr+MegxbfOfqKPW2vYA6fFvGsbYBafoLPWv/gmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l4VbR5rc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J5TIzNkP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3119E606A322
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 09:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3119E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l4VbR5rc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J5TIzNkP
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93UMR1222778
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 09:03:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a0b3rBl/I23XHSLLGQkHxN+jCa5Yq+FDdM/dDpX108A=; b=l4VbR5rcWbYKAzzi
	LyoybT8VJrR5ignGoq8DFBWYjvDDWDgfamUhCmJwaYqxSgv3Twi85x/y6YHQ0BsE
	mceojnher+PRBrnj/0iskZ/0FFk3VVO/jCJGApghFbEEqNBDUzj8YJtEpjk2JgU+
	NRsL5w1tKePQQdJ7Q2Q3bf5VNgsKu8zHTI3yq2opRFKD9fENzzQqShYpyly5QonY
	uA7Tg6Ix1RJDnoU8OdfFtkRlsZyK/GuIXI12MhcyzlYUzzlRdA6jRQksA7Dt5/Fa
	huvekhwhsAOswXvLmqoeiQgcWsGGFgGvhDIVHrxfYWvKlSmn4LGjKFqp0R8uxS+6
	9fy9vg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnk03k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 09:03:37 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1383723dfddso3565514c88.0
        for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 01:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798103017; x=1798707817; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a0b3rBl/I23XHSLLGQkHxN+jCa5Yq+FDdM/dDpX108A=;
        b=J5TIzNkPgSi0sFCxojg2YX1W2k6mt0UmObgRo20qWHiCfTVh7mrlC8hltv6pZBrpb1
         DMZC47BEG2gxz6ttNj1HgVbJpq2eJqpoXvyE0fUaDBtZGuLKmmBzryhblznhw3e9CjBy
         Ue7VQ2rzwKLHgUQqDLxf3nPEKQfMlL4V/IDmcl4/YrfSNKsUytku5HRbMXrHPuyBUuCG
         KepRURsaUf2i44yp3XWIfzGF6kMAcv8jWik2KjPFIMYQpfVqy7IPu7BXRqZohSWFaL39
         Ca0O7/eNtqma6RKobIy5pT3WXowcXJ7lRkB0S1ZSFGdF3Lll7xyCCzazL9CRQ8WCTdaW
         soDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103017; x=1798707817;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a0b3rBl/I23XHSLLGQkHxN+jCa5Yq+FDdM/dDpX108A=;
        b=vU+mb2qzEORq/+B/oxZKcgrxVvWp8XkRUXFAXRUycdjXaTk1zFvJjRLx4bn3PQe201
         fzxy6paC1rnMRHt+TH0VrF/Xbkgu2FCnwYb+QRF9vXNZBAXCx+YSEZ7h56/fiKCIp4D2
         TNC/KRomzgl8XkAtROi1l7obGr0Bohpj+BrrImsSSOYBTugzaVYKjhUdDpviC0XG3dM5
         i4N1Zc2VU4EFCnb5+SlXC1Ic2ZkOLhFokjr8PI0cRpf3JnpxfVIY5D8m4JKl1a6EkEJJ
         rlvKgBT/Rx9cFMqpb9cr8VaYWFdMGUClGHsohtnOovtH3CeVu1EZZJeHDRPL1Quf8Tcc
         mAcg==
X-Forwarded-Encrypted: i=1; AL+hErEC93SO4aJiB35kD5RHunZhBGa/mxsslD+LNoteQHrwE1iXIUapR4BRJl9xw7uITI8somnl3hdVpg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHVqYB2FbusdULbd7wma6/TaL5y+95vHCJp+Xtcu0Sj20cGAw/I
	HplITaQugBTeBt102MbDWM1GLEVLjylrCJZ6AsFntBoN3VjUoth5//P+ibm/5yAZA8ke1vwgB1J
	tLu4OhPGByito10n6iebPhpF+zRyek2Ow0wwFJqkfDYWZk9XNfOG1sg0eEzexWA==
X-Gm-Gg: AZFdTZf02CEY4HHgeUTMwWsdl0/rqUZSSkPd2kIDVdztDOdW7z1kxJlIDII4vUGjGTd
	avFaSSMRkISWH+Ddu2XRfYjohvGn7VBQc15YyAVVUABrTkg4pPPH+klWppZZ2LHWw/C+v57QJRj
	9U/FkOL9g2nNpXBIYXvG1M/vlQN33eMHYVFQGkFSU5ALnA3iglIVRv2jrVJ8drSvWicGeiPA2wF
	7Ff2M5d7krJIKvJ0WDRn46nTtWNWA0lAd3RcrrK4SS7QtOP5AVOPeKeCyZBUiJ7zih+cJZq+24i
	H3piQPuiMuz7sDuLgAQx5tXBXXl5sfWCe0BrRoIkOhQ/Ti4cqR6KjQi7PMG6aD9y3iqf+NJP6VP
	WDun3lAeggZ/vD7gmc6kOkNYIK92tzpGETz0qWsuhhpY0w+SZJpqzAeSpg7z/BYjf+jBbgLMy2s
	rOT52U6r7IlwmY4LaRHG+xol4HDc6+gK4UulLhTYt4KRc0SDBmGnGzhWI8MjRg4yGz2ESrdytC7
	xg=
X-Received: by 2002:a05:701b:4651:20b0:1c5:ee0e:cf12 with SMTP id a92af1059eb24-1c9b78e390emr7423197c88.24.1798103016610;
        Thu, 24 Dec 2026 01:03:36 -0800 (PST)
X-Received: by 2002:a05:701b:4651:20b0:1c5:ee0e:cf12 with SMTP id a92af1059eb24-1c9b78e390emr7423163c88.24.1798103016078;
        Thu, 24 Dec 2026 01:03:36 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm46607037c88.9.2026.12.24.01.03.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:03:35 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 14:33:06 +0530
Subject: [PATCH v6 1/3] cpufreq: fix policy max not returning to non-boost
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
Message-Id: <20261224-schedutil-boost-frequency-handling-v6-1-25e79e59ffb1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798103002; l=3716;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=pgIfDAh847/NjkeCDDU2jrmbWIljEyaLUoks0yLOf1E=;
 b=0jFIZaDstDNl4bTo77R1Qaq4FE0RBJC6uBljuVJUHo7WaGjqiwP/+BnUf16uFUsoaCGmt8w0z
 D1NHfeeq2u7BG/mZNXuC2sm8br5gO0pvFZOX2kEMuGfiUIaS9/MIC0f
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-GUID: 0aDdWEGNQ0cskiy1NO7aWQXFnp5dZte1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX+64OL5rfrGye
 /GIlzLVOIcnuEYBZvLJ4MqVGqWmXKzqCbz5YbEP+1x11VMhi/3C31eu6LfdasozwYEtDYqY97iy
 bs+Z+SNj5ufeE0X50sC1RpcIL2urmw8wPcQ0LBF2fscB7SkiJa2OSmbrbf4xN/ZcjkbrjjbbolF
 3s6vp4SC/CC0dMPWn1uBXiGImCM49uFGQJb7TwxGBOGjkTiXkb4pzKxsK3uCifErc8tYY7m4mb0
 xlM+WVX9FMywr4c4P4W3a16cHER/VxR3kb1IafaBxMVQ2kMUiqC41KC/0E7981Te7UdRlrZhtD8
 DXC4iAZ3Vdc2jHUyKtEY/GGWSPBpGlYqxp4dhjmx1Bk8QMGeIETLm0JZl6WMv3KGAqIkMLY78wH
 n+Hudo60w8huzqc/ZxkskZoFROfjoKrzjN649NlIQPs2oKFai7dBIcqGLvGMnwP4rXbxdkj5osD
 +ZCo6LM8AfInNOnL2IQ==
X-Proofpoint-ORIG-GUID: 0aDdWEGNQ0cskiy1NO7aWQXFnp5dZte1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfXwW9wZFPdKeAN
 aGppY4M3FR+B1sFggMkxqYNlDQnuSs2gi3Zb1okcRrP21qs++pLXN1XHRdE2Lj7yVYEU3e3LPFS
 ptalIiXvlJZaxhZ0eV9eziFpKdg84b0=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2cdfe9 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=jhG9L4ENJhnfRFZklKMA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240035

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

Suggested-by: Viresh Kumar <viresh.kumar@linaro.org>
Fixes: 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request")
Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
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
 

-- 
2.43.0

