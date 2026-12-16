Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427878;
	b=DvvT63WL9tPLG6ygb50Mip+EIKuqz6SLkdHAatqz6TUI/yAVZPNgVEQIZ5pwL/prNk/S
	 35YRv9LRYvytYGEuPoPMfJmaiUK84c+8yHZyB4iBL7JkGuB/AvyX5Lh7WoUW0bH6DxPDZ
	 uvzVOnFLwp5OZ+nA0myilpyYPAHz/SBDC9qRKG6r6XnnxZcGZ2BrJ6TKuJeqbyN1za9cd
	 Kerzt6CQ0FUN7PGiJNQwL3WFakRSZfY354shSjLi7ota69Z1/DjaHIlqFxswb6aMNNPr3
	 dNUa6SsH4Dg18VEM2HR+LVq/lujVrI+iOAkSppfcEIzs+6CU/0G7oKWKBczwbQHb8Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427878;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=;
	b=Gv8u7EB0sJ9behIAOq7NcXgQDlRnbiuLbT3kAeYGZNs1UkUoG7afV7sHUeEmyJMQaO1l
	 /mXvTY//brF84wfrBQViEbhiaw7lP955i+y1hqyUioqWLXQ+EthsafNag9ahjT93IzWAR
	 r9u5XuvNxiprOG616Dg78iba/6ElxRkAT6e2PylADXeIpCAGam2To5nTgXGG5nhjB/SU7
	 rjZHFuPfDQY2XcM7AXfdsSbAnzvfPKUIS2AGmTjlwlqMioSKwOzK8f4KByT/Q/yxWzEfE
	 15x1GGSlMiUeKrXeZNgu1F2zVEtUDueKXTwTX4TkupBMUm3giMeJFULxbrn3E/bp5xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ak+OSynf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SvhTaKIh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B129D606A337
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 13:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B129D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ak+OSynf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SvhTaKIh
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbG6a258823
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 13:31:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=; b=ak+OSynfsgr4UQCb
	+u7wdkadriXQQGHR7hT+fn3AKUZkr+05QdAKu93kOEPadDKKGPCAi/yXn8NLBo/k
	cH7VaL/KnC57dyjG1M8O3l/sx04kYoMs/W1rPxGy5Hef4F9s9RCXqQ+P4dV+PUVk
	Rz6Cq+vTAImevlr/ehEgOyQi79ICIL3D4nmCeRbVfibB379iPiFpgSPBqT2Bn9DN
	bVv37T+gwSwFgC2M6blklFAOorMEgy+GTYhqXxOxOZL8d7tJVNOvm71eaknnDPx1
	r52UZYw/xS2huZ1oIhy2pypNKAnPnRrSeiqPil14CJmMflCho/TR8WaZqAZu062Y
	8SkEOA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gxtd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 13:31:15 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1948299a91.1
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 05:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797427874; x=1798032674; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=;
        b=SvhTaKIhQnwitAZIoxZRVawuZ4CTTvNbwL5mU4PK2f7pUzekjs5gGFG/ilR3wPK6EP
         c5Bz3G2hr7dml3YCHWEpkh6oF9Hhs10xr7pPp7tm+JePKct1H/8XW8+zxN5i3AX0AraO
         xC+AxlRGg2o1igfyjb/AzESJl5w1Th6PJFQjTBP2MQdylB53Q+l6iHrgHdyGlAMKUuwb
         8XdbHUY3mZItzZ69WyvnqTlWzUCRCa1qNn3Sw7RPlhS55Z5tdv41jmPoSITgKm4O0JWi
         PFAX0v3wGzjFL1jTmXhFYbSb54uq64BADxDZhYd1xVioMWF3OoqlbJf6ucnu0AX4tNWG
         fD1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427874; x=1798032674;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=;
        b=Xc2JqzoOUcmbT9Lp7yt+KumBuWUfkcmCvS2ZvqpVrgO1sD/7v2ITSEHQmuwvsyVjf/
         L6BTbi34MJf4kWy5BDYNC/wN6ZyrBSh+4+0Mt+TIUJn4h7pW7/t5ogiO4G+y4k3uRwv6
         1uNg9ab6g6CZyIEPaqclEEOn4y6xJSysNbHlYn7rXx6+EOnlhSuFToIcKnvhwR1kAPid
         IC6jqdsK+3EE1Lcg8isbz+lZQAI5AvygnsZ6LHPVLmhcG5/IFJxAnB1QIoU2N3JOpl5o
         ikCuFWAqLJMIYLIgB3B9Zx11p+H3OHjFreriDPD8xZKSLK2la6pzrjjboOXT6TsuV06+
         NMdA==
