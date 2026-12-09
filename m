Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808581;
	b=r0/WdCcYtMYRl4GTcNbOri3AR4eZO/6YVdy5Yl6aPwVJEMMq5fMol7j2MglvRfO65eoo
	 emfCTWgVq8EAdAnJY2nlb2drihnKTQbtVr37+KXWAgWf711P6Sc0MGEdKe39mnod7e4BN
	 bq+D+uTbdkOPe0BSgHePiloQKKOiVMTCweGpN3zwFmc7vWD7Rhhgt0ZhetgKr+g6geOOo
	 Twdj8tUTaVgPNcyu7AYB/x8bfcjszhuKopq+Msum9ZNMy/np1BTiwsZVv8b6gWYkYrnOz
	 B3ET+Yx8GHCcJ8ortEnMTS7lT/4sAUuSbwb8zxwlvB4WTAjty9JyU2pZTEscfawhrUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808581;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BIrMTfyIonOmY1GNvBcsxJZZMZU4zQSdH0XcMZTdSWQ=;
	b=mQNEnTHGoarv1F8O4khVdxF7ir/Jq55AUobcFBaf8XdSd06WcjLgUR+9saS3A9VK1FK1
	 yW8hp2X16Bywdd3LFKRT0JUHj7tEY1KTU3ya6khxHPHBcO+Q3mfW+LbWTGbxdXpK+3soX
	 jQX/tDs90tw2L+uMfGYCeHNr8oltnyVmUixe1x+1UukbfuEBRq0q5yM/0NYn1YmX7k1JB
	 YQye2nSfLmXyKJr8YrYeDLqzH21P6GbewHzeNttAHqS3QR7qLYkuFAtjnpbfofVdpH1RB
	 SMwEIdMPGrnJgfPhKf4KOKBev79Snpg5khDxDgi24TkYh39n942iw5P5g7xRCbL7OCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kzmz8+Wr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfSD3fUB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09F1606A335
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 09:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C09F1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kzmz8+Wr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfSD3fUB
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a8LH502533
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 09:29:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BIrMTfyIonOmY1GNvBcsxJZZMZU4zQSdH0XcMZTdSWQ=; b=kzmz8+WrCFwtHrbj
	Y4YtO/+god6i0boVK104HG+4DQRA3SfOIIt1FgAIO1ZrnEnDsh6q7PpgAkw8eq4b
	F5ZT7oD7WVSlhA5/nKY1ZOm2muC9iJ4lkDvgBlzbJ/NS2w42hsM1eER+Jyed1Wkf
	5tTityE+pweUcL/e4/HQonhpc0VRNKNo+aEeHT7hU9lYGgrdyCKXq1AUftB/2Lr5
	kxcF0DwZzvH+pq0RbdDhb9kqMkcMI1adQVCKV8x+SLLOiHq0g/CVvrxr62Mn8A7X
	sBfcVIR5U6fx7dQrKJSlnle/Bx5SPCFzpJxLF/CVyBfQi5O5eF/o90puXnulWC3e
	s5Dm9w==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtmsgrh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 09:29:40 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f022026e60so7856785ad.0
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 01:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808579; x=1797413379; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BIrMTfyIonOmY1GNvBcsxJZZMZU4zQSdH0XcMZTdSWQ=;
        b=gfSD3fUBmoqTGEMtjzW+JRwVR/UGBNBPATAWgOX2VMz2BvLD3M2ax193r2eGjEq2eo
         NO40dcAAQv0eeazv7v1lSVx0R3Cs/uqQ4SIOr+iXDJ6kAEoWGgxORfeeL3cbinbVam7G
         1JtFv8TtCdx2Bpcs/QOoy17E3/UZoB2bOI8l4zdGu/iLnjFYjjLtrefx1DTIB97ZCTdO
         juPS9W6aN8rvN00cUkkH+V/zvTWhlCxYs5ydS6MKc9mg/z0djX3plAhun4CrCBDDi/Jp
         hl0xfxhCSXu6pKJz6etYXldSdwWuvnCemPDIaXJCew8GyvxqDgGBlpHBflFbwq6BiArq
         v4sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808579; x=1797413379;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BIrMTfyIonOmY1GNvBcsxJZZMZU4zQSdH0XcMZTdSWQ=;
        b=VEGZ9YGLwh1jHj/egSAi3CTYKRvuGSoFW4D19TtIrJP65jhuvqymCPwoL2VoY5NJo2
         3mE9cnC5fkrww4UQzXKd6wAZt2N4hpncGoFyr8KJqMJsCox/qK9G5/w0u8neRApCHwMe
         JlYzGdfAXd1JpzHcyTwZYefcuq5vY7yxUSz88wQwbAOeqZ9OAFkJV8VZNFUuv4bfDuEw
         hmojQpH/NuUzzReInYQrFIWr7Or4ib4hfY1K7ft3v1ZXqvURdUU3IGb3tsL2fpc+sccu
         hD9XV4zKz1/82jHsX7v49FfRokV9RuQ2BeSaUEBoGq2iT0crmtKFpkdqAf41LRwtxLg2
         tSGg==
X-Gm-Message-State: AB4q+uHoWsCwhhAmxcAmrnPvnDqjvPhcl+K4yrOpgoNcuifuEIwfUcmc
	KzHOHRFdNME7kqxK7iWOPqIARBuBMxjjQUxThMG8i8TDl20HqoIcs2sa3A85UThlFpFvxFnsdPw
	FluTGi/Q2zqvddqgMAAGS3NE1FyFwLrK1dBaPiUSvgqXezX8lcUsi54rbTZu6mQ==
