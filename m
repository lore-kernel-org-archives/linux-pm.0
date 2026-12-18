Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635267;
	b=5VQJugr8ITitLLgAUhmTjNG89RulWuE7oN2cA3hAMh7Fn2dYO92VLhhLiSZB7Qi7wLgw
	 FpwKrY3Nc6ll51ab9uaX4d+cP1pbX+KmEikzVbV0jz523xGXDjP0yveh4Z9XUKyoonNN+
	 7oXVhjIlg/b2fQZtd6baUa4BEziBoT6MlHNpQwrAzfptW/IuP+Ps45ayLW3GLF+IBm+ws
	 4YKnb0UW1yKN2kKpA5mpakSIK2EsA6zYTdrLASa9fi2a+qdWHwdxpnCosCzoq+T+jBpYh
	 g7Rv7ighzckcD9Gcq7oI7k3el4O3UINTsGxdBV3Ko5P0jDDPcZYE8SzwEFxoYC+w4yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635267;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IvAeRd0DKmmOPlLaooTGBn0TH1zMjrosRANx/joYPaM=;
	b=pLkndXKxB0tpAkgUdJYBxlS4nuVqIWiuH1NKjtyDg5Tv9gYuN7bPUR9ufnyoS9vCindT
	 AAEss7I8rhxeElJBtNXrP0Tjc8OieirfcrsxH1H0x91xS7/wT8THVtf46cp2+BDGIhHQg
	 hsc3SSwZz9Qt3fYeNSuJaSNOHM8ATAG/iosVsSd9xJlgOdZeyTJMWvmWOVrMKT+NZPolB
	 jqY8spx3AvjQxSGrM51k5Mrp9K2WZX2r7EJbIhMs03UifmGS0ILoC5a2wrt3PcfJdYIkn
	 FfeIdgzqw3kXUIpn0TMscCgczWOVMJjL5GnD4mvYez9Ib4r/NUxVid4SGlrLQkMFfFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fymw8PyO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UdSeWkJP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F1F60A263D
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F1F60A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fymw8PyO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UdSeWkJP
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQPlB1238269
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IvAeRd0DKmmOPlLaooTGBn0TH1zMjrosRANx/joYPaM=; b=fymw8PyOnKd2mYiJ
	9xrw1Sb8Oo7rOx5UmRfritqZYLotrzY728XxSXDqEQkh7Na9lDn1MLwrF3Gt4cEt
	aFSRNqsGmTaSeNKHwRqldWQG5E45WV3yrwnK7xMLJvysInBTIcTLgSGoL1JTzZRt
	IhOuLSDzTv1CwAXcbUPiFtjem3/WM2SbDKN4LtdmDcW3zYfkY+9zOHhIZdsemHU0
	Oeb1nxO9FzkzHHZW58Jo/6M7BgCpfbWr5cfVgOn0z5EznCnLghPMqIeybC3Rxnso
	aIOE5cK4cAaevtL6HFjvDVo+RvVeGpYH5NIcHN7Lk6YhXW5bMQw0gjJLKxpYkBFG
	5xwo8g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e262d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:45 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d322fbso388924885a.3
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:07:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635265; x=1798240065; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IvAeRd0DKmmOPlLaooTGBn0TH1zMjrosRANx/joYPaM=;
        b=UdSeWkJP3QueHsyQiqEhWhpBSpyEc/0ICS1JRVrAeNbkg/0fbzlwJGOfEbxO1ME++U
         9vMq5Xb+ZG5UyZXqbQXKFn9R5IIRFDqM0J+U4gWSoFkUPvmoGuEGGDrPIlhvAvlEEYtj
         4r+kgWsw/p0OGe3OOG/GgJqVSRYrW/RYkpg1CZMwv1SBtd/SFqDkqL0V4CCGIiux4xzu
         xRKY2F0iCiM0TxdI6Y08ixoI8p7NoLOE92nEUw1Cxuaxu+3o/AUtlbunI7hFpBkCwWuQ
         ab3fcdGI60t5wQuxB4jreptJYSYDORkvB+9ABowSITMtQKcZwp106nl3oK0hXXl8e/z1
         J/Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635265; x=1798240065;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IvAeRd0DKmmOPlLaooTGBn0TH1zMjrosRANx/joYPaM=;
        b=rlK6i3WDA3ZZ1AXEQrS19edRRpemhPC9oc5cXFD80ZsrEcK/OD6bpAyGooY6+/pXGH
         GrLOKQzO4Ad8UFtePWJlk7xA/caJJP7zjo/z0Iqkc7S2RU0HDRhJ/QmW6niXIoPHC7xQ
         KZAHiWF+H0p/oGS65iuumgOwaMH84gMJtPXBzVlod01q18KzTxLNWPJwNKpEjxByk+5p
         Z1xUL/l9UFU3qY/hFMS5KRvrekxVCHxT9l2eHMxwAJcP5pWAclVtu2Vpmz5w2tSG3cpv
         hTyzRZXqrCSWRiZqNo7OgbQ+sZS4gX3V5ilMbbfkbDgXyIHofdBJ5R0Q/4wX11r8GFQz
         PErA==
