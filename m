Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635149;
	b=CQV1uZqZSnrhL5ntMXKWb3SoShBNAxO62xvaCwVyP1r1fEbi93VaBaAbfGq1YYc0zw5f
	 WhLCVhwIHoM33OXGpN5KAIv69Oyspp9OvsGCXnTxIaF69l8jCXBsyGNzAVgAgmEh451H3
	 OyaeJfFT35xhKpDgTaw71vbc+ZMtlui6qSkF4Eexo/LRHlJbV0Uvd6rVphLQzNbUlPqi2
	 LM6cDY/wHtwGA8btakPDOrD7iTmiXv2fowLWffUi75+uGqQ4WeSPq6A2VboQZJxIkNsPg
	 kLCtaeMmewZrT6n5125pZY8dLYPl85Aa5VULZWk6bpC9A6lKDzMgE8xWcoCKumh0Dsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635149;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=;
	b=OXZOaQNbn1Qa1ICCRgRXztxQ2iXDq9v0xua+jWWLtL/08W10ucdqnj19XERh9sw26bBE
	 VulVuPxGq8nFSf9i4KyYhjw79pbIS1/GoMlZgGraV9PYnKKm1yynGVm+twmIxHbfG/okQ
	 uUpaImV1c7DN+yO92QF0GuM2Uq2k38HjgOCas1+KD1YeYYTkGFSqmE0IXSp3PqvS8nlsw
	 Ov6la9fwKPeuzvUSO2oE6STAJ+uDvX+sFf2FR3Vv7VRRs8S73RTp+02PBr38VLrILHtV8
	 u036JsXlmYOOk7BArKEVikC+RBQkR4W+jkqMFhFXb/wTjHkwos5lyP0zYkyfDNghuHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PvVEDudc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PfLUiPqQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC48606A682
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EC48606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PvVEDudc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PfLUiPqQ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJa2vQ1557729
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=; b=PvVEDudcfBP41Bpt
	Zb2P+/odaWhR/F1pJf73O5WYefBmqG8DFtyZyL7uxvkIGL6CcpVfwSz65bSEc5IW
	SW8LnkeQf5AMD1RHVmyeREtauchnOBWszMa1qA1nYCLv8+jn/FwxdKNjrO0q3DSi
	qYYBdqmTdLzilSNRbtVQjJZ0QZL7z2ZuOiBO0E0AvfHB6yzEzRdEXFAMsCJwFBvk
	AK4ULT2tsazaQp+Xs301uifTwD7jeupKkTTeuA+5Oz7uvifFJm1G+5CDfOaiSkPR
	J0mrElgjzO0MeGM5hD6dUIc5bbGqbaVMVbO/ofe6aqQna2QHBFJc5stWwc4zcv1r
	pHxpxA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4r0kg0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:48 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a18500f038so1808115241.0
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635147; x=1798239947; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=;
        b=PfLUiPqQzK1QqqpP/wukEdaCGw5HsHZY5l8pLM/CCkiDNqRwUZPx9q+gC6N4AgHDui
         VodylKbYdtGZtqiTY1XZ3SiQCSRfVBZA3hTXnzILpyUq/2Ocg8vVRXraj4ibNrLpxL5i
         hes/GAn6To+4tetIp0RijIn7AZs58xplcHdSdjKs4bnKrnLleZE/ap1gQ3ttJBO9iXdP
         V6a7sh8gGRfo0pz0KkWu+WAneoG7Sz3XfyACX32h24nj0vyS/pnMjd2D+9YModHhWNHo
         YVZG62BRM50ghuHW+cLJPFV3X3Hjw2ycJvppv8Nn5syKU9rxADrZ6okKoKqwF8gqz7v/
         ZRgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635147; x=1798239947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=;
        b=OrGyioA5qebkPRRBHckrLif6h8BEPmt3YXgt3pU3X86AZf1kIsrC3mayi8BwnlIw8g
         6lwS5WQwHe3ekKo6W1twWVo4RrPyPCYeJJkv6FUhY4z/oZe++6LdOr+wQZuYcF+H8d74
         q/ET5ZBEPBlOpce0x81raM9/qlyMtUIta705IeboThLXe5eLX7rNSEtL6+lQWggR0C8L
         C56J3UpZH/4VzI0HhIWJsb3JUiNjmGARRV2X2XDHwNruG91joltpQSQHcw4jyCoBYtz7
         jDCV/7qVh4EdHvxG05uBpthTRRBueOQxcNm0X8vD0yLHycYHfV9Joz05MV0uBxmI/bik
         HDvw==
