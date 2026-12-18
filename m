Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597558;
	b=01NoJW7i+w8doDVQuIJkG4WuHm8i3JImbMLQRCsBKNQTqQ+xjagn6M4zSwF4rj8Wqn6V
	 Ia26HDp96Qa4mjDEg/gpMzeuLesvdGO/26fjIOq0iiKEm6kZJhMYPqLLRoBSLH7qbQcEl
	 kAPYvGQY2or2XU+W90CyK+9amu5kXAzn1SRdCKC8+UGbfpiX+DxNVMCZmxZT7y5WiH0QD
	 Y7eP4TMyVUuGvaCMGl8JpOFOW3G0L+EAGYTKjb2uVO/SGhtH9xz2ObtBoZ4N8UWw3cRUy
	 vcL5xn6R4tPSXeIpNnSPHEiUkFHfwpBo0GdVqEelticVKk7hYnYAyavTsuktfuza/mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rPrqN3RHWlAxjZghtISqkha42zCIbNx0WmvIznMMFQw=;
	b=T8lhNqa3tVksOUVTPXLs7Vr2WZbZbNYJcJHuWRX7xCf10umngdYtVEOgxKcYkhoB4dna
	 RdmDk9IcJCW8reHjl8PBG4dhBFQI1SU8GSkL4phnXQi7cLj0hu1HJ9MnXUco0zIFZPsMP
	 1xXS+/+AGF2KDyd7GDNw24GWRc+sttIBhncyjgd6qA91rFLCn2rvTD0grV4RxKZ9K3++3
	 +bZ9Cx8j/QdgHdRJnhj3o7eNvXbO9qUKq5G5Er+n3FH9Nzw7zy4ubIp1Jl62Lw4KJfmZQ
	 NkrgMnIZhZMFb+NGWdn73XtzfA7in3qPd1wm0Dl+49YNTUe3MvC9z+d4r/1YCaJvQqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wn9HrP0R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fQkY9aWc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08D7606A681
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 12:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C08D7606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wn9HrP0R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fQkY9aWc
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICbMQk303875
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 12:39:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rPrqN3RHWlAxjZghtISqkha42zCIbNx0WmvIznMMFQw=; b=Wn9HrP0RJURamw2a
	158qbeLWU05XJ5SQAugFjAZvFEdaTs7BzLRgZLnvtntUKFYr9y7Ptp1UU69AWyxp
	UFYl64Hstvjlnd6ME4ur+SO6Lq376cPGdfFgVgUfhEZ/exaoeS3q5ZsCiBImnLQ5
	MX7Z0y1/LukUKOiRkMu4wNyKyujCLn9ghb7JXVOWvIi+M0mcECnPfm+40tyhpIeN
	xwcBu0Yh4vSZE7shrpUDqiA/y78bNqf37PUZitbFvU8DGNDpBDpyT0sB1dqBBClA
	YkwGaLP0vc8VsnpEt3MY6TQXpmIaCXgOqHT3NbMXC941ek5DVU2NvGbTcgB4Pr0E
	kxySmA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e00a8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 12:39:15 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f53b32627eso28920045ad.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 04:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597555; x=1798202355; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rPrqN3RHWlAxjZghtISqkha42zCIbNx0WmvIznMMFQw=;
        b=fQkY9aWc+aj3YINUQ4dp2sFG8xii8Zb/OF+lWwxDxYA0aV9eZREbj7YcOLplDeYgfy
         4SVAxGzXexH3Fzt+/ts0aOUoesgV6RHpacLlIXoEeoKGK5wfdeDQx0qKW1FuLgz3OJhd
         tv+XB4FBQ85rlottMFwVNeCbkQA5GB3C1tXCPDBaqA0lrvj7N59VmR1p/Q29M6mrvar0
         DfPeex8zCxs1dFLao/KVMjK8hacqVbD7DZno9Iyfcb263Bz3mOGDseVJrlnN5dop7Bpn
         xlWgltjdtaRVCIavP+953hIEdr0dMXq74pcp/W+xlKdoXt8v5SnBndprSeWA5iJDcGs2
         g/tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597555; x=1798202355;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rPrqN3RHWlAxjZghtISqkha42zCIbNx0WmvIznMMFQw=;
        b=YwB6igXAaN6PqmWex6ON/Mt2nyD3vhQeeKCIZcWA5DVRVkYsuwKoH9Swuigqywani6
         x3TZ7a1VcK+wFVfe9NE6PiUrZOKUXmu487Mw/FX+QYruXw7j/mIlRuvgFeqX1rz+niad
         J2hFebuf8uGBCqfpAm3OxbiB7xtDE+C5KCpuHxfgwyFcOgIF15RStet5fzVtdwjgARGW
         lOBjEwBN3tJKlQAAbRtx+P14og6dynXIqIh9ZSbff3Tt4OOWBPST0VFf3EaXiqxKdTsx
         F0M06vzJEOwFRIiHiXRBVI/iMo+7fYO2qOzebxHnmBdcnGrarVePkVdU+oGaZ8C23o6q
         b5nA==
X-Forwarded-Encrypted: i=1; AL+hErFGygH+36XqhD+y86m8LHQBkXxXmCqe/N1yqS1nUxLToLPMiVONBMnoUixL0sG8XS7Sxo3KSDtuJA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFUTQ9IcgdGpJXiogxXnOqBRSrweuYHxvrvfd8oXfJgm8ILEhHb
	1w0U9DFQt8XgP5uGWc07CcYZ439+gQDlrh5g1M8n/XZgTs1MAH4temICskrpwX0KmDKA+XVvcRX
	fTbGxQB3duUfoqwSaCw7jWGNG2WCvL6szfOJ8NgiJs8jCrR96yyMoydfY4ZuBRA==
