Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011127;
	b=YgUE8aagSYxM09vGjHH/fB2Nz0uSAt143+5Euj/RAYO+X0FDjC1CNBkXQ5JTxYYLEEg+
	 uvhxCQlegeogVotTet4+NtOm8igpJrt4J4cDlo2/pFfJAbSLFP8/YSe52GZ3jENGHhcc0
	 sUm+cNoX1oxgo2fBkJWHf4AJjebQ0ThdLI5SVNGw/CTRXzLDXUvOOIv1eCHeSFGSol+Fn
	 Yu3QWyWsFxSc5Kvuz/XhwUst9XK2sAUD38Wbksaoh1y3hkiK4S6kkWFPHog7rLVnxCoTL
	 DxvTCibl0qhVpWOuq+DuAEa4iebxuDBit5eLGeyVLXr4Y1IGXTlWsQ1jbmVZL7hU2dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011127;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GYMhoFh9DJlTZT9mFkkIoTQhiS1Wy4NuljAl9lskBCc=;
	b=hYPDhemdwLQGY0DDvY0swnPoE1lUj/Onm8bdRQ/BVZpznBZEAkOSLiKDzxNy2fLjaGAL
	 j8QsxJ+G4uEGGVwAgV8T9lvUnPTcStCoMN9Z1a0MgeCtEujnQkv8OntO38jusx5qw9uOJ
	 8ybHvZdo8UTwXQxE0oeJryqDCJ4LMKt1kBK6tRAWeUwLHUcgbr+tRm/cwxUvdU+6x/lV0
	 yngvW9NYHCSEDxrBH7xg9KrkATMtl6FR7RaCWvdTmqtWCXZ45qL625XckMtEm4yEnfmNr
	 Qz7vjOkcFmmu6DL8kPP8DPGx4Be94Qf3jg4Q00jZASh7vI19BhsM1gbkwBQtnJ5IMfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ooDWwqyC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dYez+yQt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC76606A338
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:45:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC76606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ooDWwqyC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dYez+yQt
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4Sok2013817
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:45:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GYMhoFh9DJlTZT9mFkkIoTQhiS1Wy4NuljAl9lskBCc=; b=ooDWwqyC5zh2ox0d
	PsZWhcDyxCzDMyqUaTJJZlEz4/VQJWMbBlfpByo+l6aro0ehN4xJ4gIrUtiMtvmw
	iErNsuTQq5w0ic9zNg1wDDCFfbs9Xy6uO5x266VbwT3jPp5AgfWKAnH1aJFNIfeG
	OrOG46bx6ZtVSGCHbwk16sll1X5QqFlgAOBBz0Dvwp+ks6uUk+QfiVIvSsUkCb7p
	WVUbxPVegSZaLjYdQZDLYUA/0s3mZAQzhV93bijib7qYZ69j3VfTc9MHw5DFfqjx
	JiE0ZeAw4JXgEC5/lQOtVScU+7VO05z4aqUTAUXURxeOUNmv18EBRsJ+2hRgvnJx
	IiwozA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8nr67s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:45:25 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so1591672b3a.2
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 09:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011125; x=1797615925; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GYMhoFh9DJlTZT9mFkkIoTQhiS1Wy4NuljAl9lskBCc=;
        b=dYez+yQtGMxp6jsW7sNNeB/ZnYN4weTz068WiUHSLzrd34n7zu7xYZXXFp07EqAxcu
         sgB/wahx/2j2vZiJptQ8n7WwOkvIlX/6PEjh6IEXudAkoJW/sGl/68rVyNFuq5bO3eDu
         RNfIbEWACRoKbVAdVIkiU651+GZNyciPLheVRlg5CKV0g5DwAri7bjeVprN7KrJrdFFL
         vr/vSzH/IM0BwG7zion0MhtLn2/Ny0Yl93Xr/3aKBiAd+QdH6CDa5zCghAOXLS1AmmWo
         cIfcnDoT2llEH6JCTBJl2A3TUmC4QxuXgfHGnvWHZ19QpZ+ekkIh1tqy/sUuoZDJQADB
         opbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011125; x=1797615925;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GYMhoFh9DJlTZT9mFkkIoTQhiS1Wy4NuljAl9lskBCc=;
        b=BKbIJzgsO4qkHJ3NMWSizCAOgkQciAs0xteulXvq9MCjpVRVa6R5gELt/FTmmrRQ/Y
         SefObAUWDmgXtwm4kvuPPLEMzz+FvM0gMYEzTNALB4XMx1UMI5ftvxQ9frrIJ1OkbMYs
         G3f/uWrktdDULIJm1tPFcE/91X8Xc+rflFqneuwtImRDQl5jvxYbBcpVd+6l9OjjfBOy
         HrR+tw2MKfHjXR8XQpszrJvZp++voEFQFoVkbkKIycyFgdJOtpHGzJxUQzWOcE7R2oth
         BU64jhSlgkFh2erVwCTxWDcC++DnXtzjWSAShZjJPMz98ddJoqEdnwiIRK9NvD51tXk4
         wOzg==
