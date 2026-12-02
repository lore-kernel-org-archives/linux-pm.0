Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213739;
	b=Fzy+DnKCgRVfUG+sTZzobIQI9t8J2eV8escG5A5Y0EBNNI9b7crUIA/Gl9JsJqr5smac
	 gvXAV6EXyS8EoUrWXhea24E1xIWkLFtaKhzUebVTHiAqLXdMjbwsONTKxmBiV0P09oUza
	 x2zE1xQ7cB+/tcTq3TNxhw1KN38Tmb0svDVr4YS4hics4CrDwD9g+LcJDvBz4koiUmxLC
	 Rma55yzQA6d+B5DIbWcBIYgSYWbE1/VRNu+B+PiA97BAW2EuqSxjSx2PQspKnpuP1mbQD
	 Xyfup6ejW73vy+h3hDhXgxqh4sj2FAwry+E71oYFQcIIuGmKLuPG+b15a2wVH+s8cTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X75X6+GnoRXloQSgAh3VpoliR7vuOln3hQI8XJ5VIEY=;
	b=XpKVW7vZ7nok4NpOSrSFvP0vdqIFBN+iR6tvcKOnP1Rjf1kfammTWRFbTCrjcPiulhyN
	 YlplZE6PdXwPFbjGa5oMQMc4/3jUp55tY5MaG12AZlNnHSXjgL+S/7ZM+oTjmhQEk5Y9o
	 1gn2GJ8NEv1kSlocAxyuySmh0AkUtUdeIh7DdMIjwvObA6zxvpS452hA30p08NmcI9GDT
	 Tj0LmnyZ9C2dJwV7tVxOFzQAhy58yR1Gwq/YBX1KYsNRAucO5nENzNy3JIYHlclGp95mt
	 oV9+IQSf4szmXbg9Sib0tY5/VY5A0ZPGlx9VhdR6ubFrWOEm2+hy8+pLgUeqrZ6qkzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OHaXaymg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ScLUW2CD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE29606A338
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 12:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEE29606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OHaXaymg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ScLUW2CD
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2C7EMS2201533
	for <linux-pm@vger.kernel.org>; Wed, 2 Dec 2026 12:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=X75X6+GnoRXloQSgAh3VpoliR7vuOln3hQI
	8XJ5VIEY=; b=OHaXaymgtlRTAwB++r5VSHKVS6CNgGSFxoffR50NTkScuMHjdkw
	OkdptkMzmuNaoV4Zd3qm+WhoVerlP5lubb5bXLtHxVz2YViBTrQW+aB58Px3REaC
	+c9QolpLAcKP0g7g08RWuXi90W3+vesERQbSXtVk0So8Q/QsU60T49Yn2ngJra82
	4E1lSWD+UEcGGjfwKpPkRzwjox0N4zGhSY3Xn5USuCXkpCojks4mD6Sj5E6OKOFJ
	/AlDhWkQIe1DEG+wxSxSBnJhng2UdsqO4MOPxCw4ZezsTHpanI4Ybh1SyQccNDmA
	X4uPZZT9buVdsK3CW/3CTmC39fmAQVo/gVA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3jrm7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 12:15:37 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so12782537a12.2
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 04:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796213737; x=1796818537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X75X6+GnoRXloQSgAh3VpoliR7vuOln3hQI8XJ5VIEY=;
        b=ScLUW2CDe32fxTnS9MuDd0mxYNo5xYHy+X1lEBhDmeIVvAXo7Afr2Hm5fSfjIxJog4
         aMmvtO5ppOjQBDf6u2jV4fzIDq6ttnvB3Ied3Zi08r8hBh+4DcPuypgN7OtOVnULQH0J
         DcSENfp+1w+5RtkYSq4t6NEH7Y/nERreO5JhOPmmBuJB+Q8tJ4ox5vefQ/QmEm18dV13
         vRWIyBzwOzaMrXBC0tScFsp6sWrCu5DuY+LUxYQL2m0bsY08HuaqW+TEpv4qigOqKfaY
         rGWMxcKl+Zpt3emTJ5PVnrnOKsmzrm7S73BdxiTIS8P19dod0V75pMeDdarHVBrF13NQ
         rCIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213737; x=1796818537;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X75X6+GnoRXloQSgAh3VpoliR7vuOln3hQI8XJ5VIEY=;
        b=HXdwAXMBmBiQULw8nruFQZvfddj5i5Em/PPSk5gEtLawkLvFWFyziY+DmulQJCKs8/
         1xLpWS+3lxeeF4P7d5FVXnwS5h3WRlLgqgIB10O7rypdArTfxPYbfCrsV6wegf9jR4aK
         zb/ipjcSfBoVdaMu1GwhN53vGbm3HYPPM8l+vg8A4qm0VKzJKjuSeyJU8AsKug8+OXsL
         JsaclLWRs8pLwU0t7GzljVYxGKpw4FeMGrYvxYgANdGdWIwi/T89VF43yiBNTJdtiYbn
         k3rrvbjLcdOtmQNfZP3YVyFZn+RkevbBWN5AXVy9hxfsmiV5i9xB+k25rs/fb4kVIpyI
         v/JA==
