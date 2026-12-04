Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370835;
	b=jMibSc01rOcqwbOI9qFJaqnSDylYV6NrQMW9NdEusJiArXPhsI93CLAs76XpA8jEPpsL
	 FjBt6rxrbB2h198leyvaZvvOSUfmNlPgTp8uqPBCA1IZMDNveoH3AfeEyFpyfw6dO8lT9
	 lQBvTMjrgVlHDA7hwmqF5OYr58MzNlh6vWPpDpaRVWMitFl3ujey0Co4bfOg36UfoOEvy
	 hTS4e9oHWe6HeP4iz/Erf+mW8JKeHymZcCd1CNJB2CybHVkcVQbNoZ/pdYSX+gIHMVQXj
	 EIjyrhBp0ODtA1YTWpFn1f5KueavQblADc5k7fnCsqG1ReG9sTgNGVhBa6/ohg28iGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370835;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iVzjXKowrJlvqil6j0YhrtBPa0m8KNNVjD+1JF4vrUk=;
	b=BmUnf1BxsFjiVNPa+ubuWRsSaXXG8Q78Fgb9b1YiSzKufH8/2aKDoD+qb2HtVXcWQlMv
	 GMFhlJSwOdGgNadfNSPK/BQ4TUgzWdE1+USJQxYHB9RFYQ7dJvolIV4sf2g0YGbFr8QXW
	 UrmmF8VLn9RpcAWjwQ0V/7w+iQz7DaeNDw/TBlxZxAtWtr/9400YVVLyOprk/vciQIdIW
	 RumaeP2/1/eSyxG+zbVVGEuSo0tf3aR3SanRThqvywXkHYelKZUMfNp5KlfHHpJPDKdlA
	 5OJrnmN0c7/6BmD9WGiRAEDiXgY2Hpuj+lwfO2r/8lCwrtBSpuIQPN6dLwfE2dtaprg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A8mkoWNF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jgcHSd72;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09520606A6A8
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 07:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09520606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A8mkoWNF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jgcHSd72
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GJPo232943
	for <linux-pm@vger.kernel.org>; Fri, 4 Dec 2026 07:53:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=iVzjXKowrJl
	vqil6j0YhrtBPa0m8KNNVjD+1JF4vrUk=; b=A8mkoWNFTJUSHbqh5DJlE9hBSyj
	CGZaqdYv9zS0rpjyK/gDQA0yoOLJDHho6j7AGxu5qeyWG7eAIgV3dW54qo+3KLtq
	dKrg4OXuek4z6VcTt/SCwqgf+9Qd1DujAtEZcFehP4OzrnM2EFI6LX/g92MtQTEy
	riPb4CWy+ZGrY/B9p6+xc1AJruw9ysGdc9JJSQ0xq32mZ/8cShgMujYUqODFAmcW
	UhUKozMwQt7GkQA87EJoddV/+NKzfSACOFdUYhQuAlkRtqu1xKEHFiWNQYgphEwa
	hsTj9SFITzdo/NlBxZ7voGJsu5ctTC3IDzwiJAF2Mnn9BZYkePrUj6MHsQg==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r0e5t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 07:53:53 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99f110f1ae9so348087241.3
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 23:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370832; x=1796975632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iVzjXKowrJlvqil6j0YhrtBPa0m8KNNVjD+1JF4vrUk=;
        b=jgcHSd72oQ9Bn+36qOoKnK9LKSXsgKe7OPOkZzs0kpzmnq9kHMAUlu3OR2jm+cJW+L
         funqURNTODGzC6aJGj5dIFl/HHLBh7QufYp8HjNQIFopBsNT9riwv4n8JCRvFNlHJf6m
         Zc8fCBkyV8oUufTCCnWFGmfccPU58HzZXH+26RN2GzAWJJDCHRhNfpi7PyyUQBozUZgm
         Di9yBWjDK9kqtaVGQ6REfN9eXtlMEl1m91ngHmPpSNvPaeghN4u17LwlfJi+w52EJS+g
         wr48TSXbbPsffwLDU3/DjWdDnn8VorsuIfqEb/9ZS5JdpvXlTSLibL0TIPygifv9roOI
         5YLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370832; x=1796975632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iVzjXKowrJlvqil6j0YhrtBPa0m8KNNVjD+1JF4vrUk=;
        b=LiCyRrAtCCfs5X8aF8OPEdj9Qm9cwQjpZyuW7ZxwDAFxQ4wjBbFcYmK5c8cWvvbrBz
         zUUDFkizaM5nwWkxqVKBRSl5BzswjdYwXVY8hL+eg4iY0cA/0y0c3g+r8AOWn25LjrpC
         OCXMm9FabNO14wQXxvKdhMbu8yGpjg1u16SPoyhdIYvRmdLDZy7dv6R75t/pvtiCP2yt
         6s0ycgut5OU+5TAFSalrEZeQo+t92c1K6XpMaEwtkJ+EKsJYPY+qPIINkKmpQp3pc2H8
         8uyy2+JQ1f+yGenV4xlVr2XUbygifk9aDwMW5293VS9IKY+DacRDIDMGgwqo6zr2b/y+
         DJSg==
