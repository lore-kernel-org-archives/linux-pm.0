Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104846;
	b=0Mms60crUJeIF8ONbuWXoQ8mlxHCnf9sr6KPMHyZzr4OU075m7q10kuoA2cjpi9A74JP
	 0xf9nualRbhxXpleuH9KVojPEcsAnJO14/EIP9xjs7Hlg32HQAe9qaPIsKUcoytOqjqXV
	 AwcMXT2ICH+5RuwFIGNxbaPPBpc6iFiqMhgIrZJ8jDY4xsjHj87cVTYknO8vNYoBQgWnI
	 8shgXzL/jDOFkX63uHARcUd1yLcTeD7oxmU/BLihJuaxxgGUOZpnG4T/35gBzEFBlSQT/
	 clyD2TA1Bacs6qvpDwYj71Nm6UEMQ1SES4docf+FPIYA9V08O222m/y7a7ZDJlc5Z1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e7M5skYD07cMz8116TSok1G6IIJNd2THAmTflPNBYto=;
	b=V3f87JZV/XE/GR3nj2hZ4HGGeyZY05qU2fg+aFHIPOqV/KU1xH1E51nF/alFv1YMWHmY
	 vk4szdo+7EXo5gSakeA8ameuJD2X73MRowSalWT+8oBf4UNXni8bfcFVtPoj+obcHjL6u
	 h/yUx/ThQ2RvGBr7G4Xh4zWciJ+feZnvX0hkzoRkPDXLbB48jmJV+UYZgUjMdX72QdSGx
	 bB3c2f10fOolGbIpzZNXapeeQl1QbJR3dGT1PIQ9ymOr+V5Lh9jDoJwUjtjq86jQA6PUD
	 qhVHU/SBJ0FMOvsV7NOxzXrRikZUk4m61Zn9JkwssbIp3LnkNsk1YY4QVOUhq2yXwRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrZHnonI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gZBK1Z/W";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A286D606A31A
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 06:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A286D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrZHnonI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gZBK1Z/W
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L1RN4080496
	for <linux-pm@vger.kernel.org>; Tue, 1 Dec 2026 06:00:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e7M5skYD07cMz8116TSok1G6IIJNd2THAmTflPNBYto=; b=VrZHnonILhOUnDAU
	B5gqYdtA9NMaLYJIDSJ5b3dPGB5/feRKtq1A7XSO1xqvZpkjK1TvEYz4z10i6eTU
	vcZehoM9OAXY0bgHXqJJkUbqbU7zdWgwwpXtPzgZ54OTSV+tRjUXJT7JAwAdaxi9
	2VJzfZDfx0piMf0laetdHfHd2b8nIYfxYayQobelDrXZ9fEEwK0Y/kdKhCAEdPIk
	uv4Rpk3ilkePXQK2NyHPaPMomnW33mydUk4pAlheHDmPmMafaNJYyY95Gp+RS2MP
	GkfifuS4/W5czr3EKfR7sIn2r+HrWudPnyzTE6eseAgBJivc+Dr/NpIyKp2M2YSr
	kPciGA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793ma2x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 06:00:44 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b97460a133so8805395b3a.3
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 22:00:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796104843; x=1796709643; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e7M5skYD07cMz8116TSok1G6IIJNd2THAmTflPNBYto=;
        b=gZBK1Z/WL7NXNZjIUV+dvYYCv9r2H2rCY1qX8pkneihF0CajiiTDrnPLhH77aKhWBt
         2Wk53TLHXnPTlGgao5yUQzgDX4SpiLSwcUfiFqYOWtzGugH2CIomkXF1DlzmQAnluPTf
         FtGij1uT9zY16wm7giWKFBhvWUvt5QDHrbClWQizybuSruA1mDGk3tHhjG6HVFl++7/J
         He64KxSUQxmVlZZOCLeiTqh2MDXDwN2iR1sZwtqEG1L2VLZUNS0uyupIwoWf4/w+dmlM
         EkReX4Aa18gPCsdS70u5GScm2xwo6Qp2WappIBHhytrug81wLxu49sCvJgRexa5zNeQR
         MScQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796104843; x=1796709643;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e7M5skYD07cMz8116TSok1G6IIJNd2THAmTflPNBYto=;
        b=f1ltkapRS3We4G31YclbvRRstpV8lc7GQx8GB+O3PXpKDYauOoOugQ05NrvzEtPBYV
         Flsz/HcZaaxtCr+mEqSSsNv8O9BS5wubjl674c8cAJH0PfQSM12puahCeKHrF0vMoLYt
         vrs1vUK319XtS1hCcOAs031bsTWtLzZIXTgfaU3Msh+buC8RnaUPFSCCqzQQlymUdN+s
         mxIFYr/FDN99XvoNl/tqnvUf1veYSeT4SpndREHuYC14aW62n65Q7/U+WkIX2gtrka5E
         xhYyRSQTJSMEo7jX/1inkaNFWCpVcbnHnPVwWGlaTig2GjW2VdA4XhYpUrStsy5nU+7z
         Y68Q==
