Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874321;
	b=L8UBJJuZNpWljIQRP/BTbi8StVHKbamA50x/1ckR6dEeLC04HsS9QiR0enlZZ5WPM+ga
	 6FYk8YqzcmjDgp0MFTJzNI+jnuUWJGt5c0YLHIbpXI4DEZi23xevxJVD18Z/78DROtksI
	 GhzGLcFShAyty/GBVZynrjG5osiiou0posWNw8kDPVxDgsWrbT6OcHi18VR0V5XgttWHQ
	 5vuphQfiPol1N27A3HzpkDYX+yfQfdPaWDHuBjQb4+k10YOTbAfyMbiQCu0PbhSxT5gT3
	 n+j85fzTLv8UdZYPWHAV8TCiyByJixBeJsBUS7brCwQ1mly6iSDO/Bmq//pwvQr/+bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874321;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hEk4n4QJCcHA19JVm8NF66RmRHraYl38yLPzsD566s0=;
	b=dzl+8qa8DAxpu+vIFIJv5rLMHIsftK0tvlKIt2+HPHPKtGWuS7oRKYiiJWkRukWzO6QG
	 nO1KVvLA5YWOYki+PpspfEA+dYOH4FMrngs/ZKf5svrGPNm968rVJfafKYn4arCVkx3F/
	 vQHaAXyHk/5etrX5+IL7Z3AuRyA0+ohexuN06ITQdTFrczJUmQDpwwHGsBDH3vQUrTfUI
	 cu9mReuUA4xzQDhQzEYdsI0ffjuPTxhZeplOYdVJ7ZzwV0aBFiSMh/7c3LtS6Er0jU7L7
	 tdtPy71neyCIRm74z9fToB+Ysm84mpvMjhVN1jF1Rl66mjDVH1tjFN6oblWIj5HeLpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F9KHbFu6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CGxWHU5g;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E0F606A686
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 07:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0E0F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F9KHbFu6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CGxWHU5g
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026kEvt1966143
	for <linux-pm@vger.kernel.org>; Sat, 2 Jan 2027 07:18:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hEk4n4QJCcHA19JVm8NF66RmRHraYl38yLPzsD566s0=; b=F9KHbFu6rkael3wm
	9DBYPhhkEz3n1CC/dTHJm2ILHgYQY6+NZrnX8FAWVh7t7jIUGy/4beou1bq08g5e
	td9v1XnKw73mqIm8FEkYSfR/Lz4S7VQCiRiVafSdMF6wV7RwHN5uUbZzcU4Yqkn+
	2y0+maLN3h0T+Bp3htD7TfDlLhM9Gf/08PFmM1g8/I0MkydbLEKfNGPyuDogVZCj
	XSvb+uUefHPDgKtm3xxXSoLg5VDVBIPLVyioem/PUEwSJvkSV8R9TL0O49kfXe5k
	SoPMWwa/m3jnldxsC4UHNLKhtY1pumO/cMVW7H3ODeB9zs+TQNszaAf5lVSOhRq7
	kC+kgQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxpxg0gev-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 07:18:38 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso5905076b3a.2
        for <linux-pm@vger.kernel.org>; Fri, 01 Jan 2027 23:18:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798874318; x=1799479118; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hEk4n4QJCcHA19JVm8NF66RmRHraYl38yLPzsD566s0=;
        b=CGxWHU5gcipkqytd8fQtdvT2lz1oOBr99ITD0IMpNZbjI2/XXQna8gdqsNI2FY2TUJ
         WVBDoZwIje2SUKOWxLOssKb7U2ewat/9CWgrl7NzxMTf9xwZA8DnqpAtKyb1evmU98v5
         v3tTdjAtyjSYtNu+tvjhMf2uqStL5nBIwq4y+STaL+rp+Kx9kLpiANIa1fHXzXM8EOMz
         85ZtPFpb3pmRMp7Pb+zCibVzuzvdcwkti3E9U7PAa1ueTXkYEf7nNm3wv8vyFlODM48D
         E0450NogCvtEMYKyKVP3pZ1WL8OIVOhDXnb2/TAl0LMrMYULWoDO7APFd6di/MJYyE0g
         8ttg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874318; x=1799479118;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hEk4n4QJCcHA19JVm8NF66RmRHraYl38yLPzsD566s0=;
        b=uFtwgNDZBW+NORxYGSt1HqXkD1rJhqBXZhguhLLAMpPG/LI3LUFzDkkDQIF2Wl8DC2
         X2leMKHDwnyPP0qHmmQGI42rMKC6yCT4CzomQy+XYn7vT9YS5mwISouRCf92ZbVgg83D
         A42X8SjqwxbK5/i5bH4MqJdPpNEtUULnkINTwozbe4j2ONVT3MQbtZmTnVEDEfdmI1JZ
         sdq4SWlO6MH7LZfVVZPb6W0/eja2rbJQMKEljScXkyvrCrEPyU/ZhA9Q9NKerYTO4M9B
         hmqa2NzNW3phRibkIhXdl3sqTUMeBQjA/ezSBdRF4RZnG1XQEDfIq+MbOJkEwqK1TQOh
         UJ1A==
