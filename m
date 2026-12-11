Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998751;
	b=FvhGrGPaF6u0bR2+kR97U7TJQva5ttKgEHDeEndkvZuHthvm/24nQgfvy22M4vNFHKUg
	 O9xBCXgxHT0nBRefmv6sKiU02i8nADm9g62j2BsDWWZjvNkOY2/3nbFEfAfpTTRsFIxVb
	 vS1JRC5k0c31Vao9WHrhKQtW8j3Z5NJjW0L+wLa0b/oXTdAUXo1oRQ3S3Bsh8acpt0YB5
	 uRxbDlPNndkGDFBwhZ1ayu7xWwm7iuPNye+J/54CHJ/i8zGoaAJlbE8FAB21NYhpfBp53
	 pYKenjaw2cOgBSuVKCg14k6xZbWGjKzHIrrRtUUiV+DkuxPoDgyqLSDq8IOIrSQSfjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m0he+QPFLSePd9hmwK1CZsTRzY+vkYCppWpy5YW7niU=;
	b=0nO4svw0pgkb68FoneioRlqMOB4crBQRqI7QmMkhh0TC2HDUrvkrutu2Ns4oeddRJ7Jx
	 fHsOpZ7UnpMVRKgeOqntIEzLE21xi4AEjoN5jBcnx5uQLP7/FEHZwnRQF6S2d15NbePcS
	 7+sGiwlPEmSedUYjm7JNIbiYf+Sa9S+m+MqnMJB+9s0452jHXSjqmwoTgJ/LBuDkLDQHH
	 62uvz8CbnXGb93+cRTEWBFB1npqwig3dgbcTwKYYVQoy1Y7A93dboMMGVk+RY1/gJnpyY
	 IsZT8iDJZAN6YJhEeUAiMBo0ievzugKxVobtz77mIXpjaubiOVOKOW5u2m5dyOoFkuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fta4BpVo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mg2PJcjx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C794F606A693
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C794F606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fta4BpVo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mg2PJcjx
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qEm93115273
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:19:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m0he+QPFLSePd9hmwK1CZsTRzY+vkYCppWpy5YW7niU=; b=Fta4BpVoOLpj3DoR
	yCqnq28TCb0SboBukQfPUZ+42uqyILyAfqQJuKVJZHnQ0NxGxyHidHSBshtvTZYT
	i5rdN+EnDhC64hZILb8PkwGNo6yS7GJ2Yz6D1D/A8k7VHzyV3lhK9e+CHPbut+cJ
	oNAO1A7ngpohiLkTJIx4bOjsoFrJbfSlfBfIcfeZLSqVkkxx8gJckspqILTwaczQ
	Gbji3gERW07R+qHn+FceKmE9NZEYU0jXaQhE4SqVAq44p0H/mlIFfszOctCA35bs
	NfczYksQkVmjakAR6q0OUirMLQccAdhCjiR4OyrMxdj9vEWdVq1Anue0TEAfUnxg
	1+k47g==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htka8t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:19:09 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso1570150b3a.2
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998749; x=1797603549; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m0he+QPFLSePd9hmwK1CZsTRzY+vkYCppWpy5YW7niU=;
        b=Mg2PJcjxFyiCysoDDU+xnYm/KxfCV1d3DtIhSxtHzzoh2+xRcOv/00CXNgMgZyT5F9
         TG7V4rC7sB6stK1X+dQtrNfHcTREBvK/DS3ZStl4x6q0PSVwZ/EBb1NcuibXghfaHwN6
         qJZ3+5O/Ho8pYj5J1dNQKcdLsgZEa2aNUAp1y4Gy9mF5exQnaGxb8sLTqP6LxPb2kT91
         h5wS+HGjQ+LApbT2nt8k4uDVPtb0ruHGdmqTKk1I3uBjU5rTsOSHRrMQI5GPF5VVHCEf
         oC2oDcl4RZ6hojF91u8aMjZwF6CHlQbbul31FtS7MH+ciX2yvOTlTibfqBZjLcLOV4Eh
         IAgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998749; x=1797603549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m0he+QPFLSePd9hmwK1CZsTRzY+vkYCppWpy5YW7niU=;
        b=UqJr/0iNZ/i2VTim2ks2dl1bUfFbtMvG41SSirizo7je/pw2P256lvloD9lrxGHoa2
         Sf/WD1TNbXXLWdmC0+u8tGRCxL1AgwJ6MEpAIbw6Yqd6gaS9il7PGcWHJ9IUWRlyxY6b
         FBcIRo3iDnf8t27r+QCPKZMeNbhNdA+CGH8Ykkb1rBksb3RG1KW1u0fiInFRcawJq2oB
         9jcA0OhQmOWzt86EE5vcSXxvqAYogrCZguZDMter2KHBbhNoTLcNvmbiPmDQhKoTZR9D
         ANO75/jmkn/5OmdC5dO8VVxuuVPW6Re7xkbGiyW0tKzKM1GMWLft40QufnC+dqoeU0LN
         7BAg==