X-Forwarded-Encrypted: i=1; AL+hErHkiq7pso0Py3QqcFOSKvPCoV9e8BGWL+c0qeBu+Nbc0FYszsqIh47d8/HtEO/OYLsawBrUvxgeyw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8q7hkCEnC8Ireqez7cx3sc6FnP6FeexI+h+v81SDmfYkwQQGJ7
	lVcMQsNpa5FVn8+U72+rkaep+dmT5lDpdY/lzam3V9WPx5gvixyRkG/41lrtFXK6xWhNC21gPLR
	/7Lp/FpZM1sP4K3UXlaEO4RLgMW/Cm1Tfm9OOypU7B1OgKisl4Eoc620WUuOReQ==
X-Gm-Gg: AZFdTZeav5xmbpQDmPE3tRweMRC9jbZLUJV68gjTmhM4InvCRSxzkkFW7tZm4MOByGx
	lx/iKX3CPXD4oaEvszvFKL2288k7Pe7+atV5EOCCMj/0bywJU64lQwFHDgggxT8SfmI0l56/aIw
	/MvIa91Bc6S5wjKNNGnrCQ8MoQ3FIdNvyeTDqOJjnmmAPzn/nlmiXwuEb6GZZB84Ohjl7TnWMQW
	/UeRMOCWagAQ+OHmzW0GAirMcx2MT8HnnRxP7veIftj5AsKyZpIgr8MBF8emZY3YvgGdmS2dRzZ
	u3GDaCOxB7GqXcTxYoRNxTuBUE0o1e/70xV59gkOB27fxqtoYdlv6Lus+WCJUC3/s+8NJ72Fmyr
	G19c8CFQVNOYb8DK+9iiVCif8FXp5UelLJ8vnL+QABkKPQ4j3VbBuYgFZ8jYGtiv6NYF3DkQLd6
	k+p+NrxbWHzk46Yf+APq/JU8r/uO5HisY4PToSJGDs9HBZM30aGQmkvIwo
X-Received: by 2002:a05:6a20:431a:b0:3fa:6e4a:a311 with SMTP id adf61e73a8af0-4014d456c75mr46104186637.52.1796213736678;
        Wed, 02 Dec 2026 04:15:36 -0800 (PST)
X-Received: by 2002:a05:6a20:431a:b0:3fa:6e4a:a311 with SMTP id adf61e73a8af0-4014d456c75mr46104155637.52.1796213736254;
        Wed, 02 Dec 2026 04:15:36 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc613csm21759624a12.5.2026.12.02.04.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:15:35 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: thermal: qcom-tsens: Document the Seca Temperature Sensor
Date: Wed,  2 Dec 2026 17:45:29 +0530
Message-ID: <5eb53455418350f2f2a515ff39c95ab438eb2a05.1796213729.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b100be9 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: Lm64_SEPuSJF-M8zpkpqgMKlTuNXC-Fu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfXz7ReDy6Udhs8
 x/r2GgU3ojKe2L7YufteQZKoiaelzaDKE/TTzv5KRdoB2rAgHqP4R/sdJRIp9PtooaMmhGN4AbF
 AgtZvsTnawhPFo4PUIceWYDPSNkraVg=
X-Proofpoint-ORIG-GUID: Lm64_SEPuSJF-M8zpkpqgMKlTuNXC-Fu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX+rfp/U1zDdKa
 rNVgziTUkGpOHtj9BJGVUOYtp+iW825Z3BNNGsFcF2rRS38qvxRF8uHrE9OwtNA+/mPjIeUr6Pq
 oXJv8JsBDvzz52oNaXHTuWZZaKBwX9/8WY558yG4MyJJCUsxDtjmTXD+Dl5BjY/tPtxpXsBAbaA
 ATrJximD5xApEALzyDq64aFj+7tvcRQRPcl/h/FmoIGnh3189mS57jzEcOiMIxa7XgkwPUMCImj
 xFtJyAujt2+DmRRkGwpuW1n3pgCQLsx/NKDwNQxU29B7ueIdpGqzTMLzEtSAjmXumi+oJBn0cxN
 jMbHFOwADnuAsNbQ7U3fgvWMIbCVh5PER7CMb7DH39F91ivJUBvNgz6gVl/a77kD7dBg79KDr9K
 C9/6U+5TP/j+jJx/dyCBOp7621oUqKaQTvRyId+vP1Ft2kOTV3jgQDO0J+lsmms0RCXXyjJMxK9
 Dvl8CTRgM/ZEWg5CVJA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020048

Add qcom,seca-tsens compatible string for the temperature sensor
in Qualcomm Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using this compatible will be posted
separately, once the bindings are in place.

Changes in v2:
- Use the qcom-tsens subject prefix

v1: https://lore.kernel.org/r/2d8b5fdcdff1f5d0df738d84773b0ed54159eee0.1795517630.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index c78074fbcecf..a96f51feec87 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -78,6 +78,7 @@ properties:
               - qcom,sdm630-tsens
               - qcom,sdm670-tsens
               - qcom,sdm845-tsens
+              - qcom,seca-tsens
               - qcom,shikra-tsens
               - qcom,sm6115-tsens
               - qcom,sm6350-tsens

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

