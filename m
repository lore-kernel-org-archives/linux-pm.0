Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635199;
	b=alN0k4xNYt/Ft8gL8//YAKxUd85Xn4F3RMzdVy2wIfiEBWOq/0Ih/U7qcTolZ3+wSL2G
	 2f4btDKHZSuKBHh3Tlkd8fYjdgTU4AM8ov4mwH+TDmWrEKvOoyhes33kiaBoEKmXaqxY4
	 pEfzfSC6/nF5pTmCY5Cfa1IkhEKALtUD23CHzViTq4jPjx1M8T4/V2wei/wkCkY4u4ZEs
	 GEkC4M3Z4y87ZOaaGZKJijTWSDyLx5GrUWzQj+Vjm42hPK63sNdr7V80KadRF7l1il7np
	 54dFL2PbBAuggexPCQGCkgioJ8tDDusGBfQLWlDu2v4XcYwDzMbkNgpxZ+3FhpB/PHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aUz3Wp8Z1DKVHp9f9yATNOOp4XHJSR0T5BudNI/qZ9s=;
	b=mOms56dPva9jcSJwCFA+atdC9FQvYIPmDTkbWahEWviRqLVSPja4nIaqvaupkTvlznOC
	 v4JuLkiDB0zmxTpksPc0JGDeQ1OgqXmFN1iJS3cmngqQ85SUUkdJ73PmeZ0pZLppzfv1l
	 4vmmdl2mbvQwSNkeR9oThbAXjhPiMAm5f/0kowFjXngTr4O5aDpicGc3K+bXhp5lSsj4f
	 wLqH9zy+k+rRU5REDgs2dJUI+Akb1+lwKnFBjul+hWIkpehgzVJbr5K/iqTeOqRj0EonF
	 KmFc4ELEsLt3JWy1s9BGER9P5E0vJM0YUeCUawZE8l8JWGF1rgXIvnfVn78hHF8FyvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=orcjrAb1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iz4SZaTZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E09606A338
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2E09606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=orcjrAb1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iz4SZaTZ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQXOe331598
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aUz3Wp8Z1DKVHp9f9yATNOOp4XHJSR0T5BudNI/qZ9s=; b=orcjrAb1wZo86r+n
	MSwZrSP/d6thgd6mR/coavvm9mtJxGHM7553eX/f76eU+pAOddZYhSbwZLnMtmS+
	d+cv0b7mENzTWIEV/oIGSRN7uyVKaY+/ZMgUDuuijgdOHK5vdN6FiZbbbyXEPB2m
	YTYLGpcqwnW7vKZIv9AyiqVR+IdyCe3IIL/nk27vwmC0FEgQx/M07eNIziwIGuQ4
	X7OV+0ms6+P1hD1vMshrYluIuq7c8ihz9ah7yFXJ32wAZLhNMqN8ErCelx2HMlHw
	Zsl7FY0Oz0hAWP1C+MY6fVOv2UP+HajObJ1+09xpdqidpQi3WLaCvSf/iUDh2Ra0
	IW76DA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrmx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:37 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e09c4d687so431982785a.0
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635197; x=1798239997; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUz3Wp8Z1DKVHp9f9yATNOOp4XHJSR0T5BudNI/qZ9s=;
        b=Iz4SZaTZIbvalSSRv5102kw++UNmAvhZpQ0D2v91Hm66/4X9VOb24e3BUYgF8MBhI2
         9htpfjLyO+GDV4bUWlXGNO6eJljF92ylizyc0I+DZdxWDZaqCKemFZkY3rsqMBNfNG9/
         3k10qcU+vcE8E+yc+XHKu+Iu79CyB30UrYDlct8EHOEm/anFWo7SiHuMXmw4ErsZ8j91
         yIGUv6rHmeau7Hcd6NOyGKO2e0yKF6fn4OOIshia+3hwIByfZ8Mpd3ljGtAKVwGhlxVo
         tKOfIEyjabI0FuhKYTXskiLnhpPpcVrCTxewQ0DPWUELwr7x6xyiyP7xppBKTVL6m51m
         Z6nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635197; x=1798239997;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aUz3Wp8Z1DKVHp9f9yATNOOp4XHJSR0T5BudNI/qZ9s=;
        b=IZSF5Jc3Xo0NXgHCVfhJNECP4LL53QYQdjOU7XFfJ6B+iH8rIQpi0N5LuP8drMUI82
         1rCmdjvArvXf0PqfcRN+q+ACiR8SL90+Bl69dfyHF8AUhk6gNAsDm36X21CliTXCtUAt
         D04UUaVfF1Of9kRMaQQJ7TdwTaX0RtvNiuALKfOOBLGNey9eEE6Crp996AnyKkO848PC
         9Lz7UUO+onrVmH7nM/5xT2MDaygMUlkzc7q4ciqS8TI9wRmDLhGz1d+1bIUOhnRVpb7W
         txpqWeXxxH6Sgw7uk3gz09lyrrJ7uPRLSVd/AmWf9jfJsVflQuP2e472BB0KEYU91skY
         Q7qw==
