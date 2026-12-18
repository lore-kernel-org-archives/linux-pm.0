Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635153;
	b=XZWhKgkYQtBzhq0Kn5N2pfWrwfQwG4q867AY+Z6ruCHGHvkjSJeUvbQ7Z/aIc2pd+szx
	 l8emn+1cO/ZQphV4X5USPLlWGdzV3GpGm3IbQ84j4pm5R2v23q6Vrq6x/dMQeTfB12Tiy
	 9nOMykG1X/HlqzkEnmbxSC953HyEaWdpQ6QUQW9Lm5dPG92Q+XDsWlh8k+Kah+KVBFMvO
	 Pz68n8RfmTV+4vbTDWKoB7h4BYNwG6t0nqAd1o5nSFDcZsNjCCbALAOlILbfH2lFaO0Mx
	 utxEWD/JYoRO6enmmlwnlG3CuP4JuWllBN/tys9UgQZfu3Ur/jIP2Le5PkVLUPmBx9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635153;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BgHbeWrr2einvJrSkislyS43qvwrVyUreWy/l7NZhMc=;
	b=tCg1UTmDycBu+sYhYF74ujDNkS/9+hPE35D9c+bWHwCp4Y+Zvs2AL5UDJbGc+Gn1pT2L
	 I9FpiMboIH27Osh17sd/ID67TZdqWOsjyHEkNOavcBxRBd6jFXOWpx9x6rDLM+GGuGyqE
	 GHocJM96+0SFehkGSt2j9dnvg9YmBYhtgLoUmdCtR2eczUt1Y7Jg9/mtG6PnvwOAU9kXe
	 u7hNN/4Jr3ywiC+rHwpvmxQ1XN2xy4nfmdo6gIhNyqz1LZf1BSNNIkQYIgQ8qYB2/aPuw
	 znhLIZxAq14MJR8RRTlzTo62VSWi6R9PyvcpSklOxIiKXxtdwExT2uQGqyq+TKW2BPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U3YTSeZq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRY0Rsgp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F98606A334
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F98606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U3YTSeZq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRY0Rsgp
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQXee331583
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BgHbeWrr2einvJrSkislyS43qvwrVyUreWy/l7NZhMc=; b=U3YTSeZqODOZgjGe
	FXzkWpeTm8oX0oJb+VEIFW9DbMVon1gF/628dwlHxlypSN6QUY7EUstb7Oc0Gjxe
	Sv4HqTH/dMFx37BnJR7OblLS1dmsJSpZcJb8gxFSrL5GJhrP0hKhns14sXo0LwYl
	7LqIL9wT7NlzAg4/UtJr3yrtEsfp4MbRPnlUbyjB9efMlesrxapVOoAfsP8uo61D
	q9QD7eUCD2pWa/j+E9Is2HbSDgjOMvO2D96H32LcRQH0iHQoLXAavcqeUi4AOQzH
	zGRBGnU2PGEl2KpBXEAMahOO64qOI6vTaff2styBPNxCtbDuOM3MCakixJ0SH7jN
	xd1NBA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrg5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:50 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dd7f167882so674729137.2
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635150; x=1798239950; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BgHbeWrr2einvJrSkislyS43qvwrVyUreWy/l7NZhMc=;
        b=CRY0RsgpASMXajOhZtk+5IZTu6HwVAQoCuSRjQIAu1cnoq5Qqni8/vUake0HSwQSMQ
         Q+SFiOIQTEO3ZPwYQHy0HZ9BNM5sOLnZvIgOkagbgGWAn0mmA+0QkL4mVM7wnmcTqybl
         +v5I6Zx8hIZtUJVQXaxaqW0MoTGJjcWTlKIElCaKjUUk4gucu0sKq9j+BWsEhjvT4rzO
         MAmfwdiYYsqg4hfo5n2hsOXQPOK+57zDeEugwO54oe3+Swq8UgiJgEtXgx6fqqmFwRRG
         T/sFkqsNsvpr16UfxXzUAthrTPEJbylUgqS72pyNuTw+XgxN6o4uIzvIETtPkWQTShWk
         Jz6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635150; x=1798239950;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BgHbeWrr2einvJrSkislyS43qvwrVyUreWy/l7NZhMc=;
        b=uqXxQaCmZuOH7MWtSscPW6qxjmKCAPRIDbxs0RNVKqRwFAU9Ex38gB+2YCtB1Oq5wE
         tRNbBsfbEnz5chE3oRIYw2nNW4D7bQ6nHYTNC8buZSkbfN2e5Ay6BmIVSUjIXy/tosQS
         0xN6VsTedMK9dTQQPK1PcUoClhXJXIlrrIJRzJ49Xds99/ebIGioqctgGNlEqyZ+CZ03
         nIzbGD+qOAFZpHs+8bbN+d8qeLRWVNC68nwSYk7EN9se7a1uDsveqtbq3UytL/t4wfAz
         wxj06VGgH+dYfJhwW9IVAFBgsuXdW9OzLkbE0H4yDaLwf9SM6sr9yOZAgPHw3eBAo25o
         rIdg==
