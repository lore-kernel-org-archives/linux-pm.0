Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635244;
	b=KvnZ2B/sMvSGPW4l97k7BonbhxEfWt+gLrBuDgZ9VacxA3+Y0MhdNTXmzXnzbv1HvaFs
	 N78YNAKDviK9i62+HEL2UFfdItrSCnQpI3Hjht4++ks8/1dZhK6hgQVk9b//Rp7IRhuIV
	 O1Ewd3bVshP7ZPzEBFE10xu/HbyGE9P91ODpC820ygbFSyWZ3Xj4P5MswQs9debDwmQRd
	 o0Ivw/OnIfyd+yrhEZMmwTLmrGBFhvuJxys5rAByUf6O+Zwax5JX5RMzbLNqrJw3SKM5s
	 eNcdK9tIN654bv1um/v9GeN1vBYU5NlGnqzPqQxJRxX9OnYmfwj1TU26Ti9AGkjpWkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635244;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=viTgZgzWqQttBk+EwBtMe8DbAw7naR0jrraW8uwJB2g=;
	b=VfuNsnWMhxOy5uWvoZM1+f1Qwqic1gOzSmJ5SGIslaacEvae6eDcucyeWgfWg7oOUSB4
	 Q0LPzS8M/2eYHnvzb7ct+DzsxKy0GSNwhTAxohihcIQmA4WXXHPUQ95iBNPxxMmdU2HKP
	 4GmngS2e63dId42Kg+r/aQNZIvPtFxtlF/LWbp5cK+dgk7lBf/nYuiuyvaPQvzyDTSaID
	 ajDZVYl0gb3ut1z7GkSLv3DF2Ac8PG/n4WyIOtheglzgzB6p9E9P1yPNF50SiG2nvn6TW
	 1WzctaY5mfrMLgATe9ZhWN2w5pYwIWF3PiF/8ReOfvifwpm2c44bR22UsRCH9/HNnig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TYy5hFcZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gqTUtPS/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE53606A680
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDE53606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TYy5hFcZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqTUtPS/
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQTD83678689
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	viTgZgzWqQttBk+EwBtMe8DbAw7naR0jrraW8uwJB2g=; b=TYy5hFcZ10qbs5Yi
	M1ZhP4hEafenVPWb+zJBcleG6W2EfYpO0oNJB3VHqWD95TVZccGppG7PvpVV/H93
	hvYWK8K0LQHmElNIR7taHUWB4hjsp1pmwcjZFS5IDSZwpnnhENKUWY5q1Hsl4zDS
	m+F9PI7IELdEkt9h+nw3nUKNR1VHMaxKk0XLPO72CZgVFq/JDVYOY6sHvT+A/KTF
	y7TrqeMXYl+uxB4/Zbn7WmG8bmvI48eeE4nWPGTne0h4ZTix4I5wsH+jH2x3vv1m
	HnbSbd4QtF6gARWUn/PBhfXiYjhZJ/ae0iYstASqIOMtJuVAl9iNaf+Ww9uR34Xg
	WF3C7Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf187h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:22 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a7d3639f5so441152385a.0
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635242; x=1798240042; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=viTgZgzWqQttBk+EwBtMe8DbAw7naR0jrraW8uwJB2g=;
        b=gqTUtPS/KHvLoL7ptk/kH/E5O/nKuVyH6Y09UqpzduXd0Lo/P1CQqxxLpxvDP4atxu
         paLl9oP23u3IrUiGN3wBqFOsyhXoCCPmWaR60TSHe79lkyPMoXEbUgAKqqKmIwAoDXE5
         aVuK2cW5iXpkC8vSXMn30+TluLdsSYab7NwUXrNVwQ797non06tWV/p4ActWDl4hPsdt
         zQy9B/FlcQZdbKo0kzv6bU/IFt7dLISIG/ijKjHrACNNPMt77hGB713xgBxZ60ZUvJGv
         yWnRqyV48SQMScxEtbbyOm9o2zQPchz9jmDHFs6SACX1I5WmFf9EBOQerLBtnxdkJi0l
         hJbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635242; x=1798240042;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=viTgZgzWqQttBk+EwBtMe8DbAw7naR0jrraW8uwJB2g=;
        b=KS1gNyKnQ7CLIt73ykHbMX/KbiDsBeJ5XuDchUUxmzhTcCAga2Slvd2j+ShUr5OcX0
         6O+uNqoNqjUyTtIcpPGEAjRSDj2YgvAC1uklvWZCBIEFvFZ3WNpdlcD/BJYHvnwDVQT3
         7I/Tt60dyLPSw1oLc2QuwCPmXyZHmhmiBGLqmTKATyAoFul+Y3/K2Ip/LB5HrxKUS6oy
         hRDoIlFcf2mW7qGuGfXgsRoCEy6HMwhOEgiOuiLm8i48K1JdRmawocG47rvjtwEXZ8JP
         vexdCUAcAMMX0pXesOYLV2EMKuW7EEw1xu4SkjBNNCkplIO+rcEGDl95nT7FMV4/K0we
         qj1Q==