X-Forwarded-Encrypted: i=1; AL+hErEyoDQ10Ei1RTXFem1QJoq7fLUiL5ROjgT1vf0dh8uOx8c2JAP/4fMScxoUlAA82xooicKZ5GBLoA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH3MsjHdP/+Gx/DPvvSTO+7VPCpa2WGmtvOUh5qeKuwWF7Ilfu9
	im2qer/DS2n+KgMuZ/YoadDn+hZEQEWZrHBpiWAhAIAfMvSWzSE6Wq2sVjYEXIJbNEDdHdQA44R
	riat3fOnHQ99hlS5Ej0otQl8Yu+sBdBK28wpNnkuqUJrM1WD84EpOYrrtVlXeHA==
X-Gm-Gg: AZFdTZeQ8IM82qO5v1woXe0Z6nV0FUuuCtrVc2j3Pl0peZBmaOyb31PFNqBEqUl8Pwm
	DKUoumi9BSAJcoH6ICxLIDmVicfTkN/zMojDfwyG+fLFQLHYAQeU93BjbamcKdanuSPgCFYaNpi
	655c7OOonxVx0OKTxeQocK3+Ga1J9LT4/coGs7gIK0go4ylLilHWpxRbGU5p6crDHnrBCs07c53
	DZtHgsJRJ6WeQ1N9n7v57F5J+ZUbbw/DXniqGSkJdMX26QQSO9LUpMGuARvpzw2z4EYbys1tTN4
	dXd9L1zpq4W1BTMbE/X0nqk7XkHCbw9wRryjS8VZas1NpbrEC3FNxYG9lLVKz3ssL8txnGeDP4T
	75oje2vxeHO2gdoztFqDBpVGf4m73NANvxp0ld4PjUuPhcHXQyG/dcsBixLHcM8NcvQ6ZbYUjZu
	WJp+bjWn/yynSXqMbE/1Q+VssWKBWhWc372OOWdh8tKwka5Et0HiqB2xLtanJ+uecn0GpovQm+
X-Received: by 2002:a05:620a:40ce:b0:93f:1dbf:6cfc with SMTP id af79cd13be357-951dffe0d21mr5660285a.36.1797635264307;
        Fri, 18 Dec 2026 15:07:44 -0800 (PST)
X-Received: by 2002:a05:620a:40ce:b0:93f:1dbf:6cfc with SMTP id af79cd13be357-951dffe0d21mr5652485a.36.1797635263628;
        Fri, 18 Dec 2026 15:07:43 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:41 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:23 +0200
