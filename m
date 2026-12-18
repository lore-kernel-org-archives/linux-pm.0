Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635260;
	b=YCmAdt6l4ycO3lDm/ImpuW/JCqtGi9LeYsqwbk+u3PZSk1n9J5hRBkS7TYUiljC4dUaK
	 zYO+Ul78vPIqtpf89jdWVApId3o+cAJCpQL92xBNhZMupNlUMJwVyOCzqyn2d9jgLSjQI
	 9CayyDadlyADse1IWUfOaNYX0Lb8gV0Z2pflgD/ErrYw6lZRCoBapycu+0gJqFYksotTK
	 7bx8pZAzJGu/ImeDG9GIGobmlwZQG1zo7Gi4tJvsBHRmiklKXx5XMy4OEfSzCQfQ51Dkm
	 gHHfbm++WMgDBhcJ+SkpgERSl2bU6UfFcFfaoVqtZJmRrLosC1hTrYKzzsUwq5OATPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XHeiuhhJwj399IXhY2DT0oRHfsoHDOi/bji4e5P5/Wg=;
	b=o7p3GLuR88ypHOXFhLJRdp+yue9bgainjdHnKMiEN+X2lunYnkG2PDG3A48i97f+ZEw3
	 WWAZ2LKfcv3N0JPgaxkQ/WRTfAKkphqkiwHqQwGUDBsEi3r+Wbz77LvFca2EYYTclb7gS
	 L4er0gprhWe4YaRbJvGmbCpRR1vOeall4w+ay5e+7jKPQNrzBSXK+1O5NSZAP8ewNWXNw
	 2d0TaXaJWz7iOxF3A+2qDZchm3yzX/3GYe1F84D+equQqKbA2Tc/S3DtVSC4xOQ7zMBR5
	 +ppKU357JtYiSR6WFfVrmC1ne6a6oYZnsUEqpgbYOhUfmC5CvRK3H67eK5XzEi+04xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eWcUFJwH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YMZE3MCc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF8760A2615
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AF8760A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eWcUFJwH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YMZE3MCc
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJR88L106639
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XHeiuhhJwj399IXhY2DT0oRHfsoHDOi/bji4e5P5/Wg=; b=eWcUFJwH3W3IQ5Bd
	+2cVIFa35AYwTDn5ztBxANncUGazPwJ8+hYqfaZwwEgLqOHRQvZzkgu5JtVXsHMj
	qBT2A7nQF0NYyuWMSMwX78U/TBsGhCV4WikF3y7c4zmR/dBwVqCfruMsrKTm1F0z
	QRUTm51vPo2rozX3VtMtYS/HlwFVt5n1a6kSJph9iYbvz9FC1+qDmMLP+n2c3YoW
	g/o0D/F+gx66NfMh6+w0H5xQuuniPvlhYwl5+V2iXv/5KghCSujOIopnqe3fDl/n
	kkvR+EeZViRla4/XrKlFgklhXTptVvDQJjLPpr9MPLJpVUqzOPAdd3HgsucF1w3K
	3oWUHw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryjv11-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:38 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e09c4d687so432071785a.0
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635258; x=1798240058; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XHeiuhhJwj399IXhY2DT0oRHfsoHDOi/bji4e5P5/Wg=;
        b=YMZE3MCcPdJxI0CFR0amW2SFDNNPw8h3ITL2dne3rymdsrtcl7PEFHk86s62JWhvuF
         SZEOgND2rjUyL6eQCbm/MK62/W9kELRbRin5eFw7XubgjaKVjMTuR5YBQbq24Slp89Bn
         8Fqj/KwFdQJalx6kjis1U+omXGchf/2gZ5DB/hoX3F8PE7E6ZOXHclrh/WcGiHiQo4l+
         drwPPd2oz8AuynyJbW7Mt2vDw8xC/uYDYtFBQ5Rzd8uSBz0/nJM+OeQhsSuYLQXlYfo8
         119OHhfcKldY5ZEWgXFlU4r2WB5Xg9MWXp/ei5QzymuL3PCovWNVdEgK6H/8TG2m9EYp
         oCFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635258; x=1798240058;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XHeiuhhJwj399IXhY2DT0oRHfsoHDOi/bji4e5P5/Wg=;
        b=NjDVmct/l678+FXFTSmyfssNjPSUpIzBMqHOJn/exDSlfyW2S4ALu7sjLkq0cKf+3M
         zXeG/iEYH/Kn1EsYifsnUmbgc56DbpVOefsPgCUrvGCP/T21uoWMlsHF8ZZ2TWQisFTe
         SUDUi4EdJvOvaJxacOpnk3QQiC0ucyagrCMD1dht7IGNJiJ7a9uusAODqAnFQxGz99cU
         WwN/A4j1AvRUy8PLC4KaQ8ZjdyY0AMFFC7T2Hoik8CgRds1917yPFLdzikaml2eGzns6
         LaZwUqR+jWFJlQHXBrq4FmOOIEhdUOEnINOFa8tSAOzdPfD4VEZhECH+o8IkqI1XdvQt
         zBTQ==
