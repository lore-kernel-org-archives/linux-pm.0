Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635235;
	b=2cFpxoAoyAaB8UYZ+eDwNaKiH3toeYhqukkEcbmdEX+7v83OPy2Aokwzw4gz1PKxGjoN
	 ZVrGGoGSy0tjXkTVr+NqwsOkz4KXHY7V8lYPzM9cfq+s4RzvGCfqarrJ217S8I4MSHnU+
	 XO/sLV3+AlwMRHX/wm/t7n1LslpmgK/9WMy0teYILadiHDeGkInll7bXjmsI5pudEGNXM
	 gycteYaoRLuezH99yxUcKTcYfiMSkkhgI2tvlXxBbwyaQSXXioaU5X8GpOyfP/o1Ho70c
	 Y08wmBZ1qGqAIDEqCOBq4WR8QSRqf7eS2zJJxtj5gWmUZzVsIeoUlGHIamTyEO8S3jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635235;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=F/35U2rmuXFBMOCOLEmtbDiIsax6d0jwotaBG0A+z2g=;
	b=Pt9lJbJOtO83QDmvI0jnV3Jp+DcZSqSHpSUOHko4VpLw9B0h/nKdOxENWQ/29u/Bc0Kz
	 H+UeOt+7Oa+B+kdNtU1Ifrki7cclk7Vqj651372lab98iak1uoK/5wy9VVu8LUA0KXyLs
	 iB+1ufxpXM6xZzCYr9L7pMews0vC1CNyQf11sRmFZ9mXD5LdG2TcdNUgo9pf21Zc8QkwV
	 WxEHAH3D4dZvxmFDcT1sOOz6TW4BpKpGb5xqY6H3sXv5MxLPSN1E6DYfWtC61rrYqzkS3
	 RQ5D3w3b/RR9VDbKVKbABRyJLBhCXoc9El6ERCyCkGWoSq0zmV1+oAxSsmISpZSeHJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7vwuKH8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bL9piE1b;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55484606A6A5
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55484606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7vwuKH8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bL9piE1b
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQwEO2144992
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F/35U2rmuXFBMOCOLEmtbDiIsax6d0jwotaBG0A+z2g=; b=F7vwuKH8wnVkG4l1
	0OCrSKaPlPftjDe5z1NemKbfTYf7oAKy4BzrNWKPaCxzlHhn8UW3ugJd31mL4r+C
	Jwn8WKNj53GRsHL5P7qMsYmYaeIByzLq9lqJHd8fwO9/I+zbR4KP+kxnyH6bKj5f
	8b71bsArgIjFFUPqNEM86vZpLYHFROVoAPueiQuO+3ZIcKZowHD92c5pS/Nh3O9S
	ODz0QZCGITKCtqKQCSNJA6eT3VHqwAZhivoTlRQ/1y7kLRurqk8dWvgXyqv+Os8e
	Op7n5o7fViFssQ4gR6QRX69aIgtIVJFA0krJFSwAQP4lVINesWTG7VX5taSRo3Te
	IFwKQQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1eva-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:13 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923e8c7d8ebso30264126d6.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635233; x=1798240033; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/35U2rmuXFBMOCOLEmtbDiIsax6d0jwotaBG0A+z2g=;
        b=bL9piE1bRkrz5tBq2w56xE3ED7p7rVceANsjdOhXSnp9NUBR6mpt6mtmTnlbHBoN0O
         FdhMwQiFaLm9roQpT3aKygEhcvaWa6Nup7bdnzCB48ZTSBSqOiGhGrDhBfh/VmdnK690
         Jy+Eszp2E4M7EoMR3R+3lIzB7sdUxIwXcdxVZobB6INBBn3cHwY712CijInLnIFH+PU3
         l25Lae5AjKUzlYSDUkAhWlEfl1amKCoTuHUebhWr8EAftlKdmnG2aEfo2CKLzrU4etSL
         ad8EeZGILSNXucQm4zpswWzdBxvo9lXZhEJMCMTDSfYcDCDr4XLJeGQSZtCMGEAHUb1c
         j/Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635233; x=1798240033;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/35U2rmuXFBMOCOLEmtbDiIsax6d0jwotaBG0A+z2g=;
        b=U9zkC0VEj+vZv581cNjk2jPeg1Cd/NjaxKyCIktTcqnYYspl7rggaF9++N03+Assd0
         nvJ9Fylv0Vp2jf5WMM/CWFEkCz/lRgmwoI4P1L5sdgoHXhH13RvSD1zZQHynWtriSI8v
         g/oi31h9PzbYuxrfqggD1w1aR6dONivpER4tQbXfnMOV/VcP1UDdKw50DqHkGRwV7LL0
         3oJ58BueDRzrNqsrFBT9Rb0o5Ly8Zqx3MDPNlotHlMVQDwG7uQ5a4gdgfUm8A9mMl8tQ
         rd2CHcRme2bOIeG/ZvSNBD77ACjqO+0stPghdjqbXT2Y+ajYZoMQ/i7BwhqYVarpks9N
         Y9fQ==
