Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635155;
	b=rCC280E2L30LuEcwoBXTq0sBRcGqj72Hkcm8p6nSqUuCbl7qgq/ZqOp6r3qXRY1qzT0N
	 fVLsszcjBst6xkpI88ChoQXP5TY38JBoKbArhD7qi6qJ+p8FrII0yECpuYa4c1X8wkF4/
	 VQRRVSknOz/N1MoEv3jir7IJ7fPbNm32L/NdvaouD3hgeMFGJ2rfOpBRczDliQcO0URH5
	 bvUWgble7seDXml2zrOv1Fn55/AL/dzmQLPaQPJNHyVwdTcatPaXdBuvx86oU0Z2uCWUQ
	 C4R1FcS2TbAm/fDE37EppOkXA5suQEO4tfRaE71YG+ZfZg9oB591i/BX72mU+VsCRWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635155;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EMUxELoNfcu9AOCCeTwEaaMplnemlIpUvxEnVZOeZzY=;
	b=2LvtvbPH4aDsdVFcAe61TxJPz5xkDjAQjWY49y4QQTirpLSzPs71un9Ni8ryIAV/4Y4R
	 MS8F87DRHCq1TfJCWyhgnfn9IeVflwAeuGvJvza9yowk1ga3f2Viq7JKLdULA0KKctgDJ
	 R6WhdgCAv1HvsHUAWwFvaH3kL0GLPIrmmdR+2qpYDAmVsb7MmatA4Li5r1NvZGJWlo3NE
	 jfo/hv5MZ77mjG/ESv+k7EiAfzYoilJPI0DkPk/VMRUzQHRPYdzNV23JBq+PIOevYnidw
	 KQNXBLtsg1jzPhanHQDvzvv94ZwEO10pX6JP5QD/4nJI7gaXKlODg08a/Ww4oi7fbrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WKgLUcFi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FZtlLq51;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C0F3606A333
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C0F3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WKgLUcFi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FZtlLq51
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQUnn2588405
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EMUxELoNfcu9AOCCeTwEaaMplnemlIpUvxEnVZOeZzY=; b=WKgLUcFiDds9CuTi
	0zn2vWeZPhksx5Y7ZTS1NJgHOTsArKyA+cU10rE9IasvH9+TvfzZ05iuRGjEr5ob
	s53Krf0HrXzRjUeg3O2ZYmOgi0FLcWPq3jOaJg6oqWxgMGPzJkcWigj1xotUuWPE
	yozs6u/r2r0dXAsD0N+xU6jQzeOH2eb9jVvvCzFbVDx48NpnYn2dWHyc2EOaGyhk
	VFHmxUsxuoUmKH7hZcf4CED/WC3WTjbXSx2b5mEeHkcGgW30j5vMccntj91AelEg
	5vyf6pkoeHM+uCqI14nccqdB9xjfZhbXSQtzvTFUW++tP4r+nrgTmpRGYZaBNnck
	9GN4vg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3t8ky-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:54 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dd8852f043so473680137.0
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635153; x=1798239953; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EMUxELoNfcu9AOCCeTwEaaMplnemlIpUvxEnVZOeZzY=;
        b=FZtlLq510vj6p2+/7B+oQKpiB7qjAT23o4s3tkWCk1sqnnin7UJI7uzzPtP7jSSPLo
         TCekGHyXbgnh7ddr1Uihy3uFthBMOki6v2vNXZrcoMjTXfEORazavwaboFa+KJcacegm
         m/gr36mAw0qvlUNgozbt+z0AABwhUxpeWvo2NyYa3+veJSn9Y5qmdHoZq3jhycbzRQex
         f1HRdCge63AkDl5iYqw6dkdO38QbiN6lHp2jIbMiR3IPh1nzIeJl+7DTkZWERCJmTpO4
         5JRnnxbMcOJfzt0cJ7GIlRK/QHozzQdDC138IDSyD18WoAYnb64xvz7t9kNgAPuMP/bk
         Ryuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635153; x=1798239953;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EMUxELoNfcu9AOCCeTwEaaMplnemlIpUvxEnVZOeZzY=;
        b=XLU6t6L6yjbOxGARHThRtM3qIXPajuJ6s8s0l/EacdHvOXK2P2Be6IL6rNY9FBpjLv
         keRtHxoGjevQbyc1n+C5z4fKjUswHG9cCpcjI0UJ7UPATU0RxVk8mtJqUy7ZnrCPcVEW
         tHRsl6rFzjGZj6dhwMS+i7PjClTEahF+PBfM9Qld3xgXWB9jvU4+Ozg1p+LG2kijC6WA
         rLvXfbSScmYzMrP31Jxms9DPBc5FcnzsakWY2fo2rjhLEeGy3Ux1JMnkvK2Ra8G1ZMqh
         k2HELGw8qKXI6hl2SAjGCYmiUQo0/4jaO20480VIJ8qfX8MTigOrH5iUznEpGabthfmJ
         s/nA==
