Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324086;
	b=bU21TubA/YKuLmChkXY+T8OijnksoxZQwO6jqbPXoefg0nUuVYNRBZq0Z+5LvWtPTZzQ
	 vcu0xZjSmjAsO6ExAmNg5Aok6CI2uSb2UCRqJzp7jFG4NQOx/4/CGGOxczRPbpoWdp4YL
	 Z4LyZis9+SV2kvJSn0j2KQTCzZa/j1UO3Qncz6EWdu7eSzADHXVpe5LdNnnC9/9nhl2ih
	 ovJ2M8aXz+VBKr8TgAinJSf3i7E6YueZ8FxjhoBbFShiTt1/qtNXhFhNiqv4doBrA9Z+p
	 msqMUXqfOVw6tA/naQP6DduOjyehrXAErkWgiVHizCM77aQCIGF5zeZSh5ePCxaKKCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324086;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hpkBUBVruby7s6DJESuenSHcaaA949UvYQ/mCspsj7U=;
	b=C4iH4yx9rvAE2hZjqLsJmNEmTQlVAUvYejr2ZDJsWBrzMb40cQsUMQbXi1WIRqc77JUI
	 CPRDcaFBmcrNYpP4cOBe3U+1QRM/+l8oIilV8I7Q4RHImst3R45eoHYjKIjnBPPCcnyWf
	 D6A81AJ4Ayj2gXj0ZAXb2Cpk1K2gXmn9Bdbnu1RcE7rm9kyxuhxpArKnFDavByk/ldhxq
	 Z7e6N5VuV5Iqjp4F2LgvMplgm6iatGxD53KtmT/j1Ojpi0pBrMALIjiC9DGYkbWNFtBZa
	 gQIVcqeM6IhcmPsJseVeaN/miEzeuqfRB7Aa8dslGyrGYI43l6exD8SXfwV9cNxN4tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pXFMw18F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RXVuXoUF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365F9606A327
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 365F9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pXFMw18F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RXVuXoUF
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GehX726350
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:41:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=hpkBUBVruby7s6DJESuenS
	HcaaA949UvYQ/mCspsj7U=; b=pXFMw18Fed3QirA9T2elx0kl4EO+8AJjMt5H7n
	Djdtp44pgHGpppXbbVsWAtyIHBaTkfa+WM8DVZt++qBrbhtetXLgGkr+ScMXPDxn
	z0884iWvKfRE8x+mv9CYt0Q9NZucFgXGPosbqV1a4xDR180Nhs/5JhuR+5ZhnbIX
	yp5LV24XyALg4ne7kvekoXtsI4Di+CDO8oynd6K8SXkg2xkglh1mU8AJ/KAp9ZkU
	Rh3RnG48vKxhSYWOQrI6MgGQW7P/vz61tlnTwo7Q3AbOBIFdsQkjnoBGkPey6ctI
	JClB30INQ5q7rVjkIQPpT1x1W14mAmcbIZz9UyM+ZKAo8FQw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhsn7k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:41:24 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f398eed127so8101895ad.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 00:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324084; x=1797928884; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hpkBUBVruby7s6DJESuenSHcaaA949UvYQ/mCspsj7U=;
        b=RXVuXoUFdNvOh7Hp1KUYHQ5n9Nqei62fxq+MjI/2idmQlIc+nqSCLTh2zRlGatQveI
         CZBUpurHlKNVfINzFtGGpcb5bb+AM8vIesA3jaVyGaKaBdALoWfU3wcAPUEAlTSe6d9v
         wJUE6dz4unWRAG3bWOxLiq3oqFvEqEASnJ2R8S3eZ2ZQHmm+RJr3hHVn59eAMtmJkA2Y
         gNmTScSy+XgNm55gNjGWMm3wiC7oBetLsCOHUqlUi8W6lzBm8Zxq8gb9/VvDCDWzAPpD
         tq3KHK4iqVdYw9ZoC7SWcYyhfo4ii42Ki8jbjUo5IF/OWhGeJo5V37KFeuaX6AaXth3H
         1cxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324084; x=1797928884;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hpkBUBVruby7s6DJESuenSHcaaA949UvYQ/mCspsj7U=;
        b=Fmt73D54wgVDLusAOy3nacW1+70VMPSTwEJCluldb8rqZIJ56Os941Bi2khMvcgDiI
         9dd26CrASntBdUK3rjpLIdQNj4bcYuRK1lTzJunVTaH5n1qseun/P3M3h507s+RXlbzA
         ZHGwbNZrKdG5k25ncKPGHhHbVrR4ThFfZR9Du9pv3CqvjMFir8bIYxiYOh+wLTJmXYj3
         zZrEcKFcVSPX7m9jgEqtnq5w2cKTCB1+e44xanHKmyoCDnVqllRC/qLojTYsBncDM8LA
         suOcX6l3WWCeNZNLKhH+1wtLxJWkB7f3C6hqR1Bf2gECf1z8/RtByvxqln/B/UriOx8G
         k9PA==
