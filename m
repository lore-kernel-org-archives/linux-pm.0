Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635239;
	b=XkNtsD0My+or9tZkNGUTt5xQ6PiM9aDYNDjPoX/M/LvRHQANNfIP/Pi+RcVTuVVEkPVq
	 FDmPA1olmwyg0ZLRFnAjq9TNppq29X4qILEG52GMgcDAZpyQ0Mzvdvihye+mv6w6MfU9b
	 w8dXflELxBCHPMAeSPWTjlLNVADIUQp6n0S2tjNDnB0Pi7+G3rBwKl1DsFHoYGIASbhh1
	 obrr50Wa5+sdIXWOKE5plxQLZFXpJ+eDYnDJQtxUUSJ/SkwSWsNzxJ05tDuXpatt1iyGf
	 v4IG06mXyR9H1eIrrpvjdiDiXS0/EnMRbKjgiK7X4m71aMCF7jR1KLb9ZBdWCPJQivg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635239;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=246JBJelUZLVoirJP4YHmKAFaCuYYp01c+Uas9plVQk=;
	b=ritugnTSoY/KPW4ECnBNq4a3k7/GTJKD41iq/ne9JsnagxUFt7dYVtPv7rogwGC+V/kC
	 bQklx6xtVk6eKmFiSX2ULXm4VFeksUNF0FOPvnKVhBksQq4qbAfGMsQNUZgAwOGR7r6kr
	 XcjwL+A3insfcw21ru5PIQ5PqIGKZ9JMZNc0ilMOkYldxn/apo1QrwOD9hbqywt8d9J0q
	 TabEHIGgkrK8yq507AXahIuI2c/re/3q1kTT5wGB6r/RzS+PAd+RtycKX0oq8RPxnbv8i
	 xWFD/6MRJtGgQcV3v2cRdJ9EyccfJ7NtxJAibzACqaj/VAoTts3RbGCzm52Kc7g7NbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UaYHUU2i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E52MNIh+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D26660A2611
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D26660A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UaYHUU2i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E52MNIh+
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIKqp86786749
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	246JBJelUZLVoirJP4YHmKAFaCuYYp01c+Uas9plVQk=; b=UaYHUU2iaN8oZpST
	LvyIRCHFzBjfBoo8Slryvb7cDhCUXtlzwa4E2oFm+fzCGfRx1zMuOcq1oE1meRzo
	wIcKIm8teGUAuMrRF9XqCqEqVGausMajALmg/XVYKPcQf4UBWckZzn6o+73/PgjJ
	ym0MagwMKlZtnwSB7HFDTVcfjCN1OwgPisSbxJ5lbyrDFIyDmxI8P0sDnHpMPTjg
	KjBv41FrNOpDRCjngc3GA69l6PJrWosm8tOCR4EQHVU0Yr2tWrYizjKhPNsTpef6
	rW0y5GmH1nQsMXOuvBM7qRgnBONzou+pyC4e6Pd+sqYXqKvETP9BRHeyIOh3FGG8
	oOgdPg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnc8m0ckt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:16 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b0b5cdadfso327512885a.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635236; x=1798240036; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=246JBJelUZLVoirJP4YHmKAFaCuYYp01c+Uas9plVQk=;
        b=E52MNIh+3g9aepzb834Uy0+p/xRLlb0dx2Oofht64vqvcgxbvx2zSWq22PTo4hSbqp
         Cht3vF9O6pPFMqxNxwzlmZqUe9PkhOJdDE8QKXToXLj2mkLVs2uXMkVWMPn3wDnVX1GS
         Cm2pX7I0NxN0SvrCoFsWeWfKWd9lNtGgWPhO4tBRh+QtrAvFHqjdZwBfH0qwGlE4PdlH
         VORdXD+lQB2z6Hoh5TSUYbmFQwmfF8i4cYWaNu8HI0g8Dmelzh7CT9f+0TkOKopM3dPp
         MaO926luFYIkOJmx8LssXNGmCrV8c6Jwzb7aRCEMs9dlb1bYQ6ki+BuFT+pXlvZF9HOw
         Ss/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635236; x=1798240036;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=246JBJelUZLVoirJP4YHmKAFaCuYYp01c+Uas9plVQk=;
        b=tCA8Px92SzseErL3dyF6fEoP4OEU1ubgaFZIH5HixFkD87IAkkwX7q8lVkTWWiuhbs
         VMcuV0B1c3dlk0g2D1UUFCBekAvkwvw+l6lreCYAd4WUVkRZP+pIkcZ/m6hVJWsodsD8
         swmiyf1DkZjilL3yAsWG4iQj64QFAyuRr2ao2X9BZEzAJVaxFqY7ym6heP3R42pqYIr2
         4+CYOYYBywYBvTvXllEPsOnHq0cfKo7BiXk+cw0PTpeKdzfZ+BrbW/aEBUoNQtWbZeXZ
         duXbd0zQW+o0KCRxurqTxzp0CQE+Isa973N/qd9/ymKx94e/D0o1LaMW8FhYbXVNuSw2
         fusA==
