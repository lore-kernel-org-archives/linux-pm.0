Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713800;
	b=Q7iCnzmKuwk80mbJlaYV3vkgmfLCcXtjd+gxzfaovbzdrXwqxYnmg3btlO93YR2LeSM8
	 caERpHl0yRIAUIInN0dvux9uBBTl4PczxwRq1Zs0n99W8qBnh7rEUPe2HDXfQpYVvk+wk
	 iQQ99gpg1vGBzngDLyjlxjfLCnbNU/dTx97t95whCXCZytvIf34RhuXRl88xld9sag+18
	 eRwoX5Bood26vpFtuDmGfW2vx9yw8lN0byQHYbFabh+lDcg3vTOKch80iIQ3dJXApaeHf
	 Ny2ijXKxReYd4HtM2Z0NI8oSbf9CVZFivz8tyKeLuF++RYSSjvz+edvrFHWjD0MGJyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=t2mBfbhbUzw9FwalGCYGlLKfwz9LxHdYA6bmz62hIJs=;
	b=s6nU5fl+IMh0gwiSoblWYlLI7SsxoLF109AmaIUspCPqEyo4l7g5DSx3fZ+7vzuOYVnv
	 224VK9YVSirI/gI273l1xEvlDobBVGXHMbwgwVt3vvbKIiIvKzHCXrg6l83Fe2xassro+
	 8AYW6CTsgtSlIRv52dP/Q52L7FhTRqOyt4HPtogyElBzIVU9zz9mxulW36EyOPi5SNGdy
	 dJfMVPki2/il/M+CbpDIT23gRthk4RiB3rvmHD3kU2jhbZEJDUiqjHNmqD71jEtpGD5Fj
	 xMzWoA1XEQdEJGj2icCBKkDxYmHfUBzIbCzTqOyHRuon4y2DoF/9haPNi9ug2XHtdxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nvHGW0Jq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zn+1SLVj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0282E606A685
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 10:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0282E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nvHGW0Jq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zn+1SLVj
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAaVr01498008
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 10:43:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=t2mBfbhbUzw9FwalGCYGlL
	Kfwz9LxHdYA6bmz62hIJs=; b=nvHGW0JqWlCTAzN7l9czTbMCMANfK05MOGHP48
	fCjfQol+ZzI/3lOhBCeWcwaKOIJFVGaFJ7QkJB006kFlzv/FZUVqZXNwKlacV7uo
	FrQmziWd1snjwgQr+yCpXRSazoFdIH1g5TQC87VoSpBRvS9lvGAYgeSjEmCkfZc8
	uZjZ7leifUf/E2Ap1iNGrlimqcHsjHcJv1wj1F+egeOnlws7x7v2xI63mzYMkWtm
	3tZwjr5HHONL8paPmwTL5zpGUm1wNEPyg91hGCHmZeONHwUesVzUwrtweYgkewqd
	2btw8604aGe/hisaacaJBlbqYxXCz3zWpJ5KFV9ydu+A6ogA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5knm0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 10:43:18 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bd0c3dc3d0so591578a91.3
        for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 02:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798713798; x=1799318598; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=t2mBfbhbUzw9FwalGCYGlLKfwz9LxHdYA6bmz62hIJs=;
        b=Zn+1SLVjM561tRYVSd3CqLz4kgwAaoxnitTmk5703qPwtthr3AapAYew2clhkINH0x
         fdH9PL0Z3dihqYWW7OMEQAHlOH/DXXkd5Y52RE36eTvxM3RRvcQhW7mruUS+Bzy6EnAa
         A8rBXHWCjVzEgWI9LfqDR3wUy4L/ZZ3U2imV+9KoJQJRBRrP3q6tuSYKhvIcxTHtk24R
         nH9Qxq5RxopxeoCMrWx0dxCrkxaC17VsdBQ2+IJj9P60V96UGNe6sgg93p6rRa87oQ2Z
         x59KMpIuW+wy7OVETiuvb+ipwed+fXIfsYm2zenjAVtf4jpRccR/b+sWaiVgjWVr9wCA
         7PZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713798; x=1799318598;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t2mBfbhbUzw9FwalGCYGlLKfwz9LxHdYA6bmz62hIJs=;
        b=lgePLvHu4sqtH7VEeyB17YCN+qBS2MaLqp/m+sTx6/gQe1GbQGPyrJVvUW5ngVVhkZ
         2v2f3eMr56a1FOnKiv2GIbBu+i0NeiF/epQUsRrIOn2S+VuhcPLJSQz6yfLLClqp6XdA
         0Nw3z4BhD7M3IY8sQGio4uI4WLs9mXFwqTgTP1fVXv+plqESIGRLc1RucnS6Kqm32Kl+
         zvBDSgJ26WLOkomTElR0i+89UrckpDtWXzY05CIZm/ngjC9fNPgXDutuhJtbj8LOXA44
         5qW+piHnD6UN7MhFNLvaR5XnWinUFYpUUbKK6gFJMgMfWq2VbbRQ0nxY1GaQkOerTvuS
         f44w==