X-Forwarded-Encrypted: i=1; AL+hErFciBP1WtXla9HTphJrHc0TXu+Vl63Qg81N/0TnAhjKAwV//qCn/raN41nK5dFJ1awJDKeg0vu9HA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGRD6lwh9DxuMRT99Elz0ibc7KYtyftlLgxmRH5kdFfivSDLboV
	+3MNcO3k/Zlzn7Z698aUXEDCklBp3aGz8jHJAI/d4bcDg9w7DynU99QlPqcqqpVkc+ZvB7TpZ5C
	SPdTf5AghdK7Rzj7xjEI+taqpIjXIQyOjVt2baYZCB0d3DbvcZrF83yBVhg94SA==
X-Gm-Gg: AZFdTZdkbJlFgBi83FfdfH/3IBVTElcYirB527HDRdFhMvav1NzixAMap0IMGMVyTMi
	PCV4bqdrEgJRJmlQqZezyxKb2tbNay0Dg30EskYgucwLzcDfhOn1B1xDJm2WKdYV1dH3TsJo69H
	97rM2hV6LebEcTeIvEEYADb1stL0cdbqmXVlRlPCQgD55rgotosFLT2K539adOCNVPn4uPiuO00
	umu6ISN1n+u9ycpwBKVGNXy66Vqd4r6FMJl4Fyu5c0UXnwKx4qp+xLIT4LL8ar3cUKJOB28PjtG
	88D3LJ34mPepFmB8a7rjstZ6OPMBK3zBV1zaZtHUkibXfdFDyoUbpA/IblDa/lydOxVzrDHmTbe
	3eGwjRhyEvnTt4PKMKfoatfw+/PhAgoH+BjXw5g5AWubqInBpyX+wBKfmCgt8zJHtVkysTV6BW7
	B9wYcwI6NmHP1XqHlswFmo012r+futz2FkNvKeFvSksD/66kGGN6hwFQ71coc0vT7w53TjxYMG
X-Received: by 2002:a05:6102:b10:b0:7c3:fcb:180c with SMTP id ada2fe7eead31-7dd908b2cdcmr69884137.20.1797635147534;
        Fri, 18 Dec 2026 15:05:47 -0800 (PST)
X-Received: by 2002:a05:6102:b10:b0:7c3:fcb:180c with SMTP id ada2fe7eead31-7dd908b2cdcmr69824137.20.1797635147040;
        Fri, 18 Dec 2026 15:05:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:05:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:45 +0200
Subject: [PATCH v16 01/70] drm/msm/a5xx: power the GPU down again when its
 resume fails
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
Message-Id: <20261219-cpr3-gfx-v16-1-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1431;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=oFtuHONseb+vHmrkAFdIPbuEjp3kM+17AGiNZ4TieN8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwdv7lmip+1HMHlyQTum4qAqEYPQMZDSWGYt
 +gs8CtuFjGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8HQAKCRCLPIo+Aiko
 1Z8iCACWB91PYFTDKlyeWXMOn6eIIhqR3AWScaepMWJK+88hyqD/mc00Ibod/XB5HemOKwfP/C3
 w47R7zM/O/NQv/IJXhIX5Z5JphFEiDkb0mlrD6sOr0gADM2Wf6wskFXTDDoRKb01muYMwDZiCaL
 gZuB9VLyrDtI8gk6e+2jUslryNyve/I/JmystRH7vaIySL1VpJpkBunK817q1T5CnEqyPI6TrsM
 VlUFufLJ4xC4RXACJpxRYXiQ5EAZWp0DizquLwNY1PQnyiOmqVBligSEXlrRPSZ2saWgz8EzR3o
 Lmq0UrueK5ZcEOXWq2huE8Itr0uZpxuLjH/ecR8bKBgSlMsC
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX1fpf0NMt7w11
 swm2rLV6BsFyn3yR1VQPWBoYObI6t9mmeKcQZENTYrXSnOZc3Tm9L7mCjYmolKBc7hZuAfMuSxX
 uLapPo+qtg68VqtHzLkVM4ew9tfuFrc=