X-Forwarded-Encrypted: i=1; AL+hErHI9Szm73DYxdidNgA883B09555CeVKzih1CcUqNz3K9MOrPGvMIXagp7DChfgH314/hfU/RJ7BOQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/NLdgOIUjCOWHjlGQym8rkBzM6mPQvGDGvUB3nEj3oljofz7O
	NFLBaDeRQBE6ZGXu9PIyXgV2PTAO74uvEV0ogq9b/SA7fnMhzbinT0CVQIQ1ap/ldSAQEUoSZff
	x/H/bHocg+ZX2SgoheBa6zqa7rWKzBETbLVt9L2Uk0bBVQRD3Yt9MlZisq6qOhQ==
X-Gm-Gg: AZFdTZcYYTpdyFw+TkywMHgy7hZpa0GvZf1QJl3SrNJ86BTotAe3G+B+NTKcNPcD0p3
	WoFQUJCd1ai2tjWxFAOFCAIypQMtzsCcQ52XkcbCE/OeescXcBemgsCvIKNdw4K8FKU9jBJwLX5
	cPWpiTn0uOIPFq0jzPACj+EQ8jHTQTkryrXJ8hscCpxOmKFGvzfrT9Iv9lI6O0q6PgI9aIuUptF
	OSXsDNH9U/2Y4rcNHKB1N4Wn+djvXrUGTvmlQ0z/k2vY4VtqGM3582Zh0nB4ijKhpqAtzbJbrEU
	+KYCwsxLebc1/VTwF+BKFsENGKjnjebwipBlbPIA0KE/mBvyKH6CnILF5j3uwcYmh2R/FP0iBNc
	m7ir7Jw3xmc34hsKN0LNqZted9kaqCmCO8hBGfhXKQCdHq24tSej/4NPyanNDbFGvITYouiLPPQ
	UFQZj2JpWsdHTolVCPeTprB7LaGobbEg8Y2ufPHOFAdYLEn8Swj6+cwOKAtWHOMHhjl+hFqPAL
X-Received: by 2002:a05:620a:6301:10b0:94f:1ae8:1a26 with SMTP id af79cd13be357-951de1824fbmr6871885a.77.1797635257792;
        Fri, 18 Dec 2026 15:07:37 -0800 (PST)
X-Received: by 2002:a05:620a:6301:10b0:94f:1ae8:1a26 with SMTP id af79cd13be357-951de1824fbmr6865785a.77.1797635257205;
        Fri, 18 Dec 2026 15:07:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:35 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:20 +0200
