Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705345;
	b=kKlN580Fc2nRw8aJu3eiQK5wpT8VmLM7PNOAAg0XpPtITrQ0zYc6IPPEyrjI/ZhU/aeT
	 MVes1Tpa2fMk8SAeOcjCqLSrfLbBCVT4rmsKXChZ+2QVVYgFcEKTW5ksfWPyOrmgi+LYp
	 93SeN1GLSx7GlayI15J/Nqj+dnYWwGMyWlyLCIguC9GjgtakXpkLOWAzrVt40kRmzK+EH
	 emLJoJsU5e9gVWRb1Ck8VWHxtDsJekZg1AjDRWuNwYrgvfQhaewieUqW730bU5alWgad3
	 Hd3AGEzwoAIv4iMIbd5ugLsdR9r6uOFj5pDyrjbNShBvjib9bKMfKmM82hQwbBF6vgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705345;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hgN9ks5kMalDh+NS8rpRNJvjk1q5kKoqZHuhypK4eKM=;
	b=NkQYY71Qn8yG7sH8gatMvnUfKuUDQbFEMeI7Q7kwGMH1fc6cwWFLRyP70rLEWMUBxMew
	 u+wltfhRQIc3dPgS8NbUyKSpXmeZ1KoqzVbXSG0j4xjSIwuwuKlqU4Q4Yj9wQJyyF/5tc
	 We4Vvd96Au7jA58w6ON61hnFK35CqpVZmcb8lj8Z2cQO7h6E8a3Y36RRxiisYzjOfG0fa
	 qzFYTlIvazY8FZb6rC8H0N6HX/Zrxv4qqMoe0ggazESE76XccOxpKUuuLmazYwO3PgNJ5
	 YVMtlg02feRKOwuyNwI3ZccbTSIdDHprW7aAowRbi9doBr3ILADUJa2JTiid3Hyw2Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YBzjaaOC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CWYS5HEF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2335F606A32F
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 04:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2335F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YBzjaaOC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CWYS5HEF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDU3O3223334
	for <linux-pm@vger.kernel.org>; Tue, 8 Dec 2026 04:49:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hgN9ks5kMalDh+NS8rpRNJvjk1q5kKoqZHuhypK4eKM=; b=YBzjaaOCm6YMhlJF
	GCfQGR2g26HgMkBQ9zEcs+jVZFY4SS2g/AjgSPtI6wWiolz998nH+k2qdJm7T1LQ
	6X3ELi1hpNP6vd3McR25/vyPd9pIOlXGm3vyo0g0gnaGPCUGSXPgK8bDexzXZgdF
	H+ik1R15KueTI5MTDD051M3bO7Ta42BkryiPTw55AvTYV9zYnbDxPJPaPGiGEqED
	KjfkcGlzULeJCP6uERdGCr0V9NT6NbkIOlWkQbfVr/P146f+gFjE/B9JgQzqF/sq
	ztQ+XWXsall8+1xNxqQuylyowqZS1yJdDOYp78CiUp9jrfdQYxmdyQMBg1/MlGCI
	3RElHQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsm75q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 04:49:04 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so8056817eec.1
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 20:49:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796705344; x=1797310144; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hgN9ks5kMalDh+NS8rpRNJvjk1q5kKoqZHuhypK4eKM=;
        b=CWYS5HEFHOErhiTXmRfLbxvF3y7BYLJIopAnJiMohOg/LVyRe1maqO6wwIpqLZiiYR
         93vS4qYXFE8yoMPMIJobUCH5C/RNTgzNH8oQOfl3OAuJotxet/gbWpA6N4dUMt0VcW1I
         4gFKJDx2aidPnQ9ZMTQS4d7mlELgo/m6L1L/ZmIjyI/tRwAL0CgjIw/KgpvyTCkmbVoN
         1jLjmotA8ZzeGxAoB+Gsd6JR/gNN28cniif8dehC56Ew5CpGNnAXLmAQX/vhuwVf8XOb
         Ey24jRf6g7dYPMOhSXE0JLgUvo9vkmGVM54tDJLMFSWsk/PaPhVae/9sxnJGxqiQCMql
         peqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705344; x=1797310144;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hgN9ks5kMalDh+NS8rpRNJvjk1q5kKoqZHuhypK4eKM=;
        b=jqa2yPGHADlNVTeVc0g08NfIviVIDaxDaI4BUK13q0g1T5KvKER2Y+NwTX7XYjYOG/
         dwVBr8x0MknOqNBGoFpFe5G6A+gpu/+2ou/B2rI1gbx/RW2D/ow04/7WB2ikv+4v5MaN
         g77oqufIoKO37qdrJwnBuiqa1XnsU2c9Qx8vGcEFrihSoWnvPosbI1rWZ69p4wWakw/P
         YXpRYOAXvd2bmcVBK7y5YA6E1o3KJcfXJWJxwj/QNPy77vK73/glB7wBGSM9Do0nBs57
         8KrniDSDvOmsbQD16plIDAis8tWoD/7XBoRnU5yTIXRusD7hPVAnQNmBDn5gPLRsgDxw
         QytA==
X-Forwarded-Encrypted: i=1; AL+hErGW2R489Af1J7lHF+WkUnHcHC7xuL1oQ0aXb/UStPtcGjCmm6MiqC4QshVgrmlCHyw59CwifEO6Qg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHawlLGgkWEQlqf+iNoEj5fdxy1uijDc8JWNhBiG4EptYCl5S/K
	mQrZr2TJbgW2YoP1zOTTjC8cPY6C7R/MPVMccvWUv5EPaFX+24GQirf3W7Tn4I6C09K/7fJYpEX
	E/TQe/PiJ2VEvR/bJQZdEqmSLfAGyBzbrIttV+EVh2tv/2WoCbxs7SFZUJ/DhDw==
