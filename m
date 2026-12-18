Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635230;
	b=vqkzDaFnOGgymLReTpJCplqdCS9mCmaI+g9PwpKEp4n7eY/Jk369XTU8mvpD5kPr7mF5
	 JGlBBl+vJRaaGkSbAr/AVMavzunb5nULdBxXdfHvAOQtXqUMMlqwyd4D6+uXu6YvbJSMU
	 ew8adcFqxJZBXqxlgQZlQjGFsc7Ydbu3Skmpa8mptlZoT6KWYrXudXbRaFXpXzH7YICM2
	 hpg8syywCDgLvHUfuo21mrwUSuL5hOwOrtOoOEmcmrXMrb7bY1FkY+HqIk0TLuksxKR01
	 iHj17kess1j7TNulWsjAyet05kM+DV5QlqLw/7o+N2KO836H/WA6vx4PbxxP7oBuvcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635230;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SZDdb2msq5zH75ZYdmK4owbCkyXTkClfeZEaHr1HyXE=;
	b=JEfO2AqZ0bSyuZTSAaeNIIBwO3fmD2I0zDtzyXa84yxKDAvNpIsHkhkHkmkzS1yUrn6M
	 iceNJ6QPbpZEq9ugpxZWCZIFHCufY1qruc5m4XG6lecHiv1meA1PsUsiTomRa7Yefx82U
	 Gea6vgcERd3Qrc0CQ2UYMOmCBvWTR0612ZrDWqVhDPJywFJ471Ml9wQEmIkLdwzm5E1Oj
	 d+zWd8ufCDcMJ9y2HxMfW1EKMZ8JzC5aANJETF3PoYMp9Oy6dtr/eyPYSXwopkQYYmPV/
	 o7x12acFuKdIh/SSZG3HyH2r0imfzKvhGJUtn/GyARQIBDDmlKPVMscHdQOByIhFnqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQJi6DwE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AZ5+Ak9C;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2392606A697
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2392606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQJi6DwE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AZ5+Ak9C
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJR6Fw106560
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SZDdb2msq5zH75ZYdmK4owbCkyXTkClfeZEaHr1HyXE=; b=QQJi6DwEQkAvOJmm
	+fzHVNBgxhCRVn/jkV3Lv2I+YzQTTeeHWEQkGCbLaj63C1xwBMLnVIaLSLzVIj0c
	Cbo+pI1bSHTXxUtdLUsuazoS/xjaIIGiT5kP90nB9GQariLTU8nZNvYxjnDKd8pi
	xYUzpWPtinURmr3AAihPc3SwbyQ7TqAVONz06/VE8RTufVRvKjfmPEQ6UIhshzBd
	AcCTdgAx/sqLB8hvCozbJAaKbCfrVaSGD15bYSXbgjVuw17kJWSoWhvs5TJMZDUj
	HwfZ7e0DcR1wsutuVr9MLtUO55XPFB/c2uYDvYWW8Js66HQIu4mD5Y7HUOfymOPS
	ngqtyg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryjuv2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:07 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94ff1ac3a60so234305285a.0
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635227; x=1798240027; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SZDdb2msq5zH75ZYdmK4owbCkyXTkClfeZEaHr1HyXE=;
        b=AZ5+Ak9C0cmRYZbR+CSlwkc1yF1SOOHXUIIVxze5su17+MVXuytst37slUStHmstk7
         cqp45EQK8FnYXh14UpIRXEAFxtm6f2/0ECutlGO6mI7FUqisRjtDUTYNpZ60N4TDEEDE
         G39h0C6PKYwEBPkkk4QoYc0hMNNI3H/W8p8NQmpIyyNXiegDuGA3Wr70ERItGjhtx0TM
         MB/eJEgFqWgZW4tW+i6nUQ5U119AUYCDFQviaGmj1OFREOsXJlp2cfua0Z6INaNfMz8k
         cOo/xiE/1UMgj8RUbTR5xDXKR2xHCIhfl5DYcodf1dWGa54dZqsc9CsXk8m7/2yKKCuX
         Mg1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635227; x=1798240027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SZDdb2msq5zH75ZYdmK4owbCkyXTkClfeZEaHr1HyXE=;
        b=qD1/3FrDngVdccLGSH7u/BsscP44gndH0Vy1cg5xUowxJX8tmD3bI0JlwgI7yTsT07
         YXbHphk5iopUhsuRvvYUUnhJyGX5cTe+w5ZkR8DBEr1qJVuEqTkhBnurCgBNCGee1zTb
         pxG6ouZ70ZI3+cJMJA63tOS8u1Lqb+OJ+/++4K09pvU/sv1xpOncH33Lqer/jNZtlvA4
         wv7hEeLK2pBPTb0GqmzIQYKY1Bigwj4jNt115xPMNijlS2U4zPRePsgKI5IEgoBQx7Ni
         GbfOSBcVFLCUIkuE7jQoYGJAufPD23ytjgWViIS20CAsAk39vWVoVlSyB16vBmVv7eU1
         sT8g==