Subject: [PATCH v16 36/70] pmdomain: qcom: cpr3-gfx: compensate for silicon
 aging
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
Message-Id: <20261219-cpr3-gfx-v16-36-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=13418;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5ZB0ndCl4ZeM74nt75lI/oSTe5UVQjUFrwnSIJ8Hxro=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwx3yOpOcfYtNdMxPmaJDBKeXpGBSDGLfwrl
 U1xv4QgUOWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8MQAKCRCLPIo+Aiko
 1f2+B/4i6dXn+oTiSS2/2FlnV/OUSPz8A5CCovFGXXoqAC+7NmkoITm+dbo6N59nfBVCvvAszXw
 AtR0T7utSNpVfe+vQ/dGOjy4ydNP260vtkZX1zu4YChH9eMPEDfml36q3NoNS/Ig200MRS1MGpj
 dTc0VA0MtOeXb4E04KMV7DvD6/9kSY8yHFuP2AKwEermOCLjcgXahUSB/Nr9BF+CrlkONqLXmRE
 6TyMwOnSEt9wy4Gh4BpuCnwBEEYyz5bAlG1Dat4tkgr+4ovIC7VAqC7LzVZcfJ76G7xgR5AZ1ab
 yjrCr00FSQ3t7YvdXq7tN5SGV8Rbpd9OIHdULFfCPZ+DNPok
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: u1dvplHDeXSXnEu6MhZEc1RidT2iynan
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX1ym0yHgaYq5u
 nZZn71jhCu3jtZGCG+1fADh4OhXYqCnIb0gE9Hyz4/Lzb6sUVSWXjnpZGn8kw3cc7zR4yx5sjEJ
 /+Wl0F00WWsthNT99+RfeYr9BGk6J6c6I0PRKpzmHTfWFVlNZEAzPkBMdSNqj0A1/oPCHJewsyi
 aVxde6lNw+7AWsGxc8y8kQiltTSWjVyf6eV3sJeCdPRyTi8Wu2a0PAfpx2o71/9JJFz+J8KnLgO
 WXqbubTHkhnb4OVJ2I2FqLSIIFrlGFdGQUWWGuAMvlbwedhwsAuimQ76OHZIkQrCZ1wyp6isHsR
 t0lDmGwUy8LNfc6xW92kBU+mfjAROffxC440ijA4qUuVgZaEq6GyK+lQbYheJ+n8S9qaoffdYDQ
 qCoZ2MddU+g0ZhtLeR6W2/jkAjPjkRGVeDGGVnActVQrgIAGr4p/qQ4pGHC53/+IPKGp525/Kwq
 oFllGe7n7eBkeqOBDkw==
X-Proofpoint-ORIG-GUID: u1dvplHDeXSXnEu6MhZEc1RidT2iynan
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXzQYVzDMQafKF
 OPrDeA6fGmM6isKYI04JlEpI4UYYwGX+1LUDExUX57bUzNQwU5bFPbw8qBvC/IMG0V+W0hWRgH7
 U7uQ36xOiZAio7jdprh9PsYUOL+20Hw=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25bcba cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=ha6uCfnYLKxsnA3mWbsA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The GFX CPR targets the quotients the part had at the factory. As the
part ages, the closed loop settles closer to the edge than the vendor
driver allows.

Measure the aging sensor once, as the vendor driver does. The first
time the GPU runs a corner up to the 510 MHz one whose ceiling is not
above 905 mV, force the rail to PWM, move it to 905 mV and compare the
sensor reading with the fused initial difference. The resulting margin,
capped at 15 mV, raises the target quotients of every corner. On
MSM8996Pro it also raises the open-loop voltages and the closed-loop
floors. Until the measurement is done, or if it fails, the corners
carry the largest margin. MSM8996 compensates only from fusing revision
3 on. Without the closed loop the sensor cannot be measured, and only
the open-loop part of the full margin applies.

The rail is moved outside a corner switch for the measurement, so the
voltage and mem-acc sequencing is split out of the corner commit. The
margin is applied by rebuilding the corners, so the corner init clears
the table and frees its temporary data, which makes it safe to run
again.

On a db820c (fusing revision 4, fused difference 12) two boots measured
19 and 20, giving margins of 2.4 and 2.7 mV.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr3-gfx.c | 277 +++++++++++++++++++++++++++++++++++----
 1 file changed, 251 insertions(+), 26 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr3-gfx.c b/drivers/pmdomain/qcom/cpr3-gfx.c
