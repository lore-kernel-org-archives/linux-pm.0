Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796558218;
	b=PeYkFfJ7JFFC/OzA4ubpkpse+MBCn9oQAlMIMEegiJUxDcvryqQT36do1FruxAvfM+uX
	 Kfb81hxg3rMx6Gmu9Z8ek6CpdSEl+CFMcILZsbaDpDWw6+hk/Gzv8kRH5w6U6SB3vSmpD
	 mbW7P79GIGBL+foRYLHJBNrJOMi+6HByV05WIXh97pzHgpIzHkh/FiPcT72EKXm73InnX
	 EPUKQTorCWlM07qoS+KbQh0pkwMCHd5RqRtmpd7S4dhXWEAEpJWXfJXSsXCC0XE2FDNvt
	 3uvmlmvac8im8GGlLoRweAKs/Osih5Zrqq9F8LFSINNMgFGAUJmaGTRXGvYX3vR0rZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558218;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JIxAKgg4eZJ7+4bssvQyaVJuMcYajrW3csSQeJEM370=;
	b=RpGlck2NKxGu/F/BKjBjuQLaYtvAUrEIy+TM+c1B2d1j9CynHcVYGI6gqnx1X4TAMXpP
	 HkXGK/oecTKSZwfjtlX0JSoaUs/8v3GxLbQKNutBBrq8bPn0FSM29x/IKNR73No2pnROo
	 NilmvWp8Upe5GpVdJZHOrckOE6qp2kP3ImDJCK8UvOU/qQP5EwNruV3+r6vFdweR/eKeF
	 KMb54Hh4fwTuA1dgNpLlwjf/5e5Bs3r2JhQURZqNCjwHlx9SYbfkWcWfSezUHbDNNW5xi
	 xNPaAAIJi98zf+RArPqDiSW2V1tZqoFEtXguN+axNLOkrUhO7T74TGGmlOx0gYHEYVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IdynGLZ2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q5tkaXRj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0EC606A330
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 11:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E0EC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IdynGLZ2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q5tkaXRj
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AKsV62657458
	for <linux-pm@vger.kernel.org>; Sun, 6 Dec 2026 11:56:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JIxAKgg4eZJ7+4bssvQyaVJuMcYajrW3csSQeJEM370=; b=IdynGLZ27yc2Yrdk
	ybMkN+Ce6tp0/xMyKY5u/bDXxOzx4pwL+Q3+hUPw+DQw5srw+1aNgeJgPGhoOf5L
	ZGQ9oZNBfDFhlD6UDMftdOg2jhrgpt5NUP8iXsjAF2pNIPatmiPN0dnwNiqIx0KZ
	K9tDu/7CgW6BiAc65kxIt/P7yhbJnuaGEBMdGDqIuf0nF/Hcc70hjmMS5yUsZ96b
	GMd3A2i1a0ira7r8hmSdZKb1FkTze6QMEld6Xl4deUtsCcqnSfpe1YhwEeSAQBTm
	uIgISoq4WAtJ8Vl4eLjm1e+oF/10gDNJ1eoLifwJQ9OSrs5hsXPyvj8hdFfSn9FY
	kN7x8Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshkdr0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 11:56:57 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38751f8cc15so7075497eec.1
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 03:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796558217; x=1797163017; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JIxAKgg4eZJ7+4bssvQyaVJuMcYajrW3csSQeJEM370=;
        b=Q5tkaXRj4XYGi2mcb1GG+L8UPLnV8573MFy24mJAdsLhyB77tAZFmnM0+JaMpe4+72
         VUjYbLi7xn8tJV8yu/BH6u8DbfEKVWRad6XnMgLLB1XsV3WSdjUlB0dBYQC7CIYAtnqX
         j0764G1UWhq3cVRN2Dn6b2MH921fS85J1f8UKYIaO0Rgqqsv+web6l/ruyULUpTcBA4H
         sCOa8obFxTZZAq5UJbhy+92b4s/s210IAk7T18M+JeN6OHhssE2BrSLO3jBV3IzysyoG
         GuC3UYoaoHqnDXUjIa5xkoLt9IXbsbojtT+MTACypccELj0ZfQ2nKiWrOqZmn6jjlXly
         716w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558217; x=1797163017;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JIxAKgg4eZJ7+4bssvQyaVJuMcYajrW3csSQeJEM370=;
        b=1sdbsb7LgcdLjKQKBMplxEw5Ydy0+ORsrV5TrgCBeAtcLcbz45QkY8jupS3PGJrqGB
         o8Nry1qpFXNnpDKROCujPltk2iuLbmIoD80lUXa6b/KWUuvpppxFYNmZpXN9hy3pWarg
         APoWoOcTaxUc2BbDZNh7lHsL7l+bGUMM+4W9hCCO3RrDHEFwNm73JhTxL0rbl+dPimX0
         ExPz5pHrKDqnyPPYctp1gkuxIyP8Z2LxDkGjHU792HfTZHXQFD1HoIVuGv6Bef6p/Mbv
         sjuh57GrWqDvH+cx1hoCkrQOR6YKn7MBWmqSamOh/G8JeXr8n+d8yWUg8JjMzFHJhbwl
         gWFg==