X-Gm-Message-State: AB4q+uHBa5S+B56/RUlGcgTuHMMy40NncKJ+rzZ2jwwsQlxJQDsPRpo7
	DDao4IY7YzbUlaVYP4YOgCecs7Rr5XFxE/lyHkXkY5xj17RcU6EKL8MccFgM6co7eSWpL4d47vA
	x79plyyKN7DIu0nHa4aCVOB3TD16/7SHgNy76Z6+tU1k0XZGm01fHOXA94JGbag==
X-Gm-Gg: AZFdTZfBJwMgJIulfa3QW8BSvc3b2AJL6atSVdo1999Sl2FMk4B7bxmC29qNUMelprC
	maazQgI0F9AkNZ7m0LTcaUeIj8jt62RKJ/KmthY+oSMD88i0pbabPhIqRwo5DLPeJOZn3iCWUto
	i71euNU7B2uTQV45t6FR9r2BDI2ZoMoY4wsrwLXDI+PKZG9KU1l4yb/UEL1GWgblX+vskEubybn
	tSoN2QunuHtSQdIrVtkDRalW6tHGsYadyQ47HkiXX70wQSmLA1JCk+jjIvjr2TSQKDHc7BhM7La
	3JoCtNFy/7I35zWLyK+3QqzOCVscmE5LY1C5ovCCAGXf+ViQ6xr35FURqMO+oofqqC1d4A+I8rW
	CeSpn0mhfP21hSax1g8P0EiMVuL7hjrJjBqurECEq4cSV+AjpvsOOCNy1IHx3iCkwfVEG5xw+c6
	PumhU+XUqibHmQTw==
X-Received: by 2002:a17:90b:3f4c:b0:3bb:aa61:3bf7 with SMTP id 98e67ed59e1d1-3bbbb486d31mr20446728a91.19.1798713797724;
        Thu, 31 Dec 2026 02:43:17 -0800 (PST)
X-Received: by 2002:a17:90b:3f4c:b0:3bb:aa61:3bf7 with SMTP id 98e67ed59e1d1-3bbbb486d31mr20446702a91.19.1798713797135;
        Thu, 31 Dec 2026 02:43:17 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm59935444a91.8.2026.12.31.02.43.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:43:16 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Subject: [PATCH v5 0/6] thermal: Add hardware-binned trip point support
Date: Thu, 31 Dec 2026 16:12:52 +0530
Message-Id: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAKwxNmsC/3XPSwrCMBCA4atI1kYyiW1SV95DRPKY2IBtNalFk
 d7dtBst6GbgH5gP5kUSxoCJ7FYvEnEIKXRtjmK9IrbW7RlpcLkJZ7xkFUja1xgbfTmZ0FKP0qB
 1niFIki+uEX14zNrhmLsOqe/ic8YHmLazA4zxhTMAZbTQvDIoUaEt9l1Km9tdX2zXNJs8yMQN/
 IsQsCR4JpwsvWNSaKzUH0J8CACxJEQmlFTOl4heGfuH2H4IzqolsZ0eQWeMdc5YDT+IcRzfyDJ
 n5HYBAAA=
