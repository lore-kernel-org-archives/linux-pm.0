Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427874;
	b=jOx5daxt61WQ6Ul9rm6j5ahXBEjKTpVsV30TLDcJIxK0ZoEzjN/mCe3FydodVvsS8/V/
	 /MFvN+6cvRq6II98OYqmOm9eSW/1o4SSqpHOSLZF+1p/j160ZKuhm3uAC//uzfcweFvX1
	 UYrxJW/IKXlnKh9a5tGjHlkIs6qPURUI0LL/XMaZTKQ6NpBSHCEJvkzkE3mx3oxt8WmEv
	 wZOzGfFWkWearKBTkg2QuGZ3yUheeo3u8NSKddNEULiRf/ddaKvt0KSPWJ2/hW/5ZykSy
	 9bCN8XFL97WDWmTc3LaXUbWCuiAehs7lE/cQnuKX8E5rowP6ceonqJdBlxH+gnVat/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427874;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ROslv4t9f1Mp8WfphxetUdFCupu/T7EiD8EW9Q0Pj3g=;
	b=RyNJiLIGOO919qkUjO65Km48ezEp6sGPM/chAr8etBpYJEf+qVsEe2+5hNZZ+qYHyuoG
	 vxLgFgicuWfAMxTYanFj50G78FYvQMxDiT86vH26d+Zm9JzOB7cpYxEgzOuB1YP/8vH9Q
	 OO7yarqOuRnFT+cid1U/UMrpZmaVsuBYUPU3Vpcy8B4/Z9VEgaZV8lKffbC2Uj6ScdHlR
	 QUya9idEs196l6lrsP3RV7DKj88BUMa2lEZY3Mu7415TtkUNcEUdoUvH9aplRvWCgi6Ng
	 qf+Y27MbO7QaBgNAIYIWPQ6xLd59eEOxJd4ajii9SFc5YOqcEkk4HwbnSoP4OF02scA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ngItYDUU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ipGbT7ZM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 928AD606A69F
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 13:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 928AD606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ngItYDUU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ipGbT7ZM
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbKv61405496
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 13:31:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ROslv4t9f1Mp8WfphxetUdFCupu/T7EiD8EW9Q0Pj3g=; b=ngItYDUUX9xuIO4a
	iqdK65PT54yX7BKl1P/wygHopuYiOSOTLXbnVlKtW47qm1P0SmPvDwpEpBncdxKm
	4256P8DhIwm28HrzF4s9N6ndp8x0sNRor3SlzTAnOuw9gM7X7kIDjIOP+NVlfRVs
	jGHqFNhTWywsRRuGbbJCc9yLTWXGJx4WjT+WW/1qBTlhZuiV+lBdaEypGM6RXCvs
	HnQYU8VxqPcbg7wPT1rbcDZs8rIfLHF8nuKr0ejg3D0S78GGrtuQZHbS03eRysGz
	/sklXZg69KBgZLPwsmgYiZFNrEqiXyG/CZLikVmVxQBvONWVd7ZHZ5qjIeV0zJ8y
	yo+17g==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5bx7a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 13:31:10 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso1479381b3a.3
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 05:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797427870; x=1798032670; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROslv4t9f1Mp8WfphxetUdFCupu/T7EiD8EW9Q0Pj3g=;
        b=ipGbT7ZMBzj2JkKnkpXNGTbt/wK30FMuKmgFOAfayljdFRn5s37lwYmDR33SgxRG+Z
         kM5PGfn/HctyxoNY0GOuy+r+zuxQklbLukqp+5u09O7sGC510AaMrZ7hZPP96Gfz1cEW
         GF7oqdMqnf9+6gOz8Nb8NAPG09ESQlMfz2CITKcTtlH1Gfvy6OO80IVs7DgR3g15mPxZ
         XMHpU5Ph8r5p2HSQLCOnVhI2GFDehlGywIQwJ1i3rcBQhTsevJ7gq6dYyvjdQwUIPcG8
         nmqvXxHE5Os+IYgowtwEFcxKiNCsGe+7IzNKyZ94lRVrTL6jJ5H2CEfTDiTLC7VqrXvY
         OmiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427870; x=1798032670;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ROslv4t9f1Mp8WfphxetUdFCupu/T7EiD8EW9Q0Pj3g=;
        b=DDp/9WKTpLu01UWnXyuA6fIOKWJKD3iWMKOaqfzf1Ic8ZunvTKu2i4See0cnHASbWY
         6yqwDfTxWLbOYjN3pBYLFn5XLAbqdYEfqSNq9Phz89H4yLvkXVvhAXcE2bkHa2Oyw+CA
         eQ3BaX0afI/jqUK4tCJn+Y6b39N63sRGxqwg4Xmw2dT9B7mCgORLSXUtX0CFt1Trbim4
         ZyXMUL+PZj5hIp3tRKldTbw4WZHIDuyfAlJ6mdf1jtyNScNIuQKbx+ZAuOIFvVsgiDhu
         kw1yA4tn5ARb+4b4U9sKfms422fvoanSlctg1gqGPdgfRNoGI9g7SOXhFSren3cFOhds
         N5gA==
X-Forwarded-Encrypted: i=1; AL+hErGmZwuwl0UjPMj8cH4ZntwHzA3PbIR1MbvEWZquE54MlpWros2j+y1ZL4Cad1yR63Nje5KyWGk6WQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGNUZJRUIdQewRb6+Mo+MYf2vRiEhNdYqXJZEnBMM70zvAJNY2F
	xD7GbYWnykaJsHloFKRTqdry+qqJPr/CaLLBl3t74lgy6CNt4vuFOyHR8tbB0rkwKcVQR6db9hb
	agcjk7YGIrN3QxL4kpcMlVJrYUW23K/CYeXusa62u6Rlvi72+yN8dxfZtnAhSHg==