X-Forwarded-Encrypted: i=1; AL+hErFWyxjIR57hmAj0KxRfDYKu2LUcRUd5NJrztNv6P0Mq74rx/tVjkVakx05GO8CxZUDodFTvzWnQPQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8amml2cMIXsODsgM1T2QVSQdiT5SEL2iJS5wwDIhRGWggGlQYq
	4dKsQzoAqmNHjciG/bY/eD9gzvM2cITnZAhchBOPhJs/VABZXa0hAhL4RASHjMRzAFhQ0cAnujF
	tMZ5k5QQuOvk57cihwaEjP3l3N/uMMx5JBwFmNghXeYvE5gPvGoS6IqS/u8gEAPJmWjPkdSXp
X-Gm-Gg: AZFdTZeqyxWStWJkeWtCNSnHMqNYVTb4HZIPDAuHBaNCBhfYc0Pn4RAuMKcA3VuVXAN
	5399tgDNdc6rLCioTtZOlTzyN09GWZxsfgPDB8hL/8wGIpkbGltqSR7wN3aQiO66MCd+4vfQXP2
	SufMpgg9mqtYP36uBhs1tVrgNkn7yXCyU4MhoJG6U41AZHkhZW4pQQ1JJ8brcCVz7YCBfGnrd0x
	wBAK8EeE1CK1/SQM5w6BclttKiJ9u3LUOj0qQa5ACsgg1cSjaUUA6UtgHmtjv7kGWdPX9LqfItQ
	IuySMLveEwr2f+WihFH9I8YVtd6ANDoiWPAmldrGqiqv+qEZ4rfyG9EneFJnhldp+6b8ETccMQr
	s8DAJXv1houPEe9PjIhRnDnln7A+2sla+5nlbMcgg6gUF1a0OIzITdbHeGH1Q67pyx1azbhyA
X-Received: by 2002:a05:6102:418d:b0:7b2:f3ff:6b34 with SMTP id ada2fe7eead31-7daec5430d8mr921193137.1.1796370831872;
        Thu, 03 Dec 2026 23:53:51 -0800 (PST)
X-Received: by 2002:a05:6102:418d:b0:7b2:f3ff:6b34 with SMTP id ada2fe7eead31-7daec5430d8mr921164137.1.1796370831348;
        Thu, 03 Dec 2026 23:53:51 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:53:50 -0800 (PST)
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
Subject: [PATCH v2 04/10] media: qcom: cam-icc: add the Titan camera NoC driver
Date: Fri,  4 Dec 2026 09:53:33 +0200
Message-Id: <20261204075339.4077387-5-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX2Uk/7D1VaDBT
 rr9NGHTyfCs5vSAgxQanJsF6SplXCLRYTsLeLbx3uYnRp8eV/5G8rC2Dzus/0OyIvvEHgQvCmIH
 yT5KqGeK8ucB5PV5/8uEfxmA2/Ymzvg=
X-Authority-Analysis: v=2.4 cv=bIaDs/+Z c=1 sm=1 tr=0 ts=6b127191 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=kzNN0mOwVGWFniDxzdgA:9 a=e0Q1ZoPlynvkZBZt:21 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: M0Nxl2NoLK6b5QX5Bng4L9e9uBkWvUO3
X-Proofpoint-GUID: M0Nxl2NoLK6b5QX5Bng4L9e9uBkWvUO3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX5P+zzM1C5DJw
 FGqQzmFDbv9E45M5D7neg/5jAnMuRjOavXwL0GOA49cSWP4CztNiwr7uQRuUhV3rrrc3g63SfjA
 eXDmZTjMExNiDwQ8+jFiwksHgU9Vv1xKUb08NeoHWOinWtKq2a3KBFgjJA1tJNbLet4h4u/B7ka
 VJ88M6qrVsjLjJdC+djszfedotGQn9Tvx0QwEvHDqNT8q48FsCluRIr6MhRIlUEanKr/y9yiLM1
 d2AuQy7pz21iRFtVs4YSN0/BXkJghY3SBm2e4KZu2AOoZpJRqKy8Iz3ovZN6Nb4OHiCQBNvBHFi
 eGqWAxiPF7ESv4OIApPX9GHbbtdQFlbdcbWE1tvNEhShAWd0leTHGLAXP/imadeh8IWbweJQell
 2pNEb/wrScgs5lEIubNifS6s6NGZ+v9Z9O+zyhJLd0LPmvsESs5p9u91n1vMKz8AOAUCeBjI5HM
 zzCAk+roR13fd6fuRiw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 impostorscore=0 malwarescore=0 clxscore=1015 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040031

Add an interconnect provider for the Titan camera NoC. CAMSS blocks
vote bandwidth on their camera NoC port to DDR and on the camera AHB
path. The driver sets the camera NoC AXI and AHB clock rates from the
aggregated votes, and the rail level through an OPP table.

On every runtime resume the driver writes the static QoS settings and
enables the camera NoC error interrupt.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/Kconfig           |   1 +
 drivers/media/platform/qcom/Makefile          |   1 +
 drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
 drivers/media/platform/qcom/cam-icc/Makefile  |   4 +
 .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 670 ++++++++++++++++++
 .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 127 ++++
 include/media/qcom-cam-icc.h                  |  26 +
 7 files changed, 843 insertions(+)
 create mode 100644 drivers/media/platform/qcom/cam-icc/Kconfig
 create mode 100644 drivers/media/platform/qcom/cam-icc/Makefile
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
 create mode 100644 include/media/qcom-cam-icc.h

