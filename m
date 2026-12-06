Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796558210;
	b=EL2ne/S3YT6fiCvpuRHYPMgKuzUyVD0NwsEfXMfB1Axvj2qj6F2SmvwF1Spm8x0BOmka
	 8Lvyq30sDJVCH1vps9axk5V8i6d9ZNxBW6fT0b5ul8VluOUNgjlsVkflCoVs49o/5Sbx/
	 306DxyVinDnZ5RB7nrrnyvRXpTMnXi+mDn30+wOPhHDvjVQ2ZjUOdGmbWiTqBSlE7YSRF
	 Xz+7Mcf+dPN6Yt7lAm0B5FrAYckW3ENcu4NuPdXzaMT3WlkcyAfbuXgRjOuIq0slVySBL
	 oW4+ZFfzL1s5g/V4KZxWbr7KWM44B3neOtebzWX274JyJvs0JDczIltpHwNI5uZ9qbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558210;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aF2APCIlPLZhd7d3Hg3XMscVyyHIp5TgG3TjUFBIUng=;
	b=E3pH3uf4tHKTBXWW64nxb5RV3140oc8xKpBYyKvkW+eeOTHRXBJx/4Fdg+G2sSTwiLeq
	 43XCoSlncBnLViEp50fqj2w9Zh9kSmoOwXpb44QHf7f3X9WbuijiUX7c6SbCJsdXNQoFH
	 OpDDNA4Fj8kF6wvxafV2qOy3CftneVID7S5Ln6aq+jYQqqH6LCpTY24Xxxx/Hw52Nddvx
	 ijOfanrxov36qnNnbd5DBcWKRlIHxKBErqBx6VddOLVDZOiOL3cg+1H4S5uMy3fUGs6/t
	 jIacC1/UGHxVor04yW2Pzq01xxx1XnLzTrbCTYMIWvH2Dkd30Z9i1XId6khrOqBMGKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ixkv9bkf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Fr0d+CT/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC78606A339
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 11:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC78606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ixkv9bkf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fr0d+CT/
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AKrIX251677
	for <linux-pm@vger.kernel.org>; Sun, 6 Dec 2026 11:56:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=aF2APCIlPLZhd7d3Hg3XMs
	cVyyHIp5TgG3TjUFBIUng=; b=Ixkv9bkfz8vzGSRfcLyHKgxoNIWpYtB1/FLEUC
	NHPrzD2a4sCNU7Nli/wToe6nKfViWwDXAo7HpL1ww8qJk6mCK81u5UoeFcKUc3P4
	MnMqHiw4FCZZcSJTRiWsI+dHr7ZidzVlW7zAO4ZU4o047kul85BBOHKyCDGQ2TS9
	D1ONQOZ8QAbf3bHbvAVBIT0hMUyYc6dziPQMbFVkKfNLZrHB1lTVSrhG8UOinguu
	DQ1ILNQlTCAXYp/OWI0ZF1WJQFJh/I9Uxsg/KMp7I9uzDMandjFMiD5eWu9lPtUx
	J1lvnaLMHP2pJshb0MFCaW+k/u8ZAXlBcsAZ7W1ldzPdapxQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk53ef5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 11:56:43 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so5265026eec.1
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 03:56:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796558203; x=1797163003; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aF2APCIlPLZhd7d3Hg3XMscVyyHIp5TgG3TjUFBIUng=;
        b=Fr0d+CT/4/sGHaM97TaUO41muUTo3fS4m2cNn+v0KD9qOR+tbehGDAcv8jXRVzYpWC
         tn3siFQAUxKZs6QwTopWIsZOg6fh/eR/Xf5oSRh4eGOdF6dnvMwzpQI5lNVmIG3R4kXa
         pe3z1LY1n46nIxDn7FXDydkik0pXSjQnEfGjVRa4oxE4vRXKMM34Osa/OCrBaxpZO3j4
         7FBGcGqL4ILMe/IVf6Wx1+9LFissllIMrq7oH20MIJUJjLL8Kdfo4F7qOJctIGuRkQJy
         1Ws1J2gCM9Kq42z5XcyVB+q7RUBl2uKHT6CNM55yrqKTan87E+URISppxvS4c+pfu/ag
         4m0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558203; x=1797163003;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aF2APCIlPLZhd7d3Hg3XMscVyyHIp5TgG3TjUFBIUng=;
        b=PlV9+okit9sMI+Wc/Tku6sinswAMtedYuYP7mStPahTwCrPpsv1K16ySZYAiQ/9Afp
         6O6Cday8NyBqv07xBch455L/ZRoycHljmaSbh/q5lmt3kjFQ/dA0f+JQzE9bm6buFFa0
         /Zx95yCzyLQJ/rBWliWTCCVf9X4GgkK6jK8OTKlnN6Us8sLF2yKaH4IBFJ6zfSXt30zF
         FUvarbBraL+ALTkoDHmgsiPmtEEno2etraZZUB0XTENB4a6XMMLLO2k2EYGvh6qsuYmq
         az/q1+qgadzRzmmGeGXIT0yH7ZxchowtSxIzoEb2nVTo28YZIlBx+NBxy6EyTUHrUA7U
         IiqA==