X-Forwarded-Encrypted: i=1; AL+hErGti1v4enK2xUglrkhFuqmhELn1GHDFBqHxgfWAb4Waq7cvy+IxqA6iAHo8qETE4mDO2uf6xFVpWQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGb2N4h1ZzBWQhe+PDTBrPtkPV/b3cUeea+UBlqPgaUJ+6qQ7Uz
	dExVuLWOPp422XGb7iS4ehkubhPfyR7SVIKObSRPR0dPCSVEsmhs0SEB7zRdjdgO4EI5tSeP7F0
	CkfjXli3OxION7N3K1bXdXi6/fn5PwVUmxsNhG0RnrEAuoECiBJlBjgJpSKqxfA==
X-Gm-Gg: AZFdTZemUFd0aqch/ZLFt3YjwqbiRdyt9MK3y3cyaqPycMXEQthxgSRrSf4ySUkTrnD
	oNAnwV6tNqoKACeNaUarzpnWb2Rm1rxlFZxNOROruS0vtBy8GwfSLIAgIxYAuobToG5vbFIuhLM
	hJhMqubQNDTSYYEyE1AxzP/JftNTWyasEJZFJBd6B9ejmwwcdlETa2kbsTkDXY5ssySHAtq5yTO
	1kHknnER4Q98THlD+B6eGFg9rgHXOW0DJ50JJpLFhHSwSQh32CYXUHicSzyJ14pYT+TYmaJm0Vr
	K3aAXjiC4kWWIkxfdHNHvakhx8giJwWAOHHGDru22YQO/TVAEAxoUHsDZ5FBa8YcqyLTBeseuUX
	vLME0VExiSwm8jPo79KDEkC0TYsgvBbEuVX73yNbMukQI0T/7rpHxSZ0twbhAPIJq2P5vFIwQeo
	n0H2obh/E+EXejtl+PG5SPbORkSOIdwHLG3zN87yfILfCmyJkaTEitPyZr2VPjCDShmlEIiIdZ
X-Received: by 2002:a05:620a:c42:b0:94e:c1dc:dfb8 with SMTP id af79cd13be357-951e08b3bdamr4824885a.61.1797635241738;
        Fri, 18 Dec 2026 15:07:21 -0800 (PST)
X-Received: by 2002:a05:620a:c42:b0:94e:c1dc:dfb8 with SMTP id af79cd13be357-951e08b3bdamr4814985a.61.1797635241159;
        Fri, 18 Dec 2026 15:07:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:13 +0200
Subject: [PATCH v16 29/70] pmdomain: qcom: cpr-common: add the CPR3
 software closed loop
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
Message-Id: <20261219-cpr3-gfx-v16-29-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=11825;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=iX66bo/X0sWrgVAP2vHfE4q8Ul0jSlh6WhwpUT4SyFs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwt/LXYzlTQOnjzBKKx7FI9z5qWvXEXvZ9OV
 mtMMTowW1eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8LQAKCRCLPIo+Aiko
 1fpWCACYkqWq1I29OceGewsDfxJzAbONA0dqcOzeXkz7T1yqcsnhbGQoebQJFeayjI00HKoTwNC
 WUOSo/rgMQIKRAAYvYE7ZrwUJsJ/VW3tsxJAzrmwHOCqGstJc6Z2caKuDcCod4jKbKtqmnYQmW0
 pTBWD68JE30kQj/ovwv8S1HS4v61i1UgraCEsu86PTeoXIwOHJ7utwp0IgRp93QPnML+vuSYSbU
 h0CKZ1ZcNrF/vEClyp7r0gMVua+Q8uklc9xOYmMV5rCunAx8tWMttywkBMV3QkLBK2NMB60O4W6
 7xRH2zVP1O52yAqmiinBUN2bl8ow5PJIpzCyRsYvjvzbtxzU
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25bcaa cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=Rb0a9yE6iIZVlxDLFtkA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX7FILmSN/DzaT
 2xYw7ABTCm87rY1CBAi2aQ12flCDnOUlr0OurvGszSwZJdADH2uho1ZiOtHAmOcgmw7LnSRdWC+
 It0T6FM51wxM1nsk1tOHvMgPnRfhNC8=
