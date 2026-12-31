Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709940;
	b=qSWpOqeQYqj6f0whWQDiLVRuqmKinpvonI+lFvGMivygM4RzcqSvku+bA2pGTNERUVQ7
	 GnCzypvaBmDtD4DNHet1CoNqoGvKnYnhS8G8l/kfh9PF+oKW9H9x7X+wfH+7GBqGPyNwG
	 prOJ2Jkt7JVF1TTrJYjXAglpE2I8BrqiY2wtlMnxYfLhzqNKlA3OPQybMBTO99jPpah+a
	 KAOSMftmrWLEbLq6gjGEdbeGKxn90ygSL9oMe8pykIh1ceb9IM9BrAiI24UifBVxDJGFU
	 lGpPZvdtYTjs8MCXgWSmZUOKFzVMpvnt2xkZ+UdNxBoGeQU6wRYDeOEo5Hs71tkeiSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709940;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9sSIUs2BrApA4oFrlg/3XH5ExWRYAnamFwKRUp8AWH0=;
	b=sr9uZ7I620Pe/z2TSRTEcrrNT31ebiebj+lNMgyGAMxr4hW8hU8Sq6/xZzviYNFZvdQx
	 xqm0MlTv1Z4ifZmrzzAq9QqUkKFBG5RWiyZIUayeH1AmCguq06odLuOK4LpDekcjdOKV1
	 bsaMkvGa6xzFhEFmOKk6RrmAn2TR54gXNQSb8jX3pomkLkBH9Pjl6Sts2SXekYQPJ+/wh
	 ZSW96uQaAb/h+Y1TTZv+zGnWxp+QGANFd5dSAuvpkGZVwxcsbfll1c2mDGCzAMAJ6IG+v
	 57c3wBJGjyfE6GsZltWFhnK8Xf+UVnLSUC/wi1+sBjaWEBxbxzuz6BsP6sW3Kt95NWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f6r9FL60;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Km9SxJHv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733EF606A685
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 733EF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f6r9FL60;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Km9SxJHv
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9UwXp3828198
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9sSIUs2BrApA4oFrlg/3XH5ExWRYAnamFwKRUp8AWH0=; b=f6r9FL60c7sZezua
	6ZwH1IzFlAYjuDdXF3qNazOAPLiKGP0rt5OHiZsCsjTDRfkmx1RnImn5Rh5f93Et
	j+KRdtAsr2xmvHiNokSTMK5R7mJip+WZ1nTST4BrriwNfrjfDQxrlCCq0Nem1hdq
	S6nxyVv9lW2dgDEWoy3dXXlofp2Hd/PekWyuyFgEiyYiaIuhxJ9BV3W+QVoi8DOr
	5qt7SkQX6WMymIzn/IddUErNpTF3X7Pg57E3gbfc5x0gYRTr+dCY5q60mvdnq5dO
	EwWzlzBK3ppHh5LUWFdCrNFM4I8Ys8ia9p2G8JcXq0HzQwyDBkxK/KyDdJSBiX6j
	Elwh7w==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu40x2y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:59 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbd16f349aso6817345a91.0
        for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 01:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709939; x=1799314739; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9sSIUs2BrApA4oFrlg/3XH5ExWRYAnamFwKRUp8AWH0=;
        b=Km9SxJHvZ5BHlKyZRaOrRXR6Db7ONISERZ2BW9PpnVlHmKI3y2zXRyzcYyda0gypYo
         RWmcKOSY+hEdj1y0DWvG4PMgKjbTxuuHpTSJHYla+NAWk0F2Sb58IciL/7mtZnvO4Y9g
         7UQMayThFgnum6dKtg6P+fh986iOWKMvZ32+GRIOUoxjKjfsa1c6vSzuTCBpfYgjI7MG
         EU3MHUYPlRFWZCzDnXBHJ4w3eET69J57bmMYJyf/Sy+EHHJLJU/vY2j2zSDdt+8cyTaI
         QtnZKdV4KmlCMU8/71PhynVI1jz+e6mKTWB4PiV3QkOl0pVR/SRmtc+jg3S//EZDBTw4
         c3Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709939; x=1799314739;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9sSIUs2BrApA4oFrlg/3XH5ExWRYAnamFwKRUp8AWH0=;
        b=qmdaVxVYDL0xZWsAmnNyZuZRrUf208rbC0g/slVk5CJuLl0gbdC3B0/e9wFaCgGMuc
         MZTTopBje5RWsvZ4DPmfARtKXtwKW3GoMR+TNyiNHXmSHOYUj32E8Ng2B30rYmpHdGqN
         rstRUVoPccQe5wMGZAp7JP4Iw12P3DxQzlm0BM7iZoQtfKxuvA4KPzUMHTgC1lxg1Bde
         NuDzPodTbEuvx7hstyppahPY5pWwK6sVLhzZUNLilbS3IY1gtj1IYdpjH+SfwgoTe6Ar
         uLZp5U9BAFkSqoBTHQ6o9TXOUnzomiorfui0eOFnusYDd6bzg+5O1QxN6IXrTb6uMRbc
         2RgQ==
