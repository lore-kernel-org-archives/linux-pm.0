Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653819;
	b=KMSlTOMJbipxQz5rveN5sRPLBt0pOW1lUthCtNFF8Op1J/Ue+XwYhNamT2Tw1nrclZCO
	 bPCQrk10/8+DoFY+jmnAb8WQvqus2sJPmDEf+GA7gMvj2qi39ngu/7GqYBlTzNqgRacDW
	 jDt4wxjRbevgVzTAMmmH4hnpMBQqCdiabXhbqG80eWU01L3m8aVfgWShagqvn4hC/eaXm
	 dSYNfqnNSE8A13YaOeebVwPzD5LRH6fIcaQjHVTc14dUMfsqvZkmpgrGFAN96bteD578h
	 wEY7hchTIPXWYl2rnUJEKbrkgFFjr6DxPu+9/Z26AZM4Kps45xlkf92/8KA1BSN47HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653819;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=d2aaVwZE4IN2eKnytPLATt8XX7Y5ZTvzm+Rxs3o1y6o=;
	b=snHiVGR4XE0KB7AWKXN9OZbaRyNrRZnOiIyYo2RLtyjv/yIBeiTv8MZ2G5gqTFTIFx3i
	 uKLfss5S1nLeatGX8V1T3i+m1HMr8FLXDP4ichDpighBgiWAC2P82WH+5O4xen7nTzNQC
	 JSwTSMJtTOeh99W6/C/NV7CQmf1mMkBaMmZRAMjluVna9eqh2NBDDppG6gu5/o2v88sKH
	 gTiY6738FKiOi+1vHdqXLJ6U+aLmFWP+gxW9xdC2Ro5LtXXze5nkDAdYvNv5Smnvd2NfP
	 dntDAHpDmGJ1/DPOPtxm1lDiGvb7s4b56FKNKLGZxGD4BUV9mBIP0ZIl4vhLBApMYUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hIJBQcBQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XQCpmpt6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3979F606A338
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 04:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3979F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hIJBQcBQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XQCpmpt6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2kll44107941
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 04:16:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d2aaVwZE4IN2eKnytPLATt8XX7Y5ZTvzm+Rxs3o1y6o=; b=hIJBQcBQ7qPamUlQ
	Z6qFijCOVzO0U40v+ZcNmeVmmOHRMkQdzXtpq5XqZaAiT7QofGMPJqKNUAKpSU5t
	4+p+5mthwA18VfccVnOtfezNocj+Cuzf4gzi/pbrHOc1AFw+EvJ4Y9vEcWCaZrUO
	SdxCdnUce4sgzNNtllAKUnq4PnS5JDeat6zDZ5ExHE4zooK6YnsIzbEVy0ohEyok
	t6pUyIp0K7HbhEu98QvAwPHW0okUup14mLQ0rO9bzIh0xA8ov0y/6R/spxCMWbDO
	qluQVFpeAtRayqzPbeEDEVw7Ke0cxVhsN5xTExAHz6hTr6fLrIjjQW1WN+CRQxYp
	/GSTXA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrr9e0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 04:16:57 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f81059so1860498c88.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 20:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797653817; x=1798258617; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d2aaVwZE4IN2eKnytPLATt8XX7Y5ZTvzm+Rxs3o1y6o=;
        b=XQCpmpt6rdZEwKNoMUjtmXSHofoC+Bn4atfyRv1ZojjNzy6QXgeAfXfTw3RkUL3lZJ
         WI3yHeByBv7X6AMukp8/736BuIySqRtsXw+wFURoAoqYQOmfBKaJNMoUDA/Eko7AHJDo
         isFPe5OzR9IKKUgRSjZGIPX7NrY4FYToZJePROcsQ99EL0lS0napwIL0Rs172S6Jo2bW
         00PF0hAp9Axvvryz+es/CTzVCzEjqChHIefF9LKReuF2bShmU5ccee95FnXqk110rwDy
         /WbhlZj1PRUnLy3fuwRRsedhWPv4opeS0BoidUFwJ2CuSj9MHJb0bGfOzzfiz1zCNAS3
         Fk0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797653817; x=1798258617;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d2aaVwZE4IN2eKnytPLATt8XX7Y5ZTvzm+Rxs3o1y6o=;
        b=hr44uuZPaxf+nifN/kBoQn72ZDAHfEystn9E7RGsTLv6ynu3YbCdXWIL1NjG9qbv9e
         wMqBRzU3WB+Z1EGVsittmVtibqCaEUeodYzAanavQHUm29S/N4crgujjNoF22f0ximDE
         zADEd8p4Uct4/skhZrPWVhA6qnIjx9DA2fyL2Yw/xiD4FF2pS0JHtj+i+ix0LHFcyWW1
         Fe0zCDHceexRR/2iRITSeAl1+6S/LhqzLsjV2sTYQOvf6uHtyRoO53VpEKnk0Q0mcS9o
         2qttQfl37a4MJHhO3+MJS7/uxrpjoZZHbHVowoA0ITrpjPwtOpQGlc33O5/toK8cFDj+
         zLAA==
