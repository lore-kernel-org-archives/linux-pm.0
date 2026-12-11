Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998748;
	b=u4dCixnAhk2T9rQi6EOWSL2oc3Fd3pFkZ9VBArd0zvswMoPq2t4LXhzWk9TULPx9uGk7
	 mdYBkQAx4yj9naLRy7THO9S+eRHkuTTdPccDYYCXCqqRbhQqMyJXtcdrKLEIUwJ46CRxZ
	 pzMJ46pABtamKEP2qiv5oqKe4vyRiYEdByIOkqy/ApuFbQuMhRrIiuA57ZNA3f2yYaNou
	 jl0egk4jDTbSMj5tkUDznAJJ/7m0mSAGtr75ybX+g3+te8AKy81kEQGP/Y64WiaCNPp/+
	 Fs/btEMQz0hGiPAxbWMTKtZnPvZSe7sARrB/oKNaoQJbCHyOtXTPbEZHVBP9CvpkXnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UlPn9DiemwhKWydAAsI2uzTLQaZGJsSKtaK0TABL4Mo=;
	b=rnTMq/FI4CN5aISJpeLdxsyTao2LOwHGf0ma5Sk3Gzv3gmhXNfNAENyuO6KBferkwJ9x
	 V9izReXk5u/2zqRKYQMochEEwthXNjUheiMeiuTUq1wJ3XLUn2Gf4N61ffSqrcqLL2dXM
	 /n4p5ZGwYteQ51+LFP/K89EFqWRnbV7Ys1FwG3GckWTqDYSDqfxadH3vS663QdzBWQHON
	 B4e2MuCAakP208PBOUABbsNsiyfiW4i3TN5A6lTNVI0fE5mjUCxfvzEf0R1GN8MGtttQw
	 rk+3PaRKB2zQ7va61V6SyiBvKLuX1mVpk+m1urjn7cO3sSE0rX1R0uMQfULsu/m850w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="iHj/m3K0";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Db2/urCb";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ADF7606A31A
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ADF7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iHj/m3K0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Db2/urCb
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p4aF1483769
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:19:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UlPn9DiemwhKWydAAsI2uzTLQaZGJsSKtaK0TABL4Mo=; b=iHj/m3K0idvZSm9h
	so/fBb9ktFuXA38nI00Cb1XIjtlOoIW54hLaPTzQZEfZ1ZGD2Sw596QYCybkVG7F
	wYD01lokzsipOR8odeSDxRD+EZAw+KyaPmRCalS0e6tEJMj3KNg40wwwoAHDQdsD
	Sdy/HfbdvZ9dGPtxanZrpkrcqPuEE/BAY6Aki2xGzoUSkeZmbcvVabrUTMP1jcba
	3CEoZPfkJem8gUeaGpWhAKhbj/P0aN88qeZ1/W5B95WxxwAh7oFwKxD2NwpFkDs7
	ZPAxbwIUdCfPgX5etuO7cJIlrwQfu1whX5Y8YubRs/EW9rsqpYCvY0cAilMq6RHp
	cptvgQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhkq5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:19:06 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e119cacab1so795332b3a.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:19:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998745; x=1797603545; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UlPn9DiemwhKWydAAsI2uzTLQaZGJsSKtaK0TABL4Mo=;
        b=Db2/urCbXMGDybe0PjKKn4UNGSdBsIApfTnfz8DSUYeibz2a6TeUECiIlxWnM2SM6B
         xmIuNZ7Y11QMUzgvLQGaHLMuWzGmJLIkQh2QMA+2Iq7RK/2N4/Gz1r9lK0PWSAI/ulFY
         ReCKaEkEydmg3E1ivHO4O1uxGplLyRuUZXyODlzeL/NKY/vDhNHRPnFc7QIRSiXA13aZ
         IMbpmH2UAlyWAXVGBCyc5g/mDAD2+g5fTNhMBv9LFWbhg1vRYqirfwfQm/M4KjTHj4AK
         xNeNtc5cO8lI2mESV1CFmhFE2NMc4NtmckEwgYQCn+RF7WGu/Q8p9e3QXcAjpPIBb8T1
         pl7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998745; x=1797603545;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UlPn9DiemwhKWydAAsI2uzTLQaZGJsSKtaK0TABL4Mo=;
        b=Dwc99cx+D/x6Cg6mx3FY6mYcs3m6xgepuqaIFRVE0MV5Ducqg1qBBqfHV+4up1pIcS
         oODGgb7Ar9+fAIN99P7I+gMH6v4RlT+fhCyFT0nsrESKtGZP7c61mIopsI+k3Mvz9zqn
         00kRfuWjbf1Cx/kXsOQxOyEUK7/mDFGJCGsG2C7mWYDdbqEw5h6qO8kXnL3ZoR6zIahG
         WLLGNmMSRTtlsfxCDlXcEnHhf9wUd7LR1/rZwRJunY0GqlsiDZlZsamm25Gax/rZgY7F
         MXbX8t7YjS7S9hAd/nO0AB2JuQHFYSBeu3avAAT2pRAWZeq494hv80O995sirCzpG6Fm
         yaBw==