X-Forwarded-Encrypted: i=1; AL+hErEqglEhN2G3Zxk7VUfENDbtz/gWxfPWsvy1IQ6W2mg+2b3hneBAj/cVlDZm3tcHfjUjNKTpNbg8mA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG41nyC8dCSRsmOKE+y2jlSajDjIofSdqZTvEo1lYJ1SKy5tdWy
	0rK/06P3z0V1fcGBQdu2AQfrtw4uKjdxHPIBoHQqkdYwdzbD5kCXbyLJ1S8Yx4q8yjLb2PPw1cD
	fPAcxm7f7Z8HkIsHA+E84DhXOs2Ax9PPjtWnBKRdKvnUO5hrQGzMioZspN1RZ8A==
X-Gm-Gg: AZFdTZd0B0Ks8XNbcPS1ax8Ym+ipn1jIvbCGw243w7/uJ68CO7f7ZazHY8dds+7n3Mf
	9nrq6+oTTJQtpuxDIYkfdxlyW7/435TAt4RSUCgvBFZz5XNwpaeMGI9Ua45zvGeBxUcJbhY0Q0V
	ItlVO+5y3xBMXbr8RRedujmgIW7M1m0ompLCs4CepbJ7OuZUSfGw7mRskpKFFKH9Mp0QQn4SrTQ
	Gpcbbfthk72hjEQu4JzrgQwvlX/yjP3rlW3AHtR0uaJ9kMW8e7IJ1gHEG9rlfNbxJXbPjG839hD
	aQwQurG2lBJjwdyDPKJPKXmdj9v6jdeU9UUFjxeZ5UaFRIWbrglehXu+e5reJnkg53/gLJb1dlk
	jAh5C1DNH+Mp76TtztI0iuwfosAw5uucNLIIFBpLpklblV5UvIpAQyHOFVKEsjSL0yuPUUHvn4O
	b8iuDWcYoTHcLMf/fiA6XTBdSb2ruuVPUP80l8fo3Z70vsuHLezEJ8gIt6aofFsG0a1CsbIxLc
X-Received: by 2002:a05:6102:1612:b0:7db:ea6:922f with SMTP id ada2fe7eead31-7dd908e3e7emr60250137.20.1797635150307;
        Fri, 18 Dec 2026 15:05:50 -0800 (PST)
X-Received: by 2002:a05:6102:1612:b0:7db:ea6:922f with SMTP id ada2fe7eead31-7dd908e3e7emr60225137.20.1797635149863;
        Fri, 18 Dec 2026 15:05:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:05:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:46 +0200
