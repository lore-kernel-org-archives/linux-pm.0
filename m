Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713829;
	b=UZgAAP/tsq9ctQdH6AkJEIYFdVe/UdwzZ2/C648SuUa0HGS/xRdittlIhHuxbTQV7h6L
	 9Oc3mJbTMtilf6huSC4zSleGOPxBz31fOI7uNb42Xtfv2rnCOs+pMEzDEHK/KMIjbnQH8
	 qYq/QmvD8nmgVpBKM2kpbBqegBL4lM7hEx7i+245FdHzTAQ0Pia1W0XvbtKeBxdhJxM2J
	 rkABeubxgkRyPXnSR4kpOlDExNSPjSBm1/a4PhjP614vYeUajSgNXM+fUDoJKiAc7P/pc
	 nBbG+FhP3V+uN03GSKzojKUN92onwSwlaAntm6AWpDAkXehPRpHN6v89HIdlH4NL+1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Kbnqw02Br5SU3qKKGiMHT/9Vo48Iqr5RUBJ60AYfVCw=;
	b=kVSGktjBno4ehxOl+oFDqVkGabhP0x1c4Nu5BteZ9u3v8KsgaOd/eXJt8HFgvNJx+vZQ
	 pFF/7SDU3gFOaxmiC7gn1Szmboep3KWId7uXYV7IpN4clb4f48FxYg4iZw/p6z22lQZwI
	 xAYxdtPP4hNuGNRRX8tWkRCLC2VWTP6T+QZGwMfHgWxSCfygM04H4xXwIlxtz3g8KpfU1
	 ItsucrFF+nXuWyQ6L/3lg0sExsxETNYTnXGOy+sGYwiCyf1AbOWT8n73wV3uwifCNueff
	 kFB0LKvUjiy1ddIYnpXSSRc6CfSKgBGOemWIQ+qIJR+9BF2AvnlO+SgrBdOGEAOjN+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QMr795p1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0M5lna0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB31D606A6A4
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 10:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB31D606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QMr795p1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e0M5lna0
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAZYq31973046
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 10:43:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Kbnqw02Br5SU3qKKGiMHT/9Vo48Iqr5RUBJ60AYfVCw=; b=QMr795p1v3mIWWJ8
	jX0j7r1Tu97KwkQdenZRLcIJnzlteIKU2+Kv3CgPwy39diH3TxBvyOFutAcIIHUe
	E/PHBVMw7a0o6FpzqJcfmxgKsGGAIWvgslkjfSZZniHh/gINH9t7MhW4BajzX4dv
	oc5i47v1ZDqVJysklSluMgPvqZeSuLb8Hrbh/oF/gaVK9IYXdSln1L1owxvK6MeX
	3oG11le5a+9Yf+y/s9RRZLEcwyJKXdxpFzMBOts1gHjKCtnxDKSz0aa43aR3PkdH
	8rqiuksTSM5rMuQcnRo16L3zednjHCmxpCye02p6AYFBvJlSoiJEgjgXw4J4jYx+
	5TL8dQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1tmy7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 10:43:47 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bb93a6b92eso9615802a91.0
        for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 02:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798713827; x=1799318627; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kbnqw02Br5SU3qKKGiMHT/9Vo48Iqr5RUBJ60AYfVCw=;
        b=e0M5lna0MrSI6IhO4JFLaFBtUQBSjqw0zn7knn3wqBAB2ALDoCC3kNCOSMhzZdxv1S
         6+/VfnPFIyAYxA2dAQ5QC8x3LVCuaERRK7yDW8WQvdc3QJiE7kNFluT2qCozLtxolktT
         eZjgm+HzDdb33w90HHKgquvfW7WtK/9M427sS8iX0th4IKrYd8WiOY3QIfqxigyvvrtP
         5oH3gza2I0DOx+QyenfMA3GkTrpV5JiO92RCsV5sJ0XzOdUigEOB+nfZ7iI80U4bj/Lb
         RcsnnEfligRIgSBg1UqvoTWHedTHmzVpm8jQAGjkEyhg+fmiqYrRbddycJpTbOi8HDP4
         qKqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713827; x=1799318627;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kbnqw02Br5SU3qKKGiMHT/9Vo48Iqr5RUBJ60AYfVCw=;
        b=AfrjtY8TV68glrPB2m107DFMRuKyFCGbY0LcK5auiOOqQmvDB9/SVYZSR/jZT9ezBP
         ZnJetQxuuDGE9gm+TK5bie9UyU8CERoXtXfBR36/jt8CWmSjoL0x62KDy4SOzamexVqj
         RTc+zYINmP4B+7g7iDwnIi3/ZPaqsYByFjiS96+2Glo4b3pxEkSFYSdZ/AkU6h6EgeKI
         wrnvBdR+9NgT1GW9lKjFXa4xTEy0UqWghnTStJt/TWq4NLKKL6JaoxdufW59nKurj/NO
         eSYeI4oV50bOvSGOxgmadz8KVUtpoOp408jep740e3m9RxiSN7QdzoCyf0rx4qwty49c
         5U3g==
