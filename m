Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103014;
	b=bFG19l9t5VGx4DnMCL8qTK9TvsXpPQwT3NSJDzYOnVu4Uc2whbSJ9qpnzB3WXLHFz0i8
	 Y1+fpSCY4Y++hdhNi7PhHmr7BirQxovVrLXorQjjlYcgmZDglwBUR2+cTVa0Z08z3+FzL
	 qgptFGdq8KEwDVSWUzWRfSnKsGPDg1coDvg8qLonLYci//doSdIXvhcNiDGFBG6jD6GaV
	 CmHZ98Tv+9QiRmojEkWxdt8jrKBKQU0GsJD2TkYWKOGQdMh2PURYu9hGGcOLDoCpYucck
	 1Sy2LCVbXcCuqlWvYqQigDqYhtQaP+pRZOak8O4sRS7MkJPHQDtlsh8J3HT4bFyz1Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103014;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CGgK7wmO+/iu5XGwO3/F03DJu/i0hKDSbVecV33Qxk8=;
	b=QnBnKymShN133EWiPQLlE2ThHiOAE+Yq0F3VUZ1RYwhHAxgksCSgKXamzY4Pw7lptVmn
	 EU5KzidboQegO8DEXIjSHEJrog4wMIVO1WbbpXcXZ469jY3cC40NlsAdRJbO9kJ+lKy+a
	 z36uww28o7GsH2HkKhJFSWHOAeYIOL/uCL1gR9Uzrnm88GJrX1HEMFXoW8TGkkOnS3dpM
	 j/9HLl9D861BIV8mWj8pE/nac3Pu11006iu8CNaTWM62GtHZ7ksyC3SQhkVdoBIrlmp9v
	 YhfGR4LBubQLOOAtV2tECdw9vmSdVa9HZBNRNnBQzRx8WJ1NU+onXJPqGI0FRgs8C6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2hlF30v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RsNX18Uz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB02606A31A
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 09:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB02606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2hlF30v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RsNX18Uz
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93X4n1951101
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 09:03:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=CGgK7wmO+/iu5XGwO3/F03
	DJu/i0hKDSbVecV33Qxk8=; b=p2hlF30vJh3UNrjnodO0cWql6wlh33SVyCwrOB
	MH7dgtgKiF7d9FdpFnb+Uq1Eyyf80PEYessYRO5d0f+mAVnCbDlinJeBlzS9AN3y
	iHlfyT+5YSZuZ/1gOynOhCxbK6XrDZkiYCT5jiHYoxWgPxZRl08TIgDx8gYSF3DF
	2UxDteUfE7sKHbAPIYR1viiWQXgm3q2fxQzdccoVSZCQe8C0MV+NqrpZkYBiBUbP
	bltgbQrWhJy7tsd/g42LugyZUCk84YME0TnDt6cbCCz+GYyv7qFn+pigss7wZJHC
	r7hy0gjh3D8211ZSFrl7S0VrjErHJAjiljEjyjeVk84yWn9g==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpd9eh1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 09:03:30 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b77be1cc6dso3144828c88.0
        for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 01:03:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798103010; x=1798707810; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CGgK7wmO+/iu5XGwO3/F03DJu/i0hKDSbVecV33Qxk8=;
        b=RsNX18UzGm14M1P9zG8EaEw77hV8GV48G68mX2K0bXcSL0Nigrgf4Blp8gKz4LFAOH
         lMVvX+/JIzD+rYtFTCIfQo0LcZaPQRE62NW/69a9zYJ4Wzcc35ZIaW72XmAgItH1ne9k
         MV+Lpd/LvS0eXnKx1gnxnKt6vZl8xGaOIhWMcLYikUvuztJ+IGnT/NtvHpCOxloJYO3x
         pcI5I/a5BBievzcEdc0my3A0c9LuY015WZQZXoNDyUX7Tce9Zt08RUeBN+ICvRgN8G4L
         DukqbmkETYyFEhsX239RF1jLV/3WKscu886qH5lRO54kLrAo04PetzCqnoF+gJi5lNoz
         gv4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103010; x=1798707810;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CGgK7wmO+/iu5XGwO3/F03DJu/i0hKDSbVecV33Qxk8=;
        b=RpC9LzThkrG1qRErwsUyEwqAowgapDJgsfM+6g2puOdR61dh4Cy84erRG+mxOxgW5x
         pyYDfs5konnPXcWpWQEbDG+lajdjQXRrjBmogmZtbfVX0tPA9fz0DOLN5FMwISiqc9n8
         8ml89dw9sNzJ4sj8INiW8WLha52nTNxRkPkrb34EbE6hmGjcJ0+o2pc1k8TEpB/EXpYd
         oIlZm2la9mUwPpsnbKfetYIkyCs4I68Z95RXA863dGgUHnIQ8xRvX/kbXQxhRG5zrHbD
         AKQ7zILz32/7BEwWUxBG0sE5IfafYc9tqmNW5r1SFD+jmV5rwRtLZkyXOR+Cb6GjVg1s
         N/Ng==
X-Forwarded-Encrypted: i=1; AL+hErGmehFVZmJkWQla1tcApAuSJM8luVEiN4bJMh3krms9krGNiWV2nsBSTb7eLm8jOvVAZ9V5J2Ss4A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEip0+0zjF4Ll2caPqYR5c0s6sUmLTPJUXVip8wTtBQLOUipOhl
	+JktwbQfM46iDpGnyz3WdrtxAGR8x49FbpfiJDnR4aufrCnISpLwvBvbduLALT3PnGzYzOO52QF
	x4P+kCveauAewgFSEam4garTlNN5Q8M42LxoJO8Yk4QxIWJoHCA/fjIX1ZehApQ==
