Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011135;
	b=FEqjwENzaOaLtDOzQ1weS11QUVb6I7S5ENHa9hzWe41E7UkMX402I9orOpWk9k8FI54j
	 sf4aY/Y9JcubuT+wIqDCaE6aVV9xrqfemMxZ2pDWLofDSJCA5U1AQr+6TZNJpLTbkNZCg
	 qFNZbeaFVQrH55ATTpDAdTIfjd+Bp8ivy/gt9/vAOfFUXhzp8sE44cSPdwZSgrns1E5F3
	 LuUiNFByFw/VStwil6GSjEG6seRrTOpW1jnNME2yMAMHK5M0zDX2haSFar5Djb+9sf4oe
	 vGT7axjHnyFZ6yxa3jvBeb/y72i4yHFPjxFUhPGAPSGw1VHdfaoPyElU07zIu8Q5Mcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011135;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j1Q4FafTKy06Ya1gWyGXIyhXwwh45lF5JCZxVkshjjs=;
	b=vfUBH+/XE46snTh+bOZHDxEjzUHFBYArFPMSkDAoysY5GussTXt3iu8JBF70XEMSfv2d
	 x7KQ4px+CprOX6KAgGXb7oBGPcJaFkDbfx7BfaA6LoBRu44JnvvO92NDj0d4rNBvoJfH5
	 Ek7sSnlm+KAFkwtiwqJmm1yH3azH1wgf+33zC/EU2x9A/SBiO/C1HnHyZwHLBaR8MWXRs
	 KpMAoV3s0zRGIKMy/o+tejHwjA7TCueGq4StP/bUwMy8qMIfGXvJ9gZWKcEpOGF2jEESy
	 VavhIuXYSmrs2CSysZAfJzk5B9BaPrNlTzuVD1j/f3nsXk3uw7vtSwS0iPQ5Zv5I+2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfT6slWW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PJhHGOgF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE57606A31A
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DE57606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfT6slWW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PJhHGOgF
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGubMp1173489
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:45:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j1Q4FafTKy06Ya1gWyGXIyhXwwh45lF5JCZxVkshjjs=; b=YfT6slWWwD6Orv+5
	Y830O65IacNn2xkQntu3iqApxgg1ktrj6Hn/L9x+wwgmRU0FDJefdOCol//E5CAl
	+1elURPHi32PAU0eePi1OGm8LK0n5aYGT6XiB4Bh4e34DsVec5r21ACMzGerMT7Y
	ZGrLHjO9LAMmQPvyuoe9AMB1iLEGtiUY0fCJXxDlMT6/SczxrRNaCZhLgv3oz5g6
	Pcod2yHftWiDpVOq6f24a/uYDec/BY3d/+RrPF9275LpM+I+D37/Dguo0mvqYFyc
	uyqNTixek1bmipPytCdG1zQcQcM356kYQ2Dne2L6VeKQlnyd9p5gu7uKpkea1Ezk
	iVl6Hg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt92ks1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:45:32 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso1135088a91.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 09:45:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011131; x=1797615931; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j1Q4FafTKy06Ya1gWyGXIyhXwwh45lF5JCZxVkshjjs=;
        b=PJhHGOgFkD4sWVClbmLNIdHiLvGhgOzKlW9+dGAyr5GoALbFJ8hyTEMlpdItwPXcbf
         eLVZPvbT+jrSX4e34LnSYdvg3JnDxhDvcSAjzncdTdEoSoNI99pMOlfYNnUE5vb3vU2a
         yBSAUvYwT13/w6aJeUwE+NYJEvtYSffh3kE3mGBLKKg17woQIROqWoa8Kg6jZr7L0J40
         ROEDjbgvzvSoiUfuk7x6G+f391xxSGuyCBbm0mGKUtwtitpHuMjvO6nt0tQra5Iwgru9
         A4iS6dvtn5k9MA7iLXG/w53pGVte66GgFXEI8Bso7CVOeO2UmxjDKRmDAjFEIdf1QNkZ
         2VCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011131; x=1797615931;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j1Q4FafTKy06Ya1gWyGXIyhXwwh45lF5JCZxVkshjjs=;
        b=HNq9TpuiKEFO4zoYy8TfGlTaXtPk9SkUoYHCemFSHcjNXV4jLFZQPiYsIDwzTeB/3O
         4JJDWpEKAByDp3tAbEOQGf9MH0uDcXnHIRZWuiZBo+6/WWFO4005vCpK0g0bMckjb7RR
         0qK4YOzCCPXL+dBX/xxDOFJsNb7eYX1RAMRhHTCzPxB10An1YfcwslBh2KJ/nnJ/aOWt
         MH3wa+GLtPtJNPfWbTc3MP0FOqRMRIPwNbfEmv6ewTGY66f6CM12T14FAxQHFk3gTwXA
         TFoUUIshKcLPbuRtbEGS7Tqcvf9lBvGg62XCQOjuz1R606pigf6wMFWNyzqxMujaG6yk
         hLuw==
