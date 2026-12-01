Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104855;
	b=i9tZO7S/Lb/hMgcsLlkGMI7hXbMk+EVPEqJ8+eaR0z9hykUOb2ELb/UQRYpynAj1w0nA
	 zOCx4y7KMcjB0HuJBNLpqMCD7pbUIF+JuEgMPXA4NxHYVWVMoTkR7L4Af6kwpYGp4so3T
	 HlBrmpPNmVg2LrDZ8Z+9abj6PDr61vuFuwBtHa5qRkdi4MF+UJEmN09elcAt+4m3sTncb
	 S31/vg9BlHpeFRjEOpp0vbMJBTk6RgLTy2RhlpTLmjYIO+GtOUXmuXId3oExjKlfvhLJr
	 gFo9Ydv6wBRCQzTVHiyc6vFWhvcODRYWsdKNVKHwWNN6diQFbUvo4OQrPVFmFhXNAhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104855;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QCbufNtpYnNYfJQfofkiZjVZPWszPohfzFK/57cftaY=;
	b=TC5nl0k/0cevsFPSJXb24cb98+Pwgib2cL/8aZu9ejSiu/soMrY29PaYwMHiBDeVzfJP
	 UC3sB76Q6OU1agiMJjibqfsYmSmv+FHQsZoiy9r9V75fSYHrcBJ71f9hXhetgtUPEftAP
	 wY7+Bjxs1FfIfyqT5MrLQIYd7ewYpMMdoBw/208B2bh6Ycv3mBOwS2zQP8MAPUMBFfyID
	 rQveDq8Wf00gocWJQGuYiyOqTNJPcGNhEhSZP78hR7L8Pa8J8sJAvvImrEojifgTgbaBm
	 RtJKVqRX8QEZI5zX4JLpQre5li0jsuGwlmJy2Udd8SSuBn3wMeruwBR5JIiSodmMbqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmG6F2KM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilG4T55n;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01FA606A330
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 06:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F01FA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmG6F2KM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilG4T55n
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12LUmo1946706
	for <linux-pm@vger.kernel.org>; Tue, 1 Dec 2026 06:00:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QCbufNtpYnNYfJQfofkiZjVZPWszPohfzFK/57cftaY=; b=lmG6F2KMT40mLeIQ
	JD52F03WOBDWSk2On3qbA5fdpH5rOnhEflSVj/3MR4gpV4zxShU7TeC3l0ZBdDqy
	aKDTob5gCrbcQQiIKPSVf6c3vqAWPOo0kT1gpR/9zHZiWKkmZr8nwf1pDGs0fI/0
	ZRFhQjIb8CJxr/MErD/iK27DByaKCNtfLziX3mCvDUkrRfueHSxJGKoF42nVbgDE
	bcs7wL9BQVCZ9gB/KGapXIdzCxglihj71pCk2R4r3+WdF1zYNWOAOvRk2hk7Uy+U
	N1t1OTfyxXvvEbALDyW0fPrJN96ttolmR5O97+OMmGosm6O7X79MJEvB/c+cdx63
	3lJ6BQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphtr54-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 06:00:53 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b930598cf0so22063861b3a.1
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 22:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796104853; x=1796709653; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QCbufNtpYnNYfJQfofkiZjVZPWszPohfzFK/57cftaY=;
        b=ilG4T55nvmR67bpEXWxQ7TYNsnB6B9urd/awA4PsxHG6xaIetAJV+tMT0OcID4A7jc
         99cF/fEOs3eem8feWi/OPbMx43tRfsE5w0DsSuq3ODnKjQggbDWgFcM/oL5vy91Ey6y9
         Sgbbn26qxy+cjqqaBZHKE5yBCZneRsl/1Z2wnAejkOceSZ97zay4ysa9oW6wXb7947G6
         GpK8VFYxkELZuI0GR1w4N6/9OzGVavSGi6QCvHhOHtsSfeZzhSLOgPCO+gdQQP8p6YZF
         P+dr/bfFGvzF9GHohrrefXWY4e9IyzyVB/Lg6yWvl6N5VVQXoS2ncJ1fb2/LT4vlOnHQ
         BcMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796104853; x=1796709653;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QCbufNtpYnNYfJQfofkiZjVZPWszPohfzFK/57cftaY=;
        b=ijZakd2IAf5NLuRFBoVvWHzUROD0m7JkcoE40ChZhwbpwlK4YUX7PRL5PuvafjNdt0
         EsuaHLv2hmqkbSzw8SpfXifZZs8kLUE4bbXRr1xNqnDnb/hDg8b3aBUiK/IvRZuNUIDH
         RsCja26u+Z4PMy4xUNG37uqIbqlwzYxwgN25ANez5TQbR/SQUyvTTSgakHpcKjk4P+ek
         QAuSBQNFOS5eZNl+7kZbKviO7uE+obD3VeMOFd5TFKUOCf35e5vbSUkG/55IgjdYyTqq
         gzk5Au4k3IwfiCha0ZZFxzsG+sHbXQ8VSX3fK8sia75T9uLd1vyArvEaFkDoSv2b5y2D
         9v1Q==
