Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241769;
	b=dhBI0IfU0sqqmYd7pWqgQAxXdNWSUdkae0FsVSOxpbid42/f/sWVS8chokpzFI9xncD1
	 gPy0BqWVFe17kzvh5s7J1R81CjubZhP/XPa2Jz5/Hi//lbue/jBr9UeN0c4CaQc+cyEtc
	 NanD77NJY3QAvCyga0vm2oYBhOgDODK1cQwX4eqrBFdxsvRHh+jpYIwpj2fpBHJAKvx9+
	 fcvRIlVExv4OPIGpVgv6E0oC+mix4vrfbmIQdX0odkCv+uNWJYhU2TfZekNj446ug+w0q
	 IUGGV+0gnH+X4vnB1kGrS3pK/1RigAQXDF1pT9MvjHgcpVvrVCHOoIra8JcXf7cs9Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GNcK4Uc5M3bdtvwEv6h3Gep58EJsg9FoL3THsDLBW1w=;
	b=Grnr7dih+iaeExb/wdTrpxE8WJM04NacIDl9wmEriXCrUTF/ptVEl7cla0JBlvYTjUZy
	 i5CCIj8v+kq/FXTY2ETXnujltFoMn0NFtuis2rcqNdbEbvO/cmnLHbCXt+3waq9vah4s4
	 /iQwzaEv/bigJbs6kUhRSS6azlAVqB20i1T1C0nI+Ezg69Ob4nnKJlcy93+yuAsG9CqY7
	 nM1FjUIgoxSbsbJpDSONfTlwFrETiqkuGuvhrKQrZg1zWf3jIWM0fTTcuc2MIrnRX6WXf
	 MS6VippOv1unjzLC4wH6QQq5L9FN0ODBSw9t4tvHTK7SGmnJd9qWPQKn1lsIqteOuZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ObW3zwyL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30F8606A682;
	Mon, 14 Dec 2026 09:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D30F8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ObW3zwyL
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UtXU1068733;
	Mon, 14 Dec 2026 09:49:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GNcK4Uc5M3bdtvwEv6h3Gep58EJsg9FoL3THsDLBW1w=; b=ObW3zwyLdD0Tmwik
	xMP6cDSY/iwZiMnCw/49gYowrkLamPq4w2axI/aYDv3RtEBOcFuUV2nLV2GlFiCP
	P8hsHUvg/GqVD7AuISyOSnrIr99NhVB+nJR6haws3nwIGkXP6LvVx6RsoTDeYTvw
	WGyzgjHqH83l8ysf9jncwDbgnOFZjf+1jleiaiZCFNRCyDBk+JDA/ycAGdDEjzV5
	6/IRz/ZE8AzVps6l6XjZcoTIvaOU3O2n3F2Zz27N8g/zwLraC3y88QqTaGdJ4N5o
	+MLERcEtanQpy+WgkGocqpm4TLHhI97/4I6phLnQdxYrc/GEKaqXl96Q1lmEuwqh
	jO7O7g==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt5dt6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 09:49:04 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE9n0YA3443351;
	Mon, 14 Dec 2026 09:49:01 GMT
Received: from hu-ffaruque-hyd.qualcomm.com (hu-ffaruque-hyd.qualcomm.com [10.147.245.31])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTP id 6BE9mxAa3443328;
	Mon, 14 Dec 2026 09:49:01 +0000 (GMT)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:18:55 +0530
Subject: [PATCH RESEND v5 3/3] arm64: dts: qcom: lemans: Add PSCRR NVMEM
 recorder node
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
Message-Id: <20261214-pscrr-provider-v5-3-68aa8645799c@oss.qualcomm.com>
References: <20261214-pscrr-provider-v5-0-68aa8645799c@oss.qualcomm.com>
In-Reply-To: <20261214-pscrr-provider-v5-0-68aa8645799c@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1fbb90 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=gg1OsQjKW_mRkEzLfZkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX7KbJNxdjyg8O
 46tE8ExL9TE5c4JFiREiSfTRUPn3RgHzgaTtqeluMt5LYg4qtqD6gVUaPtKEYsSeuCqL/EIkgMT
 oYlrwK0A0dymRowFSYsyJV5hSIJQ/Ib1YpVQKtlaxPkcAyc4u9UD8FPEJhFT9gwxIu3DdzfPGEX
 bySet291eK+RnRoF/+6HFuLOyf2v9dCSsbpWszH6uvPqhuOFvmKO55baUfZc3MBB4WOhSX8pLMe
 rf/IT4/NW6UkoMg705sJCxz2GwhX9y+2yp0Zrn/XaIN/5TTvdz0EsvEjy1bjZoFglnWFxBNqLvk
 4oJhKYwWBt3h8RwDZxzofQW7384YeuovJMxLAqH1uZQK+eQzDPis700HPqTsMTFA4HclzBSjRJ4
 yEylsNSMOzQWeMxHOq/cTcIeKEEFv6Yu0uhw0ZXVKtmAUVgIyX2NdgspCe7PfJgYuvvj2tf43i+
 4mWYM6VK2f1+qePApsQ==
X-Proofpoint-GUID: dF93pASC6Brf8DiOW0A4xT1k-87iRLxk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX7BIujoiUbvM8
 9knZAREQuW0Ext8wIhT4PV0nsefPzHCxf5GOZw/7gMd9kwzOJoL/cBN+ykYH0iRM1/ThTvqzzPK
 uSNVPlfzFdFn0uTd+7Xhu01NrLZcZhM=
X-Proofpoint-ORIG-GUID: dF93pASC6Brf8DiOW0A4xT1k-87iRLxk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140038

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

