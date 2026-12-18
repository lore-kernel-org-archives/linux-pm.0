Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635194;
	b=fSPnE4hA0LhBlwRFii3QzK0ayfaicd9piutQes5C5tx/723hcKrMsRn8msjJscH4LshX
	 gjabkhG49U3Wn33uH7No7gOPnM7j8bmIy8v9Bf2u7aAwPdAXDFwx4XviKXkun+Hv1oJf9
	 4VBVDT4ifrIspAJs20IliLA0Ec/jmXJAGFi4wnU3qLzHXozPQIuT+JM3DQCgWK5NFwnVK
	 ISD0NuEcJjJirs1+LoipK5kwa4R+5TOdlccJ4iiftvECTb/2So1z1Ov2GWqIA3osZjyif
	 z0/IKv/KylJZATZOk30wzP5SrQ/X0C9owqA+6+MggXBWkaR15c6rvoYyRHCQTN2BlyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635194;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=;
	b=IrrFzXr3HdkrNPwuk79DZ2mzu/DcBFbd70WV46af3eHzWwqbqiIvrwzkEiWx9VdiX5j1
	 ERwWw6L47LrRfXZjyAzFpAA05KfxvGsofXsQ9/Cv+0xRZG59pwg11UlH+Pt8TpITwKEw8
	 CGYr4DwqvaSFzGl9iCELm7f8z5zadKWLXC44Hl+eaVjWGJiXotsWMnuoqIfZXXa+PIjmW
	 JB704ifyccilzda81iLs/M5BQwqekg4smGiifT4OOVO6YxtgSJRfCldktKcWAPszrdW6k
	 2PY9jW/AsS3tbTgqLg7ApGZBh6mrMMNd+9Q+RznATidByODsusKnvMUyI2Ely5NVx1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nx3HzAw7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="CbrRv/ws";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C049606A6A3
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C049606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nx3HzAw7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CbrRv/ws
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJR6Ff106560
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=; b=nx3HzAw7eHxo4yl1
	PSRjbetpiiNT3y4DGQ2uiz1zDYNrrX2k7D/UssYc7OheY8ZH/m4XomanBrfyNJs0
	UyRAS2+m9mOXGqJGJdAHWm9ORG83o+HhfYGObereVHT7ONfbQ6eo5qD1L6AdmRZI
	3h4qCdNyre8UzH8/99ZuSVJ+sWQj14PC/SCV+Ma73xFA93gnZ++cdj2XzEGriLbI
	WFH5ZRgzh5sgNXcDjypxhTDIBRAi9CcRvGdj3Mhk617BeTg42VM84DSehAwqnHVQ
	0v9yUglyjHee3R9uxhWF1rTXvJqkWZ0fDXplP9hWEdUtvc4S0Ukjc11vC6If49r7
	Pko7AA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryjupx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:32 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a186e39401so346123241.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635192; x=1798239992; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=;
        b=CbrRv/ws+mP0aqTZglFw78iV1GmQOxx76Bgwl2Q3djnH+SLbSdQw5sz6kZNEG9tImi
         eEexy90U2SI3pmnHaQgCUT+Z/OngktMmRnViQGKpRpxX18z0gw2+Jc9b69nPsuLuhAEn
         cw9lf9oRdYp5nkcgaIugti86HcmSPem4n9inVtCOyT7NZEWEbqlXe96WWCm7BW6m0gAl
         NXKYqz/LHKlLRVGdBH+tMYmuCuUbcDuDfUwSNNC1ybUmFuCUC6zprwg7VXV1qX291gso
         3WVXtVHoDVKvKTyQNWRhUjdMjpQEcAIlLgcWxGXdRPfB7NhE9GTO8VPHuMXbgtPeMxAA
         DLNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635192; x=1798239992;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=;
        b=qv8AeOeCeern4ejefsN79XM0J1gzc4TCe3sBLJIlpnEaOhIl1FMOrsqFevvt7vAdmB
         Uu0fj2nvdUNLxwJAb7MeCuSLnimDEEJ0M9SmejWOMEhhk6NemqbvFPtgIyUEsm37xKew
         lw4jeV/apuOPkxj4ZlHFJcpklPZG2+TtWezUXSMt+7gYUQsARXcGFvP8DMmVcRWlYtUr
         gDqTiH8PPgjQWhaIn6J7x1x06jMakA3o2PCSKpKKy6v3rIb2MkFOAC1d0QIZhsPiKOid
         6AIYNNXiR278N555iGz7L74BxkWyG7ycGCRNKy2Dp8l6Hd8Lzp2zgF2SqqkIkFTf3Y84
         YUBA==
X-Forwarded-Encrypted: i=1; AL+hErGtswcbxCz9/CaLH/FJHAxLHXNLWB36vZ+sAVB+Vyt+vdglWyFm2gdxSdRZLvGE/0U7HO531xzo1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGW9fcTN7lEbJpbKVs1HzeYIbuAl4EFExVq8J23tQmEWVOSXO7G
	H1w1dIo0WkLnn8cCnH5z4Wakr/WWPap2twXTsWARdza9BYT1gnAQo5JpBO2P7VhNx6scmObodrw
	F9rxoKsxyh5h1/HGaMfXJKxE4HNDTsNBjfxQ5yDBc52HedlT3Y+oU5aU+iM0izw==
