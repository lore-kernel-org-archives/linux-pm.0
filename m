Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635281;
	b=xDPekXC017d7PuGV+Qygpo+P3O+7IOEexDBRioq0JKVGBStr3PFjebUuv0OFMUC2HRXR
	 uxCOrZ4S3lxMWdP2rI9HgKF/3WcTQ/QEvW4Q0BJ7Vm5/dyuHomklewdZETubszzH0g/Of
	 vGinIfVeaLymaGHtV6C9q0AD94rRcW99G0woU+Pyq8qbg4A86f36STF0czJXkORDAIIBj
	 GhEieRHq9bMTLARxIuKr273iAEUdzl2oHOo3yy/b8vFq87FsgEa2l50E0LAoVURcvw57h
	 sAGiChF2lkeCpvUKiLdySNdbjj6yyES5xHRRUbnd3v1etMeAZKSv2164FGPCTgXlxTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635281;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7TRCp+2VmkhRuxqCB7gbUxTT8orfSfk9gEs25F6qoHg=;
	b=V77Rd0MVMWxIynclueEOzmNK9UYHr4YdmLjBqPYMdQgGYSEMZZaOMPyP2ux288HIhKIG
	 2kidTzsH2O/7kyOugon1G/bu11up+7V1hb6MDYw2Ar3wds2LqHM+c2BewjLW04yI/GZgj
	 hYsd+uXxVw/2RI3QpOoHYSsGfpK8f4ZGtGwQkkKwpdT/uKTZgTM3qQ8GzTlY/TNTSvGHd
	 WTulu+D65Slwh2HNZxjN1O/vMRnw8b6/J92MamINvgusPaAFEQUUAiiPC7QoM6UG2nnJw
	 jXQDVZJmFzJPeaCCBTlCse9tgbrI4hQqshllPqOQ3neewDduMqtO9a/7tzljuZy5nWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mkpFCdIE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gCwx3Izx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C636D60A6F6E
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C636D60A6F6E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mkpFCdIE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gCwx3Izx
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQZP0331619
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:08:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7TRCp+2VmkhRuxqCB7gbUxTT8orfSfk9gEs25F6qoHg=; b=mkpFCdIE3GaqvYcb
	4jPXzTvLAjU3cyhJmY/9eekVtcYF9+XCIPdQ6Hcu/+UNg8gvPVTK7kxN9P5rgZld
	DcxSBxiz+LjSxmOmWS8TM6ft4hc7zGN9dGXV5wWicyyI9Mad7xJeBPhYn/9ZrZvc
	cqYpsx4ge2/5A2nRcBBH6EQbhbd5qXUy40DAI3Ew2Q0oWOBfKYB90VYbEy68TQj6
	Rao88KVkkEwBGI2EUuWLXqkMV/s2wLXPa8dkz0Yney+7cGxKE/sXy2RxRVwfPb9P
	Isu9gAm/Nv36LU1OaJMdsPnYE4KW8qVPS3e6WKDlrRl86Q0urnNlcD0bSLfaDkZh
	P2YG8w==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbry6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:59 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7dd82e1a896so137218137.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635279; x=1798240079; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7TRCp+2VmkhRuxqCB7gbUxTT8orfSfk9gEs25F6qoHg=;
        b=gCwx3Izx5tyERzE1XNHBlzXafI3EHd1uxxJ3tjQNlz5Xh3dgwWlJSyrwBM2y4vNzz6
         9LOllvqWRgphpUIZ1CbWXdNKRiYCFy46entR2nLW3ODHFoMhUXk+NeGqxNqxAdoWZSQt
         WWtSRb9A9uJUmEaBfyYQq5p+ninQASluC9Z3k/A5hHhD+Z1FNlsiYaxXdPiCbcKclkaD
         ZsmL3Pks9eYs/XNvCAQk/kwnUhzobLkajJKKM+oOHFaoSQEedWo1MkGeHvNxlNHry67p
         ECrPRXjCDoKzSAS49Oe+/SSxw3+k2RHoV4ly794ZJZryU5MVB9EE23K2r/oh8t+4x65g
         pL5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635279; x=1798240079;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7TRCp+2VmkhRuxqCB7gbUxTT8orfSfk9gEs25F6qoHg=;
        b=LWkAxMBZGuDLNeU/wMvApWnO14ulm6L4QQ2E78wsmM3AtkXYcy5PKx2ir3+wgpGx3s
         Op4QhrpS7pPXQjOS0NgSO3qgV8VMeYEr5txjrxOwhb1q3DxZdKt6+yzul46BkdVOSwty
         gSC9UJhEIgjpLC/W9+N7/07QqDplN13Iq9UNrRjtQpbP9l7fRiHhGKPHvyfX4IUF/gng
         zea1KC5JrJ/yrKJ3+Cu2eDxUfBdiEhqGP1uHxu3eIdbXbJjgPOcWgT95lywt/P2qkJaC
         4RljUgWffRe93r5W+SrCfTCNEwGMuN7Be5Hcehxx+rJ7fUL8vvBcxM16UGOSLUKoQcAL
         YIUA==
