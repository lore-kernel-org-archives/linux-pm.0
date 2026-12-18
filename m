Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635263;
	b=0LtdGJagk/GKeu/cgXqK+x0OBclcyPLacYgh5iLiZ8BOltFhpARo6wr0BUwx/D8vhg9T
	 HnWR+7W/hp1cOkEFltMZfB5CH96xdMxtyWI1ZCTs3+dGxlLrcHt15PvitxyNGKfupI3w6
	 TKuhM15gt7AYl1XASfrx8CCcTfE5UogdEoZNMkdJC8KFG5lhv7BhO2UfR2MIqQ405FolP
	 vUtuJfIcnGhN9UtKJkM3BcPPWSARDl6cHWPPUto3BtEaNJUOKI+DCPgv0TnnmIZLKD+1X
	 opkky5x1NcfqI+65j5OW1QKhdnqq6gheN6Cbi7W6VPd2iEB5LRUHn0x4/28i65TzIcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635263;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vd1APJQHPX9aJ7mtB9ABhQ9MECejdUtxDVosKjdc6Ak=;
	b=Ie6LeZTucuxhX8B483ti6jVq8EHe1LSAgUl+f9jG6CExNjCGSV6nxHLg7lyDqSOf8y1g
	 eAKefQ8+RQ171JHiBVzOC3IfMS9FxctDgPBeNKAf0Fjjnof628HyfR2Iumn301mzXi9tZ
	 o6B2RBLz6ZbitanwvVO84aK5t/zvWpjMTVwQLl7RO2SJLmCWzqsksAwsClEAoHGzNLkib
	 7qGg5q3GAiqdgDE6M1KUIWmOa1ulX2MSXX5yXAM0LUJEOOfSLmEJtdL/u3qEhmB7lULMH
	 SSdHIQsfY/tbqiQLWpNjT+62A4X5hJmwrPNhf+5RjEiQljRgy4bRpANHOw6iFcZyNsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BpDn7WHg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CGwaElDN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF5860A3822
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DF5860A3822
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BpDn7WHg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CGwaElDN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQXBN2144153
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vd1APJQHPX9aJ7mtB9ABhQ9MECejdUtxDVosKjdc6Ak=; b=BpDn7WHgguk1mrEi
	2TtzQCtbS+SgFR+vSWtB0MEdNtYg27tw0fKllLy1dNUmNE+1j+ubL5Rh+lksl4Xh
	+ec4zYCpQkk0OprSn24uCBDg8zlFETrroSfV2CSvKZODbGzMgjXrCGjGJLP713Mb
	kawXXsRhyCfqq+Tbo3uCtrOAI1L1f/1nSD6q1lrqSvBHsBfTecnJrxxaFeUm6vQT
	mdBJ3bczghd6vaf+/2ABtuLUODi02Pxi3zqOcdvnqL8br/JaunOQZS4CrueD/EJp
	oKFp8m/j8ljcFzPDkKh/3d0vcozh2Q23OOPo6C9KvdRmOUVpWQapa4UaTEUq80tA
	AnrbLw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve1ey1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:40 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94960131b4eso522111485a.3
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635260; x=1798240060; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vd1APJQHPX9aJ7mtB9ABhQ9MECejdUtxDVosKjdc6Ak=;
        b=CGwaElDNw41njK9iZB1WPx33YwLOGZlOJyn6adIrO+1j34JRTaltLfRFkG+8LJFXPb
         JaHKVh7GEGocu8bidjlZLapjHHDfsMIzQTLU1rtC500QYSQcLl8bda3kXdlSPNrh0cMm
         wUsLgBLpbY04IhjEh0DdaFCobdMVUMmP4ehx5RSW/hiSKxvkId/blzz9qZTxi9+CwYFA
         8zwoRW7eo98i+hzmjDNtvIs0MLUutHFJcv2zgJetcl6PY0jVcgoz0458IZQqvVNlJqVP
         uUL76F8jYj1S0CFThHC40BIuivzPMDSkGNbRxjlp/KmCa/b/h8XoulwW0XRD1pRfOBQU
         Nyfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635260; x=1798240060;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vd1APJQHPX9aJ7mtB9ABhQ9MECejdUtxDVosKjdc6Ak=;
        b=IOgA3uHEYdy7XNTYeOzhlh0s0Efbyhx56d+n+LBftb3mw4+jtKNecyN+ihhvS3dMsd
         8C3S2C7pOBjCGFy+uo7ErGPcJygRjUSlkX4w9OjBKHZMQIJWrzx3O4kLTLuolDvz2nh3
         1RbkebmvwIfdwKJs6kvcOORldEgEzNqg2VnxdeKnrzmmI4E88AaPvTMm+WtTGpK5tLUS
         GuTiIfRsYxbpjlbFYzMKcRIy8jtMQyq6O5CuR9oqhyGP+XgJbbUtnnDzY5Nl5DsxPYWX
         0zXnrCXTdrkkf9X2i6ls6NsRoU7aCdYjH9lg96UF+STmFJlR1LRecXobnREzeQUteWc+
         rAEQ==
