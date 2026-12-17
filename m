Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477224;
	b=NQ01o6j3SYBjTdsQ7z07WBPvI7FlqUqWFHDBrZYxAOOi31UUp8WlgGjxaXLsEf0gG4hY
	 exvLZ5lfmIXEgG31qf1gKLHOWQM2baG6xRJTL8uA/By2T3Gl4GFzEVpykHBTShA3Xbmi5
	 iPEPQbKV32MaoDX0dMpZX8MuCuWlRByDIcHtZlwexodfOd4m2WAl1ZpPaDt+EnDC8sfHS
	 zV3skSFfkivJiUk2UPvfvjFs/r4588b5KeeONAHjCK6PBpLYTdKVZ1aK5WWN4x/RxAz3r
	 VX8tRyG9U4WS0mJWhKkbPrCBfavKq1bYtl3fEPYli0DZ/eEOR2xJrhoi/Lovj++EhRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477224;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
	b=BRV7tienIZoB7mqD3ihSh9feBsOFfEHJnD9DhJ4EnppQ4X6bboRryY6dv3miT2CVhJt2
	 UBUSjJ6RZVmPgVh5VZw42bDZFakR7XWw3kfvQRa3Ko1vHoIeCJZ5CWR/bsbOSVvCl0S/M
	 Wl5GMiM+SygEp8ztvXHy1J5jzdKTlg5x183YxnPxmVGI7YqGxOc9zqC9QtbIGHUTvXIwe
	 OK+t+qdsK+nCJFJPCySpgON/9Z5XmRz+yiIEALqUcnuQgqRDsIAPmrmMAo9EMdQJSOjbl
	 Dz8XbIQNr7EShsZ9OnjO2wGIb4pQOGJkPhY3su0GQvN1Q+8fPilueJ1AFq/BkbTSDPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tj+OiAFx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BlRIFh7E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29BB5606A32C
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29BB5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tj+OiAFx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BlRIFh7E
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNuEuW3975038
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:13:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=; b=Tj+OiAFxPy1Q3g09
	MeViIK5vjNuojOqAEzlFOMSffnikpnlx+huS2e1GacILIyaHes3lbob+LwY2guJ6
	7DQ7wFhSXYEj8Fh2WG/MT4KrJH2xMQjOqtlGMioYtUhoB7jYzt7rwnfTLjM0v6uw
	UJHgrNnm9Ga+pBmaK6WjOoFcJvHuqoaPaBlm2vAP76HJUDFA4xtjENETexrpE4xj
	bnbwOU9BBqULnPslAlsm+AlRR7cVDkHSw25DpmltKo2hBy1YJnbP98xNj8Sw8C1C
	nTxtFDOHGul7ZROF1LABwwi7tr8mhSE4XjSDK1EiEVo0j1OgkYQ4+BSJwW3M35Yf
	QzfESg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9ctxxk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:13:43 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f33438950so76052085a.1
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 19:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797477222; x=1798082022; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
        b=BlRIFh7E5oZuvf1yekzt7/3sJnxBPZFdWxkuqQF5iEdNr34MG8kToJ+v2MsUSQ/iPt
         WoY967/BxxGrwuBdbnTLUg25jrhbgZPBBInc4xTCErLpb9tk9xaOe8Vuvjw+X5AEmEG3
         5lq4Pj6ScJ/poWiHwsVg7yyWYv63AwIgWcYAeR8J7CJ/IH/uau8fViYFCT/NYPgSPknn
         gshnFRLcrSevQUjCAY5aN7q6Tk1neb1CzxYC/bJvQZ5dcyaeheXcyb4vKv4hpqsaTm4l
         QDQ9r5ayb38VUoR059hSUCRHCox7r0cj1HzlF7ZuXTTKnQFxmvFPUxKhRqGJPW+up8pg
         Ejqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477222; x=1798082022;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
        b=c1Ka8shKzkfPCXNxaJVx9bodX7gDq+ftVLU2nNnpSnPfW3viHuK8/8lIjHTcBLFdJM
         EIiYqy3vl/W+iJsv5wJSTP5G829kf9THWW3tZFeUSQ8REG/Ia38epYw9emYqgH8vra3N
         C81i+6oaqG/VDp6upVPRw2+GlQrOzpK8z1ieOKlm+0WYixPv9Ol0w2GPdiO7TTRoxWEp
         atAGjwZBG1fKe1kHOj0hGgMwUL562xa7eWhpgJoI3ib1HXJ2TCvyBih1+nZXXyJMqcOZ
         GqXqV7hPl7kor9U7nM7WBolNdgMw55CUcoDPQXeRs9u35frLF6hBprbv/6m0PFb44jzr
         fkaw==
