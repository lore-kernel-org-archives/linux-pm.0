Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709891;
	b=DRovopJfnszZDh7EmMs/ebVG9VKkvXk1S2eej5yb9PhF+XUxlYanQe7IZHDsf3goRux5
	 jRBZINg1RJsNmfrmW3Kg1gzv2ey8C3I3ja9XZmIsDcCk6BtznaBokQZBwsRhqhzg7iVlC
	 vQFNcs1B04HZtdhgq5bijQB/o4Uma15Rab10TU3/KEk6uXHJpg5zA+BMBAmarMCPIDprX
	 Q58Z+EvztE0NVQka8RuCzPAvMstmD23FwVTTR+sqnCdU0FSqtXgGjldMSHLkevv8gpCvJ
	 TSjezLobaKm30D+J1FUryekH4H3xB1V+Lnd/5MuHMXsM0LtUlBaFhHiZ9Vqr/QKGiSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709891;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8rKzf/sNFFOoKw4yZFuFDP5PJALgfnSLoZKflDNx7fA=;
	b=qyu3UtT2gUK3ecNDIuzAdFMWS47f+iqkrcytSiu0gwuH71R8XbBzYspO2uzwpsYp9u/O
	 ZHLYGFXe87SU22r2tGBK1aPvrdo33STlnmYaCzLukNcEmGOxOTXUAw2Na06ve1CBEfAPi
	 d3U++x5IdK3kxY92RiEbMnP3hIALlccEYkbvK1qyXcWTTjZTWHzIHwoES9mzpiXl8KrJz
	 P92VC+onjSmCuBQYMmCd1U9d7ugHhd1oeHvop7gtZnelp0vTVJTGcEqkssc71JFvtHQRH
	 8ka3ci85Sbk2AxiCNfajyfDkc+ws3P3tuQu/FvvlkQtV7vVDEnRTkEkANzkGDeblhUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e5KpUb3u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hogUNA04;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B507606A685
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B507606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e5KpUb3u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hogUNA04
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VBYB3302328
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8rKzf/sNFFOoKw4yZFuFDP5PJALgfnSLoZKflDNx7fA=; b=e5KpUb3u/VG3A33n
	u99PEE7cxL01BmLmpr11beWa3eGYyqlcc/NaqNo1iQWCt664yUi8N8C42msNEwSP
	RgjRGNkMeoaFQeVwNwKzgMw6kS+oRMB8kPDa/uUtCq7JSSvPU5AC+atrdIPDyK5v
	9TOEApNQyThH7qaXurR6Ly8oSm7aJZrMjmVNeSFT+dHcr+LdmxOFvvt86R8XOhGn
	SZO/Rzz8Doin9RoHbKx5QhS1RermwYb2gZoAqT6vVqh6JYU2VcE3/snaeJOZ+u11
	Xu7JK8vNtygr7riK45WXEgDW0aTbffqSvV5mcTPAiXGNdcadgdGBdT3/1rK63SPl
	oYaXTg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawn2ku-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:10 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc38e4292aso3749011a91.3
        for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 01:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709889; x=1799314689; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8rKzf/sNFFOoKw4yZFuFDP5PJALgfnSLoZKflDNx7fA=;
        b=hogUNA04h4ay3fMAScCZqoYwLkgHSvYLGo5Z2X3ROOz5tIKQ87iZKHDQkU+lQRyG8C
         yJjMfDj4VBLBtHlT0xAQYyJckocUZXR9VwxZaEXoJFQN48lyx2URTkPSPgdNdm+a7SMU
         3IznpSXV9rpcIgmTP65NuByvwkKTFHiU2TqfLqzzA4l4fJUuBXRPpysUV9LK2aE4FFlH
         +sMKIaH+x29aGQLv5tRYlLd2ijHgMSnZjUqDGR6KHT0LOEmD/1zuDseRJNv+1rxrX3iH
         m8mKPFhmD0OBe+sg8xdPKiKV6ul3S4dE4Akx5HV9F0eZGSEiVv/W3ug/oBCkoY94Uack
         NtHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709889; x=1799314689;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8rKzf/sNFFOoKw4yZFuFDP5PJALgfnSLoZKflDNx7fA=;
        b=LNo/ooglOUsG4BRnmnCi6Fnv3rjY/G49qI4WOeQOHZCjt225SZKpatWol8v/vMA0nG
         J/6VjSoJ5BplqkebcMuNPijdRfrUeRYgfjS7ZhR9hcf9npLK2pEWh3JEpBuJbyGObTVW
         7tVYEpeA8HwJ5e72vT1bOYzJklMwGevV8GGPSMw/BHMisE2PorhD2eWWY5zkQn/wvGj3
         m8hYi5BmWnEX3s1ZiWMfyY10cHZoQ+VqozcGg1IdlZjZkjSBsFLHguzlDl+xlgnrCQYj
         fJuwE3OGc47pn8HpEWe5JOSzeXrXUEsvsJbNXboyrA0Kkn8ajmFBF/zeB8bGAB1ts5f7
         F8Bw==
X-Forwarded-Encrypted: i=1; AL+hErFpgn49oIijbnU7hq1HcsUpUTwcE0OqIYLGh+78j6ct4crHUyxwlGdFvkcapl1sjcULTMih2fjCKA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHcvvJSxvLsPNFwQC/FHfB9q0cNBOZepK1Kpc43JL2sK8VECVm+
	UgNMDvNo+AWN/vCrJebWo0rz4VSY7PXuXIupvZ19BZm37Zz3sUqA51ZbRa/eTo/YESOjCm2NHcp
	/qludm418q48T+f62ASS7+SlFruQ817f8/3C2NnFdo7P2CP6xBBluQOAZk7Cq7w==