X-Forwarded-Encrypted: i=1; AL+hErGnlklEXjM7eFR9KuB5qokoJD+5Fzz5aeepqy+s/gzKdfQ0CeMQIu6CUsoeA+ZEwVA1GHV4Hxq+Sw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+pwQBDS+ax2BHvtsVpdOPrnXEU/azWCdoedRUZnQI7JUxYbY1m
	GoiD8ZWZYvRM+FNvh5bhPM5zIcoHAwHQNaqFdFjDbQ7q5V1L6iOIoeTeViEIcXIyJQGdYJawXhY
	9EtKewdsVWxrsqq3MJ+GldNnN+ohP+yB9iNr87sEZv5kdyO9NIEeP7woSurqb
X-Gm-Gg: AZFdTZckPF3mUqTyV5PN1KKBXLRSVyqq85dBkBoIPbhcZrnhISiP9a9mrhGfStGgYZy
	FcYm0fTgv7hEIH5csBt4knu2FggUTzfhpoihhjgOhFdMptfcBdPQXRoz2DT6tztMp3Cpu2lXDtT
	ghBQ5z3DagT0uiPloOE8fZXOJnRhQnN0vyAsnv/UJ2LPMrG2FpUz5itZ6n/JGaoD/Y/nos71b7G
	BUK0af66pzOqocexG8+JqnkoSj9/oXQbfpezTXZU74sVDL3xe2w1NbfnobY+ORhAU9xEyZildPz
	x59MLMT+6kIKlxQw/nie7CbgsbzXGjknqD3/w4oiXKSZhHHa7X5WIKbZ+JLbViOXNN2m8eowf+E
	SYtgI4cpuBoy4N9OfX6hcW1rBJJS7A8VGObBnwbHz+GFt4XP4oQDolS/uSgVGGrv+9IQYvdbwEv
	e097g=
X-Received: by 2002:a05:6a00:2d06:b0:8a0:2cfd:87cb with SMTP id d2e1a72fcca58-8c87c862139mr33941741b3a.43.1796104852652;
        Mon, 30 Nov 2026 22:00:52 -0800 (PST)
X-Received: by 2002:a05:6a00:2d06:b0:8a0:2cfd:87cb with SMTP id d2e1a72fcca58-8c87c862139mr33941690b3a.43.1796104852033;
        Mon, 30 Nov 2026 22:00:52 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d329855224sm7332305b3a.38.2026.11.30.22.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:00:51 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 11:30:14 +0530
