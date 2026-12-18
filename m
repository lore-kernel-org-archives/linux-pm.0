Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635219;
	b=YHi7IduLeR15FUonC6woxm9Q0TXyj6gsqjqRfzYV4N39xBW4GAgA3SKV69rTckex/COU
	 41nAwf4K+aAjPa6bVAFJ5xhNlP9hj/ZnajQmciK4/Ky6vfZBi57RJmAz4LTGfOQnqZS6O
	 z8hanGedMojcHqlW3iwtpj9JxeGTJ5AAAarBrDVpj0WAgjxeDn7g9YA4PSVl3Kwy0MFuW
	 HdAP/7IR3rUSG1w00pTYLS/k2tEE078QwrOFa9CLUKl9LGX7MqQfhbOYa/Y3Pms74893J
	 WJ1mjBl93m/QHu9qhYzMN0W6Lr0+MRrYyVXiQjeLh9cM9XS+CAfvCqmOrbaPnXIe7ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635219;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=;
	b=uZS9SsMyvWniBxlQGGOFQiy2+ASByBPSCKKr9ArDF0xYgeHujhPgJakb/+3ZoGlzw1DB
	 tsexaTkHnBaRVRJgNyv3ABAPyAztWd595FWSC2TGKMWdrW7BZ/Iq6wlCi7Py/g9UANDTf
	 RuUTD1AP9XS8UdKnLPrdB9XUxaYKfdKz1EHPnjerBdEz+mtsczyXhJL+cE8ryd9MZn+tp
	 FjrrKNG20vS0QWXFjJSZGicJbZfIRR3sNRA0mUKKigfLhkJva8o528NPjrdhLwiuk/YbD
	 Wkcfe5VaPh/D5mC5qqJD9HYrPQySlhq5w2aGCZZkZQXGslITvdCC/n2MiPAdm2hLZ9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XeXtxLID;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahJeFkaY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E148606A32D
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E148606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XeXtxLID;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ahJeFkaY
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQaIb2144218
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=; b=XeXtxLIDwX5TpohL
	E+KfdbzoExwgekyjMO4tFudfw1DBSaPMhe3FB0sRGv+o4If9Im4lnnBBC/9GZKXL
	jKdzCPU2o6Nxwfcf+zf4HOAK7XHerVoDkgzy5wO9OX1eUIWD8WNwEro+HTDhUPid
	PXQK6WKt2GQDOOwHdhxoAgd2tcIq4kSFNACV4Yz4G9BPZCI9KIMJaTshC9rMU8lC
	SLkcWBFiUjRQtgSQN17M4w/VRW3kV2K7nHSEtGc3NNYcUZHfMjZ0JcaJsGOL0qsl
	1qDRwmj1yvaJYmNAwSMWS7lHycbYc6TNBgdHsSoLTFsQx3dm899prK0Qr7QftU+w
	4BojjQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1etb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:57 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9493e89d4f9so420211185a.2
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635217; x=1798240017; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=;
        b=ahJeFkaYnOSXoYMNJc3h8kzIOOhHVv0rZgK2vds3sMhVbMxqP3SXBLsnteZAt0NymG
         3vQQzhFkQzn517EZdYrakJhqOxnY33oY/aGziN8MJWmKIHAoCe4r4k4kuYbhswD8K7Pc
         bsWkQuDwA/HKDbUQ5temis+lVWxJrIUzYdFSfS/YfiFO9XAeWu1lCIf1PyVi2z7AzGdq
         KxH1aNhzb+Xd0XjA4HEhvxxxIoCsfnpuDPyMUGm9pp66o+p5BxJEWXaDDDf2FD/rheX4
         uv/qCcORjpZBIr59/d9FQcno93dhWqFdVsYZSzfeXvQ1tQ1xB5lieuIxbwi7U5v2h+qD
         s7rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635217; x=1798240017;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=;
        b=2op5N+TVc8Zf1amgO69Li0dqowv7kIdXMwApdZRsT/Ob+lFNxBIgr55zjnj89NoC4e
         9z5FIH615kbyrqXAYFB+LB/tryTLlYtSVIznPI5XMzQ95/BBKO2jKaycj7vo8rHeYeVV
         XP2gUSKCdukZKNNZY6IspMcgMKz2B4rBM/NEnYYT1ZUwl91t5DtQgi/3RaxkB+SqX6gr
         /hKAeSEd9wZ1+demod6GyDxbt1ERTJWZlIs1JabPCBWTwQwKlNwaonzUa3qiXMHI2Fwv
         l9rIbPSTsdDUXN6pX0XSjR2hT8S+prWVI5bqVQmK+KBPT3wKTx88MrSwQEmRK4zgywzq
         BUGg==