diff --git a/drivers/media/platform/qcom/Kconfig b/drivers/media/platform/qcom/Kconfig
index 4f4d3a68e6e5..95ea812c4996 100644
--- a/drivers/media/platform/qcom/Kconfig
+++ b/drivers/media/platform/qcom/Kconfig
@@ -4,4 +4,5 @@ comment "Qualcomm media platform drivers"
 
 source "drivers/media/platform/qcom/camss/Kconfig"
 source "drivers/media/platform/qcom/iris/Kconfig"
+source "drivers/media/platform/qcom/cam-icc/Kconfig"
 source "drivers/media/platform/qcom/venus/Kconfig"
diff --git a/drivers/media/platform/qcom/Makefile b/drivers/media/platform/qcom/Makefile
index ea2221a202c0..f5b95ba6dd98 100644
--- a/drivers/media/platform/qcom/Makefile
+++ b/drivers/media/platform/qcom/Makefile
@@ -1,4 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0-only
 obj-y += camss/
 obj-y += iris/
+obj-y += cam-icc/
 obj-y += venus/
diff --git a/drivers/media/platform/qcom/cam-icc/Kconfig b/drivers/media/platform/qcom/cam-icc/Kconfig
new file mode 100644
index 000000000000..8fae973ce1b0
--- /dev/null
+++ b/drivers/media/platform/qcom/cam-icc/Kconfig
@@ -0,0 +1,14 @@
+# SPDX-License-Identifier: GPL-2.0-only
+config QCOM_CAM_ICC
+	tristate "Qualcomm Titan camera NoC core driver"
+	depends on ARCH_QCOM || COMPILE_TEST
+	depends on COMMON_CLK && PM
+	depends on INTERCONNECT
+	select PM_OPP
+	default ARCH_QCOM
+	help
+	  Core driver for the camera NoC of Qualcomm SoCs. It manages the
+	  camera NoC resources shared by the camera drivers (CAMSS).
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called qcom-cam-icc.
diff --git a/drivers/media/platform/qcom/cam-icc/Makefile b/drivers/media/platform/qcom/cam-icc/Makefile
new file mode 100644
index 000000000000..4d1cbf60fea0
--- /dev/null
+++ b/drivers/media/platform/qcom/cam-icc/Makefile
@@ -0,0 +1,4 @@
+# SPDX-License-Identifier: GPL-2.0-only
+qcom-cam-icc-y := qcom-cam-icc-core.o
+
+obj-$(CONFIG_QCOM_CAM_ICC) += qcom-cam-icc.o
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
new file mode 100644
index 000000000000..dbfccdb30da3
--- /dev/null
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
@@ -0,0 +1,670 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/clk.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/interconnect-provider.h>
+#include <linux/interconnect.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/math64.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_platform.h>
+#include <linux/platform_device.h>
+#include <linux/pm_domain.h>
+#include <linux/pm_opp.h>
+#include <linux/pm_runtime.h>
+#include <linux/property.h>
+#include <linux/slab.h>
+
+#include <media/qcom-cam-icc.h>
+
+#include "qcom-cam-icc-core.h"
+
+#define QCOM_CAM_ICC_MIN_BW_KBPS	3000000
+#define QCOM_CAM_ICC_BUS_WIDTH		32
+#define QCOM_CAM_ICC_MARGIN_PCT		20
+#define QCOM_CAM_ICC_CFG_KBPS		76800
+#define QCOM_CAM_ICC_AHB_RATE		80000000
+/* Set minimum bandwidth required to keep data path functional */
+#define QCOM_CAM_ICC_HF_MIN_KBPS	1
+
+#define QCOM_CAM_ICC_ERL_MAINCTL		0x08
+#define QCOM_CAM_ICC_ERL_MAINCTL_STALL_EN	BIT(0)
+#define QCOM_CAM_ICC_ERL_MAINCTL_FAULT_EN	BIT(1)
+#define QCOM_CAM_ICC_ERL_ERRCLR			0x18
+#define QCOM_CAM_ICC_ERL_ERRLOG0		0x20
+#define QCOM_CAM_ICC_ERL_ERRLOG0_CODE		GENMASK(10, 8)
+#define QCOM_CAM_ICC_ERL_ERRLOG1		0x28
+
+struct qcom_cam_icc {
+	struct device *dev;
+	const struct qcom_cam_icc_data *data;
+	void __iomem *base;
+	int irq;
+	u32 irq_mask;
+	struct clk_bulk_data *clks;
+	int num_clks;
+	struct clk *axi_clk;
+	struct clk *ahb_clk;
+	struct icc_provider provider;
+	struct icc_onecell_data *icc_data;
+	u64 axi_rate;
+	unsigned long ahb_rate;
+	struct dev_pm_domain_list *pd_list;
+	struct dev_pm_domain_list *rail_pd_list;
+	struct icc_path *cfg_path;
+	struct icc_path *hf_path;
+};
+
+static int qcom_cam_icc_icc_aggregate(struct icc_node *node, u32 tag, u32 avg_bw,
+				      u32 peak_bw, u32 *agg_avg, u32 *agg_peak)
+{
+	const struct qcom_cam_icc_node *desc = node->data;
+
+	if (desc->merge == QCOM_CAM_ICC_MERGE_SUM_INTERLEAVE) {
+		avg_bw /= 2;
+		peak_bw /= 2;
+	}
+
+	*agg_avg += avg_bw;
+	*agg_peak = max(*agg_peak, peak_bw);
+
+	return 0;
+}
+
+static u64 qcom_cam_icc_axi_rate(struct qcom_cam_icc *camnoc)
+{
+	const struct qcom_cam_icc_data *data = camnoc->data;
+	u64 bw = 0;
+	size_t i;
+
+	for (i = 0; i < data->num_nodes; i++) {
+		const struct qcom_cam_icc_node *desc = &data->nodes[i];
+		struct icc_node *node = camnoc->icc_data->nodes[desc->id];
+
+		if (!desc->rate_node || !node)
+			continue;
+
+		bw = max_t(u64, bw, max(node->avg_bw, node->peak_bw));
+	}
+
+	if (!bw)
+		return 0;
+
+	bw += div_u64(bw * QCOM_CAM_ICC_MARGIN_PCT, 100);
+	bw = max_t(u64, bw, QCOM_CAM_ICC_MIN_BW_KBPS);
+
+	return div_u64(bw * 1000, QCOM_CAM_ICC_BUS_WIDTH);
+}
+
+static int qcom_cam_icc_set_axi_rate(struct qcom_cam_icc *camnoc, u64 rate)
+{
+	unsigned long freq = min_t(u64, rate, ULONG_MAX);
+	struct dev_pm_opp *opp;
+	int ret;
+
+	if (!rate) {
+		ret = clk_set_min_rate(camnoc->axi_clk, 0);
+		if (ret)
+			return ret;
+
+		ret = clk_set_rate(camnoc->axi_clk, 0);
+		if (ret)
+			return ret;
+
+		return dev_pm_opp_set_opp(camnoc->dev, NULL);
+	}
+
+	opp = dev_pm_opp_find_freq_ceil(camnoc->dev, &freq);
+	if (IS_ERR(opp))
+		opp = dev_pm_opp_find_freq_floor(camnoc->dev, &freq);
+	if (IS_ERR(opp))
+		return PTR_ERR(opp);
+
+	ret = dev_pm_opp_set_opp(camnoc->dev, opp);
+	dev_pm_opp_put(opp);
+
+	return ret;
+}
+
+static int qcom_cam_icc_update(struct qcom_cam_icc *camnoc)
+{
+	struct icc_node *ahb = camnoc->icc_data->nodes[camnoc->data->ahb_id];
+	unsigned long ahb_rate;
+	u64 rate;
+	int ret;
+
+	rate = qcom_cam_icc_axi_rate(camnoc);
+	ahb_rate = (ahb && (ahb->avg_bw || ahb->peak_bw)) ? QCOM_CAM_ICC_AHB_RATE : 0;
+	if (rate == camnoc->axi_rate && ahb_rate == camnoc->ahb_rate)
+		return 0;
+
+	if (rate != camnoc->axi_rate) {
+		ret = qcom_cam_icc_set_axi_rate(camnoc, rate);
+		if (ret)
+			return ret;
+
+		camnoc->axi_rate = rate;
+	}
+
+	if (ahb_rate != camnoc->ahb_rate) {
+		ret = clk_set_min_rate(camnoc->ahb_clk, ahb_rate);
+		if (ret)
+			return ret;
+
+		ret = clk_set_rate(camnoc->ahb_clk, ahb_rate);
+		if (ret)
+			return ret;
+
+		camnoc->ahb_rate = ahb_rate;
+	}
+
+	dev_dbg(camnoc->dev, "axi %llu Hz, cpas_ahb %lu Hz\n", rate, ahb_rate);
+
+	return 0;
+}
+
+static int qcom_cam_icc_icc_set(struct icc_node *src, struct icc_node *dst)
+{
+	struct qcom_cam_icc *camnoc = container_of(src->provider, struct qcom_cam_icc, provider);
+
+	return qcom_cam_icc_update(camnoc);
+}
+
+static int qcom_cam_icc_icc_get_bw(struct icc_node *node, u32 *avg, u32 *peak)
+{
+	*avg = 0;
+	*peak = 0;
+
+	return 0;
+}
+
+static int qcom_cam_icc_icc_link_path(struct qcom_cam_icc *camnoc,
+				      struct icc_node *node, const char *path)
+{
+	struct device_node *np = camnoc->dev->of_node;
+	struct icc_node_data *link_data;
+	struct of_phandle_args args;
+	struct icc_node *link;
+	int idx, ret;
+
+	idx = of_property_match_string(np, "interconnect-names", path);
+	if (idx < 0)
+		return idx;
+
+	ret = of_parse_phandle_with_args(np, "interconnects", "#interconnect-cells", idx * 2,
+					 &args);
+	if (ret)
+		return ret;
+
+	link_data = of_icc_get_from_provider(&args);
+	of_node_put(args.np);
+	if (IS_ERR(link_data))
+		return PTR_ERR(link_data);
+
+	link = link_data->node;
+	kfree(link_data);
+
+	return icc_link_nodes(node, &link);
+}
+
+static struct icc_node_data *qcom_cam_icc_xlate(const struct of_phandle_args *spec, void *data)
+{
+	struct icc_node_data *ndata;
+	struct icc_node *node;
+
+	node = of_icc_xlate_onecell(spec, data);
+	if (IS_ERR(node))
+		return ERR_CAST(node);
+
+	ndata = kzalloc_obj(*ndata);
+	if (!ndata)
+		return ERR_PTR(-ENOMEM);
+
+	ndata->node = node;
+	ndata->tag = spec->args[1];
+
+	return ndata;
+}
+
+static int qcom_cam_icc_icc_init(struct qcom_cam_icc *camnoc)
+{
+	const struct qcom_cam_icc_data *data = camnoc->data;
+	struct icc_provider *provider = &camnoc->provider;
+	struct icc_onecell_data *icc_data;
+	size_t i;
+	int ret;
+
+	icc_data = devm_kzalloc(camnoc->dev, struct_size(icc_data, nodes, data->num_ids),
+				GFP_KERNEL);
+	if (!icc_data)
+		return -ENOMEM;
+
+	icc_data->num_nodes = data->num_ids;
+	camnoc->icc_data = icc_data;
+
+	provider->dev = camnoc->dev;
+	provider->set = qcom_cam_icc_icc_set;
+	provider->aggregate = qcom_cam_icc_icc_aggregate;
+	provider->get_bw = qcom_cam_icc_icc_get_bw;
+	provider->xlate_extended = qcom_cam_icc_xlate;
+	provider->data = icc_data;
+	icc_provider_init(provider);
+
+	for (i = 0; i < data->num_nodes; i++) {
+		const struct qcom_cam_icc_node *desc = &data->nodes[i];
+		struct icc_node *node;
+
+		node = icc_node_create_dyn();
+		if (IS_ERR(node)) {
+			ret = PTR_ERR(node);
+			goto err_remove_nodes;
+		}
+
+		ret = icc_node_set_name(node, provider, desc->name);
+		if (ret) {
+			icc_node_destroy(node->id);
+			goto err_remove_nodes;
+		}
+
+		node->data = (void *)desc;
+		icc_data->nodes[desc->id] = node;
+		icc_node_add(node, provider);
+	}
+
+	for (i = 0; i < data->num_nodes; i++) {
+		const struct qcom_cam_icc_node *desc = &data->nodes[i];
+
+		if (desc->link_path)
+			ret = qcom_cam_icc_icc_link_path(camnoc, icc_data->nodes[desc->id],
+							 desc->link_path);
+		else
+			ret = icc_link_nodes(icc_data->nodes[desc->id],
+					     &icc_data->nodes[desc->link]);
+		if (ret)
+			goto err_remove_nodes;
+	}
+
+	ret = icc_provider_register(provider);
+	if (ret)
+		goto err_remove_nodes;
+
+	return 0;
+
+err_remove_nodes:
+	icc_nodes_remove(provider);
+
+	return ret;
+}
+
+static void qcom_cam_icc_qos_init(struct qcom_cam_icc *camnoc)
+{
+	const struct qcom_cam_icc_data *data = camnoc->data;
+	size_t i;
+
+	for (i = 0; i < data->num_qos; i++)
+		writel(data->qos[i].value, camnoc->base + data->qos[i].offset);
+}
+
+static void qcom_cam_icc_irq_init(struct qcom_cam_icc *camnoc)
+{
+	const struct qcom_cam_icc_data *data = camnoc->data;
+	size_t i;
+
+	writel(data->sbm->clear_val, camnoc->base + data->sbm->clear_reg);
+
+	for (i = 0; i < data->num_irq_errs; i++) {
+		const struct qcom_cam_icc_irq_err *err = &data->irq_errs[i];
+
+		writel(1, camnoc->base + err->base + err->clear_off);
+		writel(err->enable_val, camnoc->base + err->base + err->enable_off);
+	}
+
+	if (data->err_logger) {
+		writel(1, camnoc->base + data->err_logger->base + QCOM_CAM_ICC_ERL_ERRCLR);
+		writel(QCOM_CAM_ICC_ERL_MAINCTL_STALL_EN | QCOM_CAM_ICC_ERL_MAINCTL_FAULT_EN,
+		       camnoc->base + data->err_logger->base + QCOM_CAM_ICC_ERL_MAINCTL);
+	}
+
+	writel(camnoc->irq_mask, camnoc->base + data->sbm->enable_reg);
+}
+
+static void qcom_cam_icc_erl_handle(struct qcom_cam_icc *camnoc)
+{
+	void __iomem *erl = camnoc->base + camnoc->data->err_logger->base;
+	u32 log0 = readl(erl + QCOM_CAM_ICC_ERL_ERRLOG0);
+
+	dev_err_ratelimited(camnoc->dev, "slave error, code %lu, errlog0 %#x, errlog1 %#x\n",
+			    FIELD_GET(QCOM_CAM_ICC_ERL_ERRLOG0_CODE, log0), log0,
+			    readl(erl + QCOM_CAM_ICC_ERL_ERRLOG1));
+	writel(1, erl + QCOM_CAM_ICC_ERL_ERRCLR);
+}
+
+static irqreturn_t qcom_cam_icc_irq(int irq, void *dev_id)
+{
+	struct qcom_cam_icc *camnoc = dev_id;
+	const struct qcom_cam_icc_data *data = camnoc->data;
+	u32 status, pending;
+	size_t i;
+
+	if (pm_runtime_get_if_active(camnoc->dev) <= 0)
+		return IRQ_NONE;
+
+	status = readl(camnoc->base + data->sbm->status_reg);
+	pending = status & camnoc->irq_mask;
+	if (!pending) {
+		pm_runtime_put(camnoc->dev);
+		return IRQ_NONE;
+	}
+
+	if (data->err_logger && (pending & data->err_logger->sbm_mask))
+		qcom_cam_icc_erl_handle(camnoc);
+
+	for (i = 0; i < data->num_irq_errs; i++) {
+		const struct qcom_cam_icc_irq_err *err = &data->irq_errs[i];
+
+		if (!(pending & err->sbm_mask))
+			continue;
+
+		dev_err_ratelimited(camnoc->dev, "%s error, status %#x\n", err->name,
+				    readl(camnoc->base + err->base + err->status_off));
+		writel(1, camnoc->base + err->base + err->clear_off);
+	}
+
+	writel(data->sbm->clear_val, camnoc->base + data->sbm->clear_reg);
+
+	pm_runtime_put(camnoc->dev);
+
+	return IRQ_HANDLED;
+}
+
+static int qcom_cam_icc_irq_request(struct platform_device *pdev, struct qcom_cam_icc *camnoc)
+{
+	const struct qcom_cam_icc_data *data = camnoc->data;
+	size_t i;
+	int irq;
+
+	for (i = 0; i < data->num_irq_errs; i++)
+		camnoc->irq_mask |= data->irq_errs[i].sbm_mask;
+
+	if (data->err_logger)
+		camnoc->irq_mask |= data->err_logger->sbm_mask;
+
+	irq = platform_get_irq(pdev, 0);
+	if (irq < 0)
+		return irq;
+
+	camnoc->irq = irq;
+
+	return devm_request_threaded_irq(camnoc->dev, irq, NULL, qcom_cam_icc_irq, IRQF_ONESHOT,
+					 dev_name(camnoc->dev), camnoc);
+}
+
+static int qcom_cam_icc_runtime_suspend(struct device *dev)
+{
+	struct qcom_cam_icc *camnoc = dev_get_drvdata(dev);
+
+	clk_bulk_disable_unprepare(camnoc->num_clks, camnoc->clks);
+	icc_set_bw(camnoc->hf_path, 0, 0);
+	icc_set_bw(camnoc->cfg_path, 0, 0);
+
+	return 0;
+}
+
+static int qcom_cam_icc_runtime_resume(struct device *dev)
+{
+	struct qcom_cam_icc *camnoc = dev_get_drvdata(dev);
+	int ret;
+
+	ret = icc_set_bw(camnoc->cfg_path, 0, QCOM_CAM_ICC_CFG_KBPS);
+	if (ret)
+		return ret;
+
+	ret = icc_set_bw(camnoc->hf_path, 0, QCOM_CAM_ICC_HF_MIN_KBPS);
+	if (ret)
+		goto err_cfg;
+
+	ret = clk_bulk_prepare_enable(camnoc->num_clks, camnoc->clks);
+	if (ret)
+		goto err_cfg;
+
+	qcom_cam_icc_qos_init(camnoc);
+	qcom_cam_icc_irq_init(camnoc);
+
+	return 0;
+
+err_cfg:
+	icc_set_bw(camnoc->hf_path, 0, 0);
+	icc_set_bw(camnoc->cfg_path, 0, 0);
+
+	return ret;
+}
+
+static int qcom_cam_icc_suspend(struct device *dev)
+{
+	struct qcom_cam_icc *camnoc = dev_get_drvdata(dev);
+	int ret;
+
+	disable_irq(camnoc->irq);
+
+	ret = pm_runtime_force_suspend(dev);
+	if (ret)
+		enable_irq(camnoc->irq);
+
+	return ret;
+}
+
+static int qcom_cam_icc_resume(struct device *dev)
+{
+	struct qcom_cam_icc *camnoc = dev_get_drvdata(dev);
+	int ret;
+
+	ret = pm_runtime_force_resume(dev);
+	if (ret)
+		return ret;
+
+	enable_irq(camnoc->irq);
+
+	return 0;
+}
+
+static const struct dev_pm_ops qcom_cam_icc_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(qcom_cam_icc_suspend, qcom_cam_icc_resume)
+	RUNTIME_PM_OPS(qcom_cam_icc_runtime_suspend, qcom_cam_icc_runtime_resume, NULL)
+};
+
+static const char * const qcom_cam_icc_pd_names[] = { "top" };
+
+static const struct dev_pm_domain_attach_data qcom_cam_icc_pd_data = {
+	.pd_names = qcom_cam_icc_pd_names,
+	.num_pd_names = ARRAY_SIZE(qcom_cam_icc_pd_names),
+};
+
+static int qcom_cam_icc_pd_init(struct qcom_cam_icc *camnoc)
+{
+	int ret;
+
+	ret = devm_pm_domain_attach_list(camnoc->dev, &qcom_cam_icc_pd_data, &camnoc->pd_list);
+	if (ret < 0)
+		return ret;
+
+	ret = devm_pm_domain_attach_list(camnoc->dev, camnoc->data->rail_pd_data,
+					 &camnoc->rail_pd_list);
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+static int qcom_cam_icc_config_clks(struct device *dev, struct opp_table *opp_table,
+				    struct dev_pm_opp *opp, void *data, bool scaling_down)
+{
+	struct qcom_cam_icc *camnoc = dev_get_drvdata(dev);
+	unsigned long freq = dev_pm_opp_get_freq(opp);
+	int ret;
+
+	ret = clk_set_min_rate(camnoc->axi_clk, freq);
+	if (ret)
+		return ret;
+
+	return clk_set_rate(camnoc->axi_clk, freq);
+}
+
+static int qcom_cam_icc_opp_init(struct qcom_cam_icc *camnoc)
+{
+	struct dev_pm_opp_config config = {
+		.clk_names = (const char *[]){ camnoc->data->rate_clk, NULL },
+		.config_clks = qcom_cam_icc_config_clks,
+	};
+	int ret;
+
+	ret = devm_pm_opp_set_config(camnoc->dev, &config);
+	if (ret)
+		return ret;
+
+	return devm_pm_opp_of_add_table(camnoc->dev);
+}
+
+static const struct of_device_id qcom_cam_icc_of_match[] = {
+	{ }
+};
+MODULE_DEVICE_TABLE(of, qcom_cam_icc_of_match);
+
+/**
+ * qcom_cam_icc_link() - link a camera NoC client to the camera NoC
+ * @client: client device with a camera NoC path in its "interconnects"
+ *
+ * Add a runtime PM device link from @client to the camera NoC, so that a
+ * runtime resume of @client resumes the camera NoC first. @client must get
+ * its camera NoC interconnect path before this call.
+ *
+ * Return: 0 on success, -ENODEV if @client has no camera NoC path,
+ * -EPROBE_DEFER if the camera NoC device is not created yet, or another
+ * negative error code.
+ */
+int qcom_cam_icc_link(struct device *client)
+{
+	struct platform_device *pdev;
+	struct of_phandle_args args;
+	struct device_link *link;
+	int i;
+
+	for (i = 0; ; i++) {
+		if (of_parse_phandle_with_args(client->of_node, "interconnects",
+					       "#interconnect-cells", i, &args))
+			return -ENODEV;
+
+		if (of_match_node(qcom_cam_icc_of_match, args.np))
+			break;
+
+		of_node_put(args.np);
+	}
+
+	pdev = of_find_device_by_node(args.np);
+	of_node_put(args.np);
+	if (!pdev)
+		return -EPROBE_DEFER;
+
+	link = device_link_add(client, &pdev->dev,
+			       DL_FLAG_PM_RUNTIME | DL_FLAG_AUTOREMOVE_CONSUMER);
+	put_device(&pdev->dev);
+
+	return link ? 0 : -EINVAL;
+}
+EXPORT_SYMBOL_GPL(qcom_cam_icc_link);
+
+static int qcom_cam_icc_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct qcom_cam_icc *camnoc;
+	int ret;
+
+	camnoc = devm_kzalloc(dev, sizeof(*camnoc), GFP_KERNEL);
+	if (!camnoc)
+		return -ENOMEM;
+
+	camnoc->dev = dev;
+	camnoc->data = device_get_match_data(dev);
+
+	camnoc->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(camnoc->base))
+		return PTR_ERR(camnoc->base);
+
+	camnoc->num_clks = devm_clk_bulk_get_all(dev, &camnoc->clks);
+	if (camnoc->num_clks < 0)
+		return dev_err_probe(dev, camnoc->num_clks, "failed to get clocks\n");
+
+	camnoc->axi_clk = devm_clk_get(dev, camnoc->data->rate_clk);
+	if (IS_ERR(camnoc->axi_clk))
+		return dev_err_probe(dev, PTR_ERR(camnoc->axi_clk), "no %s clock\n",
+				     camnoc->data->rate_clk);
+
+	camnoc->ahb_clk = devm_clk_get(dev, "cpas_ahb");
+	if (IS_ERR(camnoc->ahb_clk))
+		return dev_err_probe(dev, PTR_ERR(camnoc->ahb_clk), "no cpas_ahb clock\n");
+
+	camnoc->cfg_path = devm_of_icc_get(dev, "cfg");
+	if (IS_ERR(camnoc->cfg_path))
+		return dev_err_probe(dev, PTR_ERR(camnoc->cfg_path),
+				     "failed to get the cfg path\n");
+
+	camnoc->hf_path = devm_of_icc_get(dev, "hf");
+	if (IS_ERR(camnoc->hf_path))
+		return dev_err_probe(dev, PTR_ERR(camnoc->hf_path),
+				     "failed to get the hf path\n");
+
+	platform_set_drvdata(pdev, camnoc);
+
+	ret = qcom_cam_icc_pd_init(camnoc);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to attach the power domains\n");
+
+	ret = qcom_cam_icc_opp_init(camnoc);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to add the OPP table\n");
+
+	ret = qcom_cam_icc_irq_request(pdev, camnoc);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to request the interrupt\n");
+
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		return ret;
+
+	ret = qcom_cam_icc_icc_init(camnoc);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to register the interconnect provider\n");
+
+	return 0;
+}
+
+static void qcom_cam_icc_remove(struct platform_device *pdev)
+{
+	struct qcom_cam_icc *camnoc = platform_get_drvdata(pdev);
+
+	icc_provider_deregister(&camnoc->provider);
+	icc_nodes_remove(&camnoc->provider);
+}
+
+static struct platform_driver qcom_cam_icc_driver = {
+	.probe = qcom_cam_icc_probe,
+	.remove = qcom_cam_icc_remove,
+	.driver = {
+		.name = "qcom-cam-icc",
+		.of_match_table = qcom_cam_icc_of_match,
+		.pm = pm_ptr(&qcom_cam_icc_pm_ops),
+		.sync_state = icc_sync_state,
+	},
+};
+module_platform_driver(qcom_cam_icc_driver);
+
+MODULE_DESCRIPTION("Qualcomm Titan camera NoC core driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
new file mode 100644
index 000000000000..eee7eb9c4c2d
--- /dev/null
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
@@ -0,0 +1,127 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __QCOM_CAM_ICC_CORE_H__
+#define __QCOM_CAM_ICC_CORE_H__
+
+#include <linux/types.h>
+
+struct dev_pm_domain_attach_data;
+
+#define QCOM_CAM_ICC_PRIORITYLUT_LOW	0x30
+#define QCOM_CAM_ICC_PRIORITYLUT_HIGH	0x34
+#define QCOM_CAM_ICC_URGENCY_LOW	0x38
+#define QCOM_CAM_ICC_DANGERLUT_LOW	0x40
+#define QCOM_CAM_ICC_SAFELUT_LOW	0x48
+#define QCOM_CAM_ICC_MAINCTL_LOW	0x08
+#define QCOM_CAM_ICC_SHAPING_LOW	0x20
+#define QCOM_CAM_ICC_SHAPING_HIGH	0x24
+#define QCOM_CAM_ICC_DECERRSTATUS_LOW	0x110
+#define QCOM_CAM_ICC_DECERRCLR_LOW	0x118
+#define QCOM_CAM_ICC_DECERREN_LOW	0x120
+#define QCOM_CAM_ICC_ENCCTL_LOW		0x188
+#define QCOM_CAM_ICC_ENCERRSTATUS_LOW	0x190
+#define QCOM_CAM_ICC_ENCERRCLR_LOW	0x198
+#define QCOM_CAM_ICC_ENCERREN_LOW	0x1a0
+
+enum qcom_cam_icc_merge {
+	QCOM_CAM_ICC_MERGE_SUM,
+	QCOM_CAM_ICC_MERGE_SUM_INTERLEAVE,
+};
+
+struct qcom_cam_icc_node {
+	const char *name;
+	u16 id;
+	u16 link;
+	enum qcom_cam_icc_merge merge;
+	bool rate_node;
+	const char *link_path;
+};
+
+struct qcom_cam_icc_qos {
+	u32 offset;
+	u32 value;
+};
+
+struct qcom_cam_icc_sbm {
+	u32 enable_reg;
+	u32 status_reg;
+	u32 clear_reg;
+	u32 clear_val;
+};
+
+struct qcom_cam_icc_irq_err {
+	const char *name;
+	u32 sbm_mask;
+	u32 base;
+	u32 enable_off;
+	u32 enable_val;
+	u32 status_off;
+	u32 clear_off;
+};
+
+struct qcom_cam_icc_erl {
+	u32 base;
+	u32 sbm_mask;
+};
+
+struct qcom_cam_icc_data {
+	const char *rate_clk;
+	const struct qcom_cam_icc_node *nodes;
+	size_t num_nodes;
+	size_t num_ids;
+	u16 ahb_id;
+	const struct dev_pm_domain_attach_data *rail_pd_data;
+	const struct qcom_cam_icc_qos *qos;
+	size_t num_qos;
+	const struct qcom_cam_icc_sbm *sbm;
+	const struct qcom_cam_icc_irq_err *irq_errs;
+	size_t num_irq_errs;
+	const struct qcom_cam_icc_erl *err_logger;
+};
+
+#define CAMNOC_PORT(_id, _name, _link)			\
+	{						\
+		.name = _name,				\
+		.id = _id,				\
+		.link = _link,				\
+		.merge = QCOM_CAM_ICC_MERGE_SUM,	\
+		.rate_node = true,			\
+	}
+
+#define CAMNOC_INTERNAL(_id, _name, _link, _merge)	\
+	{						\
+		.name = _name,				\
+		.id = _id,				\
+		.link = _link,				\
+		.merge = _merge,			\
+		.rate_node = true,			\
+	}
+
+#define CAMNOC_LINK_SLAVE(_id, _name, _link_path)	\
+	{						\
+		.name = _name,				\
+		.id = _id,				\
+		.link_path = _link_path,		\
+	}
+
+#define CAMNOC_QOS(_base, _reg, _value)				\
+	{							\
+		.offset = (_base) + QCOM_CAM_ICC_##_reg,	\
+		.value = _value,				\
+	}
+
+#define CAMNOC_IRQ_ERR(_name, _mask, _base, _type, _enable_val)		\
+	{								\
+		.name = _name,						\
+		.sbm_mask = _mask,					\
+		.base = _base,						\
+		.enable_off = QCOM_CAM_ICC_##_type##ERREN_LOW,		\
+		.enable_val = _enable_val,				\
+		.status_off = QCOM_CAM_ICC_##_type##ERRSTATUS_LOW,	\
+		.clear_off = QCOM_CAM_ICC_##_type##ERRCLR_LOW,		\
+	}
+
+#endif
diff --git a/include/media/qcom-cam-icc.h b/include/media/qcom-cam-icc.h
new file mode 100644
index 000000000000..68c230687377
--- /dev/null
+++ b/include/media/qcom-cam-icc.h
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __MEDIA_QCOM_CAM_ICC_H__
+#define __MEDIA_QCOM_CAM_ICC_H__
+
+#include <linux/errno.h>
+
+struct device;
+
+#if IS_ENABLED(CONFIG_QCOM_CAM_ICC)
+
+int qcom_cam_icc_link(struct device *client);
+
+#else
+
+static inline int qcom_cam_icc_link(struct device *client)
+{
+	return -ENODEV;
+}
+
+#endif
+
+#endif
-- 
2.34.1

