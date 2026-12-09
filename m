Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808575;
	b=OiiAupbY5JDsv0ompObACgfw7IhxAJieiCWaDP+M+doHcxmPASmxfTKHKr0y3NlCg8pF
	 RmiAXqHhc18BwHWzD3snxjBU0YvDNSynwmFr7xasubgCrNT6+/0aN7p/TW050C/a3cYTY
	 nedlGY+CSnRzO0gEPNt0dpFiawV6jcZ/5lQvszF5Gk+x0IPgiZh1PPqDDgtVqFgXu0shS
	 sEqVUQUk5JPwfO+GKFmgaSlLUNrCJgrNONlkuu18xW3uMofg8opkc1zNBVW8at042emXH
	 DWDANB9Y3VmhZN79DImKoQmcIQxp39TgOHQG257DKyMPzKplbVnIZ/Jrxy4kBc9HYag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808575;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HDbhb6nHxbcEtsEMGltJjm0lFxNnzfRulSjLHtOXJVc=;
	b=RgXawIBoL3m1IbqxgEPg55jv1srhKFekIpb2rHCgwvTgr2lo/Kgu4LkcJAY0sLuTQ3QK
	 Do2O50QIvOfplC+qyFvz53Yt22oIF3TGfF5Hi2Ku3i/bLxaGsFl84pJM55LSkS0Z6Jklx
	 WQVFWslk3Vq8vcCcouex2iMzA4oeYiy1KfNw7kZNvJ5CBY75CANMs7+QSaVHUyYnE7Xaj
	 VsJUCVlwv44AJTVERIKF7n+ABwrNu9uchgnx/wvk8iXd69794aFYwwprPThXCIuppdpZd
	 ozOV3OrpPWzlEkr44nC1XRkbHOzwMIEC5DfmUH8xdUFDEyZWlclW3lkd3bSsL85K7Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fm/xnpYw";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5oMEvWf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914D8606A32D
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 09:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914D8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fm/xnpYw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5oMEvWf
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97Zveq1929134
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 09:29:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HDbhb6nHxbcEtsEMGltJjm0lFxNnzfRulSjLHtOXJVc=; b=fm/xnpYwKJM7CCSh
	im1uZD6AA3p63v/8VE3ZvAtn1CLiN/r1RiQ89zbxroUTmv4gLJ6weKQ6cCBYveBd
	PxZg2RNFKR8qqbWxUNLzgqk8zONKue7AyQgryfnc6e8wCAM34HkyQS5zcW1hmkyD
	YGlSXQ6dVZfJGPXEmkvJiSAXYFJCVvfb5H1hcS/Gs5hOS8KT4WBKjL6Z0g49aCZf
	fcEi9ThJRr61rqPFT/G30jP5YgBlD8NTZp+YzX83A4JnV+OxFDgCPKICtD+4zgPO
	zjH1GugjgFKwqz2+jB76k2YeukuVEkvtFtDi0ldRtkzF3Yq58aNnlZEuA1Wi87VS
	eq7YPQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amgh5r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 09:29:33 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so10815375ad.0
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 01:29:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808573; x=1797413373; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HDbhb6nHxbcEtsEMGltJjm0lFxNnzfRulSjLHtOXJVc=;
        b=g5oMEvWfm8C5aE7LMNfzSSQkotG6Uxa7spYY+q5tM0xnf1T03qg7MavrGIRt0a7h5F
         ldLyrTvhz4fSXaoL7+T7cicIeUlPlsP/g95LuSmR1eEker17gIzYwsof5w6Hx4n4h2dM
         OASvTO5PcnTj2ZLgnSII+cODRtOWyp2v5sspoUtfEhbXd56TdXi59YA1ehqXnap6cyoy
         vawdFWDCs5q9ZvIsuGwqFoDlS2fEP+8Dy/3Hige9oDMRQe4a81xP9H7zSRZRWA1U7MJu
         na+/VHTFM1SwVcXxAJkt4VZ6V55QIPxtorDLrlNu84VeMm3EgDVdHoyrj8TDFYk5TN/B
         qiNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808573; x=1797413373;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HDbhb6nHxbcEtsEMGltJjm0lFxNnzfRulSjLHtOXJVc=;
        b=ANFQHxLppqIMC5lstIYm3LuNMNQSuPJNn9nJBN7qj3ToPqShe3UFjmjcoZ0UGWr3fc
         V5vpmk+VoQem3L17I7JOkqRPYM+Sv6iMVDuNA6IqEC394f/BD+3GS5xQXRqekPc2jkqN
         PvgICWObYGPF5Q4dvikkmN4oE1yHqbhWuIVetnQHBJJaN74/lFjqmtNgY3MjIKNfYTNL
         dIXCmNRRvSxlGtp0YaHry+JSpvYEWrG833GspT7r6f2xggOatXPYUUyDmUEcU+g05SvQ
         cFda2N/wH8p54wPwE6VCbCNa/cTfZe6Vjj+d/vCvQinelTxZsIKMIIV8xp1uR1V1mSvR
         m8fg==