X-Gm-Gg: AZFdTZelhyFMMLiGTHddm81wRXpxLtA9qbf3u+18c5GuPgBlh+QfiAZwMYfRf5x9EPA
	CKZwu33j+YXVilGr147XFLlch+dWaQa+DBKR7BsJOK+pfZKh051paT664nLuRc/f0YCk2/4cKZU
	DVbzrE9ybrwscqa8vzpVDmUcjzc4wr2qIJY4w/lsFy9bMfSAGiZUNhm43sr7ZWGQgxdp5Vljd0P
	iiWnQPnAedX8jt5joxL5oNpEQftS6ThTQNsmNABFPE+dp1FmbwFZdgjLzIRLgxE1b8Pa+NzUDEo
	2Y9Ul+cK5xSJel3fdBQFpQn+uj+W0vmAwYB7vhhZpCHSjEjTgxKIr7c/mGw/1VHk5y0ioJsM29D
	o/a9kLQOtK5XlUgRa59ZTtPHMhf7D6XNUY/Hiv8Ghq027xXPY4jfBteRY4zLKKLIdl37Tc7IOne
	v2QGk=
X-Received: by 2002:a17:903:3bc8:b0:2ed:662:e485 with SMTP id d9443c01a7336-2f42c34e718mr17046995ad.2.1796808579316;
        Wed, 09 Dec 2026 01:29:39 -0800 (PST)
X-Received: by 2002:a17:903:3bc8:b0:2ed:662:e485 with SMTP id d9443c01a7336-2f42c34e718mr17046825ad.2.1796808578850;
        Wed, 09 Dec 2026 01:29:38 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f6d84sm12161715ad.58.2026.12.09.01.29.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:29:38 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:57:32 +0530
Subject: [PATCH v4 3/6] dt-bindings: thermal: qcom-tsens: document qcm6490
 tsens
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
Message-Id: <20261209-thermal_bin-v4-3-5edbbcddbca1@oss.qualcomm.com>
References: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
In-Reply-To: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>,
        Amit Kucheria <amit.kucheria@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796808552; l=1843;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=vwYmeuoZ5lHmVqk80h0qWG19XZnP39VU8XyF/LOm3ZI=;
 b=4oGNPBMKrcQyxRH7lFOqFHy+1yQfwmXYVWphNfmSjP5KsrdbqXsGINHiIuw7fUvt0iRqaVJ3F
 6ghXh1Y3BslB39Irtfg1lDtZL5YuNcnfmM+KQx4xPDAJ/Dh8FdBMutD
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Authority-Analysis: v=2.4 cv=EvZHPicA c=1 sm=1 tr=0 ts=6b191f84 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=VzBDfsQTI6wPN1YFWBEA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: Vvawzp5Sw-8b1wJClp3RrV2urjt5c5f7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX8m4XDqWm7E+9
 /CliyZrsNzCNkWPc3YJqHlq6jQfW+KhKFTD/N/0QrpDQFNTPRL6EyK8vus2elNVGa50G75xqkJO
 xrYEh7bGnguWnnY873RKV9VAX8CErxc=
X-Proofpoint-GUID: Vvawzp5Sw-8b1wJClp3RrV2urjt5c5f7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX3QOKOxjNEf9f
 g9S+OqHEayMJdQ/zOvfPxnS+LZxY0nsViYUejEv7pImlLggac/4WVffbTcSNK+XU8mWVBm9wMS0
 xsIn1AEPWame2A0sabTNDIzbSddAU3UTOTBoHTB59peh1q4+zDmNvD4fYYLODFYX/JW+qSsVYPP
 FNuRZ6Qmayx2+z2raN8/I8ZT5MbZO2r9rmds3mqkAeporfzXdKo3UONQfVh/saYrSB6Q16x1uFU
 /uxac6WFZrFS/TZCL+v6RKoqgL3BmjHDkpb1FC5Yjja/YqF/o7Tmm7V54RMoncGYbsWC2zxk0/T
 l+TybjauBqYFAQwPl8U6R12AvRsmxacMJVETb+ilzfLv4T1bIqtFw1Vl7DXA/Fk72xRz+wQX7+O
 CBms7RRPhSxXDpmVoxtQssrQYDvO1SVgehUkA+8PD0HCcgyyiXqfbw2nru6oSzsRV/8kVhjBfFS
 xlcgI154+RbV09r38qQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015
 lowpriorityscore=0 adultscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090034

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

QCM6490 uses a tsens-v2 IP block and supports hardware-binned critical
trip points. Add its compatible to the tsens-v2 enum.

SoCs that support hardware-bin critical trips read their manufacturing
bin from qfprom fuse cells rather than the usual calibration cells: a
single "i-temp" bit on hamoa/purwa-class parts, and a "jtag-id"/
"feat-id" pair on sc7280/qcm6490. Extend nvmem-cell-names with two
oneOf branches so these fuse-cell names validate.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index c78074fbcecf..e72d6b8b657b 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -66,6 +66,7 @@ properties:
               - qcom,msm8996-tsens
               - qcom,msm8998-tsens
               - qcom,qcm2290-tsens
+              - qcom,qcm6490-tsens
               - qcom,qcs8300-tsens
               - qcom,qcs615-tsens
               - qcom,sa8255p-tsens
@@ -245,6 +246,13 @@ properties:
           - pattern: '^tsens_sens[0-9]+_off$'
           - pattern: '^tsens_sens[0-9]+_off$'
           - pattern: '^tsens_sens[0-9]+_off$'
+        # hardware-binning fuse cells: a single i-temp bit
+      - items:
+          - const: i-temp
+        # hardware-binning fuse cells: jtag-id and feature-id
+      - items:
+          - const: jtag-id
+          - const: feat-id
 
   "#qcom,sensors":
     description:

-- 
2.34.1

