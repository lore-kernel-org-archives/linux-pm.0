Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635262;
	b=F8g3yfcQKqi3csazNLst28ueVmPCXa9AN92x7K6dUfPNhz8k+oSK4XJoLJN/iFUyIrul
	 wSjqHefvEfWoChdHOJtAYcDZH3TZmLFlxlOtBo2PZVOiOrfaMginqA0REMfBQIDvl2w71
	 nooOTzfAAn70OXvso533QeqtOASTwrR8hy8M3278Vi6+MIu/RzMpTzqlZsQmBXuH0Wj7N
	 hqm5J6rhd+908/W0HbmUK3KKx1j9TwyPdfs/NB0s9NKWjiv+5SfBvQ1TnRyT4o5X8VB/2
	 XhQAPkNgWjy3vzMlcmmpw/RUCxATIdqeOaB/pC5TCX3LLOmfrLug78MWsbsnNi3o1ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635262;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c0M/aDEI9Ds70MuRuCf/MaN5D1yRrpmFkQhwyJqFjqc=;
	b=ppVorQCwhUZ63gCs8PwRvevjtxcfcbIv7/NVB8csg/h1i/s4EZfbansbi9sBFPK8fGW1
	 yvY7rxL69HGsr5V1EQGbUxxJgG5Iq0IKkI6iInUcMiElMJ9/q40bRvoP8hKc8cJUoWeoY
	 WNCnwSSO9EIRTXznTd0I9pjhEIpCmLQNyf7/7qKWup1Rw7UqzX9MTl5QmvhwFJ2FzQt/8
	 uoVzCgl9RyCTCDlVEmABVQDgCZ2IIq9cuNkOqUm3hYLhF25ft9f+4h82VdTVkbo626aYZ
	 1VH6qKxeORvamAUNkOYyciG2tjfdADA79dUyzUb7PCwthR++MYeB9tgERrquI35izOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NAzbQYpj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bKI0wnIY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5164660A3811
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5164660A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NAzbQYpj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bKI0wnIY
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJXIqC3158647
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c0M/aDEI9Ds70MuRuCf/MaN5D1yRrpmFkQhwyJqFjqc=; b=NAzbQYpjARl5fhH3
	GU/2ud5PGruHmsPbi3p8LirpVpOGXSNgTIA8UUCJ8tMOVO32eRO9f4wA5LvLZdZ7
	j2cocbR+TssCmppVeb9eAg6staHdKExVkTOexA2D06gHzXZ4Aw7jy3c9x2aIcFx8
	bk6miykrNqLPnzdt8Pk3Z1fnMRtbjH2kfjkFHxVhNQdNiDBNVxx1F2tuM6BlCnUN
	UNqJqh5Iiji9TsLO9piX7muFpU0kuXlecHF5U7KBmXgNDVtzxHXhkYS9tDwG3Zn4
	8HEFz6i7xRVSbmEKVENVJiR46sTl2gcCqLxuAOsN1ZQYGbmnQHcgNWYO4L9P2tqh
	kXKyyg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb3c8m62-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:37 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602bc25cd4so33588531cf.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635256; x=1798240056; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c0M/aDEI9Ds70MuRuCf/MaN5D1yRrpmFkQhwyJqFjqc=;
        b=bKI0wnIYUoQMvvFX1Wir8lz/V7jiMbgwz0aF3dx5Na+7IHZqrNiA/WfCC7pk0x/FJ9
         Xl524LE2M14Hhn7ktmd+d92Spc8+yxrpJuu5I6Rw9eSWH8mWZjFKQTPKLFFGNTJtjb1f
         Rqv6qkFT5o7V6IE+AMPwDUh5RJc8QDry+TkcLF4fhmOPa3xMBHwoLzTlZKyHlQ0jbZw8
         zfMCWA1mmXU0YDdgh8727gXE8/0/Mup1HP2JUgD/xuF5ewoDSXZi4M8hUAGph4hXam1x
         x1jTvVyWy+kaWEwb4TrGYYvTzQNPlFOKZ21z0lAM1MA/snkicxJD4j9tCFNOXxvH/w/7
         5gOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635256; x=1798240056;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c0M/aDEI9Ds70MuRuCf/MaN5D1yRrpmFkQhwyJqFjqc=;
        b=ZZE0xVnrMcnu2cbmMyHtPLU/UxTgTWLLi1Q9YoXZRrX4u0UiW428VMrQHr0C/009+z
         lg7iLmniQPpfa7UJt35VXEcQAm5qcBbRwtcDgF5SFK3z/kc8u1LVWqyxAjrkl7pMn37d
         Z7J6rzaGG8z4ALiazxvCODxyywv4dUEakLTm8lqkogJH9e2qtgLzirdy4J0VkzDbftgs
         huLZ+nqUDSHYxfvghdrfmvwimsj3IVt1H9sfoWm8QM7RLDaAeH9SgIhKfOhvCPKO66M7
         xjR/J+j8jqaBpIV/DQ8Hmd50ewtzf3D2CWz5CsxSYxOy2NjMJFcG1R5k+itZzsha1DZK
         OhOw==