X-Forwarded-Encrypted: i=1; AL+hErG2pD2SWL89bFjWQh3G3rF3ObFG0/opIKhJch2gmC/hKKgumPS/AS6xqDUFuTGX0xRB6D+PoXP8Bw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHkBQPJhuzlWZpVZJD4n0K3wQ8vg1yvheTgkMl5I5PPOF47mXQp
	d4Vw3RWHhT7JbRZB1qmm4lLEicubaZoF3XetTTIUoFkX0wHn/mb9Lp+/mH40FoBAIYUSstrJW9E
	0x5YHJyCKMac52W0adRjysEjEVyg1ifLlWC78izLLN5Sv94WFGkE2NEMB898g8g==
X-Gm-Gg: AZFdTZfSX8sOrG4tgMbaiP2lkIpiB1HsML7/eWiU99Pi0Ff5A8e7PpgpJBAkdPzaQ7A
	rOj/dEgHET02RTRIZyrZIRIr8iBHCw2iznF4bRsTMuJS43JZt/cDG2Rb7C+gn/31gKq4/W3dBZO
	rdwIs10PeBshvRXTnK5ilC5lzkfVIJZotsDV3zkS5l50zxZy1LeCMHNnIrpnyeXmuGvzjtXhtP4
	5FozidqwNJmVaoBPdFMDuW33zMCpUxOyAuU7lg4iUG91ReN5f+w3cgz63jxnctGtQ5x2uzkZI2c
	g5Ku9imuAkD5gQexW3lMrX/yFoFSIzpGWAOBXYmsMo/ZEq9WPFj+hM4C++zq1BFIvZK4UznFbf5
	MYeAVcGdnaRwrvKnVjw9n11LESyS/xrUiLxfMsmacsthndrkVyRcpblAp2ZZLYl2u5iWVLzMM/P
	vKcgHgIH4mvCmXYYNuraw9BkqShFAXsSp1wGK5gknxeugv1Qo8G84cK6VFBDt9RyaZQaGcHPPT
X-Received: by 2002:a05:620a:3712:b0:94c:b0f5:7aa8 with SMTP id af79cd13be357-951dcc06a6fmr12203185a.33.1797635232492;
        Fri, 18 Dec 2026 15:07:12 -0800 (PST)
X-Received: by 2002:a05:620a:3712:b0:94c:b0f5:7aa8 with SMTP id af79cd13be357-951dcc06a6fmr12197185a.33.1797635231929;
        Fri, 18 Dec 2026 15:07:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:09 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:10 +0200