X-Forwarded-Encrypted: i=1; AL+hErFkTeQHC1t5I1O+dT3ozI3KH5z9HlxO31mG7SPx9qTuLSdv18x4SKHNGLCjB4ipRBJZaYsXBqZnwA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHnF8+x2XVwg47j7+oIe6cI0HDw+9Hc4r0VVP2mJm8uEd7O6ETb
	sVY0mOvCXjEUtrXhKK6ao6Y+rjlbLQ1AzFZnMVHelvID0bHpG2Xr5NtRL5OSd1puZCTmtCdwP0j
	ciZg72d/GzCGyvMxXTMNEsGG0qzAt4EQXCZ0l90T0u5JqgI1x3zk0jtVjhkRl9Q==
X-Gm-Gg: AZFdTZe/tHaNNKM3dfCCxYgQ9ivg6+6BL4KxJFMKnZscIxTUQo+E9ioda/tf6q/ei/q
	lyZqXu1vPqgDe44iPQBTY2Gh8jqVvyXaZJv0iunX39lJqeHyIFqjmt9kg39x0qGTxaBTmGbmmKj
	kW433SyEfg75IQLUTMlXCJ9oGdPnPFDSi1s7ChLudNEkFz4GcLbT4eRznNypE/BYuzvGmiq8XhD
	1JqeHrAepVpyqzjl+AKUkG1pdtwBWyucjm3nnJ1N1O06gbrhwxQ+SzSZUR4BlK0HgLvoIMeuBh1
	prbmojwBGigLtn0vrSEBVcPxLnuw9Ld4L1tevyiJANXI3CjOjTq/Y8L++Dtk3jJgvgRwB0Z+N80
	1vlASyO1P3xOwAMIkoviFS+LEeA4ooeyeQrot2j6PXYFYAfAHG3XyObe3+mBobiU4GDHU9+dBZu
	F0vLxGUxImPqvYvbD4WfyzatB18eAjvB7o4r+eLGvZkSejemoGkI2VA8Y6JhjowWfwpWP19S11
X-Received: by 2002:a05:620a:4414:b0:949:a58c:2f3b with SMTP id af79cd13be357-9515c3458b8mr290875485a.22.1797635235519;
        Fri, 18 Dec 2026 15:07:15 -0800 (PST)
X-Received: by 2002:a05:620a:4414:b0:949:a58c:2f3b with SMTP id af79cd13be357-9515c3458b8mr290867285a.22.1797635234831;
        Fri, 18 Dec 2026 15:07:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:11 +0200
Subject: [PATCH v16 27/70] pmdomain: qcom: add the CPR3 register map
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
Message-Id: <20261219-cpr3-gfx-v16-27-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4068;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=f04TiWm0dRjK9nSOQvCKQ6gex6dp0FO0srvh0v+bxMM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwsj8YBXA61DWGdnS8n/NayTn0Tnwcrd3t35
 zj1v1rbK4mJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8LAAKCRCLPIo+Aiko
 1d+hB/9zumsaMgcPmJ9jWIjivKm85jbeKCAeomU9eOWFGnrfDTC16BxD5QgANHFFwt7j/A5Yf9I
 HYm5zJuSQi/n2mMhDGCBlRbGEWRvbv0laChaMjp0cjr4460/bsSHExlbtUGZZpumHkATA4h59Mx
 PpQCpO3kMNjecpNrE1rB6/PrIPtBsQ2lcpye60Otk/SPJP+ZPbB3zXm8ceBn1o+gEZBtxqLk4v5
 lZWOuA1smNnUuj/cOSWpI1gjcWizxXnu5pdVIY75sgYPaMKhxHlNv8b54QTcMntkdCRRtl5UmRD
 dC+qyHudp1rVOUd/vi4MTGWn4I0UFaQKo7rtoAEbADD0O0J5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Pp8G/AM3 c=1 sm=1 tr=0 ts=6b25bca4 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=m8hc5je99I040GSOnEUA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: H9SsT8e9j2EEEW_iLOCBByiuRCHUOjq7