X-Forwarded-Encrypted: i=1; AL+hErHxAqvsQagrshj57snn33trO0JLoUukVnyvGE9e1mJiO67fBwYt+1N8+CUwgyjw8jrV1410+yTHEQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFqeKH06dLMdP7p/65pkdn5ZBZinbS3b89H5nL0b+kqowr8WvZN
	EFGRZXLOL3gvwj2FO1Eq6fdRG6FfVZX9Fp4okTvccyNHeETSq0a4C2JE0ydUhxmLjr4Vi4XM5d5
	P9jYG9QNHN/vaNUFMpkXm5IxNB4gbhZ/MzKZ62yAqfBBka273yOKk5s6oS0PKtw==
X-Gm-Gg: AZFdTZd/th1MEpB1epmo5kp40Cw6QFv5a5q/wrpADbAyvudfqQovLI43rrSvv9OfNqp
	OOcpxi+d4+6PbJy+blj3QOJsYdHrmI7t9753XwjtuvkjTPp4mChN5FZ1oi5TKDbLsdwCgWtmDDx
	OuCNPIyAoJq6F+PO4zORz4tuc51s6wJGdP/YFZp/vtisfW4dLFqR/iiGn5gukBpSpRpZHbYuATi
	xvKP6DFd3CVInFI0DIRrXr655IIARbJ/McKIRRGPPNtARGzi+lnCNOJGC7ebLfATdP+PGkgLY9A
	zpcK/D2BQaCJUMawK8JIeKvwhTvNQrQqTqxxAEBfavKc+VdAhuZuDOZJRtO8sGRTZwKTf2NNukf
	xIaKNIS14GJ5xrkQ1zJbP9MspvYmkADgVS8f4hiveR2XaHCDnPvu4etxg8HFP4h2phbpcnWYAT8
	BrrgdOpyN+gOBvyMimSTr9b6VA9AG51oJi6+rJaiTBu+nMZfVOEMjNVdOVobjFwc8kaCqLn53z
X-Received: by 2002:a05:620a:d85:b0:93f:4a02:ed99 with SMTP id af79cd13be357-9515c3458c4mr293889885a.20.1797635226829;
        Fri, 18 Dec 2026 15:07:06 -0800 (PST)
X-Received: by 2002:a05:620a:d85:b0:93f:4a02:ed99 with SMTP id af79cd13be357-9515c3458c4mr293884585a.20.1797635226329;
        Fri, 18 Dec 2026 15:07:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:03 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:08 +0200