X-Forwarded-Encrypted: i=1; AL+hErEUAOpdtIc0zi4pI/mu5kQJTnSysSU3tGRQzPDd3JdLsCF4wjy1hxAN52FMgczduPV+zgsGuQ1mTw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF82kTarHJbYeZ7AH3x7LSanlbPR7U9EEkbd2waPV/m+UTpF3WM
	7/WeBNbebCk+IfaUv3WkOey5/o28OvHpgaf3TMCp9F9Ol0sYKcMCLUK2pfOEP44IYlWke3bRFPu
	1vlnZbj4ubxnQ4w8wjbo1CMMzNwePBYurlt/frQl9T8IVWEomD9r3mpfDbFeNRg==
X-Gm-Gg: AZFdTZcv2UdijzDvktYJ1p0hKw+PTdnlRV+zBwM3PgiRWEo6qL+k3BATFV1Qr5vOVbQ
	Tzc8GMuGWCa4dURE36ARSVzUrvBOX9z9O5ab+qxWSwdMlKThinVWfDP42DIQdgmhaKG1Ok2JD4G
	6mfUwzRdVwBogzhsqOABilNHT33pFMWuyoMyk9XBFIczjVnoGoAu58w/HV/AoiLDQCfvZhfCpu6
	lWxR9vwU/hrrp9E4bso+l4jqb2L3kkHZX/zDX43u1R+cIDs/I9oTKqyf1foijb4f1l80Q8e1cn6
	uZqkoDp+uMS7jdnDj/k6tjs/Su+qKsTJ2DZ94DHqKi3QQ1n6GiXFu1RGPsYcilntrcn2xeUAi98
	5wfYuP1kx1wn9esm8Eygjl/B24kbMZz8HxVsX6LIIyWqK0TgNgxaIZOfmQ7m/dONqv4oUiDYAuf
	WLfMs4ptXvbiCgAHH+zQj/AiGA76R+sgCFrPGqOxRifNEp83blNfFd9LQbt0yKt2w/yJaB9qwr
X-Received: by 2002:a05:622a:1aa2:b0:560:66b4:27b2 with SMTP id d75a77b69052e-5606a47eab0mr1364051cf.8.1797635256132;
        Fri, 18 Dec 2026 15:07:36 -0800 (PST)
X-Received: by 2002:a05:622a:1aa2:b0:560:66b4:27b2 with SMTP id d75a77b69052e-5606a47eab0mr1363071cf.8.1797635255398;
        Fri, 18 Dec 2026 15:07:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:19 +0200
