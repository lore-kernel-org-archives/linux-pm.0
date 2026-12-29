Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566279;
	b=lDGX0/LcYf9zC9WLbax2r9MTE2eHSq2akx0Uvw9Yp5xMvlgS2IyMXd9/OdD5vN/WC7ZH
	 gVMrfVMwgv9c0B5eDpX9UZmzNraeggwawWXCKIzWD31xzkMG0CiGaGeeZ9trf2bxyws9K
	 aq8X2RBfIanSCEpp+GOhFMRkNhIX658587uIo3h1LbT7IFGvXX9v2aAUlOyYwNAH4dtae
	 02oCgZ7HljoGddpU1dLwhfLKTo9SLkqrKfCRU5Y+5Ul1j6RHXf5rqbPeybI4/GpouCvi1
	 qJOe/DXKcevWSluSQzLJlxzgAXnCgSCz05WG0uVGYeCgQYR2lQVZln9rN8uNkEJAcjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cey5pM9oW1qdsiUmmA4JCs2CO9meHRBmaTxVQmETXVg=;
	b=DEqE2d7tf5d154mDcGYeZhiU7/dauIv3MVXjBJHFyyzOb56QVKIOitwRxvSqiHOitJ5o
	 uXsZ+ZmE46LLZ1XDl/FQOb9S0pv31JBzrwGctBa/L2hQzNsATYWFX+IKUvwGx0/4ouCSG
	 v3dvmp5t0UYzfO8UYkJbBjXWCiNsA3j/BhAEWB183zinnEDk1GZeBHLy06S/MY7J1ZEFE
	 FzQu88tR1lsBMfiuZ9wB0LXhSzWO2nGX9YK9veZKtPMllXk0xR83vfmuAlUme6Dzy02lN
	 w0hWgvGslkxL0TbXkufwXcH4frxv67JVBi09nJJnWf5kBpCa0XMwEZoMLS0PjYH7lHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m+jsSdaz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hF/LWvME";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5E6606A682
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A5E6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m+jsSdaz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hF/LWvME
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGCFdF3643084
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cey5pM9oW1qdsiUmmA4JCs
	2CO9meHRBmaTxVQmETXVg=; b=m+jsSdazIPIvbnhfwQPT+VNoUfbwiAsd0VQu5G
	lewdpZyk6imMWzeTr6VM3uIHc82jcLPSpnCm3/+/3illZ9r67mZ+bPQ3uAEE8D/h
	aki2tT9pWSgq8MR+SV7+bDoyxcBa1yx6A/NEwNhXeXyVKi2UBVmGR+nfJ6kazf4s
	gnHQuotmJyccghLJ48fzrw7SnfQpIt71HMYi6OVgbrgteB+8nBrlObOE+FbItW0R
	DyhROPk0OQnASlqdfSLItKzaq6ydPREr7MSJt5ikVpNGZs28Sx7abfjrMKHzBQK4
	jlQzZOo2xMpbHlXcTD8pxc7ywPfEkvkzQ3i1tTyECEmILOcg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juphn5104-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:37 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9308eafb465so365853985a.2
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 09:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798566276; x=1799171076; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cey5pM9oW1qdsiUmmA4JCs2CO9meHRBmaTxVQmETXVg=;
        b=hF/LWvMEb6AYXkyIGhuRRsoikxBEpW/k9yXQcD4zCvkmPH5WZeMCExj1ihap1ElmPe
         fqoY/2rModS14Gwx/2dR5MVHwQkPhEcCtoVOF1flQ4gF8xdbxQH9TwnSrsH+nRbRvHA/
         y+ZFPYoHwhbmgtbSQJbIEz6A4WdybRCVNduP5DuSjotSGIcCA4hESIjyuAi18T5lXs0I
         bIyMrOsBGdsyuTsbHDVjRqJY5CtPjIP8xPZ+phOST6VtpwEU/Nl2SPEV++QZ+xa47F8q
         XFVhsvUjfGRsUtxap/++SDJR3416iRHdNqDpBohfIlxTJ3H2NvQeN4EL2Ku3tMjtEKcN
         Qwuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566276; x=1799171076;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cey5pM9oW1qdsiUmmA4JCs2CO9meHRBmaTxVQmETXVg=;
        b=d9OZkXIyIXnjhFc0VZ2l2X/dbKv7lwyKiV+L5lMVE6NDNOp4ErNvvXjxaZ/lxPtpbF
         9RLFLPHjnIoBaQUEg1wDZ4+D+2cfiHn3VZMbAaqrO84JGvBch+kdswhId8siiaIYzEWD
         vYPb9lj0QvZz6FkIvY4+VzfVhM6nXi+iSXWO4KdU2iICT6533F/qK9S68ayxmWaX5gkC
         9qCQFXCVDyeISwlDtLV+R4Q8NLl9V/KbX7V+ZT8BHYLA1PPmsxy9/FnoX+MRF2Bu1D7U
         2pB8r8bJ503e0MEdGKACJfXb0gw2cUekbo7yc4paNcQ8iRycd86VaogGe55Gsz/ab317
         C/Ig==