X-Forwarded-Encrypted: i=1; AL+hErEM5XJ9rAohzP0zBw8G2oSVB0qRHdYHpe1EdKgkyHPGgHRu1htWRWUR+4MJN4GveGD+C+5wVoWGmA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGbNX6MSWFb8tRlmkHRFeJC25fZsgIzsPEPS8CkAZ4taEwZGKaY
	EAJtWPCxU6s4RlUf7rl4ROBmMzB80QVdMORp1Xfrlu670FptMNugzNethdcSfAQG1hfozG2hyNV
	tv2hQDGdcOSjB5F6nb0O4as0tliBMwjPqxw2pAQLp1GQuyZrUnCfdxt95/RbB
X-Gm-Gg: AZFdTZfRACo2mGX4nTortYRP5OFPWLxiMH12cuSzIqh7IrQZN1MlT2Rir/wk3rvwoeN
	b3XoCbBqkc+OBTP1LDEloha74BBSukkYpa0vHLxW/as5cgo/NO0paRTErc69RFofpLk0FePEj01
	2iPpDkGsW33dpmc5hNVIAPK9pwKXlbYTixL6bUlVe7bOKVA/ox4MxRsbNWKoEOFxPjm5q6dymwN
	VoxrAvDlo9tbXyLHXKmtEZlgYoC5RAFtiKYobT7gvRhmKlL0b3yQ4kGofqOpOxPRX6IyIfuif/U
	8mBkgmfo654cJClrkHtoRAwE4F1EMFVNze9eXzNv8NxsM07w3KBt189aL8DZCSXBP7FnKn5k0rq
	YJA+UMpu4Kzt772ZRqIie2PjVT9kEn9tRRaeRgdOj3ebfSvj9cu0L7H1fLXjWE9Qq7OsrJV0E+k
	f6ZpoZS5p4GZUHR0DKWQ==
X-Received: by 2002:a05:6a00:2ea3:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8f274d734f9mr23978101b3a.30.1798874318252;
        Fri, 01 Jan 2027 23:18:38 -0800 (PST)
X-Received: by 2002:a05:6a00:2ea3:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8f274d734f9mr23978062b3a.30.1798874317617;
        Fri, 01 Jan 2027 23:18:37 -0800 (PST)