X-Proofpoint-GUID: UUVsQ4Mp8fsPnsJ8KXwXzNyYqqSu3z4m
X-Authority-Analysis: v=2.4 cv=VIVIDNPX c=1 sm=1 tr=0 ts=6b25bc4c cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=lTDu8XOu4M1d4wXkRaEA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX3rOwEAfisAmq
 aH2ZbxbnSpJ9hbS8oJOnz3ySlH7XWgkVaTpG7NnHod5HYsl5XKB3u7oQGYgL5ElYB6gbf4RzZiX
 OJRDUziHBCpyAxaSGn+Cp/wPr9SLSypGV9bRWK6QB6tDzboSn7RKyqGKfy7xQyEWWAotj+QrbtR
 3R0JG5CnrXtFF2uAu7wX/UTv1EmSXszRakr44qlNc5N8c4smpNz9zvCFddsJPFAVj+pEmkOwMXj
 wqnEtylCJksz8PsgsMJX/4gKJrsFTKbVKMZT8rQRt/ydutShhdYUlg6uR1AtlZFpJOtYYRsmB1/
 mR6n6xJaQB+9L65/dTeU2Nk0zaCcLpB/W8+7D3wOBJW5nzEkQKDczJKIZSXlZPoR7IvDt/7Rdlf
 sYFxnwHLBS2lDnocVSsqVaeEZojMpF6deXjLI4JoeMcfGTbDgxOFjZw7HqUp5N3+MMPt2bAe4Z2
 jfJWI9rKNIh3rP1qj0A==
X-Proofpoint-ORIG-GUID: UUVsQ4Mp8fsPnsJ8KXwXzNyYqqSu3z4m
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

When the RBCCU or SP power domain does not come up, a5xx_pm_resume()
returns an error with the core clocks and regulators still on. The
runtime PM core then considers the GPU suspended and never calls the
suspend callback, so they stay on for good.

Undo msm_gpu_pm_resume() on these errors.

Fixes: 2401a0084614 ("drm/msm: gpu: Add support for the GPMU")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 05a5f787d2aa..647628cc772e 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -1412,16 +1412,23 @@ static int a5xx_pm_resume(struct msm_gpu *gpu)
 		DRM_ERROR("%s: timeout waiting for RBCCU GDSC enable: %X\n",
 			gpu->name,
 			gpu_read(gpu, REG_A5XX_GPMU_RBCCU_PWR_CLK_STATUS));
-		return ret;
+		goto err_suspend;
 	}
 
 	/* Turn on the SP domain */
 	gpu_write(gpu, REG_A5XX_GPMU_SP_POWER_CNTL, 0x778000);
 	ret = spin_usecs(gpu, 20, REG_A5XX_GPMU_SP_PWR_CLK_STATUS,
 		(1 << 20), (1 << 20));
-	if (ret)
+	if (ret) {
 		DRM_ERROR("%s: timeout waiting for SP GDSC enable\n",
 			gpu->name);
+		goto err_suspend;
+	}
+
+	return 0;
+
+err_suspend:
+	msm_gpu_pm_suspend(gpu);
 
 	return ret;
 }

-- 
2.47.3