Subject: [PATCH v16 39/70] pmdomain: qcom: cpr3-gfx: add MSM8998 support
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
Message-Id: <20261219-cpr3-gfx-v16-39-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=19336;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=m6v2Zphd6N2H6ahLhsrriiWvkUU8tt8/3PuKSt7Zi/Y=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwzzG/rqtN2SpCkql6jTCcXb0iD6MA8+GEhR
 PpfafYxy3eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8MwAKCRCLPIo+Aiko
 1VUpCACgwkIFHK+wjGK7d6+uKJNN9DyR0SqRpVJ+qUQlAAo1Sp0y+lvXaUg8bJ4fYFgOavOQvWX
 BvXrflNlwRcqCQnj4bTL6bfzd95Mg+q5cmFjYUXy8havOZ7pIZhxzejcQJGGNsEBf8ENQxLsy0J
 L+BR9DBGxAsDB4JkVkv7n8ktOc8tN/rpwZvpttJeraaaxtiaW25m7oVy5bnSDIVaBqa7PyHHq9a
 wl/G01i9cH3gdsJL2G1U/JJOWXmsRXB6KL/lFlpiHZ9eQy3UzCMwDnw8Bq5gMTY2M/ts+kUA+Ky
 m2Ri9EokMJ+4SgO2FeS+oZY318TqyR5bd8ppN7ICxQhJDUCy
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b25bcc1 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=D4zCXW06bobQvrLd1REA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: vUi4JjozF1i39SBc5WepGFy68Xt67noD
X-Proofpoint-ORIG-GUID: vUi4JjozF1i39SBc5WepGFy68Xt67noD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXyRq4dSgAXSzP
 XSrIeiAlb7im+unItvJhmd+DctcQ/FAb1TJiESSImKbOU6aYa1vGvLllJo3YyJjJ8IBpHHMn1ro
 TzlkZLptA2zpFQtzcq/PrvXuzgTCh1FAo59JO8aV6jkEOVvjATPqovht3Ik3j0X6B5UKHCrxiys
 5hAnjVMMGVM2qcYrPXR5eS7IiVo7uaTFmZtU5d6kvTE4jUL9WTw7uu3rWtvxi7oZSZSgOgSA/Jq
 uXqbeLMqjzh9McOiERUp/mLgGx2oEoJ2e7iZKzXMMOiK2ycZxyFB+8vi1bBR2Wx0ayhpeAzMfNd
 1m2rYrc86Hk7jyWIoSjcfVv6hp/JuNMzOrcSHV4oZTr6ZKaMwoCu5xZ7OpYQCKcg22Yy6K3T99f
 EMzW7BaChvcLSgeC7o1mhXmVXAtTkSiU0qiNuNpYJiXrYFFyh0NMGA0Do6D/kYM90CiPLR2EGa2
 JSwHfL/hrUi0FqT/kuQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXw8Eo8OuyscN8
 H9PoKbX5XXGEhtoI4QRP21x8OUByz9UfvaoaCqC+4WURKpSywmsHX7cc3jHFiuTSxjzdTOn/Mf6
 X1pSxWZPiPFbg6JVbCQPvhnZeoEsrkA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

The MSM8998 GPU rail (PM8005 S1) is regulated by a CPR4 controller in
software closed loop. The vendor kernel drives it with the same driver
as the MSM8996 GFX CPR3, but it differs in a few ways:

- the fuse reference voltages depend on the fusing revision;
- the open-loop voltages are interpolated between the fuse corners;
- every corner has its own floor and ceiling, and the ceiling depends
  on the fusing revision;
- fused closed-loop offsets adjust the target quotients of the upper
  corners;
- parts whose limitation fuse rules the closed loop out also run
  without interpolation;
- partially binned parts flag their lowest fuse corners in the init
  voltage fuses, which then borrow the data of a higher fuse corner.
  Other parts are forced to run every corner as the highest one. A
  flagged fuse corner is given the lowest voltage its fuse can encode,
  so that it cannot raise the corners above it;
- the sensors count in another mode and repeat each measurement once;
- there is no speed bin.

Add those, following the vendor algorithm, together with the MSM8998
data. The data is that of MSM8998 v2, so refuse older parts.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/Kconfig    |  14 +-
 drivers/pmdomain/qcom/cpr3-gfx.c | 333 +++++++++++++++++++++++++++++++++++++--
 2 files changed, 325 insertions(+), 22 deletions(-)

diff --git a/drivers/pmdomain/qcom/Kconfig b/drivers/pmdomain/qcom/Kconfig
index 58a1703b3216..a2b6d8ba24d5 100644
--- a/drivers/pmdomain/qcom/Kconfig
+++ b/drivers/pmdomain/qcom/Kconfig
@@ -25,19 +25,19 @@ config QCOM_CPR3_GFX
 	tristate "Qualcomm Core Power Reduction v3 (GFX) driver"
 	depends on (ARCH_QCOM || COMPILE_TEST) && HAS_IOMEM
 	depends on QCOM_SMEM
-	default MSM_MMCC_8996
+	default MSM_MMCC_8996 || MSM_GPUCC_8998
 	select MFD_SYSCON
 	select PM_GENERIC_DOMAINS
 	select PM_GENERIC_DOMAINS_OF
 	select PM_OPP
 	select QCOM_CPR_COMMON
 	help
-	  Say Y here to enable support for the CPR3 controller of the GPU
-	  rail on MSM8996 and MSM8996Pro. It sets the GFX supply voltage of
-	  each GPU performance level from the open-loop voltages fused into
-	  the part, keeping the memory accelerator setting in step with it,
-	  and lowers it further in closed loop when the controller clocks and
-	  interrupt are described.
+	  Say Y here to enable support for the CPR3 and CPR4 controllers of
+	  the GPU rail on MSM8996, MSM8996Pro and MSM8998. It sets the GFX
+	  supply voltage of each GPU performance level from the open-loop
+	  voltages fused into the part, keeping the memory accelerator setting
+	  in step with it, and lowers it further in closed loop when the
+	  controller clocks and interrupt are described.
 
 config QCOM_CPRH
 	tristate "Qualcomm Core Power Reduction Hardened (CPRh) support"