X-Gm-Message-State: AB4q+uH6QD/aFfia7FwmQR6bbRzMWTXrlVaiw0LR0KzVvcxMZ7/D9VrO
	ZfZswkU+HdkGOjb+5kTo1WsdSiHRjn34vSYDGuVMIzGNPe8+0Of9y5u4E9M3V82vWw/Al842tOJ
	p0jSNnu7gSgUrKfBhnsUzfKjZVqlip87XjjlRFYpNFel5mSmKZ95FJY0xqg326Q==
X-Gm-Gg: AZFdTZehhxW2fgGYkw75k/fGA8mjhHAmLNxPNhNvImnLn+yLInool4xiVwsdAVEMfbB
	MVGZl4qQnS1PFWlLKRk0GOptfopzL2C1o46vQTA0H91kKYvfrtYwf+cpe4zyHvpv7eZjZD0RJoN
	almB0SmgqBY8tjdsS7PgYuorN5qj/2Nig6bFO+AxvQTn3tMcrlvD+DRoDBkgz5ZsfZRYLkH4Yuu
	FiqWY+Lfvd2sCVWVw0Us18vUSVpB8BmsrvOh6dWr9thjx9k96ZkAuqQ7kDkk51bUgrCom+4ialu
	Idq/4z7EXud4ZDjev2t+lGehJznuhhO1fCVerMrXXs8MQBi0OpidnwP7U899c+U65gN5I+ewdNA
	8ENRGJBnm5q5P+W1IS/BDrMVLcoEIt+TSCjZtI9PuFewPgs4EcNWdRgNX11CKCtxE0bqKSxttxL
	JIjNVUYtfLprz3vw==
X-Received: by 2002:a17:90b:5747:b0:3bc:2528:305 with SMTP id 98e67ed59e1d1-3bc252804aamr15426804a91.19.1798713826332;
        Thu, 31 Dec 2026 02:43:46 -0800 (PST)
X-Received: by 2002:a17:90b:5747:b0:3bc:2528:305 with SMTP id 98e67ed59e1d1-3bc252804aamr15426773a91.19.1798713825790;
        Thu, 31 Dec 2026 02:43:45 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm59935444a91.8.2026.12.31.02.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:43:45 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:12:56 +0530
Subject: [PATCH v5 4/6] thermal: qcom: tsens: add hardware-bin trip-point
 filtering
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
Message-Id: <20261231-thermal_bin-v5-4-215c58f5d3ec@oss.qualcomm.com>
References: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
In-Reply-To: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798713789; l=13047;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=IHHQlVUnyzzNrFuWk8C/lm3nAZn6FwMrIvOonngZVNE=;
 b=JLa8za3sZWsBg/4z/G5xFCAJ25K4fN0fhTx1Lof3fgsR9b3S5A1geKSv6f85Ih4SuZR/+8CVW
 uZglmwKPRfNCdRoAaixUatmO2IEopLQG9+u/+6j39afLfB6lFtMBDlo
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-GUID: XtxtyxlraXcM6P-NryCjCS65xAz1YYTX
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b3631e3 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=EHpzqkDVQ6hHbY9poFgA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX0poFcQwPgX1g
 ZBPQZBj6bxx+04U4omkqe6lyMUesJcTpVNETY0xtl1kuTlYF74ciIib52uLlRT+BToFG2xYwjbA
 Zq6jbuxgRG2LA8FJlB3pPkFfKLNddXz9bE9FT4y2j4Kh4Ro2F8njYEvox7v1OAdQUvCwO+bDf37
 kYgTp3JNhcDWlQqBFDeuQXDqf718vqNwz9Jmmb3ZC4X2W4TpxLUC5nRE5bVNNlaRx5oNV6LeHTG
 fr+FopiSBf4e+yc7QTXW6jLvORDcUDIEQ2a4fLppzWzu4q6aTfzfq0mc+K46JWv+Q2AAuqGWcpE
 rrJCpK+Z7owSc/n6tgpTplYPSSR5iJVDBOythrlHr5mYwzK9aPNecZ6jvJUrg5TAgjReMQM4t4+
 IuPBPUxgFnUM2+EGVM97CQ65S1Jfp1VuwgJ62pVe4BMoomBpyUpqN++zrjnL4ECQMFBGEnyJ3kl
 acSwDxVq+CyLZsC79NA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX5ohE4VPv1fAE
 NyYLf8iO+/wdcObbjpGtIYbZgM8daKtU7EBDbUGeAuUGjehcUpqiSt8JHG2VrWgVvJgssKfg1po
 gdN7dsiImvZZqWs3grGbeg5CqRcBrLY=
