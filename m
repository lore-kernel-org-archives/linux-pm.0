Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427861;
	b=ham+mgo+C1b5P1Bnf/K3Glapn14Aas7+EbVDBu5/wbM+VJmxoVF43so3SnUrmGgO3UOt
	 qjveSUN/Dht6u9OqCKjpui+4jce7oJB6nU0hMalb7bTzMIJUjPZwTYJVV2K1Jg5azi8qs
	 feLPfVwkN00Hrz2b6y2TuFPw8+uy+vdiSQKbhHU42hBbK51Lo1+UVD6Gh8dvXEFr1NY7G
	 w4OReD0y/WVEuwNDtl//GJz2KUOA6y8tOIT97tycVhAInEUIGeQkW+WGtNawB9o9m/814
	 6lM03Y7UkncUnIY0dqkBbbVDbQttkqsI8PDDch1VtNwOdiKPjgWVk2b3d3OZM6KtP8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Q3C0PlagcQk1BlH2IhruBFEGkJBDPyVoAR0gHKxWBCw=;
	b=ijUpGfek6dbwcrJD7UjgJWosKxE2clZwhJTKjQlsJot/L+ZDZQLh0ABuYI++/NCFoz9H
	 qgmXgSaoel9GTrEBOpssP1eO9zzlKfGt//aA3IIeqTpbTZL/5Of/NQXAM4s2xrzNJUvrP
	 6mCbF2rXPSgs+WW4mWX9fTeKd4r59wTsRPhYuiHLVHyMftEi9jHzLFGlZUSomGPKv0Hfs
	 I79a9zW4wm3Mk83ACUxXtqo4maw4noiNRdXzyeiKbFUHt8XRByfJRfWiWiPPF69im3UMK
	 wRTeyDeSYKIG0ypzNiGHxYIuMBGA4lrby5ksZOOIed9OHcJWpj5MFXP4pGh/dJHLu5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ejuEhSip;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TTLPVbRN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8F7606A32D
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 13:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD8F7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ejuEhSip;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TTLPVbRN
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb3RY102213
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 13:31:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Q3C0PlagcQk1BlH2IhruBF
	EGkJBDPyVoAR0gHKxWBCw=; b=ejuEhSipnjemZmqW0FLThgHi1zuLz182BegP+w
	3YdAcfq2dcbtAfiBskRVReM1CzSL/ki9tQTM0+1j8Afy+w0WIqXrx96TRvaRgssD
	HYUHJxYud3+6lUMHiMJ+V3955amGynk9MkkC7IdNigZRSKkJ6IFyQpXDBYmHYRom
	LHpijauvmDAVzZPePR1DcaATFRbHC46pxgbgiyyflceV94DgH0RdUnqwQMTlQGCR
	zLkExrGjeRxn/3h/zeHEWYqM6sA0mbFyKYQvbbZnkpK1myy1Jua4rnaixDHGZIJt
	3iO83Zbz4q5uhMzBKJfCZo6pvfWCzZd/dwhBtzZG4L+Xd3NA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsrjww-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 13:30:59 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so1884919a91.2
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 05:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797427859; x=1798032659; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q3C0PlagcQk1BlH2IhruBFEGkJBDPyVoAR0gHKxWBCw=;
        b=TTLPVbRNwEttWoyTiVx5DJ2M/IlTKqChn+l1nj85w69PKroBiSMKGFI+SeubeMAOWh
         Q72PJHImf1P0MeTGTXuEal+HjttVV98YmmShMPo4qRb6QrtRLAhddxtyVITxB/cCT69L
         /JbGevubJHxCeNcW9L5Yz/tGtsLBU0v+2eOzj/BJrVNwyZseh5oDZIbW9M7KLRycOwNC
         dzdQDWgS870E2B8ey6oDGRL5QySF/vRfKLJL8y4riA6NHD0kcAgdRyyfFdC6719Vlu1A
         4cloHJ83cDB23juWQcldEp6CCsJIDNFZkXMROgMaDev9+Vrq8/OxF4L6Wh8MYdBj8kIC
         6jiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427859; x=1798032659;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q3C0PlagcQk1BlH2IhruBFEGkJBDPyVoAR0gHKxWBCw=;
        b=lNYoWK5WHH8WSGfB228KkRNG2CxTmTTX+rcFhQUGhnc4tJO2nGYTlnwx9Qzgp9stvA
         oRcGLEEUyvVjErY6cC8JpujtyQCKz1rMeZ8560D7e6ce6erP+RL1QNF7XHMXCrqINRQQ
         ZHq+Nw3jxUf9LgPq+jAf/x38paC2z9sRPrm4bWDa3Hd0ZcaduGJ5ZBxE66S6zBHWUznE
         Lc4miNlB5r9G6548FpTlO7oJtjvtkC6lmOlV7mC70Rth9cQO7qReIlr3CXSOn5x84ylr
         LnJ961iTPCdryPRKXVBqsJH59i776GuzXpsD6xs+otF8105ugYLbS8OyV5uhghGUk8qB
         UX9Q==