X-Forwarded-Encrypted: i=1; AL+hErEPj7AeSMcuiR7qJjIEQHFMd0lZ0AgECGjuhACdXtC+XeL+plDUH5qUg8ouf+cHzN0w4J4XwXIAUw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHCB6mUsIqMNVkkWGR6d1ZkpBmQeTz7s6/yXf3VkUQj8BvUPlKw
	gZKLgmJsmT2x7SHUfSeifJz4bIsMJ8OhyttSxWyeQDkn6k2PlZCjerpMbGtpUK6+4IF22GbCTJL
	PSBH+AjXiqNLYufUU3EBHSXnHZ5YsQOa5AMlyVndUPwAkPQWRzSLr82YcmbZxnw==
X-Gm-Gg: AZFdTZcTZJdZHAazvGKmFNwHAzB6KT8DjKMWFRDSHPfqrAFGeDuKIv73NpgHDtS0vcZ
	3LwGHabeuhzXEtamy2xcKc/BsHtWiBWEqubQm5GmAvxn8Uu47ty4Sr3CqFgSTtS+ly2e/0gTR1y
	Fjq4j9iS3q8cqghKPLVpLJWGUk387L6AtWZPv3pTcByWgjXcyfjHWw2K6jfOgW2oyCx5tAo5fR1
	Fyt6lHttgT9G1mB2xwyTLh8Vz0GvSUR0WmlbwHQOWxz28QFvmz69skOo+8+Vx8bU3t1HUJ9fORR
	IFPOSyHIWOQRlektwOL9daPihoJ6vlA2u4KTvO0lduV+WGKwwnmMnAocFLLkPfrjV7O/nPVtgjK
	kqZuDtz7cl0mxnzo7QkhD8QBOoQwaIWY4WFIDv7GO68wt1hp1CYbyx7kqFiDR1oLW/M9aGZJogV
	vyRWoNui6X
X-Received: by 2002:a05:693c:42d9:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-387521cb325mr7560633eec.29.1796558202473;
        Sun, 06 Dec 2026 03:56:42 -0800 (PST)
X-Received: by 2002:a05:693c:42d9:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-387521cb325mr7560609eec.29.1796558201859;
        Sun, 06 Dec 2026 03:56:41 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm30568621eec.26.2026.12.06.03.56.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:56:41 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Subject: [PATCH v4 0/3] Add Qualcomm SPEL powercap driver
