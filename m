Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635159;
	b=HgDQddf6nAe3Xdc5plEJga6qfdKBAAWZv4d5nPdW09AdFRkRkPbnlyQtqRZQ7gRGVuTE
	 VEV5EWZ1hZt/TFvTa3YyNrzMQSSq8qIyzzaNqTG8eXUzFVNNOnq9gEA7du+82XUaH4HWO
	 zjfRKNkDpuISGths9TGl4R4eDqk0Yx16dKtWCpUgy1cM///Bt4qWromtyDNR/IEmAfIze
	 6OrXx6HxLNhGv8J4moktqnn4B18RcI65mQdYaRrGpHaYntCzEfy1UwOChBQIq6hMV9JQL
	 lsm5b39ma1BBBho8uTL6a++ZivyeYc5xwPEXdBbfSWIV3HBtamMDxSicIfJO1SnXexA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eKkdj+3ewvjnPZnBAEVvRhWB/Vgvym3Uwyf5q7frQN0=;
	b=rlrTY0TxWiASqpV7YsDmHovyj8L+otg+fisdtymdSqV1kVFRxX9EOm+kCjWeqk338Skw
	 OBJu3N0YUeKr/ItHU6TYBk7ZQ4WMywuFEeKoqpt7uA4F6ZPxP6OrtDGpLR8lQ9TxDMACm
	 LFP89s35tT6A4l6c9D8fAvuhvRveOoFS3QaaD2OdvcbMIrZsZdPGcwTtxSHZuaGlUeWpp
	 oBXjyUJzta4Qtbkn9XhOYVkbS18s5O4rL78tLYY2WDsM4PNkWqd8z9zDrgm1hdVmcqnxr
	 owZxcZP0o88eGcbSz49PGeP/vKYNJ6EglUI1pfdGe6CrK4TCCEz5d9CW+DYIcUu19iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=clPDG0DL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UTDsYa8a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB91606A68E
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB91606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=clPDG0DL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UTDsYa8a
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJXFqr3158576
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eKkdj+3ewvjnPZnBAEVvRhWB/Vgvym3Uwyf5q7frQN0=; b=clPDG0DL18yOJOk1
	Anrr7FK/w6u9I9G0WXa8oHi24zS3Hb58zDgLjodkjBPjEoHweGI+tnnBSS5RD2fo
	MENv7LheaHSv46CFbTWl4GrqsaaAHmROYb8aT3Z8FeDtmtKVY6TDFw4L+iTve1VR
	lLPLJfXlwEyAVhz9RM8SwCRwjYn9yD47V7uwrhU32p7jj7HdCzozc6Lixx+MHpaY
	F4QIMHne/ZRmut4rI52Tb4E/PovFuZ+d1i6+Mi+IATFQMv4St67yZWYx2e8jW0uq
	buiO4pfaUu+bxG87syeutka/ohGltN0RMsGJEwrRSNraOCjoz+xi+gVmO/0kP5fL
	rQhpPA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb3c8kw4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:57 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a187274d2eso1981152241.0
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635157; x=1798239957; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eKkdj+3ewvjnPZnBAEVvRhWB/Vgvym3Uwyf5q7frQN0=;
        b=UTDsYa8aCxXyxqlLAdNa5RPrRULIxSqybdmmC7IO+JW4ECv37WEmXSrbrfzYqdWbKU
         fB/s0t81H9TIp3YSoMkOMqDfRzKCUBlxPAL9nFqs7drdYf+LRqbGrJ3eDAFLDY7VYlKW
         WCMz/Q+0GGqYd7l1NfVDYsvDux4sku4G/aiPxqOrCKZYrSvNYUpnURIZIYJQH76cl1Fd
         y0Pqz5eNACkxFFpLXGjrtEOJv4Qltg3t1+QZGDUGY4Mzyfvt+efG/T7pvrffe3X74SLF
         tAgiDBnadi5Lg/5HZ8b52wG6H+FFe4/bu2Tnfu713oeNQVB6mUpJc9ZKmWn520TSmOtf
         lclg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635157; x=1798239957;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eKkdj+3ewvjnPZnBAEVvRhWB/Vgvym3Uwyf5q7frQN0=;
        b=kltQlrUV2KmYUH/3VMBhzSxXpS9XGUxzVPp2HMRTHSZTfMFf64rEnBpMN7zjwag5vo
         gSmGiXIe9NWfrqN+gqXSPRkxeNLNtFRg/XDm8lOHPhCcJvzxxgK0hN8QzWrP5FcHvNrB
         QM4WEBQKomiX6XfLL/QtwUJqxBTPfgLKcStvUJ9R8ork/mskrRv47172kwbPQw5Tes//
         jcO3r/V9Dk1A5JwpHoLBKYSHEx+R5ulTYJCY7tnrVc1MN1asqyssQid8yXHNGOltWYh4
         1WnJ8EB0xvTZ7WZ13h2/kWnyrn3/c7SyWGQKj96pzfWb77dCXEXYtFT1D5AXxDOe9Zcd
         iO1g==
