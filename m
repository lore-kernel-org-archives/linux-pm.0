Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011101;
	b=1UZKX84qM6a36Tsrzx0opnHzhSd6svrJnylcVnd9hffmQrBCwuy/RNIF2U9rj6il+X/1
	 6MhDw+0PtUxiI0OE4fLeLAA0agQUDlMcuWVoiEHtjAqpEBUm4pHVCqWWXigZwL6Rsimb/
	 KLzhw1Fp89o7l6rKQ2fZOGBNxZYk9J8AMDFAgWmkm+V/BR8LFOBZrlvZwRRXV4ouvKLIl
	 IlmxOGR1dV4jb+x0FqfAGSrc5hfuL38I7T7+GrhHsZlx+Jymp9sYoXS6wHHRDIxg3E3s9
	 lYthhVS/sVlBdGRwSbOLw/FbUrNA352oYyYHnqIXUFclcnwAPXVYrTxxvev7/nVG7Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011101;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=;
	b=0f+1ju6bOvFAa1WOOzMluMGovzeDrXdIVVKPTXS5hg1SIQD01RVofj49laKi+ipKWQhY
	 3JaNplNPdv9orhMaOps+HgepmEZHpvZizWWUG6AD3TguTgha7qixP7RGfLLTBUqbawIXX
	 K7T1vvC1igR8HNAyhpWCKwByx/SNSh+xO8/z/Mm3RlhtUdcm6DPZENgfZIMqdD8os4pQv
	 GQfdVFZC95qXwOGY1WWbINJJKZDqe+5pQJXBlZYrkYwJd5a/Fb55QZ6FkdcCqsuCPrPCO
	 z7uAmVVa+5RqEPPfW05XmyqN9kV8kW9Nu241/og58KIvQGeglMVpo2snx+Z9izKcxLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZOa7ZRl9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MdrmkeBq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25217606A335
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25217606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZOa7ZRl9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MdrmkeBq
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBHXHDe3190959
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:45:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=; b=ZOa7ZRl93TaDB4a9
	C8wnSnWyoCZftBAaFp7HkajRvN81RRCGyNmDAv68hQcRGmITurVRrAgMnNJo1FXT
	3GTdmXoPixqVblmF1hzdYn25zoWOM6lAIyjWLxeYD8+Z78fkMX29eHUqQjVudT+W
	Pt5cZyS6lodB1kNJnDH5hwi97/TxcNvkRgofERvGOqFiamsn6EIAW2e9GcBONbT4
	ps9RR+cHFLd6hRm3XpLfcz0N6aVK+JmgeAIPDOmDbVlliXQZVA2hp+9FoImgpuAS
	fg7ZMdxJ42Ljb+6SKBcRMI5FyA9fO7tWOEzfj0xQjJK+N5+i7jxgh2OCfpvJtiq9
	63pl5A==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgnp4r1eb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:45:00 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e052d513b9so903386b3a.2
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 09:45:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011100; x=1797615900; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=;
        b=MdrmkeBq7bHd8w8bKY/VVylxN0XvRv3usRAbblkl27kdo3TQGrb4qDQc2MVxFJwtzZ
         iMY5OOCNH9VPqQTlLh72qDkcaBd1hLI/G1cT48FMCbbIIWGrn2kObXTCLOdN2pubZhG6
         OnxfAE4blYYy9heLP4U9XPmEMlA8lFBDd6yVdv4Fv+kXBbCYg4B9oe9i9qkw4HCDOftK
         rvmaz0bPxmt9Er07HC19W//zZheSj7so7P/fLW0jAYhP3NfY7YsjYy1eGqxOU32L06lx
         jgvwmBRcXBR+1zLTMR6yPwKuAwSyoZMULwAS4boN7riU6n7BYPv5N5R1pH1qLosEtaEJ
         2tWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011100; x=1797615900;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=;
        b=1AulWgBqf8HeDQsfRXIFzOB9bG7CNYIxCv+76IZxKCyEt8KqvdtFA1cfspjWeXXmDM
         XiSDi68F/elPa+/XVAckc/Q9QveEAIyfrI+zCEMzA3RGUfSLUaKUqBGkypei5CPNLGkZ
         V8qrEVMUt6lXzTz2Qb+J7vObCFwb8VE8y8NTgspJbIoj3SFhYPmu+om6dPbIezXiCQcm
         I/UtU+YHxOnwAOh53j2StjHS7El/vczq7MQYmF+1Iw8MaY5D+b4PrFpV3FhRbThmLqHS
         GXeEB831NFul6CG4Hnbkh9Ukdem6ciMTofhSaanZ1/qvKY26RjMZsfPrqfT3BvslrPmj
         2S5g==
X-Forwarded-Encrypted: i=1; AL+hErF1lDTmwGfwbX+69Ed4/uLo4nLfOSI2HBlXBaO9qhEo+dyTO4kgjeT3uZEY96JIRwjfXuoiY2MhKQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEXgoNX8nxmCeKLKqP2AGl9wMAO8lnicienmvMNcXYF49cItLvJ
	bRnRe+XMt6ddzHS/Fb/FKZ85UxgEiqNjE6f+EH7QA8bzXZFzG22comjUV1NiRP90GkrwppzkJP3
	Qwu04YQPPgOoJ1CFNTlYy7+7dJa7nkrsB2/5GKzhgVCoLsX3DcoiaKSUNSYtCvQ==