X-Forwarded-Encrypted: i=1; AL+hErF/kiMwZavX+FWK+WrixM48kVWkPKdgnIftf/wF9pdVqvsgjzznCHNQIpTQi4JeotRTOb03TF/chA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEnxThEWrc6C+eicMu+Rsk/3vz6Z6gIZ8hEgmaM6dFCyCN7YpXd
	tJrWjyFa2NPguGhPBR+8Gx00yJiK2TuUNc3onPVic0N2tlMLsGi2t92TVj9/Nd+BGG8SCXPGGtF
	BYbvFpaBkzwSsGBoPsfXpT95xAXox5sMA7DyOmxjldY1wHm0Sd+KA9zdZeXKNVA==
X-Gm-Gg: AZFdTZe3qMSJ93/QGqaWX+Z4DRQpz/UgO+F/aLq3l2J6wtTwQmAp9k0wDz4scBe7+2J
	m9EwgZVHhWJljuxtHRa/X0pDVSU6+mlit4XySqqH8kOTElDpoTYf2QfO4mlELozdDJLpLiX0Ipr
	fXGoxEgTlfmbOnOLyy0Gp4cfYEZVpkR3GLPAh26+APvNFxHXs4/0RKxP4wvGoFX/6JE/bu4Nfqd
	Ys/qTnmWnEKxq/eNGNLbXBTtMupzlNUTAJGhipGPe0KFtkvNVegYrV6nKM8TtTE9ixjDmgH/RnR
	6yihGYblnrQFC6YDgZgINj+X7pOUVvetKQxMvAL2Q8f+qdHHhCDi3GkkZY0nsCVBkEH2XOR0ZiO
	BYXeub5EsHJ3s+LPBzNuJLicISRLDMiXc0PbTkmKoTVyFXFfnVR+9ZlXxFM/ibEEcqEoS+MT6hd
	QyKSxEdNAd
X-Received: by 2002:a05:6a00:94e3:b0:8e1:8f12:3129 with SMTP id d2e1a72fcca58-8e7c69f5c5bmr2973893b3a.10.1796998744706;
        Fri, 11 Dec 2026 06:19:04 -0800 (PST)
X-Received: by 2002:a05:6a00:94e3:b0:8e1:8f12:3129 with SMTP id d2e1a72fcca58-8e7c69f5c5bmr2973847b3a.10.1796998743739;
        Fri, 11 Dec 2026 06:19:03 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a1e24sm1897141b3a.10.2026.12.11.06.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:19:03 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:48:48 +0530
