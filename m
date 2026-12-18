Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635225;
	b=i54CXpmHYxer5jUr5cT3YiON93sLOdEoQKBRM7XPRvEzi70spZ/tr3YN2lI3NxampJ49
	 suLxD4yiQKLnAFemeaDfF9VVbZQjtb2qFVk8j6yMCsOmEkvi/VllIi4NfI0Eh+CoYLMJB
	 i+6UPUcqncOzjZHnJU/xIH7lLuI1EwpjwnGjmmKeT99Fl4r4Pmr8o9SNElgAcThSE/c8p
	 m1rpVJgmTdX6tvnLzUEuTtIiX1MtZJtY0p849ectSr2Za7uvq+rVvyDm536RaY3iv763s
	 KAJe4oFtGXxRiO0RfIheZ7pCDbb6kpaWKm8v2THtXYHN2Y4duqPtgqn8O6s/Qt3oXsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635225;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0uHWaW6OfJCpwvw2FEyS6jVy9upVzdGj4Fz0JL4uYYo=;
	b=tVLyxcZ4eER71iC6EBca/UI+J/s2XeWdYN2FBRdUhv4if6f8znDeDnmJJ7C1VZ9JU+cX
	 zmy1rxQPcmUBrymJt37Ym8/fxajmi928C1z7B4OxhoIXC/IT9sYkyHetFzoTcovnbKgjA
	 QXdTVqx/4zfYRv4NhY8/C6wF2Tl9P9oeDF7fhmIauTb2+Y8NzCp35P5/QVgpqd6vsfcSI
	 B9hc2omKTjqY5wL7HVic5u0sALSDXXkJ1JdBEhFdcP7EhAM489MonwPpT2Y0V5fxPTAJ9
	 2lVHtzJfGBR5BSydgG1ANjvB1SOkral+LH5fVb+lrDHzOuNp3K0EmLul7v9/vzG9asg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jLLu3Ord;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SajCp2Ca;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEA9606A68A
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAEA9606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jLLu3Ord;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SajCp2Ca
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQcBb665632
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0uHWaW6OfJCpwvw2FEyS6jVy9upVzdGj4Fz0JL4uYYo=; b=jLLu3OrdzOBfN9Z2
	mcE9c8iHAvdjXH+oiMHaRrFtXt7jw4URxIffzK2to+TOEodk9Vmyvtw8zVliOO9g
	Fz51mg2caIFPKpAF6Y9BIS9q6bSqlAconP9bRJdwsTwe1W7bBBMhUGEgj+CvEYJp
	yk/zTs+deIYQz/1QLWxadTg6bHDu/GIqn96aROlzCtjnX1MsZI+htsvH9e1OT0WI
	sGQlGuwLamh8SLa/9wlAtdWOdKP4PQd4aJH2pqcxO3ipxvfTIgYID7zsoZ71mo3y
	iMZAQXD0pZwBkbpDzouWUNCs8DZ8ACiPEe3FaHbyaHwKNi6DBSFaNMmdnhvq55xi
	FUOTeA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5anj6tr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:03 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e82c0d587so438923485a.3
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:07:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635223; x=1798240023; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0uHWaW6OfJCpwvw2FEyS6jVy9upVzdGj4Fz0JL4uYYo=;
        b=SajCp2CahsOb90HSBcxDTsw3WT6ecx1xY+PN5f8DsM7+D7bIkLiB9ySYgn5Ja1M5XV
         NJ+AfpDS3qDoomFFF/ssgMX35sewjE9EOhAncnFcTnsUgMGPmW5owmC/i/AvBtcWQV5I
         8y0WF+JYMClxIxRcTzCjnKy9JPbNQmUqtKMnjQomcMnSm8JbpH3FXaYk4CXmbz/shS74
         StsaYgoJyS/GHmLJixgDiOoZctEeG4ODL4fJ9hDYdBXjHzvvfOj7giKzZ2LYyvHnH7HK
         naO5EwE5PNiG9jp/S3nW+9i2yclgheHjwdUErxt3kf4GLS5FCMN/X4yH+EBa6eV2K5Gj
         cHpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635223; x=1798240023;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0uHWaW6OfJCpwvw2FEyS6jVy9upVzdGj4Fz0JL4uYYo=;
        b=vKd7tyc6nttEarn640pbuMMYT1NLzM7TghmKNAvuHrFO61FLMFaDQlDNJ3lMjbZb5K
         YwuPR3zDN4ADbJ2l/AyyPblxQogHfQtLYdsAKbLTn9tSpNIwi79JA/N8srSDvlXEa+cX
         DypuKJe4Hiej0q0oeHDfQv44FroZf+GgfLRPsmQBs5jx1HBTico0arnDTjeTov7hSNAy
         9HP1lIVT5qYI7Q8CuvWo4uPKoT59qW25d/aXGU/xrTFAoVOvrVrZpoVmjQFUotW0wmgY
         YRAYWeRi/N0vNz+V8UzDEB+hZy1Sz+DTHnTwRVIhZ89apVTkzZB/GL/WedvFFytBbPm+
         oHhA==