X-Forwarded-Encrypted: i=1; AL+hErHweuIhU6P1MEmxAVgRmihew0LwVDlUHPhRpkzEiS3/yALtdL0IyPndevPugWUz+DOsaaMPBxgLwg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHRGlwDTQ/fQFY21dfMqj+Q1At2a7wXvrSP1hfaRBkb93k2yX2/
	kY6OFBCg47wjIqxC1vqv+ieK9rMvdh3kRC/PlWaw1TF/t8sD/tfqpYpbeBe9Jan1SEpM288zgPj
	XS3fKaMaFw10+y5uF/X4FLmwvGVGFcp1pJlq+zp2quFJSJVMLrgHMu0TvF6dzMA==
X-Gm-Gg: AZFdTZex31vygZY5PqcirZXU2+/K4olLZ7UhV9a5MgkmGzcz6wKYIJiUYIeYMAqAwkq
	ihuEcLBO7HOVcEAb9C92r4cenEHDatdtNZCJ8zWnEGqPuWQrW55N5nrwOZQ0nvHcKeNLzvKd1KR
	bo5GsGGgpoP28A8hl/Bmr9ZCYT9r7BUt2b7N0EOvSR9tMN3Ds6v1tPKevjEbBfb/iXqKm9kcfhH
	pl9tTUCWx8RVE9JXYF72quIdiMn8EQY5jUsWJ0Q1Nrmf49D30NcH1bZj2ZyamskYzmFRDy49kVT
	CEnTyzm04WtSK//0iYjGusmFoM64wzefAkJa4TPDjQKx4E6Puk+0/7paIQrN0kaadjeElEfzpE8
	iy1UEey4/24TBLYXvVErOoA4xuXZzTYnZ92vWeKEtS0txjkObIsw6czA5fGievG/dV/Pp1BLvge
	L66mMgbx4=
X-Received: by 2002:a05:6a00:1bce:b0:8e2:1e8e:26de with SMTP id d2e1a72fcca58-8e7c1c24401mr3292652b3a.6.1797011124743;
        Fri, 11 Dec 2026 09:45:24 -0800 (PST)
X-Received: by 2002:a05:6a00:1bce:b0:8e2:1e8e:26de with SMTP id d2e1a72fcca58-8e7c1c24401mr3292617b3a.6.1797011123968;
        Fri, 11 Dec 2026 09:45:23 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.45.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:45:23 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:35 +0530
Subject: [PATCH v4 7/8] i2c: qcom-geni: Use common GENI resource
 initialization helper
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
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-7-7b44d4c13aec@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=3039;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=6ZBFUNlWgzCa63TL8+zeT8z4TeFv8X1mTsmZiE6WDnc=;
 b=GQPjTsVTIVv7zP1wRecP/UWndDwUSdssfgv0yCnaysxGtmH3kgAAuCSqOqmE4glDOhuORQRhd
 vJAYI+jOOhKCtiG3I6NRFhqaRPVqD51HtyIWOEmB0XtgS7lCKfBJDdp
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX2qeaOYt2n3yH
 FIMgOWDMEyqtm/I8IoknIEP+kteTH4bG28iBpTbSRn4WiYExOBGm1nFUtpoc/GUwcPi/ziY95jH
 pLHxG9C8irZJHAL729aAh9k/E3P47i0=