Date: Sun, 06 Dec 2026 17:26:28 +0530
Message-Id: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAG1NFWsC/33QTWrDMBAF4KsErasw+k+y6j1KMLI8bgRxbEu2S
 Am+eyduIZvWm4E3MN/Ae7CMKWJmp92DJSwxx/5GQb/tWLj42yfy2FBmEqQVEiwfQ99VecBr1aR
 YMFXzkKeEvuPeOC1CjVr5wOh+SNjG+2p/nClfYp769LW+KuK5XVUw4rihFsGBO6OMbUTt2qN+7
 3Pej7O/0km3p8GeeJEv0ErYAiWBXiHag3JBHNp/QPUCHcgtUBGolW4MtBBMDX+Ay08fCceZKp5
 +S1mWby4txfuAAQAA
X-Change-ID: 20261206-qcom_spel_driver_upstream-a5741cbe43ac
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796558197; l=4769;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=pLB3fsqQXlncfooga/jUFEq/uobFEbkQotngGjIBtmU=;
 b=1oAucQD6jdCKwPOmIrkvTQfYolLwJuj5VLmbOExNCiYu+AvvS1ubtIUpZ0EPVyAWh+61BY6PH
 EnsnF8TShqnD4PhxnjTIdTSPFBGf42JyfzkijZvOeSMTDy0Pfqx2sm3
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfX2DqN7BIVKjlv
 N4HydyIg5Cbfe9CP7KiMeUWwPvCjAgsM6bku4h/pEFTRJTMYCQqoSg2JuyY71XTrHyhTopBMg0+
 pWE8C3+JIgUFdwUwEOpS4OAogxspRZ8=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b154d7b cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=X3RfnlOM2QK4a3oh3tUA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: 9BanA71RxRy7NoSsA1biz756umbOFE4r
X-Proofpoint-ORIG-GUID: 9BanA71RxRy7NoSsA1biz756umbOFE4r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfX/vlLosTmLE1g
 M3trF0c2FUs52sae2wo1JtaoPNqII/h89m7Vim+Ey9GUiPryHij4I/bNRoJIuz22jcYTzcJcoVa
 i7S2enZ/2XoEDrpNId6r2gu+ZyMbmq9DboStuBHKf0Nu8FHvnGrNhZyemo0fwZFxcDLi7uCnH6f
 /oYq8ymXcjhtx1pzmNdP3RgJxCMmJdW/C7AVdC5Y3PfckWFbPbHeBKNjPR4CypRS40BbKeCBwt9
 dPuCsedtcZavDjuywIko2N3FBpNJ+FbsduRzVpz9JU5ySjszoWw14MCxR1wiYgAd/H5LooJ4c0l
 gCtIYRavwnkWeRKujn7MBZRiO3n8NupAmvKBUKpCYuJ1pUqJXlnp5fleJoTPrJbjGgIZlWaNyN+
 EKYYFiJLWtwCH0b9v0uhNVY6R2hu8ku8XGrWh7kGTirxRsETn+Ny5YYST2oZu/3L/XJ3QCzoGPl
 U17e757A39r/AfZNo+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060038

This patch series introduces support for Qualcomm's SPEL (SoC Power
and Electrical Limits) hardware, which provides power monitoring and
limiting capabilities for various power domains in Qualcomm SoCs.

The SPEL hardware enables:
- Real-time energy consumption monitoring across multiple power domains
- Hardware-enforced power limits with configurable time windows
- Support for up to 4 power limits (PL1-PL4) per domain
- Hierarchical power domain organization (SYS -> SOC -> subsystems)

The driver integrates with the Linux powercap framework, exposing SPEL
capabilities through standard sysfs interfaces. This allows userspace
applications and thermal management daemons to monitor energy consumption
and configure power limits for optimal power/performance balance.

This series is based on top of the powercap hierarchy patchset [1], which
is already part of linux-next.

