Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635264;
	b=GK9DIwo+sRQn/nPsypMHXv7Zt7YuGevHc8BqpdGHw5p80PbFIOyMjjQ4B8g2tnRUTOyy
	 DcOr2sCjV2YrUFU2lI1MAev4bbcZCmPJgj2oGwMiCYe79Jf+gMKLLPpZrhmd7+Nc/Ji4K
	 FakgXMAfcuaKbRjfZRnkXNsrWrR1lkd05m/pKUtncpLxFm9oFP1IMVDm6JzBqhAlsSKXC
	 hzVIcvwiXmBs68GRNSpoXi37k6D6ku2GHwBGKjbTt6kOAMiHxlqSY6mfYvbSD03syL5A+
	 Z6H29fVCaNIb3Jvg/kwVRY55mMg2Hzbsiw+QU5nk5U9ToRoQn1yYNbCsYiM0Z2xRiAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635264;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Is26AWKRB3/Ez9CM8ucoGNVUYNWurotDAomYhe8eqUU=;
	b=zTqfGBWk4MecDwLxG2FUTEaaAH+KnoUOGuBb7JHx3E+g28nOF8wvNGwB5yfDstA9I0f2
	 d6grnFI9U9FDXkhaYwxWCqVEzz006P/v2iaHsDcEijL5znvSMQjsnSsBVEfYrG3L3tLsk
	 xqnC1JkWM1MkYwQ35kVYdEToyn2gSixMKmEekJ1nixQlcO1Nr/jkHSwCKTDuJiXztPzCt
	 EE5UKgKh8K8R3Go8GALQyYP4kClZ5SGkRle1Mi1pwZilpJGazfvy1c/Rmv90bsP1mYfw+
	 BGCUjG7hu1/46/UDjRQ8ZMIUEwJsn7YZiANsgNJpoRXU3PySVmZVIKMBAm4NRJ3WIlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="a8pL0d/W";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ct3mlIo+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 271C960A260E
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 271C960A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a8pL0d/W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ct3mlIo+
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJXGp23158631
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Is26AWKRB3/Ez9CM8ucoGNVUYNWurotDAomYhe8eqUU=; b=a8pL0d/WLHg+YWaP
	icPc95EQdP6PY9+To9IURRnF9ApbT5N3wXCiJ1EUnrFNoQ4RIMyQFvTaoDQpRt9d
	NRyaMnEOKFwRfxaZEPLt5pAV88JlIWgkEusoobaFEy4QzTC6DuN/uEgqsCNzejNt
	vqumoEDykbWueDGRb1Qy69TxS0CQ4OKErBLPSPHKNBALmYn4cYZvVk0+Hq5gYH8q
	z61JB8Qp/P2oagvb6pGw86KM859Z0pWLmRb3aKLAkwN+qTiPkCb3CA8/FEDc6Qu5
	26K9caFMMiV0F2fwZNHOcwVRrAr/uxvbfFqbm0ixw2A4lM5wYPXw5dtr9BnlLnxW
	64XOaw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb3c8m6r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:42 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94c92342b0dso350297785a.2
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635261; x=1798240061; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Is26AWKRB3/Ez9CM8ucoGNVUYNWurotDAomYhe8eqUU=;
        b=Ct3mlIo+QtU3JkmrNnrSyFOCcVkv7k8PthChzk4U+oMRYPWAdvQxmsJZ6bXXh3KIKq
         Edvirr5n9u+FRADtQlgNo0dSNZue//vElmgLCbNThfZdD0BDxiE4m3vQ+aYYOyCX9AqF
         eBqCUbf2cvDZXDS1TmWDqmg8r+irg4vXB5YLqAvy3U28M5f461ega1FFI5O81bBWUYFR
         yxCKZDV/OSKcAGzsQog14jguoq66XYhOwRD8HzJPgms1+Q27Y6/XMZnu5dZTBMtN4Y92
         0tXpbirlSvE81W9IZ9ikZ9QvUeyx7/qkGxSUDmbuy5TK5vdmjkSxZY9TVFqdIrsvkF2b
         VcPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635261; x=1798240061;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Is26AWKRB3/Ez9CM8ucoGNVUYNWurotDAomYhe8eqUU=;
        b=dW6V9nwBXuGxyB4X2wyGQ9sfydxS1BFBMJMTLOwpxaDRutdRrl982efRpp8nMLfGKN
         eFsGX82F8FIyd7van10yiRQuBKsa6iw8bmwZveJK6lcgiNJXKots06IwogNfj8ea8grK
         1K6fjCTtZF2cyP6mI+ruMcnoGtvTK267HBsqEwtCBzVCLxbUblVojQAZxW6j6387gO0u
         1xYSTpUqRQ8FZIsw5s1l2u+3fahlEkZ5tHHL436xVXR81v8PIGIbIUKqTfqRBH+guerj
         wIdLO2Ax3auoUYv0RXo08xH4oMWz11kSK1EE0df9PkJH3SD4RU6AlI3t/jxBTLTGWroN
         Qpqw==
