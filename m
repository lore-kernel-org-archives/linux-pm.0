Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597551;
	b=tqPH3kvryt+UUaMGimy8kabvCPYN76qyp2NW4HCUdS+ir4mBX4L/oJ5JYHUVUEthWqhb
	 DXNJt+Nm46ympRXqM3HqRWAgDhLUrvCyoZNHFr/hHxuzLAlVDp7O8z09Nz2B7LrIo+vcj
	 LwxdEl+Uq6yr2gSislg2qV/njEGJcVDpYz3ScwSPVg2+rlVp6Kq02BBrKW+w33sPW9fOY
	 3M/h49kv6Wvfdy4szOZisNFJ4gtlqy10VcwT+AuMHJBzotItQ8buR2oE8aqnjVeeWN8AL
	 dsJr1zSdhyQcHaGT0Z0o76PzR9ukzusbFGI5Ono4Aq0i24qYRn9Y7MN+MAzq7xImPFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OIqdVn0sVWrb7N6BCewT37dw1GA56nqZXDVw+gGv/b4=;
	b=MdwUh8ynCtGQHup9Iyvr4CDdaZFp5BA7AJWVqAQrvgQbyi0rC/BHE2pn81XdCQAaVqBi
	 9q9/jZnlMcOpQdjIYahTYWqU0jRJrUZ7TQPBrdGWqs0tqhddaoHLJzRxlwULll5BGpXgg
	 Jg4c8WG8CTvoc+uxosDjHx3k0pl/RAdegISZoijUjw6Jdr4bYcPrHuXPfC6XD+CaXpstO
	 LgB9CkqK5MxuedSzubRsazoHXIuBsIAoHpAj99+Uez68tc1/1tCzdYYV9wg0gkoIi5eAd
	 Vb5FsvR55QAJumOtZcL6mjSF7FvIu25sNy8WOvPgIOCGIjT6bf1TkxELCjrZCaZwE5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I38yHPWF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OiAhbwcr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF987606A6AC
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 12:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF987606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I38yHPWF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OiAhbwcr
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfkm9471424
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 12:39:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=OIqdVn0sVWrb7N6BCewT37
	dw1GA56nqZXDVw+gGv/b4=; b=I38yHPWFtG2thH0JsB+OVa8V/YobItvNqwJ1Zc
	IiEKa7lOWJCmrWat1LUqJub4pjohe1M2/lFkufJBtXaER/SFKn8wbDcVcEntPFou
	L1UEvMkscYjuGUQp1AZFgWUEbJEiV8ZYUqOnsEV5HGzet2vyqZvEFDEtpi778g86
	P10vUfUu3GV1vXr52ZUJArb8xDz8p6L3barFSO9q7mDk2Ybn34gCVwegVDcc8M+u
	PSCBilp6wm4t4vjdtKlaoq6jKPa0FA2qT1QoP/jltpXSGc9KuhjsJCKCndMyUHI0
	EQdp2BasABcTPztQK4GnthQG2GeRleVi0VK0rf33F25Lw1vQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpa06x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 12:39:10 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f398eed127so32127555ad.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 04:39:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597549; x=1798202349; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OIqdVn0sVWrb7N6BCewT37dw1GA56nqZXDVw+gGv/b4=;
        b=OiAhbwcrZdLDSFH59PI+H2o5jY1hr20EMqEOroILP9zB5dLJIX5GQgyLUt2f9KdlOl
         EmjooQr2kAS4xgxqL062Mim54YDAhmde9zhLM5HFlKpivbZqWF3HXGLOJPUXJxo4Xs9f
         Q//cmPbzAAnqKw6fBYbaxb2DcJ6WO5Z8OmT4Q16xsVOV4orZnj0be6uj1mMuDkg6wC1r
         nC2/ITQsLJmUmiHVl+1PvCFVbdeK9OgSzf7vdfTAU78PjI/+I8khIyivNP1gznjv4t7+
         UdoT/DUsHx8YrZnIw6usoxMguEMUYe9ZDnO//U4EN0XgPLLP4RKDDX2ZpecXelhyJuVN
         iIYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597549; x=1798202349;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OIqdVn0sVWrb7N6BCewT37dw1GA56nqZXDVw+gGv/b4=;
        b=EYIgYt4P9l1xLrvZzvpHDPYlmF4YxdDPMUqWbp2rizfITWTOo/1TmJts8FguHozh/O
         +k3CQ5slL7NH4cgjlw1INBUtcQUy0L6yiplVHxfVyWk1wHB0TISKcJFBUj676xioA0oX
         R+cx2uMElc9dP4fm23sQSLfDsC6ZV1BtkbrhX3C18dgRcesCFvx8+4J5DdPY9YwhFBy3
         hj6pYeZwbakll0mLoeshrYa4AvS27B7sjqPT9vxywDoUxnlFjbdPFni9hk0uOXALFCzW
         hxJeNtBtVNOjCquPVJlXA7lxdaF/woR4Zc1e7CDROjw708B7g783OPQ0/LySxHTzvpnV
         jyeQ==