X-Gm-Gg: AZFdTZc0Sj47pdRsxYfb1kwZvZMgYfkdn6CpxfsZDrT6wrNF6exRQQ65HuMKiFOCK7t
	W7nwnQkoap3zya+3oSGI0TKp3gzsaQ5w1LzvWZVbYocgRQNr8K4b6iu5HBpgOsPjKoQjquecVUL
	D4f1n8DROUqVjl0BSpmhOgqPlcqGFGg7BV3+hTc7pZAKghiP9J4/5r7iqcFHDev/9ytTtHfk17+
	5m9Hx6Ph+p+XCwlBWqgWMd0r1Jz+0wz8VViNRy+o6s78UmJKzfb8CsIFb9isskuIPmOnABdxGfS
	/7pwIq3hIFRZYEZsOOMbxOaU1CsLKAC8CEbOnMx9cQh/xsIUOaT/ihE6+bN3GgcuJ8Qyy6ufPoi
	PopRPDOeVBA+Lio8tazaYev/NiQj17L8k1PE58D/J2WbbZjPQShpzMkbjS8jmkdy2fSwJZ2+7if
	LfYws=
X-Received: by 2002:a17:90b:39cf:b0:3bb:9f9e:5f43 with SMTP id 98e67ed59e1d1-3bbbb8dabd3mr23841867a91.48.1798709889112;
        Thu, 31 Dec 2026 01:38:09 -0800 (PST)
X-Received: by 2002:a17:90b:39cf:b0:3bb:9f9e:5f43 with SMTP id 98e67ed59e1d1-3bbbb8dabd3mr23841848a91.48.1798709888593;
        Thu, 31 Dec 2026 01:38:08 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:38:08 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:31 +0530
Subject: [PATCH v3 01/10] dt-bindings: iio: adc: Add "qcom,adc5-gen4"
 property for ADC channels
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
Message-Id: <20261231-pmic5_gen4_adc-v3-1-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
In-Reply-To: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=1970;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=nWcoP+qtuw2y4CmdS0tx7PjYdiObDAK+Vv7CEUVf6Iw=;
 b=wTrgTdakKxLXI6PlgL52x0m9WNH2Gf3wec0GL/VAo0m0os3VJockAH617gAnzuMl4GKi+XVJb
 /nu5ElyGgY8ApF1cbyUm/xXt5Bln016RHXreqVW+Vesbl9wtVeFP3Xw
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: M_zdmM54CC_tQmPdOTTx_ltkvWFunW-I
X-Proofpoint-ORIG-GUID: M_zdmM54CC_tQmPdOTTx_ltkvWFunW-I
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfXxrnr2l5uxtik
 ZJuzQ80dWOre+VYstyxOXBM2K0NTKQp6S/M5nA1fjeHw/R1OxsjGonvg3+CMR7JssZRGn2aVeku
 soH9/9l8rXaW+TNMAn6nQE+aIKHtEKo=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b362282 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=AKg146UrkyRmMzRSXpsA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX5uyltbAsrUso
 9jwEV/oPfBj5BTJ/Pyx/u9qrnmy9ss1Qp495c3I3cxvGWxqcxVGxu3PVvqqQfqcTY+XQtSsqkZQ
 XFV4H9VVI3KIPtgT+fAcE7zRpNucJzsTjJXF1IpvtdCzxmpskRbJzzaMuI9P9bcufazHNGJOODK
 BatE7Ee3JtMVOwVssoGOrumCd9X++I7fDO2+0MgoQoDWGyhEjFWFobSnQzu0DFcgIsmqL3+XOzH
 fKLzSvtor24lsnDSVGhW6uLM4XTN7HRR0lljOBwyhPRQ3LfmFJcqa1MPuRa+q6BYh0TDYrhYtfE
 WLfVLuIyJsTpBQC2N9YzPbVM/p5W0sogxYSo5aFCAJuy2/RWHmi9JFZjmiGAIPVmeM2fCCpT72R
 tg+Ni+a+1bHrw9MCTdLIA8jw/ynC2p0bZ/RoeJJqZSXYZpjoDIqqC/b8yiQ8PF0tk5u1Z7F8s2G
 1SIX7IKAjIdtuE6tapQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310038

PMIC5 Gen4 ADC is similar to PMIC5 Gen3 ADC, with several changes made for
improved performance, mostly at the hardware level. The main differences
are increased ratiometric conversion resolution (from 14 bits to 16 bits)
and increased bit field width for PMIC SID (to allow communication with an
increased number of PMICs, supported on latest SoCs).

In the Gen3 ADC topology, the ADC peripheral on the master PMIC
communicates with ADCs on other PMICs. It is possible that some of these
other PMICs have ADCs of a different generation and may need to be handled
differently (for example, on SM8750, PMK8550 is the master PMIC with Gen3
ADC peripheral and it communicates with PMIH0108, which has Gen4 ADC).
Add the "qcom,adc5-gen4" ADC channel property to indicate that a channel
is of type Gen4 ADC.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 .../devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml         | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
index 149f4af8f4b8..baa1e5d76e1f 100644
--- a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
@@ -83,6 +83,15 @@ patternProperties:
           This property indicates ADC_TM monitoring is done on this channel.
         type: boolean
 
+      qcom,adc5-gen4:
+        description:
+          Indicates channel is of type ADC5 Gen4. This is needed in cases where
+          the master PMIC has a Gen3 ADC peripheral, but some of the other PMICs
+          it communicates with have Gen4 ADC peripherals, so channels of those
+          PMICs need to be marked as Gen4 to ensure their conversions are
+          handled correctly.
+        type: boolean
+
 required:
   - compatible
   - reg

-- 
2.43.0

