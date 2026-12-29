Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566283;
	b=YH0wvMCErKgNoKr0BvlW01XbdCCG9f5C6dTsTJyLEZQJmcpLMNGjFl+jYcy2eVCAirft
	 zPHokhvDXCLVu4KqGyEDHzP/lv5dR5894hzxH690KLruLfwh63OmRis6W/3UuvIwuj7RW
	 dPFScHv9dna4FxzDTfnYx4U+M7/zPvS0NXpF0wdj77RbpTmTJ4DmnoI9fEC96LjzdH5nt
	 x/dc4/K/wQ/8Sb77yoEei8vlsxk9o/7DHsT8GN8NzsvdYivolaJLHreO7BgwnH7LGrCv0
	 +lUPA3abY40kdRtlxzKKgB2VaJKkJK5JaeDmKIskwDWsWr8UsCQGIDQBOGPBhrKl2nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566283;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
	b=Q26hL9RoOllmWC3lNkJoTOUHo7W6hiPEcXBZUpBNWOybR0suRaKpTDRsKYqD6UDe63rG
	 /XqfpE87dOJncy+8J2gy+Ae78deQs7714/nQZKre3Pq/QY9JyAyxJ5yPoleCMQkVs5XqF
	 8K8w24p6YIMs23BDLjt6tr/jq8xpl68QkmmwCVvcJfgUf2jF7Tgh+FdKfxlFbIR0qhF3f
	 4fZnOwGq7hHd+rXW09ZJSaAPAE79Ow8jD5dWbNHrgIo9SDDtaYxruTY/ANbjgBLK0L11u
	 /0RrAPAArWiATtohouQQolUaTTPOCLCxrEJqMh1SMkC5l+6rmggK22hBqnS2ohxFOJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=En8poPGt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sn9SQMAP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22176606A68E
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22176606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=En8poPGt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sn9SQMAP
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBHEJ659389
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=; b=En8poPGty431Sx+4
	6IUYOr3NHQaumAYVVoWV5dPQpVW3etKHWUPDofhUAYTZDAyVUpWh4XO1jwuRfcae
	HMjXPqBqwQo70OKuqFF1ecDC06NjmTqotDCrnAJPze8i98W0tIl5K21CFi+p+BcO
	PopUX89bhrdEcOeHA6xu9Hwz8kiD67+lGqi46LLLwZblK160H5FAxb0TYweZiFyx
	5FWGRrlH/GUju7xtey4SkLg/Y7rX8KDFYsE4pcXhpeJbHefYQnPCEH6M/gfgLiVb
	TQDcDECguqCvaXpcA3AkKcfn0KnVBa6R+HJ6DO5zaNsmDQVRyPDoW+iFrLE6Xv2l
	WdGueg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jve9x8nvp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:42 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92677dd0cdfso47023266d6.3
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 09:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798566281; x=1799171081; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
        b=Sn9SQMAPW+zGVJkbhbaFSdy+aIIj6zXZTUIseFWW5r2+k7h1TK0g3EiwLcPmHphiN+
         d8KMZVAa0J/Aqz6RhbhYlqXFQpdHhd/9U55KrbRazYqDgD7s8dnB4Z9X2KWgcwIJowq2
         G/FMUo+MUmTI8iH9W/Lfv2xSduZZV17HvnbiMrWHR1ArOUIZgfg/68RFLNljcMo+IYmn
         3pDADFnLQIzk2JUscYzGzdUQMPdMfvGgKWaMbYA1eItL/L/Emm18AcW1H/oZtU6plQlM
         umdF0DUTqCleyBmspq7yApDAIvxcdKD2euJeAzogtuI5SSZNk4IyqnZiq/MtNHtemguR
         IXcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566281; x=1799171081;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
        b=vIM6epkMl0ciSmdjzcsxTQ+VVKuDbPYq+IyKXDHvNb8FxlS2ogkBONB8mDBr53gFWr
         ZlAu232xAHplySxs/vOmiNVlMhYItsu8u9KTQD7xErweNZq7tNUDz5CmfVWcS3ayhOww
         6jpOr6ciwz6Ikj+p5jt16RIar+Mf4KsSfslghjhGRGA6gys1Jzrcgyxk4NvuDys+MmKC
         qthw4SFZbfJVsJQwzlqjs/HtSo0mMrWgaAMYULNFDfmoTg7rJ0ikBYGat566QxbW58Ja
         P4Dh/DJoXPQe3T2fHHfPXDGXhNcOOS6xcXJnqDeaQzIkcW5n4U4oI3/Cv3yuXpzN5fHa
         G0CA==
X-Forwarded-Encrypted: i=1; AL+hErHf5s4FJeZPLQEkQVl15SBSp5Fagl/VbiP4sMth5deWHb3SNZERc+E4UsFXroDJJmPuCtaT3ee2cg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEvqmLM3BNSl3n/76rMu99s2wrrKT0iICWIEOyYmQ4cFnW1YiuI
	byovkuFrBcA8u9i20vS2/pIz9tLdRZHfsLUQpCKjmSzlagJ54V/b9EgNX8EYYrAXsmyMEtcxrV6
	0xu1zVvzAdRZyPGMkqGubQZUfgd3xXtrFd0QtkcEH1Cus7cWRlVyg03tw/yEauQ==
