Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635188;
	b=kgzQLAYEe/yF67qTWvbZjKuT+zIsQLPiE+KytYzC/fPNCVMoT6f0CnDXDjmFodJE2ZhI
	 CSkzh5ssnq6FZXMvVSdubCeF/UE3YlvmRusC4R+TVXwYVE5rE3P3I5bXXqhzeNe59wcUp
	 V1GDr5oNp2B6L+cit/9RF2RjSnUGGwSqgb7p8myuMs8jVLJZummvopREHRKS7BiCAwhhD
	 G3P3PWR2l0Sww4eOvD2aT6fWzEDJPNes+bM7/+YTk7LS4Tkhmv7c0AxHxwQlIbcJAuDp3
	 Vqo74DHYNzuJD70fvCu6iunbxUHbcC6MOetNfHiAGnrwQ/dhYamF+gHRWsDvXAcz5Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635188;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=;
	b=OaaoSBklbhIlA4nOzVewDbJIaEI1MU7pYNWwaEM+y23KVc5BrARgK2rjJMk0e6Y4vbbL
	 Hq9CeccKY09sX0WIDvyRjmkQEpQWS3OLHUpOAR72IIY8AcbrjABQA+W+sPP9GlYDt0KgS
	 u0uUlcOXpMy9txZdIu1T2Yb3nUUpg5jhJf3k8hsNZIIG6hFOD0nUY83d0CVge/kSr1hEp
	 kwrygeuCkBc4XKpJ5leLPYo5CetnikRpTAMMftnA//akAko3BrXQVBmvoNjruGfMuh/to
	 n3AXfOLK+/MTUf6vJgOXZA+L+SxlM/qa+vUYO22w479GmSbx19SszkcHA+Cwz6DzZQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="N/IiOqvH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B1xGwQkg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CCE606A684
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42CCE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N/IiOqvH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B1xGwQkg
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJaBB23541261
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=; b=N/IiOqvHfDvD/NUx
	U6A2X7C0bLY0Pj+Xr/VhdlDdzFG/FRbvubHj1/a/ksaGO+QvyAHBP1kYx1zXCC5C
	/v1E1a82kU9GMMMEenXTf7OZ7pZsvmwl00fgJujC2fKO+KZyX6x4wCVyal0hLwys
	3xCfx2886r+gL/WdXZqQqC6kybNCWeL0vxkTLDNY7AvlO7XoPPFqHs8UbdLkCrp/
	FCuLmtll88ei0zPuGsFv958IJaLfoIlIxOaPwzepN25pcHZ9xUvJKvS5UcyS+K04
	V1jsnGc+W56KNyGDBZBnEEiQ68CBYCb60SIclCDLwR7P06Gl3ALJAVwrIjnnPF6C
	sKlYTQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4rrk3c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:27 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a18d4e2c18so394948241.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635187; x=1798239987; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=;
        b=B1xGwQkg24KIRwFVJIH3DXBHgbLOpMzhQBlGSkS3Pi97y5+1BQWgDPRmtwN33526NL
         JmqBQAUyq0VqtRVPf3ayMxHX+XC90LmF9O51ssue40Yz3GE02HMKVcThXyxn9Mjzhuvx
         nF0iPfvY6UJIGoLO7Sk0SH6YiHym62CHTI4DzfHl5bUZyj+nDbfr4ZouAFshETf8C7uB
         rRCpeSs0h9uVSfLkT1CvkN6XljkoksOT7uwluRCdSAtA5Evb45/UiPQJXq5q0n5ffUEf
         mkJBGDoviagzblIYqBEbJ87PM6snBwMQJjoRAjbwo+KOgupvSzxsXubT+YtwtLdiTIe8
         +fnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635187; x=1798239987;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=;
        b=d+hqe1iLd5Mg1sHWHHt5UYZX74IJbVV7aKBddPxg1znLK+7UILtuEtjqgu0b6XXgxa
         wzN2jtQsE3SiENU0bkTv5IL3FoY55441wbB3nXZ4e8cpx2XT0IqYblAQbAaYxvopaZiC
         grTGgMVb7rRuHmULh+9DkoICKkZb3VD6LnkGYdkW8w+Lf0niqfOS83vdf3qwEmt/bq07
         GuDKqK1scED6yWdtWxGrYMRK2A5wgnvd3PHekfic+Tg0UgugxNtTMv0uR5qgTmOqXsEA
         /mnBqK/vmcRGACdyVrLrklE+wNoFLtet752TXCvb3GAPKxf5otaNRMM41mD5U70t1ZLe
         fQbA==
X-Forwarded-Encrypted: i=1; AL+hErFcexK/+s33eRERMthbvq/XRXqKendWkoL7uBUgiP2qt7ocjVoDpMBH55CShisyDzjouMCeaC+IgA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGPrLwMV+PH5rZR+p0rUKY5N14+sxVE+TyZi30iNgoMB+g9jKEW
	xcrRocSKGxMEfFqbhGh2nbY4wtJkWe4uUKqVc5SpcFfOmQL3hL7euJraWCyEcvLY/xMQmxcIXdm
	ZBc/QMQWK5DL76wMSFePzBdhjzJBZORTwBAiKoc/GApQur618yknCPahXDNpD1g==