Subject: [PATCH v16 26/70] pmdomain: qcom: cpr-common: keep the fused
 voltage before rounding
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
Message-Id: <20261219-cpr3-gfx-v16-26-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2735;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AI5rgSC1F9rlQRClmh0Fk89lsi1NeOSiPw8ECAaKWRg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwrvVUPvV12kD6tAeE+413XvGKswrwTktJdu
 GeiSbpYGzqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KwAKCRCLPIo+Aiko
 1VolB/9vnXn9fn19OqMPBZ5FAsplkcrBWpa5wnG31p4GpVvWPKYJn463n7xoJkpmmsHZ7KXjnaY
 IXmXMr+k+7auTZ8ReGPtOuzYKgwjkDZvnLcL7wLpGsEr5Rd+Mocj1wzZ16OPfo3Fy4Q6pxJOTxR
 leraecFjnSawro5kpWnzfBfot5wfelJWSdkTtlCeGGD7H78pTe3QrzrD5uEaGB0JNZ7tp4Q9ncH
 WSSW5pdwZpZZdnBikTW4bs1+JMsiLcLNLswcL7UbNMHhP1W6JvUeHR82SpRi5mTgctl19NVAh8Z
 O02c/wmN0u6ERMS7Gb+dbRp8gh1B+Ckfzq1opphwatBANUYy
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25bca1 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=BQIq1DfzP39NVpN6XFsA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: LCzVAgETkbXSlTAz9odEi5yNeVWYtW7h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX3MFsaKhhvNsM
 0+OjUMOFzCY7chMTHKe4wj1al+63lt88eIySJYeZjKqU+O+/BgUP08kDD6Wm/j/1p9b5fPFub6Y
 30fTPpeXRh2opBWpkVPWXYT0CzX5/rKRfJ3kXDvablSd61QcNTkXMvXkuLcmDlzK1KqQA8CLUHB
 5Rhe2ZlFS+dHJOU1pziFL3j/wtuqo2giKoiAIWe8jVcGAcV2Q1yL5A4DQTWncNoLqpiql3n2rbh
 nqGzztnkNdTkrb3NIRMsy6QYuKynOCJJUbDwlzh44dlXNxabPthKYYg7Eg+Tbnfh8/VNOHZevTN
 LYRc3pao7mJ3nLRW7mySEUqE8/74HiwHFusnSUyIofpJRba9YquXomXXPF3iKGA3HkStRzb5Plk
 rrlJAfKv0R/7/j8+YoQCtmlwp/FYsQQH04puJ8JwLnW/OJvHQQ3w5DGL3b/ILCMH2JuF+rLWMWN
 jrFenQSNHidK/8a4HtQ==
X-Proofpoint-ORIG-GUID: LCzVAgETkbXSlTAz9odEi5yNeVWYtW7h
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX8uJvKRUzX7QT
 JoMzq1YIb5B7JgsYkMuOvkP4GH7frA3/phYDTRZuNN26tCRQSojqrdY1fnIr5aIDt+uLcSOjfiy
 ddfoSw9LM85wLeP8bw+BCrWj/TJnrjk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The vendor CPR drivers interpolate the open-loop voltage of each corner
between the fused voltages as read, and only round the result to a
regulator step and clamp it to the corner's limits. cpr-common rounds
and clamps the fused voltages first, so interpolated corners can end up
a step higher than the vendor driver would put them.

Keep the fused value, with its fixed adjustment, in fused_uV next to the
rounded and clamped uV, for the drivers that interpolate.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 10 +++++-----
 drivers/pmdomain/qcom/cpr-common.h |  2 ++
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 59831c56abaf..ab29aec1b1e1 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -49,7 +49,7 @@ int cpr_populate_ring_osc_idx(struct device *dev,
 EXPORT_SYMBOL_GPL(cpr_populate_ring_osc_idx);
 
 static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
-			    int adj, int step_volt, const char *init_v_efuse,
+			    int adj, const char *init_v_efuse,
 			    struct device *dev)
 {
 	int steps, uV;
@@ -68,9 +68,7 @@ static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
 	uV = ref_uV + steps * step_size_uV;
 
 	/* Apply open-loop fixed adjustments to fused values */
-	uV += adj;
-
-	return DIV_ROUND_UP(uV, step_volt) * step_volt;
+	return uV + adj;
 }
 
 const struct cpr_fuse *cpr_get_fuses(struct device *dev, int tid,
@@ -130,7 +128,7 @@ int cpr_populate_fuse_common(struct device *dev,
 	/* Populate uV */
 	uV = cpr_read_fuse_uV(init_v_width, init_v_step,
 			      fdata->ref_uV, fdata->volt_oloop_adjust,
-			      step_volt, cpr_fuse->init_voltage, dev);
+			      cpr_fuse->init_voltage, dev);
 	if (uV < 0)
 		return uV;
 
@@ -144,6 +142,8 @@ int cpr_populate_fuse_common(struct device *dev,
 
 	fuse_corner->min_uV = fdata->min_uV;
 	fuse_corner->max_uV = fdata->max_uV;
+	fuse_corner->fused_uV = uV;
+	uV = roundup(uV, step_volt);
 	fuse_corner->uV = clamp(uV, fuse_corner->min_uV, fuse_corner->max_uV);
 
 	/* Populate target quotient by scaling */
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index c512ec4aacee..1f4268b8baf6 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -43,6 +43,8 @@ struct fuse_corner {
 	int min_uV;
 	int max_uV;
 	int uV;
+	/* fused open-loop voltage before rounding and clamping */
+	int fused_uV;
 	int quot;
 	int step_quot;
 	const struct reg_sequence *accs;

-- 
2.47.3

