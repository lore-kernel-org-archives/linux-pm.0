Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635199;
	b=K+K461jReatHpA0BgtJqxY9JU3v1VEhxPWWGInAcZ8UsJIOR6GyGMAwqFKy42NOlDPwW
	 FiQQy/TIvHcsQG+EecIhqndtXI0DIDes2OQPMTTho8GrN9yvp7S2/TUVVVL/GDwd8OZnS
	 19UWhtPSvbRagEupIqG9zQVWh/RaKG6e/leHLBnGB3oT1CMG3cHsUGLv/b6NPir91+by2
	 e/PPtpVKTlOgR2kSBZTcuMAQWXCI4WGn7enaGRfVUzWbF3xrXusZgtNaGuzUP9LUbsYXd
	 yEEB3mAY1VfWC3kKDA3M1LxQblxDSz6nZbtjcfvZAbV+NkI/UiFV/qiLAr7yFbWgyng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2ixvlPuddkfa9EUYF10YTA3wC2kpRQTUSWC8u5vSwI8=;
	b=vgeuq0z1PPVxIlzgD0SBtvxv8EzXdQ9+Tl5xJxePK8jVQXZdTVwTkvH0ArS5xX5NtpNT
	 9n6VkRwjC0d+AXfDc3Je3W6btm8lO4yJ29mc2vB1uFr8aeJMjh0K1UO9oCLdD80SicABU
	 YEM4yp83kNIi/x/xRHrc0gtTphkTz62LIvW1zLom4VA+k6AFxZTLzamAQJhuYq5iO3HYB
	 NXgSt8cghUOjSeZAWFHHXl46GIxDVKHZkh4IsdiA+EBZ67fewE1dW/xTR9jyDJi3OPQpR
	 UquH+Jh/a4kdqPMX4OWUW8DJoIU9hXkLvGNCkqFgCaVxW+sFuE+DbOM6Dl/z7KzGMgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HaCtU6Iy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fFPTjtOX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7624606A688
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7624606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HaCtU6Iy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fFPTjtOX
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQTtH3678557
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2ixvlPuddkfa9EUYF10YTA3wC2kpRQTUSWC8u5vSwI8=; b=HaCtU6IyAWtYHCbM
	dVomdRGCdjh+mM+uvfmgU7n2zQIk9RiWB9wvvXQc9gxOFGG22nmpwLVmwTnymsZi
	yNk8kkgRXIxLE5dMRPYRhqxYQtkcDvWhse/wnoUBPho4ZxlQWUD+STfALKHM7ZCz
	qlWxro5dwzcGO5JlVIh5l+mEfHakHzrDUS4dRjZP7HjE6MklBnZJNpqDN4uMmulo
	HxZRWEe7XX3XBAysYtLgsv4Zc3W/Ui7hGSTpyssLDyQ2uZqK69v3SFkq8Wpzq46w
	Jcf4+KXDxYgqNp0VhCC21YKocxOn96g+C1s8rt3dujJ2BpWJSFJO5vgmy7doQ7ir
	4EX6rg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf181p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:35 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921df40991cso27371036d6.3
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:06:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635195; x=1798239995; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ixvlPuddkfa9EUYF10YTA3wC2kpRQTUSWC8u5vSwI8=;
        b=fFPTjtOXI4YYfQNizfVUA3etJOaUM9/SSaGxYqHpllfUEJmiRE7X5xsAa2kBFO0X1l
         aa6eh7gfbBrw6LC39PbDKhNejL6IWmq0D0Phsnct/AsOSpg8zrFUT0kbKigVtvnr5BHy
         lNNb3kfUUV4dsIA20ZENz1YFfPxoXxgApDtLm6nvQUK8Nvrae3rnkPwbpGd8XAkBG9zx
         FOyj3kUETOnNwhUc32POiWFl1fplGpLoNI2/g+9Zw35MU/s9L3KiK7r5/Iy+7TP4GqY/
         CmdEF2HF8nQgsPU54y5XbY3cDO0DFrz4jV9GeBuYToKHxvramUuax9oZQUPH+IW8XsCj
         zqCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635195; x=1798239995;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ixvlPuddkfa9EUYF10YTA3wC2kpRQTUSWC8u5vSwI8=;
        b=yj2xhOns0nZp7YYbBY5nqp2GecTeQYa+B/+GhahCWMDl2NMbjOIGBVLBXg9yI/YXdh
         8f1ShIAG51gf2QyA6rVhsfJTgulP0g84pQObEZyGTSoScatFyCWGlUPG/MjafqO0D5Cj
         /vivmB4NjsFsKctVCiNAmadiJfr3fMehKZSJNLFp7UuNErAGA8bQ3i68v+Yeso4okl7U
         7vFnaOC4s8BAxND8sYRVWYbKZ3xVvBBpZzqbnOID7RsJgfPB5D7MXne+FL3op8X3m+vw
         rS+w8h3OWsfjQRvTDQ52VCDvS0vT6uuvqmKUl478TN0qJtplWLee/53FH/8PNk43IT1y
         EC/A==
