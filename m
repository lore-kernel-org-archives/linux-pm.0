Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241771;
	b=bR3tXNM4Ry9hQ1M6rdRTtpKjkqxGXw09kqhHaRTirnmA365QVp+kJRjSzRFFFw++36wS
	 uLIjm03P1gJnIsxc7JOhNIea1qgdqCi01bjFKf99of2N6ShaR9u3caLu+kTqlZwNcFV2O
	 xnS8DYbL+Ax1lLjol+D1LcgR6D5QV7rn51iAhshc2Aaka1y3sBG3jieV+XEeZB1zKQTLO
	 ne6Y20Gos2JaeuJtOtQy6ugWdr40SUzZofyOprnq4IwJGmjY7aHBknAFAgdADcgDSYzoK
	 sRDzWEZ7n6MRs09rtLucbCBiuyTvSna6HL+oWMRC/q1mvR1g/YIOixI8NypAPuqBqlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241771;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc:X-Mailer:X-Proofpoint-Reinject:
	 X-QCInternal:X-QCInternal:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qvFAb4lR07rIcCSSr8JAVazrseSqZqdCdlWiEwmAuBg=;
	b=Ck2OfYl8W6B18KojHp2OKGl9G5M0SgNWGeEUIwfpVhj7GImyl8vtswLKwYnfO78FwYxy
	 D/pkkkKx0trqCqhyj+4GsCHlwzF2SeOdsPCJnienHV9yTgb7aasaLtl4qdm2aCVCFqoql
	 PscW6PJ40bKGbKH+5idgBjxju38hH/U3XffUxroW7gJm8/2kSMOa1wkf0wacUXMM/3XvR
	 q7aFy9BpShkvGZPZOzUBdSI4LAxLBtTuUld0Rd3Pzimvkb8PrqPQnLC8Zgfi5CidCP7mE
	 qS9e8Hg0yRjqqdlxDWrygTFGFDXmVeRmEeCH8B1xX/HUjZ/6XIhcr8wX377J6PnBvHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A3a31Pb4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489CA606A31D;
	Mon, 14 Dec 2026 09:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 489CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A3a31Pb4
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8oKar3892690;
	Mon, 14 Dec 2026 09:49:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=qvFAb4lR07rIcCSSr8JAVa
	zrseSqZqdCdlWiEwmAuBg=; b=A3a31Pb4nykJXvQeCyb+WwVb1JnDr/3k9Q1KTm
	mI7dWGPmddamm030FL+fAnAKOCCxowvhBX3u4+Oh8ocYVw57x5M3zMWGUUN1lIEV
	WFCvS0awlcXWIPT88vqWsSVb0EjaZQnfzgUVzKIthTd/IDQ7I8RYNlmC/fDk31yV
	NBvWttkqo7hpeNci2U2QSSF9dKJO736OIxyrtoBZ17sKj0jQd7Ps+DYAxYs06pgr
	MOqDfdEnPD2EOQUMtj/CeE/Y56y8/s3vcfCiVr3RhB0zCypId+GeTv41p1IGEfWu
	YM8vo3eubO3r8ZmVPJ0YBLvpTpYwBXRKIwWY+rg4o1OUUR6g==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2g81f-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 09:49:02 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE9n0kw3443341;
	Mon, 14 Dec 2026 09:49:00 GMT
Received: from hu-ffaruque-hyd.qualcomm.com (hu-ffaruque-hyd.qualcomm.com [10.147.245.31])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTP id 6BE9mxAX3443328;
	Mon, 14 Dec 2026 09:48:59 +0000 (GMT)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Subject: [PATCH RESEND v5 0/3] nvmem: layouts: Add NVMEM recorder provider
 for PSCRR
Date: Mon, 14 Dec 2026 15:18:52 +0530
Message-Id: <20261214-pscrr-provider-v5-0-68aa8645799c@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
To: Oleksij Rempel <o.rempel@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Wim Van Sebroeck <wim@linux-watchdog.org>,
        Guenter Roeck <linux@roeck-us.net>, Benson Leung <bleung@chromium.org>,
        Tzung-Bi Shih <tzungbi@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-watchdog@vger.kernel.org, kernel@pengutronix.de,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        =?utf-8?q?S=C3=B8ren_Andersen?= <san@skov.dk>,
        Guenter Roeck <groeck@chromium.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        Ahmad Fatoum <a.fatoum@pengutronix.de>,
        Andrew Morton <akpm@linux-foundation.org>,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fbb8e cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=Tb4baJqIJvETSDKJSKYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: p82qIjRl-YrrU-nd-PJsOphmZw8owCpD