Subject: [PATCH v16 24/70] pmdomain: qcom: cpr-common: look the frequency
 up in the consumer's speed bin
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
Message-Id: <20261219-cpr3-gfx-v16-24-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2311;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8vd9lwMdtsHcTPHaayDFX+UxBcde7y9vsUETTSbh7W0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwqKVi6iYO7aUSCW1EpBa2C7uf6xnCNBoIs/
 LGvChsGABCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KgAKCRCLPIo+Aiko
 1ekWB/4i+szwstk+WvV7DDh+d+etWRfz8Dw73FCXBmKFqSsTsvBFn+A9/Fl+TVX+7rEPieZw61X
 uV8SRDBI3LNslG35dIZSZb/kN11i4iNWNfg2MeQh0W0tHBoNP22vCu7lu7nfqRJ6Fayr64KBvGP
 N9kkRt6GZ59Z3D/7tTe3iOa0QdyH6kOfnBMMu0QDPPSKDS9DBU8tRL9enS+d4czAeBYwdSvKDYv
 9kqrw+y/XkjDBGSMRqI3Ys5YkBRNmEw+lVPkiUIIzTUd+vjEDAMDiIo/cKpW0yzSXnWVGRFI60J
 TVrkOgELWv0mIxGb5sTAdCEncR1NqvDIqS2lVVqn9/py18yf
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: gGDvs2zgZcEXXCP1qDsqe1NZuPQ3_dso
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX/vCqarBHcZJ9
 tQHS6idNkTWpG3X7uxUDJiXSzJ9dksRe7CXJ4+mmsRUFAHT9oEnTuHinELR6phZyUvyht9rAkm6
 nJi2TcrF7RYzL0X69mEvrYkN3NL1Ym+UurA9dk7IHB8UUBkqS697NyxFSwNby5uO9Om3SGa+qn/
 sZMH89l2IQf3rmOvFfEoCiqNZQ6mUVzuiF4Pk8SvqztfhW5ngBk+elE2tQ11DDCTgAWE+rjKp75
 t2BgYRWg+yZrhy9zWES5uVFryFFzeGVNJ+/AErX9vGU3UFkY3x5rDD3J5Wr3sU0p4AxFOww5ZKR
 UnRlQ92rmiG9iubB4Vz1LEc1L5x443YAA7/k+ipgh/1+ge19cYXSqnUHenTGM7pazIIcjXoIE5a
 BIVcejyjhichYCLhuErV171+XTIO7TpaNHpr2WioOtbDQQSq+zN1VXUPYCZm2OXBtAPT2HpffYW
 gCtGIjC46pzhzMklB8w==
X-Proofpoint-ORIG-GUID: gGDvs2zgZcEXXCP1qDsqe1NZuPQ3_dso
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXyoAlzpvkX2cG
 3fQFGGaPn9UVY8ri2YPDSGN8+88GohpeOyK5iqnm3mYz4OnUtCmYLpasTadWy2oj2IETEqjDY0x
 27kqOcmydLVmQhZkaEaPpmmwgHJIWrw=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25bc9b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=hroLj8mE8pEiJD6meUoA:9 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

cpr_get_opp_hz_for_req() returns the rate of the first consumer OPP node
requiring a given CPR level. With per-speed-bin CPU OPP tables, the same
level can be required by OPPs of several bins at different rates, and
the first node found may belong to a bin this part doesn't have. The
corner then gets the wrong frequency and its interpolated voltage is
wrong.

Only accept the node the consumer actually kept for this part, when the
consumer's OPP table has been populated.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 35724815147f..af8d15355ece 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -234,6 +234,7 @@ u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
 	struct device_node *ref_np __free(device_node) = NULL;
 	struct device_node *desc_np __free(device_node) =
 		dev_pm_opp_of_get_opp_desc_node(cpu_dev);
+	bool filter;
 
 	if (!desc_np)
 		return 0;
@@ -242,16 +243,36 @@ u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
 	if (!ref_np)
 		return 0;
 
+	filter = dev_pm_opp_get_opp_count(cpu_dev) > 0;
+
 	for_each_available_child_of_node_scoped(desc_np, child_np) {
 		struct device_node *child_req_np __free(device_node) =
 			of_parse_phandle(child_np, "required-opps", 0);
+		struct device_node *opp_np;
+		struct dev_pm_opp *opp;
+		u64 rate = 0;
 
-		if (child_req_np == ref_np) {
-			u64 rate = 0;
+		if (child_req_np != ref_np)
+			continue;
 
-			of_property_read_u64(child_np, "opp-hz", &rate);
+		of_property_read_u64(child_np, "opp-hz", &rate);
+		if (!filter)
+			return rate;
+
+		/*
+		 * Speed bins may map different frequencies to the same level,
+		 * or the same frequency to different levels: only the OPP the
+		 * consumer kept for this part counts.
+		 */
+		opp = dev_pm_opp_find_freq_exact(cpu_dev, rate, true);
+		if (IS_ERR(opp))
+			continue;
+
+		opp_np = dev_pm_opp_get_of_node(opp);
+		dev_pm_opp_put(opp);
+		of_node_put(opp_np);
+		if (opp_np == child_np)
 			return rate;
-		}
 	}
 
 	return 0;

-- 
2.47.3