X-Gm-Gg: AZFdTZecl0krXEoDwEcayQKlYRqovoloE3ZARDdAi9XnLxnBZx6v1piVYXxnAxB1od5
	pPYKg28E2RGvwt3VTxKMGaqn6dxI73tEMJeR3B+PwHXKm0CQNsASe3T+bROeSkCDH8LUFyO9VGJ
	rJeqwsILihKvZKK6K8fGQCfbi4vrb/vTEDmpGngO7C4i6AhuqOAOpxwcOf9GvOPg7gFkyl+wH0x
	cs8jLZUZT9LeD+SToOL49xnvmgvMAhJ3SiJRuegnm1ApmUd6F3Ly7W8ksjQ9D84hMdatddKdApv
	AqZtyWJ9X4jZEXMaijJS1SF8katOLpaBPxm73OMryMv0WcLYHU3GAu2zF68JpC2vjUjrX7VjuQ7
	aXiDGvdElaw5itj9bJv/ZN7HFgNBUdBTXtHlT6FxWl3UqgacsJE8CrVaCXDW6VoH5+leNKkgTPq
	hCtA3lVxfVbkGNwDeN0wc=
X-Received: by 2002:a05:6a00:4f8b:b0:8e1:d39d:b2b3 with SMTP id d2e1a72fcca58-8f08c7346a2mr2075061b3a.38.1797427869483;
        Wed, 16 Dec 2026 05:31:09 -0800 (PST)
X-Received: by 2002:a05:6a00:4f8b:b0:8e1:d39d:b2b3 with SMTP id d2e1a72fcca58-8f08c7346a2mr2074993b3a.38.1797427868644;
        Wed, 16 Dec 2026 05:31:08 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970567fsm5126638b3a.12.2026.12.16.05.31.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:31:08 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:00:45 +0530
Subject: [PATCH v7 2/3] powercap: qcom: Add SPEL powercap driver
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
Message-Id: <20261216-qcom_spel_driver_upstream-v7-2-f278b31eb4ef@oss.qualcomm.com>
References: <20261216-qcom_spel_driver_upstream-v7-0-f278b31eb4ef@oss.qualcomm.com>
In-Reply-To: <20261216-qcom_spel_driver_upstream-v7-0-f278b31eb4ef@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797427853; l=30974;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=X0kDzzKAburePapIEh2hpvqfGLwpPBzZ/nvK3ZszYeU=;
 b=lUd7rGCsqiVfkv3CxJkSZW6ieEUs7yGKyIXONaM0cV1fNxLatLlbpwZ29teAseS030wMvSD8E
 reBLxagtHE6Bb+vUPDkWgVF33Kc0dz6JRflZNL6y5nYSUSw3NLBr7N8
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX7ZY9bODY9T/5
 lzTUtiOf46XLfh5KGrxNrDuzPA8u+PIdKQ883aDeFk2psJCuJOFW9IVFuogmo2gIGoyG9y9z8pT
 NNWa9CxgfEURD8UIufU+Z3hfCOCbnys=
X-Proofpoint-GUID: 4kZ_ch0zoSJkXALARQfox2OXYHywXd9g
X-Proofpoint-ORIG-GUID: 4kZ_ch0zoSJkXALARQfox2OXYHywXd9g
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b22929e cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=5NMDwD-R05kR2nSGaekA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX4avyD7AvOQIH
 1n93PTQ4MJf6mZByvsle+dhLwKLi2Z6gO5hR7a4JWcY3mX7O7JQxbDKKAD53WX+5xKjY2PASqUo
 5gWlhCYYGbCqIu9ejvfPWFu8RlVKEEH4JkAvdV/SmcR2OycvIlnIlnOrFc/OAwsJgAjVTFtQQki
 +sd1HKpfSELqwexmiM9a9k4Rti3wF+eM8yyC/KTfy5Ea7byKW0nTq63kGdmDG03RPpoobmMk8mn
 YSfF1wa+Xs2iZPQXxpMkpIBmeGKE6GMvZuoRxDsYuLKxvJmc2y3tTTsyn2yltO+K4Hr3+2ZdwBG
 YdSdlHUqf9tigc1w74+L/2VzZu7gAa4msL/txTgmlNyUfXzdBpzBt6sM8stJ7oEdiBHfrbLcWS2
 NVsjzMzt1gVUPh3BnrMFJz/vpybPRAV00s7v1wfYpXyNpDf6pmjILvOoR3jtP3eOqXsvZ9mgzLR
 HrM8p0xQXcoPSTD4B/w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160053

The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
based power monitoring and limiting capabilities for various power
domains including System, SoC, CPU clusters, GPU, and various other
subsystems.

The SPEL hardware block exposes three MMIO register regions: a config
region (power/energy/time unit exponents and the PL1-PL4 capability
bitmask), a constraints region (per-domain power limit and time
window registers), and a nodes region (per-domain energy counters).
Power, energy and time register values are all firmware-scaled by a
per-unit shift read from the config region at probe (base units: one
watt, one joule, one millisecond), rather than a fixed scale, so the
driver converts raw register values to/from micro-units on every
sysfs access instead of hardcoding a conversion factor. Which of
PL1-PL4 exist, and for which domains, is determined at probe time
from the capability bitmask in the config region; only a domain with
a capability bit set gets a corresponding powercap constraint.

In this initial submission only the System and SoC domains have
constraint register offsets populated, so the remaining domains (CPU
clusters, GPU, memory, and peripheral subsystems) are monitoring-only
and expose just an energy counter. Domains are also arranged in a
SoC-specific tree matching how the hardware aggregates energy and
applies limits. Separately, writing a new time window does not by
itself notify firmware of the change, so the driver re-writes the
power limit register with its already-current value right after,
which is what triggers the firmware interrupt that actually picks up
both updates.

Energy counters are 32-bit and wrap during normal operation; the
driver reports the live raw counter via energy_uj and the actual
hardware wrap boundary via max_energy_range_uj, leaving the wrap
itself visible to userspace rather than hiding it behind a software
accumulator. Power limit and time window registers are not retained
by the hardware across a hibernate cycle, so the driver snapshots
them on freeze and replays them on restore/thaw.