X-Proofpoint-ORIG-GUID: H9SsT8e9j2EEEW_iLOCBByiuRCHUOjq7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXwinpUfSjysaX
 LIaonyrDNBf/qGG2M84eR3QGmil7bJtBD1KD3I6r4flMKKaDm6QgSNR6KAU9eGK6FGOZkrU25Mv
 XMA/TEBnse4ZE9Rid4IDR3EZdwZMk7AurGobELBuI05L1n4hnl6fPi+/mPXoDJV6FJ6PAAV+9zE
 2D0gPccpYSF40gUIfmLgnydbmKc2hjefFLGuq4+f3uxF7bCDRnDhZvvxAurooXsNDf0UzFDLPSc
 O4fb2thW3Rwhie5nExAY+zhBe2/61CXcYNwS0NhWht4Ml6uJftMvqZPU8YvnZ0G1EwPodz+x53+
 rz7MaKFlGZJ8a/IB5UrSIqp9ITnT+K8/8UYfgNhl/gA3Qr17Yi+3OJ3x4k2AMz/ULIz3fiOixwN
 TQ2z4DqPS4cBzq7x8AQICXPhouuBUutOCKtqjX42UU3WcstPsO7ai9A1f8aH3fJ9L1IG21IFky3
 O0A8vGwckA8jzi9LkSQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXxsGR5AzK0ajq
 7hZG+OIxPd8ikVNdXHH5w6LryqACH7a2uEsn/xBY+SZipTYURzKm1mB/7mLovItrheyNR8jrD4t
 SH8opCLpR+fj5j+nNXfTCc2yQLGCkDU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 suspectscore=0 clxscore=1015 impostorscore=0
 spamscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The CPRh driver and the GFX and CPU CPR3 drivers that follow all program
the same CPR3 register block. Describe it once, in a header they can
share, instead of in each driver under its own names.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr3-regs.h | 96 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)

