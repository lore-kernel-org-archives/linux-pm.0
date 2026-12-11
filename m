Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011115;
	b=w3wLvg8qkViAZenJiPpLYxLI4NXijzbS0d0FQtR7y1g/r328Q/hLMOSdvdTzY7Wljifb
	 MO3b59UUiNumu03Bikl7RX5+cb/G9t1+x0E8FQpNL97zhlbfnP/kPxB0+ixqeXJyDswka
	 IvoaO7BOrczJaJZVMl+MEveYe5RXq49YJcbQL4UMs+n1i3bBtY8WSM1vT3whlALJSPAPr
	 XDXGRgXH5mCrF2EhjvV5O+yjYhP4gwTOvtq85VsmQIpHiwTvI9t9f77qSn7QgB2RhtHE9
	 U308I0wGJiw5lc6qaOfIbEQvj29eG0y3bGIeb1ivW1nb4/KEMGcsO0OBlEI7su4Yk1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011115;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Shut1tF73MqongtA7SKUprYaiuBAiVktangeCDd3srY=;
	b=AhXxzfymeKECAQJW0EYIJMf0Yt/y/6zD8856u/lzLQau426XhaKGKm1ezg18eY02MzVm
	 MAqbf95z/iHAqIqH5xpkCdOCT8cQBNo+bt0MnLbNUPIuXqCA3I6slyM296qBOGuguT0cV
	 3+87Vxap/TX/bM2fTJ5As+CbECv1tFR7D9Ou/XsMpElux+NwvF/iZNRQSZyHNCwDW/jz+
	 xkCJJY5fgBwxTStWrewLjbu85nZgveAZMfV+IDYKwuo6+9Gb2YaMFy193CdOcg9apfjRF
	 Th/qoW67N96tHDFQPqiFwldlFI3ZQKwoyoJDztbvIS6ZEa9n0YANuIX01luccAt9Rxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HuycsI8P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=keVwJ675;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D18860A2617
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D18860A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HuycsI8P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=keVwJ675
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuBb6787114
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:45:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Shut1tF73MqongtA7SKUprYaiuBAiVktangeCDd3srY=; b=HuycsI8Pf3xBWJxH
	ha+CNtBGs+U8FX7wEqFYpe+AMRWxgqTNBw8HjcqlPw0J5ONpKQ2auhHdpiuVj/0O
	T60p6Mxib1/Rj5bSUTTwLGt8jbzjdFLI7UqkV5k3BaEqrXZJdfZx3e7nIgNSgNqm
	yyVn8vZt8nBb1V3YOEic4/O6KPiZmCAwF6y/4Rf3naRnnl0nHEZGLv/xlyo9vjBw
	4xx9G1QwHIiukn5gLdObcYHkILosXzK9lN0Ss5GggSkDR/tespz4rhiD2mNo5Tfh
	K9xXcVZqWpjGkKtIJtnC2hkq72TgGd1v22TZb+jmKrGMb/vVWfgGzfGpR0668hGT
	ZHgOsA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv2mvy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:45:12 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso1435910b3a.3
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 09:45:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011112; x=1797615912; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Shut1tF73MqongtA7SKUprYaiuBAiVktangeCDd3srY=;
        b=keVwJ675sdeKi5/25UDr1FzZ+Nt4+UdjLSVfcIEqFPzX7NysHs3y6+vq85f0FJ+PX4
         duco8mON368Uu20SHDwUQ0gczHW/fbq4UJzv5RGT6rYN38r/j8DKYH4lK1ip5MgQdERC
         FnPyhFn0ZMGWLp0Bs2CZRUBoQh/RQLBG9TFNoqIMzptvA46EXZR0l/0pSTI+CnBs0dIk
         /ewtf8q6396WzjGtNQFGpsQRMwTyRslhVTqXQAJ/VSKVqeBi+h0pXxqfJwbCcoh9L//g
         2+9U0Z2uKMAdaRPqNB9sLT7VpdQm0ftwLh1H1Tgq46e5jpHXY0Eav4oFx5CIaqFbaxbw
         qOSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011112; x=1797615912;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Shut1tF73MqongtA7SKUprYaiuBAiVktangeCDd3srY=;
        b=xk8MIrc5kld5vn0BQQKZ9VF0OuAbuw6I2FiSeaEQ6LospgMIFrUkF1XIG5A6zDMOyH
         6j3Sc4dSGp/gDsEhY+u6dl2N7JWmWFBUYv8VpPVFHSLhtK532QOl2ZoaroZHe7TZmn55
         rg5pPIh0HT0X6EVjorFX9hX1nt+0GbvfKApJk3ph5GPNUZoN/nX7XFa07B45IS2WxWHC
         MZeIYt8w5yvobG8uIErKrkcIXm0cThYJeEs6MkDfygSSwibimWezhDCIsttq138jlRtT
         wqPfF2ZDyY5mecHT45JHoYXuApkjY072kMux9fSQEqoZBk7Cw5DgL8/7d8+l4lbMANs0
         7AGw==