The driver integrates with the Linux powercap framework, exposing SPEL
capabilities through powercap sysfs interfaces.

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # ThinkPad T14s Gen 7
Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com> # Asus ZenBook A16
---
 MAINTAINERS                    |   7 +
 drivers/powercap/Kconfig       |   3 +
 drivers/powercap/Makefile      |   1 +
 drivers/powercap/qcom/Kconfig  |  14 +
 drivers/powercap/qcom/Makefile |   2 +
 drivers/powercap/qcom/spel.c   | 879 +++++++++++++++++++++++++++++++++++++++++
 6 files changed, 906 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index d256df53948d..c4b700f0fb07 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23525,6 +23525,12 @@ T:	git git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git
 F:	Documentation/devicetree/bindings/pinctrl/qcom,*.yaml
 F:	drivers/pinctrl/qcom/
 
+QUALCOMM POWERCAP DRIVERS
+M:	Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
+L:	linux-arm-msm@vger.kernel.org
+S:	Maintained
+F:	drivers/powercap/qcom/
+
 QUALCOMM RMNET DRIVER
 M:	Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
 M:	Sean Tranchetti <sean.tranchetti@oss.qualcomm.com>
@@ -23539,6 +23545,7 @@ M:	Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
 L:	linux-arm-msm@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
+F:	drivers/powercap/qcom/spel.c
 
 QUALCOMM SPMI CONTROLLER (PMIC ARBITER) DRIVER
 M:	Abel Vesa <abelvesa@kernel.org>
diff --git a/drivers/powercap/Kconfig b/drivers/powercap/Kconfig
index 03c4c796d993..94b86b64146c 100644
--- a/drivers/powercap/Kconfig
+++ b/drivers/powercap/Kconfig
@@ -93,4 +93,7 @@ config DTPM_DEVFREQ
 	help
 	  This enables support for device power limitation based on
 	  energy model.
+
+source "drivers/powercap/qcom/Kconfig"
+
 endif
diff --git a/drivers/powercap/Makefile b/drivers/powercap/Makefile
index 5ab0dce565b9..48460c568427 100644
--- a/drivers/powercap/Makefile
+++ b/drivers/powercap/Makefile
@@ -8,3 +8,4 @@ obj-$(CONFIG_INTEL_RAPL) += intel_rapl_msr.o
 obj-$(CONFIG_INTEL_RAPL_TPMI) += intel_rapl_tpmi.o
 obj-$(CONFIG_IDLE_INJECT) += idle_inject.o
 obj-$(CONFIG_ARM_SCMI_POWERCAP) += arm_scmi_powercap.o
