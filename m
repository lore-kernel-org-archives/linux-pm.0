Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021463;
	b=ZkAlayaGqv9OvtWJeHv3blFMJNjxk0cSEEPctSUChU764xahYzSu034Us14zjtII+so7
	 vPwVbPfaFD90m9gzpB89y0iJMmxQrExQB9kJrODCm1+8QhwcJRA5+mIXjjeE28MEOIAcp
	 JwnNOuuzIzQSgqQ3ZFFVg1KEK5hdVT+Rn6lg4AV2uoYRD3Qqba0orfN76rYMGx3bYmFZy
	 tXnWrVEwIFhzZZisG+0L7yNx9yqjDk0zJwWoMWw/l+z9IAENtCyraRkfhmCBkNYWBvtTW
	 upkQX2uSS5pjE7yVWbT+Yx+vuuZdXltkhDOkdE9NFJtEjolIWlWwMlK2pma2MxM4aHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021463;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kCXDwinjY+pMw8BqQcactYeQIKhPCqpOsUKcDlWQEew=;
	b=Xj1HHFLNXy/4NK2FYWe1XQgFbsuL44PYcjr6GQIYtZX7KRHWXZOS7RzS1wYhf8HcHTm/
	 VWjXF43t+PHAVFt7+YDyulSpASAnCmVrOK8Q4l+ZDf64+loEvF4wSNU9j4dBidbaj6k3o
	 A6Zsw2uWj0l+Ruk/rRnYFjYabtouXXUejwNA+To9t6/xTAL8mamubyFnMn3bFnUliO63W
	 g5nW9HiJH3p+QneZOymfW2w8/sbZGK0RTHEJ4qFw34Z1IdTG6EczunZCMBimZGCEDEpIa
	 aDoInK+54QxKHUH9RZLEj789jf+rTstpN3LVjMnOObjhMKkVX3MnBLrFXPwB5N3UXOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qti.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XSuDb9E3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B72606A31A
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 10:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B72606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=qti.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XSuDb9E3
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pQZd1864520;
	Wed, 23 Dec 2026 10:24:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=kCXDwinjY+pMw8BqQcactYeQIKhPCqpOsUK
	cDlWQEew=; b=XSuDb9E3Vy2SElFJnmC0EoxnyuXyrtui3z3jewNR+7fZyZbFAZc
	NUdwxEs5CDHeA32blDx5iPAyXmUYeWh3tByO/DZIoAHEEvP2vyJCi6AuwisPsyf3
	ZJuz8Gi+YAXsz5idwazBpEgmsqnZ2UFECiZ44n4C7ww/t4SIuNcwJCJohU4CJXKW
	5nNxRm8ztaESvTY7oY3MJxPDFR8Y9+rJqwdS9AiLvRSZXANteUQ36vKpnhoTu3zD
	Ju2epSjJSKSrUOQnEEz/1xEUb3Lq2YId10UB3HZoFkVd9Rev7mnZ7SvWgTQvLk0w
	XZrasW5MB94gpjrhVlY1fxkRqjxfleP2Sxg==
Received: from nalasppmta02.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bgahu1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 10:24:15 +0000 (GMT)
Received: from pps.filterd (nalasppmta02.qualcomm.com [127.0.0.1])
	by NALASPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNAL4bW3380520;
	Wed, 23 Dec 2026 10:24:14 GMT
Received: from hu-devc-lv-u22-c.qualcomm.com (hu-jipihuan-lv.qualcomm.com [10.81.95.164])
	by NALASPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BNAODO13385193
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 10:24:13 +0000 (GMT)
Received: by hu-devc-lv-u22-c.qualcomm.com (Postfix, from userid 4741875)
	id AEC26B0D; Wed, 23 Dec 2026 02:24:13 -0800 (PST)
From: jipinghuang <jipihuan@qti.qualcomm.com>
To: rafael@kernel.org, daniel.lezcano@kernel.org
Cc: rui.zhang@intel.com, lukasz.luba@arm.com, linux-pm@vger.kernel.org,
        pxiao@qti.qualcomm.com, manaf@qualcomm.com, m@qti.qualcomm.com,
        jipinghuang <jipihuan@qti.qualcomm.com>