Received: from hu-ffaruque-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm29602822b3a.49.2027.01.01.23.18.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:18:37 -0800 (PST)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 12:47:43 +0530
Subject: [PATCH v18 3/6] reboot: add parsable tokens for power state change
 reasons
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
Message-Id: <20270102-pscrr-framework-v18-3-51cecce4faf5@oss.qualcomm.com>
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
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Bradley Morgan <bradley.morgan@linux.dev>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=Tc8DJhQh c=1 sm=1 tr=0 ts=6b38a4cf cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=0cSYWeX8DinV4I8qkw8A:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22 a=AKGiAy9iJ-JzxKVHQNES:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfXySuRhRlkbDRa
 41MR0JlBIRIoubGBwDJRyB4rqdia0BGCxXafvyJkWjL8LJsLl47opxLZtze2L0QUPFmZ+1G2f2+
 ghzF/XIH7Eyx3+Sz8DqGN0XKZVwn+Kd58C2PLUH5xZECJph+ny/WVzDp4Eb3AWMWvRsLShy6X+a
 I1ZxFKlIoKazpAL/SE5JcTjn9nCimSd6RTE6EVy4UTZSsDYoeJy+t4aWsjV98JdBU6LCuVRf+pk
 R7YeZJkH7bKfAC3Xlyi/LzdtiY/4LygnYNm067dLSMqTSGM5zPwcARYhNJKURoIQd6V3qMj2hFo
 Cgme5Bvm9ZAu5zew/JWIkr9U4FDeux4BcZNFzWwHwX9oMoTiKy20ISDf893Zf6WtYeo81DYELRo
 plxf0VeKPPvokgMFE7IAH3d8+upE6mq73UPbHrWDIvFtkXm9Z9YA5mK6QYjnW/guYlxcSNfwSmx
 kGVLqfO4bLamhR6k85A==
X-Proofpoint-GUID: jnWk9GJjJ0rnkHpisbHn3uho2GweEceT
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfXwPYC0rJyt5mB
 3eIiCVNDRK0MothQgcWR9lLX2jFDeeDLsV8/6lc3B4X2L0KYNWs5yeDJutaf6xXxEH51Y6mcwQ/
 ftVFRRZfOCJqXqL7P5FIVUYw/a/KArY=
X-Proofpoint-ORIG-GUID: jnWk9GJjJ0rnkHpisbHn3uho2GweEceT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 priorityscore=1501 suspectscore=0 malwarescore=0 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701020028

psc_reason_to_str() returns human-readable labels that contain spaces
(e.g. "over temperature"). Those are fine for logs but unusable as
values in a space-separated sysfs list or as a write target.

Extend the single reason descriptor table with a stable, space-free
token next to the existing label, and add psc_reason_to_token() and
psc_reason_from_token() so consumers can emit and parse reasons without
inventing their own string table.

Co-developed-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
Reviewed-by: Bradley Morgan <brads@mainlining.org>
Reviewed-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

changes v16:
- Add Reviewed-by tag from Bradley Morgan.
- Add Reviewed-by tag from Daniel Lezcano.

changes v15:
- Add Reviewed-by tags from Matti Vaittinen.

changes v12:
- new patch
---
 include/linux/reboot.h |  2 ++
 kernel/reboot.c        | 77 +++++++++++++++++++++++++++++++++++++++-----------
 2 files changed, 63 insertions(+), 16 deletions(-)

diff --git a/include/linux/reboot.h b/include/linux/reboot.h
index 190b5838fda1..b0fac2258413 100644
--- a/include/linux/reboot.h
+++ b/include/linux/reboot.h
@@ -244,6 +244,8 @@ enum psc_reason {
 };
 
 const char *psc_reason_to_str(enum psc_reason reason);
