Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709948;
	b=nXFOM7T6LBBdjPW4kjWUwGilQYGftTQhCCCdLtBy0nw6sz0vCJDOGACXKzLT2GDyIbqL
	 8gFp/106+0yoiJTijdIHdCoO1C7ahS/0fz95vNzGMKzjOCxnSTsYMJxO47g/P6qu6pWMA
	 EJPI0stdGbuX+46m17vfQzkKvaXHZIsdF9p6jpO6lPA7pbCG35eP1PYhaE2CQ2Gp3U1/0
	 8faDnwHnb3uGG5CpEXsnqzDSQd6j4EducaojryyQhwUz8HGJAhG8hmf3E9aNkJPTkyum3
	 3Gsnbn6Dgm2QPn3zFonmuMgJxBHWzpQ/C7fxzpO64P9YLVvZwt7C2gmmErEJvjmD2jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bs0uvoL9qxEh/yauHQp9V2eQnoUB+vidpV3xDVTsA/k=;
	b=x1W+yjUDtjR2GcEBLX4PGzajLMF8mW9Lsk2CZJfpf0c/OdZ9vzuhb0fKW9ASEbYR7fZ+
	 Al55FVmSVTEL67Ab6BGztqS5W6JJax19lOkJSPm+sLd8I6qGtzglVjuUVLTymJVBYfa7f
	 dOMlW7j/G/aEtvTzW8T3AAhMHd/TuoMA9EPpTuwqFg8Oyq6qvGtc8iU2pUMDpSynQEAeo
	 6MdgxD8KvSMY4K2ZIgGKhnbrM+2V81xKwjBJeJJ/iHgfmP2IqoRPp5pP44+PSvsazC2lY
	 r5lyyNLXhPXs+uKniDYwaxe8suwt0Z/Wlda9uYVtKH0vxicxc1id75vvFC71375+OcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KQayC8dg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Whx09Mu7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A88606A689
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45A88606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KQayC8dg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Whx09Mu7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9WExm1764104
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:39:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bs0uvoL9qxEh/yauHQp9V2eQnoUB+vidpV3xDVTsA/k=; b=KQayC8dgttoKTq68
	8sbUycZ2goB705xkbFUgtN08tY+ohdsdDMWX/7xop4r2GSeUtAYi8Pjh97vvJQvk
	5QwIpJ/52hv94OKwNaE56PYpYLr7hLNbzBROfBngkUW8HPNlctY2J6DTeB/fNW14
	Esbci/XYpwjZ7ullTrHJbiZsx9wlY365YuTqF3pH8yGyrheWhXOeekzNr8kn7wzU
	C32AEsvirjK8PWMSjCfjrvwpqyAo0IRT4IAYt2U4JYAI/v+ZijsuRa2EX9cwzIwk
	UDtnyUD0v6JvMc1JZQcPka7SVdMUb9pWNzpE9aZ+lKSU+nUqIGCkm250EyMUUqs/
	HQ2vZA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfh47g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:39:07 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce43b670e74so3902244a12.0
        for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 01:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709946; x=1799314746; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bs0uvoL9qxEh/yauHQp9V2eQnoUB+vidpV3xDVTsA/k=;
        b=Whx09Mu7MDs/T2OKGPiwoPRFtLYUDwWPRZ3kfrOTBYqRG8S7R7qFKbrz1lYvwGuFrU
         CaOjtCPJB1oOMW8W6SqAKUoNlRMxCqgg+UFv+fMv6GtV/jey42KeXewK2eH5ddkjICB8
         eZYpTQxLR4X73vRANPQtItzb/BOtINHnhewUkTEk7wATG+PJJY0qb5foeSg7JUm4DpGD
         3A9V9g2UH5+B7e2BhSF3ouTPJwXqUKf9iIq5ePV12iPZ5i/orOiSKnQT6zFbck8a1VpP
         djQ8Oaal9TG8E9zg2t4F2/IdiHIRZtVS+fiiKfUDez98rIAdJR4w8BY/YCWVTgOTscrR
         sang==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709946; x=1799314746;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bs0uvoL9qxEh/yauHQp9V2eQnoUB+vidpV3xDVTsA/k=;
        b=0TBoEtBaIyzqP8A/Bzo0Td2o4ctnmBVVHWzcE1KZ59UG64TSSuLE1fELCFS7Gw5jeY
         d+YmwiRKrPCYPNPYFqiGLYrvxxluUsUlrt9eKEN4Qf7vE4C4/5e4MTXLV7LEJNK4xqCz
         C9XaZjhEA2vTTtnl8ou+SvEvSonT95WQQ1lVnSQxe/ONvSkN9tRd4QW6RHyaHKtDyzvT
         CPnaROsvdBwE42/s4AMuUvgJIkYplLn4gU7WHm7hKp1Cb5Jnt6OwO/lEMIfMIHR02uqE
         jnLjfsszgj6YsZE5cG/RgVE1U6FCNPia5u7DJWgCzIzUH4zAOpSiTmJ4VEvxtIdNQWIn
         WF9g==