X-Proofpoint-ORIG-GUID: ps6Jy6xqF2yqyh1ATrBOK7Inwj5gmhou
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXzuy2E+6yEesu
 7iOnTJ/QrQQGICSOKaxvDQsl6kEfc4PDAj5nL6losPNoWELqnHSlcrfxIeYvT432PAgGXf/ik0b
 L0zM8tcO65uQFVLAgvdr7dkMQXgJs3zq+m+TehLDmFH72gL93w2IPw53HKazUHQOnkxDmgHU1X+
 Jb3LU7pfP1+o1csQdC930cW7sEGv63u2My+zigieI+u5+D9O+Y+QiP/oGmgdx/1ZzImlRM5BXtG
 boxXB0HhhARdUhDPwbpl3Ks7S5pjfPHWdiQxUju25zTMZEIV5Q93qsr1F6TxmYlrTiNh5mZ4NR9
 v5qiwbQkVH+hKbYjJnDBQl4nWn5VcID0EHbvPnL2V1yglaZXjXm1/QX30gu15ohKY3bSE807G2s
 OVHMxiGwc5Z/CkrersgTNJBDOiSDmDhGSvNl6IlT9WagxdK+hva8xrMDWWn1bG+X9uDpuQObb2w
 Gurv/yM+FH2HhIylUaQ==
X-Proofpoint-GUID: ps6Jy6xqF2yqyh1ATrBOK7Inwj5gmhou
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The GFX and CPU CPR3 drivers that follow both run a software closed
loop on their controllers: the controller setup, the target
programming, the arming of the step requests and the CONT_CMD
handshake. Only the number of threads and the timers of the controllers
capable of HW closed loop differ, and a single implementation means
fixes are made once.

Add the loop to cpr-common, described by the controller timing and the
per-thread sensor ranges and thresholds, and leave the choice of the
voltage step and its limits to the drivers.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 216 +++++++++++++++++++++++++++++++++++++
 drivers/pmdomain/qcom/cpr-common.h |  85 +++++++++++++++
 2 files changed, 301 insertions(+)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 7bb5457683dc..7a44cd6ee00a 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -4,6 +4,7 @@
  * Copyright (c) 2019, Linaro Limited
  */
 
+#include <linux/bitfield.h>
 #include <linux/bitops.h>
 #include <linux/clk.h>
 #include <linux/debugfs.h>
@@ -395,5 +396,220 @@ int cpr_check_vreg_constraints(struct device *dev, struct regulator *vreg,
 }
 EXPORT_SYMBOL_GPL(cpr_check_vreg_constraints);
 