Subject: [PATCH v16 35/70] pmdomain: qcom: cpr3-gfx: Implement closed-loop
 voltage control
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
Message-Id: <20261219-cpr3-gfx-v16-35-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=17238;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=YZ28FWImhJjhztw2ZhOD+VEFRdvM8gFhvbQh8DX6n9U=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwxZ5viQELk8EbtWk3JVKxyvDeu8cw53jy/l
 Cf2WXfD2kCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8MQAKCRCLPIo+Aiko
 1aVOB/9pyOzvPFirmllIO+mEp5svPke6EXpvsFta1USx6PaoonufwfGk7RyNe7aOadUMdFi3ikg
 UitWASUWIsRhWB/hmAGW/rGeOzkpHZ4j4Tp5nxkFhhyepkQigQs1UM2+iPlRyFjUVlJAifUgsVt
 xqIPDaK5FW/9Ys2XYDBAKVPLzhhDjX9C7PlC/mNHUwAhNIAZiY5uMze0CwAXDmGbb84j4R37vAr
 SNgicAK+vAKIYlRXW4SrqZi8NKiobKwR8HeKtkIYwh8q562CTahVMcKiAWC5QDqWWNAWO3ps81x
 s7UnuqUE6jbjV1Zn1PbrEYTLfQC57C1roiFqDIXaGpnOmkZB
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: c_KQ1NRhc_8YEXDX-Q8U2d-JEjLZgjh8
X-Authority-Analysis: v=2.4 cv=Sa9i5fRu c=1 sm=1 tr=0 ts=6b25bcb9 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=jeflojc0N-idH6wTKygA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: c_KQ1NRhc_8YEXDX-Q8U2d-JEjLZgjh8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX8+l66jTiymUH
 B+2byvjAn2FK2jeqNZztpULcDS/3lygOyUuR7d40PVQinlgMgvLHiqb23sDwdG86sFK/fYpKkxT
 XLlNlrMU/sUtVWjFULwDEaQV4DCxTh4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX8OhBaiIDprJB
 FQsLkGTV2VuczTkGJPSfmjyECZv8whf7Wdj+JjUH8g1a0IwcDI2WrpASakDeRLNVemo/vm7waQA
 DrX3x4A5eufAKYnuO09IUb4qRYAzs1gVBDloUgkvhtOeih49kkOI7vU6rhtKu/k4ftJSPkgXIGW
 pRLk4EBioCkO6qkoOP8WBRMiTya9XpBoSVNeL5r4cKfwx/Llo/WGbZdZNJREaqo6PzFfNf0GSPI
 RhqOdLgFWOAYv3rpMDejp6ZAKEJafxciXGRwf7+XzCAC7ftSx5RKKUu4fu2ALNQXONde+YllF0z
 DDDaeBO3O0NtDgEuiOvQr9gLPVTQXFVwWAhODy2tEqWbg1EqM17Avy9QKnxxyvYwLtlYXFfcf2+
 JEvcYA4iXSJq0Erygy+u98l5ajK4DaqPfedQoxp3mLta2/YBszeXoY2I3wdKbaF93XwPZf8U31f
 ApcUUaakdN3qLHSwHpA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 malwarescore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The open-loop voltages are worst-case values. The CPR controller can
measure the real silicon margin at runtime, and the vendor kernel uses
it to run the GPU rail below them.

Run the shared CPR3 software closed loop on MSM8996. The GFX rail fuses
no target quotients, so they come from the per-corner constants of the
vendor kernel, adjusted by the fusing-revision closed-loop offsets and
kept non-decreasing. On each up or down request the driver moves vdd
by one regulator step. The step is bounded by the open-loop voltage,
which acts as the ceiling, and by a per-corner floor below it. As in
the vendor driver, the floors are rounded up to the regulator step and
kept non-decreasing, and an open-loop voltage below its floor is raised
to it. The settled voltage is remembered per corner.

The closed-loop data is indexed by corner rather than looked up by
frequency, as GPU rates need not be round numbers.

The loop is paused across corner switches and while the GPU has no
vote, and as in the vendor driver the controller clocks are only on
while the GPU votes. The controller keeps its setup while they are
gated, so it is programmed once at probe. Parts whose limitation fuse
rules the closed loop out stay in open loop, and so does MSM8996Pro,
which has no closed-loop data yet.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/Kconfig    |   4 +-
 drivers/pmdomain/qcom/cpr3-gfx.c | 369 +++++++++++++++++++++++++++++++++++++--
 2 files changed, 353 insertions(+), 20 deletions(-)

diff --git a/drivers/pmdomain/qcom/Kconfig b/drivers/pmdomain/qcom/Kconfig
index df91739064fe..58a1703b3216 100644
--- a/drivers/pmdomain/qcom/Kconfig
+++ b/drivers/pmdomain/qcom/Kconfig
@@ -35,7 +35,9 @@ config QCOM_CPR3_GFX
 	  Say Y here to enable support for the CPR3 controller of the GPU
 	  rail on MSM8996 and MSM8996Pro. It sets the GFX supply voltage of
 	  each GPU performance level from the open-loop voltages fused into