X-Forwarded-Encrypted: i=1; AL+hErHMjxbehDQ1qj/EDw2RS+j0omA07agLv07zKutsZsLi2m5v0uUbOFykCsFX/DeUuP3WwOSUZ38n/g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFXN2ETAUbhmMI/MAwz4PqxxbFWPc8K5abJqV0EYWjNjU4dWTsK
	RoAQHvUD4//rU0nBxPlxq5HnNidlboSw3OVAuAloyaBgM16H2OPH+JZ5NaESzGKwrEXd52s0aje
	2SnNKo6AFqqlKrhVSDp8IO6CNEmGHSRl3FUG6BzTHV1pFMs2pCah3dFKRm8IyCQ==
X-Gm-Gg: AZFdTZe5upV+ZhmzEMwyBLTIpjg4se1cbWSuWsASq/dzmQYsoRvdY1f2Pwz4lY1HB6R
	GKKYwjTPQ36XzTXE10QT0vKm6cA7icYhdyYJCxe86qY5/vBtTvzEIpY/YURWqbXQuJa0DGVlWZA
	V1AtHujJZ2rqQMBK/Dse18ebRRyju34B2RSZSHLSyFHVq9sCdxuDFqe96YRpsMTPdGtIGFdZS0J
	8bsTEu8x5Dm6m3k6sRnFCOOtnrxxUQ9HwO0W/WCkDPy3y+cVJKYA1QE3U/iBx0Y1ca/Lw1K3JYL
	JU+ACkDuU1VA/nqPymGD0LD687RER0I2trMv0ypb4FTzuoahQL+zGPueBgz++WRVi1HTfxFs5wj
	fsgtlV+TAOkfpreI6uIQ3JLpijbpgCrFBoNium/a7SMCUxEfdP+rvq1/gfHt93Z8VMg2rayShPl
	9dIM8lNfY/gjw0R0ZZLlvchNGFk5WXtf6/cOCKU19B/zt59xlMAPSZ7zT/vMz7l7QbmwbqCU+ph
	Lk=
X-Received: by 2002:a17:902:e5ca:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f548caa25amr52440405ad.19.1797597549283;
        Fri, 18 Dec 2026 04:39:09 -0800 (PST)
X-Received: by 2002:a17:902:e5ca:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f548caa25amr52439985ad.19.1797597548723;
        Fri, 18 Dec 2026 04:39:08 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f53583882dsm55746325ad.2.2026.12.18.04.39.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:39:08 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Subject: [PATCH v5 0/3] sched/cpufreq: fix schedutil's boost frequency
 handling
Date: Fri, 18 Dec 2026 18:08:47 +0530
Message-Id: <20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFcpJWsC/43OwYrDIBQF0F8prmvRpzHa1fzHMAujL40ljVNNw
 pSSfx/TwjCLFrJ5cOFy7ruTjClgJsfdnSScQw5xKKHa74jr7HBCGnzJBBgoppmk2XXopzH0tIk
 xj7RNeJ1wcDda6r4Pw4lqVE0LQtdWWlKg74Rt+HmMfH49c56aM7pxlddGF/IY0+3xxQxr7zlom
 N4yOANlFCrBwdZcKGM+Ys6H62R7Fy+XQzlk3Z3FPxnMJlkUWWmPXBlptKvfyPJP5sCrTbIssua
 Vl6pBlKx9IS/L8guc8l4KoQEAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597543; l=5478;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=eSSQ5U0fe/xH4twmphrGCGvh9xQLp/HCPvI8R+wULik=;
 b=zRihMQ0Anb4GA3zc4kLHh2YmWE0lpJTmHUW/6DSCLbN3bZOG+/zDfN/FpzeWZD+CCNBCWLsWx
 tEWyrxM4GtXDB+/3Bkhw/Rluis06/OwJM5F32NuiREJMEHQH68tpsZO
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX/zt/yn+7gmVU
 ewRgugm8nlNkCj1/1UoLe4Z9dp90EUPWma9dP9nyegTpxEAj+FDYJgdJNGccgX+OtbEnuGumnAE
 kH3BCj/x/vnupOE7Y9FaqFOzIruwKr4=