X-Forwarded-Encrypted: i=1; AL+hErGIYhCol+yQjAhK/f+jcN11DOlVjXAJSIOqcko+NAEO77McTGx+xF84c1fRznoybIVnTjH10dLEqg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGCDcY6JNr+AHVxJJAATAYoTED/3vRMpEn4Tt4VMhAtFyWOiVER
	E3pj33vt6b+a9vnduzb0gitf5t8F6M3OXC+TzolzFfRL4qGV9i2ROcWiGktl39j0QRNDdpZ4zDP
	z0Hp1AEykEax/R7h86T2hr9LyKXFA/CFmJwR70peNBFY81S53HJKDG1m1/H0houNCNg2rSw==
X-Gm-Gg: AZFdTZfefNFyJ884WZRzHnRT28B6yvgAchisu8YSsT+/QywVWl3N+4cVGBzNrJpQ1DE
	VOoQFj07qj8MoDLeShnpRD9AboYFx1pJB6V5fknUCEKE1spvSI+f57NCXSdxOzwkFIff8x/ArmU
	RdDDjvt1Znm7Isi55Qa6Y2w9eeSKmZ30nSjfV20JquU1e8ZiSO7xDl3ws8CJbsijmlhUioorQ2r
	6Lgec7XAw2D8s5QJOTdzFJvbWcmBKu4jvWaxqxPHWCv6S82jHdOBh4G+yrWGghiMVj9RsAetnhD
	6njVjITeXQatj5HGUY3KP+R+HXiaJoRd2pNdV2J7NXpqZUM8W6bBzrpi55RznwnoxZbWqgk1h4y
	uvwxGMttBlTycmoLYCVFSC7kdYmOCru/3UE+xIIbtfTfNDOShZR9WsDYJmgl3HCQvdRcyUhzWx4
	UQBMW3B/E=
X-Received: by 2002:a05:6a00:39a3:b0:8e0:5ce4:8088 with SMTP id d2e1a72fcca58-8e7c469c2a3mr3456140b3a.6.1797011112105;
        Fri, 11 Dec 2026 09:45:12 -0800 (PST)
X-Received: by 2002:a05:6a00:39a3:b0:8e0:5ce4:8088 with SMTP id d2e1a72fcca58-8e7c469c2a3mr3456118b3a.6.1797011111548;
        Fri, 11 Dec 2026 09:45:11 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.45.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:45:11 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:33 +0530
Subject: [PATCH v4 5/8] spi: qcom-geni: Use geni_se_set_rate() for setting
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
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-5-7b44d4c13aec@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=3817;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=JpKjngGfYUvqJpPghdrgR9KC884PF1opbL6Kf96wPf0=;
 b=Y2QX4GofCBwXBdDa8US+twDlc5yOgKH+foIv6QDi9F9X60hNqgtROKNoqpw4+y+9u6OAJLKL1
 fjDsDnenriwD4awN7XkQjkmTs3tTVwMvqXL41VwJrbTHJJx2iiXlYER
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-GUID: y9jVqNSoY4hbWaI8yNXx8kO1D2TP43Jr
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c36a8 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=V8jFpX-JU2fdHFI84kkA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfXzfzptZPT5awK
 aokn/YIOAePdGGDvgm08XzCRYg+B4jQM3l5cgEZ4DN+w+3wZBg4bmgNBhjkNBBOZMs7WySC0FFy
 u7LiQGk0c9nv+eyWOtc5bSHkR/m4QHWjKHe3+eyNjWiEvqs9CBGwiiwYvj+5d0pNtKpjRNMYRhc
 df7EirN64cM1TR98Tm2N1I+jwfOBkL6XYPNlokGHFt9bjzrk9urAuWaOF3C92XYfVLMKaUt4PYl
 XRhuEv71M63WyB246HnOBvPGRHrsVZAqFJNTYe/SgmOIjEiLBQLwEu/JKA5HozfCHlv7DppwdQa
 QCt6xtSCwMQ/0s/lKFVA2FFUvr1LJkncWsD1/Rr+iroUSINPgWTntddvl2fhdfbmF67C4F769T6
 V0wZNWyXCSD/7bwywyDYJqnE0q4k5Aezl1t2qdWcu5MU0kP+eRBDwbOv8NRPmxXV1A1KYxt+JWH
 vNozhf9wE/4BP8qYeBg==