+const char *psc_reason_to_token(enum psc_reason reason);
+int psc_reason_from_token(const char *token, enum psc_reason *reason);
 
 /**
  * enum hw_protection_action - Hardware protection action
diff --git a/kernel/reboot.c b/kernel/reboot.c
index 53a095553827..b93da3ebe96f 100644
--- a/kernel/reboot.c
+++ b/kernel/reboot.c
@@ -1099,34 +1099,79 @@ void set_psc_reason(enum psc_reason reason)
 }
 EXPORT_SYMBOL_GPL(set_psc_reason);
 
-static const char * const pscr_reason_strs[] = {
-	[PSCR_UNKNOWN]            = POWER_ON_REASON_UNKNOWN,
-	[PSCR_UNDER_VOLTAGE]      = POWER_ON_REASON_BROWN_OUT,
-	[PSCR_OVER_CURRENT]       = POWER_ON_REASON_OVER_CURRENT,
-	[PSCR_REGULATOR_FAILURE]  = POWER_ON_REASON_REGULATOR_FAILURE,
-	[PSCR_OVER_TEMPERATURE]   = POWER_ON_REASON_OVER_TEMPERATURE,
-	[PSCR_EC_PANIC]           = POWER_ON_REASON_EC_PANIC,
+/**
+ * struct psc_reason_desc - Descriptor for a power state change reason.
+ * @token: Stable, parsable identifier without spaces (e.g. "over-temperature").
+ *	   Suitable for use in sysfs values and as a user/kernel contract.
+ * @label: Human-readable description (e.g. "over temperature"), for logs.
+ */
+struct psc_reason_desc {
+	const char *token;
+	const char *label;
+};
+
+static const struct psc_reason_desc psc_reason_descs[] = {
+	[PSCR_UNKNOWN]		 = { "unknown",		  POWER_ON_REASON_UNKNOWN },
+	[PSCR_UNDER_VOLTAGE]	 = { "under-voltage",	  POWER_ON_REASON_BROWN_OUT },
+	[PSCR_OVER_CURRENT]	 = { "over-current",	  POWER_ON_REASON_OVER_CURRENT },
+	[PSCR_REGULATOR_FAILURE] = { "regulator-failure", POWER_ON_REASON_REGULATOR_FAILURE },
+	[PSCR_OVER_TEMPERATURE]	 = { "over-temperature",  POWER_ON_REASON_OVER_TEMPERATURE },
+	[PSCR_EC_PANIC]		 = { "ec-panic",	  POWER_ON_REASON_EC_PANIC },
 };
 
 /**
- * psc_reason_to_str - Converts a power state change reason enum to a string.
- * @reason: The `psc_reason` enum value to be converted.
- *
- * This function provides a human-readable string representation of the power
- * state change reason, making it easier to interpret logs and debug messages.
+ * psc_reason_to_str - Human-readable label for a power state change reason.
+ * @reason: The `psc_reason` value to convert.
  *
- * Return:
- * - A string corresponding to the given `psc_reason` value.
- * - `"Invalid reason"` if the value is not recognized.
+ * Return: The label string, or "Invalid reason" if @reason is out of range.
+ * For a stable, parsable form use psc_reason_to_token() instead.
  */
 const char *psc_reason_to_str(enum psc_reason reason)
 {
 	if (reason < 0 || reason >= PSCR_REASON_COUNT)
 		return "Invalid reason";
-	return pscr_reason_strs[reason];
+	return psc_reason_descs[reason].label;
 }
 EXPORT_SYMBOL_GPL(psc_reason_to_str);
 
+/**
+ * psc_reason_to_token - Stable, parsable token for a power state change reason.
+ * @reason: The `psc_reason` value to convert.
+ *
+ * Return: The token string (no spaces), or "invalid" if @reason is out of
+ * range. Round-trips with psc_reason_from_token().
+ */
+const char *psc_reason_to_token(enum psc_reason reason)
+{
+	if (reason < 0 || reason >= PSCR_REASON_COUNT)
+		return "invalid";
+	return psc_reason_descs[reason].token;
+}
+EXPORT_SYMBOL_GPL(psc_reason_to_token);
+
+/**
+ * psc_reason_from_token - Parse a reason token into a `psc_reason` value.
+ * @token: A token as returned by psc_reason_to_token(). A trailing newline is
+ *	   tolerated.
+ * @reason: Output; set on success.
+ *
+ * Return: 0 on success or -EINVAL if @token matches no known reason.
+ */
+int psc_reason_from_token(const char *token, enum psc_reason *reason)
+{
+	int i;
+
+	for (i = 0; i < PSCR_REASON_COUNT; i++) {
+		if (sysfs_streq(token, psc_reason_descs[i].token)) {
+			*reason = i;
+			return 0;
+		}
+	}
+
+	return -EINVAL;
+}
+EXPORT_SYMBOL_GPL(psc_reason_from_token);
+
 /**
  * __hw_protection_trigger - Trigger an emergency system shutdown or reboot
  *

-- 
2.34.1

