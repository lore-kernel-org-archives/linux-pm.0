Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603430;
	b=epNnyg7W5wwC5DmJ4+bA+M1vDO4QxZKcdwFLAT7eZgzkfTtblwJeRImW1OAQdliSrCdU
	 lOjQvKJAoNcZ8DgQufhZojsKbYzNV9n82N7ux9WcpwZFaAiLSL+jUP66Bc8wosI8J9y5H
	 yg7YceY7H7toWhS8Apc6n6z/h1GMNAGteNynI9GTCthqVkqNF1NdREP7hqGmHWrR5XWA5
	 2u2D6xzuTWK2QCBWZYhMbVfz1wGeYGVIWOfPi3Qh+6B9g6TKSgtSPtuK2RIw+up10vrAt
	 FD796/D7UU6QND773YSqs/i9DejAk4NEseaSwIskq1QGtxcPM4YMlKY5GBb947JUFRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603430;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pBfZZhxSAGnb4uBp+chr41MX/W+GYtAKng3OOa93Yfk=;
	b=Z3rP53bETdLE+znLJARivJnrCW19uXvFXWyK3BHR+XdhYlIyE1AM0ayxbz3FGbhVM0M8
	 M3jrwsR/Exo3qjxG6cDAacgZP8LxsB62TJvL+KtxTfFErZA/GW1VPA3DF7LsNXAnkpVDR
	 f7DjJ0PuEpILMZWr1Nc0Uc5qZLHrPOVdsf7oxtszGmkEJuGXRxNM1sSoiHWQ9ioNd1AVn
	 kLdMT41bIdudfdZhCdKHCF80dyCXF8dzS9oK/Wo6ZEjW70lTTtPSDI+Q5Q7lRYoyAbmyA
	 yuJSVxFs72TE106bIym/O4ORWy4086aDVzhPDNC11j0A58in2Vggbj30RCUPs5MqHnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jKvijaiW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+yoani+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8395D606A331
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8395D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jKvijaiW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+yoani+
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftpV2075176
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=pBfZZhxSAGnb4uBp+chr41MX/W+GYtAKng3
	OOa93Yfk=; b=jKvijaiWpE6/Se2BZ+m5AKV1ZXcd+rEeKa8AZMlvjoVV/1VqnH1
	yEAOoF4f9EgmKdX8ssIg3NISPB30Qhim3q9KBKYYSSVB/Z0BA4ZTfGMKxPhut8gz
	PNmZb57QYRlB9czET0sgZU520/3Z/jr/VDwQ4jb3Rf5LraJ0j0/frzLoSKXUN+9D
	Q5ec/2R9M5kMEjxZ53y4CJR3Hud0I1kVlGiGS0326fxh2DBKnqraZi5NIO/X+j3j
	g3e4ZjgJ21mXMNXOQcsyvsiHJIE0XK/Vu/HBMx+OJiCG4LshghAucoPgAqREKIGe
	MdGzjcBwKkboVq6SCym6xifOTQi+HZpGKfA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5aqc1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:08 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-98a9c848bf0so252540241.0
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 06:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603427; x=1798208227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pBfZZhxSAGnb4uBp+chr41MX/W+GYtAKng3OOa93Yfk=;
        b=f+yoani+J039a/uVu2K5/ffWuQ7TQv9HgQoiPxNa6z23ISTlGD9o0iOXujdcCUOsSE
         Omd3+ZBVU7d3eChZ7up2PMPMbT3nUVLbGb+Fj86jfc33nhmAdF63kwNIqYlWaUUbYLBt
         bYSdAmI2DWQuf++5OVKOzM96c/1hjibnNoqJ+wGBO17rad0LWwXZo/nuYZ025iSEXvDk
         oFYeSI0S3yq0Xfk4w4GWKwZq9GhZZMDOFBjT8JNMsTmPNhYSdQzsBMhDMttVeXWhL3IX
         fi87NROu5cOkox9plANBRClThiO8jBArgCVsLrEbRmQnUAijz40tpH/X+rar+gjiyUHS
         0gzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603427; x=1798208227;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pBfZZhxSAGnb4uBp+chr41MX/W+GYtAKng3OOa93Yfk=;
        b=PO49lqLTRe5JE9Pv8X8Ba1oHOmmZRyJurIak8AlLaOhKHo3N1NT31+wL8+SJWmAp/H
         O7NVOfE+Bjgnp0407LTz6uBUO/mMTHCqVxyItMwAKmpy15/v53kdDczbriQeULdWOdWb
         T0RpLMl3tWP4L0K33qUqPdcN+cvHpVikN3hPq1q9M/gHtC8Wzz661B5RNpbeOEg4ij3O
         qv7Clzx3Aux3DWKlje+Jy6mcq3X5nYdO2YEtiREyOW9OrtT2H1pzyXrg+VJqtshipITm
         v0QJEFpKLd3OzWTgqp94OFG3O40O64OY+1KXYHhx2UnqJPURLePHp5JsXj7AAz66DKHt
         4O5A==