X-Forwarded-Encrypted: i=1; AL+hErED9Rt8QbdG1a3oh/PAOOUYzmlcrT29cZ4qL5DJOoSKT6p/t6g0irx4p/waNJszMZUJACXmDj7Y2Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHaBP558j5x/rTQ+LYuSN6NjcyIZZPvdoiX8muZOLsEhkohaVHY
	EpLCIt+y93xOWJapI9IqjYk1jhPHJMN9bKjGlhhaCCw6M1tUSc8tRQiYsaDbxy+QdTVNtuzMVzP
	tLwcs91S2FUvVZyrukzt2dHwKTWIu1kFnNeZRCvBdokozvialf6ZNWYqCJ11Mcg==
X-Gm-Gg: AZFdTZfYuxQjRcVaSm23EzIMDRJvxiPEfwu2PKlZ4kEdAlUQuygcaNmrm85BUP1vXO7
	nbs/7mhr567hixCV0FIcl4nBigZmdfGysluDqQjZvTqfYZUSc0vj4KDLCUWF+xhi1GrQjvjeuKv
	jf9iYUZYji1Bfg4GxnrsPr0kTV9Mxsy33z+GJmrYAWhbdH+KCME93mJRuQD/rt/0/lH1RnX7Eyy
	FCMHm99zDTWukzttZb/U7GKG6QN3ZiwTCinu8AiURM5ijqBuGsUAhK9TVdQLfkoH3fXUdFZV4Rk
	2TGS8uUw2aa7HcO//5fnrdGAR3l0FmX6GX0edPivbyfwbuoQJGg0LOOTNTGa98Bz+yQwebs4Z/4
	onfyxX1FMq4N5Ptt0db6lEK4a6m0ZpflP8FzImAxR81jXoszZiTp2SsBV6w8M51XyaXyS4GLuyC
	d1Ey4=
X-Received: by 2002:a17:90b:2807:b0:3b9:c50c:d7bf with SMTP id 98e67ed59e1d1-3bbbb0e7e82mr20778460a91.14.1798709946030;
        Thu, 31 Dec 2026 01:39:06 -0800 (PST)
X-Received: by 2002:a17:90b:2807:b0:3b9:c50c:d7bf with SMTP id 98e67ed59e1d1-3bbbb0e7e82mr20778449a91.14.1798709945501;
        Thu, 31 Dec 2026 01:39:05 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:39:05 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:39 +0530
Subject: [PATCH v3 09/10] dt-bindings: iio: adc: Add support for QCOM PMIC5
 Gen4 ADC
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
Message-Id: <20261231-pmic5_gen4_adc-v3-9-e0a9dd66e52a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=2717;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=T2EnCyCYHKduIypc4TrVpzAgZHp4BiGeR/r1P9QK8ls=;
 b=fmfigDzbDnGc7smHPEHzMy2/CAtFQS01/ndPdFnNTGSh7xqWLjeCHXYE7sXunzsOsHmKOAcfW
 DEL3Cx9q4KbCKuCfPXFRd+TSrDFCHrDnCweAXuKlX2PFnWykTawHCeI
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: 6MXilqayd68S5M3Aba4WyJ2xNHGSSrkH
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b3622bb cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=r-B89w4kQ6UFD_XIchQA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX42eK6Ndp8Ivc
 AphwBUsa8xct+Vxm3cOm7iI+M+43QRe4HsTSjNll1Slw1iTQzhYrzXxnE6C974tGXIrJhqAOEvH
 cIJG6mGsHljtFWVZ2vYo1Ta0z9B7YWs=