X-Gm-Message-State: AB4q+uEp9kaRIUJuSUiF0SJSKnZPu5MKe3o6dGugc0J5PiOk4hc2fgzc
	G8XHnfzmfysEiEb9yirBXIvK07xPhhD4fX9igyyMePqPR0tf3/0/4Xo3swXb6HbHcDx0raNF37t
	KLnCWO70RFdROGbLeAH2HJv35YN62gjO3QYOHXkPBRXdGXUR+VyIQJLFowj7/EQ==
X-Gm-Gg: AZFdTZcNA4dHDhOKRtz1qOmta4wmPn+qZ+e5OOLob06HOSAGOLLUyvqfA8Yg0Lk5hVQ
	sX/12EIL5sGD6uzUqU1NSAipnUUDY7YORkEKm7gDom6iKhSvFLuMPFQbZwGR8v4HcNUVk8UwlMr
	r/CmJbByBNiLtPTc+a0wetATTG3t8VoOBfvlABdZ+Ga6cRVa6n1jPoxicWGv55piZ9w5uHnsDtI
	lNFFOqXDTN5ouASvBb8zsj+nPXghMEeKNbEJKXmUXh+1ajOY6zlrhLUWV+AuNOjMDZGwYz5GhaR
	KwbM7cbuhurr/aYZ0gv41hYBmcHb5b/pNhQiT954s0YyWOrhIjyT2KCvD1+JTaYo1RcWdAMqm+s
	1NPBKMXd0iQLWjUCja+xBB2uc8quPR0rd+U2J2XZ5U+9NB2NoHi2h9SCuT1mGxvRq8fwv1r/DnV
	VxyGQ=
X-Received: by 2002:a17:903:38cd:b0:2f0:ea79:1278 with SMTP id d9443c01a7336-2f42c53eb32mr24195205ad.24.1796808572921;
        Wed, 09 Dec 2026 01:29:32 -0800 (PST)
X-Received: by 2002:a17:903:38cd:b0:2f0:ea79:1278 with SMTP id d9443c01a7336-2f42c53eb32mr24194855ad.24.1796808572346;
        Wed, 09 Dec 2026 01:29:32 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f6d84sm12161715ad.58.2026.12.09.01.29.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:29:32 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:57:31 +0530