[1] https://lore.kernel.org/all/cover.1793666444.git.daniel.lezcano@oss.qualcomm.com

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
---
Changes in v4:
- Reworked the driver onto that generic powercap hierarchy API.(Daniel)
- Single self-contained qcom,glymur-spel.yaml moved to Documentation/devicetree/bindings/soc/qcom/
  and dropped the separate power-limit-controller.yaml and the power/limits/ path.
- Moved the driver file under powercap/qcom path and added MAINTAINERS update.(Daniel)
- Added hibernation support: spel_domain_pm_freeze()/spel_domain_pm_restore() snapshot and
  replay per-domain power limits, time windows, and cumulative energy across a hibernation cycle.
- Fixed two use-after-free bugs: dangling released pointer in spel_create_zone()/spel_probe()
  after successful registration, plus a u64 overflow in spel_unit_xlate()'s unit conversion (Sashiko).
- Addressed v3 other review feedback from Daniel/Krzysztof/Konrad/Sashiko/Uwe.
- Preserved fractional unit precision.(Daniel)
- Updated glymur powercap hierarchy nodes and removed usb* nodes.
- Link to v3: https://lore.kernel.org/r/20260702-qcom_spel_driver_upstream-v3-0-434d50f0c5b0@oss.qualcomm.com

Changes in v3:
- Created common power-limit-controller schema under power/limits and described
  power-limit-controller device common capabilities.(Krzysztof)
- Created SoC-specific qcom,glymur-spel.yaml file instead of generic one and updated
  description and commit.(Krzysztof)
- Used FIELD_MODIFY() macro at different places.(Konrad)
- Updated glymur specific domain info table.(Konrad)
- Updated all for-loops iterator declaration to C99 style.(Konrad)
- Fixed use-after-free bugs.(Sashiko)
- Corrected time_unit documention to reflect the logic.(Sashiko)
- Link to v2: https://lore.kernel.org/r/20260620-qcom_spel_driver_upstream-v2-0-a3ee6837c18f@oss.qualcomm.com

Changes in v2:
- Fixed DT issues: corrected unit-address mismatch and made compatible
  platform-specific.(Konrad/Krzysztof)
- Cleaned up bitfield handling: switched to GENMASK, FIELD_* macros.(Konrad)
- Converted hex values to lowercase and simplified array definitions.(Konrad)
- used devm_platform_ioremap_resource_byname().(Konrad)
- Refactored data structures: merged domain data into spel_domain_info
  and removed hardcoded limits using ARRAY_SIZE().(Daniel)
- Added bounds checks (TIME_WINDOW_MAX) and fixed time window RMW
  handling (preserving reserved bits + firmware notify).(Sashiko)
- Resolved use-after-free, replaced allocation strategy, and
  added proper cleanup in .release().(Sashiko)
- Updated time window calculation logic.
- Removed cyclic dependency, improved validation logic, and aligned
  naming consistency.(Daniel)
- Link to v1: https://lore.kernel.org/r/20260519-qcom_spel_driver_upstream-v1-0-75356d1b7f94@oss.qualcomm.com

---
Manaf Meethalavalappu Pallikunhi (3):
      dt-bindings: soc: qcom: Describe Qualcomm SPEL hardware
      powercap: qcom: Add SPEL powercap driver
      arm64: dts: qcom: glymur: Enable SPEL powercap driver

 .../bindings/soc/qcom/qcom,glymur-spel.yaml        |  63 ++
 MAINTAINERS                                        |  13 +
 arch/arm64/boot/dts/qcom/glymur.dtsi               |  10 +
 drivers/powercap/Kconfig                           |   3 +
 drivers/powercap/Makefile                          |   1 +
 drivers/powercap/qcom/Kconfig                      |  13 +
 drivers/powercap/qcom/Makefile                     |   2 +
 drivers/powercap/qcom/spel.c                       | 949 +++++++++++++++++++++
 8 files changed, 1054 insertions(+)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-qcom_spel_driver_upstream-a5741cbe43ac

Best regards,
-- 
Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>