X-Forwarded-Encrypted: i=1; AL+hErFCei7YoMtrsjJvzGVkjibmVpecfKqOirdNWv1lzsGJSVaHmiwv/K2rBuGm7o3Mp9toOqhNSKsr0Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEqPoobaLPWypzJXcxXGSCrFc21ir7jwG5q4t4mNpNZmlRydutW
	o1rUkectLgXw35j8fGKO/IoMBediwpvngj9N5OfpK/fNI8HtLbr2Gh6/oeXQ5OWRfiSPN3A1myn
	jM9GQXa8LhfFnM43ME0ZiMrB7JX/csJ6Wr49T85lSXQaGWho6YuHPEscAqAYK0w==
X-Gm-Gg: AZFdTZeP+DGobyanp6RBA+qlis1GdSIR1jbUoDcD4485M6XQs8eK7C6ZhjJVtdieubf
	7IEjrdH1oaJOiN/qzDi/2Jp84zZF17Nf1eMpoAyB3wtCodOVvBHHXd5op89aynIfifTNkSY5/Mc
	KDXpbhUTRAVx88MJ76OZqymehPohPf8J/QH6FMATp0ZUE8g1I9HqzB9ldvaBCI/Kua/XiJsxoym
	pPrONaaRbDiM8GlV9J/pQZUODoPOUteU/D6XscUcP8hsmu7EFXuM4fR+njaPpF+Ky5Hr3o+zVDO
	zYEPOCPzcwZKiujTOQaGLdlgIjXjqoGDyRm5kc8JrgymXOvxqR6in8ZlhJQFA91o4wB1ySZbYNQ
	LxeFxpAkBFnxsJ44Mog6QvgQrlsTR/LXBLVnb/zOrJ07HVlka5UZ4FbQUBnU/du/Yl1pf7n7QK/
	wut9+aIUAzQxphtx1k6LEfk6uySPgpQbmpAw+bVWwzf89pRvO85opxD0wvp+8Qoh2Q3Rg2Ngrr3
	U3gvy+WIndJKXojHQ==
X-Received: by 2002:a05:7023:c9e2:10b0:1ba:9ee4:112b with SMTP id a92af1059eb24-1c14ef97258mr931004c88.17.1797653816762;
        Fri, 18 Dec 2026 20:16:56 -0800 (PST)
X-Received: by 2002:a05:7023:c9e2:10b0:1ba:9ee4:112b with SMTP id a92af1059eb24-1c14ef97258mr930936c88.17.1797653816224;
        Fri, 18 Dec 2026 20:16:56 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm2061809c88.12.2026.12.18.20.16.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:16:55 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 09:46:34 +0530
Subject: [PATCH v3 2/3] clk: qcom: ipq5210: Use icc-clk for enabling NoC
 related clocks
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
Message-Id: <20261219-icc-v3-2-4ec48fa6559b@oss.qualcomm.com>
References: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
In-Reply-To: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX0hVjt8q56Vth
 8jgEkwkzyWteeED1NpYFRgPqFbVNLn4kmgJUcYIourYND8lG+Wfy5zWRkzfeJhRwvamoWt7RcNW
 w5dCqVdlBdOkn75VD6bBjrVwhzDU5rMOIhxWJpfrDNn0FHi7sHBvEKA48XTgFzci93fNXNcc8xU
 iIVN0sJ8irWOaKpKejDR2pNW14O4KZhXPlUz5tZjVTNaqxCiQVh5eKkkOiTw2Bhtn0I0ayyn/QJ
 k1lpIeaQmXEtJSZtfKrziCxriHtKdCw3HigweuZ8kGnv4Jntc+P32Sp3wC3IcwZu3L0BdtwBoBu
 vXA1KCD2knHa41coGQZhV+r1i2Sb0Rigdq1fGJNeFPQhV7LA3n6+yVhUu1IsbRTUTbQW75ZltSY
 qBCR/jSwwgx3kyQJ6N8hV3dRbfhx/NmRyEfKGO3D05RK9m3RcnxhrJ3MQPHD8l80X5GbedBb2Ch
 ACGJhTfULu8c9BAmwPA==