X-Forwarded-Encrypted: i=1; AL+hErEVoTG2ftNF5YQw99Q5G5suAAo6AYdXkVTxpBkNr+dZ7ruhWA29O+JqskE/q7Rb2gYfGrJ/d5x6VA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF20W1RTtP1wFSQ0/ushNvEJjbBPrdoO5GmD1jd55bJSejDddfC
	cSXOinYOku2OOYY/1RZGtCvj2WmIQsOH4nRho3H33hWtda78aAV4lGt3oFWCWFsGV4ysnpo4c60
	Sr/N04zVntD8aesV5FScuLrtVzhAhyLOb8JteE0CNDZUuiJRE6XPOvUfiZHTFGw==
X-Gm-Gg: AZFdTZc8NcCFDsRipO91JSTjToEEm7kcKLHf5p/4fPstYOv6pBrZl7WmtbPNgzUhKnh
	5bS68GRT5wrNF/6KTJWCbCuftHUyf5LsRU7JQUamtFJKqdP6pdr24MaMY7A0VjfmHUKh4xDN3FL
	HDw7o4M0jnnIP9lj+Tr9RBwN99YQ3IsdEQaxQc7059/W17OkZ3sJ7ZGIm0Y0dNbNfqzCD096CfK
	Rd2RlscMrNiLFTbC5+dkRwj+UsxHOFyrpVQA6S8r00zU72WbTsa7tEef2oho0D1VdJlhSxLGXfO
	moYHiR2llw58eZ7F8kpX/cspt2wmtqT0PTWeNZm/86kqi/ITGNu/hvFaM2APOl3XVsDnu4S6r5X
	BHCraQVc7+mGADsN5s7fS7yNNgulu4kYr6a5K1pCfs3OSKNXhgUXIfmvGdY0RmOK5OX4S2v/htT
	HnszxJyVrHFG/a4AEO2k0H+3txvfWGV2dfLROfVDOrZ7WHizEveOTqxfWCIODKss4nGqDiChQJ
X-Received: by 2002:a05:620a:44ca:b0:93c:bdb4:2be7 with SMTP id af79cd13be357-951de86b730mr6785985a.60.1797635216832;
        Fri, 18 Dec 2026 15:06:56 -0800 (PST)
X-Received: by 2002:a05:620a:44ca:b0:93c:bdb4:2be7 with SMTP id af79cd13be357-951de86b730mr6779485a.60.1797635216305;
        Fri, 18 Dec 2026 15:06:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:04 +0200
