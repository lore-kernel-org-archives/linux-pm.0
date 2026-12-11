Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002587;
	b=fJoUxpyQVmYaVpyKacB6KPzl+uV4mxJl1hziRVOibFG5o5/UskBneNl/SCKyNQsiflbU
	 F+J8xBBEGEPH31fGbW3jupA2bAlU1HGDgdGQkNZWw830W+kMi0OFuGC0YbvSZ0PoYRy98
	 +BQA4L6tcRjYVwdRpbjh4cIbYhkmnn9vBNhn6rs71qdxGQldM0Vzo9SjFQLhCSDJbN9Rt
	 BPqtcHDCPuFosSqz7iwIitnHalXEPGoa8Xvc/vimqConqA6YwEJkKsEq0ZUHSi4CkUznT
	 Xjrz2vcyNShXvTePk48ExLeLbKhfR0i8K10Pn/NX237XpOdmwkbU4rJ8t1AreXC3xUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002587;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gKHNN+rB6kMLOUdPRkKsf8QMn8ow6ieFJ5uYUeaVQtQ=;
	b=1kPI5zROA0e5+zdOamR4i3u0+8DXJJ95nhnT0W9RqFFhyUUzEq6AtVFnGaivZeqyatDX
	 C0BocYVGDOz6Cwwf+6vQg3cAYBDwn51/JKWZ+arVvRa78o5gIDpbZwVYY3UoIx+F+qicn
	 kzEOiyH6bnWGER1TVoAIFOWOiPoonzXDJleaOUPsEyLHsdW4hc/NS47BPAXgQxxBVbk/F
	 Mmlrs4luDKHxHsQT2udWV9PKkD01o4EFIY4blaIjnSDmu13trenGA2TTCgwLNmTypkvXT
	 hXy+GtuYs9IEnM3XdvBeCMmHlUUkXNw/gt5ZHkg2y92yL8OrPe9VHLQHqjZAbqGJ55A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F0fDfbKf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ikD/Affr";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF18606A32F
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FF18606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F0fDfbKf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ikD/Affr
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvMWJ896966
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:23:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=gKHNN+rB6kM
	LOUdPRkKsf8QMn8ow6ieFJ5uYUeaVQtQ=; b=F0fDfbKfBwpRlXVvnH6blnQs1ni
	eGusfugWfhzkcSxyr3hnud62lzmh77XUA5ON8N1zp0WxdFHJTgKz8M8HR7ZMUChv
	3gDA9q53dQ8F2bGtl9Th4Al9l/iYZ5ZJoTQ4uwptGTEqJtMdecfXF7kwsF2ljZVf
	STeRVy1w9BmBDPZ56TImh7kr2OFFIlN8xbPHJg8R0jvV4fA5yhwL/xXMxqOoJ1rw
	NRuL+Ee1IPDSFTvsV9Lwr8zs4JgDhTNkZwJ88656ECe5BkdJdRbYo7SWbmx2D/+G
	I+2BkzsUrYaV8gpDWVlyIkeIe+z4M6WKL4muZeK8LZQ2gMZPGUV6gsuO0TA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91uyj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:23:06 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0f756c8d0so646704b3a.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 07:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002585; x=1797607385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKHNN+rB6kMLOUdPRkKsf8QMn8ow6ieFJ5uYUeaVQtQ=;
        b=ikD/AffrU18rt3rDyGxWjToJKC3Em4S4a9q6QrvdgJ8ufJou+dt2vA8d/5/woUo3tV
         nMlusB/d3WabDulOVwyWt5930TfiJNJ53QJNDf94lV5w6h51YvGlWRRHhCq995IH2b3D
         rOTNXu471/vR5/wz0IkslV6Z48OzJiwigQviLkqAfri7Dslhxiue4VXa++uZrhb7f6ck
         QW3i0P9E+gbJduBkGr9i87MQvo1ce4ewP7lTZN0NuGb54qtmDB5lW0k6SDoD0ZqezUlZ
         zSp7Vm8IXEAf0tu3QYTEtBb7ZMwWv0OwaMTSe3z/f72O7Gk7nLKJpidf5vOcsrW8jg4M
         K0yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002585; x=1797607385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gKHNN+rB6kMLOUdPRkKsf8QMn8ow6ieFJ5uYUeaVQtQ=;
        b=V0leeGm97IOn4GdhUx2h73hq9nT57RyDHLsfo017+/0fUJ2FZqMdgX9qPs8uZikm6l
         rUyRg1YRw71Wzz1JRPRjYVROiF3CS2hqBJBrb7uRkN1sfmwI03FQVBt7hqnef5DDagwn
         jXvU0suTB2/LjrERcK2s+VgLgWOsXcw0bNwv6oEBWxqTqaahjke5wVNsJvDdVvgqMaoi
         TvchSZcRQoGxQwcqe7LkCY6XiPCTEpL+6eqBL3w8jHoET/Nc3zdrgdbDN0yRWvtzYRVf
         m7RV3QinYhyC8fAaZ9WqEVMbNEswi7nngW0zzObfjmZB05d7qQPEzqOvI5/oFxaEZNV7
         dB+A==