Subject: [PATCH v4 2/6] thermal: add hardware-binning trip-point filtering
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
Message-Id: <20261209-thermal_bin-v4-2-5edbbcddbca1@oss.qualcomm.com>
References: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
In-Reply-To: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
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
        Amit Kucheria <amit.kucheria@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796808552; l=22390;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=r+C6Xt0x37q4H8Y1XZjDOn92R6DJ3OkWvZaT2UPwPLo=;
 b=uiv/vJalRaPj5MYDwVnj6Lb+/5xc9hewIzRXF+ZBIT/hJm43LejPz/04qyv5vgJaXt22WFViE
 0+tjFAAgrN9CyvrB+Ijv8NB3Vf9ywBAfmFkyLbtbfQQkWG1krpoC2Cj
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-ORIG-GUID: _pRLZt3TzEq464mW2ls7wV_yLaL86zm_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfXz8cPe8PzahnU
 BVLP8GJpaGDVUDOvJmpfyMLuIQ9Rgle5Ew9+pRHFUca2cQ8Rx9qbdAK3HQICf82EGBTchWKRu69
 AU3XPdkukqzGaVV0563nckqz+rokOX/luWiyUpqt5UvZQtQQiNO7NStexNT3AsGkhfGNoG3i1if
 FsAFWm/OVSFpdYk2b61gd6ga9PWM88lzBxL5lcg7nctDXDbLwCYWYBHSIRArQbXqhjWmhYpQt30
 jj21Cu8/YrQ8V+kWeteqauql7D4o5Yh8CVu2cJC0BNTZaOZ8b85keFpoGCBad4B4a3te2MwgqAl
 tU1zAIgDXGnR5bLuK5MolrZE4qLcwn2VEV+jN1NeAI7oaB/7mGWcb2d+IDtBwJ863ZUSuA+HWk4
 R1U5J3IIEiUX1c07OporP2iQzi/1KbZ79K9iPOg9JHZ23DvPQOplzoM2MV7dvNh5kntKqzuSCeR
 rJcQU3wzF1uIwz7xFcA==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b191f7d cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=6dYCTGl2nT3O1QEmteoA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: _pRLZt3TzEq464mW2ls7wV_yLaL86zm_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX1lJVj2WobBc7
 GVqVE/PEnHbqrwjkW/3n6vqO3qtRmFR3fO39ppSJ+jSC7X7xEpZHpY27jMS27ej2cKyBi5+FAga
 agv1TCWSDIqsdw1KAWw36WWBEk+gv8U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090034

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

Differences in SoC packaging can be used to provide multiple SoC SKUs at
different thermal and performance characteristics. The underlying SoC
remains the same except for how much heat the packaging can dissipate,
thereby influencing what is the critical trip point at which the SoC SKU
needs to be throttled. This is the basis for thermal-binning.

This SKU-specific data is typically burned into EFUSEs during
manufacturing. We can read back this information at runtime to populate
the appropriate trip points applicable to an SKU.

Linux support for this has been modeled along the lines of the
opp-supported-hw property in the OPP framework that already allows
similar mechanisms to allow/disallow certain operating frequencies for
the processor. The thermal-hw-bin property allows multiple SKUs of an
SoC to be configured for different critical trip points based on a fuse
mask.

Add thermal OF support to parse the thermal-hw-bin and
temperature-bin-millicelsius DT properties. Platform sensor drivers pass
decoded hardware-version
information to devm_thermal_of_zone_register_with_bin() before trip
points are parsed, allowing the OF parser to filter trips and select
per-bin temperatures during zone registration.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Co-developed-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 .../driver-api/thermal/hardware-binning.rst        | 116 ++++++++++
 Documentation/driver-api/thermal/index.rst         |   1 +
 MAINTAINERS                                        |   1 +
 drivers/thermal/thermal_of.c                       | 240 ++++++++++++++++++---
 include/linux/thermal.h                            |  32 +++
 5 files changed, 364 insertions(+), 26 deletions(-)