X-Forwarded-Encrypted: i=1; AL+hErEbX2d/3CWB9VDra7LS8HMfOaKPvI58XeczEN+oEE6Rd0ORXqiLlopuTFoxPMK1QHq5fAMwobbOkQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGFJBY84vi1c3N+26uXS5bUi5qWCjHCxX8B/V+7sP1xT2eE+go7
	qQKAzwKPIDft4f8ZVNI4XHhMv92F/l6jSGUDy5nvKrpGQAZAjQq9f8oQK8pWpQMmp015P3QEtDV
	a5LLDgmIwDqOCyUslWTE/j7o7iSpX9bZwNWYdYDgZp+vcKuWrwyDpDRShehqIMA==
X-Gm-Gg: AZFdTZeuj3wU1uCGjE9yqlTVYpuntqTnf98k2VkVvrsJRbWyWW9bRCzuoclMbZl+aPe
	EIJ1BywgYeA7e07BhL8oGfiHNdFGAygwl3Mbgl+GTsQqzw+5afRY2/gq2XjstVjesnIOXu95KLX
	7sCplNJ+FJpoEWrOwOHeqSuuuw3/RqvwY79FwM1sQ2BtHbJlo8MMH1rB57tTXTE1UH98hMGTGwD
	tVQ1IheuTnK0gLb4FbCrhsfyr9I3Lb+4TlFFxmxB6T5vcIAB80Qhph+A2Rx4ypW2NS8EUE0JMT0
	7dMp5iPOsa2bsOiS/v+Qsh54GByRzTmOgpx40O3flh+ngPAO4RzYBH5rNSB69Im0R+B94RjBemH
	VxDzpfd1vKfyYwge4FiApl1T/XLOzw42DszTh7+suuG6kdg7obbHEmJNv9FAqPIlZiUSN
X-Received: by 2002:a17:90b:258d:b0:3a8:59d3:530f with SMTP id 98e67ed59e1d1-3b8ba87434cmr3105078a91.57.1797011130858;
        Fri, 11 Dec 2026 09:45:30 -0800 (PST)
X-Received: by 2002:a17:90b:258d:b0:3a8:59d3:530f with SMTP id 98e67ed59e1d1-3b8ba87434cmr3105043a91.57.1797011130230;
        Fri, 11 Dec 2026 09:45:30 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.45.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:45:29 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:36 +0530
Subject: [PATCH v4 8/8] i2c: qcom-geni: Use geni_se_set_rate() for setting
 source clock frequency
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
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-8-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
To: konrad.dybcio@oss.qualcomm.com, Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Mark Brown <broonie@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, chandana.chiluveru@oss.qualcomm.com,
        arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-spi@vger.kernel.org, linux-i2c@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=3289;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=8XeEyiAwiyim2D+fKnQiFceqAoLrG5Ys7wjfM9YSJCI=;
 b=K6Xx+HfHAKcuWSnTXuKDIg6ZPXszkhArNHrNHuj88qjmj57XBWnoJd6NQR9S/nQauis8p6wWG
 cOP0GEFeUBHDzM8+RTKkAtVMVuHhJnPssKr7io1sso8vXywlzqF5Mmx
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX0wOMEmmwsFzG
 ETeB4l6PhBmMUbYYol3aVHaSd0jSGJK8nQXcrBMtuJG21cAiYYwhvd18S9k+MiTqkYwqmrz/f5g
 prNyO6hA7UfP3faKdJxVsLAbn54WnNE=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c36bc cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=V8jFpX-JU2fdHFI84kkA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: 4saKjrsrnTc0kf_QjShfS2bn_-blKCVl