X-Forwarded-Encrypted: i=1; AL+hErEnIgtXB7v89WnZ/dubjYwoZRfkkN0uHwL9IJwrkYuK7JMbfCXk4g9Axt64xy2GNxv69bb5n4piOA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFiBxj7jLasa89Nryxt6ANonISQAmjaGrRsMpFQ3H+BaiDOcuyP
	rEI+KPaapDH3ZaeHZ/Mb0m/ksUMyCI5WWrrFiyKI5E1+RW3rhPhfWRaLwZkPTAOPgPr8xx1qYud
	VU4sxcuU45FBf5+HuzOLxdx79vVUCnmhmO7xxl0WDycD6THAqsmu9gIAc+HgpIw==
X-Gm-Gg: AZFdTZfVnnAFXefuQ9YX2RSLfbPK2fnSuXEEnhoq8H8YqD8uZe4gx1WZSleurZR35P6
	ivEYbeYKT9IXmOuokAFGauyuRtzhnRHhtvlxWtu9z+evzbaHzasPIYxae/TX7wTdzf+gc3eYggk
	QDPaP8n2GjhX4HVrO1aOYsZLEbXlI8Og3yfwwpGlP1USn+VQnW06dc9QE7BCzU/G/EFp/wWswVJ
	TNmekC1OP65vsb1K4xxkshmiyx+XemcQZ/8qvgH/9cffSXLV5xRnX1ce/MO2/i8JKAgAAa/cBgU
	7kyDrcHMlaCsv9IUQcdq5KVR+yhVqJikenKvoFMlND0uJHhjUvTvYiptAVmZal/HLmxgzM0Mh8o
	LgjhQh8T1UVxC+7w/KdHbGTLXa8LswSZmixD7X1/nWKgYe77TGR8vKLqrCZAziK8GrW8xy5SjfP
	pPG4pwG/DRCedg1seCqofFDW5r9oDJCdMRQZPld5YevBhhI48Xhlbv9VHSVaQriOfjJG11/g4U
X-Received: by 2002:a05:6102:688e:b0:7db:1828:d61d with SMTP id ada2fe7eead31-7dd9088b50bmr65252137.8.1797635156783;
        Fri, 18 Dec 2026 15:05:56 -0800 (PST)
X-Received: by 2002:a05:6102:688e:b0:7db:1828:d61d with SMTP id ada2fe7eead31-7dd9088b50bmr65220137.8.1797635156313;
        Fri, 18 Dec 2026 15:05:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:05:54 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:48 +0200