X-Proofpoint-GUID: p82qIjRl-YrrU-nd-PJsOphmZw8owCpD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfXzt7ZiwLI43pL
 rYOVeBefn3yyChmMc+K7GBbWvCAZTQC6LsRsevvLCDeBIrHujUbmCBVYoBEi80UASVNYw4kYv5S
 CxKnJ3nVsMds5TrNNFcHNH+xUFGqCJ0aQHsdEUWTPyATKnUezhO6uuSMkuyXfw6uSPo2LtpHA+5
 XJT/RK3fnKZaLOt6B7u+rVDls1brAEOPiMJBoSU8zfIMVhvGkrf81Y2ZpPWSlz2fQsLTKgPL8rY
 u3iu0nU0qaFLOlOqgGyzorMkfaQXAYIlqTF6Ir49lfMynYeJuPExpL0ntbHNOUN/+/O4b1nygq/
 sSW5gQX+CK9RmC028V8p1J9E0poQxyRVe6tK5BdI92SHH4kF4zIgAIJhpVA1zImaZLoD6IfIuxN
 pppWtzF7f5gITU9v14wb6V5sgvezcAc67Hn7V3PSklqbjwW/+aWv1KVXzV/mm0+gq2kih5+fkET
 HSTX3XoTj1AQxucnV2w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX9StlzTKSyi+D
 9G91lEIDuG3MFNDJyupuvii8wzZBnYL5XO09EWRbBQTxfn0x3pwALD5XaQjAbFQlL91ERDedqhB
 jzFZlvAMClkgOUVXnrWnQqL+wf+aSDg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140038

The PSCRR framework[1] currently does not provide a recorder provider
capable of persisting power state change reasons across power cycles.

This series extends the PSCRR framework[1] with support for an
NVMEM-cell recorder provider, integrating PSCRR-recorded power state
change reasons with the NVMEM subsystem.

The recorder writes the power state change reason into a small NVMEM cell
(e.g. a PMIC SDAM byte or RTC scratch register) before shutdown or reset,
so the cause survives a power cycle and is available via
/sys/kernel/pscrr/ on the next boot.

Only the NVMEM-cell provider is included here. The PMIC hardware-register
provider will be submitted as a separate series.

[1] https://lore.kernel.org/all/20261019-pscrr-framework-v17-0-69ea6cdf4731@oss.qualcomm.com/

---
Changes in v5:
- Correct the subject prefix from "power: reset:" to "nvmem: layouts:"
  on the driver patch and cover letter (driver moved to
  drivers/nvmem/layouts/ in v4)..
- Link to v4: https://lore.kernel.org/r/20261023-pscrr-provider-v4-0-e70fabb7e927@oss.qualcomm.com

Changes in v4:
- Move the PSCRR NVMEM provider recorder from drivers/power/reset/pscrr/
  to drivers/nvmem/layouts/ and relocate its Kconfig/Makefile/MAINTAINERS
  entries accordingly, as suggested by Srinivas Kandagatla.
- Reject a layout that declares more than one reason cell with -EINVAL
  instead of silently using the first one - Srinivas Kandagatla.
- Consolidate the probe error paths onto a single of_node_put() unwind
  label instead of repeating the put on every failure - Srinivas Kandagatla.
- add Reviewed-by tags from Abel Vesa and Rob Herring.
- Link to v3: https://lore.kernel.org/r/20260914-pscrr-provider-v3-0-c45cb16542e8@oss.qualcomm.com

Changes in v3:
- Drop unnecessary nvmem_cell_get_size() and core compatibility
  detection changes because the layout now owns the compatible.
- Patch 1/3 (dt-bindings): Move compatible from the cell to the
  nvmem-layout node, relocate binding to nvmem/layouts/, and
  simplify the cell to a plain reg/bits child.
- Drop the trailing "binding" from the subject, as suggested by
  Krzysztof.
- Patch 2/3 (driver): Convert pscrr-nvmem from a consumer-based
  platform driver to an nvmem_layout_driver that directly manages
  its cell.
- Patch 3/3 (dts): Update DTS to place compatible on the layout
  node, add bits to reboot_reason_persist, and remove the separate
  reboot-reason consumer node.
- Link to v2: https://patch.msgid.link/20260819-pscrr-provider-v2-0-9072383e0f4d@oss.qualcomm.com

Changes in v2:
- Add reviewers to To/Cc list.
- Update patch 1/4:
   * Rename DT node from pscr-reason to reboot-reason.
   * Update DT binding example to use fixed-layout NVMEM layout.
   * Add reboot_reason_persist NVMEM cell under fixed-layout.
   * Update Qualcomm DTS example accordingly.
- Update patch 2/4 based on Uwe Kleine-König feedback:
   * Remove unnecessary #include <linux/mod_devicetable.h>
- Link to v1: https://lore.kernel.org/all/20260817-pscrr-provider-v1-0-88a318c13d41@oss.qualcomm.com/

---
Faruque Ansari (3):
      dt-bindings: nvmem: layouts: Add PSCRR NVMEM layout
      nvmem: layouts: Add PSCRR NVMEM recorder
      arm64: dts: qcom: lemans: Add PSCRR NVMEM recorder node

 .../bindings/nvmem/layouts/nvmem-layout.yaml       |   1 +
 .../bindings/nvmem/layouts/pscrr-nvmem.yaml        |  87 +++++++
 MAINTAINERS                                        |   2 +
 arch/arm64/boot/dts/qcom/lemans-pmics.dtsi         |  11 +
 drivers/nvmem/layouts/Kconfig                      |  10 +
 drivers/nvmem/layouts/Makefile                     |   1 +
 drivers/nvmem/layouts/pscrr-nvmem.c                | 270 +++++++++++++++++++++
 7 files changed, 382 insertions(+)
---
base-commit: be461b2185ea3ff6d9c92deedcee0a62a57e1332
change-id: 20260806-pscrr-provider-b9f8f451701e

Best regards,
-- 
Faruque Ansari <faruque.ansari@oss.qualcomm.com>