X-Forwarded-Encrypted: i=1; AL+hErF7ztLO0NGP7TMDnd7q1nmrrNQoAcfMJf7mrYunet2RuFMI15gmpiaC5eqXZ2+nV9RtAcnviwCnEA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEf/yCQdjIsHS9SslI2rlc8BgvtETwmJflnLieFMrY26Vf9+YFd
	v+pYOXhmrY10T4aeCYgprDt3/KFbf3QyTQ+BlNORQS6zdOoGZehTSsHrTlvJBMPkC8ztzfAOl5I
	MZOqVyHD4qaGFaxnm8IGsfoeB+qPF9wLogHUMiRqK8FYe/ncgg/6yCTId6wBHnA==
X-Gm-Gg: AZFdTZf1Urse0ZOuPiUG2pAE8Hw8R2qoVQjQ65tVV0+Y75rheY+YZy8qCCyztb+EgdI
	xZHKEXA4nLIFzsNotge95vQnuzJw4q+8f9u2yM6aYOGFhx06drSEpx4I+AZt03JEFc+RdL2umFV
	dms7E2OyoVfMF897BlvvGYgfGTVkc0N7FPFqTrDBOT0MPvkpYCXSlcgH/3vNZj29PVfv+hYqmr9
	zGiEd686QEjUQ0KE6Tgkb+Vw8lO3KweMx8w4NUFOV0Mj+5TRkC4DIVOOv14XjQEyBbhIDIjKbv8
	Q69qG/5H0ACwE6Ky9OfIZ/ecTDELp+ywwOsY+oKFYwjh3VEKU518MHirUOyuEWpHLmdxaLVSfdH
	T6LLjPZgKugRTU2gnS9GOVQdy2RZo6FGEUwPPLJ4hj7m5fKL065vOpch4LdAkfvlE/aLS89N2/W
	KfOuPHxFA3+JMeF0U0nCKb1BUBvQ9z2gaUObxCBWZJej9QrFWv3mW8gGJBBZgrAgtFwmuCGH68
X-Received: by 2002:a05:620a:31c8:b0:952:6d94:d8bd with SMTP id af79cd13be357-95629264354mr3622411185a.3.1798566276484;
        Tue, 29 Dec 2026 09:44:36 -0800 (PST)
X-Received: by 2002:a05:620a:31c8:b0:952:6d94:d8bd with SMTP id af79cd13be357-95629264354mr3622407185a.3.1798566275904;
        Tue, 29 Dec 2026 09:44:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c755fac11dsm177544e87.34.2026.12.29.09.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:44:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/6] interconnect: qcom: implement support for MSM8998
Date: Tue, 29 Dec 2026 19:44:16 +0200
Message-Id: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHDxM2sC/23PTW7DIBAF4KtYrEvEgPmZrHqPKgsYk4aqjhOwr
 VRR7l6IF1WlbJCe9Phm5s5KzCkWtu/uLMc1lTSda1BvHaOTP39GnoaamRTSgADkYxkdouOJiDs
 hcPDaKRCa1R+XHI/p9tQ+DlsuS/iKNDeiNU6pzFP+eY5bofVeyytwwUkOXqHqgyH3PpWyuy7+m
 6Zx3NWHtQGr/CMk2P+ErEQAsChtHwZDL4jHtmSO16VePm+bs+BL5K2U5n1nj8EKiMYZ8lKhpgB
 ofG+VAdsjam0HEbWhij1+AS3AaiROAQAA
X-Change-ID: 20261019-msm8998-icc-8009da583105
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vladimir Kanishchev <grenudi@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2823;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=DYBdSjRXR/4nCEJzh7ELdOWDsuXLiBbi7zbLs4L9nXA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM/F0Hcmv8L+mtPFVv3ogMQetkiLXEqnazbZVa
 w3NGl0xqgmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPxdAAKCRCLPIo+Aiko
 1cleCACd0nHRy/vzGWKfkYJC9tk3hRwUS4aHgrAwq0Fvd8lRMfZZkdOWfBzhGa4Z3l4JUrxw0jf
 gB0KH0axBVwfUCXxxHtXYtuK08VXwh4/REm4skrAUyFWujLcOU/kefLItmQZcgM/3IfNu8ikZcO
 Rw26uXrHCn7nsUrbhXrc/sqltMpPcYkBZ7gz/kNFjYuE5kHnK1btZqZBEE/N19SN3/ExEiiQ6xu
 Zydkl0tUu4yWQNWKGCFU7ckR/lf91UqslJygKrIgV1zciIBJeGfAfTqZa4zhhDTU8ZSrHwv9hXe
 HxKGtp+CUmzoRZBJkctc8lWamsw3j1KUn0LWaKosaCNZQyKW
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: vAPM5s1hF7oPMSlA-jhkuuSv4aCFvBXl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX3PVLpwGa9yFX
 dYAxRVLhdt5gV/pbo8y5htL1HaWGbRslMkhdDw4ayW2kEsUvJzFQ5+gI2YFgGZ/1mNPKZQdYMy+
 JCkzEggXNiWH++MkQr/f7zdSGSy2xNs=