X-Gm-Gg: AZFdTZdNXgCHJJo++rpBYOHEAZ4R+7LFazCpogv8HpDasJ8JcB3irJ7RossrO1zM48/
	uf2d2WwHPjq9SR5xf5q2x62pBDiQtWDOrgVLLyRVaFNHkirgthakQM1Uq95B5388VTaIvX7zUrv
	Oz8JIHBBqOIuJz81CKiYsJSGoLLEzRlnVxFLNUv9ph5tCB7iKon1X/PwpRAbCCAlC/Bsocu2apL
	WIUyXdVnDv1Z/9qdMc9xItZo3AEoY4C5DJeCjRAzm57gYbN/ih80wdqR90kRGiUownFm7XDz02e
	R1CCl7YG3FpWxSSr4p9MaPy/37oTmztx1fSjCOwXwRHfwJnpxcRfQ5YoJqa5wqFBKJJ19nyUwrq
	nvUDYP2tCUqvlFQGs7o3Te4hdSoc+SQrobIrQXiJ+5eeAo7E9Bce9K0IjsNhHONlVBfPEOlDSp9
	rcFKcgggXjRCcvskMrIqdjX3OMDWYXHOQ69Wf5sKx2VEZ+pH4sknZSTSMyM/76r1qNHyu7lx6e
X-Received: by 2002:a05:620a:3903:b0:953:7eb7:306 with SMTP id af79cd13be357-9562ad8df52mr5257077785a.37.1798566281400;
        Tue, 29 Dec 2026 09:44:41 -0800 (PST)
X-Received: by 2002:a05:620a:3903:b0:953:7eb7:306 with SMTP id af79cd13be357-9562ad8df52mr5257072885a.37.1798566280762;
        Tue, 29 Dec 2026 09:44:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c755fac11dsm177544e87.34.2026.12.29.09.44.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:44:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:44:18 +0200
Subject: [PATCH v3 2/6] interconnect: qcom: icc-rpm: depopulate SMD RPM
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
Message-Id: <20261229-msm8998-icc-v3-2-2a9e88f2cf4c@oss.qualcomm.com>
References: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
In-Reply-To: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vladimir Kanishchev <grenudi@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2196;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Xh72lNqYplYKcJYE7R0i/iKu7/QRhdm8ZKGDpnSua0Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM/F85fwRNQPTCz934YunlFBlS2e9BM0y2+IhD
 6HHQwuFkciJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPxfAAKCRCLPIo+Aiko
 1WvmCACrwD1SZLuYVbVudsp2/aBvHpRS5oIsKG64nQy9yZvAZfUnuwU99DQNhVSL8fgspE9dKO9
 LyVj7KszAFZQvW8PuAxoqwnnbu9naRTbMa5bUcJPCyFrxv/sagZ+pk3gkX0CTs+HFO7srVdfWMV
 6PJiR43zkbFL2RrRpnMIFyvLTGq0h7p5OXRQf94CVabys+wZFyX0r3aPr3A8UPSBFBGQ1XBD3jN
 AQJqfCyaS7FhtWbVroV9LHrkew2MYv05ga2msZnWVZ8bH9xC+giryapC72kSiSEjykZF9GGUZv/
 tZtS53Rk6AvjrNy2UMPe3iQEdEwqs7/pSlviFcAlvF6VO6Rm
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: wG93g8VjqdedrLWvAPhlDQPEJF-OlOYU
X-Proofpoint-ORIG-GUID: wG93g8VjqdedrLWvAPhlDQPEJF-OlOYU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX0obHr+7vnGco
 B679pVL14Cd8CTH/Pg1w40wziqPGIZBEqGnAnDozmw8WzhgUeYJ+VH4WIEZnFSML+Tz2J11UsoB
 lX/rtV/ErnqclNdHo65Df/bcztetSSqH0tOezrrE5yWuYx/93UfDSvF3h4yToGoFcJOQ7a0g2c7
 RQRI6Qk7Hjt9Rv97Qf684ZRJQXI4uofTVl8wtgHwDyQA5YvcCmbnzH7kpXORRmTEcLXCD3BcHbn
 smgqFAzFYtJNZYt8E2BOj5/jwAaOG3PWpA4EGHL9azYGtEqOLwjptWZJ9T0HDQge9xpjDMUgS9+
 jgJqDaAXP+8k9Nx/CPcp3vXD6tlZRk9LFPXucInq7Eh7alZPHaRdrvzkiouYYAYBbQLv9kS/rv2
 Hqsm69cM+A13JjoAHNddtnxm9yiC54zOZW7ckCRvKLkM7AO6PjBeoYgGW9cHl3Cm6h4SLyojlVa
 0rm4r0U1OgAn+a6E4dQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX4K1f8P09rIKN
 Chct1i/0LvffpZVeOuF09T/oXIVZuOs8E+hhzwms+u3oO+GsfVaQ5Ou8zrBesaykb8k1eyp3/w8
 xfN6F8v2ASrs9lg7t1tCBoEFQDu8AtI=
X-Authority-Analysis: v=2.4 cv=KYxHIgYD c=1 sm=1 tr=0 ts=6b33f18a cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=e1y0tE9BwqTnTAXGza4A:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 clxscore=1015 impostorscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290070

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