X-Gm-Gg: AZFdTZdBMj4K59Kzrix3uwCY+6pxPxv0KK5bmWsPgZ83MYHMZZUa0EKztcew3zBAzt6
	8V1j+uqL5XWiqUxVvViUpoyxU8+RCTtU3XCWyq0LJ/wD96tYpz2GtCc8QFT+oQ9x7i1MR7Jcya6
	7kr+2/KK/TFWWA2ubl5wcQV6EnTMYa6Uv1CEyNYxYbstzRIDRjZVroP+hnaJGOLt01VhYy8g6vi
	VUF/+r3ONwuoB9AZg8X6Z913mvP20++C7hhWk/igP2hWEIPhjM8kpahsSeniZ9VrcSgv7eLtDIn
	NLj55eevjdUKZy31alkqtRLMuMw9m44YEYsKpqf6GLsKGscHrB2gg3lgqxCBLx8BBOQRxmLKPy/
	YYmpusac8t5HBk3jBE33Wy7a8yEDSBERcebpP5sZQDIXpEX0IuxU0EKiui0uRoy+LMEmCLnHqFM
	eGdWxyK18xNZ0Um2zRRSlmiiZ6eq9HtQIRKj4tkNWkQKKC38Yd8NfXGYd1JJtW52LTk3He771xb
	jo=
X-Received: by 2002:a17:903:32c8:b0:2f1:751e:906a with SMTP id d9443c01a7336-2f548c78c09mr43845195ad.27.1797597555045;
        Fri, 18 Dec 2026 04:39:15 -0800 (PST)
X-Received: by 2002:a17:903:32c8:b0:2f1:751e:906a with SMTP id d9443c01a7336-2f548c78c09mr43844875ad.27.1797597554498;
        Fri, 18 Dec 2026 04:39:14 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f53583882dsm55746325ad.2.2026.12.18.04.39.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:39:14 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:08:48 +0530
Subject: [PATCH v5 1/3] cpufreq: fix policy max not returning to non-boost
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
Message-Id: <20261218-schedutil-boost-frequency-handling-v5-1-9724fe992c7d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597543; l=3407;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=yV/atr/xHjHdkwfO67a2ndcTgBtDdOmSJdSwlZstYpE=;
 b=MT0gI2opqNVddJ5HKwoyFNH9cJNYz9D6ZVeYwX/lrQqngclYZ9vNFY72Ur80sPFURpu4SzD4h
 ukIDoqo1U9eDfMxQcD7tpFv0To4/Wu1tEpMUHSep/9Dq6bbX6X9aOHB
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b252974 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=7SAoR_cSDVFfrbRn_5AA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: x_IjVI69YwdSfBXIOKKx84U4bU03a-q0
X-Proofpoint-ORIG-GUID: x_IjVI69YwdSfBXIOKKx84U4bU03a-q0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX4D3H4NmTE72r
 oWFjs5uI/yQi57LH7WEEFzN+LfwlJBSEbpV0VVRSy4muVqVSsImmfixJ112WilG24vOXKYf5yW2
 t8esX6gj0L6f+1YFzRMuRp8fnAqkIm6g78qtt29CbWlTbmo0yF5F4XMMFdhHP0RtaTe8lsJcyfb
 71aJVCvEovtWZRi2nwFygbHMmm+VdRSOfF0Jk/oCKyVq675mD7aZFzJlxWcGm6WkVl5y8dO4vXK
 bMNIoNaW5aubkk5DJShezBsrlbR6FPjRJY5yPZ1i0hJNPSM480YxP3BHGxu2LVk7B6e6XuN8wdS
 fFNgPL29imWvCo/H7wXFheZ5x18SLUlesYqsxQ4/6yBjN6o8ykjrlT+SaqDSlaXmAGM5kesdwmM
 jQh6b69s3XXjJ/Y/vw/dctfOoTo49WR2tNEXgKkE/3KOxxUJGXq19NsTzAGJIRDrp1FBuY8Asv4
 9i5p78dRypjtbKo5R0w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX1H4NwAX/DCiA
 KqnPEe4IgaELpI1VoD0NhmrQ7e8/EzM1lel1NaFvFSmp1YuEatowe/ejMg0zRjsBIysN0/c63lv
 idlYSZVTmsIdME3gM04hLOwPxx/HtyU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180050

Commit 538b0188da46 ("cpufreq: ACPI: Set cpuinfo.max_freq directly if
max boost is known") introduced a guard for cpuinfo max updates to only
increase, to preserve driver-set values above the freq table maximum.
Later commit db80ad776cd2 ("cpufreq: Remove driver default policy->min/max
init") dropped the 'policy->max = max_freq' assignment from
cpufreq_frequency_table_cpuinfo, leaving that one-way-guard to be the only
path for cpuinfo max and consequently policy max to be updated, causing
both values to be stuck at boost frequency even when boost is disabled.

Add a forced update argument to cpufreq_frequency_table_cpuinfo() and
use it when changing the software boost state. This allows
cpuinfo.max_freq to decrease to the highest non-boost table frequency
when boost is disabled. Keep the existing guard during frequency table
validation to preserve driver-provided maximum frequencies.

Fixes: db80ad776cd2 ("cpufreq: Remove driver default policy->min/max init")
Suggested-by: Viresh Kumar <viresh.kumar@linaro.org>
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