X-Forwarded-Encrypted: i=1; AL+hErGmF14JzJAyQHMd5lSTdHua6BrtyojEQ7L1HNlijUoJaiKxDWQqMRKKU7gN3kX29zPT1jDr9J1KjQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE3tf+juprLD66ocqTE5mn+7Va0TEiIAv0VHknkGjQ6DeJgIewI
	hGmiMTMOobNvvXnJtoKWap4IQ29Sqwc5ev0uf9s5B5ZUBzOyRfaGmM5/MqzH+3sPZ8n04RQIABD
	wZjcDfLcJmst9PTzfvCeFVyjewIOyW8Go7GWExFkbbk5U2IElYpjQS/4P4DBxaw==
X-Gm-Gg: AZFdTZd9Od4oeluU7HhDvGhzFHcJCAW53BszSzhOyW3dtkJ6A4lAbPA/ZBznSQTGkwK
	uiKIKw0EQ/DERXyUX0vUnZv8spkk1d+XBJLCGYVcCcn235fCcegh8lyK4GJ8RiHgpxcpHeKOFW/
	vDpY1iClBUFhUbskooP+BwlQaNMS3wNdeYUF3wG0mejCmKU0VMf8BbCGftrqekaTXiH0a7C6JoS
	tjG1WI+BRBuZN3T+zaTKgvU4sWN0C5/KgT+F8nBCIIqTTxYgm3tcKLQN7mQN98YrwOxLPWDx4um
	F6eefcHrx/zqVZpfP3ZeFaQDFh2WQXZE4Hpt19HlvGPlj5iEeReheS2IcPiF607e5SWk+MFjaqJ
	+ivjCg6z6FZRbwYh2SVE5MiBhbRb9rHwLsV36t3kX0y0COrBZ2tuexsdK6W/yM9UynvJEv//jMJ
	U5SrrM2/4NNlx7HlHomdGCCirBQV64w1qfW8dCyBYAgbttuS772nn/Ovx35UGtIkTR3ydDjCoZ
X-Received: by 2002:a05:620a:44d6:b0:94a:7baf:a2cd with SMTP id af79cd13be357-951d9cb373amr16818385a.8.1797635261411;
        Fri, 18 Dec 2026 15:07:41 -0800 (PST)
X-Received: by 2002:a05:620a:44d6:b0:94a:7baf:a2cd with SMTP id af79cd13be357-951d9cb373amr16811085a.8.1797635260793;
        Fri, 18 Dec 2026 15:07:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:22 +0200