+obj-$(CONFIG_QCOM_SPEL) += qcom/
diff --git a/drivers/powercap/qcom/Kconfig b/drivers/powercap/qcom/Kconfig
new file mode 100644
index 000000000000..6df2ba838b00
--- /dev/null
+++ b/drivers/powercap/qcom/Kconfig
@@ -0,0 +1,14 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+config QCOM_SPEL
+	tristate "Qualcomm SPEL Powercap driver"
+	depends on ARCH_QCOM || COMPILE_TEST
+	help
+	  This enables support for the Qualcomm SoC Power and Electrical
+	  Limits (SPEL) hardware, which allows power limits to be
+	  enforced and monitored on Qualcomm SoCs.
+
+	  SPEL provides energy monitoring for multiple domains including
+	  system, SoC, CPU clusters, GPU, and various other subsystems,
+	  with configurable power limits currently supported on the
+	  system and SoC domains.
diff --git a/drivers/powercap/qcom/Makefile b/drivers/powercap/qcom/Makefile
new file mode 100644
index 000000000000..496dcf6ae051
--- /dev/null
+++ b/drivers/powercap/qcom/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only
+obj-$(CONFIG_QCOM_SPEL) += spel.o
diff --git a/drivers/powercap/qcom/spel.c b/drivers/powercap/qcom/spel.c
new file mode 100644
index 000000000000..28061b1920e9
--- /dev/null
+++ b/drivers/powercap/qcom/spel.c
@@ -0,0 +1,879 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Qualcomm SPEL (SoC Power and Electrical Limits) Driver
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bitfield.h>
+#include <linux/container_of.h>
+#include <linux/device.h>
+#include <linux/device-id/of.h>
+#include <linux/err.h>
+#include <linux/io.h>
+#include <linux/limits.h>
+#include <linux/math.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/overflow.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
+#include <linux/powercap.h>
+#include <linux/property.h>
+#include <linux/slab.h>
+#include <linux/types.h>
+#include <linux/units.h>
+
+/* SPEL register bitmasks */
+#define ENERGY_STATUS_MASK		GENMASK(31, 0)
+
+#define POWER_LIMIT_MASK		GENMASK(14, 0)
+#define POWER_LIMIT_ENABLE		BIT(31)
+
+#define TIME_WINDOW_MASK_L		GENMASK(14, 0)
+#define TIME_WINDOW_MASK_H		GENMASK(22, 16)
+#define TIME_WINDOW_MAX			((FIELD_MAX(TIME_WINDOW_MASK_H) << 15) | \
+					 FIELD_MAX(TIME_WINDOW_MASK_L))
+
+#define ENERGY_UNIT_MASK		GENMASK(19, 16)
+#define TIME_UNIT_MASK			GENMASK(11, 8)
+#define POWER_UNIT_MASK			GENMASK(2, 0)
+
+#define LIMITS_CAPABILITY_OFFSET	0x20
+#define ENERGY_RPT_UNIT_OFFSET		0x04
+
+/* Domain types */
+enum spel_domain_type {
+	SPEL_DOMAIN_SYS,
+	SPEL_DOMAIN_SOC,
+	SPEL_DOMAIN_CL0,
+	SPEL_DOMAIN_CL1,
+	SPEL_DOMAIN_CL2,
+	SPEL_DOMAIN_IGPU,
+	SPEL_DOMAIN_NSP,
+	SPEL_DOMAIN_MMCX,
+	SPEL_DOMAIN_INFRA,
+	SPEL_DOMAIN_MAX,
+};
+
+/* Power limit IDs */
+enum spel_power_limit_id {
+	POWER_LIMIT1,
+	POWER_LIMIT2,
+	POWER_LIMIT3,
+	POWER_LIMIT4,
+	POWER_LIMITS_MAX,
+};
+
+/* Unit types for conversion */
+enum unit_type {
+	POWER_UNIT,
+	ENERGY_UNIT,
+	TIME_UNIT,
+};
+
+/* Power limit operation types */
+enum pl_ops_type {
+	PL_LIMIT,
+	PL_TIME_WINDOW,
+};
+
+/**
+ * struct spel_domain_data - Domain-specific data for hierarchy nodes
+ * @reg_offset:		Register offset for energy counter
+ * @id:			Domain type ID
+ */
+struct spel_domain_data {
+	u32 reg_offset;
+	enum spel_domain_type id;
+};
+
+/**
+ * struct spel_constraint_info - Power limit constraint information
+ * @limit_offset:	Register offset for power limit value
+ * @time_window_offset:	Register offset for time window
+ * @supported_mask:	Bit mask in capability register
+ * @domain_id:		Domain this constraint applies to
+ * @pl_id:		Power limit ID (PL1, PL2, etc.)
+ */
+struct spel_constraint_info {
+	u32 limit_offset;
+	u32 time_window_offset;
+	u32 supported_mask;
+	enum spel_domain_type domain_id;
+	int pl_id;
+};
+
+/**
+ * struct spel_domain - SPEL power domain
+ * @power_zone:		Powercap zone
+ * @sp:			Pointer to parent spel_system
+ * @lock:		Mutex protecting register access
+ * @status_reg:		Energy counter register
+ * @id:			Domain type ID
+ * @limits:		Bitmask of power limit IDs supported by this domain
+ * @cached_power_limit: Per-PL limit and enable fields, snapshotted by
+ *			spel_domain_pm_freeze() across a hibernation cycle
+ *			and replayed by spel_domain_pm_restore().
+ * @cached_time_window: Per-PL time window fields, snapshotted and replayed
+ *			the same way as @cached_power_limit.
+ */
+struct spel_domain {
+	struct powercap_zone power_zone;
+	struct spel_system *sp;
+	struct mutex lock; /* Protects register read/write operations */
+	void __iomem *status_reg;
+	enum spel_domain_type id;
+	u32 limits;
+	u32 cached_power_limit[POWER_LIMITS_MAX];
+	u32 cached_time_window[POWER_LIMITS_MAX];
+};
+
+/**
+ * struct spel_system - SPEL system
+ * @control_type:	Embedded powercap control type
+ * @hierarchy:		Powercap hierarchy
+ * @node_base:		Base address for node registers
+ * @constraint_base:	Base address for constraint registers
+ * @config_base:	Base address for config registers
+ * @dev:		Device pointer for logging
+ * @pl_capabilities:	Power limit capability bits, read once at init
+ * @power_unit_shift:	Power unit exponent (base unit: one watt)
+ * @energy_unit_shift:	Energy unit exponent (base unit: one joule)
+ * @time_unit_shift:	Time unit exponent (base unit: one millisecond)
+ */
+struct spel_system {
+	struct powercap_control_type control_type;
+	struct powercap_hierarchy *hierarchy;
+	void __iomem *node_base;
+	void __iomem *constraint_base;
+	void __iomem *config_base;
+	struct device *dev;
+	u32 pl_capabilities;
+	unsigned int power_unit_shift;
+	unsigned int energy_unit_shift;
+	unsigned int time_unit_shift;
+};
+
+#define power_zone_to_spel_domain(_zone) \
+	container_of(_zone, struct spel_domain, power_zone)
+
+#define spel_domain_to_system(sd) ((sd)->sp)
+
+#define control_type_to_spel_system(_pct) \
+	container_of((_pct), struct spel_system, control_type)
+
+/* Power limit names */
+static const char * const pl_names[] = {
+	[POWER_LIMIT1] = "pl1",
+	[POWER_LIMIT2] = "pl2",
+	[POWER_LIMIT3] = "pl3",
+	[POWER_LIMIT4] = "pl4",
+};
+
+/* Constraint configuration */
+static const struct spel_constraint_info constraints[] = {
+	/* SYS domain constraints */
+	{ 0x10, 0x70, BIT(0), SPEL_DOMAIN_SYS, POWER_LIMIT1 },
+	{ 0x14, 0x74, BIT(1), SPEL_DOMAIN_SYS, POWER_LIMIT2 },
+	{ 0x18, 0x78, BIT(2), SPEL_DOMAIN_SYS, POWER_LIMIT3 },
+	{ 0x1c, 0x7c, BIT(3), SPEL_DOMAIN_SYS, POWER_LIMIT4 },
+	/* SoC domain constraints */
+	{ 0x00, 0x60, BIT(4), SPEL_DOMAIN_SOC, POWER_LIMIT1 },
+	{ 0x04, 0x64, BIT(5), SPEL_DOMAIN_SOC, POWER_LIMIT2 },
+	{ 0x08, 0x68, BIT(6), SPEL_DOMAIN_SOC, POWER_LIMIT3 },
+	{ 0x0c, 0x6c, BIT(7), SPEL_DOMAIN_SOC, POWER_LIMIT4 },
+};
+
+/* Glymur SPEL hierarchy node definitions */
+static struct powercap_node glymur_spel_hierarchy_nodes[] = {
+	[0] = {
+		.name = "sys",
+		.parent = NULL,
+		.data = &(struct spel_domain_data) { .reg_offset = 0x40, .id = SPEL_DOMAIN_SYS },
+	},
+	[1] = {
+		.name = "soc",
+		.parent = &glymur_spel_hierarchy_nodes[0],
+		.data = &(struct spel_domain_data) { .reg_offset = 0x00, .id = SPEL_DOMAIN_SOC },
+	},
+	[2] = {
+		.name = "cl0",
+		.parent = &glymur_spel_hierarchy_nodes[1],
+		.data = &(struct spel_domain_data) { .reg_offset = 0x5c, .id = SPEL_DOMAIN_CL0 },
+	},
+	[3] = {
+		.name = "cl1",
+		.parent = &glymur_spel_hierarchy_nodes[1],
+		.data = &(struct spel_domain_data) { .reg_offset = 0x60, .id = SPEL_DOMAIN_CL1 },
+	},
+	[4] = {
+		.name = "cl2",
+		.parent = &glymur_spel_hierarchy_nodes[1],
+		.data = &(struct spel_domain_data) { .reg_offset = 0x64, .id = SPEL_DOMAIN_CL2 },
+	},
+	[5] = {
+		.name = "igpu",
+		.parent = &glymur_spel_hierarchy_nodes[1],
+		.data = &(struct spel_domain_data) { .reg_offset = 0x08, .id = SPEL_DOMAIN_IGPU },
+	},
+	[6] = {
+		.name = "nsp",
+		.parent = &glymur_spel_hierarchy_nodes[1],
+		.data = &(struct spel_domain_data) { .reg_offset = 0x0c, .id = SPEL_DOMAIN_NSP },
+	},
+	[7] = {
+		.name = "infra",
+		.parent = &glymur_spel_hierarchy_nodes[1],
+		.data = &(struct spel_domain_data) { .reg_offset = 0x18, .id = SPEL_DOMAIN_INFRA },
+	},
+	[8] = {
+		.name = "mmcx",
+		.parent = &glymur_spel_hierarchy_nodes[1],
+		.data = &(struct spel_domain_data) { .reg_offset = 0x10, .id = SPEL_DOMAIN_MMCX },
+	},
+};
+
+static const struct powercap_hierarchy glymur_spel_hierarchy_template = {
+	.nodes = glymur_spel_hierarchy_nodes,
+	.nr_nodes = ARRAY_SIZE(glymur_spel_hierarchy_nodes),
+};
+
+static bool is_pl_valid(struct spel_domain *sd, int pl)
+{
+	return !!(sd->limits & BIT(pl));
+}
+
+static const struct spel_constraint_info *spel_find_constraint(struct spel_domain *sd, int pl)
+{
+	for (int i = 0; i < ARRAY_SIZE(constraints); i++) {
+		const struct spel_constraint_info *ci = &constraints[i];
+
+		if (ci->domain_id == sd->id && ci->pl_id == pl)
+			return ci;
+	}
+
+	return NULL;
+}
+
+static u64 spel_unit_xlate(struct spel_domain *sd, enum unit_type type,
+			   u64 value, bool to_raw)
+{
+	struct spel_system *sp = spel_domain_to_system(sd);
+	u32 shift, scale;
+
+	switch (type) {
+	case POWER_UNIT:
+		shift = sp->power_unit_shift;
+		scale = MEGA;
+		break;
+	case ENERGY_UNIT:
+		shift = sp->energy_unit_shift;
+		scale = MEGA;
+		break;
+	case TIME_UNIT:
+		shift = sp->time_unit_shift;
+		scale = MILLI;
+		break;
+	default:
+		return value;
+	}
+
+	if (to_raw) {
+		u64 numerator;
+
+		/*
+		 * value is an unclamped u64 from sysfs. Reject inputs that would
+		 * overflow the multiply, or the (numerator + scale / 2) rounding
+		 * add inside DIV_ROUND_CLOSEST_ULL(), instead of silently wrapping.
+		 */
+		if (check_mul_overflow(value, BIT_ULL(shift), &numerator) ||
+		    numerator > U64_MAX - scale / 2)
+			return U64_MAX;
+
+		return DIV_ROUND_CLOSEST_ULL(numerator, scale);
+	}
+
+	/* Hardware values are at most 32 bits, so the product fits in u64. */
+	return (value * scale) >> shift;
+}
+
+static int spel_read_pl_data(struct spel_domain *sd, int pl,
+			     enum pl_ops_type pl_op, u64 *data)
+{
+	struct spel_system *sp = spel_domain_to_system(sd);
+	const struct spel_constraint_info *ci;
+	u64 value;
+
+	if (!is_pl_valid(sd, pl))
+		return -EINVAL;
+
+	ci = spel_find_constraint(sd, pl);
+	if (!ci)
+		return -EOPNOTSUPP;
+
+	guard(mutex)(&sd->lock);
+
+	switch (pl_op) {
+	case PL_LIMIT:
+		value = readl(sp->constraint_base + ci->limit_offset);
+		/*
+		 * A PL is disabled when POWER_LIMIT_ENABLE is clear;
+		 * report it as 0 to match the write-side convention.
+		 */
+		if (!(value & POWER_LIMIT_ENABLE))
+			value = 0;
+		else
+			value = FIELD_GET(POWER_LIMIT_MASK, value);
+		*data = spel_unit_xlate(sd, POWER_UNIT, value, false);
+		break;
+	case PL_TIME_WINDOW:
+		value = readl(sp->constraint_base + ci->time_window_offset);
+		/* Decode time window: bits [22:16] are upper 7 bits, [14:0] are lower 15 bits */
+		value = (FIELD_GET(TIME_WINDOW_MASK_H, value) << 15) |
+			FIELD_GET(TIME_WINDOW_MASK_L, value);
+		*data = spel_unit_xlate(sd, TIME_UNIT, value, false);
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int spel_write_pl_data(struct spel_domain *sd, int pl,
+			      enum pl_ops_type pl_op, unsigned long long value)
+{
+	struct spel_system *sp = spel_domain_to_system(sd);
+	const struct spel_constraint_info *ci;
+	void __iomem *limit_reg, *window_reg;
+	u32 reg_val, new_val;
+	u64 raw;
+
+	if (!is_pl_valid(sd, pl))
+		return -EINVAL;
+
+	ci = spel_find_constraint(sd, pl);
+	if (!ci)
+		return -EOPNOTSUPP;
+
+	limit_reg = sp->constraint_base + ci->limit_offset;
+	window_reg = sp->constraint_base + ci->time_window_offset;
+
+	guard(mutex)(&sd->lock);
+
+	switch (pl_op) {
+	case PL_LIMIT:
+		reg_val = readl(limit_reg);
+		/*
+		 * Range-check the full u64 conversion before narrowing to the
+		 * u32 register field, so an out-of-range value that happens
+		 * to truncate into range cannot slip past this check.
+		 */
+		raw = spel_unit_xlate(sd, POWER_UNIT, value, true);
+		if (raw > FIELD_MAX(POWER_LIMIT_MASK))
+			return -EINVAL;
+		new_val = raw;
+
+		/* Do not let a non-zero limit round down to "disabled". */
+		if (value && !new_val)
+			new_val = 1;
+
+		FIELD_MODIFY(POWER_LIMIT_MASK, &reg_val, new_val);
+
+		/*
+		 * Enable/Disable PL based on the value:
+		 * - If value is 0, disable the PL (clear enable bit)
+		 * - If value is non-zero, enable the PL (set enable bit)
+		 */
+		FIELD_MODIFY(POWER_LIMIT_ENABLE, &reg_val, !!new_val);
+
+		writel(reg_val, limit_reg);
+		return 0;
+
+	case PL_TIME_WINDOW:
+		/*
+		 * Encode time window: upper 7 bits to [22:16], lower 15 bits to [14:0]
+		 */
+		reg_val = readl(window_reg);
+		raw = spel_unit_xlate(sd, TIME_UNIT, value, true);
+		if (raw > TIME_WINDOW_MAX)
+			return -EINVAL;
+		new_val = raw;
+
+		/* Do not let a non-zero time window round down to 0. */
+		if (value && !new_val)
+			new_val = 1;
+
+		/* Read-modify-write to preserve other bits */
+		FIELD_MODIFY(TIME_WINDOW_MASK_H, &reg_val, new_val >> 15);
+		FIELD_MODIFY(TIME_WINDOW_MASK_L, &reg_val, new_val & FIELD_MAX(TIME_WINDOW_MASK_L));
+		writel(reg_val, window_reg);
+
+		/*
+		 * Time window register update doesn't trigger firmware interrupt.
+		 * Write to the PL register with current value to trigger the interrupt.
+		 */
+		writel(readl(limit_reg), limit_reg);
+		return 0;
+
+	default:
+		return -EINVAL;
+	}
+}
+
+static int spel_get_energy_counter(struct powercap_zone *power_zone, u64 *energy_raw)
+{
+	struct spel_domain *sd = power_zone_to_spel_domain(power_zone);
+	u32 value = readl(sd->status_reg);
+
+	*energy_raw = spel_unit_xlate(sd, ENERGY_UNIT, value, false);
+
+	return 0;
+}
+
+static int spel_get_max_energy_counter(struct powercap_zone *pcd_dev, u64 *energy)
+{
+	struct spel_domain *sd = power_zone_to_spel_domain(pcd_dev);
+
+	*energy = spel_unit_xlate(sd, ENERGY_UNIT, ENERGY_STATUS_MASK, false);
+
+	return 0;
+}
+
+static int spel_release_zone(struct powercap_zone *power_zone)
+{
+	struct spel_domain *sd = power_zone_to_spel_domain(power_zone);
+
+	/* Destroy mutex and free domain */
+	mutex_destroy(&sd->lock);
+	kfree(sd);
+
+	return 0;
+}
+
+static void spel_domain_pm_freeze(struct spel_domain *sd)
+{
+	struct spel_system *sp = spel_domain_to_system(sd);
+
+	guard(mutex)(&sd->lock);
+
+	for (int i = 0; i < ARRAY_SIZE(constraints); i++) {
+		const struct spel_constraint_info *ci = &constraints[i];
+
+		if (ci->domain_id != sd->id || !is_pl_valid(sd, ci->pl_id))
+			continue;
+
+		sd->cached_power_limit[ci->pl_id] =
+			readl(sp->constraint_base + ci->limit_offset) &
+			(POWER_LIMIT_MASK | POWER_LIMIT_ENABLE);
+		sd->cached_time_window[ci->pl_id] =
+			readl(sp->constraint_base + ci->time_window_offset) &
+			(TIME_WINDOW_MASK_H | TIME_WINDOW_MASK_L);
+	}
+}
+
+static void spel_domain_pm_restore(struct spel_domain *sd)
+{
+	struct spel_system *sp = spel_domain_to_system(sd);
+
+	guard(mutex)(&sd->lock);
+
+	for (int i = 0; i < ARRAY_SIZE(constraints); i++) {
+		const struct spel_constraint_info *ci = &constraints[i];
+		void __iomem *reg;
+		u32 value;
+
+		if (ci->domain_id != sd->id || !is_pl_valid(sd, ci->pl_id))
+			continue;
+
+		reg = sp->constraint_base + ci->time_window_offset;
+		value = readl(reg) & ~(TIME_WINDOW_MASK_H | TIME_WINDOW_MASK_L);
+		writel(value | sd->cached_time_window[ci->pl_id], reg);
+
+		/* Write the limit last to notify firmware of both updates. */
+		reg = sp->constraint_base + ci->limit_offset;
+		value = readl(reg) & ~(POWER_LIMIT_MASK | POWER_LIMIT_ENABLE);
+		writel(value | sd->cached_power_limit[ci->pl_id], reg);
+	}
+}
+
+static int spel_find_nr_power_limit(struct spel_domain *sd)
+{
+	int nr_pl = 0;
+
+	for (int i = 0; i < ARRAY_SIZE(pl_names); i++) {
+		if (is_pl_valid(sd, i))
+			nr_pl++;
+	}
+
+	return nr_pl;
+}
+
+static const struct powercap_zone_ops zone_ops = {
+	.get_energy_uj = spel_get_energy_counter,
+	.get_max_energy_range_uj = spel_get_max_energy_counter,
+	.release = spel_release_zone,
+};
+
+static int spel_constraint_to_pl(struct spel_domain *sd, int cid)
+{
+	int id = 0;
+
+	for (int i = 0; i < ARRAY_SIZE(pl_names); i++) {
+		if (is_pl_valid(sd, i) && id++ == cid)
+			return i;
+	}
+
+	return -EINVAL;
+}
+
+static int spel_set_power_limit(struct powercap_zone *power_zone, int cid,
+				u64 power_limit)
+{
+	struct spel_domain *sd = power_zone_to_spel_domain(power_zone);
+	int id;
+
+	id = spel_constraint_to_pl(sd, cid);
+	if (id < 0)
+		return id;
+
+	return spel_write_pl_data(sd, id, PL_LIMIT, power_limit);
+}
+
+static int spel_get_power_limit(struct powercap_zone *power_zone, int cid,
+				u64 *data)
+{
+	struct spel_domain *sd = power_zone_to_spel_domain(power_zone);
+	u64 val;
+	int ret, id;
+
+	id = spel_constraint_to_pl(sd, cid);
+	if (id < 0)
+		return id;
+
+	ret = spel_read_pl_data(sd, id, PL_LIMIT, &val);
+	if (!ret)
+		*data = val;
+
+	return ret;
+}
+
+static int spel_set_time_window(struct powercap_zone *power_zone, int cid,
+				u64 window)
+{
+	struct spel_domain *sd = power_zone_to_spel_domain(power_zone);
+	int id;
+
+	id = spel_constraint_to_pl(sd, cid);
+	if (id < 0)
+		return id;
+
+	return spel_write_pl_data(sd, id, PL_TIME_WINDOW, window);
+}
+
+static int spel_get_time_window(struct powercap_zone *power_zone, int cid,
+				u64 *data)
+{
+	struct spel_domain *sd = power_zone_to_spel_domain(power_zone);
+	u64 val;
+	int ret, id;
+
+	id = spel_constraint_to_pl(sd, cid);
+	if (id < 0)
+		return id;
+
+	ret = spel_read_pl_data(sd, id, PL_TIME_WINDOW, &val);
+	if (!ret)
+		*data = val;
+
+	return ret;
+}
+
+static const char *spel_get_constraint_name(struct powercap_zone *power_zone,
+					    int cid)
+{
+	struct spel_domain *sd = power_zone_to_spel_domain(power_zone);
+	int id;
+
+	id = spel_constraint_to_pl(sd, cid);
+	if (id >= 0 && id < ARRAY_SIZE(pl_names))
+		return pl_names[id];
+
+	return NULL;
+}
+
+static const struct powercap_zone_constraint_ops constraint_ops = {
+	.set_power_limit_uw = spel_set_power_limit,
+	.get_power_limit_uw = spel_get_power_limit,
+	.set_time_window_us = spel_set_time_window,
+	.get_time_window_us = spel_get_time_window,
+	.get_name = spel_get_constraint_name,
+};
+
+static void spel_update_unit(struct spel_system *sp)
+{
+	u32 value;
+
+	/* Read power_unit and time_unit from offset 0x0 */
+	value = readl(sp->config_base);
+
+	/* Keep exponents to avoid truncating fractional units. */
+	sp->power_unit_shift = FIELD_GET(POWER_UNIT_MASK, value);
+	sp->time_unit_shift = FIELD_GET(TIME_UNIT_MASK, value);
+
+	/* Read energy_unit from ENERGY_RPT_UNIT_OFFSET */
+	value = readl(sp->config_base + ENERGY_RPT_UNIT_OFFSET);
+
+	sp->energy_unit_shift = FIELD_GET(ENERGY_UNIT_MASK, value);
+
+	dev_dbg(sp->dev, "Unit shifts: energy=%u, time=%u, power=%u\n",
+		sp->energy_unit_shift, sp->time_unit_shift, sp->power_unit_shift);
+}
+
+static u32 spel_get_domain_limits(struct spel_system *sp, enum spel_domain_type domain_id)
+{
+	u32 limits = 0;
+
+	for (int i = 0; i < ARRAY_SIZE(constraints); i++) {
+		const struct spel_constraint_info *ci = &constraints[i];
+
+		if (ci->domain_id == domain_id && sp->pl_capabilities & ci->supported_mask)
+			limits |= BIT(ci->pl_id);
+	}
+
+	return limits;
+}
+
+static int spel_control_type_release(struct powercap_control_type *pct)
+{
+	struct spel_system *sp = control_type_to_spel_system(pct);
+
+	/* Free system structure */
+	kfree(sp);
+
+	return 0;
+}
+
+static const struct powercap_control_type_ops spel_control_type_ops = {
+	.release = spel_control_type_release,
+};
+
+static void spel_init_system(struct spel_system *sp)
+{
+	/* Read unit configuration (common for all domains) */
+	spel_update_unit(sp);
+
+	/* Cache power limit capability bits; per-domain limits are derived in spel_create_zone() */
+	sp->pl_capabilities = readl(sp->config_base + LIMITS_CAPABILITY_OFFSET);
+}
+
+static struct powercap_zone *spel_create_zone(struct powercap_control_type *pct,
+					      const char *name, void *data,
+					      struct powercap_zone *parent)
+{
+	struct spel_system *sp = control_type_to_spel_system(pct);
+	struct spel_domain_data *dd = data;
+	struct spel_domain *sd;
+	struct powercap_zone *pcz;
+	int nr_pl;
+
+	/* Allocate domain */
+	sd = kzalloc_obj(*sd);
+	if (!sd)
+		return ERR_PTR(-ENOMEM);
+
+	/* Initialize domain */
+	sd->sp = sp;
+	sd->id = dd->id;
+	sd->status_reg = sp->node_base + dd->reg_offset;
+	sd->limits = spel_get_domain_limits(sp, dd->id);
+	mutex_init(&sd->lock);
+
+	/* Get power limits for this domain */
+	nr_pl = spel_find_nr_power_limit(sd);
+
+	/* Register powercap zone */
+	pcz = powercap_register_zone(&sd->power_zone, pct, name, parent,
+				     &zone_ops, nr_pl, &constraint_ops);
+	if (IS_ERR(pcz)) {
+		/*
+		 * Don't dev_err_probe() here: spel_probe() already logs the
+		 * failure returned by powercap_hierarchy_create(), which
+		 * also covers errors from outside this callback.
+		 */
+		dev_dbg(sp->dev, "Failed to register power zone %s: %pe\n",
+			name, pcz);
+		mutex_destroy(&sd->lock);
+		kfree(sd);
+	}
+
+	return pcz;
+}
+
+static void spel_destroy_zone(struct powercap_control_type *pct,
+			      struct powercap_zone *zone, void *data)
+{
+	powercap_unregister_zone(pct, zone);
+}
+
+static int spel_probe(struct platform_device *pdev)
+{
+	const struct powercap_hierarchy *template;
+	struct device *dev = &pdev->dev;
+	struct powercap_control_type *ct;
+	struct spel_system *sp;
+	int ret;
+
+	template = device_get_match_data(dev);
+	if (!template)
+		return -ENODEV;
+
+	/* Allocate system structure */
+	sp = kzalloc_obj(*sp);
+	if (!sp)
+		return -ENOMEM;
+
+	sp->dev = dev;
+
+	/* Map config registers (units, capabilities) */
+	sp->config_base = devm_platform_ioremap_resource_byname(pdev, "config");
+	if (IS_ERR(sp->config_base)) {
+		ret = dev_err_probe(dev, PTR_ERR(sp->config_base),
+				    "Failed to map config registers\n");
+		goto err_free_sp;
+	}
+
+	/* Map constraint registers (power limits) */
+	sp->constraint_base = devm_platform_ioremap_resource_byname(pdev, "constraints");
+	if (IS_ERR(sp->constraint_base)) {
+		ret = dev_err_probe(dev, PTR_ERR(sp->constraint_base),
+				    "Failed to map constraint registers\n");
+		goto err_free_sp;
+	}
+
+	/* Map spel domain registers (energy counters) */
+	sp->node_base = devm_platform_ioremap_resource_byname(pdev, "nodes");
+	if (IS_ERR(sp->node_base)) {
+		ret = dev_err_probe(dev, PTR_ERR(sp->node_base),
+				    "Failed to map node registers\n");
+		goto err_free_sp;
+	}
+
+	ct = powercap_register_control_type(&sp->control_type, "qcom-spel",
+					    &spel_control_type_ops);
+	if (IS_ERR(ct))
+		return dev_err_probe(dev, PTR_ERR(ct),
+				    "Failed to register control type\n");
+
+	/* Initialize system and domains */
+	spel_init_system(sp);
+
+	/* Duplicate the hierarchy template */
+	sp->hierarchy = powercap_hierarchy_dup(template);
+	if (IS_ERR(sp->hierarchy)) {
+		ret = dev_err_probe(dev, PTR_ERR(sp->hierarchy),
+				    "Failed to duplicate hierarchy\n");
+		goto err_unregister_control;
+	}
+
+	/* Create the powercap hierarchy */
+	ret = powercap_hierarchy_create(ct, sp->hierarchy, spel_create_zone,
+					spel_destroy_zone);
+	if (ret) {
+		ret = dev_err_probe(dev, ret, "Failed to create powercap hierarchy\n");
+		goto err_free_hierarchy;
+	}
+
+	platform_set_drvdata(pdev, sp);
+
+	return 0;
+
+err_free_hierarchy:
+	powercap_hierarchy_free(sp->hierarchy);
+err_unregister_control:
+	/*
+	 * Unregister control type - this triggers the release callback
+	 * which will free the spel_system structure.
+	 * Return directly to avoid double free.
+	 */
+	powercap_unregister_control_type(ct);
+	return ret;
+err_free_sp:
+	kfree(sp);
+	return ret;
+}
+
+static void spel_remove(struct platform_device *pdev)
+{
+	struct spel_system *sp = platform_get_drvdata(pdev);
+
+	/* Destroy the hierarchy (unregisters all zones) */
+	powercap_hierarchy_destroy(&sp->control_type, sp->hierarchy, spel_destroy_zone);
+
+	/* Free the hierarchy */
+	powercap_hierarchy_free(sp->hierarchy);
+
+	/*
+	 * Unregister control type - this will trigger the release callback
+	 * which will free the spel_system structure. Domain cleanup already
+	 * happened above via powercap_hierarchy_destroy().
+	 */
+	powercap_unregister_control_type(&sp->control_type);
+}
+
+static int spel_pm_freeze(struct device *dev)
+{
+	struct spel_system *sp = dev_get_drvdata(dev);
+
+	for (size_t i = 0; i < sp->hierarchy->nr_nodes; i++) {
+		struct powercap_zone *zone = sp->hierarchy->nodes[i].zone;
+
+		if (zone)
+			spel_domain_pm_freeze(power_zone_to_spel_domain(zone));
+	}
+
+	return 0;
+}
+
+static int spel_pm_restore(struct device *dev)
+{
+	struct spel_system *sp = dev_get_drvdata(dev);
+
+	for (size_t i = 0; i < sp->hierarchy->nr_nodes; i++) {
+		struct powercap_zone *zone = sp->hierarchy->nodes[i].zone;
+
+		if (zone)
+			spel_domain_pm_restore(power_zone_to_spel_domain(zone));
+	}
+
+	return 0;
+}
+
+static const struct dev_pm_ops spel_pm_ops = {
+	.freeze = spel_pm_freeze,
+	.thaw = spel_pm_restore,
+	.restore = spel_pm_restore,
+};
+
+static const struct of_device_id spel_of_match[] = {
+	{ .compatible = "qcom,glymur-spel", .data = &glymur_spel_hierarchy_template },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, spel_of_match);
+
+static struct platform_driver spel_driver = {
+	.probe = spel_probe,
+	.remove = spel_remove,
+	.driver = {
+		.name = "qcom_spel",
+		.of_match_table = spel_of_match,
+		.pm = pm_sleep_ptr(&spel_pm_ops),
+	},
+};
+
+module_platform_driver(spel_driver);
+
+MODULE_DESCRIPTION("Qualcomm SPEL Powercap Driver");
+MODULE_LICENSE("GPL");

-- 
2.43.0

