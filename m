Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874346;
	b=IC2dR7FVJFGZzLuV7Cy047NEwYcC4i7/v5wf+9bBRyU4ZConDGTqBEvVZ1eRW7Non5sm
	 rc7z83qtT8Dy14OIGSaJn6jedjIqpHgPs7mE+D/wwB8zYTE/BtYEC2xevRrY+/2hfaz2t
	 mwH6ahoy69Mpsn7HE/GjLysR9F9PdMXFwHyCLwVDGOzE9iWizdT5HLdY5XV5ee3zlLD+6
	 rr7H7FJA7LoYUywzriymQNAEfZcWJrWCtcvKQJmgoV0cd8RHE6A0Z948zVKHOR4z38319
	 4CX62e47nrh8N14Jcwp9nW0UFuXGYUx8DR5GhTmJBkwpgCEXRX0XZrso+pmHAqfYPgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DP7GLdcGykmrg4m4TCDl+isysyxJ/xIR31h0qMacUHY=;
	b=2gKLVruJPlQn86jpqIx0kbOWU9FSjfkNgvHqpWYCkmhNxQkKHLZJYaM3uGLqifuSQ6sp
	 nMWyd5d5kthWPVr0630p3AATdS+NN9wXLMsYt5ShipzH2lDq7H03nQWHiIr0YftOGwGqO
	 yy9iUi5Br7JP4yaaR8EBzcr0TM0r2OMNmB+pbFj9xELiQTmLgn85556W5azglrsa5SUMZ
	 eoKCme/cEQLJacSPJqZa6ZeDH4oHoxjsTpdK9BY9KpdaTwOZSXoz4AMKSkiZBcPhODRbF
	 yTpCaMuNGM4TcpsatRUeIwclTjHEWYF3Chuf0W9HJtt2AyOPNnqzMVvRka7M0N5UULQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j9Jzm6MO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eWJIwotT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85F2606A31F
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 07:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D85F2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j9Jzm6MO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eWJIwotT
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026kJ0O2987969
	for <linux-pm@vger.kernel.org>; Sat, 2 Jan 2027 07:19:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DP7GLdcGykmrg4m4TCDl+isysyxJ/xIR31h0qMacUHY=; b=j9Jzm6MOV9nONeMp
	3H3cp0akeELOj4omT2XfIZs/FNC6YATbEAz7y0D2OppAXOiDGCsvDyA45Uj4a+Cs
	IxSf2mc3CAVlfPxKWFuTIm3V6o/FqB60qD/wMZLCfgDTSDhcf0srQXPqASg0XYnW
	tsNxZXImkJQq3LzUCPkTAaBWS9TTgzq5vQTQarCJfPF0xd3kMHPjAhqHyCLQTTIN
	e7oA1h9ngJxm52TUkF6f5eSEgjqDsLzXfFzbEh7zO0LR8YnUaa8Ey3GuvnO4c4aj
	uzPqGIZU/313NM+HhkkVAPQcS24xLc4TMeNOF+7y1QXPoyPtCDGYYpWJkJOGzaBH
	Zooobg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxsau8aj4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 07:19:04 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so9900070b3a.2
        for <linux-pm@vger.kernel.org>; Fri, 01 Jan 2027 23:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798874344; x=1799479144; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DP7GLdcGykmrg4m4TCDl+isysyxJ/xIR31h0qMacUHY=;
        b=eWJIwotTSD3KMPTMRLqj+CuFoV5brtHL+QllvKKDj55OeefGzWP+1Mvraq7Z1uPZ9K
         H9R0BJty7JL7688T8xo8VM/oNj4B1fQumnz+SxgjDAZS9c5Lq/hstPA6V1iMqSx92zyb
         3m2LeDHeFSWxY7ade/VarzyFRI5NMj6FIJyIpGQ4CoVgmT2lTAFXjPSFoRVAvzCIUurx
         /ONpEQvUXMVtCPjx9hOTIFVCR4r42n5b1lMWTJjfjviDDV09evxgwyIBa2YGJD0sAwUA
         Th+rZb+EvLR7vPeaMmWXACr4vQWyUG1HXjADHe59EneeDpmYTaZGK0DT5RNyoChLgex5
         PDag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874344; x=1799479144;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DP7GLdcGykmrg4m4TCDl+isysyxJ/xIR31h0qMacUHY=;
        b=lwNj4+Zx9S1t9HPrdz4Me5/7Mhpa7hvnCvizXaYHnQkcxXDBQDQIrCOsAbxiyTm8Ym
         hGNPJALYVWcwh9GAE6W9KCiv/OEekcCKeOHcRFLx0b9sm0QAP2giwcBoAHaajlyZJ6vr
         nbg94DT17V8cHdIHjXK/VCJgxwlJuipKCQhl+DIjjOovnsnGxNMFy4a146ZJVkTpwL1Z
         jQHJc3G0I44x3D8+X4MI4UqRRkgeh/ssQoyp4W2fqUU/QhcY7/5gkS795RSoDC4yxXta
         mTKVxSwz1AWSIaUz5n2uHY/hu/uSV9V40orTi7dtJUDmomQOMOGdUA9oJX2B2Jxo6ScN
         vB4Q==