X-Forwarded-Encrypted: i=1; AL+hErEYAFh3ES1hTrsuumAKZgiJS70hO8NljXs8Kp46d8QK0qzsF+nMJOs/qigl4julilk5qpM09ZcKrA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4tAeHPWdBCBLV57rPqS5L9oV/eVowCfE3kc3J6HpSu6wTfer3
	aWo1lbH5eybvjPfb+SpwZKLAoBhnKbLWEEEfXkp8IFvsOc5yVM2ZcBNunTFbdOMndYAWJLSIt1d
	n1llsRDLjR5ndZ+nxqnKxljWFPGwJPOiv8MwfJ7znLeMk/xfwXsgy7SPJcQC8Qw==
X-Gm-Gg: AZFdTZcUD9/Bel6trhnj97a7fFnpV7+MbCmdNzW59C4ZMTB2Q7QwWZaztFXGVpLAkwz
	FZzFv4EvzwYPBw5EVb3wbw/LRDZYOF2Ly4MrmcZyjr5UmclZybG86uZjLpbdhfzt66Bcvs2sW3Q
	rJEvMA8cGH1b6P8jRzjfxidYc+ak/MbbxQ/MR6ictfzqX60fg13UV1SN+WpEGmYcBbCThM0CUEI
	kU/u4F2qrUGSiqEexOpV1ql5gauSuurtWyjzjW14P5KbM3bwJHpRJ97xXahEvyJpIyJlnnW3DSo
	91o+ZCFn2ib9XeyzxdwXtI3Dh2uVuwnfgm8XgEFSjDK0Epl3l+7FyEEcg9cLilz+K+3zdUFSu3m
	R71e3rdmcBOr7KH5UzBW0eadjryx1EI9TJwubwLlFKlAAtu9Xa8evM1NzqZv5VZNESxLc6A06x2
	JyGRNShTrtKdjaJBCoLb2JnPwU64LCMK+BJJcxQm3sTMIctXkt+pGlWYBwExqppZp3UQgTJqcj
X-Received: by 2002:a05:6102:50a9:b0:7cc:2674:b78c with SMTP id ada2fe7eead31-7dd9088b640mr57953137.7.1797635153463;
        Fri, 18 Dec 2026 15:05:53 -0800 (PST)
X-Received: by 2002:a05:6102:50a9:b0:7cc:2674:b78c with SMTP id ada2fe7eead31-7dd9088b640mr57905137.7.1797635152966;
        Fri, 18 Dec 2026 15:05:52 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:05:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:47 +0200