X-Gm-Gg: AZFdTZcTgzYTDKovS0n7ja1ocZkPfwZoGhZR5BpL/9NkH9QslfF/OvaM1KHbzQZDjbg
	SgmkVQG2Hr7+Fql0tL6fmZuQwpqrP5xF/DgQbl7rQWkPdGrh5l3px4NjYNsel2068vmymp66va9
	4FSx0mCNfekP4nfd+lcZNxVXsIlkKCx9jfSDHDO38uEQkqwS6Eh54TOwLrVACjmB8pIzAlz3sEN
	FwGVkdfY0nNS6cqe982jbzdx9EnH+28O6W2BSMNjzHq7mgVhpLssH+wYFVniMHKlZq1Cp4x3mbE
	M7nj+RtZF5j4olKE5cIsgkfISMsnVJkhwUDUsgGqypNMbUk3aEz9W3DPvCh81BMVgeFMHhsPH3s
	q+vx0oZ5XnJA6lZ6lteKVPE/dbRu5bNEe7YiZzp8LTsO5+RTxr+xcf/ghhsdZsKJeXKamoDdHvH
	jbiQXs3Hym8uQNqgnNsita+/PpS+R/jyQyI4IwSxrHmkFG3Y141XVroowb5bdNbbIU5shcP5/iU
	Hc=
X-Received: by 2002:a05:701a:8162:20b0:1b7:743c:39bc with SMTP id a92af1059eb24-1c9b8f0cd0bmr7267152c88.14.1798103010160;
        Thu, 24 Dec 2026 01:03:30 -0800 (PST)
X-Received: by 2002:a05:701a:8162:20b0:1b7:743c:39bc with SMTP id a92af1059eb24-1c9b8f0cd0bmr7267112c88.14.1798103009554;
        Thu, 24 Dec 2026 01:03:29 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm46607037c88.9.2026.12.24.01.03.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:03:28 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Subject: [PATCH v6 0/3] sched/cpufreq: fix schedutil's boost frequency
 handling
Date: Thu, 24 Dec 2026 14:33:05 +0530
Message-Id: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMnfLGsC/43QwYrDIBQF0F8prseiL2q0q/mPYRZGn41DGqcxC
 S0l/17TwtDFFLIRLlzOfXgjGYeImRx2NzLgHHNMfQnqY0dca/sj0uhLJsBAMc0Eza5FP42xo01
 KeaRhwPOEvbvSUvdd7I9Uo2oCVLq2wpIC/Q4Y4uUx8vX9zHlqftCNq7w22pjHNFwfV8yw9p6Dh
 uktgzNQRkFWHGzNK2XMZ8p5f55s59LptC8PWXfn6kUGs0muiqy0R66MMNrVb2TxJ3PgcpMsiqy
 59EI1iIKFN7J8lbf9hiyyqUEENAZc7f+Rl2W5AwIQRJT7AQAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798103002; l=5753;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=prcTFEMOvuZz1OAXBVo5eTaG0ZYyJg36+v+xkt5dCcY=;
 b=x8WR/TxH/hNN3jLR7x6FQ9O5lG1ybzDqCVfmvc5WHbqSafaSJkapdyi0db9OSB2ZwFjmFCFnI
 7WVMYNacX1EAGVPsPe/BitoBfVZ746I0e4YHibGAKR/Y7AsGxjZ6A0h
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-ORIG-GUID: vndTtMeNKy1ChqgRgUIL_yJ_Nda7tKIP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX7HyOHY/axrIM
 aiDL4WXgQ4We+ZhZe5MFX8uhsuvSTvrvjsS+Wn6McPt6wP20U/erEpjZBNIObCxa23L3cE/b2Jd
 H+vOjpQ5BI71Lz7BYCxIJwriMVsJBIZQdbDguiP/gCPfirkZ9GiABD2AH0C4xiB/xBUVyF+Z+0N
 ldnFHXqg0Me181q1X8VQrE2d9XYrwEw2eD3N8ZtDi6eTpHT4BmC6qZjeVSCqrLkDupIu4kLqf0C
 wf5q+GVFmB/UlLXew5GkhaUdN3E6QX0XfvFKLkKhMPOcoPJivusF9sCXjSu3oPNFEc+3hB1vbMu
 d3sUAxhhZgmEXg+MlupFw2+gjRg9rF9mZJAfXd0RUJ/P6H6aRu1hUxYet56XYkgaaap3IAYnoQS
 +oYp53TN0//YmJDO6KDtLqs+twXRRtNp2BD9Ia2gQ3OGt4zZ9Goy2bJ4qUBvZy+ZkO2nAlKfTwK
 MlueexAhL4IDgK8OSjg==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2cdfe3 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QhoCeQnZDXGtS9NigNMA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX4coOu+bJEJML
 fcyLBcTp7x8L/A4jk3y1Dr1QD/KccRM4kqdhqMUoO/ZS15cQ7v4stG38hQKO9LOh0AQJ2kgQuew
 rQe17XaQ8b6XKJpK8Ek3Pu6ilpR0L8M=
X-Proofpoint-GUID: vndTtMeNKy1ChqgRgUIL_yJ_Nda7tKIP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240035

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

Changes in v6:
  - updated fixes tag and commit message for patch 1/3 (thanks Zhongqiu and Christian)
  - picked up Viresh's Acked-By for patch 1/3
  - Link to v5: https://lore.kernel.org/r/20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com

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