-	  the part, keeping the memory accelerator setting in step with it.
+	  the part, keeping the memory accelerator setting in step with it,
+	  and lowers it further in closed loop when the controller clocks and
+	  interrupt are described.
 
 config QCOM_CPRH
 	tristate "Qualcomm Core Power Reduction Hardened (CPRh) support"
diff --git a/drivers/pmdomain/qcom/cpr3-gfx.c b/drivers/pmdomain/qcom/cpr3-gfx.c
index e40fe35be936..ea4d04f38318 100644
--- a/drivers/pmdomain/qcom/cpr3-gfx.c
+++ b/drivers/pmdomain/qcom/cpr3-gfx.c
@@ -14,6 +14,8 @@
 #include <linux/kernel.h>
 #include <linux/init.h>
 #include <linux/bitops.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
 #include <linux/slab.h>
 #include <linux/of.h>
 #include <linux/of_device.h>
@@ -28,6 +30,7 @@
 #include <linux/soc/qcom/smem.h>
 #include <linux/soc/qcom/socinfo.h>
 #include "cpr-common.h"
+#include "cpr3-regs.h"
 
 struct gfx_fuse_corner_data {
 	struct fuse_corner_data fcd;
@@ -36,6 +39,9 @@ struct gfx_fuse_corner_data {
 struct cpr_corner {
 	struct corner corner;
 	int last_uV;
+	int cl_floor_uV;
+	u32 ro_mask;
+	u16 quot[CPR3_RO_COUNT];
 };
 
 /**
@@ -60,6 +66,31 @@ struct cpr_thread_desc {
 #define CPR_GFX_NUM_FUSE_REVS		8
 
 #define CPR_GFX_LIMITATION_UNSUPPORTED		2
+#define CPR_GFX_LIMITATION_NO_CPR		3
+
+struct cpr_cl_corner_data {
+	u16 quot[CPR3_RO_COUNT];
+};
+
+/**
+ * struct cpr_cl_desc - closed-loop operation parameters
+ * @loop:              loop parameters
+ * @corners:           per corner target quotients
+ * @num_corners:       number of entries in @corners
+ * @ro_scale:          per-RO scaling factors in quotient per volt
+ * @volt_adjust:       per rev-group, per corner closed-loop adjustments
+ * @rev_group:         fusing revision to @volt_adjust row
+ * @floor_range:       per corner maximum floor to ceiling distance in uV
+ */
+struct cpr_cl_desc {
+	const struct cpr3_loop_desc *loop;
+	const struct cpr_cl_corner_data *corners;
+	unsigned int num_corners;
+	const int *ro_scale;
+	const int *volt_adjust;
+	const u8 *rev_group;
+	const int *floor_range;
+};
 
 /**
  * struct cpr_desc - CPR controller description
@@ -71,6 +102,7 @@ struct cpr_thread_desc {
  * @threads:              per-thread parameters
  * @oloop_adjust:         per fusing-revision-group open-loop adjustments
  * @rev_group:            fusing revision to @oloop_adjust row
+ * @cl:                   closed-loop parameters, NULL for open-loop only
  */
 struct cpr_desc {
 	u32			min_soc_version;
@@ -81,6 +113,7 @@ struct cpr_desc {
 	u32			cpr_max_voltage;
 	u16			vreg_step_fixed;
 	const struct cpr_thread_desc **threads;
+	const struct cpr_cl_desc *cl;
 };
 
 struct cpr_drv;
@@ -110,6 +143,11 @@ struct cpr_drv {
 	int			fuse_level_set;
 	unsigned int		vreg_step;
 
+	struct cpr3_loop	loop;
+	struct clk_bulk_data	clks[3];
+	int			irq;
+	bool			cloop;
+
 	struct cpr_thread	*threads;
 
 	const struct cpr_desc	*desc;
@@ -134,6 +172,29 @@ static void cpr_set_acc(struct cpr_drv *drv, int f)
 	drv->fuse_level_set = f;
 }
 
+/*
+ * The settled voltage starts at the open-loop voltage, which is also the
+ * ceiling, so only the down interrupt is armed.
+ */
+static void cpr_cl_start(struct cpr_thread *thread)
+{
+	struct cpr_drv *drv = thread->drv;
+	struct cpr_corner *corner = thread->corner;
+	u32 quot[CPR3_RO_COUNT];
+	int i;
+
+	if (corner->ro_mask == CPR3_RO_MASK)
+		return;
+
+	for (i = 0; i < CPR3_RO_COUNT; i++)
+		quot[i] = corner->quot[i];
+
+	cpr3_loop_set_targets(&drv->loop, thread->id, corner->ro_mask, quot);
+	cpr3_loop_arm(&drv->loop, corner->last_uV < corner->corner.uV,
+		      corner->last_uV > corner->cl_floor_uV);
+	cpr3_loop_enable(&drv->loop, true);
+}
+
 static int cpr_pre_voltage(struct cpr_thread *thread,
 			   enum voltage_change_dir dir,
 			   int fuse_level)
@@ -190,31 +251,37 @@ static int cpr_commit_state(struct cpr_thread *thread)
 		return -EINVAL;
 	}
 
-	if (new_uV == drv->last_uV && fuse_level == drv->fuse_level_set)
-		return 0;
+	if (drv->cloop)
+		cpr3_loop_enable(&drv->loop, false);
 
-	dir = new_uV < drv->last_uV ? DOWN : UP;
+	if (new_uV != drv->last_uV || fuse_level != drv->fuse_level_set) {
+		dir = new_uV < drv->last_uV ? DOWN : UP;
 
-	ret = cpr_pre_voltage(thread, dir, fuse_level);
-	if (ret)
-		return ret;
+		ret = cpr_pre_voltage(thread, dir, fuse_level);
+		if (ret)
+			return ret;
 
-	ret = regulator_set_voltage(drv->vreg, new_uV, new_uV);
-	if (ret) {
-		int now_uV = regulator_get_voltage(drv->vreg);
+		ret = regulator_set_voltage(drv->vreg, new_uV, new_uV);
+		if (ret) {
+			int now_uV = regulator_get_voltage(drv->vreg);
 
-		dev_err_ratelimited(drv->dev, "failed to set voltage %d: %d\n",
-				    new_uV, ret);
-		if (now_uV > 0)
-			drv->last_uV = now_uV;
-		return ret;
-	}
+			dev_err_ratelimited(drv->dev,
+					    "failed to set voltage %d: %d\n",
+					    new_uV, ret);
+			if (now_uV > 0)
+				drv->last_uV = now_uV;
+			return ret;
+		}
 
-	ret = cpr_post_voltage(thread, dir, fuse_level);
-	if (ret)
-		return ret;
+		ret = cpr_post_voltage(thread, dir, fuse_level);
+		if (ret)
+			return ret;
+
+		drv->last_uV = new_uV;
+	}
 
-	drv->last_uV = new_uV;
+	if (drv->cloop)
+		cpr_cl_start(thread);
 
 	return 0;
 }
@@ -239,6 +306,10 @@ static int cpr_set_performance_state(struct generic_pm_domain *domain,
 		state, cpr_get_cur_perf_state(thread));
 
 	if (!state) {
+		if (drv->cloop && old) {
+			cpr3_loop_enable(&drv->loop, false);
+			clk_bulk_disable(ARRAY_SIZE(drv->clks), drv->clks);
+		}
 		thread->corner = NULL;
 		goto unlock;
 	}
@@ -251,6 +322,12 @@ static int cpr_set_performance_state(struct generic_pm_domain *domain,
 		goto unlock;
 	}
 
+	if (drv->cloop && !old) {
+		ret = clk_bulk_enable(ARRAY_SIZE(drv->clks), drv->clks);
+		if (ret)
+			goto unlock;
+	}
+
 	thread->corner = corner;
 
 	ret = cpr_commit_state(thread);
@@ -258,6 +335,8 @@ static int cpr_set_performance_state(struct generic_pm_domain *domain,
 		thread->corner = old;
 		if (old && cpr_commit_state(thread))
 			dev_err(drv->dev, "cannot restore the previous corner\n");
+		if (drv->cloop && !old)
+			clk_bulk_disable(ARRAY_SIZE(drv->clks), drv->clks);
 	}
 
 unlock:
@@ -319,9 +398,60 @@ static int cpr_fuse_corner_init(struct cpr_thread *thread)
 	return 0;
 }
 