X-Forwarded-Encrypted: i=1; AL+hErFAJGfi+FtvaXuCwCpPKzR0g0jyNkltRHjcovUgIyhR7mx5RNwGWYDTswnU6tv/ZbtXtFR6SG0nWg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGwQxk3coDFjVqymgIWfxzADLTpG0Gm9W41gOTfKG5ZBhGb8LBG
	nKwChnufxtho8oXYUlIfcXfp1nQMkb50T+5MJLYSwWkbFSA61PXleL4muWz07tgtQKfIEMZ8FvX
	l2HXVJRFzebmvXylIvhUwP33UhRlb+uNFrqp8IeYym38nE0zokbBlNZtHHI/kBw==
X-Gm-Gg: AZFdTZdhvs/IppYUmTcdzN6JH8VD+DZEqzS61hy8AiIrEmqD19VJnmn+mwkixsm3wBC
	OxqIgYuS7FlAyfQJxQgS2xLvjeAuTN7Pq8WaATrJjDrkklsUVjDQR9V0rRe6v2Ls85BTUAISEq3
	qBY+kq6gB/+OU9fkV0wD9Iqizg2gsQxzQqKTChNL9BbG9ctAtWRAN3rAR/TlE+uw2+YCMDm9bbO
	RaNmPJGLElTqOSnOHrlgdE990VY8snH4782y9bgrgj5V+So/9FZmQgoHAxgAQ7u1mNcTgv1pUBR
	8rskGb8C6CFz/52706WGaLKbYQqRZiNa28te4/AR7SonqyG1RceLday/UFHhR5INI4Nob9eqJRv
	PJFZpmFg7CARU7aEvxjFdezyO7toUQe0jOlmRIjZVuyTSXGzcgc/v49JWrmagMcFZOcI4rvqH6e
	6XDjz7Vf2CeE1D/oOUq30=
X-Received: by 2002:a17:90a:bc84:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3b94ca46540mr1338527a91.59.1797427874302;
        Wed, 16 Dec 2026 05:31:14 -0800 (PST)
X-Received: by 2002:a17:90a:bc84:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3b94ca46540mr1338477a91.59.1797427873486;
        Wed, 16 Dec 2026 05:31:13 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970567fsm5126638b3a.12.2026.12.16.05.31.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:31:13 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:00:46 +0530
Subject: [PATCH v7 3/3] arm64: dts: qcom: glymur: Add SPEL node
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
Message-Id: <20261216-qcom_spel_driver_upstream-v7-3-f278b31eb4ef@oss.qualcomm.com>
References: <20261216-qcom_spel_driver_upstream-v7-0-f278b31eb4ef@oss.qualcomm.com>
In-Reply-To: <20261216-qcom_spel_driver_upstream-v7-0-f278b31eb4ef@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797427853; l=1404;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=o5c6aNZGog/aO11+ekr9N4Xp3NVBr44m3ufnXA85N8w=;
 b=DSmW6xJfAZ9/iAIpQXwGkZgAXShK8vgN1d3Gdn2zFZvROxcuWmDmSlhJN+JS/IKpfwkvPysfJ
 jYk5vBRZJbuAuKv/bZNZ9bLHnAhitncfwWAggH9+lexvY4ii/GNu6dS
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-ORIG-GUID: RsIuYDkpbhDOLpukqD0pOqklaZbTBRIU
X-Proofpoint-GUID: RsIuYDkpbhDOLpukqD0pOqklaZbTBRIU
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b2292a3 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=FqZ5f7u2PA-rt58npOUA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX6lfwCuGRGeCM
 uFp+I6274HbEykH3C6WMDmdIvhw9FZYMb0U9AIiZU9gThhsYbUEmCcgzdmjIQhbxfYDiegwgAF4
 xEX08yQIxF/Bue6JkG79XXHx41+Neh4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX6CCmOGEnoG/d
 a/8HXamLY3R1dED35nmi5J6qTEMB8He6fcpYuMBPSPtN58jyJ9PdLYgWFa/nw+oTJC2CqfeyT5T
 d2ZhhnP6WlQFGIG4H5VHXeWbQ3EnRgis+v4+1RczMDMK3yO5HXN56SvTHD96OfqdJFqXw0oURMt
 vPCXGWqjSSY4BepSRx7AVsgIfYiHnFtLjZ8rvSSiEvsAkisIXF71f2S7R6DsicMGeJajYx09n/O
 yh4zUOdwuf1zYa0ePtOT87XNBe4FmOwwG3uV1r2qslPvfsF8PBFy4FAAKI5xNfUy0wqePb0DiOU
 6U5Cfdt5PSyMOAdQCVfQJ3/qV5wAyYvul8uRoWecpBRst0wulh6HfQ8ivYVanzYKn2PbdUXZbbv
 nrZr75oA2CW1DkDkqBMx/7t89u57bKrfznLWwcuxkAj8VbXTQMXUmTWb1t9F2CVjfY97CEf/K4D
 rlGjD94f+43+xq22JzQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160053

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