diff --git a/Documentation/driver-api/thermal/hardware-binning.rst b/Documentation/driver-api/thermal/hardware-binning.rst
new file mode 100644
index 000000000000..2387f852a544
--- /dev/null
+++ b/Documentation/driver-api/thermal/hardware-binning.rst
@@ -0,0 +1,116 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+=====================
+Thermal hardware bins
+=====================
+
+:Author: Amit Kucheria
+
+Overview
+========
+
+Differences in SoC packaging let a vendor ship several SKUs built from the
+same silicon but with different thermal characteristics.  Better packaging
+dissipates more heat, so the temperature at which a SKU must be throttled (or
+shut down) differs between SKUs.  This SKU-specific information is typically
+burned into eFUSEs during manufacturing and can be read back at runtime.
+
+Thermal "hardware binning" lets a single device tree describe the trip points
+for every SKU of an SoC and have the kernel pick the values that match the
+silicon it is actually running on.  The mechanism is modelled on the
+``opp-supported-hw`` property used by the OPP framework: the platform supplies
+one or more 32-bit hardware-version words decoded from fuses, and each trip
+point declares the hardware bitmasks for which it is valid.
+
+Hardware-bin trip parsing is part of the thermal OF helpers.
+
+Device tree properties
+=======================
+
+Two properties are added to a trip-point node (see
+``Documentation/devicetree/bindings/thermal/thermal-zones.yaml`` for the
+authoritative schema):
+
+``temperature-bin-millicelsius``
+  An array of trip temperatures in millicelsius, one entry per
+  ``thermal-hw-bin`` sub-group.  It is used *instead of* the plain
+  ``temperature`` property when the trip temperature depends on the hardware
+  bin.  Exactly one of ``temperature`` or
+  ``temperature-bin-millicelsius`` must be present in a trip node.
+
+``thermal-hw-bin``
+  One or more groups of N 32-bit masks describing the hardware revisions for
+  which the trip point is valid, where N is the number of hardware-version
+  words supplied by the platform (``supported_hw_bin_count``, see below).  The
+  format and semantics match ``opp-supported-hw``: a sub-group matches when,
+  for every word ``i`` in ``[0 .. N-1]``, the bitwise AND of the ``i``-th mask
+  and the ``i``-th platform hardware value is non-zero.  The trip is enabled if
+  any sub-group matches.  When paired with
+  ``temperature-bin-millicelsius`` the number of sub-groups must equal the
+  number of ``temperature-bin-millicelsius`` entries, and the matching
+  sub-group selects which ``temperature-bin-millicelsius`` entry is used.
+  When ``temperature-bin-millicelsius`` is present, ``thermal-hw-bin`` is
+  required.
+
+Example::
+
+    trips {
+        cpu-critical {
+            /* bin 0 throttles at 95C, bin 1 at 105C */
+            temperature-bin-millicelsius = <95000 105000>;
+            thermal-hw-bin = <0x1>, <0x2>;
+            hysteresis = <1000>;
+            type = "critical";
+        };
+    };
+
+Here the platform registers a single hardware-version word (N = 1).  If that
+word ANDed with ``0x1`` is non-zero, the first sub-group matches and the trip
+uses 95000 mC; if it ANDed with ``0x2`` is non-zero, the second sub-group
+matches and the trip uses 105000 mC.  If neither matches the trip is skipped.
+
+Platform driver API
+===================
+
+A platform driver decodes the SoC fuses into hardware-version words and hands
+them to the thermal core, which makes them available to the OF trip parser.
+The words are carried in ``struct thermal_hw_bin_info``::
+
+    struct thermal_hw_bin_info {
+            const u32       *supported_hw_bin;
+            unsigned int     supported_hw_bin_count;
+    };
+
+``supported_hw_bin``
+  Array of N bitfields identifying the running hardware version.
+
+``supported_hw_bin_count``
+  Number of valid entries in ``supported_hw_bin`` (the N above).  Must be in
+  the range ``1 .. THERMAL_HW_BIN_MAX_LEVELS``.
+
+Pass a filled ``struct thermal_hw_bin_info`` to
+``devm_thermal_of_zone_register_with_bin()`` when registering the thermal zone.
+The hardware-version information must be available at registration time because
+the OF trip points are parsed synchronously during zone registration::
+
+    struct thermal_zone_device *
+    devm_thermal_of_zone_register_with_bin(struct device *dev, int id,
+                                           void *data,
+                                           const struct thermal_zone_device_ops *ops,
+                                           const struct thermal_hw_bin_info *hw_bin_info);
+
+The caller owns the storage referenced by ``hw_bin_info``.  It only needs to
+remain valid for the duration of ``devm_thermal_of_zone_register_with_bin()``,
+because the OF parser consumes the values before the function returns.
+
+If a trip uses ``thermal-hw-bin`` but no bin info has been provided for the
+zone, the core warns once and ignores the hardware filter.  If the trip also
+uses ``temperature-bin-millicelsius``, the core cannot select a bin-specific
+entry and falls back to the first ``temperature-bin-millicelsius`` value.
+Platform drivers should therefore provide the bin info before the zone's trips
+are parsed.
+
+The Qualcomm tsens driver is the reference user: it reads the named nvmem
+cells described by a per-SoC ``struct tsens_hw_bin_desc``, converts the raw
+fuse values into hardware-version words, and passes the result to
+``devm_thermal_of_zone_register_with_bin()``.
diff --git a/Documentation/driver-api/thermal/index.rst b/Documentation/driver-api/thermal/index.rst
index a886028014ab..5f858fabc865 100644
--- a/Documentation/driver-api/thermal/index.rst
+++ b/Documentation/driver-api/thermal/index.rst
@@ -11,6 +11,7 @@ Thermal
    cpu-idle-cooling
    sysfs-api
    power_allocator