Subject: [PATCH v16 38/70] pmdomain: qcom: cpr3-gfx: run the closed loop on
 MSM8996Pro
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
Message-Id: <20261219-cpr3-gfx-v16-38-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3729;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=DMrMUp73i5pIFzhargtk8Y8k8ZuG690CUKCLEq2C/hM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwyGptLiEAMEVPQUkvAjpcCFf3QVSwql0Qe/
 qKk74j2UNqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8MgAKCRCLPIo+Aiko
 1SPjB/9y+2VKdyvHQ5QNBr7ax7090z4FRjLijuoQdqYr4K2voWF24pWSwHldlHflhM+/oM1rCwW
 YkJeeqpVbFoVrPZsuAG1KWV0OZ6XZUWDp6NS8PT8R+OwHaQhBxFfGt/7lnb4APA61qzLGiVT9v6
 3kLAoUIACb4N9/Poq0OsjGDjTqwVX6LuRcSgzHZPtbkTUMUk5NVcyrOBRrtnTxIAm/Ae4FwRAYa
 P/QXGRUt8c29RJSWXQpGmygpLdfsJhXQjbrSaKK/bOCWhNrChQnNzQi/dRjvlokCS6ROMLc3ypt
 /WGLeisR0HAQuTbsR/409JUlewM2OayQPMGaNFdljudqgp+U
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: NFD2rBKS13GwAk5eQ-86tagZs74OvKyf
X-Authority-Analysis: v=2.4 cv=Sa9i5fRu c=1 sm=1 tr=0 ts=6b25bcbe cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=jPCs34KT9dQ0Sua5YO8A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: NFD2rBKS13GwAk5eQ-86tagZs74OvKyf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX0qa92U1uTDn7
 50M4C1qKrqJg/lysmXK9ASoHhfGt/OrAGLP52doIRKMZOsHNCWYGG/+l2mfHmudaPNu6vURQZwb
 DCOY2peogpx1Yn00nhDc8VYMtuKflDA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX4w2Tr8hL1AEO
 yWxiQSZkKfCJYqn3p7+GX77UsEoJXbUiQ4WpHTpGF87HZelf1WCtiv7LrUysql9MfA/rRunh0S2
 TFfc/DMvf+jZySm7Q6EjQyGCF2m06GztAac1yrxJT6pcYxLp8so7IbUswjIfCWhJ2W7F5VyfvSe
 +gOa6CaFxu6Byi/trD6ktFAdIV3comx+a5tdgSN4E7UEfU3EciOFq4+xBYu8nAonBdeCgwpgXhW
 qce09+AcHmLciSDtusj9JMrRrxRQ+RKov2CKaoGUExbYjqfWkiSKWSEdXq5pdq6JrDAp+/Sx8gT
 w1C6Snc5zFLlLwBpRRsmJMZ2SovNWARAokDgEHVWqoDLo8HpzUMiXxryyvWurSzAUeq5KmOWuUm
 RI6IgfRBXpuHJLw0QGlvisMRrXAVf2gj+5x6+ZOixGqfAqOd3PayE/jKfW3rcfnKQAjG590pMUu
 +GiAUxrGvCAy7I3AWlA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 malwarescore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

MSM8996Pro runs the GPU rail at its open-loop voltages because the
driver has no closed-loop data for it. The vendor driver runs the loop
there, with the MSM8996 target quotients plus one more corner for
652.8 MHz. Without the loop the aging sensor cannot be measured either,
so the part also carries the full aging margin.

The Pro data differs little from MSM8996. Every fusing revision uses
the adjustments MSM8996 applies from fusing revision 3 on, with -35 mV
at 652.8 MHz, and the fused SVS and Turbo offsets apply from revision 0.
Extend the MSM8996 tables with the 652.8 MHz corner, which MSM8996
never reaches, and describe the Pro loop with them.