X-Forwarded-Encrypted: i=1; AL+hErGvkp5Ki7AHPcaW/ZEnCj5kJOyCiBnAvClL6VsRqnJhU2gWH2Whda14iAWLaVztDJkReWZdFsZR4g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFQcT7jcYIMXriksO4q1BY1nmrGssUJ6RrQBLVuRYA69tIyirus
	5hrNJz7hM9qQ8fHM7VTeaKqO+DvKibsxF8fzKMpZwxEnS4+ZVeUseJ5znvgM6H5BM4E6EWZzXqB
	uWA6fgkGKfWZ1imGglUo0nKP6MhIGmtDI8dVkvT3iRH+psSJ1FBggI5s3wKyldQ==
X-Gm-Gg: AZFdTZdnyOkRQurTyrtsjeCbHQpPyvhTxDJAxqiKml32yMJP+QBHIRf7l04x+GTEflD
	awGobj/7rxvMdr6cWHmQzDHcJCM0zkuAdp4ElqFhkEla4fu9/V4oa0ivcw43gPnmQhH6ma/q6Tt
	+OzzCVqiqz9ILlRfatnawEkSna5lWkAZvthUQa/sY1bd+mV15XxPuUqfjk8Q5RQ++dEJ/PX0jz1
	KflCKquw3BCUtOpSt1QbjxIBKUivHZKaVGBBTKPCX6bYMsQppizUNq/MRsNmBb4k1KJ9C3Ga538
	2zWHjgzmRi530TNz1zD9FxABwsTklBl+mrn6j9D121HHPFl0ff8Of3cRvRBrYQnVfMaUqdmlga6
	oLvFwdakiMmIi0oAXBxkSjHLVn/MgeB5A/Bz5Rp7D7d6lUFa8v16SbV8nqPTRgqa/fLjnlZZECf
	qrWAYvRKmDaxlM89SKG0fHD8vdNbufdVibLsDOMZJitJNAuAlbOLvWlnW4TBwR3/OntjW/Ebev
X-Received: by 2002:a05:6102:688e:b0:7db:2005:4c14 with SMTP id ada2fe7eead31-7dd90909887mr62593137.33.1797635279244;
        Fri, 18 Dec 2026 15:07:59 -0800 (PST)
X-Received: by 2002:a05:6102:688e:b0:7db:2005:4c14 with SMTP id ada2fe7eead31-7dd90909887mr62586137.33.1797635278815;
        Fri, 18 Dec 2026 15:07:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:30 +0200