Subject: [PATCH] thermal: step_wise: Honor trip hysteresis when releasing mitigation
Date: Wed, 23 Dec 2026 02:24:12 -0800
Message-Id: <20261223102412.3404975-1-jipihuan@qti.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-ORIG-GUID: xVtHhe0q1tWmjlAQKQ2GLz9VrgR-Y3GP
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2ba14f cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8 a=MoJxnbi9Pq2aCNO6riEA:9
X-Proofpoint-GUID: xVtHhe0q1tWmjlAQKQ2GLz9VrgR-Y3GP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzOSBTYWx0ZWRfX1rgnxnhIDpZw
 VUUQl07HGis6Oz/vuK7A6j2xMFERlq9ohwtcUsYjPyAqWTIsSJXUaYrHkofScLXNrH0TczxGRtl
 8OiDic2szbbmXZo8jFZBQ6AimkKj+s8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzOSBTYWx0ZWRfXzWSQaBqLnFZs
 m7NXckXjXtu3qsX6Y4+5CfRc3krtcWXgIVoYb1nMtLcc25yxxGk/u1VWq12ubvLRypfUNadtyOF
 ul1fqVHV9i7PnOiL9EaRQzBbTzMcC37uAwO69FNGPl8vHEJnNMkj057+bo1opWWGEdsb+v45g8H
 DoSjG+jlEzQvJ3pW7fPd+kYzTUSGVWUZ5xmQkfIRoVE8oY/uQ5XLLXnpVMLjJrVx2fB401RGywU
 HmZs/cBHvU8Fwo7BbiYEPtaKmHKpoh46ypMpgKHEm+F92faGKrnMDjSDGTk7xl/+tLiw5UahxTc
 RIXALA0P4lzfEH+UPHbSybmOL7v/btyQrb2aqcv0MzNYfm3RF+Z49KZYkr6Mr2QFBeLy00wUd6R
 gzhbuufZlS07Lxby9GqmTNCrUELjJPrxHU5xEWp892yiUQmf3FfPkpeQtN5J6KhsZ+bF7pn+cN7
 7WnOP00FP8Z1TlmoHDQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1011 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230039

When a thermal trip is configured with a non-zero hysteresis
value, mitigation should be activated when the thermal zone
temperature reaches the trip threshold and remain active until
the temperature drops below the threshold minus hysteresis.

However, the current step_wise governor clears mitigation as
soon as the temperature drops below the trip threshold, ignoring
the configured hysteresis.

For example, consider a thermal zone with a trip temperature of
80000 mC and a hysteresis of 10000 mC, associated with a CPU
hotplug cooling device whose upper cooling state is 1.

When the temperature reaches 80000 mC, the cooling device
offlines some CPU cores, causing the temperature to drop
rapidly below 80000 mC. During the next thermal update,
thermal_zone_trip_update() evaluates the temperature against
the trip threshold and determines that throttling is no longer
required. Since the temperature is falling, the instance target
is set to THERMAL_NO_TARGET, prematurely releasing the
mitigation.

This may cause the offlined CPU cores to be brought back online
before the temperature reaches the intended release threshold
of 70000 mC, potentially resulting in repeated CPU hotplug
operations and thermal oscillations.

Fix the mitigation release logic to respect the configured
hysteresis, keeping mitigation active until the temperature
drops below the trip threshold minus hysteresis.

Signed-off-by: jipinghuang <jipihuan@qti.qualcomm.com>
---
 drivers/thermal/gov_step_wise.c | 5 ++++-
 drivers/thermal/thermal_core.h  | 1 +
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/gov_step_wise.c b/drivers/thermal/gov_step_wise.c
index 8723a2724188..88c33316b547 100644
--- a/drivers/thermal/gov_step_wise.c
+++ b/drivers/thermal/gov_step_wise.c
@@ -34,6 +34,8 @@ static unsigned long get_target_state(struct thermal_instance *instance,
 {
 	struct thermal_cooling_device *cdev = instance->cdev;
 	unsigned long cur_state;
+	int clr_thrsh;
+	int temp = instance->tz->temperature;
 
 	/*
 	 * We keep this instance the way it is by default.
@@ -50,6 +52,7 @@ static unsigned long get_target_state(struct thermal_instance *instance,
 		return THERMAL_NO_TARGET;
 	}
 
+	clr_thrsh = instance->trip->temperature - instance->trip->hysteresis;
 	if (throttle) {
 		if (trend == THERMAL_TREND_RAISING)
 			return clamp(cur_state + 1, instance->lower, instance->upper);
@@ -68,7 +71,7 @@ static unsigned long get_target_state(struct thermal_instance *instance,
 				     min(instance->lower + 1, instance->upper),
 				     instance->upper);
 		}
-	} else if (trend == THERMAL_TREND_DROPPING) {
+	} else if (trend == THERMAL_TREND_DROPPING && temp < clr_thrsh) {
 		/*
 		 * If 'throttle' is false, no mitigation is necessary and
 		 * passive polling is already deactivated, so clear this
diff --git a/drivers/thermal/thermal_core.h b/drivers/thermal/thermal_core.h
index 7ef7c6cab437..f284e677af7f 100644
--- a/drivers/thermal/thermal_core.h
+++ b/drivers/thermal/thermal_core.h
@@ -236,6 +236,7 @@ int get_tz_trend(struct thermal_zone_device *tz, const struct thermal_trip *trip
 struct thermal_instance {
 	int id;
 	char name[THERMAL_NAME_LENGTH];
+	struct thermal_zone_device *tz;
 	struct thermal_cooling_device *cdev;
 	const struct thermal_trip *trip;
 	bool initialized;
-- 
2.34.1