X-Proofpoint-ORIG-GUID: y9jVqNSoY4hbWaI8yNXx8kO1D2TP43Jr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX8Z28gnAT0W0O
 LZ1x6/xynEyAfb3QVU4ezBqhXtk3Tu4UhUmCKmobq56jbXnmTRzi62bSS+mzqw1SaDxspsqSlrH
 teVYDakHp+fUYBZOx72K7MbqvNg36Ao=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110070

On the SA8255P platform there is no Linux clock handler for the SE
source clock, so the driver has no way to look up the source clock
index and divider needed to fill the GSI CONFIG0 TRE for a requested
transfer frequency. To work around this, firmware instead exposes the
SE HW supported source clock frequencies as OPPs on the perf domain
device.

geni_se_domain_attach() now populates clk_perf_tbl from
the performance-domain OPP table, allowing firmware-managed
platforms to use geni_se_clk_freq_match().

Use geni_se_set_rate() instead of dev_pm_opp_set_rate()
so clock programming is handled centrally by the GENI core,
independent of the underlying clock-control mechanism.

Acked-by: Mark Brown <broonie@kernel.org>
Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/spi/spi-geni-qcom.c | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/drivers/spi/spi-geni-qcom.c b/drivers/spi/spi-geni-qcom.c
index 6dcaa31b3304..66885cfc6e27 100644
--- a/drivers/spi/spi-geni-qcom.c
+++ b/drivers/spi/spi-geni-qcom.c
@@ -17,7 +17,6 @@
 #include <linux/module.h>
 #include <linux/panic_notifier.h>
 #include <linux/platform_device.h>
-#include <linux/pm_opp.h>
 #include <linux/pm_runtime.h>
 #include <linux/property.h>
 #include <linux/soc/qcom/geni-se.h>
@@ -84,7 +83,6 @@
 
 struct geni_spi_desc {
 	int (*resources_init)(struct geni_se *se);
-	int (*set_rate)(struct geni_se *se, unsigned long clk_freq);
 	int (*power_on)(struct geni_se *se);
 	int (*power_off)(struct geni_se *se);
 };
@@ -154,9 +152,9 @@ static int get_spi_clk_cfg(unsigned int speed_hz,
 
 	dev_dbg(mas->dev, "req %u=>%u sclk %lu, idx %d, div %d\n", speed_hz,
 				actual_hz, sclk_freq, *clk_idx, *clk_div);
-	ret = dev_pm_opp_set_rate(mas->dev, sclk_freq);
+	ret = geni_se_set_rate(&mas->se, sclk_freq);
 	if (ret)
-		dev_err(mas->dev, "dev_pm_opp_set_rate failed %d\n", ret);
+		dev_err(mas->dev, "geni_se_set_rate failed %d\n", ret);
 	else
 		mas->cur_sclk_hz = sclk_freq;
 
@@ -836,7 +834,7 @@ static int setup_se_xfer(struct spi_transfer *xfer,
 	}
 
 	/* Speed and bits per word can be overridden per transfer */
-	ret = mas->dev_data->set_rate(&mas->se, xfer->speed_hz);
+	ret = geni_spi_set_clock_and_bw(&mas->se, xfer->speed_hz);
 	if (ret)
 		return ret;
 
@@ -1234,9 +1232,14 @@ static int spi_geni_runtime_suspend(struct device *dev)
 {
 	struct spi_controller *spi = dev_get_drvdata(dev);
 	struct spi_geni_master *mas = spi_controller_get_devdata(spi);
+	int ret;
+
+	ret = mas->dev_data->power_off ?
+	      mas->dev_data->power_off(&mas->se) : 0;
+	if (ret)
+		return ret;
 
-	return mas->dev_data->power_off ?
-	       mas->dev_data->power_off(&mas->se) : 0;
+	return geni_se_set_rate(&mas->se, 0);
 }
 
 static int spi_geni_runtime_resume(struct device *dev)
@@ -1251,10 +1254,7 @@ static int spi_geni_runtime_resume(struct device *dev)
 			return ret;
 	}
 
-	if (mas->se.has_opp)
-		return dev_pm_opp_set_rate(mas->dev, mas->cur_sclk_hz);
-
-	return 0;
+	return geni_se_set_rate(&mas->se, mas->cur_sclk_hz);
 }
 
 static int spi_geni_suspend(struct device *dev)
@@ -1296,14 +1296,12 @@ static const struct dev_pm_ops spi_geni_pm_ops = {
 
 static const struct geni_spi_desc geni_spi = {
 	.resources_init = geni_se_resources_init,
-	.set_rate = geni_spi_set_clock_and_bw,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,
 };
 
 static const struct geni_spi_desc sa8255p_geni_spi = {
 	.resources_init = geni_se_domain_attach,
-	.set_rate = geni_se_set_perf_opp,
 };
 
 static const struct of_device_id spi_geni_dt_match[] = {

-- 
2.34.1