X-Forwarded-Encrypted: i=1; AL+hErEzuHhia43vb057ivOTucrfXSI3iNkhui3JkWeoehms6jPZ+jfzlJwupEi5g6DpLvD7pqXRqRVbCg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9soTJkm57D0CAQf+liksqrmkstEa+YrNkd81gpWOyrTgF8QySG
	T3E9plmLtxCdDQfWLbf0WdOXitNZzMdYUSGj4fuCtZ//t5QvqAMxIYTWBmVTqZCwOdH5mLPszrl
	RVon6Z8pHbhNQPiQrXeR6KnvIU8DTIzLCUOEcrPGM918l1ob5FqZrjKoEw2a5LjQVV3AoPw==
X-Gm-Gg: AZFdTZfiesZXKyDI9cVNIMnoDfiqFRbtQ4qd+wch/NEwCA5RLyxtEkTPAogwvvI5omv
	/8EJLYHNpxq/05CmWaZVTLbXsskRZpXiquNN8jBYQl9hUF5+HNbEJz9XeO/6wRcfvtHDg5fHbPl
	ZtlHGz9J/9sp4pZX2MlPgt3tAyzj9we1+R6ZPMT76tEUDQfIHfY6SaMI5aDY0GQohk3CgXhPHkO
	z8Gkt185FJWe9Dqhv5A+UzrcXI75/Qwc6BPqait+2okEpS/ZKKcd2cOMoI5wm6h0iylgvhNEMvB
	QplyBmcBc8Heusd1C20Jh9CHDrLz0ViperF6tXHmgO8WDM2jfJCk4hGEGhEV9R3LVmwbxMcq1j6
	M+IaHceUUjyUV14RGyeFFjIFSMnhRY2VlU/VhEXZK9WNJOn9nd2LIY/j5Ehc4v3+8EJa+4S8jxG
	dmsAlsUJc7r7bOBLbLNNYdRLui+JzUxONIolLPCqW/1XywlgZAF2Kmtqy/GLk12pTd
X-Received: by 2002:a17:903:245:b0:2e6:1c21:158d with SMTP id d9443c01a7336-2f4a93e261cmr80119755ad.50.1797324083824;
        Tue, 15 Dec 2026 00:41:23 -0800 (PST)
X-Received: by 2002:a17:903:245:b0:2e6:1c21:158d with SMTP id d9443c01a7336-2f4a93e261cmr80119425ad.50.1797324083232;
        Tue, 15 Dec 2026 00:41:23 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b3c8sm13356525ad.42.2026.12.15.00.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:41:22 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Subject: [PATCH v4 0/3] sched/cpufreq: fix schedutil's boost frequency
 handling