X-Gm-Gg: AZFdTZfo+rmBsCPDKB8TwdkOdPP5Wug2SjsQodfdKfygh7VsQH6W/NyQJVwDJRPtAvk
	jdKnbDKiqiD8sLAlfKxtstZ5uLq/Ec99aRRUmwM2JhJbPca3tvZjsHcBx0cX5wPvlFdnvnMywxf
	CEkj17hSsEk4aLES52t8JvlsuJznxCm6NoWhtmkL86JZwDRjBH+1b9iemObNKv18hM7XV/yE4NA
	pXQ4H1OPxW/YPSm6G3FwpSaX3gOkr313HTDiHELWglW4oMGw/19WMF+gvApJ87utnoC9ynpokMV
	jQ32WblYAiQ0ue2mNw5YrW4CIZlzcXwb+58bx57mrJDmYlOwxkHZbB/m9BmRe93PBNMCmWE0elU
	1DVYow+F8c1gZezslmaPdWAbUTb0+0DAegMYpTh2i5D//+Zx2Bk6rXUfDwwSgnZoqXjbNwXDb5M
	2cErBDJVDjWO86lGLEtajaNdwn9ZfbNLi3QiJVLjaVjrgeDgSYU9iiofRTp0fA60dBDi1YpWYf
X-Received: by 2002:a05:6102:390d:b0:7db:32a8:63cd with SMTP id ada2fe7eead31-7dd908bd443mr57949137.22.1797635191787;
        Fri, 18 Dec 2026 15:06:31 -0800 (PST)
X-Received: by 2002:a05:6102:390d:b0:7db:32a8:63cd with SMTP id ada2fe7eead31-7dd908bd443mr57925137.22.1797635191320;
        Fri, 18 Dec 2026 15:06:31 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:29 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:56 +0200
Subject: [PATCH v16 12/70] dt-bindings: clock: qcom,msm8996-cbf: describe
 the CPR power domain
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
Message-Id: <20261219-cpr3-gfx-v16-12-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1206;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=noFFIJ9QEE8FGik5e+wKffVelwJJRqsXdZFz4EQLsSk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwj3T00csQDrgUg/tzHMo9Vx79sfqFseuz9m
 fl34/DUKkyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IwAKCRCLPIo+Aiko
 1df4CACeEJmLg6aZ3x7WD3GFj9Tbwr7f+jfhQL7mpG45vL36O51tgRkL7XU3JPrg0z8IGcypz+W
 q83lwzHJkWSGKgTS/+UrdT5p7sYWJYDS/DGx7k5ZyEXjXiMymMMTdyalkLAC5cqx+LxIvukmz/U
 P6Pc9KE8uKwcRr+CSg7yJ0fIX60NWpQ3mTwQxPaeAt5DSsfkW19xyzmqXj/TFxGo1zKZTsLbaDP
 JyA3WVSNK8Qi8Ew67m8Iu2bWONCCPAo1++glOkD0tNv9MTVKFPCuGXZ3xw2nHYs/WsnWdMt7EpO
 aUNkJZS/njhk+hvswrAItmaO9XBPgJd1SsLE7CS9oYcPZJNe
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 0oHX_rT3Pxhp004brm17kNfXckmsPC6W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX1s3OqExfoSPE
 pAWrQN6AY2LhLK5vEuzqzat/7pn8kMhKdv6N7QXoodZI3timno2ee54id8q2fgd2yGOlpKE4FmL
 BDq+ouKyC2OoLUwq7t3bZow2TZZKf5dhRiA4dRG5S2qgxHHftlkI+fAfZ4Zl47d7IEFAfIVZZy5
 rLh6nxvnJxmqjNjuDy9rfyee9LCgBBXzq2yumNO8StOi6yxAF3dDisrASoGm9Tlz8MohSDPoJ/H
 nn3a5rDP4V0SD9BFOKI4lU7ROxhRLT322qg/hIl6guV0cxqHdL9to8pqKDiyqHuzZwoJlnUTSka
 bBcSVxlB8+mVT2ag1CcHPCgpvVWE49+HsNPoByM2JTYlAwzIbjYo7hL7b+yWE4jpCgWCsVdq3ju
 PKTB2JHWt0mdConXi8C0PT9spX+r8iT6UT6Gq6/p/uzCyqwTfZiVuNzU/P/uflkw0nIJLqb/u/a
 AsbN18XA48hYYiBSYlw==
X-Proofpoint-ORIG-GUID: 0oHX_rT3Pxhp004brm17kNfXckmsPC6W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX6SYzdVQHMgcd
 ELB4UDjfF7YzrlXrFPtuPCkkRSiKa8PjHVnYt694zRzaR3Gz8dncCi/7S5MUI8YeWlBze2idLah
 b+9YTWlzcf926yb9F+ZsucRUm6r+v3Y=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25bc78 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=3c_CfuSFmBJ1uGK0ELwA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The CPU bus fabric runs from the CPU rail, whose level the CPU CPR sets
for the fabric rate.

Allow the CBF to reference its CPR domain, an OPP table mapping the
fabric rates to CPR levels, and the speed bin fuse selecting which of
those rates the part supports.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/clock/qcom,msm8996-cbf.yaml         | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml b/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml
index 0dfbd8c4d465..09db7bed59c1 100644
--- a/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml
@@ -33,6 +33,19 @@ properties:
   '#interconnect-cells':
     const: 1
 
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  power-domains:
+    maxItems: 1
+    description: CPR domain scaling the CPU rail with the fabric rate
+
+  nvmem-cells:
+    maxItems: 1
+    description: Speed bin fuse selecting the fabric rates of the part
+
 required:
   - compatible
   - reg

-- 
2.47.3