X-Forwarded-Encrypted: i=1; AL+hErHaUg2JH+9tHgDA9faMpkFKSJAJ8KiM1zc/5HcqZ2+8UkluGU1DwzxW/LPrjfwnChiWM65wBc8q4Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGGnkVZsvKV8GXfwwEm2LjODBUDsPy0nDjYqV32zP6G8QCjeD9M
	oK/usU+wwPqGiTmeNX0AaexI6lgaYu7HZvoXxYHc4m3l6SzbXcnL3tpLAlwVMmDyfoZRxGWkZbL
	vyWaT90PEUPPVtgPEEqkcElne7bA+Co5kXFAMnwbMSv+40mX+FJfrtrq5QM2YvA==
X-Gm-Gg: AZFdTZdADdBV8+OBLqYyqFCy2+6ZuOSJzhqbINvjKTMF5LUnrTbQACT4kGTlHcxksdG
	9i/rMTixtdOp/d+1aAQxGMION2bmy93/XNhiCCJ/6drgfdvES5tLYykMdyS7ynPhlAShbG7fn/b
	M7CcCM99HJCGAT5CrSYbeuGTAYaVvtmPwpXW5y23YQoHSRCU7YHJPc8WMR9zQlVL9eG1dsllVuN
	pyUhn1GFSmx0PtVSGPwcskfbeQa4n3xVhuCEkuzln7DFcGRXLQPXTs8qINsXUq3TU/qjvI1MYQj
	zKWUdSFc1ju/Yq4nQoDdpZzoXckLpkKNmUNYyjkSjXE5MGuOA099HHyMduGW5vZGqMv9fEoNdy6
	wz4la/VAKRyAMDikHN7TECw2WV2Ob5bpnuJo3o4Ss0jTei6/n0HikdxHXSKYSCgxU7nYxJJdXl2
	EzP85ur2Hd1wtSeavzuEDVRZekpCH1MKmsvWqIYCUfHReL5rgJHddZh8JHwcwKmqbLAvFOKHJa
X-Received: by 2002:a05:620a:29cf:b0:945:f099:8776 with SMTP id af79cd13be357-94f0e97915cmr76284685a.4.1797477222346;
        Wed, 16 Dec 2026 19:13:42 -0800 (PST)
X-Received: by 2002:a05:620a:29cf:b0:945:f099:8776 with SMTP id af79cd13be357-94f0e97915cmr76280985a.4.1797477221867;
        Wed, 16 Dec 2026 19:13:41 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dddbddfasm9815621fa.10.2026.12.16.19.13.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:13:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 05:13:27 +0200
Subject: [PATCH v2 2/6] interconnect: qcom: icc-rpm: depopulate SMD RPM
 child NoCs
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
Message-Id: <20261217-msm8998-icc-v2-2-b1179274bd6c@oss.qualcomm.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
In-Reply-To: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vladimir Kanishchev <grenudi@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2196;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Xh72lNqYplYKcJYE7R0i/iKu7/QRhdm8ZKGDpnSua0Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI1NXqjfut0YgnATs2t56Y8en8H8NEqgL3TL5S
 gTKeFZHVuOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayNTVwAKCRCLPIo+Aiko
 1UwqB/97yMCEcL2FanVFPdeoNIA1T0TzMrTi697/oG4eNuZd9CePRkJBAO6rTyI843wWxCDAsmQ
 CuNbLVJq2uR2jruTIAmm1/MBQKRBNzcYA5rXENYMqXdxZUbZ0tx8k6Yso9CDcOhbWdVNAAeGfQK
 MENObn0qknmaEnSzFQIlfPPy54jkagwjRRdKVhToT7Xjk5seKhwV2TuR8d/oqLf4tLgyznV2Sqb
 2YPBp30EuYSuGgDyHH+seSXuHrEEsqmU/dBmMF+TwGKkV1SB1Yya80cValdz/LqQv5jq1DQTThy
 1l8MQ9KNs+cV3QudYrKzdNPpXf823N20HLCjy1Qta6uafoKv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b235367 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=e1y0tE9BwqTnTAXGza4A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX4YzsgV0jJ/i/
 xr7wTVCmUerD2lzNsUcu8df7xUQJQFXZVZ18BCPPN2aLS4WbvjM3+5K5B1ESupXT7XL+7xibWHl
 B6I/V8vWZHBr2i9Dw+NbrC2PGmhTp30=
