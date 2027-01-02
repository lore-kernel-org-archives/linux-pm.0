Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874303;
	b=ItxNLF9Vuxy2TT3YluS1/v4u33iNJ+X/ATXsJhADj71WkoHSoRtoKLFEVCeoZjLa8+f6
	 42Nt8Zvc4fW6/Li+I7ODQfvllEpunfkhSQye6gdnZyjMJM2MlvdZ1qYRJhcKBouhli+Z3
	 Ptf3ZNL4Hp8P1WqYD7Sq16hazX5PTAjqXPrXIdqVJ6cm2Mq9hua16WAgV4uo9iX6GGYro
	 2OmbvPzsAenGRb61/zMGhXkLHWi86BaQf+xSDlBHDPvnPz+foKpUVZerDXRVnQFcv/PDE
	 uUUuvdyAQz2NjliRyjAq1pHBrDzeGg0nsFneN17lQKhOiQ66OfSKfcX242L6SiJNf8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874303;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=;
	b=tZ0od+JQdtKHAP8NmvVmzeoF/5gblccsBAqJpACtdaaIVxgJB2SfksLcp0BDveq6I7Pk
	 AFIk5HXiiLNu5+7lMiyR5dGRtzPu04F6oZdi+ymCoXAR8+jtw5v/iIUIwWei3+uW8lJgq
	 eX6uCnVTDBtrsnMlEKMDRfaqUXJF3+89kZKVz+T8auLa/Oq3rdclJlB/fweaINkpo84dB
	 lDzQvFnQ/8eiM5wgbYaDofpnTge9WaTVtFCrlEMNvXZ6fYRdm7Sz2ZPOz7wAcJkEgw6T6
	 08D9U5n2uZkLQwQlm6cJMhgjS7D7yw4FdsKfgeSAu48dtizWC4pAU2EHCnMHkVSGWIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iqPNCAL0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IAkkFnrs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E11606A31F
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 07:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E11606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iqPNCAL0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IAkkFnrs
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026jrWL2987514
	for <linux-pm@vger.kernel.org>; Sat, 2 Jan 2027 07:18:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=; b=iqPNCAL0EOXPVH3Z
	h+S0m77SAnMBT0PYHj0K29MycLz5RtW1K5FynOmRDPJVAguYYbAOwgnwyPhDvA1D
	Gp47Kn930V2krNv8YGSAkd4gFVvF/W6gtsiZ//UW5uUKC4vtwjr41kmN+LHucvhs
	v5SdoHURbl2dQ66i+6vHE/iiBGzUDySB8V1p4+QB3IImwVyAze8VquabCy5fIStq
	QU4Jt8f3gO/gcrMqvPvpoELaYBhWStShtjc4U+YHuA6hXMH26d1zYMGfF3vufxMn
	8M5ILsDXhM6dVKifQ/QsFY8d1vAc6XpP/ToUf/xoQj6PsLKInUKttEP2UcLjHMKU
	9Je+dg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxsau8adx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 07:18:21 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso7788695a91.0
        for <linux-pm@vger.kernel.org>; Fri, 01 Jan 2027 23:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798874301; x=1799479101; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=;
        b=IAkkFnrsMvksWITr5Kt9LId8FER35lnLFE5/J1xzdoKq3Bnyss9ZRNiSUdBE9F9VNJ
         TTCEDXPbJXd3GWsaRz62ER8hPLJHpZJE5vjg0Wr+8Bs8hMyUQj2CUg395aeU74cb5vyU
         40cMMtpGJXU3xFf2Fx8t07P5iQXwXXvl9BfxeMoU17HGPvatLSXmvxwP4mB5hk/T1rys
         OJS/IdwXNOIVBDHpj5Wtfshdy4aLKde9mF2pOyiyDsYpnK2f2mBQ6JRtuI8YKop9BwMp
         zypy8FOS5PqP5JoJWkWzk7b/D6jk/Sun2K/8cO7MggdOapmYjLYINcg+G0dByym+ddM5
         d7ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874301; x=1799479101;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OlKUE9ylFAD8NCtlw73fnFqtcH/esRsqk0VoFtGwfZs=;
        b=SLjjJikToGXqTdQ54k/gZ3a21yUxUNldAB3e12w/0M2ZlLTDCn8gO1OAHWSz+64aqd
         COb/QmLHyeczEN+v8rqt+sPwLvn5dYdhysb4CMXJFyQMg163ExM5aWxVhk8L0AT0JGNI
         tfJkEZbpDycdAu0M6+xrTq6ccYj3kdgvATU3pgdLnQv+UT+xnN3dV6gH7dPJKgiwScGt
         XU4SeB5MqUrtSmTEc2kI74YVjWwvhZYzOAQZhuFvq6nwARC8An1u4DrqXOtTIV2IchMk
         09jxvGTTEOtNIHsQ5dC9/cX6/1hSCViN3zpio7MiV6HOIE8tle24/9GvXOmFr01NQiGN
         WihQ==