X-Forwarded-Encrypted: i=1; AL+hErEcXeSZ3Jq4CFTZLc4C7ha7M3UZiYA+KmyhTG+ABHJV0TfdStehP1a9T+MC9OMgTEf0YsmToprXKw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGls1EXyFcAdZU+uoVI7nzUxDcCS7KpBcmsk5nJPt4Qwf7BC5Yt
	VVU0Rz8DoGkqfljMUCxuQvE8BDZTDGDxMB03IepLOb2TAjYkJZFitHxpMBfTCv++Xn2NWn8llkR
	TpYwEVh/61apcOO9WvbaEHqLN2ass0Wsul+LZk+LuVDuDL62pKAQmRsKbrbPOdw==
X-Gm-Gg: AZFdTZd3oL09QIAvrcyWJNj8Xfl/4oxCHa1oFS67pq4ndJnX5N+H5YsI4QUCaPpVsue
	nw2xJbaL70zORs4i9Xf0iVYGrJAr1/zxvy3VdLLHLYbvDvHQ1sELZILzqu/a7CuNpaBiEf2haxp
	OEOX2gVs/BAtBYDmS4YI9wLYIgTp2bmoG5hWW2m5tpciPG4RYCtZdnn9ScxRSuLHQxmqt95bmL1
	Ijbx99zUr/zrLLPamylQ+r47bi0qfNUPFuQ5O3CaAKQpy26JYq5e6koghDCreiJ5zORG5tJgbNb
	8H0uPwUqUi0sHXmd+PRonP6N5GyuOEcdW1F47L29oHy2arh56NK3NCIanbPYwVpXhmEJYE6DQSZ
	5V5I/GMIQcwm0a48xoZRbhXrtmTSOHU56o1hwq1VbzMXSvyqfD5shmx0vDLqA97P18aCifIx2uK
	EoPn/fG0p7cqi9+9P3m5E=
X-Received: by 2002:a17:90b:3841:b0:3b4:916d:a141 with SMTP id 98e67ed59e1d1-3b94ca22df1mr1774397a91.67.1797427859106;
        Wed, 16 Dec 2026 05:30:59 -0800 (PST)
X-Received: by 2002:a17:90b:3841:b0:3b4:916d:a141 with SMTP id 98e67ed59e1d1-3b94ca22df1mr1774335a91.67.1797427858419;
        Wed, 16 Dec 2026 05:30:58 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970567fsm5126638b3a.12.2026.12.16.05.30.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:30:58 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Subject: [PATCH v7 0/3] Add Qualcomm SPEL powercap driver
Date: Wed, 16 Dec 2026 19:00:43 +0530
Message-Id: <20261216-qcom_spel_driver_upstream-v7-0-f278b31eb4ef@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAISSImsC/4XS32rDIBQG8FcpXi/Ff0eTXe09xghGT1ahaRJNZ
 KPk3WezsfZiyW6ETzg/5fBdScTgMZLnw5UETD76/pKDfjoQezKXdyy8y5lwyhXjVBWj7bs6Dni
 uXfAJQz0PcQpousKAlsw2KIWxJM8PAVv/sdqvbzmffJz68Lk+ldjtdlUpsGpHTayghQYByrFGt
 5V86WM8jrM555HumA9ywxO/g4rTPZBn0AhEVQptWdlugOIOasr3QJFBKaQD2lILDd0A5S/4zyK
 TzCBTpaq0Fgor2ADhAWRsD4QMUs6ldRI0wNYP1SMIe6DKYGMqp0rJG8ftH+DyXYGA45xbNf30Y
 Fm+AOKYpIdzAgAA
