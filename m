Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635167;
	b=ICLdEzH1S7PB7S4rcE5MoiUMd4+2ZD3iuz3yvX1n4DAu6NHfFgLG6NeWMqOoCqUz0Gt7
	 09hKCVyfybiULkfdXLdQgLTy4DlXlzAYqNIS4jMVC0UkaBaG0AOW61d/z/vw5DVtRqaa9
	 MVWaC8oUUhOmubwSjX6QRtKpD6fwv5/sjYXcd5xMiEZ+B79VhtAn5Zjmn9ytImiLFrHVX
	 O9LQy8aibACujHrRETdsas7gJM08rpBw13mVjhuVYaYRLFPiIleRSDitIJGdBpRNGCwOf
	 I+ngx+msZ0j9gO5FraXp6i6OWvidk9VystKM3PfRLYsDwsYIQsklaABS5QvjhXfswZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635167;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ayKMWe5dB2jJPYGR/1WDzhH8i345KSy1s149jtkD2o4=;
	b=MZickwzaodlXjFlpj3H8F02O9OnZSEZyvMvdMIRipbv4zqIyib41528DV2kuK2GpD104
	 H3TYXuYvwTentEjLZ5XbkpbJWcn7ZyQV4hW6mdocCNQgEAfR5hFqpKS+My6akWqiEMRJR
	 i610xqvlJjkpVvEPzLMPfdVHZ0JHve95t2xIfOmOFWC1Rz/Cn1VtZDRNW1HR3fAFU0eTr
	 p/fDx7gNyql6gjJgCCye2aV74UTprTHVauxeHxlcALbSJhvNfXfsxNTO2eGxzjL1EHVI7
	 axjm0zOCo3jFzZuLVInNUgRLZ1TZqOVIz77BzrZGFldmE7uOzKbAzqiZLJwcii6SNvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SyYNAo+y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RDeKmLZ2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C33A606A6B2
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C33A606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SyYNAo+y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RDeKmLZ2
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQcBB665632
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ayKMWe5dB2jJPYGR/1WDzhH8i345KSy1s149jtkD2o4=; b=SyYNAo+yajiCPANb
	omieqsnCOPHGJdOIY16tFw3tEeQkAcJU8YYBGS4TZmTvMUm8yoRDXxehYtLyf5dH
	Vg3X0Hq1oauTNBPw/LyxdCQ9H8yO4r8BmPuFtY7DnX38sxgwISX34Wb1W57I6mVH
	ogOvb+PYp/c8hnnJ8JC3J4WQeC4L22kyTp7nTZF0dpJd9quQyu5RknXh9eeo1yri
	eDvKagw79/43DyzOlTBc9dGm1kbzA/L+hikdrr/Sc8WqWel9E5ncyxqKxhWzmQjH
	Sh+GHjP32Eei696c6W4/wsJ7GfoD5/aEuzM5/926Gv+czQlzgE1jyJiBbspELeen
	UR+aVQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5anj6kx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:04 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f194760fbfso707273e0c.3
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635164; x=1798239964; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ayKMWe5dB2jJPYGR/1WDzhH8i345KSy1s149jtkD2o4=;
        b=RDeKmLZ2OSedRvZEvbJxZgUELGn8YqI39vMlMTyzVSbEYlWek5abj9zljCgxODXjDU
         rvmLWqUlW8BfLSwG6rD8Gxx5XJszqM9bt34PbrnFZM095w+NNxkdjZEMRaffgcZGs76x
         btzQ/JUVCWF6FRCxPVomjNxCP2W/2ToBQ2t2hIMyCFDgwaprPVEp+1f0Ahx9oZdfCgN6
         lEeF1EP+Qc4I0It2PQlGMRfSpKZY2YoS+JGwCpE985Vxqo25tRXHpVK+mbqrc2frp7mu
         qpn9c8oaTeVHC7bwBC5x2xL2tttclvNPAMAVgN/sFQaNKzPKNIb0YiidtTc5deRJFAzF
         F8cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635164; x=1798239964;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ayKMWe5dB2jJPYGR/1WDzhH8i345KSy1s149jtkD2o4=;
        b=EuE9VRk69CH4dDnl+FVS6L357ftpzLB4KLor9uDrXqLqZlJZeUht5fvPXdGyPiMjFJ
         4OXg/oVQ8JjxT8kls+1vu8GQ7w9uiE92ez9oRivtMOdsvU8BJ8+9ji4Bv+I5lC/d14dG
         F99VgH1lO74STBOMlDE44bv6L1aGDiOSj00yY+VHY78tF1ouLk5FQ5biExDu3n22li1m
         oynT6kCysJwukYfB9RHggdXq/swx+NsoP7zOr39U5aN9/29asFl4L4fniyhBns7Gr+A9
         xZQywbPd/uSraJ6zzkwMpbrKKHEhu1L7VbRNwp3j4VByNnrGM3DpvDbQno7V2sqv+0h6
         XV0A==