Date: Tue, 15 Dec 2026 14:11:03 +0530
Message-Id: <20261215-schedutil-boost-frequency-handling-v4-0-815d46bee40f@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAB/9IGsC/42OQQ6CMBBFr0K6tqS0WFpX3sO4KGWQGqDaAaIh3
 N0CGxcu3Ezykp/3ZiYIwQGSUzKTAJND5/sI+SEhtjH9DairIhPOuGSK5RRtA9U4uJaW3uNA6wD
 PEXr7pnFeta6/UQWyrLlQhckNiaJHgNq9tsjlujOO5R3ssJrXReNw8OG9fTHxdbcHNVP/BCdOG
 eVHkXFTZEJqffaI6XM0rfVdl8ZD1u4kvsxc/2UW0SxVBZnUuVa2+GFeluUD7VLhOkcBAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797324078; l=5448;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=bBrfpA2toKlJtU0XowBJBMwPiiFPx1c5Y9oHZW3NpXc=;
 b=H4SPSHFxAFvFmu3Kow43/QL8K9CnQL8vpKu7z98xUQ6hDgB9YtnRjyupACgi4Fzh/PLu0E/1G
 timCKau3NitBUB6SbaXjVbU/lNMvlVcAn9CDe8ji6P9sJF62JJkVwuu
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX6TxboE5H+gXD
 PZScvnNljOe0Zk/kYwWBD9/7d3pkCZVtjw+G0dPtb++qLGsQ3vkxarJT5U4wCpX/gi3qYDTBTbV
 9/r5soFl49oywQKXfQGastwnGG2TkCdMd1MQHwYzU4CiAMTUHl0Tk3TjkmJLf7OZHIf/JiiSw/c
 jIbb2z0mD+lFb6dmvHNYJO2iPEC4Kb4fXwyy96UfgtgXLnsdApMBefq92g4OyeU2qCXDdj1s5Rj
 kgdOHnNym89gMbaKLURBtodEdGrCk6fkqQAxUG4guaQwX1wzd3hso1odtSA3WLFfLVI7hFggJSI
 utits01ZYxWavsXETkBQTldV1hf3JKzkeAOQjH+JFOTjdrantZ9fxBqIuDc/P/RFpwxCrR+3GgF
 RIU5mVvrlnlUznOfVNgk343INWmF8EEtZNgnUYx0omy23WueC0lfPh11BaV3EGvrJcPjqUnVfWS
 o17HF5DWaCqAepohuUg==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b20fd34 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QhoCeQnZDXGtS9NigNMA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: 0wmBC7QcyBHAPwuN6SfiaD59LXZdUn2b
X-Proofpoint-GUID: 0wmBC7QcyBHAPwuN6SfiaD59LXZdUn2b
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfXzY5aD6IFAX2R
 DPows8P1SxpGgC/f4iLPull/lskRdpV+3cZL+Nx30Y4vCg2DgOfklZRragWWFRdtoLlbyIVtjt5
 /vTrxe3sklIGlvjzBtR+sGinB/1dP14=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150034

Schedutil's ability to reach boost frequencies depends on the policy
maximum, which caps the target frequency, and the per-CPU capacity
frequency reference, which anchors the utilization-to-frequency mapping.
CPU capacity normalization must also be reflected in cpufreq pressure.

This series addresses three related issues:

1. Disabling boost can leave the policy maximum at the boost ceiling
   because cpuinfo.max_freq is only allowed to increase. Cache the
   highest non-boost and boost frequencies after each successful table
   validation, including policy reinitialization, and use these limits
   for the boost QoS request. Enabling boost uses the higher of the two
   limits; disabling it restores the non-boost limit. Preserve the
   cpuinfo.max_freq fallback when no boost entries are present and the
   boost ceiling for tables containing only boost entries. This is not
   a schedutil only issue.

2. When boost is disabled at policy creation, the capacity frequency
   reference can be seeded with only the non-boost maximum. Seed it with
   the higher of cpuinfo.max_freq and the cached max_boost_freq so that
   enabling boost later lets schedutil target boost frequencies.

3. On DT systems, policies initialized before final CPU capacity
   normalization can retain pressure calculated with the old capacities.
   Refresh cpufreq pressure for all active policies after normalization.

The current implementation (v4) falls back to the ideas in v2, with better
implementation details after discussions in v3.