X-Proofpoint-GUID: c9lCAoYg7ke_yQEW4ELUx3jl1W7kudTv
X-Proofpoint-ORIG-GUID: c9lCAoYg7ke_yQEW4ELUx3jl1W7kudTv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxNiBTYWx0ZWRfX8/vndrUt3d5t
 QL84AC03DxRi3gVEzashFRsPF2SDC6miIkxNfP2jRWiLg5z5ozowHsps8IhiUIatEb24gJXnG/R
 HDocIIn3EjRxuG06yKOsNHRwHcqhzsU=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b260539 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=2vMkRBvVivtXAe3DWLoA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190016

Use the icc-clk framework to enable few clocks to be able to
create paths and use the peripherals connected on those NoCs.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-ipq5210.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/clk/qcom/gcc-ipq5210.c b/drivers/clk/qcom/gcc-ipq5210.c
index d15bcfff1759..a89fec2b565d 100644
--- a/drivers/clk/qcom/gcc-ipq5210.c
+++ b/drivers/clk/qcom/gcc-ipq5210.c
@@ -4,11 +4,13 @@
  */
 
 #include <linux/clk-provider.h>
+#include <linux/interconnect-provider.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
 
 #include <dt-bindings/clock/qcom,ipq5210-gcc.h>
+#include <dt-bindings/interconnect/qcom,ipq5210.h>
 #include <dt-bindings/reset/qcom,ipq5210-gcc.h>
 
 #include "clk-alpha-pll.h"
@@ -2606,6 +2608,16 @@ static const struct qcom_reset_map gcc_ipq5210_resets[] = {
 	[GCC_UNIPHY2_XPCS_ARES] = { 0x17070, 2 },
 };
 
+#define IPQ_APPS_ID			5210	/* some unique value */
+
+static const struct qcom_icc_hws_data icc_ipq5210_hws[] = {
+	{ MASTER_CNOC_PCIE0, SLAVE_CNOC_PCIE0, GCC_CNOC_PCIE0_1LANE_S_CLK },
+	{ MASTER_CNOC_PCIE1, SLAVE_CNOC_PCIE1, GCC_CNOC_PCIE1_2LANE_S_CLK },
+	{ MASTER_SNOC_PCIE0, SLAVE_SNOC_PCIE0, GCC_SNOC_PCIE0_AXI_M_CLK },
+	{ MASTER_SNOC_PCIE1, SLAVE_SNOC_PCIE1, GCC_SNOC_PCIE1_AXI_M_CLK },
+	{ MASTER_USB, SLAVE_USB, GCC_CNOC_USB_CLK },
+};
+
 static const struct of_device_id gcc_ipq5210_match_table[] = {
 	{ .compatible = "qcom,ipq5210-gcc" },
 	{ }
@@ -2634,6 +2646,9 @@ static const struct qcom_cc_desc gcc_ipq5210_desc = {
 	.num_resets = ARRAY_SIZE(gcc_ipq5210_resets),
 	.clk_hws = gcc_ipq5210_hws,
 	.num_clk_hws = ARRAY_SIZE(gcc_ipq5210_hws),
+	.icc_hws = icc_ipq5210_hws,
+	.num_icc_hws = ARRAY_SIZE(icc_ipq5210_hws),
+	.icc_first_node_id = IPQ_APPS_ID,
 };
 
 static int gcc_ipq5210_probe(struct platform_device *pdev)
@@ -2646,6 +2661,7 @@ static struct platform_driver gcc_ipq5210_driver = {
 	.driver = {
 		.name   = "qcom,gcc-ipq5210",
 		.of_match_table = gcc_ipq5210_match_table,
+		.sync_state = icc_sync_state,
 	},
 };
 

-- 
2.34.1