Subject: [PATCH v16 03/70] drm/msm/a5xx: support the GX and rail power
 domains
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
Message-Id: <20261219-cpr3-gfx-v16-3-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4894;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wkZx0LCRpKnDMPE1sniD+Y7Gmv6TfL1AjxYdz0K5ziU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbweK/J4w7goCvGEkrmq/qU2+ove9dcIyY6On
 k2J9lC5OHaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8HgAKCRCLPIo+Aiko
 1RQCB/9k6UOiRZ4dxpoXVXpf1FI25mlp7YIgJ7ZthGS6XcBpFd55W2LtDC9JLb/CCdNOL7jc7I7
 +2hBpyeCaYkmtJCr7IUMP2XI3X86DxeboFEfAaoRr1Ds/97gIbQbJlvNRUVSCm3M29gt39hcUBI
 jh+d/626PsmRwBJkJdtu9rruthtaGBF8vsHhYcJdxdnzqLsucTj5aEyRJCMSKYLpN2Gu+ia7dOk
 yZ9CpFM7Obx0MM22Fq1Q9kSkK6hpOPYNu10/FO0y9qgx+vum964IzfMySWVav+tj8X3OInPpTOu
 zGnKf+uMtQoIH4vjiPEIu1iswg9baPPvGXFXvurVlIsRjb1G
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: lR_ybjf0Gd1ynhlPvBGHgerZLMt2WrQg
X-Proofpoint-GUID: lR_ybjf0Gd1ynhlPvBGHgerZLMt2WrQg
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b25bc52 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=ESk8hxclHPqSj6xnV9UA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX77ykzrh6Wke+
 32MEAXbKlF+/RfR9ngGEfvb97/2HASi8V5LhdY10Rs17YvfmBb7yOGejqRdvW8QjNqHeW22Cy4d
 xt+9B0OeDVpsurTns3aAu0YjOjDVJm7l11L62bX4lU7iL9a2ppgfV7dkv6A0yRSm6hHEKS6vSUy
 7jY0q5V43PXvhepgF9dmJgxZFg2ZQlTKG68kEZ4URsA2VSvYowDRPLHpZP6hZ/CqUR0b+r8B+ZF
 reduotpn75cXLTtPt9s3BEpcFY6PKLJwx2TiJxb6+kIN5JrEjPND1erCm4LuLWU7XB2no39hTz0
 gkJx8h6805vGmKhZjYh3iluQa4AQdyHGqwk8VhROUZyR+zb5v73P/AipkSazcgxgQy5bUoJ5sQ7
 FiBHoB6e83CDVIQukJnVmuST9pyfYMmIMDN5a9e2CPBdAcC7tH+lH5Yb0ulEzznMBZiyQpmo8lh
 dP+8SisXobYssrJsLCA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX5303nLqFCgzO
 l7zaAjIUdniIL2W8Rl6tsBnaG3w+8cqy3HBcWAcN6HUX53I0J7pXt9+0iw9wxZ1uBH54/sqcHMX
 /tUlbEOAZE1LZYoIItZV6B5FOLcobjw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

With voltage scaling the A5xx GPU needs three power domains: the GX
GDSC plus the performance domains of its rail and of MX that carry the
per-frequency level votes. The rail is the CPR domain on MSM8996 and
MSM8998 and the GFX memory accelerator one on SDM630/SDM660. When the DT
lists several power domains, the driver core attaches none of them, so
the GPU never powers up.

Attach the GX domain by name and control it manually around runtime
suspend and resume, and hand every other named domain to the OPP core
so that every frequency change votes the levels listed in the OPP
table's required-opps.

DTs with at most one power domain keep the current behaviour: the core
attaches GX as the device power domain and the new code stays inactive,
so older device trees continue to work unchanged.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c | 60 ++++++++++++++++++++++++++++++++++-
 drivers/gpu/drm/msm/adreno/a5xx_gpu.h |  2 ++
 2 files changed, 61 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 647628cc772e..d31d11ddd34a 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -6,6 +6,7 @@
 #include <linux/types.h>
 #include <linux/cpumask.h>
 #include <linux/firmware/qcom/qcom_pas.h>
+#include <linux/pm_domain.h>
 #include <linux/pm_opp.h>
 #include <linux/nvmem-consumer.h>
 #include <linux/slab.h>
@@ -1064,6 +1065,9 @@ static void a5xx_destroy(struct msm_gpu *gpu)
 
 	DBG("%s", gpu->name);
 