Subject: [PATCH v16 04/70] drm/msm/a5xx: map the A508, A509 and A512 speed
 bin fuses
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
Message-Id: <20261219-cpr3-gfx-v16-4-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4950;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bC/qaTtzzQqDGN5kgv7v3k9FThyzt6SRc/gUoqhgVjc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwfXbw+Z4nZCI+wyaXjYLp4Npv9r5+cWf106
 9GTsnlTasiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8HwAKCRCLPIo+Aiko
 1Qe8B/9zWAaBilOhiszeWoh6iF8yCU+xqGkmM4OxBnoHVi/lSu4NbpnpWP8s5QztEnzko7DtnIf
 D6E2wIlrE6lCPOF7xkhyi0w7BqcbOWvgV9jp0uICXgOXR1WmL6UplTd67iN8z7+TGb9IIdYJZBk
 /HK5VmGxgq9C0n2H76qRjQT2nPV+BLLtQrEFUMrwhQ3sb8IVr7QpLNE10RFV9blBXHKlFKk6YAL
 kdg3fNf8FwdAowhT9+1itJbFySo4wFBsdId0zpU8x3YYp1JBKrgn8vHyjpUItnIiTqXAfl7yTgi
 J84hppwuqEZs+O+xZf8wsfuDFdbxW+OMGqS3d2refSMpEBL8
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: QcXRkQdpX4cjBV2kIY0ObBoF8sQJ3LnW
X-Authority-Analysis: v=2.4 cv=Sa9i5fRu c=1 sm=1 tr=0 ts=6b25bc55 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=U5uHxgJEBKFnPN0ct0wA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: QcXRkQdpX4cjBV2kIY0ObBoF8sQJ3LnW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX+R1r7x2nTKmA
 +06CZ3V9zYUVKzXn+Q/Zxb3IsAsXmD8UvfqGBEWsA7I+ghgxxPMu6kWin37mRfrF43es81B2lsV
 LrVR8N2GKeKK6Yj5ltxb9upOR78ev5s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXxtm/y2Siylue
 JZQt8vitrEs6LtyYai1DIi3IVkMFxbVr/CyT22Is1+y2mUrxh6EH7KBMns3DPOT/vW5gm6F/aQz
 E9cl8Z4dK7huN4h8qetokg0iOJHdByB5fBnfzQ9Q6jErB4T9JsEo1rPFUdsf5zAzB5YkXeke6xV
 BctyBnjio38Oc/bdDG/PIt8kk20GiiTUTCo1NC8rQgxnIblDZ6HNtwPreNY951j4Sg5O/1gHVcp
 koTe6iitWMDXLhN+0FgUV/Xg/xs4gg5sq8oyDff7/n8RWlrxq17toP46N6bnrgeGebI+asWSUO1
 CDrzofvhlV1W920DkeceNxg9YH9O8X//6JMNzNw4bO5zIBcANzwy3rhHXwefSvDMUiriG3MMnGl
 CZO5DahugFCnio9mBWvaii+BkzK0ZRekBff5Wb0WpcHfdbSLV7Jf+mgBDyoDE98ybeX10s7RdP6
 CbcIx6E7fcPhtgWI4WQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 malwarescore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The A508, A509 and A512 GPU OPP tables are filtered by speed bin, but
there is no mapping from the fuse value to the bin: check_speed_bin()
uses the raw fuse value as a bit index. Most fuse values are well beyond
31; on arm64 the shift wraps and picks an unrelated bit. SDM660 fuse
135 lands on bit 7, which the SDM630-derived table enables for 775 MHz,
above the 647 MHz that bin runs, while fuses 157, 146, 122, 90 and 78
select no OPP and the GPU fails to probe.

Add the fuse to bin tables of the vendor kernel to the catalog and use
them when present, and defer the probe while the fuse cannot be read
yet. Leave bin 0 for an unknown fuse, so that such a part only gets the
OPPs every bin runs, and put fuse 0, the vendor default, in the top bin.

Pick the bin numbers so that the existing device trees stay safe. The
SDM630 775 MHz OPP is masked with 0xa2, so the A508 bins are numbered
from 1: the top bin gets it, bins 2 and 3 do not. The SDM660 and SDM636
device trees merge the same table into theirs, with the other OPPs
masked 0xff. The A509 and A512 bins running 647 MHz or faster use bits
2 to 4, outside 0xa2, and get at most 647 MHz from such a table. The
bins topping out at 585, 430 and 370 MHz use bits 8 to 10 and still get
no OPP from it, rather than frequencies they cannot run.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a5xx_catalog.c | 24 +++++++++++++++++++++
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c     | 36 ++++++++++++++++++++++++++++---
 2 files changed, 57 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_catalog.c b/drivers/gpu/drm/msm/adreno/a5xx_catalog.c