X-Forwarded-Encrypted: i=1; AL+hErEzxuloZNd9IF533gudVtg/XTpBQYgMRJB/nxhFZqCMmzkHGP52byI4pGP9jXYq6LpqQ+WDuvBfgw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Yqp7Pp6L/oLzkWg5AEmMYR0CUihvK+5CW3Sk8kuSl2k+92OF8
	TdoYOOysG+QbFXbN2mo+sqPHySjRW7J+UM++mEfHkmsKR0GzLVEWuvm9Bv2+wKuKRn7S3QLgoID
	nN6YNYXy/f72XU7D5916UZ6QwOBNGmkEE0K3a/PvglLkH4E2gVegp/Q+wDdfz
X-Gm-Gg: AZFdTZeZ7kjVLla6xv1kh2vdBi4IY0V+wNHdDb9h8gGUdbTMnCqjxXKiraF6OPjRFpY
	ST0u6SFKcZe8KDZGNq5J4ZkdBqIjn9o4wrkH5+v1Ut5yrPuycKME7hc2cOXbGqhRytpVDja7CVu
	MTCflV1pc8kebtO0voPLNTJ4qA6+XLSdkSbrGtEezlDxcFQCystjiIr0yf39mywdyHptqHqmXwr
	9y8rprmHq3rPWMYSHOqVFZ5xPHvGtj1nuAuQKJCJZMFZugQtdSNjtmgu4Mq5z2VvB5m8kh+5Ih9
	s0gXL6Cewg/O2P8r4ATYkyPuNVmDM26AFrdFyTF3OS2+bCG88XnntXdxCDEwem7aTUws1WtE0hB
	Pqn3VHKWlnEbLTIQvUdwfF3gijDdefH5YR+T3lLnJodCC42wqnsYOBr9TWydLC+Ay+vVGZvuZx+
	khOAs=
X-Received: by 2002:a05:6a00:28cd:b0:8a0:1a6b:59fa with SMTP id d2e1a72fcca58-8c87cc4319emr31588984b3a.37.1796104843510;
        Mon, 30 Nov 2026 22:00:43 -0800 (PST)
X-Received: by 2002:a05:6a00:28cd:b0:8a0:1a6b:59fa with SMTP id d2e1a72fcca58-8c87cc4319emr31588924b3a.37.1796104842770;
        Mon, 30 Nov 2026 22:00:42 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d329855224sm7332305b3a.38.2026.11.30.22.00.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:00:42 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 11:30:12 +0530