On a db820c the MSM8996 tables were checked to produce the same
values. The Pro loop has not been tested on hardware yet.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr3-gfx.c | 29 ++++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr3-gfx.c b/drivers/pmdomain/qcom/cpr3-gfx.c
index 9fd7d2470e5d..6fb4435f3e64 100644
--- a/drivers/pmdomain/qcom/cpr3-gfx.c
+++ b/drivers/pmdomain/qcom/cpr3-gfx.c
@@ -855,6 +855,8 @@ static const struct cpr_cl_corner_data msm8996_gfx_cl_corners[] = {
 	{ { [6] = 669, [7] = 629, [8] = 886, [9] = 864, [10] = 924, [11] = 911 } },
 	/* 624 MHz */
 	{ { [6] = 771, [7] = 725, [8] = 984, [9] = 970, [10] = 1036, [11] = 1024 } },
+	/* 652.8 MHz, MSM8996Pro only */
+	{ { [6] = 908, [7] = 868, [8] = 1118, [9] = 1106, [10] = 1179, [11] = 1174 } },
 };
 
 static const int msm8996_gfx_cl_ro_scale[CPR3_RO_COUNT] = {
@@ -863,9 +865,9 @@ static const int msm8996_gfx_cl_ro_scale[CPR3_RO_COUNT] = {
 };
 
 static const int msm8996_gfx_cl_volt_adjust[] = {
-	45000, -5000, 20000, 20000, 30000, 10000, -5000,
-	30000, 60000, 40000, 40000, 45000, 25000, 35000,
-	    0, 30000, 10000, 10000, 45000, 25000, 25000,
+	45000, -5000, 20000, 20000, 30000, 10000, -5000, -35000,
+	30000, 60000, 40000, 40000, 45000, 25000, 35000, -35000,
+	    0, 30000, 10000, 10000, 45000, 25000, 25000, -35000,
 };
 
 static const u8 msm8996_gfx_cl_rev_group[CPR_GFX_NUM_FUSE_REVS] = {
@@ -873,11 +875,11 @@ static const u8 msm8996_gfx_cl_rev_group[CPR_GFX_NUM_FUSE_REVS] = {
 };
 
 static const int msm8996_gfx_cl_floor_range[] = {
-	70000, 70000, 75000, 80000, 90000, 95000, 100000,
+	70000, 70000, 75000, 80000, 90000, 95000, 100000, 100000,
 };
 
 static const u8 msm8996_gfx_cl_offset_map[] = {
-	2, 2, 2, 2, 0, 0, 4,
+	2, 2, 2, 2, 0, 0, 4, 4,
 };
 
 static const struct cpr3_loop_thread_desc cpr_gfx_cl_thread = {
@@ -914,6 +916,22 @@ static const struct cpr_cl_desc msm8996_gfx_cl_desc = {
 	.offset_min_rev = 4,
 };
 
+static const u8 msm8996pro_gfx_cl_rev_group[CPR_GFX_NUM_FUSE_REVS] = {
+	2, 2, 2, 2, 2, 2, 2, 2,
+};
+
+static const struct cpr_cl_desc msm8996pro_gfx_cl_desc = {
+	.loop = &msm8996_gfx_cl_loop,
+	.corners = msm8996_gfx_cl_corners,
+	.num_corners = ARRAY_SIZE(msm8996_gfx_cl_corners),
+	.ro_scale = msm8996_gfx_cl_ro_scale,
+	.volt_adjust = msm8996_gfx_cl_volt_adjust,
+	.rev_group = msm8996pro_gfx_cl_rev_group,
+	.floor_range = msm8996_gfx_cl_floor_range,
+	.offset_map = msm8996_gfx_cl_offset_map,
+	.offset_width = { 0, 3, 0, 4 },
+};
+
 static const struct cpr_desc msm8996_gfx_cpr_desc = {
 	.min_soc_version = SOCINFO_VERSION(3, 1),
 	.num_threads = 1,
@@ -1026,6 +1044,7 @@ static const struct cpr_desc msm8996pro_gfx_cpr_desc = {
 	.cpr_max_voltage = 1065000,
 	.vreg_step_fixed = 5000,
 	.oloop_adjust = msm8996pro_gfx_oloop_adjust,
+	.cl = &msm8996pro_gfx_cl_desc,
 	.aging = {
 		.sensor = {
 			.sensor = 29,

-- 
2.47.3