Subject: [PATCH v16 20/70] pmdomain: qcom: cpr-common: Add support for flat
 fuse adjustment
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
Message-Id: <20261219-cpr3-gfx-v16-20-1c47a84870e3@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzk@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2151;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=MX4wbn2s+2EqLGIgkylKNo/6xsB5BRCbG5oVQWdsAgg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwomrQBbPdoJF8f6CJNeMXHV1Qo1lJjdG3mB
 GTH/jJfY1eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KAAKCRCLPIo+Aiko
 1eNSCACiGNAV4eVkbtoty1biKys5op/1ojhc6ScJaX5mGiuUcfZCpkH3wSEc6lqW+unMTJYbLMG
 PEJlkqqlaShrwTxPni1JxoQokXtFBIoraFZcKkM23P1NSELDu+c3v4+FLLq0Tpwq+PgvPNbapec
 46TGCcMsCnkC7zokOdTL7riFwnR7r6gjJwMYpYhFCzb8h+GW2IfXq+zOAPVo3b/RbREfhxxSOsX
 C/5r59G8jNHbLyD8CYBILR+nEGPsN6+bpFbhiyKoviEppcIbjr0N1WKWYIQjk9IHvmxyfaG242n
 F8TIf8koIfmGTNoS/Mp9RE30fy008BlPFcgYCMWP9tlQjG1E
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25bc91 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=tVI0ZWmoAAAA:8
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=XbtVAuadWsDt54RRKHMA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=-BPWgnxRz2uhmvdm1NTO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: 0EctoAmBeUiViom8nVgy5Xp2mKEuzMM3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXw+LC/X3EJsRu
 YJjAu4SgBoTLNXAVM7iaZwf8BXeQQxGlE1dlbIimnAIzO0PPCSsUN/sbvuFrDWm9yz74RKRkH4H
 EawjMnuEPrn+xvxZnscLVEFkMEgvlygB64f4L/UfzQCTAJV7zGaedT8Y0s2k9E7SM6LgbZoZ7IZ
 i302hSCb8hommZw+JGm8qSQh56//JGCzOarTR3z+uVA5kL19gTtFzFrocncnqVDG9BhaIi1PLDb
 V0iNuKPr7AWvxGNGgl9DkaOdQdtknylNc9WRavotHcvOPm3OTfDJeKirI68JCERu8JezYk4jIoH
 g3EseVijL6VnYJE5Sr2jWXUIpEpzZGRGIqYwj/UxQ5htlaR/Cbmp0jVVdTz9mgInBeFqtnTBx5z
 WiZPm5RlmP5gMiIHBPdjbHs3Lrho372zRCWSQ78tzwQTNcUejD7oiWamWIoH+EuG+e3CEdXii3Z
 S30DV72mdDKyc0T0wGA==
X-Proofpoint-ORIG-GUID: 0EctoAmBeUiViom8nVgy5Xp2mKEuzMM3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX9r49P9ZhCjRR
 9MX5WYDw0KvabFrXwWT5FbWo/QPULLA9Jtq/vfID3UIUCxMzNEXTWlpJE9d27P5jjE3F4oP9aE+
 h182nl9fIiwHeqsULipprdFgtG7z95A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>

CPR3 makes use of post-calculation flat value adjustments. Add the
necessary bits to the common functions to support it.

Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
[Konrad: separate this patch out of a bigger one]
Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 9 ++++++---
 drivers/pmdomain/qcom/cpr-common.h | 1 +
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index d10cfc8cf56f..f388263bfb55 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -49,7 +49,7 @@ int cpr_populate_ring_osc_idx(struct device *dev,
 EXPORT_SYMBOL_GPL(cpr_populate_ring_osc_idx);
 
 static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
-			    int step_volt, const char *init_v_efuse,
+			    int adj, int step_volt, const char *init_v_efuse,
 			    struct device *dev)
 {
 	int steps, uV;
@@ -67,6 +67,9 @@ static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
 
 	uV = ref_uV + steps * step_size_uV;
 
+	/* Apply open-loop fixed adjustments to fused values */
+	uV += adj;
+
 	return DIV_ROUND_UP(uV, step_volt) * step_volt;
 }
 
@@ -119,8 +122,8 @@ int cpr_populate_fuse_common(struct device *dev,
 
 	/* Populate uV */
 	uV = cpr_read_fuse_uV(init_v_width, init_v_step,
-			      fdata->ref_uV, step_volt,
-			      cpr_fuse->init_voltage, dev);
+			      fdata->ref_uV, fdata->volt_oloop_adjust,
+			      step_volt, cpr_fuse->init_voltage, dev);
 	if (uV < 0)
 		return uV;
 
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index 5cdfc6e80336..f3a297860c2c 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -22,6 +22,7 @@ struct fuse_corner_data {
 	int ref_uV;
 	int max_uV;
 	int min_uV;
+	int volt_oloop_adjust;
 	int max_volt_scale;
 	int max_quot_scale;
 	/* fuse quot */

-- 
2.47.3