X-Forwarded-Encrypted: i=1; AL+hErEv7mmxuiBo18iZx0kI342MCSE5F8DXEIOLip7cmICMJvii997i+W3WuscmGEZlyJiB3lsEIDlrLw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEFrKiGi4qzIPL//maIsdoTYoItZ21JbdcLgdoM1yBUg5vToX2V
	qKaCPFwKVxSlcRQSbZ3nHNczPKBUcc205cnFyW2fhWfczNirWkl0M3zj5BpI/VMmYTnCyft/f3T
	GAuxvIVCIXzQ2suEIS+tujyDWtrVSBy3eaT9nAalXRLxBBzHwOKntuNczgE8MSQ==
X-Gm-Gg: AZFdTZdirBYlTzmCtqkakcToCEtGTRNu/TV55+rLAQ/tjFybEdIy0mh3DA9j9sS5M/2
	RSQy1mzZN3ED4KaxIxy91yyE3cITDh2U4BjdMH9ksps87U+hvO4jAPqAnyNhdn1qHyfA4zPG2X2
	DbmRkMzGZ6mMGjdzZKdKK7FS7+uluQ7QRw2GuGOvNVzP0zG+b7i2nYkGldkMUg0qGt5JVPcdpOG
	gbBi9C9zgJ2s3VELq6Ax/nLGH7wY4BNK0PpPMnqwH30TV/YsQqNS+zRuUdOUIBZ3/D1X+UnRiNy
	uDg6S1AcPX7N9bLwJ7JZR0ogz68bjWu59pixSc7Fhk/35e/BKTbo3R9llmQm0Yvl10chGqQvSlP
	aQyhrp32nOw+4Ar2m3dt/4sfL+KrWzUCiWLgkEEbyjLa5GeQyXj4duSXwkCWptR8L85UDELFNgl
	RJSR2vEi/gZi6mZ6eGVtnHuG+b2ZTtd+dZIr8x49OVf4C/j0VAMYiG3pmH5ZrSiWdDZdvnl9rO
X-Received: by 2002:a05:620a:40cd:b0:949:57b4:387a with SMTP id af79cd13be357-951e187550bmr3190485a.36.1797635259402;
        Fri, 18 Dec 2026 15:07:39 -0800 (PST)
X-Received: by 2002:a05:620a:40cd:b0:949:57b4:387a with SMTP id af79cd13be357-951e187550bmr3181185a.36.1797635258791;
        Fri, 18 Dec 2026 15:07:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:37 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:21 +0200
Subject: [PATCH v16 37/70] pmdomain: qcom: cpr3-gfx: apply the MSM8996
 fused closed-loop offsets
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
Message-Id: <20261219-cpr3-gfx-v16-37-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6022;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8KBM5QdGUoP0s12AYlIkD3AN7DpmTf4Ikz4vxLwwQZs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwyN3cwaCqYe8OTnvSx+m8/lLd2Fms/pyR6l
 zzI4wBYmQSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8MgAKCRCLPIo+Aiko
 1RytB/0Z5i8ny0SyRuyxvVcHsDGXAGBfOFrYheHCwIScrhkSA59eV+oet7D3jXp8H5EWpAxu25X
 AFYdCWUKzyV6wIbWriAxXHxJU0Nv5Tgl2lebjD3wOiL4Nz5XMijpWeonaxDwpTrGBqyOgNsNTrX
 qqMxQtkek3kbrMqKQERLUWCODUSBcA90VsVvl4iY5j95k1j9hffIIOE3rZnX3ENcyIhZyuEDcit
 MQcduZGNY9PD50K+pw0no58hCsF88hNDq3rFWLkwimzemM+l0fJq65jnPGpwKZQr8EMEUHvA/44
 XtaHqUkcE6ZwEnLgy5sgcdPHKPS+rAvL3nWu5x0T62f5SN5K
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25bcbc cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=GbzfCCj6Ime0ioayhXoA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: 2mVjoxAUwDp-4YkewgTIONlyBYKzRdVH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX5yCrlrpM5JbK
 4G4ab2smZ8NvFsBZWP6gqAU+OqlATWpePUa9JvTMIZNxKgAjHo3yPfpC7LI5UekSD1BhT8QJ5iH
 FeclYRV7ABRZKyT56DIMaYlmOjLbUxmzTSQ2McRx1K+83rJfsLrqkLS8QXgrlY4D4vGYsej9ifV
 VA9Fhf/bRlLHrBdh9R5cgofjaGPnv/wmwJo5heFn5uovqCxDWpVyfJIXt6qTiXnqnzdVn8JuYre
 cEaHSBbrTrrH7IQgXlLQEpzprhvONzWPryEaVmgRGeoAdzxVybWLqwz3CXhjk6moirp+AVbmhaT
 4dPCmt83dYv6hf8Y+Ye5KlvZLOKN8UOanZ/yYaBOSt0ZJC+d4KgmPe6GgDQcEdiihzxCip58wjA
 Pdhws3ipw9VBHvGDmof6gxMurlN0QkeFfFltqo4m4ZQd16qwc3dIOhl3YO+cGNzU/ZNhvidO4Kv
 IN8L+mZZ1bUfCANooAA==