X-Proofpoint-ORIG-GUID: 4saKjrsrnTc0kf_QjShfS2bn_-blKCVl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX2whbisgpqMtW
 IZzftrONk2AHg2GIpFd2FQIhav5ePd9v9BDgw8Mg9hQdIl9KQXUkfU7gNvTsUaZ8dksYCoQ1jmE
 fbHveKJ4vBFeg8Mr51ZQ7I+S7mLMyrmF0YUDFXt+gt58Gco9K4vXVPDIHLzq5NjqtxY/PWiWIdB
 lnjFoz6VZGXyZaeLX1CzobtgPoJvouQ4A+XekCpRa9Pf6Xd6Oqi/oeb54OW3fdvyrjPMtzt/x3p
 4iOt8luDfrY0o4xITopveezpZWkbBRjVU//fK3tdjHHDLrqkGSTKYwYiFVvNAI5iYsSdenQed+A
 vPH30rzBsLzssNZir9fc/B4LB3wiRfoP21NKjeoOtuAqGvqE/aRiX3LHvXBP8wT6fQy2r5OYuws
 xhpvs73sKBge0onsaoO7pWBu7uT/kJ8ylmqae4xX3fFf+tyyJ2Z3CLWnmH+7VdMnZxr3nP8WaPi
 xbkA/uA+JZtiYmhLK/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070

GENI resource management may be handled either through the Linux clock
framework or a firmware-managed performance domain. Source clock
programming currently depends on platform-specific callbacks.

Use geni_se_set_rate() for source clock programming and perform the
source clock configuration from qcom_geni_i2c_conf(), allowing the GENI
core to abstract the underlying resource-management mechanism from the
I2C driver. This removes the need for platform-specific rate-setting
callbacks and enables a common code path across all GENI I2C platforms.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-geni.c | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-geni.c b/drivers/i2c/busses/i2c-qcom-geni.c
index 63a97fac757c..1f0deed4133c 100644
--- a/drivers/i2c/busses/i2c-qcom-geni.c
+++ b/drivers/i2c/busses/i2c-qcom-geni.c
@@ -16,7 +16,6 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
-#include <linux/pm_opp.h>
 #include <linux/pm_runtime.h>
 #include <linux/soc/qcom/geni-se.h>
 #include <linux/spinlock.h>
@@ -252,14 +251,14 @@ static int geni_i2c_clk_map_idx(struct geni_i2c_dev *gi2c)
 	return -EINVAL;
 }
 
-static int qcom_geni_i2c_conf(struct geni_se *se, unsigned long freq)
+static int qcom_geni_i2c_conf(struct geni_se *se)
 {
 	struct geni_i2c_dev *gi2c = dev_get_drvdata(se->dev);
 	const struct geni_i2c_clk_fld *itr = gi2c->clk_fld;
 	u32 val;
 	int ret;
 
-	ret = dev_pm_opp_set_rate(se->dev, gi2c->src_freq);
+	ret = geni_se_set_rate(&gi2c->se, gi2c->src_freq);
 	if (ret)
 		return ret;
 
@@ -1046,7 +1045,7 @@ static int geni_i2c_xfer(struct i2c_adapter *adap,
 		return ret;
 	}
 
-	ret = gi2c->dev_data->set_rate(&gi2c->se, gi2c->clk_freq_out);
+	ret = qcom_geni_i2c_conf(&gi2c->se);
 	if (ret)
 		goto out_pm;
 
@@ -1288,7 +1287,7 @@ static int geni_i2c_runtime_suspend(struct device *dev)
 		}
 	}
 
-	return dev_pm_opp_set_rate(dev, 0);
+	return geni_se_set_rate(&gi2c->se, 0);
 }
 
 static int geni_i2c_runtime_resume(struct device *dev)
@@ -1303,7 +1302,7 @@ static int geni_i2c_runtime_resume(struct device *dev)
 	}
 
 	if (gi2c->src_freq) {
-		ret = dev_pm_opp_set_rate(dev, gi2c->src_freq);
+		ret = geni_se_set_rate(&gi2c->se, gi2c->src_freq);
 		if (ret)
 			return ret;
 	}
@@ -1349,7 +1348,6 @@ static const struct dev_pm_ops geni_i2c_pm_ops = {
 
 static const struct geni_i2c_desc geni_i2c = {
 	.resources_init = geni_se_resources_init,
-	.set_rate = qcom_geni_i2c_conf,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,
 };
@@ -1358,14 +1356,12 @@ static const struct geni_i2c_desc i2c_master_hub = {
 	.no_dma_support = true,
 	.tx_fifo_depth = 16,
 	.resources_init = geni_se_resources_init,
-	.set_rate = qcom_geni_i2c_conf,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,
 };
 
 static const struct geni_i2c_desc sa8255p_geni_i2c = {
 	.resources_init = geni_se_domain_attach,
-	.set_rate = geni_se_set_perf_opp,
 };
 
 #ifdef CONFIG_ACPI

-- 
2.34.1