X-Proofpoint-ORIG-GUID: mj7wR8fy9nbmsXgH1J3vw1lSTGmDNacr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX31ixh91/6fk0
 O4ZpyFjgiOBUG4lMJEPKYvhP+N3MGdUB0wAtWj0OuoxJalSywFcHtK8ABl5hotBHfe/qfi1aX9f
 SOYFlZFo+FLhuv/DW6nTHvdAK8Ds79sTsn31aHnWeMWKA3M0M5u6VNaBo3o69HU1fk9zcyofKw5
 KobD/3Gh150KYW02WjgQkqcJsF2wQ0dwIF6Fg49X93E9p/IwcHe7ZXw5aHHYyIUhHn7aJjivV4M
 YXHmsb+i8jdPB15gjBiloeNwRQABOfjglyeYlQEv+sNqH49Kmx2FtYunWMju9IKsKY2jRXWXaj/
 56k7Ff0VjwKHZ5la845vJuGT/6OvNuRZ02Z+zJYgTdgGI6O/CSLyZiKHjOk54Gg4ILwOymq8KZV
 txYM5J9FqBl9UAs2qmjqD8X9VsJ/KdA7GufcIiGO0zQeXUljl4uzo4JD/2ZRUT4UtsE/q2y63Fu
 OU6bp+xBy3dU51ULjdw==
X-Proofpoint-GUID: mj7wR8fy9nbmsXgH1J3vw1lSTGmDNacr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170012

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

qnoc_probe() creates the child NoC devices (the QCM2290 and SM6115
virtual NoCs, the MSM8939 SNoC MM and the MSM8998 MMSS AHB NoC) with
of_platform_populate(), but nothing ever removes them. Unbinding the
parent NoC therefore leaves the children bound, although they live in
the parent's register space and use the parent's regmap, which devres
frees together with the parent. Binding the parent again does not
recreate them either, as their DT nodes are still marked as populated,
so they keep running with the state of the previous parent instance.

Depopulate them at the start of qnoc_remove(), so that they go away
before the provider they depend on, and on the probe error path, as a
failing of_platform_populate() leaves the children it already created.

Fixes: e39bf2972c6e ("interconnect: icc-rpm: Support child NoC device probe")
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
[db: use of_platform_depopulate(), also on the probe error path]
Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/interconnect/qcom/icc-rpm.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/interconnect/qcom/icc-rpm.c b/drivers/interconnect/qcom/icc-rpm.c
index a533f0f15fbd..f2ed7b852289 100644
--- a/drivers/interconnect/qcom/icc-rpm.c
+++ b/drivers/interconnect/qcom/icc-rpm.c
@@ -677,12 +677,13 @@ int qnoc_probe(struct platform_device *pdev)
 	if (of_get_child_count(dev->of_node) > 0) {
 		ret = of_platform_populate(dev->of_node, NULL, NULL, dev);
 		if (ret)
-			goto err_deregister_provider;
+			goto err_depopulate;
 	}
 
 	return 0;
 
-err_deregister_provider:
+err_depopulate:
+	of_platform_depopulate(dev);
 	icc_provider_deregister(provider);
 err_remove_nodes:
 	icc_nodes_remove(provider);
@@ -697,6 +698,7 @@ void qnoc_remove(struct platform_device *pdev)
 {
 	struct qcom_icc_provider *qp = platform_get_drvdata(pdev);
 
+	of_platform_depopulate(&pdev->dev);
 	icc_provider_deregister(&qp->provider);
 	icc_nodes_remove(&qp->provider);
 	clk_disable_unprepare(qp->bus_clk);

-- 
2.47.3

