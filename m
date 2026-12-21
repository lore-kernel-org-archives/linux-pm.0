Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835543;
	b=U4fkqqY0zV8ScO3X16GnlHA723c+vWsYngMXORT9ypMcNNe9tzSin3vT9njCj+DNhrqZ
	 yf0A+N/w5wU+QaAcpKkblqzZYSXB1CVSLFrRSWbDdPKMGxsI10/N7GnysWu4nEBhLLHff
	 OMvSkluDRtxYvNOjIZCmBgw3fiX8TEavbNYqV6VHYiz/d/jK3uTPvOwyAhX/+LOp0BNpp
	 TsyUmginS+MsABhGtPq99u5CZUbANTsFe+ZwL0cj4I66A2QHWMrFXDcPug6YmGPcJgRM+
	 VRTu7iidEYUt749y2pEB+8+5A7umKFlG9aVtxPlMrXFDJsBv66fPgVSdbi/6uZCvM3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835543;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NU7FwGqzNOuJBCz05dj2AzVsSV7cGQBusW2vdF0svwU=;
	b=finOgHnGmq06dnYE/DWp66XxKsg2QrcvEgRglt3bVZkVAU/LcQDcgGtU/dH0HwmNk+W3
	 UbSd+qCabAlx8fbCn/A42UnYQPqFFBiMGQ0oVx70AIs0KzZ82D3c7KxJHoNxPfFT6a+Ti
	 c1zxG2ef4mIkQn5oRsPMw9+GjGAWZTsornAhbUh9+QZYXjpAV52XRsJY6DHe1v/K0f1oc
	 kk9lMuTsaWSeZwaQIjPmiuFNl//jVKXeLmzWs9ygPEcXJJwwLZa8nj+dDi1pejlVbHfCz
	 UxAUHZwgxg6itp7P3/Ohyp4ijhuK5FqNGia45rpf+IfsY+FXUuFIqlJkfQKl0G4T3Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJcwpvnW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R0pRXxcV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA35606A31A
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 06:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA35606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJcwpvnW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R0pRXxcV
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL6hTfW2269162
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 06:45:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=NU7FwGqzNOuJBCz05dj2Az
	VsSV7cGQBusW2vdF0svwU=; b=WJcwpvnW67e25F5yjeAPn6L/7wpGwz7uK+atHF
	XVMXQXf0ZsOBBLA4FGZO44Ed/bocT2OWDTUOENZfp1djv1kwCwpeUs8NwV1AstEA
	4MervK/IrjdFt+AAtqAJbqMiC8eAFtDqLMDuwLvQZ4NFfXrOqlUgXuHLZ9KJ2i98
	2EnesFol9JcEG8E4RGT16ByLUYgUPJ0tIYUzb0qQ5zbd8YTbMgs+BZUZShIgqBVO
	w8tZSfj9FKXgkO3moAMIogiDxb9T/0ycJGpRxcel1Bd3JDxdNCaLn2vo9oxjq9SA
	m0+WXvzy5p+SUiMn1CfbDe+jYn3ReqzTO7Nin8Mlw7BDKw8g==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jr07d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 06:45:42 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38abcd4209eso1475453eec.0
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 22:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835542; x=1798440342; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NU7FwGqzNOuJBCz05dj2AzVsSV7cGQBusW2vdF0svwU=;
        b=R0pRXxcVZZ5y6RE2kKsWi4UdifD2NcHV5/b/AEDq/V0xVLbs54EZJdeqOMhtOfCLUr
         5OXtABoKftFZSUxOiryGlysZs8FZCr3xibalfj6tpq03wJF7BuvAwIQprrARiNT723z7
         2BlnP7LGJLGYTHpGRULLSJ6UNcJF1Ma50bnHGvAYarKEnQvTSQXiToUmnJxMGR0FPwX+
         eDCDeYB0rWGEJTD/KVONATsvohVY+GNefEhm+KdsjrChl5CzXmmJ2U0QNdQAYwg541+6
         fmtdCr/o8tiJQjyRwYIn9usZA5dyoKcBawFXX68I4gT5/HAfVy+Ay6XvMk4u6Gx+Hn5C
         iaLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835542; x=1798440342;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NU7FwGqzNOuJBCz05dj2AzVsSV7cGQBusW2vdF0svwU=;
        b=l9kGINzg2FzB8S5DF66zwy9Rnbn5vl0nfW4qUpZ9zYKiFb9x+pGR6XrmW3hvRJBko/
         dTHacXBVaW67Hn8FSAhokg8AXVYMWOVbVhD8WEh/lizaKD3AMlFs3kfEpGGV65FdKmVJ
         G9gSAJruFXziyEzPRWzusynpfwKNfc9p9rD6ZKOAtK3xCbwj+GJSg1+cFrgw340l1pOv
         Kr3wU2/vSpiQSZGePsJVzAwWnyYKjXor0ZRk0GV0L+Y2bvnUsYr9micUtFe35fclExio
         p1IbjF3sERQXkHfYiRSP6p60tpgiXZKlV7Ilgl9hlkMhDEMGy+RIJNzB1MNH5KdB8sWG
         2iWg==