X-Forwarded-Encrypted: i=1; AL+hErFqo+duGXcRmILxPbS3+MvRDADEt4WW8aAiQ+5fgtsOmJRQYKrSYLagRi4LngpgJF675x/fHApXjA==@vger.kernel.org
X-Gm-Message-State: AB4q+uELZKUSO7xBqJjGWRcAsMZP/U/85722DhzCqQK4abw07IFj/YJC
	R0cCEb3B7Q5VftzIjWidInQfZJFJn9HhHey09B0kQ3iaNDuxRJzOLZQY+IknhPVhz9vHftU7QEK
	NDxQKLYrILKaqILb0awWIPgQUex/DGWpJbcsnjkDA/2ODDNT2Co1hzz/RrHpU
X-Gm-Gg: AZFdTZcze7VXObi+zQXWmb7CPukO8i9lDS3TURCsiiNfAGtWe+aeaLtsup6hWxPLn5d
	TTpVcgZI2zRREOX8YYEvWIAcTJonEXDuJI2KiDJrCydznmc3DKfyE1FYs21YYj0h7AWfP6oPUYm
	/qXpnmx9Cd0Bc+aMpWXACRXgRZEVPJTKslbbpsj3YvQqTVsXbVwMP17XuhpypyjAlvwqxIYJEAH
	OgfZWJClpCKmLxK7xkvJZenV4+bmtSZkBCAgJuUIKt7o9GH8I3i18OgiuZpmYVigDyvzNhY/WhR
	49ANsUK3WIGy+/b+Is8Zs/3CYg51pglT0Rgst4T8qkf6x/zSLwtwqs+Slu0ze88vLsVQVpUxrNh
	OukyXcfsmJJXh2dTgT8BVRw+EEpiQkCUu060kSqPBa0LeyxaygsgO+F/Kv3DvoIbKJXPFLTlYYY
	Y6b2/xVGp9M7NIN+3ewA==
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3bbbb7b6fe1mr28680951a91.61.1798874300747;
        Fri, 01 Jan 2027 23:18:20 -0800 (PST)
X-Received: by 2002:a17:90b:5584:b0:3b5:29e:11b3 with SMTP id 98e67ed59e1d1-3bbbb7b6fe1mr28680919a91.61.1798874300154;
        Fri, 01 Jan 2027 23:18:20 -0800 (PST)
Received: from hu-ffaruque-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm29602822b3a.49.2027.01.01.23.18.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:18:19 -0800 (PST)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 12:47:41 +0530
Subject: [PATCH v18 1/6] power: Extend power_on_reason.h for upcoming PSCRR
 framework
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
Message-Id: <20270102-pscrr-framework-v18-1-51cecce4faf5@oss.qualcomm.com>
References: <20270102-pscrr-framework-v18-0-51cecce4faf5@oss.qualcomm.com>
In-Reply-To: <20270102-pscrr-framework-v18-0-51cecce4faf5@oss.qualcomm.com>
To: Sebastian Reichel <sre@kernel.org>, Benson Leung <bleung@chromium.org>,
        Tzung-Bi Shih <tzungbi@kernel.org>,
        Guenter Roeck <groeck@chromium.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
        Neal Gompa <neal@gompa.dev>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Andrew Morton <akpm@linux-foundation.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: GMWQ5nKFd-tbsFm0LtpfgstfE9FVTQV_
