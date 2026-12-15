Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324097;
	b=rDP71gVXyOp8EfBCmieiS6aRSS6OB1dtycNBvR1SI/8ETLlXcMVV7M9RPUmOeL7fCmI2
	 5GgC8QdfelSnHKl4543WQQCGeubBTj4roXWb0YwyyhGVvdgmt6VReVOZAUs5P9qVM2kXX
	 gsodWzeKJZbOnwX//sbMBKJE1Z8rCS0VT5pi/qQSwojHGEtF7uYqFP2UczATULmuHb9p+
	 a6gw6vAt1VDca5+Fdb5FzhX1U3iS2KhSvp5RhoTGy+4W4VjOlfYOAa0jgNgUh6pUQm48Q
	 n1q95Au95Jl/WqtrEN1yrv1hhv93GEBOONcI5otcW8extTgQl8EQFkf4iRLlEy3MCMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dtaUiXFvh0SeeSCgJf5ZYbebVS/hwsDcUaRG+TlY0Uw=;
	b=37adKwp4P/rnHBf/CUU358mERZWlWutfDuTVy+dNCRB/6pTgipN/tC/GCfhYKBbIxaSO
	 4Bx1dxx2ONZUhjoowqcaVflGTv/9O80XMp+n5fskq7wq6SsJ3dwfXhPeUnZdt70rgSUIn
	 /RebgPFwp1hJdya3ZhaW5Gl4KRUzWv8Z3RTo7zHC7TmOeQ4stmgHUWYYXInHVZsyL6V1W
	 iG7cHeTCiU/jeRC8w/+qppagzPbmk6S1fpOPsqQGGVa5DNrAVwtNcFF/Mv2jfcIRX9Vae
	 Vmyicjh0ghdu+x+PY9xuOuhhg97uwCmYu42V9pJHd1+l4NclndkRzIuI52SxIrVf8LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gw9ahohO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FIbt7eKm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269E1606A324
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 269E1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gw9ahohO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FIbt7eKm
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53KNH144823
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:41:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dtaUiXFvh0SeeSCgJf5ZYbebVS/hwsDcUaRG+TlY0Uw=; b=Gw9ahohOhBtQD+AH
	pKNzJL1HvUQ+6cKLNC6XFBM4qYr00lEp2oLYH6HD9xh2vsDTYuuQnRbL599NCUyd
	aAm4CEKyFACoJVvrXTYkXWhN/Pj3hZOXiHN9Pl2OpRuBTRQMF/fdUWNvv5YwUjfm
	70UCzTS+X6/SmZ9SQ0oUfNyQaYdvLg4Bmm/IlV3nmxQGaiD2MCDfTRohFGKEA0h/
	J2+tndmnlWimJAPUY00D42/7vNpjinv9La0BfYIm349LfFGphD7MyGG9nqLL/6sI
	bbo9wN6vnJq0DtPfnNFY2hG8fBM/5fuNWqQV3v/NKFodVI4bWfINJKpa/eU0mBA0
	xT0mEg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mgt6g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:41:35 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0ac2d8225so5981835ad.3
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 00:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324095; x=1797928895; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dtaUiXFvh0SeeSCgJf5ZYbebVS/hwsDcUaRG+TlY0Uw=;
        b=FIbt7eKmmTgXWz5dwO6CsAmQMsTpebVBtkp+QBejRQSh1MnfY6IC5c7+sWNn8ZBrcJ
         uJtDh6i5MUAkm3aQbAxov44ZbTCqds123aKDLP5b5XjjOiLUF7GQGQSVdIe2y20S/0Bj
         cTREDaHL7ZUHVFFSix625TdXgu1wf4z+jqRxWRbtM7fkdyax/lcDQcivs08JTPisjlYy
         RRx90vfwje0SZz8WsNM/85NIQBCTYg0RGr9L/VyjAsD5hLeQmeEf+fajDW3gUbxknsH/
         cWX1wH2AaRzOfeP9GWwxnq6aIlTw/EEi37F0Y9mcJlJQBBmDsjbr3kTGozzOPeFA/z6v
         7QZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324095; x=1797928895;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dtaUiXFvh0SeeSCgJf5ZYbebVS/hwsDcUaRG+TlY0Uw=;
        b=upKXv7k6xFLtSuWelLBoDfzXU2L0kuM4MAGG2qRw0EDZcwMlAqZZa6Z7xni4K04UXn
         MODAV0bNtmIJpPxstZDlDf7wnHVw5AjPkg+mYfLqVQ22uL2ovA2Plz+jwb+x6XfXHKzL
         /qxD/81k6zJccKiTevKSOBXR22RGTgagvvycohoZqMzGXp0AZTgZ/6y75tN4F955OlJv
         osSTBvCwkrfkJhdoLDh4icZeZio7FlQqNz8cJwzVyO0Kq/FJLzn843rjZdwmuNQldeXz
         XvoRlLh0I8A8tOs0uB8oExa0edvXIvlkU6zu1u9V3Z+KbIlVE6fQYdTEagLSmruE6edp
         u3PQ==
X-Forwarded-Encrypted: i=1; AL+hErGl/GLuqsEmh1H3nzK7hPGKxy6LGDj4WLs5jA5zglLYErZ+mlzmRDMB6luRcVOOpL3VknVWOz1YfQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFY9rY4j7QbUuHaAhJooCsrlaiwBuN+33yMggGJ34YsnxrsGxyx
	x5MYZPUvz239ccRnTRtIiQrkVU3KkEKoXJRxHxt/FN0lniGP132+7Fk/nJDtlIjGwsxPlVnXgwn
	6KTnfCtsvY688PYQAHgnnGjhBDIpqx1seDWmk1bRaL6gQBD/J2+b0t/69naesIMLSOUswoQ==