X-Proofpoint-ORIG-GUID: XtxtyxlraXcM6P-NryCjCS65xAz1YYTX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310041

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

Some Qualcomm SoCs are binned at manufacturing time and expose the bin
in qfprom fuses. The thermal OF parser can filter trip points by
hardware version; wire tsens up to feed it.

Add the per-SoC plumbing:

 - struct tsens_hw_bin_desc names the nvmem cells to read and supplies a
   compute_hw_version() callback that turns the raw fuse values into the
   hw-version bitfields consumed by the thermal OF parser. A SoC opts in
   by pointing tsens_plat_data.hw_bin_desc at one of these descriptors;
   leaving it NULL disables the feature for that SoC.

 - tsens_populate_hw_bin_info() reads the named cells at probe time,
   invokes the callback, and fills a struct thermal_hw_bin_info owned by
   tsens_probe_common(). When hw_bin_desc is NULL it is a no-op, so SoCs
   that do not bin are unaffected.

 - tsens_register() now takes that bin info as an argument and uses
   devm_thermal_of_zone_register_with_bin(), passing it only when a bin
   was actually read. The bin info only has to remain valid during
   probe, as the thermal OF parser consumes it synchronously.

Two descriptors and their SoC wiring are provided:

 - tsens_hw_bin_desc_i_temp reads a single i-temp bit and maps it to
   standard (0x1) or elevated (0x2) hw-bin values; used by
   data_x1e80100.

 - tsens_hw_bin_desc_qcm6490 reads the jtag-id and feat-id fuses and maps
   the known qcm6490/sc7280 ID pairs to a synthesized hw-bin value (0x1
   for the standard profile, 0x2 for the elevated profile); used by
   data_sc7280, which serves both the sc7280 and qcm6490 compatibles.

Register the qcm6490, sc7280 and x1e80100 compatibles in tsens_table.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Co-developed-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 drivers/thermal/qcom/tsens-v2.c |  16 ++++
 drivers/thermal/qcom/tsens.c    | 189 ++++++++++++++++++++++++++++++++++++++--
 drivers/thermal/qcom/tsens.h    |  26 ++++++
 3 files changed, 226 insertions(+), 5 deletions(-)

diff --git a/drivers/thermal/qcom/tsens-v2.c b/drivers/thermal/qcom/tsens-v2.c
index 843dd29fad2e..3a56c1496b84 100644
--- a/drivers/thermal/qcom/tsens-v2.c
+++ b/drivers/thermal/qcom/tsens-v2.c
@@ -271,6 +271,22 @@ struct tsens_plat_data data_tsens_v2 = {
 	.fields	= tsens_v2_regfields,
 };
 
+/* x1e80100: tsens-v2 with i-temp hardware-bin trip filtering */
+const struct tsens_plat_data data_x1e80100 = {
+	.ops		= &ops_generic_v2,
+	.feat		= &tsens_v2_feat,
+	.fields		= tsens_v2_regfields,
+	.hw_bin_desc	= &tsens_hw_bin_desc_i_temp,
+};
+
+/* sc7280/qcm6490: tsens-v2 with jtag-id/feat-id hardware-bin trip filtering */
+const struct tsens_plat_data data_sc7280 = {
+	.ops		= &ops_generic_v2,
+	.feat		= &tsens_v2_feat,
+	.fields		= tsens_v2_regfields,
+	.hw_bin_desc	= &tsens_hw_bin_desc_qcm6490,
+};
+
 struct tsens_plat_data data_ipq8074 = {
 	.ops		= &ops_generic_v2,
 	.feat		= &ipq8074_feat,
diff --git a/drivers/thermal/qcom/tsens.c b/drivers/thermal/qcom/tsens.c
index 2e995e68eb2e..8be6271c986f 100644
--- a/drivers/thermal/qcom/tsens.c
+++ b/drivers/thermal/qcom/tsens.c
@@ -71,6 +71,163 @@ char *qfprom_read(struct device *dev, const char *cname)
 	return ret;
 }
 