diff --git a/drivers/pmdomain/qcom/cpr3-gfx.c b/drivers/pmdomain/qcom/cpr3-gfx.c
index 6fb4435f3e64..d0322ac87121 100644
--- a/drivers/pmdomain/qcom/cpr3-gfx.c
+++ b/drivers/pmdomain/qcom/cpr3-gfx.c
@@ -70,6 +70,10 @@ struct cpr_thread_desc {
 
 #define CPR_GFX_OFFSET_FUSE_STEP		10000
 
+#define CPR_GFX_BINNING_NEXT_CORNER		0xf
+#define CPR_GFX_BINNING_SAFE_CORNER		0xe
+#define CPR_GFX_BINNING_MAX_FUSE_CORNER		1
+
 #define CPR_GFX_AGING_TRIES			5
 
 struct cpr_cl_corner_data {
@@ -135,7 +139,19 @@ struct cpr_gfx_aging_desc {
  * @vreg_step_fixed:      regulator step in uV when it cannot be queried
  * @threads:              per-thread parameters
  * @oloop_adjust:         per fusing-revision-group open-loop adjustments
- * @rev_group:            fusing revision to @oloop_adjust row
+ * @ref_uV:               per fusing-revision-group fuse reference voltages,
+ *                        NULL to use the ones of the thread
+ * @rev_group:            fusing revision to @oloop_adjust, @ref_uV and
+ *                        @ceiling row
+ * @num_corners:          number of corners in @ceiling and @floor
+ * @ceiling:              per rev-group, per corner ceiling voltages, NULL to
+ *                        use the fuse corner maximum
+ * @floor:                per corner floor voltages, NULL to use the fuse
+ *                        corner minimum
+ * @interpolate:          interpolate the open-loop voltages between fuse
+ *                        corners
+ * @partial_binning:      the lowest init voltage fuses flag partially binned
+ *                        parts
  * @cl:                   closed-loop parameters, NULL for open-loop only
  * @aging:                silicon aging compensation parameters
  */
@@ -143,13 +159,19 @@ struct cpr_desc {
 	u32			min_soc_version;
 	unsigned int		num_threads;
 	const int		(*oloop_adjust)[CPR_GFX_NUM_FUSE_CORNERS];
+	const int		(*ref_uV)[CPR_GFX_NUM_FUSE_CORNERS];
 	u8			rev_group[CPR_GFX_NUM_FUSE_REVS];
+	unsigned int		num_corners;
+	const int		*ceiling;
+	const int		*floor;
 	u32			cpr_base_voltage;
 	u32			cpr_max_voltage;
 	u16			vreg_step_fixed;
 	const struct cpr_thread_desc **threads;
 	const struct cpr_cl_desc *cl;
 	struct cpr_gfx_aging_desc aging;
+	bool			interpolate;
+	bool			partial_binning;
 };
 
 struct cpr_drv;
@@ -175,6 +197,8 @@ struct cpr_drv {
 	struct regmap		*tcsr;
 	u32			fusing_rev;
 	u32			limitation;
+	u32			force_highest_corner;
+	u32			init_fuse[CPR_GFX_NUM_FUSE_CORNERS];
 	int			offset_uV[CPR_GFX_NUM_FUSE_CORNERS];
 	u32			last_uV;
 	int			fuse_level_set;
@@ -478,6 +502,14 @@ static int cpr_set_performance_state(struct generic_pm_domain *domain,
 	return ret;
 }
 
+static bool cpr_gfx_partially_binned(struct cpr_drv *drv, unsigned int fnum)
+{
+	return drv->desc->partial_binning &&
+	       fnum <= CPR_GFX_BINNING_MAX_FUSE_CORNER &&
+	       (drv->init_fuse[fnum] == CPR_GFX_BINNING_NEXT_CORNER ||
+		drv->init_fuse[fnum] == CPR_GFX_BINNING_SAFE_CORNER);
+}
+
 /**
  * cpr_fuse_corner_init() - Calculate fuse corner table
  * @thread: Structure holding CPR thread-specific parameters
@@ -513,6 +545,25 @@ static int cpr_fuse_corner_init(struct cpr_thread *thread)
 		if (ret)
 			return ret;
 
+		ret = nvmem_cell_read_variable_le_u32(drv->dev,
+						      cpr_fuse->init_voltage,
+						      &drv->init_fuse[i]);
+		if (ret)
+			return ret;
+
+		/*
+		 * A partial binning flag would otherwise raise the higher fuse
+		 * corners through the monotonicity below: use the lowest
+		 * voltage the fuse can encode instead.
+		 */
+		if (cpr_gfx_partially_binned(drv, i)) {
+			fuse->fused_uV = fdata->ref_uV + fdata->volt_oloop_adjust -
+				(BIT(desc->init_voltage_width - 1) - 1) *
+				desc->init_voltage_step;
+			fuse->uV = clamp(roundup(fuse->fused_uV, (int)drv->vreg_step),
+					 fuse->min_uV, fuse->max_uV);
+		}
+
 		/* Re-check if corner voltage range is supported by regulator */
 		ret = cpr_check_vreg_constraints(drv->dev, drv->vreg, fuse);
 		if (ret)
@@ -521,6 +572,8 @@ static int cpr_fuse_corner_init(struct cpr_thread *thread)
 		/* Open-loop voltages must not decrease with the corner */
 		if (fuse->uV < prev_fuse->uV)
 			fuse->uV = prev_fuse->uV;
+		if (fuse->fused_uV < prev_fuse->fused_uV)
+			fuse->fused_uV = prev_fuse->fused_uV;
 
 		prev_fuse = fuse;
 
@@ -622,6 +675,82 @@ static void cpr_cl_apply_offsets(struct cpr_thread *thread)
 	}
 }
 
+/*
+ * Copy the voltages, target quotients and fuse corner, which selects the
+ * mem-acc setting, of corner @src over corner @dst, keeping its frequency.
+ */
+static void cpr_gfx_copy_corner(struct cpr_corner *dst,
+				const struct cpr_corner *src)
+{
+	dst->corner.fuse_corner = src->corner.fuse_corner;
+	dst->corner.uV = src->corner.uV;
+	dst->corner.min_uV = src->corner.min_uV;
+	dst->corner.max_uV = src->corner.max_uV;
+	dst->last_uV = src->last_uV;
+	dst->cl_floor_uV = src->cl_floor_uV;
+	dst->ro_mask = src->ro_mask;
+	memcpy(dst->quot, src->quot, sizeof(dst->quot));
+}
+
+/*
+ * Parts which cannot run at the lowest voltages either run every corner
+ * with the parameters of the highest one, or flag the lowest fuse corners
+ * in their init voltage fuses: NEXT takes the quotients of the next fuse
+ * corner, SAFE those of the next one without a flag, and both take the
+ * voltages of the latter.
+ */
+static void cpr_gfx_binning_override(struct cpr_thread *thread,
+				     const unsigned int *fmax)
+{
+	struct cpr_drv *drv = thread->drv;
+	struct cpr_corner *corners = thread->corners;
+	unsigned int f, j, low, high, safe, src, c, max_fc;
+
+	if (drv->force_highest_corner) {
+		for (c = 0; c < thread->num_corners - 1; c++)
+			cpr_gfx_copy_corner(&corners[c],
+					    &corners[thread->num_corners - 1]);
+		return;
+	}
+
+	if (!drv->desc->partial_binning)
+		return;
+
+	max_fc = min_t(unsigned int, CPR_GFX_BINNING_MAX_FUSE_CORNER,
+		       thread->desc->num_fuse_corners - 2);
+
+	for (f = 0; f <= max_fc; f++) {
+		if (!cpr_gfx_partially_binned(drv, f))
+			continue;
+
+		for (j = f + 1; j <= max_fc; j++)
+			if (!cpr_gfx_partially_binned(drv, j))
+				break;
+		safe = j;
+		src = drv->init_fuse[f] == CPR_GFX_BINNING_NEXT_CORNER ?
+		      f + 1 : safe;
+
+		/* The OPP table stops before the corners to copy from */
+		if (!fmax[f + 1] || !fmax[safe])
+			break;
+
+		low = f ? fmax[f] : 0;
+		high = fmax[f + 1] - 1;
+
+		dev_info(drv->dev, "partial binning: corners %u-%u use quotients of %u, voltages of %u\n",
+			 low, high, fmax[src], fmax[safe]);
+
+		for (c = low; c <= high; c++) {
+			cpr_gfx_copy_corner(&corners[c], &corners[fmax[src]]);
+			corners[c].corner.uV = corners[fmax[safe]].corner.uV;
+			corners[c].corner.min_uV = corners[fmax[safe]].corner.min_uV;
+			corners[c].corner.max_uV = corners[fmax[safe]].corner.max_uV;
+			corners[c].last_uV = corners[fmax[safe]].last_uV;
+			corners[c].cl_floor_uV = corners[fmax[safe]].cl_floor_uV;
+		}
+	}
+}
+
 static void cpr_gfx_corner_aging(struct cpr_thread *thread)
 {
 	struct cpr_drv *drv = thread->drv;
@@ -659,14 +788,16 @@ static int cpr3_corner_init(struct cpr_thread *thread)
 {
 	struct cpr_drv *drv = thread->drv;
 	const struct cpr_desc *desc = drv->desc;
-	struct fuse_corner *fuse;
+	struct fuse_corner *fuse, *prev_fuse;
 	struct cpr_corner *corner, *prev_corner, *end;
 	struct corner_data *cdata __free(kfree) = NULL;
+	unsigned int fmax[CPR_GFX_NUM_FUSE_CORNERS] = { };
 	const struct cpr_thread_desc *tdesc = thread->desc;
 	struct dev_pm_opp *opp;
 	unsigned long freq;
-	unsigned int fnum;
-	int i, level;
+	unsigned int fnum, group;
+	int i, level, prev_uV = 0;
+	bool interpolate;
 
 	corner = thread->corners;
 	prev_corner = &thread->corners[0];
@@ -721,24 +852,50 @@ static int cpr3_corner_init(struct cpr_thread *thread)
 		return -EINVAL;
 	}
 
+	if (desc->num_corners && thread->num_corners > desc->num_corners) {
+		dev_err(drv->dev, "%d corners, only %u described\n",
+			thread->num_corners, desc->num_corners);
+		return -EINVAL;
+	}
+
+	group = desc->rev_group[min_t(u32, drv->fusing_rev,
+				      CPR_GFX_NUM_FUSE_REVS - 1)];
+	interpolate = desc->interpolate &&
+		      drv->limitation != CPR_GFX_LIMITATION_NO_CPR;
+
 	for (i = 0; corner <= end; corner++, i++) {
+		int uV, floor, ceiling;
+
 		fnum = cdata[i].fuse_corner;
 		fuse = &thread->fuse_corners[fnum];
+		prev_fuse = fnum ? &thread->fuse_corners[fnum - 1] : NULL;
+		fmax[fnum] = i;
 
 		corner->corner.fuse_corner = fuse;
 		corner->corner.freq = cdata[i].freq;
-		corner->corner.uV = fuse->uV;
 
-		corner->corner.max_uV = fuse->max_uV;
-		corner->corner.min_uV = fuse->min_uV;
-		corner->corner.uV = clamp(corner->corner.uV,
-					  corner->corner.min_uV,
-					  corner->corner.max_uV);
+		if (interpolate && prev_fuse)
+			uV = cpr_interpolate_linear(prev_fuse->max_freq,
+						    prev_fuse->fused_uV,
+						    fuse->max_freq, fuse->fused_uV,
+						    corner->corner.freq);
+		else
+			uV = fuse->fused_uV;
 
 		/* Open-loop voltages must not decrease with the corner */
-		if (corner->corner.uV < prev_corner->corner.uV)
-			corner->corner.uV = prev_corner->corner.uV;
-
+		if (i)
+			uV = max(uV, prev_uV);
+		prev_uV = uV;
+
+		floor = desc->floor ? desc->floor[i] : fuse->min_uV;
+		ceiling = desc->ceiling ?
+			  desc->ceiling[group * desc->num_corners + i] :
+			  fuse->max_uV;
+
+		corner->corner.min_uV = floor;
+		corner->corner.max_uV = ceiling;
+		corner->corner.uV = clamp(roundup(uV, (int)drv->vreg_step),
+					  floor, ceiling);
 		corner->last_uV = corner->corner.uV;
 
 		if (desc->cl)
@@ -754,6 +911,7 @@ static int cpr3_corner_init(struct cpr_thread *thread)
 	if (desc->cl && desc->cl->offset_map)
 		cpr_cl_apply_offsets(thread);
 
+	cpr_gfx_binning_override(thread, fmax);
 	cpr_gfx_corner_aging(thread);
 
 	return 0;
@@ -1069,6 +1227,142 @@ static const struct cpr_acc_desc msm8996pro_gfx_cpr_acc_desc = {
 	.acc_desc = &msm8996_gfx_acc_desc,
 };
 
+/* Rows: fusing rev 0, revs 1+ */
+static const int msm8998_gfx_ref_uV[][CPR_GFX_NUM_FUSE_CORNERS] = {
+	{ 616000, 740000, 828000, 1024000 },
+	{ 516000, 628000, 752000,  924000 },
+};
+
+static const int msm8998_gfx_oloop_adjust[][CPR_GFX_NUM_FUSE_CORNERS] = {
+	{ 60000, 0, 0, 0 },
+	{ 60000, 0, 0, 0 },
+};
+
+static const int msm8998_gfx_ceiling[] = {
+	716000, 716000, 772000, 880000, 908000, 948000, 1016000, 1088000,
+	724000, 724000, 772000, 832000, 916000, 968000, 1024000, 1088000,
+};
+
+static const int msm8998_gfx_floor[] = {
+	524000, 524000, 532000, 584000, 632000, 672000, 712000, 756000,
+};
+
+static const u8 msm8998_gfx_level_fuse_corner[] = { 0, 1, 1, 2, 2, 3, 3, 3 };
+
+static const struct cpr_thread_desc msm8998_gfx_thread_gfx = {
+	.level_fuse_corner = msm8998_gfx_level_fuse_corner,
+	.num_levels = ARRAY_SIZE(msm8998_gfx_level_fuse_corner),
+	.init_voltage_step = 10000,
+	.init_voltage_width = 5,
+	.num_fuse_corners = 4,
+	.fuse_corner_data = (struct gfx_fuse_corner_data[]){
+		{ .fcd = { .min_uV = 524000, .max_uV = 1088000, .quot_scale = 1 } },
+		{ .fcd = { .min_uV = 524000, .max_uV = 1088000, .quot_scale = 1 } },
+		{ .fcd = { .min_uV = 524000, .max_uV = 1088000, .quot_scale = 1 } },
+		{ .fcd = { .min_uV = 524000, .max_uV = 1088000, .quot_scale = 1 } },
+	},
+};
+
+static const struct cpr_cl_corner_data msm8998_gfx_cl_corners[] = {
+	/* 180 MHz */
+	{ { [4] = 331, [5] = 357, [14] = 115 } },
+	/* 257 MHz */
+	{ { [4] = 467, [5] = 500, [14] = 199 } },
+	/* 342 MHz */
+	{ { [4] = 628, [5] = 665, [14] = 290 } },
+	/* 414 MHz */
+	{ { [4] = 762, [5] = 805, [14] = 397 } },
+	/* 515 MHz */
+	{ { [4] = 964, [5] = 1013, [10] = 1143, [12] = 1138, [13] = 1055 } },
+	/* 596 MHz */
+	{ { [10] = 1306, [12] = 1289, [13] = 1168 } },
+	/* 670 MHz */
+	{ { [10] = 1468, [12] = 1429, [13] = 1256 } },
+	/* 710 MHz */
+	{ { [10] = 1627, [12] = 1578, [13] = 1353 } },
+};
+
+static const int msm8998_gfx_cl_ro_scale[CPR3_RO_COUNT] = {
+	[4] = 2377, [5] = 2571, [10] = 2168, [12] = 2209, [13] = 1849, [14] = 1997,
+};
+
+static const int msm8998_gfx_cl_volt_adjust[] = {
+	90000, 38000, 28000, 8000, 0, 29000, 11000, 0,
+};
+
+static const u8 msm8998_gfx_cl_rev_group[CPR_GFX_NUM_FUSE_REVS] = { };
+
+static const int msm8998_gfx_cl_floor_range[] = {
+	40000, 40000, 40000, 40000, 40000, 40000, 50000, 50000,
+};
+
+static const u8 msm8998_gfx_cl_offset_map[] = {
+	0, 0, 0, 0, 1, 2, 3, 4,
+};
+
+static const struct cpr3_loop_desc msm8998_gfx_cl_loop = {
+	.clock_rate = 19200000,
+	.sensor_time = 1000,
+	.loop_time = 5000000,
+	.idle_clocks = 15,
+	.step_quot_min = 8,
+	.step_quot_max = 12,
+	.count_mode = CPR3_CPR_CTL_COUNT_MODE_ALL_AT_ONCE_MIN,
+	.count_repeat = 1,
+	.num_threads = 1,
+	.threads = &cpr_gfx_cl_thread,
+};
+
+static const struct cpr_cl_desc msm8998_gfx_cl_desc = {
+	.loop = &msm8998_gfx_cl_loop,
+	.corners = msm8998_gfx_cl_corners,
+	.num_corners = ARRAY_SIZE(msm8998_gfx_cl_corners),
+	.ro_scale = msm8998_gfx_cl_ro_scale,
+	.volt_adjust = msm8998_gfx_cl_volt_adjust,
+	.rev_group = msm8998_gfx_cl_rev_group,
+	.floor_range = msm8998_gfx_cl_floor_range,
+	.offset_map = msm8998_gfx_cl_offset_map,
+	.offset_width = { 4, 4, 4, 4 },
+};
+
+static const struct cpr_desc msm8998_gfx_cpr_desc = {
+	.min_soc_version = SOCINFO_VERSION(2, 0),
+	.num_threads = 1,
+	.cpr_base_voltage = 524000,
+	.cpr_max_voltage = 1088000,
+	.vreg_step_fixed = 4000,
+	.oloop_adjust = msm8998_gfx_oloop_adjust,
+	.ref_uV = msm8998_gfx_ref_uV,
+	.rev_group = { 0, 1, 1, 1, 1, 1, 1, 1 },
+	.num_corners = ARRAY_SIZE(msm8998_gfx_floor),
+	.ceiling = msm8998_gfx_ceiling,
+	.floor = msm8998_gfx_floor,
+	.interpolate = true,
+	.partial_binning = true,
+	.cl = &msm8998_gfx_cl_desc,
+	.threads = (const struct cpr_thread_desc *[]) {
+		&msm8998_gfx_thread_gfx,
+	},
+};
+
+/* GFX mem-acc selector bit, TCSR offset 0xf004 (0x1fcf004) */
+static const struct reg_sequence msm8998_gfx_acc_settings[] = {
+	{ 0xf004, 0x1 },	/* fuse corner 0 */
+	{ 0xf004, 0x1 },	/* fuse corner 1 */
+	{ 0xf004, 0x0 },	/* fuse corner 2 */
+	{ 0xf004, 0x0 },	/* fuse corner 3 */
+};
+
+static const struct acc_desc msm8998_gfx_acc_desc = {
+	.settings = msm8998_gfx_acc_settings,
+	.num_regs_per_fuse = 1,
+};
+
+static const struct cpr_acc_desc msm8998_gfx_cpr_acc_desc = {
+	.cpr_desc = &msm8998_gfx_cpr_desc,
+	.acc_desc = &msm8998_gfx_acc_desc,
+};
+
 static void cpr_pd_detach_dev(struct generic_pm_domain *domain,
 			      struct device *dev)
 {
@@ -1209,9 +1503,12 @@ static int cpr_thread_init(struct cpr_drv *drv, int tid)
 
 	rev_group = desc->rev_group[min_t(u32, drv->fusing_rev,
 					  CPR_GFX_NUM_FUSE_REVS - 1)];
-	for (i = 0; i < tdesc->num_fuse_corners; i++)
+	for (i = 0; i < tdesc->num_fuse_corners; i++) {
 		fdata[i].fcd.volt_oloop_adjust =
 			desc->oloop_adjust[rev_group][i];
+		if (desc->ref_uV)
+			fdata[i].fcd.ref_uV = desc->ref_uV[rev_group][i];
+	}
 
 	thread->fdata = fdata;
 	thread->fuse_corners = devm_kcalloc(drv->dev,
@@ -1521,6 +1818,11 @@ static int cpr_probe(struct platform_device *pdev)
 	if (drv->limitation == CPR_GFX_LIMITATION_UNSUPPORTED)
 		return dev_err_probe(dev, -EPERM, "unsupported part\n");
 
+	ret = nvmem_cell_read_variable_le_u32(dev, "cpr_force_highest_corner",
+					      &drv->force_highest_corner);
+	if (ret && ret != -ENOENT)
+		return ret;
+
 	if (desc->cl && desc->cl->offset_map) {
 		ret = cpr_gfx_read_offsets(drv);
 		if (ret)
@@ -1560,6 +1862,7 @@ static int cpr_probe(struct platform_device *pdev)
 static const struct of_device_id cpr3_match_table[] = {
 	{ .compatible = "qcom,msm8996-cpr3-gfx", .data = &msm8996_gfx_cpr_acc_desc },
 	{ .compatible = "qcom,msm8996pro-cpr3-gfx", .data = &msm8996pro_gfx_cpr_acc_desc },
+	{ .compatible = "qcom,msm8998-cpr4-gfx", .data = &msm8998_gfx_cpr_acc_desc },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, cpr3_match_table);
@@ -1579,5 +1882,5 @@ static int __init cpr3_init(void)
 }
 arch_initcall(cpr3_init);
 
-MODULE_DESCRIPTION("MSM8996 GFX Core Power Reduction (CPR3) driver");
+MODULE_DESCRIPTION("MSM8996/MSM8998 GFX Core Power Reduction (CPR3/CPR4) driver");
 MODULE_LICENSE("GPL");

-- 
2.47.3