+/*
+ * Fill in the closed-loop data of corner @n: the target quotients, adjusted
+ * by the fusing-revision closed-loop offset, and the voltage floor the loop
+ * may settle to.
+ */
+static void cpr_cl_corner_init(struct cpr_drv *drv, struct cpr_corner *corner,
+			       struct cpr_corner *prev_corner, unsigned int n)
+{
+	const struct cpr_cl_desc *cl = drv->desc->cl;
+	const struct cpr_cl_corner_data *cd;
+	unsigned int group, i;
+	int vadj, quot;
+
+	corner->ro_mask = CPR3_RO_MASK;
+	corner->cl_floor_uV = corner->corner.uV;
+
+	if (n >= cl->num_corners)
+		return;
+
+	cd = &cl->corners[n];
+	group = cl->rev_group[min_t(u32, drv->fusing_rev,
+				    CPR_GFX_NUM_FUSE_REVS - 1)];
+	vadj = cl->volt_adjust[group * cl->num_corners + n];
+
+	for (i = 0; i < CPR3_RO_COUNT; i++) {
+		if (!cd->quot[i])
+			continue;
+
+		quot = cd->quot[i] + cpr_quot_adjustment(cl->ro_scale[i], vadj);
+
+		/* Target quotients must not decrease with the corner */
+		if (prev_corner->quot[i] > quot)
+			quot = prev_corner->quot[i];
+
+		corner->quot[i] = quot;
+		corner->ro_mask &= ~BIT(i);
+	}
+
+	corner->cl_floor_uV = max(corner->corner.min_uV,
+				  roundup(corner->corner.uV - cl->floor_range[n],
+					  (int)drv->vreg_step));
+	if (n)
+		corner->cl_floor_uV = max(corner->cl_floor_uV,
+					  prev_corner->cl_floor_uV);
+	if (corner->corner.uV < corner->cl_floor_uV) {
+		corner->corner.uV = corner->cl_floor_uV;
+		corner->last_uV = corner->cl_floor_uV;
+	}
+}
+
 static int cpr3_corner_init(struct cpr_thread *thread)
 {
 	struct cpr_drv *drv = thread->drv;
+	const struct cpr_desc *desc = drv->desc;
 	struct fuse_corner *fuse;
 	struct cpr_corner *corner, *prev_corner, *end;
 	struct corner_data *cdata;
@@ -403,6 +533,9 @@ static int cpr3_corner_init(struct cpr_thread *thread)
 
 		corner->last_uV = corner->corner.uV;
 
+		if (desc->cl)
+			cpr_cl_corner_init(drv, corner, prev_corner, i);
+
 		dev_dbg(drv->dev, "corner %d: [%d %d %d] freq %llu fuse %u\n",
 			i, corner->corner.min_uV, corner->corner.uV,
 			corner->corner.max_uV, cdata[i].freq, fnum);
@@ -489,6 +622,78 @@ static const struct cpr_thread_desc msm8996_gfx_thread_gfx = {
 
 };
 
+/*
+ * The GFX rail fuses no target quotients: the vendor carries them as
+ * constants, on ROs 6-11. Closed-loop adjustment rows: revs 0-1, rev 2,
+ * revs 3+.
+ */
+static const struct cpr_cl_corner_data msm8996_gfx_cl_corners[] = {
+	/* 133 MHz */
+	{ { [6] = 185, [7] = 179, [8] = 291, [9] = 299, [10] = 304, [11] = 319 } },
+	/* 214 MHz */
+	{ { [6] = 287, [7] = 273, [8] = 425, [9] = 426, [10] = 443, [11] = 453 } },
+	/* 315 MHz */
+	{ { [6] = 414, [7] = 392, [8] = 584, [9] = 576, [10] = 608, [11] = 612 } },
+	/* 401.8 MHz */
+	{ { [6] = 459, [7] = 431, [8] = 684, [9] = 644, [10] = 692, [11] = 679 } },
+	/* 510 MHz */
+	{ { [6] = 577, [7] = 543, [8] = 798, [9] = 768, [10] = 823, [11] = 810 } },
+	/* 560 MHz */
+	{ { [6] = 669, [7] = 629, [8] = 886, [9] = 864, [10] = 924, [11] = 911 } },
+	/* 624 MHz */
+	{ { [6] = 771, [7] = 725, [8] = 984, [9] = 970, [10] = 1036, [11] = 1024 } },
+};
+
+static const int msm8996_gfx_cl_ro_scale[CPR3_RO_COUNT] = {
+	[6] = 2035, [7] = 1917, [8] = 1959,
+	[9] = 2131, [10] = 2246, [11] = 2253,
+};
+
+static const int msm8996_gfx_cl_volt_adjust[] = {
+	45000, -5000, 20000, 20000, 30000, 10000, -5000,
+	30000, 60000, 40000, 40000, 45000, 25000, 35000,
+	    0, 30000, 10000, 10000, 45000, 25000, 25000,
+};
+
+static const u8 msm8996_gfx_cl_rev_group[CPR_GFX_NUM_FUSE_REVS] = {
+	0, 0, 1, 2, 2, 2, 2, 2,
+};
+
+static const int msm8996_gfx_cl_floor_range[] = {
+	70000, 70000, 75000, 80000, 90000, 95000, 100000,
+};
+
+static const struct cpr3_loop_thread_desc cpr_gfx_cl_thread = {
+	.sensor_first = 0,
+	.sensor_last = 34,
+	.consecutive_up = 0,
+	.consecutive_down = 2,
+	.up_threshold = 0,
+	.down_threshold = 2,
+};
+
+static const struct cpr3_loop_desc msm8996_gfx_cl_loop = {
+	.clock_rate = 19200000,
+	.sensor_time = 1000,
+	.loop_time = 5000000,
+	.idle_clocks = 15,
+	.step_quot_min = 10,
+	.step_quot_max = 13,
+	.count_mode = CPR3_CPR_CTL_COUNT_MODE_STAGGERED,
+	.num_threads = 1,
+	.threads = &cpr_gfx_cl_thread,
+};
+
+static const struct cpr_cl_desc msm8996_gfx_cl_desc = {
+	.loop = &msm8996_gfx_cl_loop,
+	.corners = msm8996_gfx_cl_corners,
+	.num_corners = ARRAY_SIZE(msm8996_gfx_cl_corners),
+	.ro_scale = msm8996_gfx_cl_ro_scale,
+	.volt_adjust = msm8996_gfx_cl_volt_adjust,
+	.rev_group = msm8996_gfx_cl_rev_group,
+	.floor_range = msm8996_gfx_cl_floor_range,
+};
+
 static const struct cpr_desc msm8996_gfx_cpr_desc = {
 	.min_soc_version = SOCINFO_VERSION(3, 1),
 	.num_threads = 1,
@@ -497,6 +702,7 @@ static const struct cpr_desc msm8996_gfx_cpr_desc = {
 	.vreg_step_fixed = 5000,
 	.oloop_adjust = msm8996_gfx_oloop_adjust,
 	.rev_group = { 0, 1, 1, 2, 2, 2, 2, 2 },
+	.cl = &msm8996_gfx_cl_desc,
 	.threads = (const struct cpr_thread_desc *[]) {
 		&msm8996_gfx_thread_gfx,
 	},
@@ -777,6 +983,125 @@ static int cpr_thread_init(struct cpr_drv *drv, int tid)
 	return 0;
 }
 
+/* The settled voltage is remembered per corner across corner switches */
+static irqreturn_t cpr_irq_handler(int irq, void *data)
+{
+	struct cpr_drv *drv = data;
+	struct cpr_corner *corner;
+	enum cpr3_loop_request req;
+	bool up, stepped = false;
+	int new_uV, ret;
+
+	guard(mutex)(&drv->lock);
+
+	/* Without a vote the controller clocks are off */
+	corner = drv->threads[0].corner;
+	if (!corner)
+		return IRQ_HANDLED;
+
+	req = cpr3_loop_request(&drv->loop);
+	if (req == CPR3_LOOP_NONE)
+		return IRQ_HANDLED;
+	up = req == CPR3_LOOP_UP;
+
+	new_uV = corner->last_uV + (up ? (int)drv->vreg_step
+				       : -(int)drv->vreg_step);
+	new_uV = clamp(new_uV, corner->cl_floor_uV, corner->corner.uV);
+
+	if (new_uV != corner->last_uV) {
+		ret = regulator_set_voltage(drv->vreg, new_uV, new_uV);
+		if (ret) {
+			dev_err_ratelimited(drv->dev,
+					    "failed to step to %d uV: %d\n",
+					    new_uV, ret);
+		} else {
+			dev_vdbg(drv->dev, "step %s to %d uV\n",
+				 up ? "up" : "down", new_uV);
+
+			corner->last_uV = new_uV;
+			drv->last_uV = new_uV;
+			stepped = true;
+		}
+	}
+
+	cpr3_loop_ack(&drv->loop, up, stepped,
+		      corner->last_uV < corner->corner.uV,
+		      corner->last_uV > corner->cl_floor_uV);
+
+	return IRQ_HANDLED;
+}
+
+static void cpr_cl_clk_unprepare(void *data)
+{
+	struct cpr_drv *drv = data;
+
+	clk_bulk_unprepare(ARRAY_SIZE(drv->clks), drv->clks);
+}
+
+static int cpr_cl_init(struct platform_device *pdev, struct cpr_drv *drv)
+{
+	const struct cpr_cl_desc *cl = drv->desc->cl;
+	struct device *dev = &pdev->dev;
+	void __iomem *base;
+	u32 ro_used = 0;
+	int i, ret;
+
+	if (!cl)
+		return 0;
+
+	drv->clks[0].id = "core";
+	drv->clks[1].id = "iface";
+	drv->clks[2].id = "bus";
+	ret = devm_clk_bulk_get_optional(dev, ARRAY_SIZE(drv->clks),
+					 drv->clks);
+	if (ret)
+		return ret;
+
+	if (!drv->clks[0].clk)
+		return dev_err_probe(dev, -ENODEV, "no CPR core clock\n");
+
+	drv->irq = platform_get_irq(pdev, 0);
+	if (drv->irq < 0)
+		return drv->irq;
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	ret = clk_set_rate(drv->clks[0].clk, cl->loop->clock_rate);
+	if (ret)
+		return ret;
+
+	ret = clk_bulk_prepare(ARRAY_SIZE(drv->clks), drv->clks);
+	if (ret)
+		return ret;
+
+	ret = devm_add_action_or_reset(dev, cpr_cl_clk_unprepare, drv);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < CPR3_RO_COUNT; i++)
+		if (cl->ro_scale[i])
+			ro_used |= BIT(i);
+
+	/* The controller keeps its setup while its clocks are gated */
+	ret = clk_bulk_enable(ARRAY_SIZE(drv->clks), drv->clks);
+	if (ret)
+		return ret;
+
+	cpr3_loop_init(&drv->loop, base, cl->loop, ro_used);
+	clk_bulk_disable(ARRAY_SIZE(drv->clks), drv->clks);
+
+	ret = devm_request_threaded_irq(dev, drv->irq, NULL, cpr_irq_handler,
+					IRQF_ONESHOT, "cpr3-gfx", drv);
+	if (ret)
+		return ret;
+
+	drv->cloop = true;
+
+	return 0;
+}
+
 static int cpr_check_soc_version(struct device *dev, u32 min_version)
 {
 	u32 version;
@@ -871,6 +1196,12 @@ static int cpr_probe(struct platform_device *pdev)
 	if (drv->limitation == CPR_GFX_LIMITATION_UNSUPPORTED)
 		return dev_err_probe(dev, -EPERM, "unsupported part\n");
 
+	if (drv->limitation != CPR_GFX_LIMITATION_NO_CPR) {
+		ret = cpr_cl_init(pdev, drv);
+		if (ret)
+			return ret;
+	}
+
 	/* Initialize all threads */
 	for (i = 0; i < desc->num_threads; i++) {
 		ret = cpr_thread_init(drv, i);

-- 
2.47.3