+static void cpr3_write(struct cpr3_loop *loop, u32 offset, u32 value)
+{
+	writel(value, loop->base + offset);
+}
+
+static u32 cpr3_read(struct cpr3_loop *loop, u32 offset)
+{
+	return readl(loop->base + offset);
+}
+
+/**
+ * cpr3_loop_init() - set a CPR3 controller up for a software closed loop
+ * @loop:    loop state
+ * @base:    controller registers
+ * @desc:    loop parameters
+ * @ro_used: mask of the ROs any corner may use
+ *
+ * Controllers capable of HW closed loop time the loop with their mid and
+ * up/down timers and get their HW closed loop disabled.
+ */
+void cpr3_loop_init(struct cpr3_loop *loop, void __iomem *base,
+		    const struct cpr3_loop_desc *desc, u32 ro_used)
+{
+	unsigned int t, i;
+	u64 temp;
+	u32 gcnt;
+
+	loop->base = base;
+	loop->desc = desc;
+
+	/* GCNT == 0 means one reference clock cycle */
+	temp = (u64)desc->clock_rate * desc->sensor_time;
+	gcnt = DIV_ROUND_UP_ULL(temp, NSEC_PER_SEC) - 1;
+	for (i = 0; i < CPR3_RO_COUNT; i++)
+		if (ro_used & BIT(i))
+			cpr3_write(loop, CPR3_REG_GCNT(i), gcnt);
+
+	temp = div_u64((u64)desc->clock_rate * desc->loop_time, NSEC_PER_SEC);
+	if (desc->up_down_delay) {
+		cpr3_write(loop, CPR3_REG_CPR_TIMER_MID_CONT, temp);
+		temp = div_u64((u64)desc->clock_rate * desc->up_down_delay,
+			       NSEC_PER_SEC);
+		cpr3_write(loop, CPR3_REG_CPR_TIMER_UP_DN_CONT, temp);
+	} else {
+		cpr3_write(loop, CPR3_REG_CPR_TIMER_AUTO_CONT, temp);
+	}
+
+	cpr3_write(loop, CPR3_REG_CPR_CTL,
+		   FIELD_PREP(CPR3_CPR_CTL_IDLE_CLOCKS, desc->idle_clocks) |
+		   FIELD_PREP(CPR3_CPR_CTL_COUNT_MODE, desc->count_mode) |
+		   FIELD_PREP(CPR3_CPR_CTL_COUNT_REPEAT, desc->count_repeat));
+
+	cpr3_write(loop, CPR3_REG_CPR_STEP_QUOT,
+		   FIELD_PREP(CPR3_CPR_STEP_QUOT_MIN, desc->step_quot_min) |
+		   FIELD_PREP(CPR3_CPR_STEP_QUOT_MAX, desc->step_quot_max));
+
+	for (t = 0; t < desc->num_threads; t++) {
+		const struct cpr3_loop_thread_desc *tdesc = &desc->threads[t];
+
+		for (i = tdesc->sensor_first; i <= tdesc->sensor_last; i++)
+			cpr3_write(loop, CPR3_REG_SENSOR_OWNER(i), t);
+
+		cpr3_write(loop, CPR3_REG_THRESH(t),
+			   FIELD_PREP(CPR3_THRESH_CONS_DOWN, tdesc->consecutive_down) |
+			   FIELD_PREP(CPR3_THRESH_CONS_UP, tdesc->consecutive_up) |
+			   FIELD_PREP(CPR3_THRESH_DOWN_THRESH, tdesc->down_threshold) |
+			   FIELD_PREP(CPR3_THRESH_UP_THRESH, tdesc->up_threshold));
+
+		cpr3_write(loop, CPR3_REG_RO_MASK(t), CPR3_RO_MASK);
+		loop->ro_mask[t] = CPR3_RO_MASK;
+	}
+
+	if (desc->up_down_delay)
+		cpr3_write(loop, CPR3_REG_HW_CLOSED_LOOP,
+			   CPR3_HW_CLOSED_LOOP_DISABLE);
+
+	cpr3_write(loop, CPR3_REG_IRQ_EN, 0);
+	cpr3_write(loop, CPR3_REG_IRQ_CLEAR, CPR3_IRQ_UP | CPR3_IRQ_DOWN);
+}
+EXPORT_SYMBOL_GPL(cpr3_loop_init);
+
+void cpr3_loop_enable(struct cpr3_loop *loop, bool enable)
+{
+	u32 val = cpr3_read(loop, CPR3_REG_CPR_CTL);
+
+	val &= ~CPR3_CPR_CTL_LOOP_EN;
+	if (enable)
+		val |= CPR3_CPR_CTL_LOOP_EN;
+	cpr3_write(loop, CPR3_REG_CPR_CTL, val);
+	loop->on = enable;
+}
+EXPORT_SYMBOL_GPL(cpr3_loop_enable);
+
+/**
+ * cpr3_loop_set_targets() - program the measurement targets of a thread
+ * @loop:    loop state
+ * @thread:  CPR thread
+ * @ro_mask: ROs the thread does not measure
+ * @quot:    target quotient of each RO
+ */
+void cpr3_loop_set_targets(struct cpr3_loop *loop, unsigned int thread,
+			   u32 ro_mask, const u32 *quot)
+{
+	unsigned int i;
+
+	for (i = 0; i < CPR3_RO_COUNT; i++) {
+		if (!(ro_mask & BIT(i)) && quot[i] != loop->quot[thread][i])
+			cpr3_write(loop, CPR3_REG_TARGET_QUOT(thread, i),
+				   quot[i]);
+		loop->quot[thread][i] = quot[i];
+	}
+
+	if (ro_mask != loop->ro_mask[thread])
+		cpr3_write(loop, CPR3_REG_RO_MASK(thread), ro_mask);
+	loop->ro_mask[thread] = ro_mask;
+}
+EXPORT_SYMBOL_GPL(cpr3_loop_set_targets);
+
+/* Arm the step requests the rail can still follow */
+void cpr3_loop_arm(struct cpr3_loop *loop, bool can_up, bool can_down)
+{
+	loop->irq_en = (can_up ? CPR3_IRQ_UP : 0) |
+		       (can_down ? CPR3_IRQ_DOWN : 0);
+
+	cpr3_write(loop, CPR3_REG_IRQ_CLEAR, CPR3_IRQ_UP | CPR3_IRQ_DOWN);
+	cpr3_write(loop, CPR3_REG_IRQ_EN, loop->irq_en);
+}
+EXPORT_SYMBOL_GPL(cpr3_loop_arm);
+
+#define CPR3_LOOP_TOGGLE_TIMEOUT_US	200
+
+static void cpr3_loop_cont(struct cpr3_loop *loop, bool ack)
+{
+	cpr3_write(loop, CPR3_REG_IRQ_CLEAR, CPR3_IRQ_UP | CPR3_IRQ_DOWN);
+	cpr3_write(loop, CPR3_REG_CONT_CMD,
+		   ack ? CPR3_CONT_CMD_ACK : CPR3_CONT_CMD_NACK);
+}
+
+/**
+ * cpr3_loop_request() - get the step requested by the controller
+ * @loop: loop state
+ *
+ * Interrupts which cannot be acted upon are handled here: they arrive with
+ * the loop stopped, while a thread is still measuring, or with no request
+ * at all when HW and SW got out of sync.
+ *
+ * Return: the requested step, CPR3_LOOP_NONE when there is nothing to do;
+ * the up request wins when both are set. A step has to be completed with
+ * cpr3_loop_ack().
+ */
+enum cpr3_loop_request cpr3_loop_request(struct cpr3_loop *loop)
+{
+	unsigned int t;
+	u32 status;
+
+	if (!loop->on) {
+		cpr3_loop_cont(loop, false);
+		return CPR3_LOOP_NONE;
+	}
+
+	status = cpr3_read(loop, CPR3_REG_IRQ_STATUS);
+	if (!(status & (CPR3_IRQ_UP | CPR3_IRQ_DOWN))) {
+		cpr3_loop_enable(loop, false);
+		readl_poll_timeout(loop->base + CPR3_REG_CPR_STATUS, status,
+				   status & CPR3_CPR_STATUS_BUSY, 10,
+				   CPR3_LOOP_TOGGLE_TIMEOUT_US);
+		cpr3_write(loop, CPR3_REG_IRQ_CLEAR,
+			   CPR3_IRQ_UP | CPR3_IRQ_DOWN);
+		readl_poll_timeout(loop->base + CPR3_REG_IRQ_STATUS, status,
+				   !(status & (CPR3_IRQ_UP | CPR3_IRQ_DOWN)),
+				   10, CPR3_LOOP_TOGGLE_TIMEOUT_US);
+		cpr3_loop_enable(loop, true);
+		return CPR3_LOOP_NONE;
+	}
+
+	for (t = 0; t < loop->desc->num_threads; t++) {
+		if (cpr3_read(loop, CPR3_REG_RESULT0(t)) & CPR3_RESULT0_BUSY) {
+			cpr3_loop_cont(loop, false);
+			return CPR3_LOOP_NONE;
+		}
+	}
+
+	return status & CPR3_IRQ_UP ? CPR3_LOOP_UP : CPR3_LOOP_DOWN;
+}
+EXPORT_SYMBOL_GPL(cpr3_loop_request);
+
+/**
+ * cpr3_loop_ack() - complete a step request
+ * @loop:     loop state
+ * @up:       the request was an up one
+ * @stepped:  the rail moved
+ * @can_up:   the rail can still go up
+ * @can_down: the rail can still go down
+ *
+ * A request in one direction makes the opposite one possible again.
+ */
+void cpr3_loop_ack(struct cpr3_loop *loop, bool up, bool stepped,
+		   bool can_up, bool can_down)
+{
+	u32 irq_en = loop->irq_en | (up ? CPR3_IRQ_DOWN : CPR3_IRQ_UP);
+
+	if (!can_up)
+		irq_en &= ~CPR3_IRQ_UP;
+	if (!can_down)
+		irq_en &= ~CPR3_IRQ_DOWN;
+
+	if (irq_en != loop->irq_en) {
+		loop->irq_en = irq_en;
+		cpr3_write(loop, CPR3_REG_IRQ_EN, irq_en);
+	}
+
+	cpr3_loop_cont(loop, stepped);
+}
+EXPORT_SYMBOL_GPL(cpr3_loop_ack);
+
 MODULE_DESCRIPTION("Core Power Reduction (CPR) common");
 MODULE_LICENSE("GPL");
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index 575d4409e89e..1e410803bcad 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -7,6 +7,8 @@
 #include <linux/pm_opp.h>
 #include <linux/regulator/consumer.h>
 