X-Gm-Gg: AZFdTZcKWEBNqzHBSnFAgWKihZHeHRuat9kH+zosQ3Ckbl6ZmQrngt3dTIT9ub4MIP8
	hn3geGZ+PPxHDJ1LiEU58X2JvOneZhnZBhOYBJswhVnuSbSxRd9kZnDFCChtsqq/+9FU1zGbt9O
	GgO0k57LiPTSyL3aB3+LSNlA5wOuZ1CNESUFlb8/2g+UP00g/HV93wefB4JIr2+hYrgi0+asYD7
	Bptjohp1O2j61XEr6qW7pTbZCjU2uU76B39renh6JaxVt5GD9ls3giXVsJCPEx+wFkwtPbL8dvO
	9yKytYFC4BP/RZhPDxo0qvDAlyxER3gNKfjLC9j7hhUcsMGeIt0X4dVppIovgo2xRd/vOOMZmrW
	F9OJArgrbsXyfImmX/uft9Mo22D4E6qrykLpPpyBYGxXyNx4Kj3WPgckBarmhve0T+lJC0RnNfX
	UzkYlXHcqiVFkAy/lx0CoskeW8queS+edwpqpeftHlWYNfpTFx72OiXU/Adkp5ZlxH
X-Received: by 2002:a17:903:2443:b0:2e9:9263:a6b with SMTP id d9443c01a7336-2f4a93dfd5bmr74788185ad.40.1797324094640;
        Tue, 15 Dec 2026 00:41:34 -0800 (PST)
X-Received: by 2002:a17:903:2443:b0:2e9:9263:a6b with SMTP id d9443c01a7336-2f4a93dfd5bmr74787895ad.40.1797324094042;
        Tue, 15 Dec 2026 00:41:34 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b3c8sm13356525ad.42.2026.12.15.00.41.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:41:33 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:11:05 +0530
Subject: [PATCH v4 2/3] arch_topology: seed capacity_freq_ref with highest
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
Message-Id: <20261215-schedutil-boost-frequency-handling-v4-2-815d46bee40f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797324078; l=1487;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=feVDezC3LqAHGcy9z92MUsWZLy9FIFWn9MLyTYvp1Jg=;
 b=Gz33laPFXSDBSLN6LkgK86541+Y/fxI+LIwOEd+MfW9EtGR7wg2Y75qvO/850S8YA9fbcotyH
 Lc13B5+B91AC7TP2B1fFpFguVmP5rotinOtIsoKS30hBiic4ciiR+pF
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-GUID: hC3kQhQ452kbl8KaQ_5wbYS97N7BEGXL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX9HDaUEiaF4wk
 6meUMTknFj/wNZ80zP9THImkJZKYaPlzEMYjex1dSRpqX5g3XZTPsbj80oZBqgIvQBEKanLWvZj
 KXQ8DhYur9FJWu4TfFCR5QEE8MHPjaBQqOVYEzFc9X8YAMMh6lYo5moMriHign6pT6q5arm5JXC
 gvVmj0wwd/JUEQ4amNXBgQk3ZcTZuKBpoo5MmR2crQjj8ZLRLx/eIzomeOjssmr4Lj8pgu2OYzf
 Y8ylWq/Jo8DY8nBceI1jOM/wull0lMZ9rVE9PKzTOTtJiN5FZVHjQY5RbEEOkyK6qZNTD5F9/h8
 BoPnWVJaVmTMoM9asS534cO6gURVGGKsd+G4QkMstQDR5VjWP062kjUj+1KPb+XXzFl+SU+su2a
 CVB5LKYhtsmPDbgQrDaRaFgSlNtCgLTNjoZIkoDBGQA3YE4T3InR9LiY6qY5Dq3djDFx2sZSMMY
 G9usQAq1+Ydtbj/VPKQ==
X-Proofpoint-ORIG-GUID: hC3kQhQ452kbl8KaQ_5wbYS97N7BEGXL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX+TEDHoKbRl2d
 6WjoXjaw4WYzNjLsWQx+lcRrBSLqFxj6dITNHRxcijN6+2LgOLl+FKsc0qSE2yLtW6rtNbW/szd
 rcNuu56BRgqCECMabem0vHCqfNU9jYs=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b20fd40 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=eDbQmpGUsTtsbVbJnUAA:9 a=QEXdDO2ut3YA:10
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

Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
---
 drivers/base/arch_topology.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
index e51fc9f5e976..f3f455b656b3 100644
--- a/drivers/base/arch_topology.c
+++ b/drivers/base/arch_topology.c
@@ -402,7 +402,8 @@ init_cpu_capacity_callback(struct notifier_block *nb,
 	cpumask_andnot(cpus_to_visit, cpus_to_visit, policy->related_cpus);
 
 	for_each_cpu(cpu, policy->related_cpus) {
-		per_cpu(capacity_freq_ref, cpu) = policy->cpuinfo.max_freq;
+		per_cpu(capacity_freq_ref, cpu) = max(policy->cpuinfo.max_freq,
+						      policy->cpuinfo.max_boost_freq);
 		freq_inv_set_max_ratio(cpu,
 				       per_cpu(capacity_freq_ref, cpu) * HZ_PER_KHZ);
 	}

-- 
2.43.0