X-Forwarded-Encrypted: i=1; AL+hErFY/x+EJj8LSboynb8mlRR3WRw1GF3oZUF9YG4liksRd1fzHKLGTOfMtiEDI0Ea8Gc7kghLHikXpw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGqE5iTGsLvZAv3lgJ3brNUo779A92TsnaJjjNYxZCpbLjVV6So
	MfnWchDHH6ZHPCLL88wQZ69k2BjaSobMj6/s+8IxFvKSknUmCpxTagua9WRTox5Nvjm5uln73Up
	nCEnSiApagxWRxrf79qnbAhVaR5FPOgYbreBlKRfxznDBSWL3Nb6o36P+nyXnhg==
X-Gm-Gg: AZFdTZervG3kY0m4RwfCsBZ7dEwtAmMHDIl+pb/3p+HS0Eo0LB4XEk8c8CN8z5pPuYq
	8XQ3uFzJDfPFPEYIA1DG712zipaqv16vIjamwuKSvPzOY1inUuRGFUo0OK1zNhEWp/IY8vH4O9y
	PGY/s00nU1xYKVu8+O0PgbmNRTlmqjrn8ubHQMYC9+iYFJi+DYj867o42QGVrTW2xIeuoAncozr
	/+SaXwk5Mg+Wu5LPcgAafaQHyWQ8zS8rLmPSQbkHrqoxfkm2b+Hx8RvqvbIv0vFKkWZpgLXb8jn
	6Ugd7hmXieb9g2uaKDS98pJygaJmdiWalpqXtnmFpaVkvdtqo7JcsA9IBBhCFqzbV50vC2C5FcE
	j7x1QXASKOIlZd4hBbhAfxzsUc8tqY5EZ7fRPTuG3q6aw00++9WaEduCeBOUVscGeyOjVREUsZI
	cE17S/bY2RtvQtgNeANcZ7Ix5InTpiOhjW20pIB8r5L4KHEXQJeX46ko3A+bbH9oAxIg4LOQ6Z
X-Received: by 2002:a05:620a:4084:b0:947:920d:3408 with SMTP id af79cd13be357-951dd3c59ebmr10552785a.46.1797635196866;
        Fri, 18 Dec 2026 15:06:36 -0800 (PST)
X-Received: by 2002:a05:620a:4084:b0:947:920d:3408 with SMTP id af79cd13be357-951dd3c59ebmr10540585a.46.1797635196104;
        Fri, 18 Dec 2026 15:06:36 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:58 +0200