X-Gm-Gg: AZFdTZdCcoWX7wXE6cCQLBmY4wkIu9J+mUWljhFulGBarJUllsfFJio1GeIfJVaj4Dd
	ixzftENNCTfi/TI2sO8dOJZUJYo3TDVNCt68i8fS3dsWZmDM5qXyaFyEQTmGh9GD/Le2cF9Fit7
	D2TQPxy1lfWVP2x/m//yyQi98u8mAL4J0xq4qapiT9SFHTBnP/g/crGU/RDYKkScnE5/JWzj6jq
	La6QvLULqj+yWS3fTlXYTtnEx+tMpR9OialP8rYG0g9LLyNOd/TkF2mcOezJTWLXxjypO7jH6E/
	k4KBazZjOCWkB4wp90gGOVspr/fCTAPkbLAPsuMXFyrsh/98RZys/g3CmtLlBsJLQ+jpuhD9hkM
	13SEJPl+dnYKETec0LkXOVPvxf3aGsFeB5GxK1Hs4WMYiKl7tSHPVDeWUiYkc7J57l9G/QNx79R
	lWbrLAx6fDSZluk/Xzsg1z9KzpAbZqiMMdRrMNf3yOVw0qxsc7SxQLhNl34cA/Q4UbCBqZxSoA/
	StJXOUM3CWw
X-Received: by 2002:a05:693c:8951:10b0:387:702a:f166 with SMTP id 5a478bee46e88-387702af275mr8002283eec.18.1796705343563;
        Mon, 07 Dec 2026 20:49:03 -0800 (PST)
X-Received: by 2002:a05:693c:8951:10b0:387:702a:f166 with SMTP id 5a478bee46e88-387702af275mr8002258eec.18.1796705342966;
        Mon, 07 Dec 2026 20:49:02 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm49525446eec.8.2026.12.07.20.48.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:49:02 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 10:18:42 +0530
Subject: [PATCH v2 1/2] clk: qcom: gcc-ipq5210: add UNIPHY XPCS reset
 entries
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
Message-Id: <20261208-ipq_clk_changes-v2-1-0af7caf96086@oss.qualcomm.com>
References: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
In-Reply-To: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Varadarajan Narayanan <quic_varada@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Gokul Sriram Palanisamy <quic_gokulsri@quicinc.com>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Kathiravan T <quic_kathirav@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfX49zsN+sE9Y2D
 TdvQRozg4uv2lPbb0dqxZIeLN2TwWq0TUUCDgJI/vsYMx/rDCnMf1T+QIte0EOPdRxwMWDzMlXG
 8WzwduqG3CLXQwR0gyUKtdGCZmEzeoA=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b178c40 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=6Pt1XdrthJ013FYkzXMA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: 5nLYQv3XXM_5sUmLUrRt7wQNO0C2GIX3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfX8O/dEo+En+cn
 YXyISKJ8Zcixgr2TUaJ/kxYP69o9iZUzlXHeKaAwR0oHNcQ3yo2nHfWmENk5FsTD7pTHBIwKCNC
 X5zULgZt2TFN2mTEQVrCMSyCVetMdmGJwRwTm/FNH6eSoKqnoc+YO3+DNhvfyJa0PFrL2CN51Ob
 HLN8YGrPz6bJ0iV0clEaxdJBbTFFF/b0h3cXgRyXPpvSCmREEVmdbdfH1uE0jI4S6O90UxVqMh6
 Wggm+pCui4LCFWQBan4lIP2JIzk5Od4SkK8780F+3wwrW1+tVQJoixCFp3LOddHrvc69jO0PYHg
 AcE59HKp4Qxj5shTuENkTkWoNErgLHGp2WuhZ2bQr56TUPaui8JCopNYzW8lttjLASlMHYVtfkd
 6GxLw4tK2FJ66pkzM8t1nRv9DWzqQvp1llW+cwF14agKO+bfn7ZV3MayqOK2o305CgP8yzpIt0i
 UDZsg4vFDIzJsqegM6A==
X-Proofpoint-GUID: 5nLYQv3XXM_5sUmLUrRt7wQNO0C2GIX3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080018

Add reset entries for the UNIPHY0, UNIPHY1, and UNIPHY2 XPCS blocks.
These resets are required by the NSS block for proper operation.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-ipq5210.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/qcom/gcc-ipq5210.c b/drivers/clk/qcom/gcc-ipq5210.c
index 76adfa8bf2ad..d15bcfff1759 100644
--- a/drivers/clk/qcom/gcc-ipq5210.c
+++ b/drivers/clk/qcom/gcc-ipq5210.c
@@ -2601,6 +2601,9 @@ static const struct qcom_reset_map gcc_ipq5210_resets[] = {
 	[GCC_USB3PHY_0_PHY_BCR] = { 0x2c070 },
 	[GCC_USB_BCR] = { 0x2c000 },
 	[GCC_QDSS_BCR] = { 0x2d000 },
+	[GCC_UNIPHY0_XPCS_ARES] = { 0x17050, 2 },
+	[GCC_UNIPHY1_XPCS_ARES] = { 0x17060, 2 },
+	[GCC_UNIPHY2_XPCS_ARES] = { 0x17070, 2 },
 };
 
 static const struct of_device_id gcc_ipq5210_match_table[] = {

-- 
2.34.1