X-Authority-Analysis: v=2.4 cv=OYMNnRTY c=1 sm=1 tr=0 ts=6b33f185 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=Jv-6QjQgvjO2qsgLzGoA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: vAPM5s1hF7oPMSlA-jhkuuSv4aCFvBXl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX+j3vvaeY9WLo
 VyryJwQPZ2A+wdwCJcOei6IAZ2tgTmhavDPwsNk1TBaBV8vrcrjK6/NiVNu2iD/a5P8Xdkt8R+u
 eOhjJQb4V2MUtrp+pgaepfAiBSteeImUFss692Ca6gq9/zdQlSc4dLphHsGhReB8Ll/tGpy3MLP
 2gMd1sYQt1Pzta7ZLbAcJ1j5soBeAZ6xGYXu5FQd04wcZjcxpzX1RuR4OUyelwojQdQYjV0f0ra
 sLrConSrMqm3d+3woodlzy52zVOjhJKI0fnnpxH0iLob4ZpvuLSY7kx78uc1JAtOIhGr7np6qjK
 ruz95YqfHAO1TURD5kXxA5jAoloG2TPIIrP9zJfhLjWgpjE5KijfVwrMxFshmLSqtnzvYKgEYFS
 YdpJDVZgXaOKCbvUn7k/JAiq03oegnyhwVkcV4vHmVBSLKmrtii6dy3no8KZbKjJB/xmOWK5lNH
 RdQC7RJiukFDUAFTU0g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290070

Add bindings, driver and DT bits necessary to enable bus scaling on
Qualcomm MSM8998.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Bindings: described the MMSS AHB NoC inline in the child node, required
  reg, dropped the Tested-by (Krzysztof, Sashiko)
- Driver: limited max_register to the mapped regions, corrected the
  crypto bus width (Konrad, Sashiko)
- Driver: constified nodes and descriptors, dropped unused node IDs
  (Sashiko)
- Squashed the DTS patches, dropped the Reviewed-by given to a part of
  the result (Konrad)
- Added the interconnects for the BLSP I2C and SPI controllers (Konrad)
- Added the CPU BWMON, so that the CPUs vote for DDR (Sashiko)
- Rebased on next-20261229
- Link to v2: https://patch.msgid.link/20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com

Changes in v2:
- Described the MMSS AHB NoC child at the top level, named it
  "interconnect", forbade reg on it (Krzysztof, Sashiko)
- Required clocks for the clocked NoCs (Sashiko)
- Used plain of_platform_populate() / of_platform_depopulate() (Sashiko)
- Made qos_offset signed in qcom_icc_desc too (Sashiko)
- Added GPU OPP bandwidth and an SDHC2 OPP table with CX levels,
  dropped the SDHC2 config path (Sashiko)
- Switched the paths to the RPM tags, made CPU config paths active-only
- Added the vendor BIMC/MNoC and MDP bandwidth coefficients
- Rebased on next-20261216, dropped the smd-rpm and duplicate vote
  patches, both superseded upstream
- Added the CPU route to PCIe through BIMC and the PCIe paths (Konrad)
- Link to v1: https://patch.msgid.link/20261019-msm8998-icc-v1-0-c2da3934b6c8@oss.qualcomm.com

---
Dmitry Baryshkov (3):
      dt-bindings: interconnect: add Qualcomm MSM8998 NoC
      arm64: dts: qcom: msm8998: add interconnects
      arm64: dts: qcom: msm8998: add the CPU BWMON

Konrad Dybcio (3):
      interconnect: qcom: icc-rpm: depopulate SMD RPM child NoCs
      interconnect: qcom: icc-rpm: Allow negative QoS offset
      interconnect: qcom: add MSM8998 interconnect provider

 .../bindings/interconnect/qcom,msm8998.yaml        |  193 ++
 arch/arm64/boot/dts/qcom/msm8998.dtsi              |  290 +++
 drivers/interconnect/qcom/Kconfig                  |   13 +
 drivers/interconnect/qcom/Makefile                 |    2 +
 drivers/interconnect/qcom/icc-rpm.c                |    6 +-
 drivers/interconnect/qcom/icc-rpm.h                |    4 +-
 drivers/interconnect/qcom/msm8998.c                | 1974 ++++++++++++++++++++
 include/dt-bindings/interconnect/qcom,msm8998.h    |  133 ++
 8 files changed, 2611 insertions(+), 4 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261019-msm8998-icc-8009da583105

Best regards,
--  
With best wishes
Dmitry