X-Forwarded-Encrypted: i=1; AL+hErHCWctRjIQOI9z6HR9R2EHs0mLX8UOpJa/skLUhYtwUzBu4vVS9FqnMoeNbrgOWvL7i1sJmzYYRtQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGsl2AE7Dt5y0+XTjOib4MsmHmQ9UdRybQWuNmYbz21lXiu2Dn7
	xYSCUDvbttoXvX4ETYodRYBZ6VsAExJfyci0w9zQAgzUUfef5LMhZhaZMIa+wl2Ft61QWFk9fVX
	YqOrWVAXkF3SyOjfGUJslsyThMsapRXt/np63V7Ir1k48PdEUBp57+SPur/mKPQ==
X-Gm-Gg: AZFdTZd1t9iO3UCZGJDYmMkwOKei8ssltz0Nnlmq/hCb3AkqXIv+J1kSbSCdUKyHftm
	KRxrW2up7hPRZufRQ3wDwUELjT3vaEYRPyYEhDNTQENGLp3MjRC7DklazkV+s7kmgPfuiI3qhY5
	Fw9AO3Dfaum3hO28JZ6IpNlbicp/HLovwagxpeu5zx0IUwXeUhFS80UIHU2srVeyIZVOv/gO8ho
	NWqsicNRRLWUw9tPfnaYVMq9SRIfV9InriJjFA1KgfPfM0FxsmkvC5/iwvWTeTijLHP2CIa/+rN
	Rmaz/UiOI8htr8tfBckK5mqoCBjZVohKD8Ac90NTzQl3lTmLO5qwHDBI18rtAr69G2TNmzWtreD
	3IZxM1fuqo/e5UDM7/aecU7kh2eMjjBPXnVykntus0MfqG/vwGovrUJm0gX+8cMji/mUdpRyidC
	vAyncJnlWiB3IZtZkVglTL/FKy3YntxXBE/xbRDchXQxGFD2LjpXGGmY7hQINtIuq1PDzZ/UveY
	RjFE1TEoXJXYB1iNQ==
X-Received: by 2002:a05:7300:4311:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38aae80a643mr4776772eec.12.1797835542123;
        Sun, 20 Dec 2026 22:45:42 -0800 (PST)
X-Received: by 2002:a05:7300:4311:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38aae80a643mr4776746eec.12.1797835541652;
        Sun, 20 Dec 2026 22:45:41 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm22860092eec.13.2026.12.20.22.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:41 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Subject: [PATCH v4 0/3] Enable icc-clk support for Qualcomm ipq5210
