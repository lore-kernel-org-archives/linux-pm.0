Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635162;
	b=41zKv8Xnj71hLGCBSvvVPzc3wLp5tdlQbX4+K4ChOYoTP+leRkcnRAaL2pA/lOOWa0AZ
	 8PXrMFGmXh6MIZhQGXhRX0LUCiQPas2ftxcTC1ZUNDCAU5pdgR3QeMRGlWA0MBc60974s
	 SlhIt6Rt/AFfyBti8eiSGGYJZZYFJIm/Y8iIXEU7fkAUJiBsNpIqUTzH8659/mO2LAod+
	 dmOAN9o4Enq4r+Z8XiF5xoPBnZQtkrhDQSzBq1snVu2IhdSJp6Clg4PpV8EPZBilCx1j/
	 HoZIAt5ekJO4llIMETRkB9wmhu2PsIGumBnnCizwvUky7bFaFN2CyvxEs7lvY/HVd1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0psBv5NcW8JNyP2xLwYFcLN6SoZqpdpb7D3/oEA2hlg=;
	b=pdljB+F+ZYRF1mIUf8edYsAHAAzTkAPvDqG1s7wCn2sLQ1gXSUyoBHBYZY4wfDUoDdKb
	 ejLgS9xt4nr8Y5OV8f93wttHXmz/E+D2+Ee+G+tPtjIb84j+o3FXBzQt3o3MzNyUlooGp
	 Jh7+fzabTohKJl2WCt1P61n0tq7qhVb2USanad8oivOzPqHF9EeDxsmwIQEoV4JLURVa5
	 RZ/NB0nw3WrUp1jWKA6PRm2PS/omaoHft+NPsd3UvQNEmr140kB1VHFKdwh97yq3TU/8t
	 joRp+y4JEWa2cmarVSWwmUNnxcFekAz3e75Wp8qwiCvwpUJSCrQ76TcrJkBsIAmG62w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sf1dsWhh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CLsGLWSj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FA5606A6B4
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1FA5606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sf1dsWhh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CLsGLWSj
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQZ92331628
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0psBv5NcW8JNyP2xLwYFcLN6SoZqpdpb7D3/oEA2hlg=; b=Sf1dsWhhw2BKIMkU
	zXqyQqazkJiWyqq0YBkv29BvU/rB3rIX+HoarS5ilJQjF8uFZZohVOsOPb9WNi2X
	R8+HgP8ZnVIvzL1qQLAC9Koaq6ygqZ99RhCr/6EhcO03laU2jA/Jqmx0uqugs04V
	agL1xtzkPspLLGoeEg1CH6sJH/NVdbhI1VmnJ/iv5fvMeq/SDssMPwosEJpw1kSa
	o2/s4sMQDwdB5x2L+YbFkF0OX3+AqSWEu44HAdWluA3xDfH5ltyPExLRD1E/kECC
	9j4fLJJjY5R8H7jAPeV/hm4nesLJW/LHDsW62bmJ0wDO4l8/laPUQlxVejoYNiGF
	hyUA8g==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrh0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:00 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db2b6d1803so1942136137.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635160; x=1798239960; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0psBv5NcW8JNyP2xLwYFcLN6SoZqpdpb7D3/oEA2hlg=;
        b=CLsGLWSj9x7X7Yrym4wUvbeoTCbA9gTLnMxQI5nlwfdVzJCs2I97GZ5QtTTkTrmXmq
         p7uEig0jj5512sv4WGR7p9rQ78AWGePCs1mWKTjY1UJJTIZlD50IRxkMGtGTcbB8nM56
         nnea8VBJcSUlOz9hnEGsi1lP2KFI4oHHyE6sGpzFiFXYXXFXGJOqEWS82MHI/OW4bVTS
         LXCKh71DZFcgXvgUqxpC9xYWe0UV/7eUKTcmNr4ugtXA1no8qyB7U4SHcVaegcA2LU0s
         jfiigBp815fAAElITQOLj8pVn9gfJFMwQXQ2VlW6ivE6fFl6KshiOYShghMZIyZ9DltM
         MRdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635160; x=1798239960;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0psBv5NcW8JNyP2xLwYFcLN6SoZqpdpb7D3/oEA2hlg=;
        b=DchklATGptBQ6FqvlmLSx0YRCqIxjhbcBenxp2naSk0MSKdRNdlzIeYN17DijOh4+p
         5cFbnErQgcP7YZR/NpQTV6Fl6//+BLQSJD4qK0/RB5SMuN/5yG9gWWuMZa7y0Q9xmQge
         StD5vm2LMzoFGInevvUTYH3ZyupRVABEKHdLfuKwqVlgzu7uN835SjMUkv7pZNmDfaZ7
         7uKJgD6FrjWz6KkpUaW06UMeI1s+iub52eTpgp6zBZNGFmWgeLzTpj7POOCTL1qwK9ac
         TBIDnpk6ytuvI/9wyam/t1LlIwbZTBm5ui3/QYwNQMATiBDAxq4HKEoWxdclwYd1HDFA
         xPNg==