+   hardware-binning
 
    exynos_thermal
    exynos_thermal_emulation
diff --git a/MAINTAINERS b/MAINTAINERS
index 0b3804f6b3a5..ac5bf985b75f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28288,6 +28288,7 @@ F:	Documentation/ABI/testing/sysfs-class-thermal
 F:	Documentation/admin-guide/thermal/
 F:	Documentation/devicetree/bindings/thermal/
 F:	Documentation/driver-api/thermal/
+F:	Documentation/driver-api/thermal/hardware-binning.rst
 F:	drivers/thermal/
 F:	include/dt-bindings/thermal/
 F:	include/linux/cpu_cooling.h
diff --git a/drivers/thermal/thermal_of.c b/drivers/thermal/thermal_of.c
index 9e96fb1b033e..626172b54382 100644
--- a/drivers/thermal/thermal_of.c
+++ b/drivers/thermal/thermal_of.c
@@ -57,21 +57,176 @@ static int thermal_of_get_trip_type(struct device_node *np,
 			return 0;
 		}
 
+	return -EINVAL;
+}
+
+/*
+ * thermal_of_match_hw_bin_group - test one thermal-hw-bin sub-group
+ * @np:     device node containing the property
+ * @hw:     hardware binning info (must be non-NULL)
+ * @levels: number of words per sub-group, equal to hw->supported_hw_bin_count
+ * @group:  sub-group index to test
+ *
+ * Returns true if every word in sub-group @group has a non-zero bitwise
+ * AND with the corresponding hw->supported_hw_bin[] entry.  The caller is
+ * responsible for ensuring @group < total-cells / @levels.
+ */
+static bool thermal_of_match_hw_bin_group(struct device_node *np,
+					  const struct thermal_hw_bin_info *hw,
+					  unsigned int levels, unsigned int group)
+{
+	unsigned int j;
+	u32 val;
+
+	for (j = 0; j < levels; j++) {
+		if (of_property_read_u32_index(np, "thermal-hw-bin",
+					       group * levels + j, &val))
+			return false;
+		if (!(val & hw->supported_hw_bin[j]))
+			return false;
+	}
+
+	return true;
+}
+
+/**
+ * thermal_of_get_hw_bin_index - find the matching thermal-hw-bin group
+ * @np:      device node for the trip point
+ * @hw:      hardware binning info (may be NULL)
+ * @index:   matched group index, or -1 when no group was checked
+ * @ngroups: number of groups in thermal-hw-bin
+ *
+ * Return: 0 on match or no filtering, -ENODEV when no group matches the
+ * running hardware, or another negative errno for malformed properties.
+ */
+static int thermal_of_get_hw_bin_index(struct device_node *np,
+				       const struct thermal_hw_bin_info *hw,
+				       int *index, unsigned int *ngroups)
+{
+	unsigned int levels, count_groups, i;
+	int count;
+
+	*index = -1;
+	*ngroups = 0;
+
+	if (!of_property_present(np, "thermal-hw-bin"))
+		return 0;
+	if (!hw) {
+		pr_warn_once("%pOF: thermal-hw-bin ignored without platform hw binning info\n",
+			     np);
+		return 0;
+	}
+
+	levels = hw->supported_hw_bin_count;
+	if (!levels)
+		return -EINVAL;
+
+	count = of_property_count_u32_elems(np, "thermal-hw-bin");
+	if (count <= 0) {
+		pr_err("%pOF: invalid thermal-hw-bin property\n", np);
+		return -EINVAL;
+	}
+	if (count % levels) {
+		pr_err("%pOF: thermal-hw-bin length %d is not a multiple of supported_hw_bin_count %u\n",
+		       np, count, levels);
+		return -EINVAL;
+	}
+
+	count_groups = count / levels;
+	*ngroups = count_groups;
+
+	for (i = 0; i < count_groups; i++) {
+		if (thermal_of_match_hw_bin_group(np, hw, levels, i)) {
+			*index = i;
+			return 0;
+		}
+	}
+
 	return -ENODEV;
 }
 