+#include "cpr3-regs.h"
+
 enum voltage_change_dir {
 	NO_CHANGE,
 	DOWN,
@@ -144,3 +146,86 @@ static inline int cpr_quot_adjustment(int ro_scale, int uV)
 {
 	return div_s64((s64)ro_scale * uV, 1000000);
 }
+
+#define CPR3_LOOP_MAX_THREADS	2
+
+/**
+ * struct cpr3_loop_thread_desc - CPR3 thread parameters
+ * @sensor_first:     first sensor owned by the thread
+ * @sensor_last:      last sensor owned by the thread
+ * @consecutive_up:   consecutive up measurements needed for an up request
+ * @consecutive_down: consecutive down measurements needed for a down request
+ * @up_threshold:     error steps needed to request a voltage increase
+ * @down_threshold:   error steps needed to request a voltage decrease
+ */
+struct cpr3_loop_thread_desc {
+	u8 sensor_first;
+	u8 sensor_last;
+	u8 consecutive_up;
+	u8 consecutive_down;
+	u8 up_threshold;
+	u8 down_threshold;
+};
+
+/**
+ * struct cpr3_loop_desc - CPR3 software closed-loop parameters
+ * @clock_rate:    CPR reference clock rate in Hz
+ * @sensor_time:   time in ns for one sensor measurement
+ * @loop_time:     delay in ns between measurement intervals
+ * @up_down_delay: delay in ns between consecutive up or down requests on
+ *                 controllers capable of HW closed loop, 0 on the others
+ * @idle_clocks:   idle clock cycles between measurements
+ * @step_quot_min: minimum quotient difference per vdd step
+ * @step_quot_max: maximum quotient difference per vdd step
+ * @count_mode:    sensor counting mode
+ * @count_repeat:  number of times each sensor measurement is repeated
+ * @num_threads:   number of entries in @threads
+ * @threads:       per thread parameters
+ */
+struct cpr3_loop_desc {
+	u32 clock_rate;
+	u32 sensor_time;
+	u32 loop_time;
+	u32 up_down_delay;
+	u8 idle_clocks;
+	u8 step_quot_min;
+	u8 step_quot_max;
+	u8 count_mode;
+	u32 count_repeat;
+	unsigned int num_threads;
+	const struct cpr3_loop_thread_desc *threads;
+};
+
+/**
+ * struct cpr3_loop - CPR3 software closed-loop state
+ * @base:    controller registers
+ * @desc:    loop parameters
+ * @on:      the loop is running
+ * @irq_en:  armed step requests
+ * @ro_mask: per thread programmed RO mask
+ * @quot:    per thread programmed target quotients
+ */
+struct cpr3_loop {
+	void __iomem *base;
+	const struct cpr3_loop_desc *desc;
+	bool on;
+	u32 irq_en;
+	u32 ro_mask[CPR3_LOOP_MAX_THREADS];
+	u32 quot[CPR3_LOOP_MAX_THREADS][CPR3_RO_COUNT];
+};
+
+enum cpr3_loop_request {
+	CPR3_LOOP_NONE,
+	CPR3_LOOP_UP,
+	CPR3_LOOP_DOWN,
+};
+
+void cpr3_loop_init(struct cpr3_loop *loop, void __iomem *base,
+		    const struct cpr3_loop_desc *desc, u32 ro_used);
+void cpr3_loop_enable(struct cpr3_loop *loop, bool enable);
+void cpr3_loop_set_targets(struct cpr3_loop *loop, unsigned int thread,
+			   u32 ro_mask, const u32 *quot);
+void cpr3_loop_arm(struct cpr3_loop *loop, bool can_up, bool can_down);
+enum cpr3_loop_request cpr3_loop_request(struct cpr3_loop *loop);
+void cpr3_loop_ack(struct cpr3_loop *loop, bool up, bool stepped,
+		   bool can_up, bool can_down);

-- 
2.47.3