X-Forwarded-Encrypted: i=1; AL+hErFrzlKp3RhQRGf9G8KCZTOhuDVXROXxjOYPRXrC9GgRRAgGuTFjFEpunhGDkFJEvwo1HsbARoJZYQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHtY/F/4f5alWbxRM3Y6lFZkrjycdrNOi1NLbPD5uA+we8wmLeK
	D2jyIc5s4sgC/G0C0NGMxH/5fCK+ThYqQMW1c0B95MQ4CFY6s/1g0Z2jTyRBRFew2UxqpCdzcjV
	X1q+RmmDPLTqcu4RrcOAuCZIapyV/cdrFGVTuGFy5CmlgKvO5Gud6pUMp8dY53w==
X-Gm-Gg: AZFdTZebjixR5E0LUYkLS+4XfjTjyWo2fMJOtN3j8+YQZYTab6TcKkqoTbgh6b791SD
	33PH0ZVs/udFVj/LrsnPw+3o4VlVnPuNcjyev/F8MaNuvoNS4hegZxrKckWKSlYfVdEQE8ye44g
	rsrUvMuB1YENXN9B4WDnk2G5wywGoHVqASFckcQVRBSri2LjbkUCIBn32DWpsF4+1HykBJYv/v1
	AhvpSS+hwg1B0Aj/36DU70X9VHMxHRnx+Oh7WiupcUvPTIvnnWviujLTJw0FxqCPrlobTIhQExP
	USf1+zbsvU2YdEwqlbqEtnEhBnhmuArcsrzFuAh5+n9cLJxiXvBgFzQZfpQfSfFKQvHlchFi8jg
	+H9vgN3iJVtarOWFCpJ7MC+azqR91qJgpq+uNxtMJZ7vnMPvV00W+ILDJEAGxt9rq5peSedeDhN
	btlYgvefYWLcn6aeF0Huc2eqhtFaptP16RbF6rh8rb+gCaByI7zDOGsjoVVm2jBIx21Y6tQtT+
X-Received: by 2002:a05:620a:2309:20b0:949:ba11:9612 with SMTP id af79cd13be357-951ddf94b57mr6736785a.69.1797635223212;
        Fri, 18 Dec 2026 15:07:03 -0800 (PST)
X-Received: by 2002:a05:620a:2309:20b0:949:ba11:9612 with SMTP id af79cd13be357-951ddf94b57mr6730885a.69.1797635222718;
        Fri, 18 Dec 2026 15:07:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:07 +0200
