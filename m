Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011096;
	b=ADrihFFESs80ujQom3+GVkLiVbrQKBVSDq50jG5YRUfF6ytVRwNHJz4dU1j+nHRmtPua
	 wS5uGbfzG/lLCZK/u+61OqtEbQUQnw+9a+eYFRpGxV4XhRjZaPnSx1Q/3o1SNG3UrWRYR
	 SnXI5IMVKMJjnq4m8diO94+kNmRFMPFMJQBg8jwM8oJ9WhpZNnDuNZNSXwgY1utNUTa3f
	 zT36TJb1gQI7mRG/9jlEjAM8bWis06p+dTaAYUJ0uhg3FwZC/0o0GdZlrZMf+NQPOcHGr
	 8AovlbEvkz9jMiP/m14y6h+LsyTG5XRcFCicNrMdOgUGmeKviEEW6gN8rTM/sNHvn0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011096;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qj508SrFGz6aalCRFq8iUGE/8GRQ7Q8sjhWxrWlFoO0=;
	b=KDUkFyLBf8mgcbUc9uuHFA2TJJ0K/4ocm3YdqyYNGHQfP76DcN7DhduKEEkEd1UljRil
	 Ed/Awn45BTfDXi7GrRSELoKfPhS8064ybI5j78zi4+ZhjqCXMGe71Bz8fffzKFbkAAfF+
	 MjVv+LRzgjJqodQdy0w6b2rGAhTfzpi6NjutygjyoUbTNmGpbt6/gj4Bh7/DErEekOfiF
	 m+viivcWFzFO+du5iWk8Kabbc3C3sVrsoFuoBX7z1rE9zvwEY7inncMXDVUu1kQBR5Kx9
	 swBcAS0TG3lnxY9FsUEldoplcNVAa+0+K2QbS7ctxbKhd6/XW9AFxUIByf7bDvpgehg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="I/Rfv/BV";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NJrif9O7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32602606A31D
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32602606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I/Rfv/BV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NJrif9O7
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4I1v4071286
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:44:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qj508SrFGz6aalCRFq8iUGE/8GRQ7Q8sjhWxrWlFoO0=; b=I/Rfv/BVpQqKnbXO
	1cJiDbWopBy4FO+Q/4fxLRC3fb2JdoR4tGwuAJr9OSKcFfcFjH/beNr+Nym1ZWkd
	T6SukpR3Sow9hsK45mZ9EKDCRN1oOCPcg9yI3wQeSR0R0JeTWRxqhWHrsnknGR/4
	LqMXTN0D6Bcp5aUmd1P9ooOV0mvrXBkP9D2uzj1VCvSby1cvIzW//J/Buv/zVAqO
	Ye4w5WEnkbh6zES2eLLLnJiBdR96NlNjG3eYGAGc7BjZle2CH8BXtkBcqJcU/fr0
	nqYYqe2SVCYJ7/NT4v9sAO40SbQ1HUFzbQVkJ2VZxGEMjz0ztWAyyUAk+w+lEAp7
	r9hX7g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8h05v8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:44:55 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso1134642a91.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 09:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011094; x=1797615894; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qj508SrFGz6aalCRFq8iUGE/8GRQ7Q8sjhWxrWlFoO0=;
        b=NJrif9O7xXGk7ZYnEU4xeSuIWl0GV3Mf3l0f/A5HU70N6GollGswQRh8+7P8j8KcG7
         35Jzt+IzweguMDf0tAsLIsHYu8RaFeGyXXPeJEDK+HwTLn6+PDRuFXC22gZl2ghDI7IR
         xUI8B4JcDzTqMKeMZKr1XNfaEHeFtgzbyaAj5nJNOub6T96q87a4N1YksOoHVt16i7q+
         QHQo0ZEoyjd42pYag0CTKirYvz+dOYcxjatyCAaXGgfeFhGU/UJ2zSge0F1oAJqYCyG3
         llkvl1opWXqGq/JdYJDYvZvLkR9GHJed6Q3VRaO+IRhayRtQonYBIHsL978b6x8CxBiz
         jqow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011094; x=1797615894;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qj508SrFGz6aalCRFq8iUGE/8GRQ7Q8sjhWxrWlFoO0=;
        b=UACo7zamcN6cDIPQFYv9Obq6Nnj2fxsS3WuEcG+YWcOX8kfIbx/EMyLtr9w9veO37q
         CTlwaRbB4snfJ+JbX4H/sZ8/0Hb86PADdHYDg8uFuiRGKKuWp35nZMN5QWev8l9H4Pxr
         x61jOj4Flwr7+Uf7KG/9w3PTcfO9bFcwiYe/XNT5zspybeR647nY8iYpkprll2icR+f/
         i5hQ26t69yaHbS2KQWKfUzIlfYNGtfvU4R+bZh9VAHlEf65rJrFjG30gxsPXRlYO22n/
         Z8qWTaYQYEBhTX9QO6epatWPuq4EiX+CoGJW43nxxDtJ/qcnvDGIZcwCCT7y2/+kjdSC
         eZ0g==