X-Gm-Gg: AZFdTZewdPW/Xk+uGC/dOAOajFyz2HiiBx3gBbGdj5wHScKF2QR2Q9pMMqYrzGVUpu7
	7+T4ar3jJyqJkSRFWTjp9zPBBNy++7jAOhK5F9s59g4VJvupLuAZsA8KXK+uRuYHFWNoCtgTWdu
	eF9dHNu5YaueyGX579FPFkoazjyigHjwqesKMoN3UMCc2TK3BQKWE81yBY/csUV3xtO5JdnbSBI
	4fNkbeN+PHTLqjCvCkjyDciUluomNxbDt3O+loXxNrDiWQ6yFmp+0BYpJxgpj+EED1DzbYkhezS
	0CqvZ6D9N1NdPf9zoSjAeZahsFxUVs5a7QzgFqcV9NSAfcFaIbpPOjBw0bdH6BBPz65p/T5u+xj
	j8Z3aeP+J9godZVsE+44N4vN22+nZU1lSL+ZIzSDSF3cRnhviury4LWluerGoDsumWZdA+oaKfl
	BnMGreOgO4jJJt+8xy+1UlD4USiF8p8GPfsXBGVXPIYVCKSdVqE7Vg9BwEdRj/G4LrRbJ+1N7T
X-Received: by 2002:a05:6102:a47:b0:7c3:2b19:6266 with SMTP id ada2fe7eead31-7dd908971a4mr53558137.22.1797635186537;
        Fri, 18 Dec 2026 15:06:26 -0800 (PST)
X-Received: by 2002:a05:6102:a47:b0:7c3:2b19:6266 with SMTP id ada2fe7eead31-7dd908971a4mr53513137.22.1797635186020;
        Fri, 18 Dec 2026 15:06:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:54 +0200
Subject: [PATCH v16 10/70] dt-bindings: mfd: syscon: add the MSM8996 APCC
 global block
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
Message-Id: <20261219-cpr3-gfx-v16-10-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=983;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qLxAPvJ0EpGqyBLpyvRcbXuuq2tiZ6yUV2qnKHUKSEM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwi48lcDkDUh7l3gx/XT2OW4B2MY3usiFidR
 VXSZTWP9UKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IgAKCRCLPIo+Aiko
 1apJCACX93NeZyhSbFMx6K4LWwuE5Np+DGnE+0ECIGSMOidFoApCwVh9byr85YK5VB6Mp4cFdxB
 lExs49fR3b1PK+QfUBJ3MRnKLlBuLch+1/rOh9ia37E6IylEkRKXKAXpVGQfZI7I1k+BpLmnVKq
 q5mvq1dCbAOS5ZMue57GTL9DOEx8yk2SpMJpBDakxx4D1lyQsX8OMoIGfwfsNbLs3bNASZX6dZ+
 KSZKApbxcLhD/sCPMdRkq0AeBUzK+7cSPlcz8JbYmyZ/aELx+U+m3XHfTur5D4DzRYLgEOFidxi
 SPzNkWdGzvraF7ge6AJPMNW6vCqN3PXyycQB7xuQ48pLlatc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: chwMs1iS9kq_YJkvRWlTJkYE0QKYxLQy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXyQdKY0zP8K9U
 LtxYyCmS3WiMcYZElNeqH1ieFD9J7PwUncmx3cwdLHdGH8w+h5ZmHnWVTpWAE7NM2Pk62BRNPJ+
 /jiFeKcZ28lD4+220NrH0C5kRjR8R8EN0AZlGI8FFU5H+ShmxfJBJLFuvaPvAUR8zdadnkLCchI
 GRWy6Paui6LOz8IkNeDck9+XASwIG5ZY+oGE7b80Yvtju5t65dqe1B/tXVO7BTNf0gDfDGBZw6f
 3BG2Qrrgha55bfX3yg3OGBO4HNTHSQ+4ZSMrAXL0wdPysq/9UkxpZAlknGiu5sIYorhRGMnZuj6
 4aGJJ42mppYEEhNFW+Ph4SsZTr2EqodjcDT/I9T7hTiWMRJtktlC8iJqFKUF1nn4jjzJD8U+81q
 6nTdJg6vYKAQhWbR8JHbIb7a9FJ2zDu0CoDbDfFsH+VYdPWFLOjK0L3VSRXdpAUkCNKSuA4G+JT
 vbsZXD3xy3/CxaNxS3g==
X-Authority-Analysis: v=2.4 cv=H9ZOUOYi c=1 sm=1 tr=0 ts=6b25bc73 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=6yU68FyUe7NTxhNvBrQA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: chwMs1iS9kq_YJkvRWlTJkYE0QKYxLQy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX+5cbNRmjyrak
 vTBNMbkjp2mKmtTQxr0mlypnWh1J6JgYo8T3Br3WVoGg0YEcGsMX/Nk4T9GhQuaEbeWiPzToX+d
 LqDj8hRqaH/vG9jde5f9TqazXmm+dR4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The APCC global block of MSM8996 holds the array power mux and memory
accelerator selectors of the CPU subsystem, which the CPU CPR switches as
the CPU rail crosses their threshold voltages.

Document its compatible.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..4be7edda3ff6 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -115,6 +115,7 @@ properties:
               - qcom,apq8064-mmss-sfpb
               - qcom,apq8064-sps-sic
               - qcom,msm8960-sps-sic
+              - qcom,msm8996-apcc-glb
               - qcom,msm8996-saw3-cbf
               - rockchip,px30-qos
               - rockchip,rk3036-qos

-- 
2.47.3