X-Forwarded-Encrypted: i=1; AL+hErH4OXsbZ3Dzq7EKlqGDTZas2ISEcD70+YDGyCEYP9uqhQdNDWVL9iya/Ywygw55RPmJ97WXDJuhzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHjZDmhn55R9TvuQkHg1pf6qdbVjic7hTCGOWqLIKqta/XIg1Dz
	qZc6qI0IRphq+AWBnpsd3b1+s+W6qq/KGYCqVk0H/AqtSOKm5195j6sM2YbOQM8ghdqOfH2O7iO
	hf2FEp97CM2D0m8jKSpQGLq/rH2uLkTpCVT6xvgdowdd4qYiS2sIzrG/lkYhz9RV2k/kG
X-Gm-Gg: AZFdTZfO2mkJ3GZszzXQRgwGfdJb5IkXYVkzhWF/ujAnjT98V6GAOt8IWzYnwBXNZxO
	ZGmilBemZ+CjDEYS3aC5KSxhGBugKAeVZs2qQfgTuZDMu0VqiGZBCKnUA/Qkf7AXYM5XOWfHKFc
	ht5Icb+1Qy+Tk/fwnLgABsnQbWmC288Cxh5ToecHInBSp5zqv7HU3bhev5vfWRF0GESD9ZT53wS
	I25w/hu9RRRuW+nHOjGYvHnh5BG7OqydUypzRty99+8sBD4IgIP17uptjolZ5U0dVE/cgrEkoNg
	/4Po/NiQ2Mrbtz1co0fRNZv1ghRtxJUBi5M/EH7f3IYnRu+xkV8lqkxcph2uaOt6Em+FFW5TgJo
	4V7RUzJTUg941EROlaZbrckBbQhOgwmYYC1Cv/af+X77Z4aGneo7Av5VFbym6wHNKD1mlGi+fhS
	ne4Ye6ECfkXY40SVZAEA==
X-Received: by 2002:a05:6a00:3392:b0:8e7:3a0:a7ff with SMTP id d2e1a72fcca58-8f274e00e67mr27383516b3a.35.1798874343846;
        Fri, 01 Jan 2027 23:19:03 -0800 (PST)
X-Received: by 2002:a05:6a00:3392:b0:8e7:3a0:a7ff with SMTP id d2e1a72fcca58-8f274e00e67mr27383506b3a.35.1798874343209;
        Fri, 01 Jan 2027 23:19:03 -0800 (PST)
Received: from hu-ffaruque-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm29602822b3a.49.2027.01.01.23.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:19:02 -0800 (PST)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 12:47:46 +0530
Subject: [PATCH v18 6/6] Documentation: Add sysfs documentation for PSCRR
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
Message-Id: <20270102-pscrr-framework-v18-6-51cecce4faf5@oss.qualcomm.com>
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
X-Proofpoint-GUID: eY3GX5u9hkJGmvquGSBO9ea_hnQ_QqXh
X-Proofpoint-ORIG-GUID: eY3GX5u9hkJGmvquGSBO9ea_hnQ_QqXh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX03iFMrbDkmxQ
 sMzanFZEi79CqaRMGkq20bpYd2S2Izpw2yBwmnyq8vpmTe/jJHWAhvPF6GfxRWdr6zQvlgWC/DI
 a3y3ZSoN0jVDKlJ65WHlR3QdHBRU8gu2gnBdA5IcXEDiaYAk82D7WXGZGXmY+XhM5JOKUB63+in
 LxiEE7TZd4ywElKURpL3BYU+h+ji/Z8dDNex9Z7P5wyAVKnraIj17C9MwTbD2Qjmhr4l2z3ISuA
 6zBUt0bulE2MdbGR9djNY/BllDeyyj/3PUKSlSS1sHdsLaGQ4TngmdWB0GTkYuQVeCkCfk//jSF
 cs0joR8+pVee3ZnJkNMwYTEALNrWSc49CCldFroQsWbBdn9Z5WhmsiDVOz7RTMSV/B6+n1nLerV
 SZfkrhtF7/ZYRhB6yeXu8rR0NtzooI5EbksfamBfxFD3JfZBW5IwZR4RKJg56XAs4I59Tn3uEI6
 p9xhu9M1D3wn2buSZ9w==
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX4k3rANG9krdl
 fWrH/opl5OlT9Gf6CLXwRpajQXkF4G8fh4xpd9TkxkLvOEVMHGsmEwJDVDDTyW3u5tRTWc1oXEx
 UreLuwwK8yWKUTe4Ph1/DsruK0iFtJI=