Subject: [PATCH v16 23/70] pmdomain: qcom: cpr-common: Make the quotient
 fuse optional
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
Message-Id: <20261219-cpr3-gfx-v16-23-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1439;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5Tjk4bgRhm1fEU1XqZtkHhEiBKhgTbEk4i3DxqdrF6c=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwqv/InYi8Zfu3vk12M9moGmPQf7fdMAoeQp
 cdNF1lGZaGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KgAKCRCLPIo+Aiko
 1YkzB/9ZZgDBqDXYRJGMdY48N10cDNJ4msyIF9nqDhWAYH/vjp1Kb0Wde6KFMKGz3hhsWkBqiJN
 H8uDeKzC9jHNcKAngkgUjnwu1NESbxt/ASNCx7UkMIlNXktJRdN5U/CvrSq5lj/Fem8zWkg9/Aj
 SI5thUPzHXMnyk2zmj/jABgmuAylyN919vWe6Py4HAjE+56KaQJQQiaLvWcU3rnVcRNqPyjX5EH
 9zzPll8SGDWpocfPw6VdpQF2Fxcct0XV+IlTMnUDVCb7asqkCwwiOMpXDYgr10K+eo/9Dnit7mF
 vUWG1hNPHBbRRvPYNUAzYZ2D/kpTUFuHnQyGzjfslPi6XN+c
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b25bc97 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=1dpQuRqhQTZw_i8E5dYA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX5hbLKroC6i1o
 fN67tg8oVFq8BuWNbw+O6BtnuGxt01ABIi72uDkQiCtcRXmL0A5ekjDr/AvB6qqhPMaBNe9FJsi
 A/w8LWvch7Aj71w9QhF/EFbexuO+UeOoHfgzHl6igczRexM2W3oUWyucnKmKOQT4TVREYNYReov
 8jjN093SmHc/Na6eJ8OsDK5JmIALH8Uzw/hHXCW32aGUqRrk1n29URkOc8As+1v28xktUGRbwer
 BfnZAQj9L27B3c3UHKvZAcLl8ASRr/YGUmZwxREd1PZqRsHoSPr5mx8f1incc9biT4XefIAjYPU
 u542X0N0N8sqVI7Ti1ZLs7THdtBgnfkQiEUbmA3fyHgxcd+yNcf3qUPEUxjSI5qEJz2D8ErxPAz
 xRie6HY8204+vEKarmpvWLFxuwrVBVYpUOnIzQIQ3rKX/6kmkntt+EOEqBE6hkLdhuT55UOkb0A
 lAikkDPi+DGxIJkikow==
X-Proofpoint-ORIG-GUID: Ug6z6wlpzy8nXngOFiY9xmyCZ0weeIxP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX+lRttjVi/ipY
 88/wNQSdewsDTypxaeoO5WSXc2wT0PIAMAY72sWzb3DpeBgS2kuG0ibCKCnfnh3kJxaPelNUDgO
 3QazaaY1J0C2dE+zhlUfjgOwktXMAHQ=
X-Proofpoint-GUID: Ug6z6wlpzy8nXngOFiY9xmyCZ0weeIxP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

Not every CPR rail fuses target quotients: the MSM8996 GFX rail only
fuses its open-loop voltages. Skip reading the quotient when the caller
gives no cell name for it, so such rails can use
cpr_populate_fuse_common() without declaring nonexistent nvmem cells.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 658c4ab38c51..35724815147f 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -147,13 +147,16 @@ int cpr_populate_fuse_common(struct device *dev,
 	fuse_corner->uV = clamp(uV, fuse_corner->min_uV, fuse_corner->max_uV);
 
 	/* Populate target quotient by scaling */
-	ret = nvmem_cell_read_variable_le_u32(dev, cpr_fuse->quotient, &fuse_corner->quot);
-	if (ret)
-		return ret;
+	if (cpr_fuse->quotient) {
+		ret = nvmem_cell_read_variable_le_u32(dev, cpr_fuse->quotient,
+						      &fuse_corner->quot);
+		if (ret)
+			return ret;
 
-	fuse_corner->quot *= fdata->quot_scale;
-	fuse_corner->quot += fdata->quot_offset;
-	fuse_corner->quot += fdata->quot_adjust;
+		fuse_corner->quot *= fdata->quot_scale;
+		fuse_corner->quot += fdata->quot_offset;
+		fuse_corner->quot += fdata->quot_adjust;
+	}
 
 	return 0;
 }

-- 
2.47.3