X-Forwarded-Encrypted: i=1; AL+hErFKzkBRATMgcUaNyGpAGRTe1+0cK0/NIB8FrkS9p5bO0j5vMVne6GitC4PsOrt97DjirQk3DLzxxA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHyqeopm1Hebny4pdohu1zmKU0R6bDu0tJUWiQt86BV+LUjCDN7
	nVHdaH+39Zv02kVxyB8ewgIByv4pM4XK6OfbrZBxNT8vnBN6dWxWF+OZx5V9nEY42urSMs29vyD
	aeu4JKh62stQ/nqFtgqABtHajxMbqexEdeHG5GwrOHg4o1fMdweSYXmg3+OOseQ==
X-Gm-Gg: AZFdTZfDW3XWc6t6tUpTv3uNrDYMtnjsc4n6ElLh/Thuucl6aqVONaKV0Lc8IUZsqL4
	4u5cmqxDdZEoNXlYPyOuDYvU4LpZ9LHYRYk3DjO7YacDT+5j9zJDc329Pv7Whl0E9nBItkFzUQr
	YijKnpQDxeEgZnfRjYA9uFS1z2NDLiFKX2ppFSMMu3BIQcA1HULl9pO6XukRHL3GOqdamaxafoU
	H26rir2W/7DJBFgkKMcGJZUv5dVoKJcwDcMh3Hp9rRbB8q8ulWOhWmqfjf87PJ7fALy0NV38LKO
	bdjCmvu6HS0o2OAmDHiVKp5OuJYadsPiedgNpV/5r6IlKFiGEFX48XiNhnqT3tJ/5yb39NSjxr+
	IQJb+S9o2/vmDX8/Y3+2N/jWzHFWpFMz7FwJgk3CTTIZj8KtoXAGch/kCo6r7t1qd6MlSXLMKri
	w9+y6pOKCEIQkRsHHkRg+rlLVBVK8hBelP1L5zg4DpH6nvmPAmINsOMbUqcK3FzfAa6CY030QS
X-Received: by 2002:a05:6102:3f56:b0:7db:bbe5:8eca with SMTP id ada2fe7eead31-7dd908e7529mr58865137.22.1797635160215;
        Fri, 18 Dec 2026 15:06:00 -0800 (PST)
X-Received: by 2002:a05:6102:3f56:b0:7db:bbe5:8eca with SMTP id ada2fe7eead31-7dd908e7529mr58848137.22.1797635159780;
        Fri, 18 Dec 2026 15:05:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:05:58 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:50 +0200