X-Change-ID: 20260917-thermal_bin-fe7becdf0e17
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798713789; l=5698;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=gmpMsJ5I0QqIFthbgfd6Hd74KZgpcBJa+eChni7kfpU=;
 b=DMm6jHimewIUAygcvsz7SEWikM05X+sWqpzN5MfTcFoE7RlLzb8vMPFzelRdXfSr3UzVNpkbQ
 KdhhbAGvzyACKS4Iuvw2CD67PrDlHn3x4AQk4SEKCfoBVrIMDD6KZgB
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-GUID: gQsWYZqqWnhFr0ixmxivagH42erOBGHk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX7J8jW3KrECLN
 2MET5P3XDm6tNU8HP11YqptJF8mAMCQzEX1MQ232H8oMAGYwR/r4l6jvTA0brEVWZtF6XYa5s1A
 8LHdfFnzV3K2lifAF6ST3KAtTUiV604=
X-Proofpoint-ORIG-GUID: gQsWYZqqWnhFr0ixmxivagH42erOBGHk
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b3631c6 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=OGjWj8McAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pSY2RR6nMrxUicIE-LoA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=UYjydHh6ynBBc6_pBLvz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX82JT76rw4puq
 dPm+GXz9UDQAITJHUwx8YsQNVQTlFO/kMFK+N9uIVC+wC0q2ivnn1lJRHqPGHgIbSiHthBoTW7I
 QV5bqxJj5kll2NMpZHhjzFClSnngBAmQZma3jvD/03mrEDoJ9oR1h5BhhvTNZL8L19SLwUDdI09
 5xgl3ivZNoPngix+tGf3Dm4eQDWy0yS5dt2VokmdU6qM+L6QG9vkB6IM5DtUkdcICK/CgwcpsEw
 46IvIFnE2gwLOWb5jI8pT4XSlx/a/N4wHt/KymRZ3Q8UmyiWdvegkmYFZy2tcXv5b1dsDRIVCkE
 dONEuX4eeViMyWL/fYJEVkJoHOG9HIVaHKgIzOlknY7nsfNU1UaDVTjiPvJxeV/eDnNKXYBnc7O
 ySyaHzZmmRDtWFjDKuMriTOTzscGxisTq69qNpD0kT99tjxRaRt98kU/KDi0VcubQJIsRfToy/n
 ZyLqaa+Ecd5poOpsQfA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310041

Some SoCs are available in multiple thermal/package bins. The silicon is
otherwise the same, but the package/bin determines which junction
temperature limits are valid for a given part. This information is
programmed in manufacturing fuses and needs to be reflected in the trip
points used by the kernel.

At the moment this is difficult to describe cleanly. Board-specific trip
overrides can handle individual cases, but they do not describe the real
hardware property: the limit is selected by SoC fuse state, not by board
identity. Duplicating thermal zones or adding vendor-specific trip
properties would also make the binding harder to share across platforms.

This series adds generic hardware-binned trip point support to the
thermal OF parser, following the same general model as the OPP
framework's opp-supported-hw property. A thermal sensor driver provides
the decoded hardware bin when registering a thermal zone, and the OF
parser uses that information to select the applicable trip data.

Two generic trip-point properties are added:

  - thermal-hw-bin:
      one or more hardware-bin mask groups for which the trip is valid

  - temperature-bin-millicelsius:
      per-bin trip temperatures, selected by the matching
      thermal-hw-bin group

This topic was discussed at the Linux Plumbers Conference Power and
Thermal Management microconference as "Thermal binning support". The
discussion covered how to represent SoCs whose valid junction temperature
limits depend on package/bin characteristics. The approach taken here is
to keep the DT description generic and let the platform thermal driver
provide the hardware-specific fuse decoding.

LPC discussion:
  https://lpc.events/event/19/contributions/2245/

Slides:
  https://lpc.events/event/19/contributions/2245/attachments/1885/4034/LPC2025-Thermal-Microconf-Amit-Tj-Thermal-binning.pdf