+/*
+ * Hardware-bin fuse support
+ *
+ * Each SoC that needs trip-point filtering based on fuse values provides a
+ * struct tsens_hw_bin_desc in its tsens_plat_data.  The descriptor names the
+ * nvmem cells to read and supplies a compute_hw_version() callback that
+ * converts the raw fuse values into the hw-version bitfields consumed by the
+ * thermal OF parser.
+ */
+
+static int tsens_compute_hw_version_qcm6490(struct device *dev,
+					    const u32 *fuse, unsigned int nfuse,
+					    u32 *hw, unsigned int *count)
+{
+	u32 tsens_jtag;
+	u8 tsens_feat_id;
+	bool elevate_trip;
+
+	/* Hardware-bin values for thermal-hw-bin matching in DT. */
+	const u32 hw_bin_std = 0x1;
+	const u32 hw_bin_elevated = 0x2;
+
+	/* Higher thermal profile identification for qcm6490/sc7280 bins. */
+	const u32 tsens_chip_id0 = 0x197;
+	const u32 tsens_chip_id1 = 0x198;
+	const u32 tsens_chip_id2 = 0x20e;
+	const u32 tsens_chip_id3 = 0x20f;
+	const u8 tsens_feat_id2 = 0x2;
+	const u8 tsens_feat_id3 = 0x3;
+	const u8 tsens_feat_id4 = 0x4;
+
+	if (nfuse < 2)
+		return -EINVAL;
+
+	tsens_jtag = fuse[0] & GENMASK(19, 0);
+	tsens_feat_id = fuse[1] & GENMASK(7, 0);
+
+	elevate_trip =
+		(tsens_jtag == tsens_chip_id0 && tsens_feat_id == tsens_feat_id3) ||
+		(tsens_jtag == tsens_chip_id1 && tsens_feat_id == tsens_feat_id4) ||
+		(tsens_jtag == tsens_chip_id2 && tsens_feat_id == tsens_feat_id3) ||
+		(tsens_jtag == tsens_chip_id3 && tsens_feat_id == tsens_feat_id2);
+
+	hw[0] = elevate_trip ? hw_bin_elevated : hw_bin_std;
+	*count = 1;
+
+	dev_dbg(dev,
+		"qcm6490 hw-bin from jtag-id=0x%x feat-id=0x%x => 0x%x\n",
+		tsens_jtag, tsens_feat_id, hw[0]);
+
+	return 0;
+}
+
+static int tsens_compute_hw_version_i_temp(struct device *dev,
+					   const u32 *fuse, unsigned int nfuse,
+					   u32 *hw, unsigned int *count)
+{
+	if (nfuse < 1)
+		return -EINVAL;
+
+	/* Single bit: set bit 1 for high-temp bin, bit 0 for standard bin */
+	hw[0]  = (fuse[0] & BIT(0)) ? 0x2u : 0x1u;
+	*count = 1;
+
+	dev_dbg(dev, "i-temp hw-bin from i-temp=0x%x => 0x%x\n",
+		fuse[0], hw[0]);
+
+	return 0;
+}
+
+static const char * const tsens_cells_qcm6490[] = { "jtag-id", "feat-id" };
+static const char * const tsens_cells_i_temp[]  = { "i-temp" };
+
+const struct tsens_hw_bin_desc tsens_hw_bin_desc_qcm6490 = {
+	.cell_names         = tsens_cells_qcm6490,
+	.ncells             = ARRAY_SIZE(tsens_cells_qcm6490),
+	.compute_hw_version = tsens_compute_hw_version_qcm6490,
+};
+
+const struct tsens_hw_bin_desc tsens_hw_bin_desc_i_temp = {
+	.cell_names         = tsens_cells_i_temp,
+	.ncells             = ARRAY_SIZE(tsens_cells_i_temp),
+	.compute_hw_version = tsens_compute_hw_version_i_temp,
+};
+
+/**
+ * tsens_populate_hw_bin_info - read fuse cells and compute the hardware bin
+ * @priv: tsens private data
+ * @data: platform data containing the optional hw_bin_desc pointer
+ * @hw_versions: caller-provided array of THERMAL_HW_BIN_MAX_LEVELS words
+ * @info: bin info to fill, only on success
+ *
+ * If data->hw_bin_desc is NULL, this is a no-op and returns 0.  Otherwise,
+ * reads the nvmem cells named in hw_bin_desc->cell_names, calls the
+ * compute_hw_version() callback, and points @info at @hw_versions.  The
+ * storage only has to outlive the thermal zone registration, as the OF parser
+ * consumes it synchronously.
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+static int tsens_populate_hw_bin_info(struct tsens_priv *priv,
+				      const struct tsens_plat_data *data,
+				      u32 *hw_versions,
+				      struct thermal_hw_bin_info *info)
+{
+	const struct tsens_hw_bin_desc *desc;
+	u32 fuse_vals[TSENS_HW_BIN_MAX_CELLS];
+	unsigned int hw_count = 0;
+	int i, ret;
+
+	if (!data->hw_bin_desc)
+		return 0;
+
+	desc = data->hw_bin_desc;
+
+	if (!desc->ncells || desc->ncells > TSENS_HW_BIN_MAX_CELLS) {
+		dev_err(priv->dev, "hw_bin_desc ncells %u out of range\n",
+			desc->ncells);
+		return -EINVAL;
+	}
+
+	for (i = 0; i < (int)desc->ncells; i++) {
+		ret = nvmem_cell_read_variable_le_u32(priv->dev,
+						      desc->cell_names[i],
+						      &fuse_vals[i]);
+		if (ret < 0) {
+			/* First cell absent: DT predates binning, stay quiet. */
+			if (ret == -ENOENT && !i)
+				return 0;
+			if (ret != -EPROBE_DEFER)
+				dev_warn(priv->dev,
+					 "failed to read nvmem cell '%s': %d\n",
+					 desc->cell_names[i], ret);
+			return ret;
+		}
+	}
+
+	ret = desc->compute_hw_version(priv->dev, fuse_vals, desc->ncells,
+				       hw_versions, &hw_count);
+	if (ret) {
+		dev_err(priv->dev, "compute_hw_version failed: %d\n", ret);
+		return ret;
+	}
+
+	if (!hw_count || hw_count > THERMAL_HW_BIN_MAX_LEVELS) {
+		dev_err(priv->dev,
+			"compute_hw_version returned invalid hw_count %u\n",
+			hw_count);
+		return -EINVAL;
+	}
+
+	info->supported_hw_bin = hw_versions;
+	info->supported_hw_bin_count = hw_count;
+
+	return 0;
+}
+
 int tsens_read_calibration(struct tsens_priv *priv, int shift, u32 *p1, u32 *p2, bool backup)
 {
 	u32 mode;
@@ -1222,6 +1379,12 @@ static const struct of_device_id tsens_table[] = {
 	}, {
 		.compatible = "qcom,msm8996-tsens",
 		.data = &data_8996,
+	}, {
+		.compatible = "qcom,qcm6490-tsens",
+		.data = &data_sc7280,
+	}, {
+		.compatible = "qcom,sc7280-tsens",
+		.data = &data_sc7280,
 	}, {
 		.compatible = "qcom,tsens-v1",
 		.data = &data_tsens_v1,
@@ -1234,6 +1397,9 @@ static const struct of_device_id tsens_table[] = {
 	}, {
 		.compatible = "qcom,sa8255p-tsens",
 		.data = &data_automotive_v2,
+	}, {
+		.compatible = "qcom,x1e80100-tsens",
+		.data = &data_x1e80100,
 	},
 	{}
 };
@@ -1339,16 +1505,19 @@ int tsens_resume_common(struct tsens_priv *priv)
 
 #endif /* !CONFIG_SUSPEND */
 
-static int tsens_register(struct tsens_priv *priv)
+static int tsens_register(struct tsens_priv *priv,
+			  const struct thermal_hw_bin_info *bin_info)
 {
 	int i, ret;
 	struct thermal_zone_device *tzd;
 
 	for (i = 0;  i < priv->num_sensors; i++) {
 		priv->sensor[i].priv = priv;
-		tzd = devm_thermal_of_zone_register(priv->dev, priv->sensor[i].hw_id,
-						    &priv->sensor[i],
-						    &tsens_of_ops);
+		tzd = devm_thermal_of_zone_register_with_bin(priv->dev,
+							     priv->sensor[i].hw_id,
+							     &priv->sensor[i],
+							     &tsens_of_ops,
+							     bin_info);
 		if (IS_ERR(tzd))
 			continue;
 		priv->sensor[i].tzd = tzd;
@@ -1405,6 +1574,8 @@ static int tsens_probe_common(struct platform_device *pdev)
 	struct tsens_priv *priv;
 	const struct tsens_plat_data *data;
 	const struct of_device_id *id;
+	u32 hw_versions[THERMAL_HW_BIN_MAX_LEVELS] = { 0 };
+	struct thermal_hw_bin_info bin_info = { };
 	u32 num_sensors;
 
 	if (pdev->dev.of_node)
@@ -1456,6 +1627,14 @@ static int tsens_probe_common(struct platform_device *pdev)
 	priv->feat = data->feat;
 	priv->fields = data->fields;
 
+	ret = tsens_populate_hw_bin_info(priv, data, hw_versions, &bin_info);
+	if (ret == -EPROBE_DEFER)
+		return ret;
+	if (ret)
+		dev_warn(dev,
+			 "hardware-bin trip selection disabled (%d): trips use their plain temperature\n",
+			 ret);
+
 	platform_set_drvdata(pdev, priv);
 
 	device_init_wakeup(dev, !data->no_irq_wake);
@@ -1477,7 +1656,7 @@ static int tsens_probe_common(struct platform_device *pdev)
 		}
 	}
 
-	ret = tsens_register(priv);
+	ret = tsens_register(priv, bin_info.supported_hw_bin_count ? &bin_info : NULL);
 	if (ret)
 		goto err_disable;
 
diff --git a/drivers/thermal/qcom/tsens.h b/drivers/thermal/qcom/tsens.h
index a35b15312961..af8459c2d1c8 100644
--- a/drivers/thermal/qcom/tsens.h
+++ b/drivers/thermal/qcom/tsens.h
@@ -40,6 +40,29 @@ enum tsens_ver {
 	VER_2_X_NO_RPM,
 };
 
+/**
+ * struct tsens_hw_bin_desc - per-SoC descriptor for hardware-bin fuse reading
+ * @cell_names: array of nvmem cell names to read
+ * @ncells:     number of entries in @cell_names
+ * @compute_hw_version: callback that converts raw fuse values to hw-version
+ *                      bitfields for thermal OF trip filtering
+ *
+ * Embed a pointer to this struct in tsens_plat_data.hw_bin_desc to enable
+ * hardware-bin trip filtering for a given SoC.  Set to NULL to disable.
+ */
+struct tsens_hw_bin_desc {
+	const char * const	*cell_names;
+	unsigned int		 ncells;
+	int (*compute_hw_version)(struct device *dev,
+				  const u32 *fuse, unsigned int nfuse,
+				  u32 *hw, unsigned int *count);
+};
+
+#define TSENS_HW_BIN_MAX_CELLS	8
+
+extern const struct tsens_hw_bin_desc tsens_hw_bin_desc_qcm6490;
+extern const struct tsens_hw_bin_desc tsens_hw_bin_desc_i_temp;
+
 enum tsens_irq_type {
 	LOWER,
 	UPPER,
@@ -533,6 +556,7 @@ struct tsens_features {
  * @feat: features of the IP
  * @fields: bitfield locations
  * @no_irq_wake: if set, TSENS interrupts will not be configured as wakeup sources
+ * @hw_bin_desc: optional hardware-bin fuse descriptor for trip filtering
  */
 struct tsens_plat_data {
 	const u32		num_sensors;
@@ -541,6 +565,7 @@ struct tsens_plat_data {
 	struct tsens_features	*feat;
 	const struct reg_field		*fields;
 	bool		no_irq_wake;
+	const struct tsens_hw_bin_desc	*hw_bin_desc;
 };
 
 /**
@@ -677,6 +702,7 @@ extern const struct tsens_plat_data data_ipq5018;
 /* TSENS v2 targets */
 extern struct tsens_plat_data data_8996, data_ipq8074, data_tsens_v2;
 extern const struct tsens_plat_data data_ipq5332, data_ipq5424;
+extern const struct tsens_plat_data data_x1e80100, data_sc7280;
 
 /* TSENS automotive targets */
 extern struct tsens_plat_data data_automotive_v2;

-- 
2.34.1