index ea4d04f38318..765b133b6d65 100644
--- a/drivers/pmdomain/qcom/cpr3-gfx.c
+++ b/drivers/pmdomain/qcom/cpr3-gfx.c
@@ -68,6 +68,8 @@ struct cpr_thread_desc {
 #define CPR_GFX_LIMITATION_UNSUPPORTED		2
 #define CPR_GFX_LIMITATION_NO_CPR		3
 
+#define CPR_GFX_AGING_TRIES			5
+
 struct cpr_cl_corner_data {
 	u16 quot[CPR3_RO_COUNT];
 };
@@ -92,6 +94,30 @@ struct cpr_cl_desc {
 	const int *floor_range;
 };
 
+/**
+ * struct cpr_gfx_aging_desc - silicon aging compensation parameters
+ * @sensor:      aging sensor parameters
+ * @min_rev:     lowest fusing revision compensating aging
+ * @level:       highest corner level the aging sensor is measured at
+ * @ref_uV:      rail voltage of the aging measurement
+ * @max_uV:      largest aging margin, 0 for no aging compensation
+ * @ro_scale:    aging sensor RO scaling factor in quotient per V
+ * @diff_step:   quotient per step of the fused initial aging difference
+ * @diff_width:  bit-width of the fused initial aging difference
+ * @oloop:       the aging margin also raises the open-loop voltages
+ */
+struct cpr_gfx_aging_desc {
+	struct cpr3_aging_desc sensor;
+	u8 min_rev;
+	u8 level;
+	int ref_uV;
+	int max_uV;
+	int ro_scale;
+	int diff_step;
+	int diff_width;
+	bool oloop;
+};
+
 /**
  * struct cpr_desc - CPR controller description
  * @min_soc_version:      lowest SoC version the parameters apply to, 0 for any
@@ -103,6 +129,7 @@ struct cpr_cl_desc {
  * @oloop_adjust:         per fusing-revision-group open-loop adjustments
  * @rev_group:            fusing revision to @oloop_adjust row
  * @cl:                   closed-loop parameters, NULL for open-loop only
+ * @aging:                silicon aging compensation parameters
  */
 struct cpr_desc {
 	u32			min_soc_version;
@@ -114,6 +141,7 @@ struct cpr_desc {
 	u16			vreg_step_fixed;
 	const struct cpr_thread_desc **threads;
 	const struct cpr_cl_desc *cl;
+	struct cpr_gfx_aging_desc aging;
 };
 
 struct cpr_drv;
@@ -147,6 +175,9 @@ struct cpr_drv {
 	struct clk_bulk_data	clks[3];
 	int			irq;
 	bool			cloop;
+	bool			aging_pending;
+	int			aging_uV;
+	int			aging_init_diff;
 
 	struct cpr_thread	*threads;
 
@@ -219,6 +250,42 @@ static int cpr_post_voltage(struct cpr_thread *thread,
 	return 0;
 }
 
+static int cpr_gfx_set_vdd(struct cpr_thread *thread, int new_uV,
+			   int fuse_level)
+{
+	struct cpr_drv *drv = thread->drv;
+	enum voltage_change_dir dir;
+	int ret;
+
+	if (new_uV == drv->last_uV && fuse_level == drv->fuse_level_set)
+		return 0;
+
+	dir = new_uV < drv->last_uV ? DOWN : UP;
+
+	ret = cpr_pre_voltage(thread, dir, fuse_level);
+	if (ret)
+		return ret;
+
+	ret = regulator_set_voltage(drv->vreg, new_uV, new_uV);
+	if (ret) {
+		int now_uV = regulator_get_voltage(drv->vreg);
+
+		dev_err_ratelimited(drv->dev, "failed to set voltage %d: %d\n",
+				    new_uV, ret);
+		if (now_uV > 0)
+			drv->last_uV = now_uV;
+		return ret;
+	}
+
+	ret = cpr_post_voltage(thread, dir, fuse_level);
+	if (ret)
+		return ret;
+
+	drv->last_uV = new_uV;
+
+	return 0;
+}
+
 /**
  * cpr_commit_state() - apply the currently selected corner
  * @thread: CPR thread
@@ -233,7 +300,6 @@ static int cpr_commit_state(struct cpr_thread *thread)
 {
 	struct cpr_drv *drv = thread->drv;
 	struct cpr_corner *corner = thread->corner;
-	enum voltage_change_dir dir;
 	int fuse_level, new_uV, ret;
 
 	fuse_level = corner->corner.fuse_corner - &thread->fuse_corners[0];
@@ -254,36 +320,91 @@ static int cpr_commit_state(struct cpr_thread *thread)
 	if (drv->cloop)
 		cpr3_loop_enable(&drv->loop, false);
 
-	if (new_uV != drv->last_uV || fuse_level != drv->fuse_level_set) {
-		dir = new_uV < drv->last_uV ? DOWN : UP;
+	ret = cpr_gfx_set_vdd(thread, new_uV, fuse_level);
+	if (ret)
+		return ret;
 
-		ret = cpr_pre_voltage(thread, dir, fuse_level);
-		if (ret)
-			return ret;
+	if (drv->cloop)
+		cpr_cl_start(thread);
 
-		ret = regulator_set_voltage(drv->vreg, new_uV, new_uV);
-		if (ret) {
-			int now_uV = regulator_get_voltage(drv->vreg);
+	return 0;
+}
 
-			dev_err_ratelimited(drv->dev,
-					    "failed to set voltage %d: %d\n",
-					    new_uV, ret);
-			if (now_uV > 0)
-				drv->last_uV = now_uV;
-			return ret;
-		}
+static int cpr3_corner_init(struct cpr_thread *thread);
 
-		ret = cpr_post_voltage(thread, dir, fuse_level);
-		if (ret)
-			return ret;
+/*
+ * The aging sensor is measured once, at the aging reference voltage, the
+ * first time the GPU runs a corner up to the aging one whose ceiling is not
+ * above the reference.
+ */
+static bool cpr_gfx_aging_ready(struct cpr_thread *thread)
+{
+	struct cpr_drv *drv = thread->drv;
+	const struct cpr_gfx_aging_desc *aging = &drv->desc->aging;
+
+	return drv->aging_pending && thread->corner &&
+	       thread->corner - thread->corners < aging->level &&
+	       aging->level <= thread->num_corners &&
+	       thread->corner->corner.uV <= aging->ref_uV;
+}
 
-		drv->last_uV = new_uV;
+static void cpr_gfx_aging(struct cpr_thread *thread)
+{
+	struct cpr_drv *drv = thread->drv;
+	const struct cpr_gfx_aging_desc *aging = &drv->desc->aging;
+	struct cpr_corner *ref = &thread->corners[aging->level - 1];
+	unsigned int sensor = aging->sensor.sensor, tries, mode;
+	int diff, ret;
+
+	if (readl(drv->loop.base + CPR3_REG_SENSOR_MASK_READ(sensor / 32)) &
+	    BIT(sensor % 32))
+		return;
+
+	ret = regulator_get_mode(drv->vreg);
+	mode = ret;
+	if (ret > 0)
+		ret = regulator_set_mode(drv->vreg, REGULATOR_MODE_NORMAL);
+	if (ret) {
+		dev_warn(drv->dev, "cannot force PWM, keeping the full aging margin: %d\n",
+			 ret);
+		drv->aging_pending = false;
+		return;
 	}
 
-	if (drv->cloop)
-		cpr_cl_start(thread);
+	cpr3_loop_enable(&drv->loop, false);
 
-	return 0;
+	ret = cpr_gfx_set_vdd(thread, aging->ref_uV,
+			      ref->corner.fuse_corner - thread->fuse_corners);
+	if (ret) {
+		regulator_set_mode(drv->vreg, mode);
+		return;
+	}
+
+	for (tries = 0; tries < CPR_GFX_AGING_TRIES; tries++) {
+		ret = cpr3_loop_measure_aging(&drv->loop, &aging->sensor, &diff);
+		if (!ret || ret == -EAGAIN)
+			break;
+	}
+
+	regulator_set_mode(drv->vreg, mode);
+
+	if (ret == -EAGAIN)
+		return;
+
+	drv->aging_pending = false;
+	if (ret) {
+		dev_err(drv->dev, "aging measurement failed: %d\n", ret);
+		return;
+	}
+
+	drv->aging_uV = max_t(s64, div_s64((s64)(diff - drv->aging_init_diff) *
+					   1000000, aging->ro_scale), 0);
+	dev_info(drv->dev, "aging quotient difference %d (fused %d), margin %d uV\n",
+		 diff, drv->aging_init_diff, min(drv->aging_uV, aging->max_uV));
+
+	ret = cpr3_corner_init(thread);
+	if (ret)
+		dev_err(drv->dev, "failed to apply the aging margin: %d\n", ret);
 }
 
 static unsigned int cpr_get_cur_perf_state(struct cpr_thread *thread)
@@ -330,6 +451,9 @@ static int cpr_set_performance_state(struct generic_pm_domain *domain,
 
 	thread->corner = corner;
 
+	if (cpr_gfx_aging_ready(thread))
+		cpr_gfx_aging(thread);
+
 	ret = cpr_commit_state(thread);
 	if (ret) {
 		thread->corner = old;
@@ -448,13 +572,46 @@ static void cpr_cl_corner_init(struct cpr_drv *drv, struct cpr_corner *corner,
 	}
 }
 
+static void cpr_gfx_corner_aging(struct cpr_thread *thread)
+{
+	struct cpr_drv *drv = thread->drv;
+	const struct cpr_desc *desc = drv->desc;
+	const struct cpr_gfx_aging_desc *aging = &desc->aging;
+	int margin = min(drv->aging_uV, aging->max_uV), oloop = 0;
+	unsigned int c, i;
+
+	if (margin <= 0)
+		return;
+
+	if (aging->oloop)
+		oloop = roundup(margin, (int)drv->vreg_step);
+
+	for (c = 0; c < thread->num_corners; c++) {
+		struct cpr_corner *corner = &thread->corners[c];
+
+		for (i = 0; desc->cl && i < CPR3_RO_COUNT; i++)
+			if (!(corner->ro_mask & BIT(i)))
+				corner->quot[i] +=
+					cpr_quot_adjustment(desc->cl->ro_scale[i],
+							    margin);
+		if (!oloop)
+			continue;
+
+		corner->corner.uV = min(corner->corner.uV + oloop,
+					corner->corner.max_uV);
+		corner->cl_floor_uV = min(corner->cl_floor_uV + oloop,
+					  corner->corner.uV);
+		corner->last_uV = corner->corner.uV;
+	}
+}
+
 static int cpr3_corner_init(struct cpr_thread *thread)
 {
 	struct cpr_drv *drv = thread->drv;
 	const struct cpr_desc *desc = drv->desc;
 	struct fuse_corner *fuse;
 	struct cpr_corner *corner, *prev_corner, *end;
-	struct corner_data *cdata;
+	struct corner_data *cdata __free(kfree) = NULL;
 	const struct cpr_thread_desc *tdesc = thread->desc;
 	struct dev_pm_opp *opp;
 	unsigned long freq;
@@ -465,11 +622,12 @@ static int cpr3_corner_init(struct cpr_thread *thread)
 	prev_corner = &thread->corners[0];
 	end = &corner[thread->num_corners - 1];
 
-	cdata = devm_kcalloc(drv->dev, thread->num_corners,
-			     sizeof(struct corner_data), GFP_KERNEL);
+	cdata = kcalloc(thread->num_corners, sizeof(*cdata), GFP_KERNEL);
 	if (!cdata)
 		return -ENOMEM;
 
+	memset(thread->corners, 0, thread->num_corners * sizeof(*thread->corners));
+
 	for (level = 1; level <= thread->num_corners; level++) {
 		opp = dev_pm_opp_find_level_exact(&thread->pd.dev, level);
 		if (IS_ERR(opp))
@@ -543,6 +701,8 @@ static int cpr3_corner_init(struct cpr_thread *thread)
 		prev_corner = corner;
 	}
 
+	cpr_gfx_corner_aging(thread);
+
 	return 0;
 }
 
@@ -703,6 +863,20 @@ static const struct cpr_desc msm8996_gfx_cpr_desc = {
 	.oloop_adjust = msm8996_gfx_oloop_adjust,
 	.rev_group = { 0, 1, 1, 2, 2, 2, 2, 2 },
 	.cl = &msm8996_gfx_cl_desc,
+	.aging = {
+		.sensor = {
+			.sensor = 29,
+			.bypass_mask = { GENMASK(23, 0) },
+			.gcnt_scale = 1500,
+		},
+		.min_rev = 3,
+		.level = 5,
+		.ref_uV = 905000,
+		.max_uV = 15000,
+		.ro_scale = 2950,
+		.diff_step = 2,
+		.diff_width = 6,
+	},
 	.threads = (const struct cpr_thread_desc *[]) {
 		&msm8996_gfx_thread_gfx,
 	},
@@ -792,6 +966,20 @@ static const struct cpr_desc msm8996pro_gfx_cpr_desc = {
 	.cpr_max_voltage = 1065000,
 	.vreg_step_fixed = 5000,
 	.oloop_adjust = msm8996pro_gfx_oloop_adjust,
+	.aging = {
+		.sensor = {
+			.sensor = 29,
+			.bypass_mask = { GENMASK(23, 0) },
+			.gcnt_scale = 1500,
+		},
+		.level = 5,
+		.ref_uV = 905000,
+		.max_uV = 15000,
+		.ro_scale = 2950,
+		.diff_step = 2,
+		.diff_width = 6,
+		.oloop = true,
+	},
 	.threads = (const struct cpr_thread_desc *[]) {
 		&msm8996pro_gfx_thread_gfx,
 	},
@@ -1102,6 +1290,39 @@ static int cpr_cl_init(struct platform_device *pdev, struct cpr_drv *drv)
 	return 0;
 }
 
+/*
+ * Until the aging sensor is measured, the corners carry the largest aging
+ * margin. Without the closed loop there is no measurement, and only the
+ * open-loop part of that margin applies.
+ */
+static int cpr_gfx_aging_init(struct cpr_drv *drv)
+{
+	const struct cpr_gfx_aging_desc *aging = &drv->desc->aging;
+	u32 val;
+	int ret;
+
+	if (!aging->max_uV || drv->fusing_rev < aging->min_rev)
+		return 0;
+
+	if (!drv->cloop) {
+		if (aging->oloop)
+			drv->aging_uV = aging->max_uV;
+		return 0;
+	}
+
+	ret = nvmem_cell_read_variable_le_u32(drv->dev, "cpr_aging_quot_diff",
+					      &val);
+	if (ret)
+		return ret;
+
+	drv->aging_init_diff = cpr_fused_uV(val, aging->diff_width,
+					    aging->diff_step, 0);
+	drv->aging_uV = aging->max_uV;
+	drv->aging_pending = true;
+
+	return 0;
+}
+
 static int cpr_check_soc_version(struct device *dev, u32 min_version)
 {
 	u32 version;
@@ -1202,6 +1423,10 @@ static int cpr_probe(struct platform_device *pdev)
 			return ret;
 	}
 
+	ret = cpr_gfx_aging_init(drv);
+	if (ret)
+		return ret;
+
 	/* Initialize all threads */
 	for (i = 0; i < desc->num_threads; i++) {
 		ret = cpr_thread_init(drv, i);

-- 
2.47.3