Subject: [PATCH v16 02/70] dt-bindings: display: msm: gpu: describe the
 A5xx GX and rail power domains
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
Message-Id: <20261219-cpr3-gfx-v16-2-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2333;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GXldrBgrRhHiegHNUmeVAT4mV0B/3QlcGu/3jSCI4vI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwe8fYmMfI+ZDtqTOIa8bv4jZTjlDXxOY4z+
 /+aJV8MgQOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8HgAKCRCLPIo+Aiko
 1WVyB/4hzljJBPZRkUJMTwl3Y54H6YMFVpRxmp5VUQGfegsgw6E9Upit0QyBLetS/qeLHo4g0d3
 HEWW8mkH62swUNvgFJJ9tNYGY83KcoV28l0XnoY2C5EjBQALvHuI1Q0an1pGKHanfn8n0M6+JiB
 VLrAPTjfKtHr00KhK4jqOv+irOSqbRpeEY/5M0CYDlB880fqoWQzf/2IS+crw1GXvlnp+i9hY5y
 mYn0OlcDUgnQdU/NLorPChDpeMIjbLGhF08eJqbQajQjgajw5WufivvPVqMiHx0n1fSgcqf3k3M
 uSuPX8spAXeo5Q0VEH3wNX4U/76/D3OKWgb3G1w+uBQYEuoE
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 9GI62mlIFrbijgnUN_tWgBuLVEbTTW_A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX6yenf3jO60cl
 T7xTQcNh+uz/mcRV0FxaEUvDFdcRV0h1rQSTNy5+dVPSLJIROwKM409AGiPA4QtCFTX4vGuwvMY
 8RgxjbOE7Z+KWr7qp3QxGwzZ/ZH/w2o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX3aL8HeQoBlI5
 UfqEwkO7yfKDmqD+/87ADdf8vIwC0dBpjed1XxpgsvcOjRGd1FDTbNQ0/t75SpeYRzv1EiHRyX5
 XHtA0uc4p4UOsdyyFXDY98Wda48sC8khuIHOva3q0syV9klDCLVrmBnBlnnEeT/UFuKGZ1zm/NS
 dI9NHGmlWzXFsvz6kQPfd05OKLUgJ7QkcNeL2en6OhkhTOduCtrAP8QT+uR0mK2uOAl5LqX+Y/R
 2jm+1wc8oWASX27O/asqXTrli5twqYEI6SWK497L17PD4/LfKvXKvwXLMhWeQQNGB58Wo1z6xPJ
 BrKr8avH3f0CC1LdAeSOIf353dpmOwEmK3+jxpnrOmtj0uyeXjx7pEQzz0GytzmSIrY4MpCFBqJ
 KCuTM5Bol3P9Hg6FEAimHO7FMm1zlpeWa4xFB/tY55Wjro5hpLzVXxyjEF4hqSZkEA8DnLDQn2O
 mDTOfgv8BJWghk2WBDQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bc4f cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=PToxhg0myYJN1uefbfEA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: 9GI62mlIFrbijgnUN_tWgBuLVEbTTW_A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

On MSM8996, MSM8998 and SDM630/SDM660 the A5xx GPU runs from a rail
whose voltage follows the GPU frequency, scaled by a CPR controller, and
the GPU OPPs also need a level on MX. The binding allows a single power
domain, so the GPU node can describe only GX.

Allow the A508, A509, A512, A530 and A540 to list the GX power domain
together with the CPR performance domain of their rail and the MX
domain, named, and require the names when more than one domain is
listed: the driver looks GX up by name. Keep a single domain for every
other Adreno.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/display/msm/gpu.yaml       | 41 +++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/display/msm/gpu.yaml b/Documentation/devicetree/bindings/display/msm/gpu.yaml
index 3c90a09febe7..4142c78d5160 100644
--- a/Documentation/devicetree/bindings/display/msm/gpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gpu.yaml
@@ -96,7 +96,12 @@ properties:
     type: object
 
   power-domains:
-    maxItems: 1
+    minItems: 1
+    maxItems: 3
+
+  power-domain-names:
+    minItems: 1
+    maxItems: 3
 
   zap-shader:
     type: object
@@ -297,6 +302,40 @@ allOf:
             - const: core
               description: GPU Core clock
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            pattern: '^qcom,adreno-5(08|09|12|30|40)\.[0-9]+$'
+    then:
+      properties:
+        power-domains:
+          minItems: 1
+          items:
+            - description: GX power domain
+            - description: CPR performance domain of the GPU rail
+            - description: MX performance domain
+        power-domain-names:
+          minItems: 1
+          items:
+            - const: gx
+            - const: cpr
+            - const: mx
+      if:
+        properties:
+          power-domains:
+            minItems: 2
+        required:
+          - power-domains
+      then:
+        required:
+          - power-domain-names
+    else:
+      properties:
+        power-domains:
+          maxItems: 1
+        power-domain-names: false
+
   - if:
       properties:
         compatible:

-- 
2.47.3

