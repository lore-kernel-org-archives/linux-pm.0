Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347688;
	b=oP7wqF8Om6NjtAcf9GcTVias4tskxv9j7lPRfM00wnc8iqhHxKB/XbsoYA9LJ8saoCVn
	 ZpRBoGDc41mtWvYwULGJQP754YoXUPDXOxalT8iblPcERk1qxnbAOwGQtzVFc97IutTKu
	 N5NPIMvFvMC0mlMKHV9Rnksyb2jOSRfxubRsM6zr5ac0HJ6U0yDstnrZXIRpaoZ3v6cJy
	 CaAzS2AYgcpJaTgi2fRq3Gjuko2p5fXPKBGVPMujfdQb3F2cTFckYuqRnD5sP411sgUJI
	 vKRuTQ8XyM3vNcKG9ccgizpwbwVKVqaRsaNJRC7UbrAIvaRdtNsIe9HcxZcvbj8GqSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347688;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=;
	b=c6KrUtEv1YWSYgheW785LquwSI2zvS3gdsj4tGJbAWygdL4PhdtH0Oxq5buhCCxWBsJH
	 4S+3XeCBS4uHU7wvAAemHWfmoP+fnUOUU1OMqbuczQhWIhoLrEIN0GTc6EcUIPp6q3Kc1
	 mVimn/kpILg5LeCJnDX3rUOfG8DsOnf3Sk8bK3+IxRm0HENIWe2oNeJIdUwZHQ1d5qbZ2
	 n9quA2RY9WSUlWPMoSRibKbPR3Ivslh83qVdxhpYlhqf7tQywWS0yV6Lu5KU02vVHkWsF
	 dSov7dKkNw7YXHtG+viGCiBQCAHAbPR03rIP4EDFUXt1cdteKFL8DsP2V58wT30qYMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BspAZDGS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gsleIXze;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD487606A33C
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 15:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD487606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BspAZDGS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gsleIXze
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD18Vs1238291
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 15:14:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=; b=BspAZDGSUYIJxU83
	QqL1h/J4yt2XF1RK+kNl+9rpnMvtAzAPuQJFxw02d5WJNKkeOMKnz78qoZM65PsC
	CX3N1d1sT0TyMKBOr0Iokk5PiWX3xiX8ENwd7PDpvFW8vIR4H3ipD00ehmvHVqbK
	VngGO//qi3iUOxgYwdyDFjbjoFm0BhTpgUcfjztu56h+Rtl9XY3gaTkb4zUedwEH
	OxdLRJprRHpJZDu3qxYYvCfBgYYDIFFzpaLDHeRHhQALHG0BONWLpr571wqGiyv8
	PTNyTxccsKfVyG5/37+QHMML/xL5DD5qKvlIxJTQZCtxYtQa9dJNuKJdrhJzafI/
	aUv0xA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mjk0p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 15:14:46 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f4dfa4b9d6so8190505ad.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 07:14:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347686; x=1797952486; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=;
        b=gsleIXzeP0M0BVdkL+Hf+iWirt3Ep7ZYQgmVTbTQtYvcOnmIU0PN7khSNblxpANYk3
         k4NtgzlsFA2hKN9xkUBoI/NNz6i8f3XyMYXlOGKoQLL6DWy6p/eJFUfxuUNLzwprkL2z
         myvcmw8BgA1sBCFex1PqHY5r0d8jEiDtIUTNqgJVJ8uImzQA/EZwVmbLkIyUFJgV5b1z
         pEfyKkoyAlQDcM9sbBJElUa9/sf9jS6kQVioQt7BWlCsRoov3AEqJSWTTozZes+Fy7pk
         VU8Ddz2DVwHeC9zoXbL4VAXF4AIeJFVaLvlXfqvqXIDkNf4Qxpd9MhdxH2uRPo3lIx0K
         gEJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347686; x=1797952486;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=;
        b=lfJzEFuaouDZzu0zLnZvBik/9KkCGogE3JjJMdJ3QvCrtxudGOeGNV+AnRBz03B/Tz
         OOK9/9VvkOAxSqV9FM1ehgY/avjjTMGyjj7sEh2ay2FbAfJZKALZ1Q+JX//IJ0ZIxvVm
         4hs956tSox/knf5oyb5pL36bmlOF8Wc5PRtByLacJzgwRneuCtQS/bBebq56shel1TUJ
         bV6jK94qVMevqRixOPS9wzA6mQNezD3VH/Ev9wOxX0NrLD7FrS6KswSHZQoPLuOdy+yi
         pe09CwJBJ+Ey0CnVAPJhuf5sE8FfOC9kVeO1hHFjxScqE3DFpbBI6MRtiGeG1fMoKrpR
         V6cw==