X-Forwarded-Encrypted: i=1; AL+hErE5ppPfO4i2W69LTwegzcN1lfRj5YGMTTj0Liz4TsRhNzhLxQuBSm1Nw0IWGtH/YfiqjSY4VVoghw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5ZIN0x3cak4hsSCVfoMRUTliZFK65eVO0EUexchbQRImwc4Sg
	Z3E1OKKLKmfLFXEbTkS++VWYI73sS9xIo3yitCyCgGe1vs3+TgN8046FIXHFWC+ZiVhdmGkgy7O
	aSBVfgOH6UgExlNC/nE/nPAxcAWTyDjgBfrSFv5eh9vuvf/mCv4vVydPi+4oYlQ==
X-Gm-Gg: AZFdTZc0CaCeFFR6WkyXpHylKXXpowwOORnUdcVUW20mrjJLWr0fWTEist84DxN9Uyx
	SsCsBkAXVH61tPnG6dwChf68xZ8t7XEQVK9F4K/OoVtE7zAZV+u4xYZiXhoQ11c27igZw6IB0Mh
	ryAyK52b4jYKiMAmOxjapmmXvl3Av0k+y1OC7qznHBUpo6Q/ZL/UWn85/oa/e41dM21KYK6XvMt
	6Y3KJITF5OPNa+L8KszxoIkr1cK+0DN/3SLXROIaDj/1vbfRLEPr5pO0UbFchBlAVrrsVuAk57l
	vYKoeLAu2rGoqzd3IxSGn0tbgaUXAhlrFXRpbYqAa1EyBEo/WmJWm+et0L1GdCV3HuQVVtn8VZs
	ZwHea/YUW6ICSI1MyBcvpM5j1q8rk7aF3ke9zuDZ7XvVEvNnswE2uloFwm5O671oKdTis0Ya9Fl
	zBilgZVsyt
X-Received: by 2002:a05:6a00:1408:b0:8b1:e8dc:c894 with SMTP id d2e1a72fcca58-8e7c469c24fmr2945897b3a.5.1796998748615;
        Fri, 11 Dec 2026 06:19:08 -0800 (PST)
X-Received: by 2002:a05:6a00:1408:b0:8b1:e8dc:c894 with SMTP id d2e1a72fcca58-8e7c469c24fmr2945843b3a.5.1796998748036;
        Fri, 11 Dec 2026 06:19:08 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a1e24sm1897141b3a.10.2026.12.11.06.19.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:19:07 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:48:49 +0530
Subject: [PATCH v5 3/3] arm64: dts: qcom: glymur: Add SPEL node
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
Message-Id: <20261211-qcom_spel_driver_upstream-v5-3-0224cd457550@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
In-Reply-To: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998730; l=1198;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=lqaA7zaXycrwfdcUL1gQS7G5xe8tsgeoWJjBlPG/qlA=;
 b=mZSgF3+FDOAA/CFrD9BOvlNIRKbniG9kw0as87f6PBadfG9kAlcpLam4W9YSTpQXG55nVViEq
 US7cxhoQsH/CkhGBOF1Srsj7eFRIwDij8wHzG88/RokW5Y1TdiFM2Lz
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX6v0+XHHoOau3
 K4PAIztEBELhI5s50UEcnyzMqbouiQAJ/96hKfgN6JWDg3NF12D+jjVcnYRMK+oGN+b+ZH4fMbe
 7C47oC51D4MRua3FqVgpMYT1ayJv5LK92wfFZnhmqIsd6FN6zfB+x+f4e66QnYQhfCQSHhUJIjc
 0kN5nCvJMpBjBin1kjs08qgq4AlqIDlBNzVOGzqtaEEMUqDT/6Y8kq8xcrikI2475QTGWmFwjfM
 L3skNZeaBoNN7jzeDrs0GNki6JXM2jlNpWhOtBFPe1oz29gniPP4G/gT4Ei/vtS6Czykf3YIX8S
 wAwnus2BlvkAM2aNqDWdKqBiP8UEZv5EHBvjTynAuM2JOOhdo4H28ZNommHUZwn+J4KVSkdQ0b4
 QpzA/mpLsKOrtzn2mT0pLl9O3/EZFcjy91YT/wxUKQJM5h1odun4x4IER/TJu2DcIzvtRmPAOqf
 TWZHPUNBSxgKD49ATGw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX+v/UMZ+i6PT0
 4fHsTN1MUGI7Vf5WyxnUll9s6UbyRq4a1dHkAaLby23wAcPHG4SRUrTMm9pn8o92SCMtRVJWbZV
 ZZNNu/Zz7lXwSSKfs6OacFzDF10uXhk=
X-Proofpoint-ORIG-GUID: 2XHEb-WhQ7GRP6nvyEckBHuZQz8AkwFK
X-Proofpoint-GUID: 2XHEb-WhQ7GRP6nvyEckBHuZQz8AkwFK
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1c065d cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=O8dm-XbEgrUGq90DOXoA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
based power monitoring and limiting capabilities for various power
domains including System, SoC, CPU clusters, GPU, and various other
subsystems for glymur.

Add the power-limits node so the qcom_spel driver can bind to it via
the qcom,glymur-spel compatible.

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