index babd320f3b73..92c284317164 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_catalog.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_catalog.c
@@ -58,6 +58,12 @@ static const struct adreno_info a5xx_gpus[] = {
 		.quirks = ADRENO_QUIRK_LMLOADKILL_DISABLE,
 		.funcs = &a5xx_gpu_funcs,
 		.zapfw = "a508_zap.mdt",
+		.speedbins = ADRENO_SPEEDBINS(
+			{ 0,   1 },
+			{ 162, 1 },
+			{ 146, 2 },
+			{ 135, 3 },
+		),
 	}, {
 		.chip_ids = ADRENO_CHIP_IDS(0x05000900),
 		.family = ADRENO_5XX,
@@ -76,6 +82,15 @@ static const struct adreno_info a5xx_gpus[] = {
 		.funcs = &a5xx_gpu_funcs,
 		/* Adreno 509 uses the same ZAP as 512 */
 		.zapfw = "a512_zap.mdt",
+		.speedbins = ADRENO_SPEEDBINS(
+			{ 0,   2 },
+			{ 157, 2 },
+			{ 146, 3 },
+			{ 135, 4 },
+			{ 122, 8 },
+			{ 90,  9 },
+			{ 78,  10 },
+		),
 	}, {
 		.chip_ids = ADRENO_CHIP_IDS(0x05010000),
 		.family = ADRENO_5XX,
@@ -108,6 +123,15 @@ static const struct adreno_info a5xx_gpus[] = {
 		.quirks = ADRENO_QUIRK_LMLOADKILL_DISABLE,
 		.funcs = &a5xx_gpu_funcs,
 		.zapfw = "a512_zap.mdt",
+		.speedbins = ADRENO_SPEEDBINS(
+			{ 0,   2 },
+			{ 157, 2 },
+			{ 146, 3 },
+			{ 135, 4 },
+			{ 122, 8 },
+			{ 90,  9 },
+			{ 78,  10 },
+		),
 	}, {
 		.chip_ids = ADRENO_CHIP_IDS(
 			0x05030002,
diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index d31d11ddd34a..db6d5a7e522b 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -1806,10 +1806,11 @@ static bool a5xx_progress(struct msm_gpu *gpu, struct msm_ringbuffer *ring)
 	return progress;
 }
 
-static void check_speed_bin(struct device *dev)
+static int check_speed_bin(struct device *dev, const struct adreno_info *info)
 {
 	struct nvmem_cell *cell;
-	u32 val;
+	u32 val, fuse;
+	int i, ret;
 
 	/*
 	 * If the OPP table specifies a opp-supported-hw property then we have
@@ -1820,6 +1821,29 @@ static void check_speed_bin(struct device *dev)
 	 */
 	val = 0x80;
 
+	if (info->speedbins) {
+		ret = adreno_read_speedbin(dev, &fuse);
+		if (ret == -ENOENT)
+			fuse = 0;
+		else if (ret)
+			return dev_err_probe(dev, ret, "failed to read the speed bin\n");
+
+		val = BIT(0);
+		for (i = 0; info->speedbins[i].fuse != SHRT_MAX; i++) {
+			if (info->speedbins[i].fuse == fuse) {
+				val = BIT(info->speedbins[i].speedbin);
+				break;
+			}
+		}
+
+		if (info->speedbins[i].fuse == SHRT_MAX)
+			DRM_DEV_ERROR(dev, "missing support for speed-bin: %u\n",
+				      fuse);
+
+		devm_pm_opp_set_supported_hw(dev, &val, 1);
+		return 0;
+	}
+
 	cell = nvmem_cell_get(dev, "speed_bin");
 
 	if (!IS_ERR(cell)) {
@@ -1836,6 +1860,8 @@ static void check_speed_bin(struct device *dev)
 	}
 
 	devm_pm_opp_set_supported_hw(dev, &val, 1);
+
+	return 0;
 }
 
 static struct msm_gpu *a5xx_gpu_init(struct drm_device *dev)
@@ -1861,7 +1887,11 @@ static struct msm_gpu *a5xx_gpu_init(struct drm_device *dev)
 
 	a5xx_gpu->lm_leakage = 0x4E001A;
 
-	check_speed_bin(&pdev->dev);
+	ret = check_speed_bin(&pdev->dev, config->info);
+	if (ret) {
+		kfree(a5xx_gpu);
+		return ERR_PTR(ret);
+	}
 
 	nr_rings = 4;
 

-- 
2.47.3