+/**
+ * thermal_of_trip_read_temperature - read trip temperature, with bin support
+ * @np:       device node for the trip point
+ * @hw:       hardware binning info (may be NULL)
+ * @hw_index: matched thermal-hw-bin group index, or -1
+ * @ngroups:  number of thermal-hw-bin groups
+ * @temp:     output temperature in millicelsius
+ *
+ * Tries the scalar 'temperature' property first.  If absent, falls back to
+ * 'temperature-bin-millicelsius', selecting the entry at @hw_index.
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+static int thermal_of_trip_read_temperature(struct device_node *np,
+					    const struct thermal_hw_bin_info *hw,
+					    int hw_index, unsigned int ngroups,
+					    s32 *temp)
+{
+	int count_temp;
+	u32 utmp;
+	s32 t;
+
+	if (!of_property_read_s32(np, "temperature", &t)) {
+		*temp = t;
+		return 0;
+	}
+
+	count_temp = of_property_count_elems_of_size(np,
+						     "temperature-bin-millicelsius",
+						     sizeof(u32));
+	if (count_temp < 0) {
+		pr_err("%pOF: missing or invalid temperature property\n", np);
+		return -EINVAL;
+	}
+
+	if (!hw) {
+		pr_warn_once("%pOF: temperature-bin-millicelsius requires platform hw binning info; using first entry\n",
+			     np);
+		if (of_property_read_u32_index(np,
+					       "temperature-bin-millicelsius",
+					       0, &utmp))
+			return -EINVAL;
+		*temp = (s32)utmp;
+		return 0;
+	}
+
+	if (hw_index < 0 || count_temp != (int)ngroups) {
+		pr_err("%pOF: temperature-bin-millicelsius count %d does not match thermal-hw-bin group count %u\n",
+		       np, count_temp, ngroups);
+		return -EINVAL;
+	}
+
+	if (of_property_read_u32_index(np, "temperature-bin-millicelsius",
+				       hw_index, &utmp))
+		return -EINVAL;
+	*temp = (s32)utmp;
+
+	return 0;
+}
+
 static int thermal_of_populate_trip(struct device_node *np,
-				    struct thermal_trip *trip)
+				    struct thermal_trip *trip,
+				    const struct thermal_hw_bin_info *hw)
 {
+	unsigned int ngroups;
+	int hw_index;
 	u32 hysteresis;
 	s32 temperature;
 	int ret;
 
-	ret = of_property_read_s32(np, "temperature", &temperature);
-	if (ret < 0) {
-		pr_err("missing temperature property\n");
-		return ret;
+	ret = thermal_of_get_hw_bin_index(np, hw, &hw_index, &ngroups);
+	if (ret == -ENODEV) {
+		pr_debug("%pOF: trip skipped: no thermal-hw-bin match\n", np);
+		return -ENODEV;
 	}
+	if (ret)
+		return ret;
+
+	ret = thermal_of_trip_read_temperature(np, hw, hw_index, ngroups,
+					       &temperature);
+	if (ret)
+		return ret;
 	trip->temperature = temperature;
 
 	ret = of_property_read_u32(np, "hysteresis", &hysteresis);
@@ -94,7 +249,9 @@ static int thermal_of_populate_trip(struct device_node *np,
 	return 0;
 }
 
-static struct thermal_trip *thermal_of_trips_init(struct device_node *np, int *ntrips)
+static struct thermal_trip *thermal_of_trips_init(struct device_node *np,
+						  int *ntrips,
+						  const struct thermal_hw_bin_info *hw)
 {
 	int ret, count;
 
@@ -114,9 +271,12 @@ static struct thermal_trip *thermal_of_trips_init(struct device_node *np, int *n
 
 	count = 0;
 	for_each_child_of_node_scoped(trips, trip) {
-		ret = thermal_of_populate_trip(trip, &tt[count++]);
+		ret = thermal_of_populate_trip(trip, &tt[count], hw);
+		if (ret == -ENODEV)
+			continue;
 		if (ret)
 			return ERR_PTR(ret);
+		count++;
 	}
 
 	*ntrips = count;
@@ -364,27 +524,24 @@ static void thermal_of_zone_unregister(struct thermal_zone_device *tz)
 }
 
 /**
- * thermal_of_zone_register - Register a thermal zone with device node
- * sensor
+ * thermal_of_zone_register_with_bin - Register a thermal zone with device node
+ * sensor and optional hardware binning info
  *
- * The thermal_of_zone_register() parses a device tree given a device
- * node sensor and identifier. It searches for the thermal zone
- * associated to the couple sensor/id and retrieves all the thermal
- * zone properties and registers new thermal zone with those
- * properties.
- *
- * @sensor: A device node pointer corresponding to the sensor in the device tree
- * @id: An integer as sensor identifier
- * @data: A private data to be stored in the thermal zone dedicated private area
- * @ops: A set of thermal sensor ops
+ * @sensor:   A device node pointer corresponding to the sensor in the device tree
+ * @id:       An integer as sensor identifier
+ * @data:     A private data to be stored in the thermal zone dedicated private area
+ * @ops:      A set of thermal sensor ops
+ * @hw_bin_info: Optional hardware binning info for trip filtering (may be NULL)
  *
  * Return: a valid thermal zone structure pointer on success.
  *	- EINVAL: if the device tree thermal description is malformed
  *	- ENOMEM: if one structure can not be allocated
  *	- Other negative errors are returned by the underlying called functions
  */