X-Forwarded-Encrypted: i=1; AL+hErFTzfMKTlzbaW+ARk7B7BxEhClMabeKkKquIHkbq/RXwkgeoFPEwPKwAx6KaiM4gkAwcVkZoOK3MA==@vger.kernel.org
X-Gm-Message-State: AB4q+uESWgE5WkmDsbf4z92IdSCMg34noTXxbY9QWj2M8hCN267pgD0U
	J4G1i3z4vB2pvwSaJKwuWIVkny1oP2RmYJ7F9rOIfSqZ/1pfqq7EmauseO0cUIGlwmmp4fWZuxA
	p91x+sAYZWFY+gi6rm8QCIFgPWJbcWQoPgwGd/OgAwSEqmTpy7/StCfFwLnzEmQ==
X-Gm-Gg: AZFdTZeQ2fGgRUjmmcEoQq5P9ZX9k+IejnjIhx769c3Jl39H8X+wBlymawub46T+qOv
	mZRNRcuHWc48rkRHuvAynOKgNdtwoqKOh4e2XMAexc6TydolUIAXuMsCcUHKxFMSOY4pL9ZT0uk
	JOZ6AhuniHxFA4ddxT5sfU7eyNbJE5jqegcJEOAJGg0qP6sFxBdWtpJ6KlM9H8L8DlUG2P3oZQI
	xHC88tBGITzeTUufYpsvUjR2XO/iyIFoIjqx/PD5gz9XKM812zPO9A3Ir1D9wWFqrPbbQgs69EY
	lw3Umqh0jJS1vb2djGefE3xzUykIY2oAz6rSTcJ5WpOinXus7S1y99ZWrCXnU7+eTNBHvW/b4zN
	M5N+KEZTiqGNvHdgv/nNGO+EhE5NZ9zsqN6ZhhUvpVWkHh1mUmxCpiDIARRg/wVBawfR3l82Qvq
	eZmJTP6EyV
X-Received: by 2002:a05:6102:3f45:b0:7cc:285d:4df8 with SMTP id ada2fe7eead31-7dd6c18b682mr2517718137.12.1797603427203;
        Fri, 18 Dec 2026 06:17:07 -0800 (PST)
X-Received: by 2002:a05:6102:3f45:b0:7cc:285d:4df8 with SMTP id ada2fe7eead31-7dd6c18b682mr2517652137.12.1797603426571;
        Fri, 18 Dec 2026 06:17:06 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:05 -0800 (PST)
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
Subject: [PATCH v3 00/10] Add the Qualcomm Titan camera NoC interconnect provider
Date: Fri, 18 Dec 2026 16:16:54 +0200
Message-Id: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX8y7N90fqM55V
 m+FPcO1+REMYf1TBKMBLca+Ee4zizYM7ckzGIwqbz4blr0uA+0yFDvW5SQYmYvJGCPAcHyJUDi0
 LY9sSlwJycVl0MNCu8xRFlttlF9iUv/ssmzixESiYhLlwu8Bepp3YjdAWILu8lMEdpsN+YxdHCb
 oqdq7+X+mXJ3g1KlvuQrmKRTFMzM+lDiJGLW7fkFSNmGS/Ni/NUw7JDx41ODWNx1OOcRa1+AVI1
 X7jX1qmvRUZ3x2Fqc858aYzxkNwQccY1bpWNEQOeeD8qj7oG74t/LACKWxmzTeb7RyPTeCs0OHN
 vhbtRGEhNQFev92xM9dEK/qqi8izO7pd4BnsZjbGrwZm3aAjMYk2EZOglVBoAOzMoWRBJA66uXz
 O9MAHKgO79rl8nJWnTetGHhyAHrxyuTRQadb+2TctktE7wxunAAlwJICAtmpmwW/Iz2ds4hT70H
 sopegvzK8PsL6E56yfA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXwnPK++Vuut2I
 u5xmQvWxYv0Gw7qDyyyCbq3dQNZHsWDBQD78Iutxm6J5osk9a6TU7aJ/AMW/leh/ZRZmKVaRhoO
 cAFfrzX2MFdWBP/focMFbExSXgnvz8c=
X-Proofpoint-ORIG-GUID: FpfYoaM8K2Balb32WSvXCMoyE_6XTZal
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b254064 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=_pcIHWUoZRUQl-som4UA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: FpfYoaM8K2Balb32WSvXCMoyE_6XTZal
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180056

Camera drivers can set a minimum rate on the shared camera NoC
clocks. The interconnect provider lets clients request bandwidth on
their camera NoC ports and on the camera AHB path. It uses those votes
to set the AXI and AHB clock rates and select a power rail level.

The series supports SM8250, SC7280 and SA8775P. The AXI rate follows
the largest bandwidth request across the nodes, divided by the bus
width of the node. The AHB rate is one fixed rate. The provider uses
OPPs to vote for MMCX on SM8250, CX on SC7280, and MMCX and MXC on
SA8775P.

The provider programs static QoS settings on runtime resume. It logs
and clears camera NoC errors.

This series depends on the interconnect core series that adds an
optional commit() callback:
https://lore.kernel.org/r/20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com
The provider sets the clock rates and the OPP from commit(), so the
clock and OPP calls do not run under icc_bw_lock.