Date: Mon, 21 Dec 2026 12:15:28 +0530
Message-Id: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAjLKGsC/3WQQY7CMAxFr1JlPUFxmmRaVtwDsWhSd7A0tDQpE
 Qhxd9wWwWZmE+lH/z3ZvouEkTCJbXEXETMlGnoO5qsQ4dj0Pyip5Sy00g4UlJJCkMZC3fnKOVe
 1gpvniB1dF8v+wPlIaRribZFmmH8XXlkwC0/n0WpQMoNU0lv1rdrOo3FqN6S0GS/NbxhOpw0/Y
 tZl/Va8R8iaUaid11CjtgH+QcsPys0VLRk1GEzVNc7a2v+BPtatIo4XPsm0riZ8k1DOJZq2RY/
 XSb7EFROPJ4wNuZVMAQAA
X-Change-ID: 20261013-icc-4519fb86668d
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: FEgWOpH8lwwTxeIpX9ISWibrzfsWFqyP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX3jdFY/ckJH8N
 Y2uX0mi4R88uA+guYs8rwpDu+Qb2Rj1bMHKqRLwkeBLQ5siV4vTavBKuAJJOqjK/J2kS8N90fVO
 y95ob7LpjYP2AR3t/511CKOXz4KbvtA=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28cb16 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wl81dVeC2YmWyYG1D1AA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: FEgWOpH8lwwTxeIpX9ISWibrzfsWFqyP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfXxcAb1MIMbM6S
 AzdaCtKc8HYOfs9zF6z3pQS1oT5s/MSCVd3TwgUBM8ur2Sks57tZRZmA+fT31z3XkBZcYrKM+7m
 WDRvQdHJRXNUJyx5wT2vRapDXmHhkE5yTwlZ9bF24w8G+XcCm7rZU0cLnoupE3eZWArhwprynfq
 q6LkhwUe2+8YO6nfnbSM0AcEUNwStM5naOGnrR0+gWug9rTSwDpyVL1uoq0+c7QDxvswTl4QZd0
 ydKHPeBZ0WwpJgTgxr/9se34ntYTeES+9JlX7VVyk8jMiwKRTT01rBz+kdaZfNCi7zmIDILDir2
 1GivD3mJp7XIDj5GGA5upIAHDa3wINrs77D2gc8yOXo6POHn1Y85iAMR77a5l3Js4vgBE0FxUdm
 f+LHUUWZGr9uE2d1jCMySygiltqEgnjDwnslHxEKEE8FjS9jx5f1/hUPdCZ4XpK7W1Q7uUy1wob
 s5dmZwhbjIsVzCjFM/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210018

Add relevant master/slave ids and update the gcc-ipq5210 driver to enable
icc-clk support.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
Changes in v4:
- No code changes
- Missed pick tags in the previous version, added them
- Link to v3: https://lore.kernel.org/r/20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com

Changes in v3:
- No code changes
- Rebased to top of tree to resolve conflict with 04ec4c08f276b (dt-bindings: clock: qcom: Add NSS clock controller for IPQ5210 SoC)
- Link to v2: https://lore.kernel.org/r/20261013-icc-v2-0-196b219e25c1@oss.qualcomm.com

Changes in v2:
- No code changes
- Rebased to top of tree
- Pick Reviewed-by & Acked-by
- Link to v1: https://lore.kernel.org/r/20260514-icc-ipq5210-v1-0-b5070dfbe460@oss.qualcomm.com

---
Varadarajan Narayanan (3):
      dt-bindings: interconnect: Add Qualcomm ipq5210 support
      clk: qcom: ipq5210: Use icc-clk for enabling NoC related clocks
      arm64: dts: qcom: ipq5210: Enable interconnect capability to clock controller

 arch/arm64/boot/dts/qcom/ipq5210.dtsi           |  1 +
 drivers/clk/qcom/gcc-ipq5210.c                  | 16 ++++++++++++++++
 include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
 3 files changed, 28 insertions(+)
---
base-commit: a4dd24199129da616e98d6840b96b652bd7c2e9d
change-id: 20261013-icc-4519fb86668d

Best regards,
-- 
Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>