X-Authority-Analysis: v=2.4 cv=cq0OAF4i c=1 sm=1 tr=0 ts=6b38a4e8 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=eG3WmpGALsbKIvMRAg8A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 bulkscore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701020028

Document the Power State Change Reasons Recording (PSCRR) sysfs interface
under /sys/kernel/pscrr/: the per-provider directories and their name,
device, reason, caps, supported_reasons and record_policy attributes,
including the stable reason token values.

Co-developed-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
Reviewed-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

Changes v18:
- Bump the ABI Date: fields to January 2027.

Changes V17:
- Add Reviewed-by tags from Daniel Lezcano
Changes v15:
- Add Reviewed-by tags from Matti Vaittinen.
changes v12:
- rewrite for the per-provider interface (providerN/ directories with
  caps, supported_reasons and record_policy)
- rename the file to sysfs-kernel-pscrr to match the sysfs path
- refresh KernelVersion/Date
- drop Reviewed-by: Matti Vaittinen; the documentation was rewritten
changes v8:
- simplify and clarify example sysfs value comments
- add note that not all values are meaningful on every system
changes v7:
- document expected values
---
 Documentation/ABI/testing/sysfs-kernel-pscrr | 108 +++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-pscrr b/Documentation/ABI/testing/sysfs-kernel-pscrr
new file mode 100644
index 000000000000..6509f8e28037
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-pscrr
@@ -0,0 +1,108 @@
+What:		/sys/kernel/pscrr/
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		Root directory of the Power State Change Reason Recording
+		(PSCRR) framework. It contains one subdirectory per registered
+		reason provider, named providerN (N is an arbitrary, stable
+		index assigned at registration).
+
+		A provider is either a hardware reason source (a PMIC, SoC
+		reset controller or watchdog exposing a reset cause) or a
+		recorder that persists the current reason across a power cycle
+		(e.g. an NVMEM or RTC scratch cell). The set of reasons is
+		deliberately not collapsed to a single "winning" cause, since
+		resets are often multi-causal.
+
+What:		/sys/kernel/pscrr/providerN/name
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		(RO) Human-readable label identifying the provider, e.g.
+		"pca9450" or "nvmem".
+
+What:		/sys/kernel/pscrr/providerN/device
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		Symbolic link to the backing struct device of the provider.
+		Present only for providers that are bound to a device.
+
+What:		/sys/kernel/pscrr/providerN/reason
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		The set of power state change reasons observed by this
+		provider, as a space-separated list of reason tokens (an
+		empty line means no reason is recorded).
+
+		The attribute is writable only for providers that can record
+		a reason; for a pure hardware source it is read-only. A write
+		records one reason and accepts either a reason token or its
+		decimal index. The tokens and their stable numeric values are:
+
+		==  =================  ============================================
+		0   unknown            Unknown or unspecified reason
+		1   under-voltage      Supply voltage dropped below a safe level
+		2   over-current       Excessive current draw / possible short
+		3   regulator-failure  Voltage regulator failure
+		4   over-temperature   Unsafe temperature detected
+		5   ec-panic           Embedded controller (EC) panic
+		6   power-on           Regular cold power-on
+		7   watchdog           Watchdog timeout
+		8   software           Software-initiated reset or reboot
+		9   external           External reset input asserted
+		10  rtc                RTC-triggered wake-up or power-on
+		11  reset-button       User reset button
+		12  cpu-clock-failure  CPU clock failure
+		13  crystal-failure    Crystal oscillator failure
+		==  =================  ============================================
+
+		The numeric order is stable ABI: new reasons are only ever
+		appended. A provider may support only a subset of these; see
+		"supported_reasons".
+
+What:		/sys/kernel/pscrr/providerN/caps
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		(RO) Space-separated list of the provider's non-default
+		capabilities. Being readable and storing a single reason are
+		the defaults and are not listed. Currently defined:
+
+		========  ==============================================
+		writable  the provider can record a reason (see "reason"
+		          and "record_policy")
+		========  ==============================================
+
+		An empty line therefore denotes a read-only, single-slot
+		provider.
+
+What:		/sys/kernel/pscrr/providerN/supported_reasons
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		(RO) Space-separated list of the reason tokens (see "reason")
+		this provider is able to report or record. A provider that
+		supports every reason lists them all.
+
+What:		/sys/kernel/pscrr/providerN/record_policy
+Date:		January 2027
+KernelVersion:	7.5
+Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
+Description:
+		(RW) Policy used when more than one reason is recorded during a
+		single power cycle. Present only for providers that can record
+		(see "caps"). Valid values are:
+
+		=====  =================================================
+		first  keep the first reason recorded this cycle (the
+		       root cause); this is the default
+		last   overwrite with the most recently recorded reason
+		=====  =================================================

-- 
2.34.1