This series adds the provider. CAMSS and JPEG client conversion will
follow in separate series. CAMSS still sets the camnoc_axi and
cpas_ahb rates directly. If a board enables both CAMSS and this
provider, the last rate set wins. A follow-up series will move CAMSS
to votes on the camnoc paths.

Validation:
- Ran hardware tests on RB5 and RB3 Gen2 with next-20261210, the
  interconnect core series, this series and the separate CAMSS and
  JPEG client patches. The tests were concurrent capture on all RDI
  paths, JPEG encode, and both together, with repeated runs. The AXI
  rate followed the largest request of the active clients and went
  down to the lowest rate when no client was active. Lockdep was
  enabled and reported nothing. The kernel log had no new warnings
  and no IOMMU faults from the camera.
- RB8 was not tested with this version.

Changes since v2:
- Moved the driver to drivers/interconnect/qcom/, with one data file
  per SoC.
- Renamed the compatibles, the binding files and the headers to
  qcom,<soc>-camicc.
- Reduced the clocks to "ahb" and "axi".
- Use icc_std_aggregate() and a bus width per node. Dropped the
  margin and the minimum AXI rate.
- Dropped the minimum vote. The slave nodes are linked to the
  mmss/config NoC nodes with icc_link_nodes().
- Dropped qcom_cam_icc_link() and include/media/qcom-cam-icc.h.
  Clients use the standard interconnects property and icc_set_bw().
- Use qcom_icc_xlate_extended().
- Set the clock rates and the OPP from the new commit() callback.
- Restore the old AHB and AXI rates when the AHB step fails.
- The interrupt handler returns IRQ_HANDLED when the device is off.
- The error logger is mandatory. One interrupt macro for encode
  errors and one for decode errors.
- Return -EINVAL when the match data is missing.
- SoC data: register names from the hardware documentation with a
  REG_ prefix, sorted by address, and named SBM registers.
- Dropped the Reviewed-by tag of Krzysztof on patch 1, because of the
  compatible and clock changes.
- Rebased on next-20261217.

Atanas Filipov (10):
  dt-bindings: interconnect: add the Qualcomm SM8250 Titan camera NoC
  dt-bindings: interconnect: add the Qualcomm SC7280 Titan camera NoC
  dt-bindings: interconnect: add the Qualcomm SA8775P Titan camera NoC
  interconnect: qcom: cam-icc: add the Titan camera NoC driver
  interconnect: qcom: cam-icc: add the SM8250 data
  interconnect: qcom: cam-icc: add the SC7280 data
  interconnect: qcom: cam-icc: add the SA8775P data
  arm64: dts: qcom: sm8250: add the Titan camera NoC node
  arm64: dts: qcom: sc7280: add the Titan camera NoC node
  arm64: dts: qcom: sa8775p: add the Titan camera NoC node

 .../interconnect/qcom,sa8775p-camicc.yaml     | 127 ++++
 .../interconnect/qcom,sc7280-camicc.yaml      | 147 +++++
 .../interconnect/qcom,sm8250-camicc.yaml      | 132 ++++
 arch/arm64/boot/dts/qcom/kodiak.dtsi          |  59 ++
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi |  39 ++
 arch/arm64/boot/dts/qcom/sm8250.dtsi          |  44 ++
 drivers/interconnect/qcom/Kconfig             |  15 +
 drivers/interconnect/qcom/Makefile            |   3 +
 drivers/interconnect/qcom/cam-icc-sa8775p.c   | 107 ++++
 drivers/interconnect/qcom/cam-icc-sc7280.c    | 131 ++++
 drivers/interconnect/qcom/cam-icc-sm8250.c    | 127 ++++
 drivers/interconnect/qcom/cam-icc.c           | 605 ++++++++++++++++++
 drivers/interconnect/qcom/cam-icc.h           | 129 ++++
 .../interconnect/qcom,sa8775p-camicc.h        |  17 +
 .../interconnect/qcom,sc7280-camicc.h         |  21 +
 .../interconnect/qcom,sm8250-camicc.h         |  21 +
 16 files changed, 1724 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sa8775p-camicc.yaml
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sc7280-camicc.yaml
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sm8250-camicc.yaml
 create mode 100644 drivers/interconnect/qcom/cam-icc-sa8775p.c
 create mode 100644 drivers/interconnect/qcom/cam-icc-sc7280.c
 create mode 100644 drivers/interconnect/qcom/cam-icc-sm8250.c
 create mode 100644 drivers/interconnect/qcom/cam-icc.c
 create mode 100644 drivers/interconnect/qcom/cam-icc.h
 create mode 100644 include/dt-bindings/interconnect/qcom,sa8775p-camicc.h
 create mode 100644 include/dt-bindings/interconnect/qcom,sc7280-camicc.h
 create mode 100644 include/dt-bindings/interconnect/qcom,sm8250-camicc.h


base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
prerequisite-message-id: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
prerequisite-patch-id: 5a0d5879ed92306e36f8c38abce15c91a602b1ba
prerequisite-patch-id: b36d818b7760053d4178c3b1b16fd3adf314a0d3
-- 
2.34.1