Subject: [PATCH v2 1/3] dt-bindings: soc: qcom: pmic-glink: Document
 battmgr-interfaces property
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
Message-Id: <20261201-add_dc_in_support-v2-1-ce0714828365@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796104833; l=2418;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=YZC0vL1Q4ppb4/rfqu6hz+gWaDgVBmTzRmhutv0ISdw=;
 b=PjCxPFxJsXE7XhAkCOAz8J1jkRef9OYJG9HSLQJtt3zBfUHX3oM8DPxm0jrtHK9aoc/uWa5tQ
 Dw1e4mCkR4RDdTdw5X647V/JztzVYLUwlumaYvAMKQzUUn+ju8QA7ek
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMyBTYWx0ZWRfX6hOuJayFBCsI
 FKNSvJ0SQG9jApCanzWJANLVi8GwBPMN7nlkiwyoDerj5D7QxQOKye5PgDL9B/1wHVV6GtKnZgJ
 lbK20V760GQeFvwj7aaEOOAvXkf2C9A=
X-Proofpoint-ORIG-GUID: rfwK6_I4KItyFtY9WwRNoLpod8AYk3xu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMyBTYWx0ZWRfX3zdQgrMc0o+k
 M16D7tboNkBRSI2ZsdtZVqT7DXm0rZo5EVwpnVhumYJQhgPUgTV4ODFNVp34eU8azPJI/Xcx4t1
 n/axwa0V7jjTXNudLe5FRQ1WOth2fWNpetWtsG7B4gC42dSTyLTznahWfZuzawKOyAjgnNLoaDo
 aDmSU7/zS7VmizMsGKiistXVjryBTVC2KiSI0GklnvSeqlEE9XH+pFRIfr+TDqPcwiniriCK3UN
 PMQcEuGfRlrJ8hoF6TwWRDyzgGRpDyOwgRLxssbDJZdRmyvDGqT5aMH6fbH81Z/Jd72bLc4PnR2
 5SWSYzf5V9HF1xgaU2W1tNLFdTrpdr/C7Ar6w13KcqeXy2vfb8jh3sKbQ2y7zlQj+OGQUYiRe6d
 RVDxDBNJ+yz3CvZTm38BEt6er/Jh1EbXhxL2dp0agluBZIXaoeAk1CmYStZfnMQ/5DmAkaNP9mh
 B5Osm/45C7ADWdD4aHA==
X-Proofpoint-GUID: rfwK6_I4KItyFtY9WwRNoLpod8AYk3xu
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0e628c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=9grmcbCntpHDHzH5FGEA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1011 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010023

Document the "qcom,battmgr-interfaces" device tree property for the
PMIC Glink battery manager node.

This optional string-list property names the power-supply interfaces
(ac, battery, usb, wireless) that are actually implemented on a given
board. The pmic-glink firmware is generic across qcs6490-rb3gen2-based
targets and exposes all four interfaces regardless of what hardware is
actually present, so boards need a way to describe their own
configuration. When the property is absent, all four interfaces are
registered, preserving existing behaviour.

This replaces the narrower "qcom,batteryless" property: a board with
no battery and no wireless charging hardware, powered from a 12V DC
adapter, can now list only "ac" instead of relying on a MAINS-vs-BATTERY
boolean.

Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
---
 .../bindings/soc/qcom/qcom,pmic-glink.yaml          | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
index 8ca057c4e3e6..4204df0fa4fc 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
@@ -80,6 +80,27 @@ properties:
       - const: charge_limit_end
       - const: charge_limit_delta
 
+  qcom,battmgr-interfaces:
+    $ref: /schemas/types.yaml#/definitions/string-array
+    minItems: 1
+    maxItems: 4
+    items:
+      enum:
+        - ac
+        - battery
+        - usb
+        - wireless
+    description:
+      List of the power-supply interfaces that are actually implemented on
+      this board and should be registered by the battery manager driver.
+      When absent, all interfaces (ac, battery, usb, wireless) are
+      registered, matching the firmware's generic default. This is intended
+      for boards where the pmic-glink firmware exposes interfaces that have
+      no corresponding hardware (e.g. a 12V DC-adapter desktop board with no
+      battery or wireless charging coil), which would otherwise cause
+      userspace to see bogus power supplies and, in the battery case,
+      incorrectly trigger battery power-saving behavior.
+
 patternProperties:
   '^connector@\d$':
     $ref: /schemas/connector/usb-connector.yaml#

-- 
2.34.1