Subject: [PATCH v16 46/70] MAINTAINERS: Include new Qualcomm CPR drivers in
 the file list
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
Message-Id: <20261219-cpr3-gfx-v16-46-1c47a84870e3@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzk@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1268;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2Dr1j3PoD14ai6BVn1IbGo6xj2IvutukedjdfoHOKgk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbw39n81t2XhNaaLr0ccQcyQHS4COrDBKkWg4
 Evi9pFSKIKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8NwAKCRCLPIo+Aiko
 1UkuB/9PZNDyVtlHx8XUdBll3RMNY/2syVqu6dvlusDdZSk5AFJzd+5EI+4lNvswrA1ewsvRu8s
 0CtI50Q/VgYcE1Of/ZZqAldSDiVZvAQXv7WNJqxIl92MAljhyoyEVUVGaimO+buluPBhYJpUssZ
 zE2B98OZWo1tQH5nfHVTKRa+MXs8BQwtpTzVRewMjrV2mn1ThE8Yf5c2GVoxRwHEJy8hTYJfp2L
 sBybEDjhGEv4TcUItcK+Z1cTSHdYQwvfHGJ9qYsR7vezcHmKVd23XByDZwglQAc11regNW24GKS
 bmBFKZEePVohVLW6oQ2AqmR6YDepGWhIw2wFQ2MRI6Tg2Nu5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: aMZPIBcnYvo1HqQc8vcRCAo01XCoWV7b
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXxmT5aCUIFk9g
 oBaIzcxluLc+FpnOGo9B5SH1CmgbfpCzL57mCiLvJOtaFRUW7u1pRmRUcBds9zcRZ5tlQMSoHT5
 Oml4XPUF/bcrVTfP1J3vlmDdctgBIU4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX2EKD6x+HU9Pf
 ma9+C/BC3imoRsdVVpjZKfRq1BTIsD5sdW8ILZ7y+ddApQdidn+aCrqy7zCsAWgqTJmt7qakiM4
 /Lenw0slDlzDYOJb76W3Guwt6O0q6GQiEhAyXPhkEjbcrg2xGP9gA19CGmrgw8Cys/TUJnN9QDA
 rPKMHxzeTqaIKM9C0iUYHymXna2EDHi6HtUotpefSh6TOsHobOuPUXwZstwgirhGwNFMhH+OVAg
 M9HjD8MivJIfdIjbyZO5elkOR4sqg3wymcZ1i5a+y+lpoTydc6nSIYKbnhP/HGq0WpKhraFfWq3
 4KODL56iFGjO8GLD//Ok0GyLVn15ARpFLwFcHkXbs8eRGeOsZdAxCUWXA7vVP7vFwz/FdPR4Ylc
 qEmaR3qyn+AgJyy4TMjljLBRPl4xMSDZZD0MHEL7ZrYuUMp9oCUEdqrcmtamT31/ZkbJk1bkhpF
 7TI5vVkyfxrOrO+HCAg==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bccf cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=9JzLZ8vFzxP9H69fwZ8A:9
 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: aMZPIBcnYvo1HqQc8vcRCAo01XCoWV7b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

From: Konrad Dybcio <konrad.dybcio@linaro.org>

Expand the Qualcomm Core Power Reduction section to include the files
concerning CPR3+ support.

Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 MAINTAINERS | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index fa56305fd424..42255b0ee9c0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23444,7 +23444,7 @@ F:	Documentation/accel/qaic/
 F:	drivers/accel/qaic/
 F:	include/uapi/drm/qaic_accel.h
 
-QUALCOMM CORE POWER REDUCTION (CPR) AVS DRIVER
+QUALCOMM CORE POWER REDUCTION (CPR) AVS DRIVERS
 M:	Bjorn Andersson <andersson@kernel.org>
 M:	Konrad Dybcio <konradybcio@kernel.org>
 L:	linux-pm@vger.kernel.org
@@ -23452,8 +23452,10 @@ L:	linux-arm-msm@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/power/avs/qcom,cpr.yaml
 F:	Documentation/devicetree/bindings/regulator/qcom,msm8996-kryo-ldo.yaml
-F:	drivers/pmdomain/qcom/cpr.c
+F:	Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
+F:	drivers/pmdomain/qcom/cpr*
 F:	drivers/regulator/qcom-kryo-ldo.c
+F:	include/soc/qcom/cpr.h
 
 QUALCOMM CPUCP MAILBOX DRIVER
 M:	Sibi Sankar <sibi.sankar@oss.qualcomm.com>

-- 
2.47.3