X-Forwarded-Encrypted: i=1; AL+hErHSbYip7ghWDnMdnU0Q+Ug+LwVV18YQMToPdsv/Itjf+UOGcHrsKEbGYPIrtA1lDKB2qlcVyVeXew==@vger.kernel.org
X-Gm-Message-State: AB4q+uGjpTaxi6nnuxtuJXroscrxhI8wypEBxx+Y4/hOwuHAqnuUeJpe
	IGOMhEVW1MDHW0edOX42g8wyBbUy4SujSjoC8lYKa/9azNQH/vrBF2dD9/bMAJJ6hP5hLgu9iC9
	bEEABMImZS6GQVTQkmd34fD4LbtY90TkNXLINDre9+llzYUn77ihfmiWKRviQJQ==
X-Gm-Gg: AZFdTZeqf6spZNmbqkSemV9qqu+f/busGJuj8rZpPSp9t8xrgCsPmo5UwFEGCB1URIH
	fqt40QnzXjrtxmyRyU6kfIbgtI15Nx2Wbe+70ow3c2iO0RrszejMG1XA4QmORDZj7esvLy03zWg
	YOrxpk+tp5i0rmgImKzanTkxNNHZx/xBhpoRr8WoB4emNs/ljeGzTLoRouBXR67LiWP/oJZVoWA
	MAeMq5QSjkxujuM1DOp3t3ChZ7b2bihsEsNlaXylciDS2tqZWCmWxY1BzGA4/gdFn1GLF0m+YJY
	4MulnFuEFiiu5Xbhw74fnopSghcERR6DPxmyvvwwKf68PxxshdhNXPqzg+3toYgTUnAN1487+7V
	FzHz56+KsNZd73r1oVhCzuLCTM74SHN7vKlKZnn12MVz4gts8FGKCI3VtLldyI6o6zB1/Y1JYDC
	Ayox4Zeos=
X-Received: by 2002:a17:90b:48c6:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b8ba87ecd0mr2661842a91.63.1797011093664;
        Fri, 11 Dec 2026 09:44:53 -0800 (PST)
X-Received: by 2002:a17:90b:48c6:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b8ba87ecd0mr2661793a91.63.1797011092865;
        Fri, 11 Dec 2026 09:44:52 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:44:52 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:30 +0530
Subject: [PATCH v4 2/8] soc: qcom: geni-se: Add helper to set SE clock rate
 via OPP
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
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-2-7b44d4c13aec@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=2852;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=Q87ZR/zZF3rAXmu4RWaNE2QzKbYnG7j31baL3O+cmdM=;
 b=HefKnn6CGOLVoigVOupk9rORWIrMfb7WSTjaArdTNtLXHoPkFxxMNWm4zgdT2WULJtnQmJU7p
 20dZdObJxWhC9OaLsmqBBjXHNkZrVApUsVmfas7W3jJJBKstkUaBosM
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX3Eyk8suPSoFc
 1OSNhx7PGe6XV6eIcrM+zvHRF7hF36LIxPCPLxd0+A6qf+huz946BfNqRsxdtTntYXCVjS0V0Am
 ghFf3RRrZkjr/LUVRkCz6NVERpvi6dU=