X-Authority-Analysis: v=2.4 cv=L5+I0OT8 c=1 sm=1 tr=0 ts=6b1c36b5 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=FF1tyFs_GJ8PAB6o4BcA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: 8YqqWJJZ42sPRGFaLjKX81Wcfj852Mn8
X-Proofpoint-ORIG-GUID: 8YqqWJJZ42sPRGFaLjKX81Wcfj852Mn8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX12UCDy1rjdUU
 oT0wUEpd6aTfCjGIoP67Q+p2UVayx81Z+rz9ukfU8p/HVya0sl/UEt9x5LNAcZ058iTVxfStGMK
 noeH1ahuiwsfNMR+mnEsv51bjEODprxCzUEb4EenAU6C0MuR7QWBWb78TygN+XkX35L5IW2prmP
 3CPJT7rh2phAN1gec4IED7vKmvqarGRlokCHsCPECHaQI48odzKY8LGq0JGtGI3Ja+vV94I1Ksr
 7A2cWyIRj+gOu9gb54sbG1/gaioTvKkzzyu67Cx31Xv37/82Ada3JNL5kgFu+tYtT8avYWGvsOe
 E56EmIU5z08pEVzglkkC1YvjTCMVhlV2RUD4AqQ0sgUZ75pufj8re2Qk0kc09w1EyAGH+OHQ9ZA
 e/Mt5WmB4PsejrwbNBDC3XPPwtsqgP8Xt6S8u5bA4xTtnwsuu4+EMkMnGQUzqKr9TyI8peJPmuh
 6Cm8050j8DAF7jbioIA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070

The driver implements a custom resources_init() callback for clock
frequency validation and bandwidth vote programming. Neither operation is
required for resource initialization itself.

Move clock frequency validation to probe and program the ICC bandwidth vote
from qcom_geni_i2c_conf(), where the bus frequency is configured. This
allows the driver to use geni_se_resources_init() directly and removes the
I2C-specific resource initialization wrapper.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-geni.c | 29 ++++++++++-------------------
 1 file changed, 10 insertions(+), 19 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-geni.c b/drivers/i2c/busses/i2c-qcom-geni.c
index e678507438ef..63a97fac757c 100644
--- a/drivers/i2c/busses/i2c-qcom-geni.c
+++ b/drivers/i2c/busses/i2c-qcom-geni.c
@@ -275,7 +275,9 @@ static int qcom_geni_i2c_conf(struct geni_se *se, unsigned long freq)
 	trace_geni_i2c_bus_setup(gi2c->se.dev, gi2c->clk_freq_out,
 				 itr->clk_div, itr->t_high_cnt,
 				 itr->t_low_cnt, itr->t_cycle_cnt);
-	return 0;
+
+	return geni_icc_set_bw_ab(&gi2c->se, GENI_DEFAULT_BW, GENI_DEFAULT_BW,
+				  Bps_to_icc(gi2c->clk_freq_out));
 }
 
 static void geni_i2c_err_misc(struct geni_i2c_dev *gi2c)
@@ -1171,22 +1173,6 @@ static int geni_i2c_init(struct geni_i2c_dev *gi2c)
 	return ret;
 }
 
-static int geni_i2c_resources_init(struct geni_se *se)
-{
-	struct geni_i2c_dev *gi2c = dev_get_drvdata(se->dev);
-	int ret;
-
-	ret = geni_se_resources_init(&gi2c->se);
-	if (ret)
-		return ret;
-
-	ret = geni_i2c_clk_map_idx(gi2c);
-	if (ret)
-		return ret;
-
-	return geni_icc_set_bw_ab(&gi2c->se, GENI_DEFAULT_BW, GENI_DEFAULT_BW,
-				  Bps_to_icc(gi2c->clk_freq_out));
-}
 
 static int geni_i2c_probe(struct platform_device *pdev)
 {
@@ -1255,6 +1241,11 @@ static int geni_i2c_probe(struct platform_device *pdev)
 	if (ret < 0)
 		return ret;
 
+	ret = geni_i2c_clk_map_idx(gi2c);
+	if (ret)
+		return dev_err_probe(gi2c->se.dev, ret, "Invalid clk frequency %d Hz\n",
+				     gi2c->clk_freq_out);
+
 	ret = i2c_add_adapter(&gi2c->adap);
 	if (ret) {
 		release_gpi_dma(gi2c);
@@ -1357,7 +1348,7 @@ static const struct dev_pm_ops geni_i2c_pm_ops = {
 };
 
 static const struct geni_i2c_desc geni_i2c = {
-	.resources_init = geni_i2c_resources_init,
+	.resources_init = geni_se_resources_init,
 	.set_rate = qcom_geni_i2c_conf,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,
@@ -1366,7 +1357,7 @@ static const struct geni_i2c_desc geni_i2c = {
 static const struct geni_i2c_desc i2c_master_hub = {
 	.no_dma_support = true,
 	.tx_fifo_depth = 16,
-	.resources_init = geni_i2c_resources_init,
+	.resources_init = geni_se_resources_init,
 	.set_rate = qcom_geni_i2c_conf,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,

-- 
2.34.1

