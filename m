Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653814;
	b=wh0Y2x/shD7POXdguIWp3GVFs37r/hrz6Fknci68Uah1G+RAV7oBzNbycCxowOcjOsL8
	 q9RYW40pPEd4KjRapF0C/eBLbUF22lWznrTg/PkJeTnxAhXCvyfxzFlOX5GicQw2+s6zC
	 7gURLf9bv2JLA1hM5tJ/mSMnD0/rQTnXAcYzV/du/zzChGrkGo1pCaHj739nENGOIbQo0
	 BMoFoBeFEoS/ZZ5cuXhP2VbMZbibNa6m8T2MtQyrjnfggCT6sev3KA4J2fNgfykItPvCZ
	 EPCMOIrOUWHf1+cHgvXIH9PU48W6RDs0YapLVz4p3yzQJP8vZLc6g3OAYj5lh8L0WzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653814;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hpCBzhA4bjypk3uBTNu1orBoDXHZlbe+z68pk0oBp8M=;
	b=P9Fz2RJNAJFHSrJNcwhdCI+Fr1y14BwyLYYg0mlkwQ3D8ie4CscdewMcP0mEhi7Cwn/4
	 tso7pKzb9BGG2pnfsiZD4eJ1FWOx5wKxMwjbBHWAFSnoPEw2jUuiZn/E3yDqo6PDar5Mg
	 CONraJ8QDvGDaEeRaD4OaNwBbwmrk0o/V0ChwsmN92opUR+MXM64E6yY1MvwRGUwh2DJ5
	 GC7gmAAWoGjcwiRKNJ9ZbuDmb47FmeE7gZESPNYEOxF0MfX/wlLAiN+NY50v2iW/ynRTY
	 rpBrknRMwjg/WsILRypu4JizaPtcAGyXNPzDudfDc58iukSvmyjggQ8nNyQo1ziAOrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="epM/H/l9";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HkL+UWJU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE96C606A32D
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 04:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE96C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=epM/H/l9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HkL+UWJU
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2piZX1076725
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 04:16:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hpCBzhA4bjypk3uBTNu1orBoDXHZlbe+z68pk0oBp8M=; b=epM/H/l9Q9hBbksb
	Z7ljspfq/AYrro1mAM1KB4UJdDed0/U0zmMyAbqmQEeajxq2aXddmjUURj+V6wGQ
	tsynW1ltDO7wq2HUitkQSp3KYvViC/Fs8DdYJdv/ZRnCkbES9e6kAcgB8xWRRLIQ
	Pp2Rjypl1p9JMtt1IflUwiHr53n5fjxIOSVUJG+8b4WGylkFRs2BwzrquM0ihDff
	TpoU8qWMA3VD+syYlnLytUSDY9VwTE37kRhjd5FzbI0A4DA74bThQDoA9atCs4Ar
	RTYFgED6b3GZoz0ltglT03n2NHAAr3BMJZZ3W3zhXTO8yqeBNlV1TeY5qGuGVnnJ
	oLyTfg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgyg5mp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 04:16:52 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-139b62317d0so479563c88.0
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 20:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797653812; x=1798258612; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hpCBzhA4bjypk3uBTNu1orBoDXHZlbe+z68pk0oBp8M=;
        b=HkL+UWJUJFEXayFk9crSll2CZNu7kcsOK7eWnc+EH/uOG8ueOkbT8mkpAGDrsM3OZL
         U6ka1g9DkDHV3+vQfTsm4HhakEAkkeuhvZM+rkHaCoLJ9OMMnm7DzpSkoEIBuX5kZnt5
         QFikxQaSuKGnB6zTaWJh8JYvWXZpbJKyewMEg553LAFm3aDezo2q9Z9smYpSEMnyOUqi
         KCFsO05LDtb8n+KLRwIIBrYXIJJGKQUkuRuFc9+dz8XuUOPNETFm1J1QfRwGcl1YqXUH
         7Lo1KBv+vj5xRGokUPxeUV6fUbU5qTzhNvzd0uD9UfRoBW1v29Cl+iHlt8R5GcBbbPCw
         QwhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797653812; x=1798258612;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hpCBzhA4bjypk3uBTNu1orBoDXHZlbe+z68pk0oBp8M=;
        b=dQ5AfZTK+Yfx9llvQ7OjvUIzIEMRHobdGJzCTUUY1J2lwS0EcA8aZv5xdyWT6vpmF1
         K6sLJVy0A8GUqQGLrYR5cap1LffpZeRXEzX7EaGhkVqTw/UDg/t5hO2CmapbOfZ7i37r
         ChBqakW8nq5dI/5JmPOvEgiSwV4AXuOAh04HBP2569NLlV0FhbUEUdsL/CdY1JrZneqM
         2d1jQP5g+IIc7gteVmaikpSBE/DMnztZWfpeLAlxCo4L3DSkXQO8kj1gDOW+V3FsOHvL
         uXq6PFAt0ioavG1yfgBMbsOFFjieI54J+cLX4/l8yEBs7Me2PsNHslpO6qFtNwcbjQzt
         5FJg==
X-Forwarded-Encrypted: i=1; AL+hErHCeU+T5daVTn3jYlEI9sbdCVn0q1CnZ3AUaA2TIM3rNs+iQPnZieyjaqP53nQ4PIKss3d4RuvHmQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGH9C2ggaXMTm2CisnANyUZMk9fLtgi7yVYfUkR8p55yQjQpVw9
	FChyP9stSRmrX45mXuAwatSYN/1PaAXTxyK0lm3XuwAjaAO116paV/3DPi9yfl+9oZEuS/5yDHn
	wWbL2j6rptADfr6UN0ykO9OhDllRBSZw7zIqwz8c4tV4Yg2YCcP9ivwy3J+lfQw==
