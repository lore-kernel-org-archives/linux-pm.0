Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713821;
	b=g2cTijxH0+5dXoOJkEQGSfGwA1JSPzRVKZdJYmVj2aO8XKG141U/QT51qOwkN3R8Mwat
	 JrvMslB+eTfWIy/hbf25JIDXxBo6p+0T3Ot2lcJEyK8zH7rJsXIWTNtsW4UDz0Gu3XcA/
	 qTd6LutSHtGQRHh42u/6pB3swdkac+7LqwllWkFvd4BDWYKkA+1LMcqam8Ib1ulnqAMPU
	 8tioixRsUYDAWtelBYfm6fjcMa6/Ae1L7YNP3/ZL/87xgoEVlrSQ5yf2xoSRmJN8zCpOY
	 HlgUasBnvCWTFf5wqrMrjuMBXCchNw/PmXDF4NdYnUsjif6FanqpRyOm62dhgyH3aPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713821;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tyZFDg6jBnJdGRE+bSgh0Rn0XOqseM6WRtLWsH5EXXg=;
	b=3ERPS436cD1YYAsKgfE2c2pFEbpUN81N/cfg6fwpYQ5XTUmGbcRUjla/SOkwLZ8UZKmJ
	 +VHHP8bj6jrCHtALA8Rsncvjxxos9aMJP5xMsmOS469aqs3z2ktBEXXXoKgBD7FWrGJYU
	 ki9HPkYbF/DzAaHRDODGOOeuh0VWGjKTifcchzkQjYWsCIS3RW9NBPM4rIdEqRuaC814x
	 xdGf8gZUB9Sa6Tc3EdMYvbVyYHOTn/aIdapaBlGo1ktmVdidt41I24BP/mRyhZtDx9Nyw
	 zoI701R+hjSw57JyAPsvFJvHyku44BhcIntv8tBKczwmkxW3IvWq7lHhJUJ035/mJfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MclaZGzT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ok0vO+PR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B5E1606A31F
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 10:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B5E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MclaZGzT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ok0vO+PR
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAZAqg638123
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 10:43:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tyZFDg6jBnJdGRE+bSgh0Rn0XOqseM6WRtLWsH5EXXg=; b=MclaZGzTHKmhoyPZ
	W8hO0ANaB3RlAEMpKXlwsqNslmouQ9IT3KOURse1T4VqbsD7jvGI05BWyDC0voQG
	nWg/Cx5txPHwRxJfSD//zqywQLhBrJvzUVGDHuur3h9ZHvsJDel7sm10HcomrgAl
	MKYK95g7Vnxu+Hwteri/BtizVCvg23HikFakYZLfGndhu1G8rn9WHf9yUfntYQd2
	0zSqhB+pq/UuN+vA53vWGy219Vaghy54VmeFnr8UoZ3HgUNY42A7KumOBUVWOr05
	M6c/JmfwQpRfljP4FNLH7kxxHDoBgPh8d8KrozB9VFCDQ7AplpQzvq7Qzm3Ry5fp
	MqS6XQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwe7gs21y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 10:43:39 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bb93a6b92eso9615719a91.0
        for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 02:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798713819; x=1799318619; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tyZFDg6jBnJdGRE+bSgh0Rn0XOqseM6WRtLWsH5EXXg=;
        b=Ok0vO+PRZG7i20CCO40mQYFN9NYk+dXg4dZL595wjuro70naOrvK38kEEhZEWegpmP
         sKRfxaHxTcPeEfsrx+Fn4CQDFCl3ejxXq8FKyEY2SRA/IG9U7L6Qx5KTuR4gPvG7GsxQ
         rH5vDf4Oll1NFAxLcJyFeU8hEOT2Y4cFq790WB1pL5K+q7xzYZzPmY902qWi9qHThcDu
         KM4tYtzyLjYOAhLRkFoa5eK9t/kAiZY2/78o0LL3n4e9X/rmEmJ5L79Gd36/bgPNQAjj
         oJCcQe4HmVvVPyEWiuJLF1Bjn/+eUxotVbMALYYiPKXNPHj5PLvy+YNzLKtAITimLiJe
         VkPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713819; x=1799318619;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tyZFDg6jBnJdGRE+bSgh0Rn0XOqseM6WRtLWsH5EXXg=;
        b=t/E+ODzmp39OfCML1aVk/8s2WzP8vIWUhMO5d56xCsWrmmQyjRg4qdcZtl1xXYiQcD
         FCKK30wlDfLJlxPfF24XMh0coL9Jhi32OlKN+yKZ7KqXpo5Mq3HdZSYzBGI/zJxVq9nw
         WUZVred/jZ08EUHwUDXZFxOULpVBxpOr6h7tBwnDFF6FdisDPy+nR/WcS0xHvSJA1ZTn
         wkvCPapuRcI0yotw/wlJn7T5YQGI482aazDfgh/xJiuOBf4/E1W2pPGcdpYyokv6w/GC
         8USooBXGw1xbD9ErR7J8YskfZYb0btid1KPTrbfN2mIN9ul0P7wWtjyy88bln8Iv2nX5
         UWSA==
X-Gm-Message-State: AB4q+uGg7PwwoUg4lSu8uRptSBkEsz5qKWJaozWeTq2R43OQUgswfrBd
	k4gDBPXfoxaOjKl2EHwRpZd2HP99gqpQkvfvRyoDu4cl/Dv/LXzH07hwlmEPiggOCxIrZtmPej5
	+yBFsU1aKWrehZwGTgt2k0+AHpUXp/36woysqAERGCSKkCWBaevR3/IUCepNomg==
