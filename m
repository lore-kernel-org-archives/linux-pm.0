Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240159;
	b=jLiI5ogubedifWoypoMIKi/aajRD0EiOT4Q9vmHHrXCZKxyJ2wzae1zSDoS2JLiXX0R3
	 2lC6uousmmzVP9OoUxvas88iRLSm3GK+AX5aa63ptbHhDoLiE+EgQSfOuxAePKWgq3Owj
	 vqmcnd2OnskXmc6X1LygKU7ziDHv+ZN3h1yO3OxRx7X18kC5jzxgdaDFp12qm2jcc+6Hf
	 miAfDmEM/e6oJrdY6L9Oa5av4ukjfOHYyvXend8lM1TYKapuKBYgsL0bsYoDVSvvXMAte
	 PRg5JAc612i+QyJ3A9w+4ZNcK+lZr91VFQ7fDNi2UnPmPYvlCYCVUE4KqPH/cd9a7VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GNcK4Uc5M3bdtvwEv6h3Gep58EJsg9FoL3THsDLBW1w=;
	b=G/U82qWQRiBJeYlTbfpfz7zadkMG53E7KxAqPL2EOxzgrpJahxm2ilxKjm0TA682GACQ
	 ZM0hlgx5P3gFGqqm0g3NrfgyILf5nAx2UuMzjT+RF+lx1GI0RrVmZbRB3lidE3KNQwLXN
	 Uh272hKyLFFPx7Nn7l7exulYkkC3p33PyEaaVE0haQtuLGEE891hzIUQXBjWbjk2G95EO
	 rB62i2lVB4NsKfA8qjh72evglBDznAtf7tHxL5uDZ+FMJJ8letfxXVB2LMaRpiuXv27gU
	 lPjnRAuJo1Bb4T1O9UKL1yIIMBqxiUDBRzhpQ60Ms5bViHsn1TReVr/zzVukxGoa2aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O2dtwce6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23332606A6AE;
	Mon, 14 Dec 2026 09:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23332606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O2dtwce6
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8oWpU3893345;
	Mon, 14 Dec 2026 09:22:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GNcK4Uc5M3bdtvwEv6h3Gep58EJsg9FoL3THsDLBW1w=; b=O2dtwce6yLQ9DOPq
	isfd+t272trpUjzF5bP/oZe3iqOwJ8EGM5MmZW0tIW9vTImpFJeDv98cy30JxYWf
	/TnlfkYxe5sMk+pkzgQB+fbYVJlwlS7g8HEjpCkNJRi4/XpvwSpBOIG7wnfQpc19
	rVgQMrhi6nU1FqYuq4Gcu3dIKhwGpooRICsZnSiWc6/M7xH41pnA2ePsdCHluami
	gTAmJ3CyYPu4vZmhD4byK8SxRz6b7iTbJitcu+f03yQmmyrJEX0LRSVj3HfP1Tcx
	H1zczc97cOXExRue94DnP3hTGmiN48t5j63+hJfD7c0uMUGDMS6lYca1LJE6ayjV
	cKhSKA==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2g4b4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 09:22:09 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE9M6Wl1072877;
	Mon, 14 Dec 2026 09:22:06 GMT
Received: from hu-ffaruque-hyd.qualcomm.com (hu-ffaruque-hyd.qualcomm.com [10.147.245.31])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTP id 6BE9M4Vh1072835;
	Mon, 14 Dec 2026 09:22:06 +0000 (GMT)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:51:55 +0530
Subject: [PATCH v5 3/3] arm64: dts: qcom: lemans: Add PSCRR NVMEM recorder
 node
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
Message-Id: <20261214-pscrr-provider-v5-3-cbb8a18272e5@oss.qualcomm.com>
References: <20261214-pscrr-provider-v5-0-cbb8a18272e5@oss.qualcomm.com>
In-Reply-To: <20261214-pscrr-provider-v5-0-cbb8a18272e5@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fb541 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=gg1OsQjKW_mRkEzLfZkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 6rsAiPbetDzF3VmtG-QADeijQTcg9L3o
X-Proofpoint-GUID: 6rsAiPbetDzF3VmtG-QADeijQTcg9L3o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX7p2tLgotdQov
 PuNvSVM+EqlB3F5oQ+0L22tTj1j1edAiKj/5cvTk7LdIPS2lgiRG8Q1JG/yl8gmQrB+b7e7kMgy
 9nf7ssa8H1FWCHRrH9LNqGqiC1f8/1spL8RXIeUUsKrc6SM4ye4KfY3/cLsMeTd0617hY5QtbUl
 OzIAbwRkPKwox9o/LluOVpNBp5as+NFw0UckBqUSvj6I5v6DYWcHWcCYPEEKSQaM20rryoimgjc
 bH8yMZ/DUioze9DjMe03Tggrt26PMOOYmewWUpG44t6HxKm1DTNepuoHy73hmOoo2QV91u/MClP
 Qn7UxcF2RQh9CIIKSQpiIlHVyC/DqpvLRA6DGX16gw/97WvgIsNpScBhLfMpo37lGnWwPWAoqp2
 0/XBoxA0vdoNjkCONvJ5HJ4Xlk4Eb7C/aSSXBTrJLHQkzgyRhXxWklt6eHvROtqunYo8ylD0nkx
 pA1IH8NNHvPu6FnnD/Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX3fEAtlgg06A1
 TFtiKKR5XNgKxQSPMEoLlhiVnHlMmC6HqJL2Mx9ZVVwL/5M9+gVmpLXJ3uh/dpNmcoBerFMAnqW
 JCCm/P4kGpyRyIoVd5KpnXwggD6+dk8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140037

The PSCRR NVMEM recorder needs a persistent storage cell to save the
power state change reason before shutdown or reset. Without a described
NVMEM cell, the recorder has no platform storage where it can preserve
that reason for the next boot.

Add a pscrr-nvmem layout under the PMIC SDAM and describe a one-byte
cell at offset 0x49. The recorder uses the lower six bits of this cell
to persist the power state change reason across resets.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-pmics.dtsi | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-pmics.dtsi b/arch/arm64/boot/dts/qcom/lemans-pmics.dtsi
index 500f715931aa..d226a0680ae8 100644
--- a/arch/arm64/boot/dts/qcom/lemans-pmics.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-pmics.dtsi
@@ -186,6 +186,17 @@ reboot_reason: reboot-reason@48 {
 				reg = <0x48 0x1>;
 				bits = <1 7>;
 			};
+
+			nvmem-layout {
+				compatible = "pscrr-nvmem";
+				#address-cells = <1>;
+				#size-cells = <1>;
+
+				reboot_reason_persist: reboot-reason-persist@49 {
+					reg = <0x49 0x1>;
+					bits = <0 6>;
+				};
+			};
 		};
 	};
 

-- 
2.34.1