X-Forwarded-Encrypted: i=1; AL+hErHhKQANQqibk0zmuxjV/S6x3sVeRVDUMvB/rnZxuD8UfZclaU00DL9LNh6zBhu1QsfzZtzyOZk4Ow==@vger.kernel.org
X-Gm-Message-State: AB4q+uEW9fc3Z86QFs8+XqlQd8GHK3qpgjBJ4zN8yZ1ufdjCuY0y6lY9
	f63bxAQEN4Q0xYJ5v3vBnYr3djfBrzuw2trJjEV7dnTUCIPRMkVOlT2QUVx/fvomm3gNfRkISg4
	a24A/I0qdYdszrLV1QZiNMlfHhdqDwQ7WV1oktJhHwoY59v4UQAbHsaJXKzkn1w==
X-Gm-Gg: AZFdTZcaAAJpK52sm5CNKkaHKIEF5Nv2bTYR49Xgl2dWnYdUZ+G4P0xrEL4LeYt5IpD
	1VJ4ko3GMyUoCQviLCIJ0XyO4THOu6UP9C14j9ui5zOZBi/i2jV049uF+JerBPrGmU4s7S6Nmo9
	3STidWxTXbu8tkc8EDk9PMnoPd5Js4scaCOLQo2jaGffK3Go9MhknZwkznzeMfQ/pzFfqgS3v0M
	X5uD8gYu4MSVuq7ZMpIVjR2KYs9EhWLt6rDWfybF9DT4UfDX7aJa8u2jTjbZHh+agbg0XUXYHwI
	uY2hOaBBNd9DHuvKcqIYkaJM1Jk+P3SN97qdx6yMChkUvuZ3TIU77DVAl2YfHIGeKSrx9Gn6uuf
	B9UYLpPpFSGUVshz2I5MC8O19+9+9hyusm0+qg8sTXe2uo7PH9f5KZ9L29UuOF5hhHo//9EjF2M
	4m9S4Ed3eJWNpZeNj+0cdJMMBVvdT2kyhAGZr2L/a1GqABy21dwG6fzvw1/lQL5evg/A+hYChG
X-Received: by 2002:a05:620a:a992:20b0:94a:ea8e:5379 with SMTP id af79cd13be357-951de3721bcmr6195885a.81.1797635194941;
        Fri, 18 Dec 2026 15:06:34 -0800 (PST)
X-Received: by 2002:a05:620a:a992:20b0:94a:ea8e:5379 with SMTP id af79cd13be357-951de3721bcmr6188085a.81.1797635194268;
        Fri, 18 Dec 2026 15:06:34 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:57 +0200