X-Proofpoint-ORIG-GUID: GMWQ5nKFd-tbsFm0LtpfgstfE9FVTQV_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX2K3jxlIDMaEQ
 EnAANbONW2SaIRaSTmiQn8v0RDDrpRHiHf+JOXICxk+FyGTjjKodMq4NzlzM66LLHVsTKqgsd7a
 nD8M6cb4QNyeueVthmfjAFMU8vFHSrVo+WzMcBl8DD4wZewC3Z5r/rizLbTJu+G9WNtd8C1oroR
 rc9kw5iD/6dmD6B1f/r42CtF7ONHbEMNDvQJ20tuB6M55qixJXClglZc2nQHWY64gmMwIvp6XF6
 gcNOvIuq9KCPWqYP2nlhIsQrnXuGwHYQ2o+nIIRi6XcwyGSPasb3HkPSbgHatx12frW9SUKsoZI
 SWwQK7oaIUqJKMqFXFmm2p7QZ7Es+3tTUsFw+mxDGiWpW1rN7C5yV9HZ8sDIU+53BNR3tzKsd+F
 +E0Kmt1SokREx3P/6J3LDHddAq3qJ7EoPcAW10A45cGjWfEPOErxI/FcDthYgeFm9UPZsPfDYZO
 fpPeLGdoSOXe78fiYfA==
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX1/t0cS5TvAuJ
 53p6mrOLuZ/Y3XRu8XtKRl1wh4ROS4l0edkIT1SSO4S2qGDFOWDKunMqJuoKQ8nCnijSm51g5kZ
 yCgUsUlVgNizH8jsKiXu6HN+jcWmjnw=
X-Authority-Analysis: v=2.4 cv=cq0OAF4i c=1 sm=1 tr=0 ts=6b38a4bd cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=QX4gbG5DAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=7kjejDXy1mYeYQkWB3oA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=AbAUZ8qAyYyZVLSsDulk:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 bulkscore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701020028

Prepare for the introduction of the Power State Change Reason Recorder
(PSCRR) framework by expanding the power_on_reason.h header. This
extension includes new power-on reasons:
- POWER_ON_REASON_OVER_CURRENT for over-current conditions.
- POWER_ON_REASON_REGULATOR_FAILURE for regulator failures.
- POWER_ON_REASON_OVER_TEMPERATURE for over temperature situations.
- POWER_ON_REASON_EC_PANIC for EC panics.
- POWER_ON_REASON_EXTERNAL for an external reset source.

Co-developed-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
Reviewed-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

changes v12:
- add POWER_ON_REASON_EXTERNAL
changes v10:
- add Reviewed-by: Sebastian Reichel ...
changes v6:
- add POWER_ON_REASON_EC_PANIC
- s/POWER_ON_REASON_OVERTEMPERATURE/POWER_ON_REASON_OVER_TEMPERATURE
---
 include/linux/power/power_on_reason.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/linux/power/power_on_reason.h b/include/linux/power/power_on_reason.h
index 95a1ec0c403c..13e61ace14f5 100644
--- a/include/linux/power/power_on_reason.h
+++ b/include/linux/power/power_on_reason.h
@@ -15,5 +15,10 @@
 #define POWER_ON_REASON_XTAL_FAIL "crystal oscillator failure"
 #define POWER_ON_REASON_BROWN_OUT "brown-out reset"
 #define POWER_ON_REASON_UNKNOWN "unknown reason"
+#define POWER_ON_REASON_OVER_CURRENT "over current"
+#define POWER_ON_REASON_REGULATOR_FAILURE "regulator failure"
+#define POWER_ON_REASON_OVER_TEMPERATURE "over temperature"
+#define POWER_ON_REASON_EC_PANIC "EC panic"
+#define POWER_ON_REASON_EXTERNAL "external reset"
 
 #endif /* POWER_ON_REASON_H */

-- 
2.34.1