Subject: [PATCH v5 2/3] powercap: qcom: Add SPEL powercap driver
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
Message-Id: <20261211-qcom_spel_driver_upstream-v5-2-0224cd457550@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
In-Reply-To: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998730; l=31584;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=EAibG9UWqXkbQy52unIkgsx78Cw23r4XnV8Bbp1qjjw=;
 b=8g9fTn9miPUXNWtCgBeLBMP5WNUp+sZHZr7n3QZ/cQbjl2x6EPJv47Ud1C12mnpkRWk9ozzNd
 45l7M6Lq/3gAtRPK2mKzuxe8M/UUCc3cEX27m0xCo/twmJvSz+xs7j3
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-GUID: RFktVjXHM5T2wWcMT5CGXXz6aaPTna3s
X-Proofpoint-ORIG-GUID: RFktVjXHM5T2wWcMT5CGXXz6aaPTna3s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX4L39wltrGVpT
 vaij54RdZTN86hA3spLpbmEQ8T7NQ+IF/vI55GrwZ1lavca54WR94AOqxU+Q3gfanRur9nFjiSL
 xuDTk6HddKq3L9XZYx9bWolim6UZaEseNSlGlTK5UJzJMbjmXZ2c7arzAGhXufbiA3Qg+mXzqxv
 Ch0M5/+3du9qUHEhFKDm6l94OJRJigdwgYJX9/UqZRDbXtLaP+Jb/OavLcwgtJKGhOYjxwthb+P
 nUyu5FFhikg6Ik0HC8ddo46F+9F2GYhUAQKruyekMZCN+BideiZn1vZDvVxJAqbk2dhu2Pw6bke
 dqWa3L3YI0Mwr5WJ2uIDe22M/b4YL80FqrqFZCeja60UjcXdIEkxqV7aJbdQsnvLkrQzS3AgpQl
 dhOsuRMY8HOJX/1r5l3NQjLAq8wJvXYqnjohXw+UggMEfJWaPQJdqoWQ023g/iwtX7dbN+q72gy
 plkgKKwANc8Ph42KKpg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX1eZiU7W8F6Z5
 OXbwzfgzJxTks0yaTsyXLBVsdmHvoForlJkcr3IN1lbx+3sebbT9TR9FWszGrULIyh3S4Q+AUqD
 oAYPGZ7X4t10sJR0O/5vB6/asqnwSKo=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c065a cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=e5z1b2Oosww-WPoXRTIA:9 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
based power monitoring and limiting capabilities for various power
domains including System, SoC, CPU clusters, GPU, and various other
subsystems.

Each SPEL instance exposes three MMIO register regions: a config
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
---
 MAINTAINERS                    |   7 +
 drivers/powercap/Kconfig       |   3 +
 drivers/powercap/Makefile      |   1 +
 drivers/powercap/qcom/Kconfig  |  14 +
 drivers/powercap/qcom/Makefile |   2 +
 drivers/powercap/qcom/spel.c   | 903 +++++++++++++++++++++++++++++++++++++++++
 6 files changed, 930 insertions(+)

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
index 000000000000..67dff91c33e1
--- /dev/null
+++ b/drivers/powercap/qcom/spel.c
@@ -0,0 +1,903 @@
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
+	SPEL_DOMAIN_DGPU,
+	SPEL_DOMAIN_NSP,
+	SPEL_DOMAIN_MMCX,
+	SPEL_DOMAIN_INFRA,
+	SPEL_DOMAIN_DRAM,
+	SPEL_DOMAIN_MDM,
+	SPEL_DOMAIN_WLAN,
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
+		.parent = &glymur_spel_hierarchy_nodes[7],
+		.data = &(struct spel_domain_data) { .reg_offset = 0x10, .id = SPEL_DOMAIN_MMCX },
+	},
+	[9] = {
+		.name = "dram",
+		.parent = &glymur_spel_hierarchy_nodes[7],
+		.data = &(struct spel_domain_data) { .reg_offset = 0x1c, .id = SPEL_DOMAIN_DRAM },
+	},
+	[10] = {
+		.name = "wlan",
+		.parent = &glymur_spel_hierarchy_nodes[0],
+		.data = &(struct spel_domain_data) { .reg_offset = 0x4c, .id = SPEL_DOMAIN_WLAN },
+	},
+	[11] = {
+		.name = "mdm",
+		.parent = &glymur_spel_hierarchy_nodes[0],
+		.data = &(struct spel_domain_data) { .reg_offset = 0x48, .id = SPEL_DOMAIN_MDM },
+	},
+	[12] = {
+		.name = "dgpu",
+		.parent = &glymur_spel_hierarchy_nodes[0],
+		.data = &(struct spel_domain_data) { .reg_offset = 0x44, .id = SPEL_DOMAIN_DGPU },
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