X-Gm-Gg: AZFdTZfStchqHtylwA7NKeUXjJ0VgO1GVH6DCaOw/7rKIjVwj6yDeX/y91XXMJa+Jk8
	AutuwI/ukjfIvi4e7xF0jO/5tOvasKnoe273W/hlBmr9Nvazow2DNvjXdOgDuhZBrDm8F36F8vp
	9IGzJ1M92Wyl4cq/oWe0eypWb1G5I9a+mj+20DcPdl0PLWfBsnMHv5mN8nk75e4egfJWRNKJZnC
	xmy/d20HZ5F/J8gsZpsDiT9WrzGlY6mLTW4PWlupxKw34Fu5LIdM2DrCU71OykAWZZgsylPZi3r
	8oJ1fdY2OmwfAq3hSad3TGaT69IFf5TeQ6JxV9naJLDL7IckAXZ7Yy/PjTNPOD4FourCNkanpQf
	pjF/VATXlEuKoNocNaYvLhebkitWFrfg4bp/VOk0wdMtH/s+pGuX7zJ4JCbA+EGXB9JmhwNYJQW
	R/hVL50lOjkjJv9g==
X-Received: by 2002:a17:90b:52d0:b0:3bb:72b1:2445 with SMTP id 98e67ed59e1d1-3bbbb7d61demr23432785a91.46.1798713819204;
        Thu, 31 Dec 2026 02:43:39 -0800 (PST)
X-Received: by 2002:a17:90b:52d0:b0:3bb:72b1:2445 with SMTP id 98e67ed59e1d1-3bbbb7d61demr23432778a91.46.1798713818671;
        Thu, 31 Dec 2026 02:43:38 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm59935444a91.8.2026.12.31.02.43.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:43:38 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:12:55 +0530
Subject: [PATCH v5 3/6] dt-bindings: thermal: qcom-tsens: document qcm6490
 tsens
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
Message-Id: <20261231-thermal_bin-v5-3-215c58f5d3ec@oss.qualcomm.com>
References: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
In-Reply-To: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>,
        Amit Kucheria <amit.kucheria@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798713789; l=1843;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=DlJILnnIwPkNc9ycxMxAczmYCMYuq6dLS+tb5ah+uIM=;
 b=PQw8RNH6Uvcvt6ZbapM3moYjGTlI2RT9G+YTe1QPhzR3qLev4vABtctFrPMKfpP3KmmIVcaHh
 9GjnC+gOJRaACwz9BiW4GlDqagL/KjM8gzjRL7ZLcFGB9qP7NAZxAY0
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfXzkzw7Tsz93MU
 ppxY4B6IFkEztJxcmkUoZHFIzmpXPSXtCqKVMJ8r3aAgHoX9l8UpAH/JyKYiZNiYf7r5pOl51/W
 zRVdCofzQ3KlPH6Q3JhYNBokkzadjpA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX5LdsI4Y58cOH
 r+P3+zGAFldL2JpdhxgrEtcQn13gzwz9xflAR9sidkYPFHCY4KZqsd8pmbMIDw3OWq5NX8ZbkJM
 TN7Ye7ubr3JijHB4JHYRxHcNew9wkWvu6xNmx69FkOqh9DPPzuCxTM37bsyXScTOkYqFNS45V/d
 yJjmbOWlvtXiBs7Vj+k/vXGW1ExAL1PBn2RjIwfjjn92bFPkDQ7ibi0dTtju9g0LEOVHv23ZmPX
 tIX8UXtgBBSC/oEuWTxzl1tmI520G8/ubD8iZtNoEiIKCJcYnmEZEotI0C+tXDfXbCxY+j1UKhb
 Z7Qh4VbgORWoiSd9SKnAL0NC5mOz1dN9vAOOI8WEYE6AqJvwgEYYtDoGA4lWg2ylH1in4+kcF39
 RRkt3oKcGDgNhv7kFzMZd2K3bIIiBluAAi+pW8Oz2haGckeFF8Bl5InQkcLSQboL+RSCfkZ7Rj/
 APwWfnIo7C+6tXAutBQ==
X-Authority-Analysis: v=2.4 cv=d4hgWhjE c=1 sm=1 tr=0 ts=6b3631db cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=VzBDfsQTI6wPN1YFWBEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: hRzUM5AZg_4C8EANxLch4Z5hy8dJLbDU
X-Proofpoint-ORIG-GUID: hRzUM5AZg_4C8EANxLch4Z5hy8dJLbDU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0
 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310041

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

QCM6490 uses a tsens-v2 IP block and supports hardware-binned critical
trip points. Add its compatible to the tsens-v2 enum.

SoCs that support hardware-bin critical trips read their manufacturing
bin from qfprom fuse cells rather than the usual calibration cells: a
single "i-temp" bit on hamoa/purwa-class parts, and a "jtag-id"/
"feat-id" pair on sc7280/qcm6490. Extend nvmem-cell-names with two
oneOf branches so these fuse-cell names validate.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index 3b440f395fe8..a5c4eb46ef07 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -67,6 +67,7 @@ properties:
               - qcom,msm8996-tsens
               - qcom,msm8998-tsens
               - qcom,qcm2290-tsens
+              - qcom,qcm6490-tsens
               - qcom,qcs8300-tsens
               - qcom,qcs615-tsens
               - qcom,sa8255p-tsens
@@ -246,6 +247,13 @@ properties:
           - pattern: '^tsens_sens[0-9]+_off$'
           - pattern: '^tsens_sens[0-9]+_off$'
           - pattern: '^tsens_sens[0-9]+_off$'
+        # hardware-binning fuse cells: a single i-temp bit
+      - items:
+          - const: i-temp
+        # hardware-binning fuse cells: jtag-id and feature-id
+      - items:
+          - const: jtag-id
+          - const: feat-id
 
   "#qcom,sensors":
     description:

-- 
2.34.1