X-Proofpoint-ORIG-GUID: 2mVjoxAUwDp-4YkewgTIONlyBYKzRdVH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX9NaB734I55xj
 fHcZDvuwp+7dAgJHjkAfIhHinOKiJPCFAZI1wn/qxFMBrVkZ4Iu8dK0J8tknaV60g8mhFXBSDdc
 Y9z9wvqCY1SFWv9ackxs11YiZ/NdrRA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

From fusing revision 4 on, MSM8996 fuses closed-loop voltage offsets
for the SVS and Turbo fuse corners of the GPU rail. The vendor driver
shifts the target quotients of the 133-401.8 MHz corners and the
624 MHz corner by them. This driver ignores them, so on such parts the
closed loop settles where the fuses say it should not.

Read the two fuses, 3- and 4-bit sign-magnitude values in 10 mV steps,
and map them to the corners they adjust. Like the vendor driver, after
shifting the quotients restore their order: forward from the bottom
when an offset is positive, backward from the top otherwise.

Both offsets are fused to zero on the db820c here. Forcing them to
+10 and -10 mV moved the corners by the expected 20 quotients.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr3-gfx.c | 91 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 91 insertions(+)

diff --git a/drivers/pmdomain/qcom/cpr3-gfx.c b/drivers/pmdomain/qcom/cpr3-gfx.c
index 765b133b6d65..9fd7d2470e5d 100644
--- a/drivers/pmdomain/qcom/cpr3-gfx.c
+++ b/drivers/pmdomain/qcom/cpr3-gfx.c
@@ -68,6 +68,8 @@ struct cpr_thread_desc {
 #define CPR_GFX_LIMITATION_UNSUPPORTED		2
 #define CPR_GFX_LIMITATION_NO_CPR		3
 
+#define CPR_GFX_OFFSET_FUSE_STEP		10000
+
 #define CPR_GFX_AGING_TRIES			5
 
 struct cpr_cl_corner_data {
@@ -83,6 +85,9 @@ struct cpr_cl_corner_data {
  * @volt_adjust:       per rev-group, per corner closed-loop adjustments
  * @rev_group:         fusing revision to @volt_adjust row
  * @floor_range:       per corner maximum floor to ceiling distance in uV
+ * @offset_map:        per corner fused closed-loop offset (1-based), 0 for none
+ * @offset_width:      per fuse corner bit-width of the offset fuse, 0 for none
+ * @offset_min_rev:    lowest fusing revision applying the offsets
  */
 struct cpr_cl_desc {
 	const struct cpr3_loop_desc *loop;
@@ -92,6 +97,9 @@ struct cpr_cl_desc {
 	const int *volt_adjust;
 	const u8 *rev_group;
 	const int *floor_range;
+	const u8 *offset_map;
+	u8 offset_width[CPR_GFX_NUM_FUSE_CORNERS];
+	u8 offset_min_rev;
 };
 
 /**
@@ -167,6 +175,7 @@ struct cpr_drv {
 	struct regmap		*tcsr;
 	u32			fusing_rev;
 	u32			limitation;
+	int			offset_uV[CPR_GFX_NUM_FUSE_CORNERS];
 	u32			last_uV;
 	int			fuse_level_set;
 	unsigned int		vreg_step;
@@ -572,6 +581,47 @@ static void cpr_cl_corner_init(struct cpr_drv *drv, struct cpr_corner *corner,
 	}
 }
 
+/*
+ * Apply the fused closed-loop offsets to the target quotients. A positive
+ * offset may break the increasing order upwards, a negative one downwards.
+ */
+static void cpr_cl_apply_offsets(struct cpr_thread *thread)
+{
+	struct cpr_drv *drv = thread->drv;
+	const struct cpr_cl_desc *cl = drv->desc->cl;
+	struct cpr_corner *corners = thread->corners;
+	bool increasing = false;
+	int i, j, off;
+
+	for (i = 0; i < thread->num_corners && i < cl->num_corners; i++) {
+		if (!cl->offset_map[i])
+			continue;
+
+		off = drv->offset_uV[cl->offset_map[i] - 1];
+		if (off > 0)
+			increasing = true;
+
+		for (j = 0; j < CPR3_RO_COUNT; j++)
+			if (corners[i].quot[j])
+				corners[i].quot[j] +=
+					cpr_quot_adjustment(cl->ro_scale[j], off);
+	}
+
+	for (j = 0; j < CPR3_RO_COUNT; j++) {
+		if (increasing) {
+			for (i = 1; i < thread->num_corners; i++)
+				if (corners[i].quot[j] &&
+				    corners[i].quot[j] < corners[i - 1].quot[j])
+					corners[i].quot[j] = corners[i - 1].quot[j];
+		} else {
+			for (i = thread->num_corners - 2; i >= 0; i--)
+				if (corners[i + 1].quot[j] &&
+				    corners[i].quot[j] > corners[i + 1].quot[j])
+					corners[i].quot[j] = corners[i + 1].quot[j];
+		}
+	}
+}
+
 static void cpr_gfx_corner_aging(struct cpr_thread *thread)
 {
 	struct cpr_drv *drv = thread->drv;
@@ -701,6 +751,9 @@ static int cpr3_corner_init(struct cpr_thread *thread)
 		prev_corner = corner;
 	}
 
+	if (desc->cl && desc->cl->offset_map)
+		cpr_cl_apply_offsets(thread);
+
 	cpr_gfx_corner_aging(thread);
 
 	return 0;
@@ -823,6 +876,10 @@ static const int msm8996_gfx_cl_floor_range[] = {
 	70000, 70000, 75000, 80000, 90000, 95000, 100000,
 };
 
+static const u8 msm8996_gfx_cl_offset_map[] = {
+	2, 2, 2, 2, 0, 0, 4,
+};
+
 static const struct cpr3_loop_thread_desc cpr_gfx_cl_thread = {
 	.sensor_first = 0,
 	.sensor_last = 34,
@@ -852,6 +909,9 @@ static const struct cpr_cl_desc msm8996_gfx_cl_desc = {
 	.volt_adjust = msm8996_gfx_cl_volt_adjust,
 	.rev_group = msm8996_gfx_cl_rev_group,
 	.floor_range = msm8996_gfx_cl_floor_range,
+	.offset_map = msm8996_gfx_cl_offset_map,
+	.offset_width = { 0, 3, 0, 4 },
+	.offset_min_rev = 4,
 };
 
 static const struct cpr_desc msm8996_gfx_cpr_desc = {
@@ -1323,6 +1383,31 @@ static int cpr_gfx_aging_init(struct cpr_drv *drv)
 	return 0;
 }
 
+static int cpr_gfx_read_offsets(struct cpr_drv *drv)
+{
+	const struct cpr_cl_desc *cl = drv->desc->cl;
+	int i, ret;
+
+	for (i = 0; i < CPR_GFX_NUM_FUSE_CORNERS; i++) {
+		char name[] = "cpr_offset_voltageX";
+		u32 val;
+
+		if (!cl->offset_width[i])
+			continue;
+
+		name[sizeof(name) - 2] = '1' + i;
+		ret = nvmem_cell_read_variable_le_u32(drv->dev, name, &val);
+		if (ret)
+			return ret;
+
+		if (drv->fusing_rev >= cl->offset_min_rev)
+			drv->offset_uV[i] = cpr_fused_uV(val, cl->offset_width[i],
+							 CPR_GFX_OFFSET_FUSE_STEP, 0);
+	}
+
+	return 0;
+}
+
 static int cpr_check_soc_version(struct device *dev, u32 min_version)
 {
 	u32 version;
@@ -1417,6 +1502,12 @@ static int cpr_probe(struct platform_device *pdev)
 	if (drv->limitation == CPR_GFX_LIMITATION_UNSUPPORTED)
 		return dev_err_probe(dev, -EPERM, "unsupported part\n");
 
+	if (desc->cl && desc->cl->offset_map) {
+		ret = cpr_gfx_read_offsets(drv);
+		if (ret)
+			return ret;
+	}
+
 	if (drv->limitation != CPR_GFX_LIMITATION_NO_CPR) {
 		ret = cpr_cl_init(pdev, drv);
 		if (ret)

-- 
2.47.3