X-Change-ID: 20261206-qcom_spel_driver_upstream-a5741cbe43ac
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797427853; l=6430;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=DademmpjRvC8Xm+wshOwySX/syJM29kd9yEGbb/hJps=;
 b=+FsfF9ovvn1bxIV+UVtigKQlaIzWJwZFflaOASD26wxhw73jZXaGB++nR6TekeR+u4TZu0hRV
 yP86iR6XdkdB51dLaLl1YhtYlUbfPe85TbsVUfnbbEnGIASKQPZsMuE
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b229293 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=CNPjIqumcPf3v6C_RMAA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: BobE7vtPGcRh3XtgAynDFbz4sPZaOZyL
X-Proofpoint-ORIG-GUID: BobE7vtPGcRh3XtgAynDFbz4sPZaOZyL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX7OnAakR+PW92
 XvgM+++ZiS7a+LsoP4eCPd0PiErilk8e6gkoHw6jjaUa2kxq5xa2HXjMZN9ZgZ3QZNvUlfanoJg
 Y92r3eMyPe0v3J+PtRXbPG6Jtu7pQ1sSfh2dPzJvbyzuNdoTRgE1QcS4k2zOk2YzEu0ozxP/oR2
 XUuG8+DHV+T+PB4wUWhkyG4sGC+i/gWIAw6DtpZOA/wMWPegDRHNwHO6i0nPaLzzfNQvE7IqMey
 MzuS+mnpbZzl2QyEWc3ldJ5kE8RTtJ0k+O3yzC/WhxUol3627rFa9C6RF6p5T9ZllhaAyrYlPUP
 4aCxipQsvQnbn2l6TdBfgmBtp1RDc01JLUJZLWiSFaHecWK9231cSYtwnMGJwMWzpCTaAXPJN2R
 HUnzbKyxjrh/mCxvnQ2E70o+ybzCL7VfPWRoSOTYPBvYaWrmYMDq55WKADqVO8nFeY5GFbUbLpB
 74tmviOVzy/6tUczUHA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX/Ev9LeykX3J2
 qoKTSuj1XQLyOC7+sVywcLeExPZ9sB5jmMAX9J3WJ6O5TGq7kuBmQ5PSkJMEqJ07ZBptgjZDKxW
 XKOL0UjcfOQvVn1bQIOi7ta1gNKB6nU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160053

This patch series introduces support for Qualcomm's SPEL (SoC Power
and Electrical Limits) hardware, which provides power monitoring and
limiting capabilities for various power domains in Qualcomm SoCs.

The SPEL hardware enables:
- Real-time energy consumption monitoring across multiple power domains
- Hardware-enforced power limits with configurable time windows
- Support for up to 4 power limits (PL1-PL4) per domain
- Hierarchical power domain organization (SYS -> SOC -> subsystems)

The driver integrates with the Linux powercap framework, exposing SPEL
capabilities through standard sysfs interfaces. This allows userspace
applications and thermal management daemons to monitor energy consumption
and configure power limits for optimal power/performance balance.

This series is based on top of the powercap hierarchy patchset [1], which
is already part of linux-next.

[1] https://lore.kernel.org/all/cover.1793666444.git.daniel.lezcano@oss.qualcomm.com

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
---
Changes in v7:
- Drop the Tested-by tags from the DT bindings documentation patch.(Krzysztof)
- Link to v6: https://lore.kernel.org/r/20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com

Changes in v6:
- Dropped the platform-specific zones (wlan, mdm, dgpu, dram) from glymur powercap hierarchy,
  keeping only the accurately-named sys/soc zones for now.(Daniel/Troels)
- Link to v5: https://lore.kernel.org/r/20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com

Changes in v5:
- dt-bindings: Added Reviewed-by from Krzysztof Kozlowski.
- Removed unconditionally seeding POWER_LIMIT1 for all domains.(Sashiko)
- Clamp a non-zero power limit or time window that rounds down to 0 to the
  minimum representable value. (Sashiko)
- Check POWER_LIMIT_ENABLE before extracting the limit field, so a disabled PL
  reads back as 0 instead of a stale previous value. (Sashiko)
- Simplify energy counter handling: drop the hibernation snapshot/
  restore and the software wrap accumulator for the energy counter. (Sashiko)
- Scope the Kconfig "independent power limits" claim to the SYS/SoC
  domains, matching the dt-bindings fix. (Sashiko)