X-Forwarded-Encrypted: i=1; AL+hErGhoiFdMAR05DHz0wh1GbBkLbk+SDzkChc+43tU5Erd1uxf0S0TwNnVOA/kOAFMVH2rzuGuYPxmdQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFYl+PswycHQYwMKga3bLZ/OS53oU29xyWjS/Xor8BV+mFSHL69
	KMvoyfV9T1e7QULXAyvS1J6+9PACm5jyd7YV+SEKLCNy5ocw3W+2x5Oxi+iaoSm3HbzY837cJv0
	wcx88GwyVcaACfFpHiHXDlN/0p+alCaSd3kg4lpwyGjAMVD+TsRbjZJOPMU6+YA==
X-Gm-Gg: AZFdTZdk8b3k5vQgXDtghhsTBZ7rgr20FtEBc2uPbetPh+2d4/8zbzKhErJeUhdkhNZ
	tUFMnHHFO4YArgnnK25apLrBx1pCIdlQK8jBZjAGdlq4Kd+yAchnnmHwHnTF/9IOZEPDFBakqgC
	nRmy1ZwLt76eqtOpt9+zdNhvRkHFpuNGk0gXWDHiJfrGF1znDUTnboMcysjERcjv3P0vqZ5WWIO
	kez0jSHWl1yFL4loIGVQdOfydu9Jy/y0l/ktb7xW9IyVPLSvTG31SSiGRrtIrh0hKvDOFD/oBG/
	G5oYBRhHxawRB9K14tmgPBWD9x82Niszejx05nRKRrvpdGrdCEPBgfxfZxFXX/VGNc14qo/gRHz
	pye7cOYjtxBzo9D7cXg3ZbqtjL7HY8UtVO7dIrdCCXVOYP2oVHJ0OOfwRJ/GsannuGGOjWJDtDy
	A4S7o=
X-Received: by 2002:a17:90a:608f:b0:3bc:4d10:fbdf with SMTP id 98e67ed59e1d1-3bc4d10fce2mr8684475a91.8.1798709939064;
        Thu, 31 Dec 2026 01:38:59 -0800 (PST)
X-Received: by 2002:a17:90a:608f:b0:3bc:4d10:fbdf with SMTP id 98e67ed59e1d1-3bc4d10fce2mr8684460a91.8.1798709938465;
        Thu, 31 Dec 2026 01:38:58 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:38:58 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:38 +0530
Subject: [PATCH v3 08/10] iio: adc: qcom-spmi-adc5-gen3: Remove Gen3
 virtual channel macros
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
Message-Id: <20261231-pmic5_gen4_adc-v3-8-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
In-Reply-To: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=1334;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=Jl2m+axQ4qeIr5QhuC3w+W2HyNEwsn/BIkkk/jEDfvk=;
 b=tpAOogm2Uf9hwfjBncqeuthMUI2YtWc9ZkKZ7vqR9CoQNQISmiPkTDvrINZZNHHZuRwSE4UqH
 3/sdlMS5tyGDL8/yfZFg6IsI0S+8ZxACovRcLX3cWqnmen1Sx4NyCgN
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfXw4pScXBTxbzY
 daQs3BVVv08YbRWrxlQEVcPaQmMbY/4L8XBTh8gKdKWGurxr80dioTNd0nS7b3Jw7ZkndYi7MBD
 6awwE0Yg+PjCiuzESNOpCVoYdEyd87s=