Subject: [PATCH v16 14/70] pmdomain: core: don't translate a dropped vote
 to the parent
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
Message-Id: <20261219-cpr3-gfx-v16-14-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1361;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xe8I6x62GaWhz5V5+Q8GYyqfzK5EJsiClfbsEHPov4k=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwl00kDxRt0Q9c/S7nwXzG34IqzNdHJLGEMP
 dDSbySuD5uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8JQAKCRCLPIo+Aiko
 1fifCACClmtBXtdySTJWkaWIF3uWcMGj1MSGM/zjwRcuov9YB7xPndhX7Doylb7cjWeQofgo+cE
 rLkD3j0Ya5K2UmyAIgFsA0zzLzAoVZS3//tiIzrIdfUd/bDJJgzDFP50q1Ycm2Y+iaBYtix0AP8
 kgI6YzhRM2SmbiR/xE+JXtXjtVLDsbgoKyyW//ah+azwNHadNLT62Gxny+m2ql+Xcsfrf2HXJJ4
 RS1zFEuC0Ip7H972p/rXLPdC0EKW3f6SPpdmqFo+7IejG5RnZViTTLghe+fVdtfd+ZCwci3WMpr
 YfnEEWLhf/Emso2VxFJ0RrS8Gk/rQhKFTQ5yys3FyZdgpnbZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: BLVFAHL8QT7Adbg05gglMlG_BR5dWG2N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX8TBN7PdMvwk9
 5hffpix5kfZVDWZMOgb4rcHy0kJ3PylM3cXC0e2l9zZGqabp3oiCiN3ib8PWNdLZUH4y2IoKET0
 gAGVOT+2vHV5ohcAGuFw3Ck+5J3UW2c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXx6IfsUbKcTOB
 LP29MHklXu4oNquwtFnkOD++m/zoXyewDc94fsbvNc0WvLq39mweIIbtRdr8Zzr4yWcFtQO3wup
 SJhKUGsoC/sq3ytyUOvaqc6XifGJYWkXYvi4L4RjANJx3bXlwU3oKI/hdfBJp3nZTxyGSolemjU
 F1ixk8p26B9LJgSstM9sDnd407RzDyzzLHb9l/Jz48iF+doZzlrouFUEqYF0u5pvcWJ80qiXn7C
 MRQXAVAwvlZRPGY667Fk/ybyYaIB5YhWSddCNZHaw4q151uG2c9IvOOuusO7DyjFLbOVlcNKIC5
 /vD0XwwN1ulfQz4UR6h3G6eLCLaIfyZIeKMjKpKG8PJ1KHon8kiFsyHscmIrgZO4BX9/Rgtl+f9
 R/7ddGZMxjF9iWofmi+1oePilIbtIZ4VlxuuCrIoeCGCJy/fs0v8W+ZTNPhz9fBEFwly8d9ZMzb
 ld2EMzR77uQhhirJ1Rg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bc7d cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=F9ctnXQPxG44Sn_I8uYA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: BLVFAHL8QT7Adbg05gglMlG_BR5dWG2N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

When a subdomain whose OPP table has required-opps drops its vote,
genpd_xlate_performance_state() asks the OPP core to translate
performance state 0. Unless the subdomain has an OPP at level 0, there
is nothing to translate: the translation fails with -EINVAL and the
vote on the parent is never released.

State 0 then means no vote on the parent either, so return it directly.
Domains with a level 0 OPP keep translating it through its required-opps.

Fixes: a5663c9b1e31 ("opp: Allow opp-level to be set to 0")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index 9c362b4faa43..0545d5c68e1d 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -453,6 +453,15 @@ static int genpd_xlate_performance_state(struct generic_pm_domain *genpd,
 	if (!parent->set_performance_state)
 		return pstate;
 
+	/* Without an OPP at level 0, state 0 is no vote on the parent either */
+	if (!pstate) {
+		struct dev_pm_opp *opp __free(put_opp) =
+			dev_pm_opp_find_level_exact(&genpd->dev, 0);
+
+		if (IS_ERR(opp))
+			return 0;
+	}
+
 	return dev_pm_opp_xlate_performance_state(genpd->opp_table,
 						  parent->opp_table,
 						  pstate);

-- 
2.47.3