- Expanded the commit message to describe the driver's architecture. (Daniel)
- Replace get_pl_ops_offset() with spel_find_constraint().
- Thread the power zone hierarchy template through OF match data
  instead of hardcoding Glymur's template.
- Removed single-use functions for freeze/restore.(Konrad)
- Fixed a u32 truncation issue in spel_write_pl_data().(Sashiko)
- Link to v4: https://lore.kernel.org/r/20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com

Changes in v4:
- Reworked the driver onto that generic powercap hierarchy API.(Daniel)
- Single self-contained qcom,glymur-spel.yaml moved to Documentation/devicetree/bindings/soc/qcom/
  and dropped the separate power-limit-controller.yaml and the power/limits/ path.
- Moved the driver file under powercap/qcom path and added MAINTAINERS update.(Daniel)
- Added hibernation support: spel_domain_pm_freeze()/spel_domain_pm_restore() snapshot and
  replay per-domain power limits, time windows, and cumulative energy across a hibernation cycle.
- Fixed two use-after-free bugs: dangling released pointer in spel_create_zone()/spel_probe()
  after successful registration, plus a u64 overflow in spel_unit_xlate()'s unit conversion (Sashiko).
- Addressed v3 other review feedback from Daniel/Krzysztof/Konrad/Sashiko/Uwe.
- Preserved fractional unit precision.(Daniel)
- Updated glymur powercap hierarchy nodes and removed usb* nodes.
- Link to v3: https://lore.kernel.org/r/20260702-qcom_spel_driver_upstream-v3-0-434d50f0c5b0@oss.qualcomm.com

Changes in v3:
- Created common power-limit-controller schema under power/limits and described
  power-limit-controller device common capabilities.(Krzysztof)
- Created SoC-specific qcom,glymur-spel.yaml file instead of generic one and updated
  description and commit.(Krzysztof)
- Used FIELD_MODIFY() macro at different places.(Konrad)
- Updated glymur specific domain info table.(Konrad)
- Updated all for-loops iterator declaration to C99 style.(Konrad)
- Fixed use-after-free bugs.(Sashiko)
- Corrected time_unit documention to reflect the logic.(Sashiko)
- Link to v2: https://lore.kernel.org/r/20260620-qcom_spel_driver_upstream-v2-0-a3ee6837c18f@oss.qualcomm.com

Changes in v2:
- Fixed DT issues: corrected unit-address mismatch and made compatible
  platform-specific.(Konrad/Krzysztof)
- Cleaned up bitfield handling: switched to GENMASK, FIELD_* macros.(Konrad)
- Converted hex values to lowercase and simplified array definitions.(Konrad)
- used devm_platform_ioremap_resource_byname().(Konrad)
- Refactored data structures: merged domain data into spel_domain_info
  and removed hardcoded limits using ARRAY_SIZE().(Daniel)
- Added bounds checks (TIME_WINDOW_MAX) and fixed time window RMW
  handling (preserving reserved bits + firmware notify).(Sashiko)
- Resolved use-after-free, replaced allocation strategy, and
  added proper cleanup in .release().(Sashiko)
- Updated time window calculation logic.
- Removed cyclic dependency, improved validation logic, and aligned
  naming consistency.(Daniel)
- Link to v1: https://lore.kernel.org/r/20260519-qcom_spel_driver_upstream-v1-0-75356d1b7f94@oss.qualcomm.com

---
Manaf Meethalavalappu Pallikunhi (3):
      dt-bindings: soc: qcom: Describe Qualcomm SPEL hardware
      powercap: qcom: Add SPEL powercap driver
      arm64: dts: qcom: glymur: Add SPEL node

 .../bindings/soc/qcom/qcom,glymur-spel.yaml        |  64 ++
 MAINTAINERS                                        |  13 +
 arch/arm64/boot/dts/qcom/glymur.dtsi               |  10 +
 drivers/powercap/Kconfig                           |   3 +
 drivers/powercap/Makefile                          |   1 +
 drivers/powercap/qcom/Kconfig                      |  14 +
 drivers/powercap/qcom/Makefile                     |   2 +
 drivers/powercap/qcom/spel.c                       | 879 +++++++++++++++++++++
 8 files changed, 986 insertions(+)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-qcom_spel_driver_upstream-a5741cbe43ac

Best regards,
-- 
Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>