Subject: [PATCH v16 13/70] clk: qcom: clk-cbf-8996: vote the CPU rail level
 of the fabric rate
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
Message-Id: <20261219-cpr3-gfx-v16-13-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4804;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ajRsRfmnqDX9mPgUV8veKpSZ4q9gtQQt1qsyfaiTCWA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwkRwlBtxJ6Xt3Xd0wB37xjDCwDN/nkmbv2Z
 NgE2y7I4NSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8JAAKCRCLPIo+Aiko
 1SuCB/4xxgyYXV92ybUWUDGi+EfhWN17vnMqhLjLD2A5yt6h9U5TLpngelpGIaDa8MivI2TXRRQ
 sircYVSFOxce4kgjfP4gQlTR07fDrurnkCoFyjC4DAQ4n5BHMOKQeHAHKxiPF6FmZvsH5cmTQyS
 OKApX9CUK2vK7ExojjzzqHQlSjOPWMqyHboSOAzy4lLE8DpWtpDxwYmcUB0vKLdvKNCeAILgbLA
 we7VBee4TUEipK14PnUicfHkseh6gnfzJEhIs9X+G/dA/XS+7bxaqc3Ypw8MohgG3dkFuDl+iSF
 4YANNXwddFjdy3VuWGNRlb3IxOwz/z4Bpol/Zp3jUePOMriy
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25bc7b cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=YXTNFESgstmks8s8:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=upCFvEzc0AvS-2L3x8kA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX5airtkgsv0Dg
 DX1huV5+pqtosQ5fy3wRFA17L/r7k6hOpcv/iBwt9SU93/o2mm//0J7WpkOYfG2eLyF4vEFalu4
 vl9QEwMkD5H6uuNkdyQlSWLkHNLe1ac=
X-Proofpoint-ORIG-GUID: 3KzzmoNrwS8eA21G19uWFN60gI2NmjcE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX59PefagC/nwI
 kRIgWsiWPNx/Yio6JYW62sOy7RsbPALkye7sO9w0NA18disd8iER4/QtDwN8dOx7tfS76xWM1XI
 8lENDQILWzLxKd8EM8OoTpjmP7wSeh7KxalLv/QLb72qDk1e3oyU2lxlFEpbCFIyJMZrSZsUnhf
 jxpFPPPnXNxFVqFq+v2SruyT5x4imtk21YQ69wiKTM8bURgaoVvl/0Tw9BnP/GqtzM07QZB6t/D
 Phwwi190QZ+M1rQZ+Ggs7VFGKp2IqFaldu3XBCvrvYIRWf8V3SxvYwdf+pyF49BLzoQhVdhxygB
 bkKbmmq80MqVTZSAdOD0XkhMNjgumGO/x0JIfflkSUCJV8+w8koAQaTD/hmtl3NshNz3CdOYzgg
 0IDW+Vj4dXQX3dt4GJ4mdE1xdnhNNL3gddxQohwI5oE2uxaF4420jhVjpCyd0fEdFBbgQm3X6ER
 1DAvgn/Bj8T02q6sKEQ==
X-Proofpoint-GUID: 3KzzmoNrwS8eA21G19uWFN60gI2NmjcE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The CPU bus fabric runs from the CPU rail, but nothing tells the CPU CPR
which level the fabric rate needs, so the rail can drop below what the
fabric runs at.

When the CBF has a power domain, vote the level of the OPP of its rate at
probe and around every rate change: before going faster and after going
slower.

Not every part runs the fabric at the same rates: speed bins 1 and 2 of
MSM8996 stop at 1305.6 MHz, below the rate the PLL is started at. Filter
the OPP table with the speed bin fuse and cap the clock at its highest
rate. All MSM8996Pro speed bins share one table, which is not filtered.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/clk-cbf-8996.c | 127 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 127 insertions(+)

diff --git a/drivers/clk/qcom/clk-cbf-8996.c b/drivers/clk/qcom/clk-cbf-8996.c
index 1bedd14aa3b0..3a4de1d8efdc 100644
--- a/drivers/clk/qcom/clk-cbf-8996.c
+++ b/drivers/clk/qcom/clk-cbf-8996.c
@@ -9,7 +9,10 @@
 #include <linux/interconnect-provider.h>
 #include <linux/of.h>
 #include <linux/module.h>
+#include <linux/nvmem-consumer.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
+#include <linux/pm_opp.h>
 #include <linux/regmap.h>
 
 #include <dt-bindings/interconnect/qcom,msm8996-cbf.h>
@@ -207,6 +210,126 @@ static struct clk_regmap *cbf_msm8996_clks[] = {
 	&cbf_mux.clkr,
 };
 