diff --git a/drivers/pmdomain/qcom/cpr3-regs.h b/drivers/pmdomain/qcom/cpr3-regs.h
new file mode 100644
index 000000000000..0ae220076af1
--- /dev/null
+++ b/drivers/pmdomain/qcom/cpr3-regs.h
@@ -0,0 +1,96 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __QCOM_CPR3_REGS_H__
+#define __QCOM_CPR3_REGS_H__
+
+#include <linux/bits.h>
+
+#define CPR3_RO_COUNT				16
+#define CPR3_RO_MASK				GENMASK(CPR3_RO_COUNT - 1, 0)
+
+#define CPR3_REG_CPR_VERSION			0x0
+
+#define CPR3_REG_CPR_CTL			0x4
+#define CPR3_CPR_CTL_LOOP_EN			BIT(0)
+#define CPR3_CPR_CTL_IDLE_CLOCKS		GENMASK(5, 1)
+#define CPR3_CPR_CTL_COUNT_MODE			GENMASK(7, 6)
+#define CPR3_CPR_CTL_COUNT_MODE_ALL_AT_ONCE_MIN	0
+#define CPR3_CPR_CTL_COUNT_MODE_ALL_AT_ONCE_MAX	1
+#define CPR3_CPR_CTL_COUNT_MODE_STAGGERED	2
+#define CPR3_CPR_CTL_COUNT_MODE_ALL_AT_ONCE_AGE	3
+#define CPR3_CPR_CTL_COUNT_REPEAT		GENMASK(31, 9)
+
+#define CPR3_REG_CPR_STATUS			0x8
+#define CPR3_CPR_STATUS_BUSY			BIT(0)
+
+/* Absent on controllers supporting HW closed loop, but for CPR4 APSS */
+#define CPR3_REG_CPR_TIMER_AUTO_CONT		0xc
+
+#define CPR3_REG_CPR_STEP_QUOT			0x14
+#define CPR3_CPR_STEP_QUOT_MIN			GENMASK(5, 0)
+#define CPR3_CPR_STEP_QUOT_MAX			GENMASK(11, 6)
+
+#define CPR3_REG_GCNT(ro)			(0xa0 + 0x4 * (ro))
+#define CPR3_REG_PD_THROTTLE			0xe8
+#define CPR3_REG_SENSOR_OWNER(sensor)		(0x200 + 0x4 * (sensor))
+
+#define CPR3_REG_LAST_MEASUREMENT		0x7f8
+#define CPR3_LAST_MEAS_THREAD_DN(t)		BIT(t)
+#define CPR3_LAST_MEAS_THREAD_UP(t)		BIT(4 + (t))
+#define CPR3_LAST_MEAS_AGGR_DN			BIT(8)
+#define CPR3_LAST_MEAS_AGGR_MID			BIT(9)
+#define CPR3_LAST_MEAS_AGGR_UP			BIT(10)
+#define CPR3_LAST_MEAS_VALID			BIT(11)
+#define CPR3_LAST_MEAS_SAW_ERROR		BIT(12)
+#define CPR3_LAST_MEAS_PD_BYPASS		GENMASK(23, 16)
+
+#define CPR3_REG_CONT_CMD			0x800
+#define CPR3_CONT_CMD_ACK			0x1
+#define CPR3_CONT_CMD_NACK			0x0
+
+#define CPR3_REG_THRESH(t)			(0x808 + 0x440 * (t))
+#define CPR3_THRESH_CONS_DOWN			GENMASK(3, 0)
+#define CPR3_THRESH_CONS_UP			GENMASK(7, 4)
+#define CPR3_THRESH_DOWN_THRESH			GENMASK(12, 8)
+#define CPR3_THRESH_UP_THRESH			GENMASK(17, 13)
+
+#define CPR3_REG_RO_MASK(t)			(0x80c + 0x440 * (t))
+
+#define CPR3_REG_RESULT0(t)			(0x810 + 0x440 * (t))
+#define CPR3_RESULT0_BUSY			BIT(0)
+#define CPR3_RESULT0_STEP_DN			BIT(1)
+#define CPR3_RESULT0_STEP_UP			BIT(2)
+#define CPR3_RESULT0_ERROR_STEPS		GENMASK(7, 3)
+#define CPR3_RESULT0_ERROR			GENMASK(19, 8)
+#define CPR3_RESULT0_NEG			BIT(20)
+
+#define CPR3_REG_RESULT1(t)			(0x814 + 0x440 * (t))
+#define CPR3_RESULT1_QUOT_MIN			GENMASK(11, 0)
+#define CPR3_RESULT1_QUOT_MAX			GENMASK(23, 12)
+#define CPR3_RESULT1_RO_MIN			GENMASK(27, 24)
+#define CPR3_RESULT1_RO_MAX			GENMASK(31, 28)
+
+#define CPR3_REG_RESULT2(t)			(0x818 + 0x440 * (t))
+#define CPR3_RESULT2_STEP_QUOT_MIN		GENMASK(5, 0)
+#define CPR3_RESULT2_STEP_QUOT_MAX		GENMASK(11, 6)
+#define CPR3_RESULT2_SENSOR_MIN			GENMASK(23, 16)
+#define CPR3_RESULT2_SENSOR_MAX			GENMASK(31, 24)
+
+#define CPR3_REG_IRQ_EN				0x81c
+#define CPR3_REG_IRQ_CLEAR			0x820
+#define CPR3_REG_IRQ_STATUS			0x824
+#define CPR3_IRQ_UP				BIT(3)
+#define CPR3_IRQ_MID				BIT(2)
+#define CPR3_IRQ_DOWN				BIT(1)
+
+#define CPR3_REG_TARGET_QUOT(t, ro)		(0x840 + 0x440 * (t) + 0x4 * (ro))
+
+#define CPR3_REG_HW_CLOSED_LOOP			0x3000
+#define CPR3_HW_CLOSED_LOOP_DISABLE		BIT(0)
+#define CPR3_REG_CPR_TIMER_MID_CONT		0x3004
+#define CPR3_REG_CPR_TIMER_UP_DN_CONT		0x3008
+
+#endif /* __QCOM_CPR3_REGS_H__ */

-- 
2.47.3