Oleg Keri tested v2 and v3 on Lenovo Yoga Slim 7x Gen 11.
Felipe Infante de Castro tested v3 on Surface Laptop 7 15" (X1E-80-100).
Thanks to both for the Tested-by, these have not been picked up because
of the implementation changes.

Logs for the frequency fixes:

Before fix
----------
\# cd /sys/devices/system/cpu/cpufreq/
\# ls
boost  policy0  policy12  policy6
\# cat boost
0
\# cat policy6/scaling_max_freq
4454400
\# echo 1 > boost
\# cat policy6/scaling_max_freq
4723200
\# echo 0 > boost
\# cat policy6/scaling_max_freq
4723200

\# echo 1 > boost
\# cat policy6/stats/time_in_state
355200 36958
4454400 650
4588800 0
4723200 0
\#

After fix
---------
\# cd /sys/devices/system/cpu/cpufreq/
\# ls
boost  policy0  policy12  policy6
\# cat boost
0
\# cat policy6/scaling_max_freq
4454400
\# echo 1 > boost
\# cat policy6/scaling_max_freq
4723200
\# echo 0 > policy6/boost
\# cat policy6/scaling_max_freq
4454400

\# cat policy6/boost
0
\# cat policy6/stats/time_in_state
355200 40147
4454400 79
4588800 0
4723200 0
\# echo 1 > policy6/boost
\# cat policy6/stats/time_in_state
355200 44834
4454400 93
4588800 25
4723200 569

Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>

Changes in v4:
  - patch ordering is now changed - fix for freq not returning to non-boost is now
    patch 1 and self sustaining, and fix for boost freq not actually being used is
	patch 2, dependent on patch 1. There is a new patch 3 fixing pressure reflecting
	stale values. The broader idea is back to using v2 logic.
  - Track max_base_freq and max_boost_freq in cpufreq_frequency_table_init_limits()
    after each successful table validation, including reinitialization of an existing
	policy, and before QoS initialization for new policies.
  - Use new limits in policy_set_boost() and seed capacity_freq_ref
  - Add cpufreq_refresh_pressure_all() to refresh pressure for all active policies
    after final CPU capacity normalization on DT systems.
  - Link to v3: https://lore.kernel.org/r/20260929-schedutil-boost-frequency-handling-v3-0-68de169498c7@oss.qualcomm.com

Changes in v3:
  - dropped max_table_freq field and added cpuinfo_frequency_table_max function to retrieve max
    available freq instead
  - changed the condition in policy_set_boost for not relying in cpuinfo max_freq to be whether
    boost frequencies are available, instead of whether a freq table is present.
  - changed fixes tag for second patch to Fixes: db80ad776cd2 ("cpufreq: Remove driver default
    policy->min/max init") - thanks to Zhongqiu Han for the checks and suggestions
  - Link to v2: https://lore.kernel.org/r/20260908-schedutil-boost-frequency-handling-v2-0-25312a713699@oss.qualcomm.com

Changes in v2:
  - introduced max_table_freq/max_base_freq fields in cpufreq policy struct to use for seeding
    capacity freq ref and handle frequency switching during boost cycling.
  - does not try to update get_next_freq or drop the one way guard in cpufreq_frequency_table_cpuinfo
    anymore
  - Link to v1: https://lore.kernel.org/all/20260806044230.909961-1-sibi.sankar@oss.qualcomm.com/

---
Ananthu C V (3):
      cpufreq: fix policy max not returning to non-boost freq on boost disable
      arch_topology: seed capacity_freq_ref with highest available frequency
      cpufreq: Refresh pressure after CPU capacity normalization

 drivers/base/arch_topology.c | 10 +++++++++-
 drivers/cpufreq/cpufreq.c    | 38 +++++++++++++++++++++++++++++++++++++-
 drivers/cpufreq/freq_table.c | 20 ++++++++++++++++++++
 include/linux/cpufreq.h      |  5 +++++
 4 files changed, 71 insertions(+), 2 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20260804-schedutil-boost-frequency-handling-8e6bf2387a4a

Best regards,
-- 
Ananthu C V <ananthu.cv@oss.qualcomm.com>