Qualcomm TSENS is added as the first user of the generic support. On
SC7280/QCM6490-class platforms, TSENS reads the jtag-id and feat-id
QFPROM cells and maps them to the thermal hardware bin. On
X1E80100-class platforms, TSENS reads the i-temp QFPROM bit. The decoded
bin is passed to the thermal OF registration path before trip points are
parsed.

The DTS patches use the new properties for the affected Kodiak and Hamoa
thermal zones. For the standard bin the passive trip remains at 95C; for
the elevated bin it is selected as 105C.

Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
Changes in v5:
- Keep scalar trip temperature as fallback. (Rob, Sashiko)
- Error out on missing secondary TSENS nvmem cells. (Sashiko)
- Link to v4: https://lore.kernel.org/r/20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com

Changes in v4:
- Rename temperature-bin to temperature-bin-millicelsius. (Rob, Daniel)
- Add min/max item constraints for binned trip properties. (Rob)
- Fix thermal OF bin parsing and error handling. (Sashiko)
- Fix Kodiak QFPROM cell unit addresses. (Sashiko)
- Drop Hamoa GPU trip overrides and using thermal-bin approach. (Sashiko)
- Link to v3: https://lore.kernel.org/r/20261113-thermal_bin-v3-0-878df6eef8bc@oss.qualcomm.com

Changes in v3:
- Add minItems/maxItems constraints for thermal-hw-bin. (Krzysztof)
- Return -EINVAL for invalid trip types so -ENODEV remains reserved for
  skipped hw-bin trips. (Sashiko)
- Add Reviewed-by from Krzysztof for the qcom-tsens binding patch.
- Link to v2: https://lore.kernel.org/r/20261031-thermal_bin-v2-0-d76fd073ae98@oss.qualcomm.com

Changes in v2:
- Format temperature-bin as separate DT cells. (Konrad)
- Add min/max constraints for temperature-bin entries. (Sashiko)
- Drop the post-registration hardware-bin API. (Sashiko)
- Remove CONFIG_THERMAL_BIN and make hardware-bin trip parsing part of
  the thermal OF registration path. (Sashiko)
- Keep hardware-bin selection registration-time only through
  devm_thermal_of_zone_register_with_bin(), because OF trips are parsed
  synchronously during zone registration. (Sashiko)
- Propagate -EPROBE_DEFER when TSENS cannot read the hardware-bin nvmem
  cells yet. (Sashiko)
- Link to v1: https://lore.kernel.org/r/20261002-thermal_bin-v1-0-5a29be7e8ec5@oss.qualcomm.com

---
Amit Kucheria (6):
      dt-bindings: thermal: thermal-zones: add hardware-binning trip properties
      thermal: add hardware-binning trip-point filtering support
      dt-bindings: thermal: qcom-tsens: document qcm6490 tsens
      thermal: qcom: tsens: add hardware-bin trip-point filtering
      arm64: dts: qcom: kodiak: use thermal hw-bin trips
      arm64: dts: qcom: hamoa: add thermal hw-bin support

 .../devicetree/bindings/thermal/qcom-tsens.yaml    |   8 +
 .../devicetree/bindings/thermal/thermal-zones.yaml |  73 +++++-
 .../driver-api/thermal/hardware-binning.rst        | 119 ++++++++++
 Documentation/driver-api/thermal/index.rst         |   1 +
 MAINTAINERS                                        |   1 +
 arch/arm64/boot/dts/qcom/hamoa.dtsi                |  34 +++
 arch/arm64/boot/dts/qcom/kodiak.dtsi               |  44 ++++
 drivers/thermal/qcom/tsens-v2.c                    |  16 ++
 drivers/thermal/qcom/tsens.c                       | 189 ++++++++++++++-
 drivers/thermal/qcom/tsens.h                       |  26 ++
 drivers/thermal/thermal_of.c                       | 261 +++++++++++++++++++--
 include/linux/thermal.h                            |  32 +++
 12 files changed, 772 insertions(+), 32 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20260917-thermal_bin-fe7becdf0e17

Best regards,
-- 
Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>