X-Forwarded-Encrypted: i=1; AL+hErGwPQ7eXE47FXJx/eTjZbpA2BrhRxk+MVE9CbrlovEoC+2uSOr3igzyfwnlquOIDB8Bk8YS7qzjnA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHJMHZbY9sx+6EiVewXvQNzfEd0Yta6sd6cqUFHsa50ODJ9blJ4
	5kO+8rEvutKtqvBepS3fqcpdijYMaOUoW7dY1063+Jl3KjCLJb1nb72k2w6vP4ZU/WJfv/h1dLK
	68Z2pFNPGMrjbCsXRGdRVN76OnZKrr17r3h9w3KF8EPGBDAfnxsLGJYC+SvmDUQ==
X-Gm-Gg: AZFdTZcp6zP7rRF1cEiYG1j/lYW+B7dp2gX8vvwUwIwv6XVKhsV2bPSsxPSl5C0V+ub
	jPKxdkVDLHCXwmZLttFNIfiDBC6WUCabhf/noH2mW/okiHxXWBbqGo2aAdl+2wojeXKWobuBxdE
	vBNXJq+MV7h8QgQRW6RS0kxtNpL8LbWb8lqVgLoiMqv6RsvnEl4Ca4Amr6R2wXJVfL7UKtVm/xV
	NZpfC1aMj/wp63lyc7/PUzsnIe6spJDqOWwqCGdfHYlMwlGa/mTe/46AVapIOsYBgvyTQh9Gmo/
	LqwiPjG5lnQyeQ2KEvcUSC7bM2rRVJJPPUt6ebWJpEA6jc7X2FfT8SqUxzscI6yNcXCuivuYXee
	g6NWJV3n1tf7YA17ULlXa8K4+735LIo4nVhIXf2EQBdBkgE9NL7nUi00w1ym8Kb45Ivxj0ITEpA
	4ffY8voVx8ZCRcXL3dtF5+SSEfSO/BAU/bNMGEEt03d3P+NpjIbtqycMXZ
X-Received: by 2002:a05:6a00:1805:b0:8e0:2018:1490 with SMTP id d2e1a72fcca58-8e86ff17530mr1211328b3a.19.1797002584584;
        Fri, 11 Dec 2026 07:23:04 -0800 (PST)
X-Received: by 2002:a05:6a00:1805:b0:8e0:2018:1490 with SMTP id d2e1a72fcca58-8e86ff17530mr1211309b3a.19.1797002584056;
        Fri, 11 Dec 2026 07:23:04 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2550957sm2049074b3a.43.2026.12.11.07.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:23:03 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: thermal: Add Seca TSENS compatible
Date: Fri, 11 Dec 2026 20:52:58 +0530
Message-ID: <20261211152258.1300224-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2d8b5fdcdff1f5d0df738d84773b0ed54159eee0.1795517630.git.yadu.mg@oss.qualcomm.com>
References: <2d8b5fdcdff1f5d0df738d84773b0ed54159eee0.1795517630.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX8B1MADHPVEbA
 xYtRbDBYlpRJik3XohimzwMa6HfZFFfVm0WXzfenVm2is5R6r2AreJ8yl2L+w2txPjUnxFZfU+v
 DbuYu8jglqSRW2aRXUhBEHQ+lYwyil4=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c155a cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=1wLGGuv70mGL5rL_FvgA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: tSrpalPKnLIUfMAUZoNqISgunervUKLG
X-Proofpoint-ORIG-GUID: tSrpalPKnLIUfMAUZoNqISgunervUKLG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX9TAk6e0VqzJ1
 gW/EVHSqbd+FMLGxFFqYwLzERpu1wEmpAgwBsYUR0QVlIAw2UNZ87gLvf1QPID6pmnMHyAi9uxj
 qPtZbZHeeNeb/gXiz96RZG3K8lecoVkTfxfVJWY4EBnXGS6MoWHmXgbMMAo6B32YlobFLvkAhhu
 fL+/MkgGvfOe2uPKOCu7QgW/m2y/OHOm1SMg2UrSeWAZCyP1qEKPl9PmYp2EyPyUIAAwaFY2AhJ
 8HRMcncga1V1hjhKxQNk/p5+Pd2HSYIc9Tn2oAyhmIYSl0ZHpV+Qh7jRG4xLmRJsDd5ihGw9umU
 9hpgUtN0PESOJestTSWP1IIi4CYSRC1UPqrIheuYht9lJ7P31L5CbZhokUR6VZSlmmwt8LdF3w6
 9GHw7ysGiFacINMFGkfoxQJyW5fIpG/5Tskd9621a2vMAm0+WAmu7h2BA0WT907dysUhl5TK+0q
 EOJQEainNBzU+OpHJXQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

Superseded by v2, please drop this one:
https://lore.kernel.org/r/5eb53455418350f2f2a515ff39c95ab438eb2a05.1796213729.git.yadu.mg@oss.qualcomm.com

Yadu