X-Forwarded-Encrypted: i=1; AL+hErENXhlv1t0ZI/2QoGAMuEXRwC8ox08G68QduvIo83g0ftilN9mKDxBY5SdM7HDHaS6haac726fqYg==@vger.kernel.org
X-Gm-Message-State: AB4q+uERSGGrWYDKqm9h++kEw5ymoJ9RqHiYu9Fn06ij/ZNWLLtA0sxs
	j70hyoYuHiV2qlUdDbfE6OH53ku9Ew5vRDos12auolfFZNJum9P1VBGe6n4+SC6mp4dwdkBfAJf
	hCt3UZe1Ji/nQYRex/GodunY9yQY5Dp+XRye7JQPWtVbaxSG/FrvZsfYZUgpPxg==
X-Gm-Gg: AZFdTZcP7uecfBh6HcMmEkEDt0R0eMr69EfyeQ3b2mqHiu2JUsVghTBMK67WUfgqJ29
	F2EyCdC1MU6prgPj5ePm7F+v+sPzTkndjLaorPCA2ywSFE3AbdW/vpdr2u1PB99ZWReOC107z0O
	amGeSQG4ESkaEaXkFhUL1FN0ziI2lQJ+o3bluOHCuw0SCl6x9XPYZxjrRyvUiQMzWvbF5QZK2A4
	1WJIqxvxlAOVyXdViA46OiO3cVJJ57wI5W5vZXFlkWO3HPD3Jj4wjM1fyjG4omMu6gDt0Aw+vGS
	cnMa/UYn6XEf2jgiRuqvLymc8cWamHop7RYiKuGdVIuA3cy7LGoDZ0gJbprFLdeDCXOXyF1lnCw
	cZvRlZo8/DdMY49lEZSiPDu7EYWL7zzWxbxFpBf0eJRJuFtedv09Xniy4B1tDI6vT9w5zqMPJuw
	8Gjkyj9Ska
X-Received: by 2002:a05:693c:2a12:b0:387:4975:eb1a with SMTP id 5a478bee46e88-387521d3b94mr8156564eec.29.1796558216919;
        Sun, 06 Dec 2026 03:56:56 -0800 (PST)
X-Received: by 2002:a05:693c:2a12:b0:387:4975:eb1a with SMTP id 5a478bee46e88-387521d3b94mr8156531eec.29.1796558216337;
        Sun, 06 Dec 2026 03:56:56 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm30568621eec.26.2026.12.06.03.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:56:55 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 17:26:31 +0530
Subject: [PATCH v4 3/3] arm64: dts: qcom: glymur: Enable SPEL powercap
 driver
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
Message-Id: <20261206-qcom_spel_driver_upstream-v4-3-168697736e95@oss.qualcomm.com>
References: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
In-Reply-To: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796558197; l=1092;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=DlzT47e3azpElguApNCkETjqPgaiy2OeUfKYRqqhdrs=;
 b=Eh6tu1YGWBqKp+K6UU2YX7pmplDPA6S9IKurPHEAGY9mVc7IPhrJs8rktiDi5uPSL0r2O+K5s
 KsFhRf1NVmMCCuRBA7FA9Vq9ibxnVBOZLsE67n36QPKsaPZBcJZS3kb
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfX7juJdSZh6xDX
 QKwLAMQEtzsws+GzPrOkLXAaybo+KmaQa33tLVn3yQXeEqmTJToOtTzMnQKEq6ef8qI5RzOkN1e
 bqH3602o2M6VYdlmMyXmnw4o/zGAyY4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfX5Ty0Gt4xfr+z
 ARxuQuG83zAqIbhCRQWF+dodAv/k/Zy0hLItPnYiriOcG719aO9DslWYhpSqsFNXMBFtHwSFAmK
 eLJTQp1GsxZqxcOXvmz30DIf0PlZXFEV+UFXBJiTpZI55462g4XW2pY4sJbZQmWBZYBWgPhw8Uf
 zvg/39aOUc/t6NzoHE6q72gLaC4eNhZZ90jlFGEVRR80yFxHH5jAKkbZRl+9rkQvkWKtrok+rBE
 UOpjc5JD5W+/Q1vM8TRalO3girOmi3RngG5RC98UN7FZWM5eKlFON4JEtpHTFP7SDcRE41yFA2M
 3x96fH4tjETp6kNNfBjpPZqRSeVQpZIDiI0xk0C1YG7M6W9tBVkDkEOvKD0oV21Lgce2ajyY6P2
 rQJz8XjwZ5/8CnAFhingZsDJJhiaKa69HIsejYWrbSmogOOrlbiaDxdX4qfVVjngk/lNmI8H97a
 QIXNtdNQ9RxrTbyMYQA==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b154d89 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=O8dm-XbEgrUGq90DOXoA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: vHGXZKi14fK_JUV1IMQfX-LrMllCqJkC
X-Proofpoint-GUID: vHGXZKi14fK_JUV1IMQfX-LrMllCqJkC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060038

The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
based power monitoring and limiting capabilities for various power
domains including System, SoC, CPU clusters, GPU, and various other
subsystems for glymur.

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 9cb7506656fb..a4dfa01e55f0 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -6302,6 +6302,16 @@ spmi_bus2: spmi@c448000 {
 			};
 		};
 
+		power-limits@ef3b000 {
+			compatible = "qcom,glymur-spel";
+			reg = <0x0 0x0ef3b000 0x0 0x1000>,
+			      <0x0 0x0ef3d000 0x0 0x1000>,
+			      <0x0 0x0ef3e000 0x0 0x1000>;
+			reg-names = "config",
+				    "constraints",
+				    "nodes";
+		};
+
 		tlmm: pinctrl@f100000 {
 			compatible = "qcom,glymur-tlmm";
 			reg = <0x0 0x0f100000 0x0 0xf00000>;

-- 
2.43.0