X-Forwarded-Encrypted: i=1; AL+hErGeD4uavKXqcTwV1pcJOPYoTOTv/p0SfByozYC22c/kJ8GZdD6BSL5KfKYGwoj+nCy+gTzu5Wn0xw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGEwiEDidV+IhxWHnlJHLf9keKroJbKEAuoA9VzyConsWJoXlPq
	yS3RPW3iTqt1wAVcMNrIIHjL/XPDbgGYiPMIGNPRZBXDu/+4pAt/CuEeLDxblvONLdfCCvW1K4q
	e6g2SsmuMy99M86PDxJDVWWoCkFr7uRjIPcfCJZ4i5QrpKnnirXNM0rqhyvYwzQ==
X-Gm-Gg: AZFdTZdwwQ8taNYI19YblmjReLzuIvwuXZFPTOyVD55BvlJDSPURSaF9vx12oHIi/Kd
	c9Jvzzo2wvXcdGmeY3CLgCIauKx5usOXWy/gfnadG14Td6hcFsvHBX2nuy3vqG8EXtprzjMaUCD
	eSNeq78xCW9zyRBpbcbSBeJZDsIOnC+1fiojjb+i7ziK8prrKgUWct/fpCM2OELrPChcZtMo9Dq
	JHNvt3369XRT5chZtVpGsHXFYpTI/K1O9VIkon/7mLn2dHguqILkBt1eS5DDJHg0I5/rD7npbJg
	hhhVWSh259grGvzPMxdl4LIlnz3RuzqDdWixY8vOb8zvl1b330FC5g0Uyz2Os0G6dY+W9C/+Z5U
	H+NCOIUcJD7JyDoOMw6nmUZcrrSS5jCTLfhEokoHRVnqVdj5gZxW6Ic+fGynsAorpROIDWRAXOm
	qoipHbJ33s1H7kVIjlsCH6bUnupl1xmLqvJkUpSc6WKoShqvbCW588j2iqtO8V6iLFEmsw8jyM
X-Received: by 2002:a05:6102:161f:b0:7db:58dd:b9cc with SMTP id ada2fe7eead31-7dd908c4c18mr61819137.31.1797635163669;
        Fri, 18 Dec 2026 15:06:03 -0800 (PST)
X-Received: by 2002:a05:6102:161f:b0:7db:58dd:b9cc with SMTP id ada2fe7eead31-7dd908c4c18mr61787137.31.1797635163163;
        Fri, 18 Dec 2026 15:06:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:51 +0200