-static struct thermal_zone_device *thermal_of_zone_register(struct device_node *sensor, int id, void *data,
-							    const struct thermal_zone_device_ops *ops)
+static struct thermal_zone_device *
+thermal_of_zone_register_with_bin(struct device_node *sensor, int id, void *data,
+				  const struct thermal_zone_device_ops *ops,
+				  const struct thermal_hw_bin_info *hw_bin_info)
 {
 	struct thermal_zone_device_ops of_ops = *ops;
 	struct thermal_zone_device *tz;
@@ -403,14 +560,14 @@ static struct thermal_zone_device *thermal_of_zone_register(struct device_node *
 		return ERR_CAST(np);
 	}
 
-	trips = thermal_of_trips_init(np, &ntrips);
+	trips = thermal_of_trips_init(np, &ntrips, hw_bin_info);
 	if (IS_ERR(trips)) {
 		pr_err("Failed to parse trip points for %pOFP id=%d\n", sensor, id);
 		ret = PTR_ERR(trips);
 		goto out_of_node_put;
 	}
 
-	if (!trips)
+	if (!trips || !ntrips)
 		pr_info("No trip points found for %pOFP id=%d\n", sensor, id);
 
 	ret = thermal_of_monitor_init(np, &delay, &pdelay);
@@ -480,15 +637,45 @@ static int devm_thermal_of_zone_match(struct device *dev, void *res,
 /**
  * devm_thermal_of_zone_register - register a thermal tied with the sensor life cycle
  *
- * This function is the device version of the thermal_of_zone_register() function.
+ * This function is the device-managed wrapper around
+ * devm_thermal_of_zone_register_with_bin(), without hardware binning info.
  *
  * @dev: a device structure pointer to sensor to be tied with the thermal zone OF life cycle
  * @sensor_id: the sensor identifier
  * @data: a pointer to a private data to be stored in the thermal zone 'devdata' field
  * @ops: a pointer to the ops structure associated with the sensor
+ *
+ * Return: a valid thermal zone structure pointer on success, or a negative
+ * errno pointer on failure.
  */
 struct thermal_zone_device *devm_thermal_of_zone_register(struct device *dev, int sensor_id, void *data,
 							  const struct thermal_zone_device_ops *ops)
+{
+	return devm_thermal_of_zone_register_with_bin(dev, sensor_id, data,
+						      ops, NULL);
+}
+EXPORT_SYMBOL_GPL(devm_thermal_of_zone_register);
+
+/**
+ * devm_thermal_of_zone_register_with_bin - register a thermal zone with hardware binning info
+ * @dev:         device structure pointer to sensor
+ * @id:          the sensor identifier
+ * @data:        private data stored in the thermal zone 'devdata' field
+ * @ops:         ops structure associated with the sensor
+ * @hw_bin_info: hardware binning info for trip filtering (may be NULL)
+ *
+ * Like devm_thermal_of_zone_register(), but passes @hw_bin_info to the
+ * trip-point parser so that trips can be filtered and per-bin temperatures
+ * selected at zone registration time.  Use this when fuse values are read
+ * before zone registration (e.g. in a platform driver's probe function).
+ *
+ * Return: a valid thermal zone structure pointer on success, or a negative
+ * errno pointer on failure.
+ */
+struct thermal_zone_device *
+devm_thermal_of_zone_register_with_bin(struct device *dev, int id, void *data,
+				       const struct thermal_zone_device_ops *ops,
+				       const struct thermal_hw_bin_info *hw_bin_info)
 {
 	struct thermal_zone_device **ptr, *tzd;
 
@@ -497,7 +684,8 @@ struct thermal_zone_device *devm_thermal_of_zone_register(struct device *dev, in
 	if (!ptr)
 		return ERR_PTR(-ENOMEM);
 
-	tzd = thermal_of_zone_register(dev->of_node, sensor_id, data, ops);
+	tzd = thermal_of_zone_register_with_bin(dev->of_node, id, data,
+						ops, hw_bin_info);
 	if (IS_ERR(tzd)) {
 		devres_free(ptr);
 		return tzd;
@@ -508,7 +696,7 @@ struct thermal_zone_device *devm_thermal_of_zone_register(struct device *dev, in
 
 	return tzd;
 }
-EXPORT_SYMBOL_GPL(devm_thermal_of_zone_register);
+EXPORT_SYMBOL_GPL(devm_thermal_of_zone_register_with_bin);
 
 /**
  * devm_thermal_of_zone_unregister - Resource managed version of
diff --git a/include/linux/thermal.h b/include/linux/thermal.h
index 306ad17aed89..5862e179aa63 100644
--- a/include/linux/thermal.h
+++ b/include/linux/thermal.h
@@ -86,6 +86,23 @@ struct thermal_trip {
 #define THERMAL_TRIP_PRIV_TO_INT(_val_)	(uintptr_t)(_val_)
 #define THERMAL_INT_TO_TRIP_PRIV(_val_)	(void *)(uintptr_t)(_val_)
 
+/* Matches the maxItems: 4 constraint on the thermal-hw-bin binding. */
+#define THERMAL_HW_BIN_MAX_LEVELS	4
+
+/**
+ * struct thermal_hw_bin_info - platform-specific hardware binning description
+ * @supported_hw_bin: array of bitfields identifying the running hardware version
+ * @supported_hw_bin_count: number of valid entries in @supported_hw_bin
+ *
+ * Filled by platform code that decodes SoC revision / fuse information.
+ * Shared with the thermal OF parser to filter trip points and select
+ * per-bin temperatures via the thermal-hw-bin / temperature-bin-millicelsius DT properties.
+ */
+struct thermal_hw_bin_info {
+	const u32	*supported_hw_bin;
+	unsigned int	 supported_hw_bin_count;
+};
+
 struct cooling_spec {
 	unsigned long upper;	/* Highest cooling state  */
 	unsigned long lower;	/* Lowest cooling state  */
@@ -216,6 +233,12 @@ devm_thermal_of_child_cooling_device_register(struct device *dev,
 					      struct device_node *np,
 					      const char *type, void *devdata,
 					      const struct thermal_cooling_device_ops *ops);
+
+struct thermal_zone_device *
+devm_thermal_of_zone_register_with_bin(struct device *dev, int id, void *data,
+				       const struct thermal_zone_device_ops *ops,
+				       const struct thermal_hw_bin_info *hw_bin_info);
+
 #else
 
 static inline
@@ -254,6 +277,15 @@ devm_thermal_of_child_cooling_device_register(struct device *dev,
 {
 	return ERR_PTR(-ENODEV);
 }
+
+static inline struct thermal_zone_device *
+devm_thermal_of_zone_register_with_bin(struct device *dev, int id, void *data,
+				       const struct thermal_zone_device_ops *ops,
+				       const struct thermal_hw_bin_info *hw_bin_info)
+{
+	return devm_thermal_of_zone_register(dev, id, data, ops);
+}
+
 #endif
 
 int for_each_thermal_trip(struct thermal_zone_device *tz,

-- 
2.34.1