X-Gm-Gg: AZFdTZct6y25S4UWU584/DXpek2PzqBqOBk2EXUQBXxc6NEa/QzvXp8pdU9Jaa20+HZ
	eY2bqsp/ijy7DzN4+Kko3yM80TN38uBvgBzhI2QAPpiQ8rsiKArl8OuVhtOnoGlSshSvCXZc06T
	SNlYjGbEQOGa1J0djesovyksV3P4ZO7TRNH3SckbXDrhiy1DkQwQlilTlz2dsnT9Vk2XPJUh+GG
	g6XViVs8h+opBtvYiMILX2M9HOuxHepnmOWfUXPDIdy0rv/dTilTn8JZSZr7PMFfnR9t2KMs81b
	UUgkmMfjrhrm+3WFMUkQmIykg2jeXBTjQdcrZsa95TM/vFj50Npo/7cGjDkOJsr7NcghYoArf3O
	JyKPhk50bRjK4dafgocRNJLHLAd/SFqDWw5QGXLAlpgwnTL/YENqZcILpO+Txcq/uSap2jethdX
	dnK3fsKJU=
X-Received: by 2002:a05:6a00:1882:b0:8e0:d480:7fe with SMTP id d2e1a72fcca58-8e7c876b04cmr3571900b3a.55.1797011099710;
        Fri, 11 Dec 2026 09:44:59 -0800 (PST)
X-Received: by 2002:a05:6a00:1882:b0:8e0:d480:7fe with SMTP id d2e1a72fcca58-8e7c876b04cmr3571872b3a.55.1797011099111;
        Fri, 11 Dec 2026 09:44:59 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.44.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:44:58 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:31 +0530
Subject: [PATCH v4 3/8] soc: qcom: geni-se: Remove OPP rate reset from
 resource deactivation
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
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-3-7b44d4c13aec@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=1581;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=FGIyERAqsbbRP7iGbIsgkZqrTT9D47Wyo/EcgKvWYMU=;
 b=BELVS9V5ux8x79goFZi6vpTWkvl9EZApXcj23pUY66QGMpB0MgarAek3jrQpiDCPOExlO4u68
 vXnMHLprKgpDIZ919YAf6SBhKcHz65efD0WCPEbRurtzj01bd63YWSA
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-GUID: 6Pj_Nx947XLMn0Ejhjq33cX-N7a5TaB7
X-Authority-Analysis: v=2.4 cv=borZl0ai c=1 sm=1 tr=0 ts=6b1c369c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=dehDsB7WAhqrwfXEkZwA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2OSBTYWx0ZWRfX+axQ/S1IXs5h
 OeWRb5tBNMwD2iOJcfMOwneLikvtdOO6eFrpBa7Il6EoUiE327trf4QXztCJork1QrbI1cByEXM
 2h6lKEAvS2ChrYRz9YIjuKJprpwLyAg=
X-Proofpoint-ORIG-GUID: 6Pj_Nx947XLMn0Ejhjq33cX-N7a5TaB7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2OSBTYWx0ZWRfX4Xm+X6jYRkPO
 Syn5qNBexA14P5rBLGdf6x573tAfUt6cWbiHWVxe9TiBYr/xzXWSemXIIXlAEKfeRjNhMeLZM2i
 AOP5qHZPtIXxsYqMy0ALUQ5ub8n1RjhIG0VWbxlhuLvJV5b/eO++RHfggBNMOnw7IlsZeUc43mE
 swN85fw1HSwsTWl+eYaXd4Bnr8OTM52j+fCSZ5f0EugubB0V3ekPjlBPR43DimxCiMJIRnwTdcg
 7jh1fArPJ4M8mZ4MxIai0UesmBsGY4Cfb/JiWVHgHcBnpyuIae5CarYa+dONsGxkMO1Zoz0LQp5
 TbbzsOIMzVAv/9TW09FME4zIFjq+HAbhwpqFZYWAAVCUAii4PZrX3Cii3MWd3uFkHTZcXz1bQDQ
 A3+NzksfH3PodYk5MGhogbtki2GfFS9rXX6yspO70HiBf6dcxtEoIUzijHpw8qprj64DDTl2xSB
 rQyYbRitO0uMiwK7nSA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0
 priorityscore=1501 phishscore=0 suspectscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110069

Remove the dev_pm_opp_set_rate(se->dev, 0) call from
geni_se_resources_deactivate().

OPP resource management should be controlled by the consumer driver.
Additionally, clocks are already disabled by geni_se_clks_off(), making
the OPP rate reset unnecessary during resource deactivation.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom-geni-se.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni-se.c
index b9f6183b68fc..31b525ea8f7b 100644
--- a/drivers/soc/qcom/qcom-geni-se.c
+++ b/drivers/soc/qcom/qcom-geni-se.c
@@ -1056,8 +1056,8 @@ EXPORT_SYMBOL_GPL(geni_icc_disable);
  * geni_se_resources_deactivate() - Deactivate GENI SE device resources
  * @se: Pointer to the geni_se structure
  *
- * Deactivates device resources for power saving: OPP rate to 0, pin control
- * to sleep state, turns off clocks, and disables interconnect. Skips ACPI devices.
+ * Deactivates device resources for power saving: pin control to sleep
+ * state, turns off clocks, and disables interconnect. Skips ACPI devices.
  *
  * Return: 0 on success, negative error code on failure
  */
@@ -1068,9 +1068,6 @@ int geni_se_resources_deactivate(struct geni_se *se)
 	if (has_acpi_companion(se->dev))
 		return 0;
 
-	if (se->has_opp)
-		dev_pm_opp_set_rate(se->dev, 0);
-
 	ret = pinctrl_pm_select_sleep_state(se->dev);
 	if (ret)
 		return ret;

-- 
2.34.1