X-Proofpoint-GUID: WMH011kSoUIlk4xxmwV1-dUvA9BFZBnS
X-Proofpoint-ORIG-GUID: WMH011kSoUIlk4xxmwV1-dUvA9BFZBnS
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b25296e cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QhoCeQnZDXGtS9NigNMA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXzb1eOpRPfVJz
 mu6P/CCvdmn6hPd9Tx1n0WTab1O8rypMVuYywQjSTq0kSvDroSP57QnMGbZ+Zfzrrt5uubnd/0F
 1h8TM/RTIotwACZy2atLCfBmSWsEjzYJs/0nDPGmcDuaom1eY6jrJwN2X1Ki8KOTwk0o6z+IcMe
 ++yrsE7M3kI3bRNmioADmXHo6vIRFiZTGjhrLc/SAADGkB9EuVZTgSjsfsPVmnVZf9F/02rspcD
 XMsYCsOilKruCWzx+0/S9eK8HiCHuVsoPLxaI+h5CkuT4AS6XvKuNm6rh7ax09cUcMuPh6WEM4a
 SQWoqTkT0wa/GD0hTOMxe6ONF7ZR+8YoteVmULzb7AR+/dsLVEZ57bgckOl6aSOo9Aj/PQ2UTWA
 Lpi7/GxO0Eq+30uQOp7D7oyn9l81PeYqKVL3LNITUbqG0xuHczxsnaBLrjup+IF090Bi9uq+Upk
 1GdUu5MJ7JL1ORYSUlQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

Schedutil's ability to reach boost frequencies depends on the policy
maximum, which caps the target frequency, and the per-CPU capacity
frequency reference, which anchors the utilization-to-frequency mapping.
CPU capacity normalization must also be reflected in cpufreq pressure.

This series addresses three related issues:

1. Disabling boost can leave the policy maximum at the boost ceiling.
   Allow the maximum to return to the non-boost limit when boost is
   disabled. This issue affects cpufreq generally, not just schedutil.

2. When boost is disabled at policy creation, the capacity frequency
   reference can reflect only the non-boost maximum. Base the reference
   on the highest available frequency regardless of boost state so that
   schedutil can reach boost frequencies when boost is enabled later.

3. On DT systems, policies initialized before final CPU capacity
   normalization can retain pressure calculated with the old capacities.
   Refresh cpufreq pressure after normalization to reflect the final
   CPU capacities.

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
\# cat policy6/cpuinfo_max_freq
4723200

\# echo 1 > boost
\# cat policy6/stats/time_in_state
355200 36958
4454400 650
4588800 0
4723200 0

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
\# cat policy6/cpuinfo_max_freq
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

Changes in v5:
  - drop the frequency limit tracking entirely and instead add a 'forced' arg to
    cpufreq_frequency_table_cpuinfo to fix the issue of boost disable not bringing
    down the freq
  - patch 2/3 now uses a function to find the table max again, but with simpler
    implementation (thanks Zhongqiu).
  - Link to v4: https://lore.kernel.org/r/20261215-schedutil-boost-frequency-handling-v4-0-815d46bee40f@oss.qualcomm.com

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
 drivers/cpufreq/cpufreq.c    | 26 +++++++++++++++++++++++++-
 drivers/cpufreq/freq_table.c |  6 +++---
 include/linux/cpufreq.h      | 17 ++++++++++++++++-
 4 files changed, 53 insertions(+), 6 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20260804-schedutil-boost-frequency-handling-8e6bf2387a4a

Best regards,
-- 
Ananthu C V <ananthu.cv@oss.qualcomm.com>