+struct cbf_msm8996_vote {
+	struct device *dev;
+	struct notifier_block nb;
+};
+
+/* A rate above the table keeps the highest level */
+static int cbf_msm8996_vote_rate(struct device *dev, unsigned long rate)
+{
+	struct dev_pm_opp *opp;
+	unsigned int pstate;
+
+	opp = dev_pm_opp_find_freq_ceil(dev, &rate);
+	if (IS_ERR(opp)) {
+		rate = ULONG_MAX;
+		opp = dev_pm_opp_find_freq_floor(dev, &rate);
+	}
+	if (IS_ERR(opp))
+		return PTR_ERR(opp);
+
+	pstate = dev_pm_opp_get_required_pstate(opp, 0);
+	dev_pm_opp_put(opp);
+
+	return dev_pm_genpd_set_performance_state(dev, pstate);
+}
+
+/* Raise the rail before going faster, lower it once slower */
+static int cbf_vote_notifier_cb(struct notifier_block *nb, unsigned long event,
+				void *data)
+{
+	struct cbf_msm8996_vote *vote = container_of(nb, struct cbf_msm8996_vote, nb);
+	struct clk_notifier_data *cnd = data;
+	unsigned long rate;
+
+	switch (event) {
+	case PRE_RATE_CHANGE:
+		if (cnd->new_rate <= cnd->old_rate)
+			return NOTIFY_DONE;
+		rate = cnd->new_rate;
+		break;
+	case POST_RATE_CHANGE:
+		if (cnd->new_rate >= cnd->old_rate)
+			return NOTIFY_DONE;
+		rate = cnd->new_rate;
+		break;
+	case ABORT_RATE_CHANGE:
+		if (cnd->new_rate <= cnd->old_rate)
+			return NOTIFY_DONE;
+		rate = cnd->old_rate;
+		break;
+	default:
+		return NOTIFY_DONE;
+	}
+
+	return notifier_from_errno(cbf_msm8996_vote_rate(vote->dev, rate));
+}
+
+static int cbf_msm8996_set_speed_bin(struct device *dev)
+{
+	u32 supported_hw, speedbin;
+	int ret;
+
+	/* All MSM8996Pro speed bins run the fabric at the same rates */
+	if (of_device_is_compatible(dev->of_node, "qcom,msm8996pro-cbf"))
+		return 0;
+
+	ret = nvmem_cell_read_variable_le_u32(dev, NULL, &speedbin);
+	if (ret == -ENOENT)
+		return 0;
+	if (ret)
+		return ret;
+
+	if (speedbin >= BITS_PER_TYPE(supported_hw))
+		return -EINVAL;
+
+	supported_hw = BIT(speedbin);
+
+	return devm_pm_opp_set_supported_hw(dev, &supported_hw, 1);
+}
+
+static int cbf_msm8996_vote_init(struct device *dev, struct clk *clk)
+{
+	struct cbf_msm8996_vote *vote;
+	struct dev_pm_opp *opp;
+	unsigned long max_rate = ULONG_MAX;
+	int ret;
+
+	if (!dev->pm_domain)
+		return 0;
+
+	ret = cbf_msm8996_set_speed_bin(dev);
+	if (ret)
+		return ret;
+
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret)
+		return ret;
+
+	opp = dev_pm_opp_find_freq_floor(dev, &max_rate);
+	if (IS_ERR(opp))
+		return PTR_ERR(opp);
+	dev_pm_opp_put(opp);
+
+	ret = clk_set_max_rate(clk, max_rate);
+	if (ret)
+		return ret;
+
+	ret = cbf_msm8996_vote_rate(dev, clk_get_rate(clk));
+	if (ret)
+		return ret;
+
+	vote = devm_kzalloc(dev, sizeof(*vote), GFP_KERNEL);
+	if (!vote)
+		return -ENOMEM;
+
+	vote->dev = dev;
+	vote->nb.notifier_call = cbf_vote_notifier_cb;
+
+	return devm_clk_notifier_register(dev, clk, &vote->nb);
+}
+
 static const struct regmap_config cbf_msm8996_regmap_config = {
 	.reg_bits		= 32,
 	.reg_stride		= 4,
@@ -324,6 +447,10 @@ static int qcom_msm8996_cbf_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = cbf_msm8996_vote_init(dev, cbf_mux.clkr.hw.clk);
+	if (ret)
+		return ret;
+
 	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, &cbf_mux.clkr.hw);
 	if (ret)
 		return ret;

-- 
2.47.3