Subject: [PATCH v2 3/3] arm64: dts: qcom: qcs6490-rb3gen2: Fix power-supply
 reporting on batteryless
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
Message-Id: <20261201-add_dc_in_support-v2-3-ce0714828365@oss.qualcomm.com>
References: <20261201-add_dc_in_support-v2-0-ce0714828365@oss.qualcomm.com>
In-Reply-To: <20261201-add_dc_in_support-v2-0-ce0714828365@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org, raj.aryan@oss.qualcomm.com,
        kamal.wadhwa@oss.qualcomm.com, jishnu.prakash@oss.qualcomm.com,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796104833; l=2153;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=a0ufMuBn0VVB3RfA59nXmnYO7Qe1QSzhEI9xLWHV/AU=;
 b=oReNl3O8RYk1Gb4s28k0kTVaBIwu4b4Oo5+vp6zrwneLhKlD/+NBilCB3q7xFGWLVzYNtu2SQ
 F6ZnMvFXvuMBaP1LPf3yLvP8LK50L/L2BboZkEQhkg2sb0tO0KS3Tqg
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0e6295 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=uiRv6oxWlIJog_gQAfkA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: GnyexBPzqVg97dH5dWv9NXpouJEOmdHb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMyBTYWx0ZWRfX94nCmmQxG4Wn
 xAg4Uh3BML7YKrsxcTN07FefX19qj0tCviYxdAKEDSeRLBFhcTKEyM1ULTbsiR+2XOmpzBcy0Ds
 5ooyyYtkTwIx8VBekSN8I3v+m5vQNH4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMyBTYWx0ZWRfXyzhu/AfEDkD7
 +S0+P59SkWz0OBYYJuDPwejMUPKBgRd+pjxO2jG/HK1uVZuBcz6A/0I8/Y3ySobJHS7S+gW0eiU
 OXJsLQ3+HpTqBP3/7Gzeg2pyqegFZGiWa3wbCQvfK/K+HLthwP5CT+Iemeuq9GWhV1JSZ7Am7PO
 hda+gLT4kodi4Xc+zQ4QuF3pSPuRmnAf6+Hmpo17NKAwDzc0cHjTqwcOLmy105T3b0Y7I85JERP
 REQZyFHrPHVsPcgN0fbhkDOjpCuWGYZd9QzMfYNKoVdBp5y2tt0r2OjRdbALCq7mEUKGLctsWLh
 ZpvZkFyHFBJhJoJIAHEJsS9FUTO57RMt0OF3bJNyQr5rSyBYs2SOgBSf60HNTUbRzD4HSfg9p6D
 LT1C0upCdpPmetVFVHypK+dyTVFlIfMKemBUR6/rGN6il9sFmVDNdILYqpjmIQu1R4BgRbDo5zs
 EJApKcfJhql553jBxdA==
X-Proofpoint-ORIG-GUID: GnyexBPzqVg97dH5dWv9NXpouJEOmdHb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1011 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010023

The shared pmic-glink firmware can cause the battery manager to register
power supplies for hardware that is not present, resulting in incorrect
power-supply reporting.

Restrict registration to the interfaces supported by these boards.

Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts                  | 1 +
 arch/arm64/boot/dts/qcom/qcs6490-thundercomm-minipc-g1iot.dts | 1 +
 arch/arm64/boot/dts/qcom/qcs6490-thundercomm-rubikpi3.dts     | 1 +
 3 files changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
index 682bcbc0b466..f46e1fd48d34 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
@@ -195,6 +195,7 @@ pmic-glink {
 		#address-cells = <1>;
 		#size-cells = <0>;
 		orientation-gpios = <&tlmm 140 GPIO_ACTIVE_HIGH>;
+		qcom,battmgr-interfaces = "ac", "usb";
 
 		connector@0 {
 			compatible = "usb-c-connector";
diff --git a/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-minipc-g1iot.dts b/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-minipc-g1iot.dts
index caad57b79c1e..0d701919008c 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-minipc-g1iot.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-minipc-g1iot.dts
@@ -70,6 +70,7 @@ pmic-glink {
 		#address-cells = <1>;
 		#size-cells = <0>;
 		orientation-gpios = <&tlmm 140 GPIO_ACTIVE_HIGH>;
+		qcom,battmgr-interfaces = "ac", "usb";
 
 		connector@0 {
 			compatible = "usb-c-connector";
diff --git a/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-rubikpi3.dts b/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-rubikpi3.dts
index afe184687f19..bfd89ec8e687 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-rubikpi3.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-thundercomm-rubikpi3.dts
@@ -86,6 +86,7 @@ pmic-glink {
 		#address-cells = <1>;
 		#size-cells = <0>;
 		orientation-gpios = <&tlmm 140 GPIO_ACTIVE_HIGH>;
+		qcom,battmgr-interfaces = "ac", "usb";
 
 		connector@0 {
 			compatible = "usb-c-connector";

-- 
2.34.1