X-Forwarded-Encrypted: i=1; AL+hErH2lKphEqgscVsMs+amkqM31Tv61GBUPynHy0DNGBolVGTYUbIiEFDv+E8Z5A0Im1xaH5zokCu4cA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHSQpq66KiY6lfXkqaeqYLYAVb1YIb3DZJhITMmWe1cgFWE8PNx
	Z8mOcptEEUioV1n8wSO5yEoN74tqIvcH9RK9ogx8EMyA6gIMO+VAxs8ZZI+diYlzWHCBoN+537R
	fWfw/iAEHx5QCprE7KO8chcofHablgBclN3eZPY7Zb4dh3Z0kkBY3wZ+h3VgjkQ==
X-Gm-Gg: AZFdTZcdXGpGtEdrpClFq0b9QQrlGpN7in4NdZxo0DblZgsNpz7/RhSXm+5ZCfU1c9Z
	SB6rcVWym+A3B3JZ3XjaTmshFcTx8Mt3TUW14mVAEIZWx9hmHVaaEDI1+iPBwQYHABzkjyjlzKQ
	zCIm2FgjKa7F61Pe1wzj61B6IkIWMApq+W8RSlIUO70V1v5FMrM90DZJIMVd96K2vA4fho8wP+l
	HSeV7tRFxAhA5qjnchN1ur9Ohb+N18ifb7PLrjzaQv+ukNSMQwpiB0ODDFXJSQhmcM6lJfGyLF2
	k1mUmzG2cBz+eBHmgXv87x+Z21LrEin+NnF42t7nAXZMEsP6+ad3dwia+Qx4tIPTS5K9HhlG6A1
	/Pw5PywwfQbXLbmo2wPYsV9m4vSb/KZeHOCnYGVcoEnEiEufMFMF+xOSFDX6M91RHt1c4VemRdU
	kUMkVu/REB
X-Received: by 2002:a17:903:3888:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f5047cacccmr24306765ad.45.1797347685878;
        Tue, 15 Dec 2026 07:14:45 -0800 (PST)
X-Received: by 2002:a17:903:3888:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f5047cacccmr24306195ad.45.1797347685081;
        Tue, 15 Dec 2026 07:14:45 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm23329355ad.13.2026.12.15.07.14.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:14:44 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:43:59 +0530
Subject: [PATCH v6 3/3] arm64: dts: qcom: glymur: Add SPEL node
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
Message-Id: <20261215-qcom_spel_driver_upstream-v6-3-ba9d6842bd2c@oss.qualcomm.com>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
In-Reply-To: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797347664; l=1404;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=o5c6aNZGog/aO11+ekr9N4Xp3NVBr44m3ufnXA85N8w=;
 b=OYNYK1c05UiHU9jI7kfgV58H1wyhPF2yCJ4Ja5XYJinnXJI3ONPR7CFIaG4iVQey8J4mRZiRb
 ucVtEKE7he7CBlhnogIH5COqa50xoXfCykWbhxj4UXuPfgK8MiIufrl
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-GUID: -HnNuAQsGpucb7_mio9ynU3XEWzTo1YK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX4fEWcOR74Ckg
 lsNbj2YyxUF9lOsVUAILM7d6nw1kD6/s67FT/HEkfmmIG5sfXLg8LJQn4NDDqD3ouvFpCz2Ic4o
 yC1u1mJqJS1yKV8gOkvDVtGQEZh0p6duaVHVnc5tIJAihWTX1VPzbMUjxK8ZWXMcHiCXf8kcVa0
 ShmdXqMm/PvR5PtHSir1PfwMrWg/nIHhG5sSf+2GAlpEPBxXcSUoqxX7CNy32tS9YakwOWrJdVJ
 0s3STfuMFKPlgTK8pucYhp4SL2QJmi1vr15pFS1JmNGh5ExGa8nUG3Fo0iP/q4b17DRoEczKQqX
 O3OhBOVqaHkLz7BEm6YYbtvNgrv78m382ylMg/NCZ1StDJxDOdV6pqV0m14cOueTOGoW+/keCD3
 6IGydVj8kBdBIlNAreUqsv6yyB6HlmEvaxjH/Kse6p4CTiAXy8YEfBsObZh0PmIZjbmv78jvIMg
 TjHATQuOIMXcWV+P71A==
X-Proofpoint-ORIG-GUID: -HnNuAQsGpucb7_mio9ynU3XEWzTo1YK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXz+bY8ziGXK3M
 xQPf32gthTPt48YdHTK6GzWvkT7GpKfEi2LW3i2lajqdsGcMMWvZHDfs1ozKm9JvArr4CQoCo6A
 wBu+gpKJdM3MeogtNxgY4ONFhuLa0sk=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b215966 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=FqZ5f7u2PA-rt58npOUA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
based power monitoring and limiting capabilities for various power
domains including System, SoC, CPU clusters, GPU, and various other
subsystems for glymur.

Add the power-limits node so the qcom_spel driver can bind to it via
the qcom,glymur-spel compatible.

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # ThinkPad T14s Gen 7
Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com> # Asus ZenBook A16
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