X-Proofpoint-GUID: l3WgQN2JZh1zmwnNdgQnAm7nE8YmMbdh
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b3622b3 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=YNQv7Wq190UJ8kr6mkwA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX9Hv9Pq6z8GKJ
 KlPHV88cdlav6wcWXU6SaUtHGDsLsRsVf6sH0Iv1vF4o/UjHxSNfy6xb1mcJ1tnhMgFknK8IDjp
 EScLpEblIV7fnI8jY9zPRoLdACiGjeo3e1t25F2N3l//ZtZB0e4fjLnamnEOHLWzkI3quiT77D8
 3GTjE+UwkBkICerxbLdPz7pt0sC3vvqZyM3DTL/Fb5xQZvFb4mYvkcldvDkPYMU7AqN6E+jw+i3
 S/xGDaQYnEYDGQNx0LHrGYUybhzIaY5T4qc1zbFb2czO+TjgaEQXI0zZc/ugG/P+mQ8+fomjCAh
 zy+dtxj6gh/NTmV3gwWVEIbgSsybEZjyAoSYO9NGIHM7zWSHihIuco8yKH6RJEhZ+GNpaUKMsaU
 UgbFxyc5iN6kQWvMs1Z1pwyJtZK+MmY2g5lnpgWBwmqo95txNNLHGvqQa+IoR+0pZZ3MZmySuXK
 UF5gd5LRlvWX4RXewaA==
X-Proofpoint-ORIG-GUID: l3WgQN2JZh1zmwnNdgQnAm7nE8YmMbdh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310038

Now that the Gen3 virtual channel macros have been replaced with Gen4
macros in both main IIO ADC driver and auxiliary ADC_TM driver, remove
the Gen3 macros as they are no longer used.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 include/linux/iio/adc/qcom-adc5-gen3-common.h | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/include/linux/iio/adc/qcom-adc5-gen3-common.h b/include/linux/iio/adc/qcom-adc5-gen3-common.h
index d3f37d41e03b..ecfc6784a45a 100644
--- a/include/linux/iio/adc/qcom-adc5-gen3-common.h
+++ b/include/linux/iio/adc/qcom-adc5-gen3-common.h
@@ -40,7 +40,6 @@
 #define ADC5_GEN3_CONV_ERR_CLR_REQ		BIT(0)
 
 #define ADC5_GEN3_SID				0x4f
-#define ADC5_GEN3_SID_MASK			GENMASK(3, 0)
 #define ADC5_GEN4_SID_MASK			GENMASK(4, 0)
 #define ADC5_GEN4_BUS_INDEX_MASK		GENMASK(6, 5)
 
@@ -78,10 +77,6 @@
 #define ADC5_GEN3_CONV_REQ			0xe5
 #define ADC5_GEN3_CONV_REQ_REQ			BIT(0)
 
-#define ADC5_GEN3_VIRTUAL_SID_MASK		GENMASK(15, 8)
-#define ADC5_GEN3_CHANNEL_MASK			GENMASK(7, 0)
-#define ADC5_GEN3_V_CHAN(x)		\
-	(FIELD_PREP(ADC5_GEN3_VIRTUAL_SID_MASK, (x).sid) | (x).channel)
 #define ADC5_GEN4_V_CHAN_BUS_INDEX_MASK		GENMASK(14, 13)
 #define ADC5_GEN4_V_CHAN_SID_MASK		GENMASK(12, 8)
 #define ADC5_GEN4_V_CHAN_CHANNEL_MASK		GENMASK(7, 0)

-- 
2.43.0