Subject: [PATCH v16 07/70] regulator: dt-bindings: qcom,spmi: document the
 regulator modes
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
Message-Id: <20261219-cpr3-gfx-v16-7-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2284;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=SPn8kifcOqVqEhGS8cGyVyMu7Gq7GPQQ7KBR9PDh0RM=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bqHoUGxvD67pnP7dIuPWtxF9i6OFsvk+tFi5fujY9lz
 /9MUFPrZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBEKlM4GJqPnL/R3tylNKHr
 1ez9BbWPwvS+Rmtar7D2DeZ5LmEi2Ds1vOO/8WfuB0/3/F4Ypu7P2pBr4PSmvOnSio16BrwLt1T
 +4Bb5ucVS7vqGByq/Z/84ceFv4c9XkW1yu6Q3tlwPM1kpuSJgq09rfVVLVMnkhqcWU4LnZ7Mvmr
 f/xYPmgv4NJVbvZ24sL6465nIt9VCu43W3wNZbwTqp1851/0pwmzCDYU7er8IcZbauE3rtR5qjC
 qUfh7PaJq7LZM+7KurIetvUWXd2Wk375oNMPEyVrFlfuxO/1bKbiF4QTjV9YxlgLKe05Z/XhuMX
 tBRZzXVdzFd3f1pSvuBavmlEp8VEz+lzlzC0WHzwKU0FAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b25bc5c cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=9bCsQruBRjYJu1ijA2AA:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX0k3/Bw6kwcuB
 F2faV0svrAggTqhLXuXjiteiVJeWMapAG3ZFO6ofwuUSI5wSBP1tBvE5uUiNshaP0qmW71gHywa
 W8P0XVQjHQygF8ddsdzs5hviciqTexhWljFObEUoNjnhKJXZFkhzKk3pcnnk2b+O4DN69q+93j7
 OfnhBu/knjgs1cmtyPTEoDpn5pGGh1Fi/D3RlaIEsca/RkU8AV/7JibH32GTzcNh2A7ppa4/UxL
 zOFKmEB5IcJA8qS6OOpeZZZobBdmSp0Bg5ptSu2zhqzdY34alUNFLH+Yhb2bZFIew5XOLQGHpYN
 fTzutq7dTuZc2zKYHUrx8OW8tTCzZPIT6NROnj57gklEGvH5I6xUsVxKvb8yYIHb6uJDcB8bhV7
 NEB3iXAsSvllDCH42gVefwvPzX03TZ8Pi1iBf557LfKD2qX+ICcRtwdMGGK11msuQETlPd3BYZE
 +pm+1vxyhhx9Disl7cA==
X-Proofpoint-ORIG-GUID: lkH-TUoNNR2s3EDLvdQemcHdoZObr5Kr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX9vxjftL6GcD8
 W65HDM8oSAwdrhkkDdUJahDOa6SqvFsaj0NZ5o/iGG5BXl2aBZ6kQrb2Cb5snprQNSHRJLIQ1Ty
 DZXQd5jM/ua95QHxqZElyu/EpXTXfJg=
X-Proofpoint-GUID: lkH-TUoNNR2s3EDLvdQemcHdoZObr5Kr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The driver maps regulator-initial-mode and regulator-allowed-modes
values to the PMIC modes, but the binding never said which values
exist, so a board wanting to restrict the modes has to write bare
numbers.

Add constants for the three modes and document both properties.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/regulator/qcom,spmi-regulator.yaml  | 13 +++++++++++++
 include/dt-bindings/regulator/qcom,spmi-regulator.h         | 13 +++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/qcom,spmi-regulator.yaml b/Documentation/devicetree/bindings/regulator/qcom,spmi-regulator.yaml
index aea849e8eadf..c6299233ea69 100644
--- a/Documentation/devicetree/bindings/regulator/qcom,spmi-regulator.yaml
+++ b/Documentation/devicetree/bindings/regulator/qcom,spmi-regulator.yaml
@@ -43,6 +43,19 @@ patternProperties:
     unevaluatedProperties: false
 
     properties:
+      regulator-initial-mode:
+        enum: [ 0, 1, 2 ]
+        description:
+          Defined in include/dt-bindings/regulator/qcom,spmi-regulator.h.
+          For switching regulators HPM is forced PWM and AUTO lets the
+          regulator choose between PWM and PFM by load.
+
+      regulator-allowed-modes:
+        items:
+          enum: [ 0, 1, 2 ]
+        description:
+          Defined in include/dt-bindings/regulator/qcom,spmi-regulator.h.
+
       qcom,ocp-max-retries:
         description:
           Maximum number of times to try toggling a voltage switch off and
diff --git a/include/dt-bindings/regulator/qcom,spmi-regulator.h b/include/dt-bindings/regulator/qcom,spmi-regulator.h
new file mode 100644
index 000000000000..0566fc9e67bb
--- /dev/null
+++ b/include/dt-bindings/regulator/qcom,spmi-regulator.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef _DT_BINDINGS_REGULATOR_QCOM_SPMI_REGULATOR_H
+#define _DT_BINDINGS_REGULATOR_QCOM_SPMI_REGULATOR_H
+
+#define QCOM_SPMI_REGULATOR_MODE_LPM	0
+#define QCOM_SPMI_REGULATOR_MODE_HPM	1
+#define QCOM_SPMI_REGULATOR_MODE_AUTO	2
+
+#endif

-- 
2.47.3

