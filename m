Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035800;
	b=T7/PhgHfUMNf/ztlZJ9i6/06Neb+s3RlA9V7qnGYnaJkgZ24+PYa3ZP/SbBEZ7GC8YrV
	 oyJHIVWiybOIuWT1hqq3i+p2/Gzu4JTJTYbMxUKNLESga2cwUHCA1m1kkEFNfWUcuavHn
	 XdHfmzsMLR21NbhU1BKy3nMNuH4V13Ql1+iB39K3Xvx+XWJGq8agPDCXW5guAPZJnTecY
	 q0tswRrm6gl7GXV3WovUEJbf1G1y3rum8zg0ybXXWIhykm8sHJMCRgIbJVV0j5W2bDRce
	 vPGJr9W08wtLP8exyLZIPUv2V92rNeGfCLRxSRrRrSyoLebHihaaAYnXj3Kv18LH23w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ej6PCgJE3ZhJBnOfI8XODB8g92rd6+eHiMAmNjt03NA=;
	b=MBeuhy4emJGhV3he8vqy+DYMAqj6D7MjL/IX9QGvUtZT6pxU733IFHrvmBD5sV+TyzpW
	 kVB3KruWMET1PWkpR6Z8NTmepmqyZ878XzndjjBTbSbbvBxOwmtE0tYjULYSjftxc63/p
	 vwwImXXc/2MmDyp3i1jiUSJJx31t9yQLsRrXWCibiXUHDswKaw/pjFPJFnc0eIlnk1bcL
	 SAbV42dLpFxarOGbAXpFTJsAyWFBqYUDeRk7RVVzF9T4Sj/wGaTol3aFwVjS5fbEBywre
	 q4vmhXp5B41huzH6TOlKvRB6ffl5AxH5NIbRgEpVJsLg+JVZzQIP7ocA6bWnRy3MkZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="eW/CCSgU";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f37ggM+1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA8B606A32D
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEA8B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eW/CCSgU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f37ggM+1
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Uslj1721319
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:49:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ej6PCgJE3ZhJBnOfI8XODB8g92rd6+eHiMA
	mNjt03NA=; b=eW/CCSgU9620wJoWMVMCB6HDdtKkKfb9o9PNoE4KIrE6ETBaKba
	yrw9s+Nh+kM2cg0YP+kl4udymZ2d+SuFUG/SAgKfa4XdtSQkl7V9myWCSHL1YOy7
	rSmsKhxqrpapfMsdHWJSkr2X0u9nDwsiO5Pj1JIi0Y4nA/C1WUAOEIiQUzwfOjW0
	hhxVN4kKEpCwYs+Ui1AIt4zrfDSEK3Dt4YZb5EP4R/nGi1aMRuKjT40YGixzsN2i
	ChoIX++QVyVjXSl6cQDj8kHycNRfaA4KtZ+RXE4TndYRXAjSbbWc8+AfcH03dPG+
	k4VeUNX1HtP1vOzB33wG4TzmCUZYV5yMLkQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfrsj9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:49:58 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844cb60so1673664785a.0
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 02:49:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035798; x=1796640598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ej6PCgJE3ZhJBnOfI8XODB8g92rd6+eHiMAmNjt03NA=;
        b=f37ggM+1+wTIk72C28wAqc3sDeewaGfeQbAb3rnKxI2/JLl9/vZjmCoPF6EwrQoSsn
         6Wnj21WCPpPIKQbs1uE48YKQj50+ia3YhKldjU+Z+og5ZOZj8NH2N1E0WB6x191LZZtM
         h/ZLvCwja6DBLDaFVcGQOUefSglzhBOIZbN7X3Q7BO4mGQnn7ZMuD3beQaYp8R/N1Wsq
         D9FZ5AcgABWAvW4nXeXj8mgQf0rFyhRkkS7Y+/s3U9d0XYfYYDbM4LJRAeanbIb8eGx4
         ex5/oOiN7lEMYCUwaYm99qz0JAnHxB+i3+oZu3wzFdraBd8kcx/V8aHaPqMPSyr2sOe6
         S/AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035798; x=1796640598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ej6PCgJE3ZhJBnOfI8XODB8g92rd6+eHiMAmNjt03NA=;
        b=U2ZSj86CBjOvV51roebcWOruir5QyM0HQt1qKeaEVSGoVQudRULK6ke0hCA5JmWQ4Q
         pzajzuVzitJ9Bu8Hpcs6qT5QIveKFtl+gw/FojqIGCnAncmC/AfKERy42YodRDvmqj7u
         Vn+Ytz2wJ6NloaR/TUKmirzx1iOwdh98KL7oWfQb3XGgHLljgRldj07Ws35Gf5hh+/c/
         HtQg45WndmokoTjJGP5CQY/Za4AxzR9Ohn2GciscqgZ1VkisMfqe/3pFOxJ6V7VfG3LO
         odBeH5P3tIpcLWv56c8SfKW+FsNUz+BbWacLbtmJ0uEGT6WZhdhEqPYoxFwp1B3RV1tn
         YKHg==