X-Proofpoint-ORIG-GUID: 6MXilqayd68S5M3Aba4WyJ2xNHGSSrkH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfXytn74JJcbOkx
 MsfCEaSD1ByRQwUbmtzV6xFDPqnAJQ+UXXp/o8dVWhru5W3QkfjhoDi2jDh3iySEABwL7jqUbSd
 mbF7SVZ9NiWxDRTrO3JBFeohIQYfwtay1O8L1s8OBkn4rKWSGsQAewv+HVQspYp7obeXFBgwrfT
 RCjMgBipSXqqdH6sDBvHcpwZno2ZpFZrZ+1uXs4Q7Yxf3TgeWu2jg0+OxbrSKzb5mzVij1h6XmJ
 Auj78uiR3p20wyb+oFwtsHp83hF4jf1c5dm7dMRQIQmn+O4OjvTlIzxeu2ZUd3g6h9OLKar84EH
 8Wa+XaxM38h/aZuwHDpZLmtn4KFZ7eGz34Z3Mjc0v9pImsJfGSi0QHP6sx982mqpJ7/Fktn0Ngl
 4pqn9SqWH1g2JPR9ZmVCUaD+6osk7YlIeXgcCKeu6CPzWbfJisruvOaTo7K67gkUL0sNMli6ni8
 1Q/Lwx5wTcXir1uCIrg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310038

At present, support is present for Gen4 ADC channels under a master PMIC
with Gen3 ADC. Add a compatible string "qcom,spmi-adc5-gen4" to support a
master PMIC with Gen4 ADC. ADC channels under such a device can be
considered to be of type Gen4 ADC by default.

To support any exceptions (Gen3 ADC channels under a Gen4 master), add the
"qcom,adc5-gen3" ADC channel property, analogous to "qcom,adc5-gen4", to
indicate that a channel is of type Gen3 ADC.

Add constraints to ensure that "qcom,adc5-gen4" and "qcom,adc5-gen3"
channel properties are only valid if the top-level compatible string is
of the opposite type. A channel without either of these properties can be
assumed to be of the same type indicated by the master PMIC's compatible
string.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 .../bindings/iio/adc/qcom,spmi-adc5-gen3.yaml      | 39 +++++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
index baa1e5d76e1f..cb161a234a54 100644
--- a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
@@ -21,9 +21,14 @@ description: |
   All boards using a particular (SOC + master PMIC) combination will have the
   same number of ADC SDAMs supported on that PMIC.
 
+  PMIC5 Gen4 ADC is similar to Gen3 ADC, with some differences such as
+  improved ratiometric conversion resolution.
+
 properties:
   compatible:
-    const: qcom,spmi-adc5-gen3
+    enum:
+      - qcom,spmi-adc5-gen3
+      - qcom,spmi-adc5-gen4
 
   reg:
     items:
@@ -92,6 +97,38 @@ patternProperties:
           handled correctly.
         type: boolean
 
+      qcom,adc5-gen3:
+        description:
+          Indicates channel is of type ADC5 Gen3. This is needed in cases where
+          the master PMIC has a Gen4 ADC peripheral, but some of the other PMICs
+          under it have Gen3 ADC peripherals.
+        type: boolean
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,spmi-adc5-gen4
+
+    then:
+      patternProperties:
+        "^channel@[0-9a-f]+$":
+          properties:
+            qcom,adc5-gen4: false
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,spmi-adc5-gen3
+
+    then:
+      patternProperties:
+        "^channel@[0-9a-f]+$":
+          properties:
+            qcom,adc5-gen3: false
+
 required:
   - compatible
   - reg

-- 
2.43.0