Subject: [PATCH v16 06/70] regulator: core: don't fail the last step of a
 stepped voltage change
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
Message-Id: <20261219-cpr3-gfx-v16-6-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2309;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jXAeor2QIzhk0/cmusOznvjipP/25X4SuVgP1wltsew=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwggVpgSpDNEbUU7erDhqFUGMMt0yK0ZQMkD
 5KxeBysjWeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IAAKCRCLPIo+Aiko
 1VfqB/9EC8Ai24WWnBzymBEZ1DKr//gAHF200cifd+OqotXZWPly6wCxALV9LBul25TXuXY1CsI
 dnc43+95S+OsK14miaXMa0Ucz8YqezLHGTRhMVFCeAYBFv1I8GO29jhrQziVqDt4yA3Mtnw24Up
 Nv1U8MoPCnCahBwLSGmhlbzp4o9mAnFe/rO1dWHc/ntJWZHcFjUJc8cjhjEffT2TuF9KGOJ9qZ5
 zEF1/wU0BFM89ft7NDcr+S9Jj8kxu/QQAljQ129PY3trzIL9/BNbL7cYCyqIU64PKFA/mI+/9CC
 4gQ7/gG7c21ARk5PsWFSKkF3TbtXImoTA3XIO7LLYDxSU67A
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 2P-kjAJdPGJditM5qooRHUzeDoXevS6A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX/YlGFCis7Ee2
 a2a2TSCkM28RY/5smrZK7wTq/Sz+AaqX62im6HUM8HTe29+OnIWIyUAgiNJdynUf45DM3o3GzMR
 Bg65e0tYaopvusjs4YJKVszVZPfbxVk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX8UuxGt2vRNRX
 XonkvH8MjyWHMeJRhFknEcGPxdiB9nqpF8+piRSbIzf6RYHk8iyNnahgchJ+ZWnIcm8Qb51l/Xq
 Y0QO66Pu2zrQoAhR4yPT9OQbBDEpqvPD1vtqhoT2F9uou/2Wok+IUiDp4ipaLjS38QnItXjcNSZ
 8CTQ5dWPH/zDrMMbRWw3tBgZvamqzlGE8VQIuDPWCvZ6/Gd+B94wPSe+xKn6we0nwUkWICvKB/p
 NlKf5EjZqJtLJwY6vpIKlCcG9mGupgA/vit/D+8myTnL+06jyZiIK0eNYE+W1u+/1lxkKI7T5tl
 sl7Pa3dSrSaRNJ/iq0ol5M3C/AMyVcZX2aR2FOc14+WU4cKf1ft91FJ4kt+YY5eX7LPLwNBAFgJ
 TG17rRstlvMK4ehqtQh8JWyUT0ba9b4ThxYocxBYw2/5qM8UdihZXfnIWM+AzI7wPCQFDGCPu/g
 /wUWU4WxA6QIwqTG97w==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bc58 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=9sDjWJQSyPGzc3SM-MkA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: 2P-kjAJdPGJditM5qooRHUzeDoXevS6A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

A voltage change on a regulator with a max_uV_step constraint is done in
steps, and every step after the first has to bring the voltage closer to
min_uV by at least max_uV_step. The last step usually covers what
remains, which is less than max_uV_step, so the check fails right after
the regulator has reached the requested voltage and
regulator_set_voltage() returns -EWOULDBLOCK. On MSM8996 VDD_APCC is
limited to 150 mV steps, and every CPU frequency change that moves the
rail by more than that fails after the voltage has changed, leaving the
consumer with a wrong idea of the rail.

The same happens when the regulator settles above min_uV, because its
selectors cannot hit min_uV or because another consumer holds it
higher: the step towards min_uV falls short and the change fails,
although the voltage is within the requested range.

Keep stepping as long as a step brings the voltage closer to min_uV,
also by less than max_uV_step. Once a step brings no progress, the
regulator has settled: succeed if the voltage is within [min_uV,
max_uV] and return -EWOULDBLOCK otherwise. A decrease to a wide range,
such as (min_uV, INT_MAX), still walks all the way down to min_uV.

Fixes: 10dfd36f0784 ("regulator: core: correct convergence check in regulator_set_voltage()")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/core.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index d65b75c48006..4b030aa127d5 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -4222,9 +4222,16 @@ static int regulator_set_voltage_unlocked(struct regulator *regulator,
 
 			new_delta = ret;
 
-			/* check that voltage is converging quickly enough */
-			if (delta - new_delta < rdev->constraints->max_uV_step) {
-				ret = -EWOULDBLOCK;
+			/*
+			 * A step that brings no progress means the regulator
+			 * has settled, possibly above min_uV, held there by its
+			 * selectors or by another consumer.
+			 */
+			if (new_delta >= delta) {
+				ret = regulator_get_voltage_rdev(rdev);
+				if (ret >= 0)
+					ret = ret >= min_uV && ret <= max_uV ?
+					      0 : -EWOULDBLOCK;
 				goto out;
 			}
 

-- 
2.47.3