X-Forwarded-Encrypted: i=1; AL+hErH8nlM3WGuDjaVyha3xxSFte7x1UjIjFdthQ1eq9rwewHsF5fltkbR/YCXTTl9RC98jzikCMQa1Ig==@vger.kernel.org
X-Gm-Message-State: APuU4Z+KF0g57U7z5B4GPIWMMegqWgfPSS8Bj9ULRM5/cIv32OcopNfv
	yeVXndamqjUpRM3602SvT+TsJUwWX7ExuNxF6hbJp7IuQTLUv7PlngYkYEe5nEOSN9OkDwbR74S
	SWM/0fUcD0ICb21ZPUQUPoyc6jOVkZCCXeQcceq97GMU5plS2ORdzLgGX0z2JhQ==
X-Gm-Gg: AZFdTZeIFsPaC128/pA2nJKwwb7i+EAHF259QNcAHQ7WbGQKlMsik5FzUQoyhPPkgJN
	ikPX2BBTxSSqugl/uV2u7bZJNobRdzRi+lyCInLX1Gu4tj6ZALHQejMZQuuVr6d2aMzQboezxB7
	TLfp4DsuZVXK/9Ujg25uqxKuz1hEpj88m1KkgQxjyHt5BywSzBDM1TeCouiT+SPpO6jOlnjcH62
	HkXKEsgI9WPq23pZHwPi8sJzJtw2JJKtUWPThBiRdISrQkMfO+Qme86Kh2extaVgo3GbysAKy0l
	LhMBxedrJoHfg3SoowmKGPIZnIz6mWzXuGAWWVlJtQbow/qeYI7fgNv3FObSEauab0MF++eUvNI
	CYoyXglzPwed5IDqiF60Gy8HHrfL1o4ilTBHv9vMf2T9MQDbX+YKmRhqup37wpJ8PRVOgfUvQqg
	==
X-Received: by 2002:a05:620a:408b:b0:949:3cfa:8592 with SMTP id af79cd13be357-949b35acb46mr5790685085a.17.1796035797908;
        Mon, 30 Nov 2026 02:49:57 -0800 (PST)
X-Received: by 2002:a05:620a:408b:b0:949:3cfa:8592 with SMTP id af79cd13be357-949b35acb46mr5790681685a.17.1796035797412;
        Mon, 30 Nov 2026 02:49:57 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.49.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:49:56 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH 00/10] Add the Qualcomm Titan camera NoC interconnect provider
Date: Mon, 30 Nov 2026 12:49:45 +0200
Message-Id: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXw+hH8Po4KSaQ
 /ES6A5ZBA9Fph4dA6jDAn/+6o9dSYx9rst1TnNrgZPqt/7NmV6QACm1IWwgkTE9hV7vO91LUrcc
 AH1btrhli9l9gpKPAzqYMJ1O1c5VGfM=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d54d6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=-eNaMT1IT4K17V96HlYA:9
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: kUJKQF8bJ7jfZqPQKgmKu6dkjU7VV54W
X-Proofpoint-GUID: kUJKQF8bJ7jfZqPQKgmKu6dkjU7VV54W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXweV0Z3B4EdsO
 A2quwLMfQY+T1yeY7ukwbXLh6FATUWKEOlmc9fkD+s/Me4THbfQcYlvmz+8t+8nIBEx8+rWMeoR
 vBLYuF9OG3PoOCiufW+Ts7u/jtvX3HqLtSHfnPTrrwiCPxJNv0DqADxl8urqWmOQwdXLIyIbzn2
 ALH1ar/tN3W2y0oUrlsM5YiqkVoCCFN9hZLDImZajc6Sj4d9sbomFDtzojY4nFRn6A94GsNJQx3
 jBKi55fZ51u/z0XrFgdq9xZ245cP36sdh/vQukXXrNvL5TpLU8x3HvEKysS7dfjHSwmiJTK9OhD
 ltAp/r88Xm4nzyuN6TZZYohkTCZMaooXUsryabkSpU9l5xVt9Iza4lB4/5xLYBT2XxJNzQOLqgw
 vr73WbYxmwpbX0rc2R2RBI7ZzUgwvJXSVgiiy6i8xilPTkCNMFrZb3S5Ttn8qOIVzCAgcR0Z1IO
 LVxjM9tDaFTShhXwB+A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Camera drivers can set a minimum rate on the shared camera NoC