X-Gm-Gg: AZFdTZeeYGaJY7MzjY9JGQawXmhwBvxCIKI2QynVxy+OWux3/j/2062B9x/0FxB7YTO
	7P4D+SKoifgHN6/wcvCHutP8Jk1CijBgFdtPj9iXPGXysSNlaY3xQw8v2VvpW95Emyho/klgdV+
	rdP39M2Le4KAilNoINh+xHbPgumBIOn8WPXvqdiaLuNzLzajrCV3Nb10bczHm0/mATvU4Aw+KJg
	ZVXOdxUibI+AV5scQVzU7cEgzEJFAPPgyFv4fP/vxzSgCVg2YW/X4LaPCSK66ZEsl3QyRYULfUc
	LC/E48ZNi2em7xzfwVNP7KjslY2ZjqaDwgx57hlyvHXbIL53btfCWMTpt+6df6QXfURQtT0nQh7
	xtihTPHRc6p42zfHlPGMuYhYo3JBv+fGs0SC2tJZKTnaUs/OdNVZI+VjMlXf7vGpgRZjHaUboZr
	zm45mAvycR6aTdhFoKFK0LIXcgxj0llrZmXcKI2uMbrcQq+g3mkIAEWL+27Pl53a2VBvMDn4+/B
	SeYtejBfl8N6uiBjA==
X-Received: by 2002:a05:7022:b18a:20b0:1b3:b455:93db with SMTP id a92af1059eb24-1c1c2f55c3dmr320133c88.24.1797653811173;
        Fri, 18 Dec 2026 20:16:51 -0800 (PST)
X-Received: by 2002:a05:7022:b18a:20b0:1b3:b455:93db with SMTP id a92af1059eb24-1c1c2f55c3dmr320069c88.24.1797653810571;
        Fri, 18 Dec 2026 20:16:50 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm2061809c88.12.2026.12.18.20.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:16:50 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 09:46:33 +0530
Subject: [PATCH v3 1/3] dt-bindings: interconnect: Add Qualcomm ipq5210
 support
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
Message-Id: <20261219-icc-v3-1-4ec48fa6559b@oss.qualcomm.com>
References: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
In-Reply-To: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX/95usWlGlB9X
 vASYD9b0dd4z7pIZMtJ0DJ12/tmBm2n5vwR9xoQIHVP6YNWXLM/4/YPPBoDphkU+D/QaxTSQvQT
 W/N8REsZIMsUBjqQz9ZnNB64FUFhZXo=
X-Proofpoint-GUID: Xgd-Vxq4CTIz2h6jYmtbOw0f-vYGKGcm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX5+X8iMN5TaYX
 ZLohAokATfgLSL4oGGpYo/OdZqlSqKa+IgextSsWmyfbvOGgLOaH1shWIrbkCbAEjRX5HirkpV4
 8myp9dKYQWLlTkp7mgPahJjV1mLGmgca6tSeSQtJg5oKGmjTTOAioCHRA3i2sxECL1UOlDpp+xj
 JkNu0E//93AqUetKBPLXX34Dx3GcUPUUfwxYW/Ri5///3WWVg7Jl4sjJLzcQ9g7iMH00YaGg/tA
 zpNLx+om9dvlGABCieQmsAnPjh09sXT4aOXZfcJxMNzeWfEfPu4KXTOjmHP8sEBlY78Umcbi6Vn
 ly2rVikYLKpW+1Bpw/fjX/I4iHOGAwS39CmQnB1LIugvXwFZ6D5eEkJQzV7K7wGsHxjtnSsYpPE
 zXMcxu5qntR288CoXNImGf0hbnK0xLqb+fH1DaTYbOpENOtyJUzhJrKgzduIINw34+e5SXrvToX
 ug005dwT5ySe5WJtjqQ==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b260534 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=LXs94aH5GLyjx-_FEpEA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: Xgd-Vxq4CTIz2h6jYmtbOw0f-vYGKGcm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190016

Add master/slave ids for Qualcomm ipq5210 Network-On-Chip
interfaces. This will be used by the gcc-ipq5210 driver
for providing interconnect services using the icc-clk framework.

Acked-by: Georgi Djakov <djakov@kernel.org>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/include/dt-bindings/interconnect/qcom,ipq5210.h b/include/dt-bindings/interconnect/qcom,ipq5210.h
index 44f8d35a372a..370d7dc7ceb3 100644
--- a/include/dt-bindings/interconnect/qcom,ipq5210.h
+++ b/include/dt-bindings/interconnect/qcom,ipq5210.h
@@ -15,4 +15,15 @@
 #define MASTER_NSSNOC_EIP		6
 #define SLAVE_NSSNOC_EIP		7
 
+#define MASTER_CNOC_PCIE0	0
+#define SLAVE_CNOC_PCIE0	1
+#define MASTER_CNOC_PCIE1	2
+#define SLAVE_CNOC_PCIE1	3
+#define MASTER_SNOC_PCIE0	4
+#define SLAVE_SNOC_PCIE0	5
+#define MASTER_SNOC_PCIE1	6
+#define SLAVE_SNOC_PCIE1	7
+#define MASTER_USB		8
+#define SLAVE_USB		9
+
 #endif /* INTERCONNECT_QCOM_IPQ5210_H */

-- 
2.34.1