X-Authority-Analysis: v=2.4 cv=JfUpPkKV c=1 sm=1 tr=0 ts=6b1c3697 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=590DCAjQX6RtSPayVpcA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX0WevasKm2W2b
 5kYRXOi6khybnXd9xfkGdVROSf+Bbxa+FuUSp13bz2gAe/EKcHUSdFiudXTHR9wo2ZLpKcdQQ1b
 40Itn8GqhgxyfDG9vpLcuRSIftwvOeW5et4UVL2DDNJ/wqw2SpSa33gODByMSSj/f9Wq9FGaCK7
 /+I/npKwnzw7IDzf2s0eQRfrRsOUj79nogyPp3TBr8JBh8JXmqya3QZaN6gTsODFSIAhXM4Mqsh
 uRHeGSPX7aK+ZKc5FwPACPEACyXyRelHHNO1owDw2VwSRG3OpKC1d/ZI+0M0AB+Fms64V7jLKjn
 yKG6cVVRgIuvW5CJiB4ItSU98/cNuquu/0FY8+ZLk49dTPwwTomocuKz2U34/rn3S8EgRwqr5vm
 32owKwN+DaYlaxq0un6J7ZGifA1XxouMieEUcLX5N76r5tGOF02jsscXamiErqUnm/1L6/6uJPJ
 B8g5TGIQ6ZE8XP5LV+w==
X-Proofpoint-ORIG-GUID: 8eFe2keGf76PsNhDm8uvo_CiwhGouXIx
X-Proofpoint-GUID: 8eFe2keGf76PsNhDm8uvo_CiwhGouXIx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 suspectscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070

GENI protocol drivers need a common way to scale the SE source clock
through the OPP framework. However, the device that owns the OPP table
differs depending on how the SE resources are managed. For Linux clock
managed platforms, the OPP table is associated with the SE device,
whereas on firmware-managed platforms it is associated with the
performance power-domain device. This requires protocol drivers to be
aware of the underlying resource management model when requesting
frequency changes.

Introduce geni_se_set_rate(), a common helper that abstracts this
difference and applies the requested frequency through the appropriate
device. The helper automatically selects the performance-domain device
when power domains are attached and falls back to the SE device
otherwise.

Acked-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom-geni-se.c  | 22 ++++++++++++++++++++++
 include/linux/soc/qcom/geni-se.h |  2 ++
 2 files changed, 24 insertions(+)

diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni-se.c
index 06d4e8e56ecb..b9f6183b68fc 100644
--- a/drivers/soc/qcom/qcom-geni-se.c
+++ b/drivers/soc/qcom/qcom-geni-se.c
@@ -1166,6 +1166,28 @@ int geni_se_set_perf_opp(struct geni_se *se, unsigned long clk_freq)
 }
 EXPORT_SYMBOL_GPL(geni_se_set_perf_opp);
 
+/**
+ * geni_se_set_rate() - Set the SE source clock rate via the OPP framework.
+ * @se: Pointer to the struct geni_se instance.
+ * @freq: The source clock frequency to set.
+ *
+ * Applies the given frequency through dev_pm_opp_set_rate(), targeting the
+ * perf domain device when the SE has power domains attached (firmware
+ * managed path), or se->dev otherwise (Linux clock managed path).
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int geni_se_set_rate(struct geni_se *se, unsigned long freq)
+{
+	struct device *perf_dev = se->dev;
+
+	if (se->pd_list)
+		perf_dev = se->pd_list->pd_devs[DOMAIN_IDX_PERF];
+
+	return dev_pm_opp_set_rate(perf_dev, freq);
+}
+EXPORT_SYMBOL_GPL(geni_se_set_rate);
+
 /**
  * geni_se_domain_attach() - Attach power domains to a GENI SE device.
  * @se: Pointer to the geni_se structure representing the GENI SE device.
diff --git a/include/linux/soc/qcom/geni-se.h b/include/linux/soc/qcom/geni-se.h
index e18e1edd9408..f836cb064093 100644
--- a/include/linux/soc/qcom/geni-se.h
+++ b/include/linux/soc/qcom/geni-se.h
@@ -604,5 +604,7 @@ int geni_se_domain_attach(struct geni_se *se);
 int geni_se_set_perf_level(struct geni_se *se, unsigned long level);
 
 int geni_se_set_perf_opp(struct geni_se *se, unsigned long clk_freq);
+
+int geni_se_set_rate(struct geni_se *se, unsigned long freq);
 #endif
 #endif

-- 
2.34.1