clocks. The interconnect provider lets clients request bandwidth on
their camera NoC ports and on the camera AHB path. It uses those votes
to set the AXI and AHB clock rates and select a power rail level.

The series supports SM8250, SC7280 and SA8775P. The AXI rate follows
the largest bandwidth request across the rate nodes, with a margin and
a minimum rate. The AHB rate uses fixed levels. The provider uses OPPs
to vote for MMCX on SM8250, CX on SC7280, and MMCX and MXC on SA8775P.

The provider programs static QoS settings on runtime resume. It logs
and clears camera NoC errors. A client can use qcom_cam_icc_link() to
resume the provider before it resumes.

This series adds the provider. CAMSS and JPEG client conversion will
follow in separate series.

Validation:
- Built this series with W=1 for RB5, RB3 Gen2 and RB8.
- Checked all three bindings and the RB5, RB3 Gen2, Lemans EVK and
  SA8255P Ride DTBs against the camera NoC schemas.
- Ran sparse on arm64 and x86 and checkpatch with codespell on all
  patches. There were no camera NoC diagnostics apart from the
  checkpatch notice about MAINTAINERS.
- Earlier hardware tests used separate CAMSS client patches. CAMSS
  capture ran on RB5, RB3 Gen2 and RB8. On RB5, a forced IOMMU fault
  produced a camera NoC slave error and the next capture worked.
  Hardware testing of this series is pending.

Atanas Filipov (10):
  dt-bindings: interconnect: add the Qualcomm SM8250 Titan camera NoC
  dt-bindings: interconnect: add the Qualcomm SC7280 Titan camera NoC
  dt-bindings: interconnect: add the Qualcomm SA8775P Titan camera NoC
  media: qcom: cam-icc: add the Titan camera NoC driver
  media: qcom: cam-icc: add the SM8250 data
  media: qcom: cam-icc: add the SC7280 data
  media: qcom: cam-icc: add the SA8775P data
  arm64: dts: qcom: sm8250: add the Titan camera NoC node
  arm64: dts: qcom: sc7280: add the Titan camera NoC node
  arm64: dts: qcom: sa8775p: add the Titan camera NoC node

 .../interconnect/qcom,sa8775p-cam-icc.yaml    | 163 +++++
 .../interconnect/qcom,sc7280-cam-icc.yaml     | 160 +++++
 .../interconnect/qcom,sm8250-cam-icc.yaml     | 149 ++++
 arch/arm64/boot/dts/qcom/kodiak.dtsi          |  62 ++
 arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi   |   6 +
 arch/arm64/boot/dts/qcom/lemans.dtsi          |  58 ++
 arch/arm64/boot/dts/qcom/sm8250.dtsi          |  49 ++
 drivers/media/platform/qcom/Kconfig           |   1 +
 drivers/media/platform/qcom/Makefile          |   1 +
 drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
 drivers/media/platform/qcom/cam-icc/Makefile  |   5 +
 .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 638 ++++++++++++++++++
 .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 146 ++++
 .../qcom/cam-icc/qcom-cam-icc-sa8775p.c       | 116 ++++
 .../qcom/cam-icc/qcom-cam-icc-sc7280.c        | 143 ++++
 .../qcom/cam-icc/qcom-cam-icc-sm8250.c        | 136 ++++
 .../interconnect/qcom,sa8775p-cam-icc.h       |  17 +
 .../interconnect/qcom,sc7280-cam-icc.h        |  21 +
 .../interconnect/qcom,sm8250-cam-icc.h        |  21 +
 include/media/qcom-cam-icc.h                  |  26 +
 20 files changed, 1932 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.yaml
 create mode 100644 drivers/media/platform/qcom/cam-icc/Kconfig
 create mode 100644 drivers/media/platform/qcom/cam-icc/Makefile
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sa8775p.c
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c
 create mode 100644 include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h
 create mode 100644 include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h
 create mode 100644 include/dt-bindings/interconnect/qcom,sm8250-cam-icc.h
 create mode 100644 include/media/qcom-cam-icc.h


base-commit: 3dd8c790a7b7027abdd568e36db5e82ffaea7c77
-- 
2.25.1