+	if (a5xx_gpu->gxpd)
+		dev_pm_domain_detach(a5xx_gpu->gxpd, true);
+
 	a5xx_preempt_fini(gpu);
 
 	if (a5xx_gpu->pm4_bo) {
@@ -1383,12 +1387,23 @@ static void a5xx_dump(struct msm_gpu *gpu)
 static int a5xx_pm_resume(struct msm_gpu *gpu)
 {
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
+	struct a5xx_gpu *a5xx_gpu = to_a5xx_gpu(adreno_gpu);
 	int ret;
 
+	/* Power the GX domain up first when it is under manual control */
+	if (a5xx_gpu->gxpd) {
+		ret = pm_runtime_resume_and_get(a5xx_gpu->gxpd);
+		if (ret < 0)
+			return ret;
+	}
+
 	/* Turn on the core power */
 	ret = msm_gpu_pm_resume(gpu);
-	if (ret)
+	if (ret) {
+		if (a5xx_gpu->gxpd)
+			pm_runtime_put_sync(a5xx_gpu->gxpd);
 		return ret;
+	}
 
 	/* Adreno 505, 506, 508, 509, 510, 512 needs manual RBBM sus/res control */
 	if (!(adreno_is_a530(adreno_gpu) || adreno_is_a540(adreno_gpu))) {
@@ -1429,6 +1444,8 @@ static int a5xx_pm_resume(struct msm_gpu *gpu)
 
 err_suspend:
 	msm_gpu_pm_suspend(gpu);
+	if (a5xx_gpu->gxpd)
+		pm_runtime_put_sync(a5xx_gpu->gxpd);
 
 	return ret;
 }
@@ -1465,6 +1482,9 @@ static int a5xx_pm_suspend(struct msm_gpu *gpu)
 	if (ret)
 		return ret;
 
+	if (a5xx_gpu->gxpd)
+		pm_runtime_put_sync(a5xx_gpu->gxpd);
+
 	if (a5xx_gpu->has_whereami)
 		for (i = 0; i < gpu->nr_rings; i++)
 			a5xx_gpu->shadow[i] = 0;
@@ -1848,6 +1868,44 @@ static struct msm_gpu *a5xx_gpu_init(struct drm_device *dev)
 	if (config->info->revn == 510)
 		nr_rings = 1;
 
+	/* With several power domains the core attaches none of them */
+	if (of_count_phandle_with_args(pdev->dev.of_node, "power-domains",
+				       "#power-domain-cells") > 1) {
+		const char *names[4], *perf_pds[3];
+		struct dev_pm_domain_attach_data perf_data = {
+			.pd_names = perf_pds,
+			.pd_flags = PD_FLAG_DEV_LINK_ON | PD_FLAG_REQUIRED_OPP,
+		};
+		struct device *pd;
+		int i, n;
+
+		/* Every domain but GX carries the rail levels of the OPPs */
+		n = of_property_read_string_array(pdev->dev.of_node,
+						  "power-domain-names",
+						  names, ARRAY_SIZE(names));
+		for (i = 0; i < n; i++) {
+			if (strcmp(names[i], "gx") &&
+			    perf_data.num_pd_names < ARRAY_SIZE(perf_pds))
+				perf_pds[perf_data.num_pd_names++] = names[i];
+		}
+
+		pd = dev_pm_domain_attach_by_name(&pdev->dev, "gx");
+		if (IS_ERR_OR_NULL(pd)) {
+			kfree(a5xx_gpu);
+			return pd ? ERR_CAST(pd) : ERR_PTR(-ENODEV);
+		}
+
+		a5xx_gpu->gxpd = pd;
+
+		ret = devm_pm_domain_attach_list(&pdev->dev, &perf_data,
+						 &a5xx_gpu->pd_list);
+		if (ret < 0) {
+			dev_pm_domain_detach(pd, true);
+			kfree(a5xx_gpu);
+			return ERR_PTR(ret);
+		}
+	}
+
 	ret = adreno_gpu_init(dev, pdev, adreno_gpu, config->info->funcs, nr_rings);
 	if (ret) {
 		a5xx_destroy(&(a5xx_gpu->base.base));
diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.h b/drivers/gpu/drm/msm/adreno/a5xx_gpu.h
index fb05f1ca3e81..42dbcfdade46 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.h
@@ -14,6 +14,8 @@
 
 struct a5xx_gpu {
 	struct adreno_gpu base;
+	struct device *gxpd;
+	struct dev_pm_domain_list *pd_list;
 
 	struct drm_gem_object *pm4_bo;
 	uint64_t pm4_iova;

-- 
2.47.3

