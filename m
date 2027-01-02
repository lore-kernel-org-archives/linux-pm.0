Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874313;
	b=BoGoDk9ktzeqqz/BuQ1Hgle0MiMmhpp5Uw4c1nnN1k0mUKmVDiD0Ibva/i/D8NgURTXP
	 nsbafW+8UGCsbbEvudAL4IdWF+GNGIZ1xtvOc0E9KIIzFuk+fxJWUuf9B2Y6MFh1CZZan
	 cIjf3dbgMvRnj713zOM/k4rZt9DqaNFQ2YkWVqghU60MSnGKNseo7mfJkcCQMzp54qsJJ
	 74HFGPAbl7sQEhnEtePBUXdxoR6elof2/rIAagBuRhSQN/r5spy0Im+GuSKFC9EZypbJ+
	 xamOQ4v4Z+ylYMCEkFGpgb/tT+nkFKRJ0cMmqIChv+hQZ4s+UkXV3bbg10xNsvASmNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874313;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9oYqOA8qVEaWJlgXZGfI9ZO9nF9A327s8Zq68KN23dk=;
	b=LmXy9aMIn/8npUg5aX0AOrWio1EUGziPoWO26zlOK04abEr8CXXQqUg1wWOzG9D8ovFy
	 c411/MTDV+MwqLV8h0GyN8FG7+5I8Bur7Th0RDCNcFCFNU205AsfNXgSbyR+A3TwcQZyg
	 Yz6sHyVbHR4laZok0z0Y42QQv688JwIWyYAAo1zny+2q38eN10kx2Aju7oyjFRQ9NT2dO
	 7UFxs2ZBIXCH0UaWsYsUesHGb327QwlL+YKnQhFU8fFbubvXwJH1IsCB7qPNDqcyLB/hR
	 9tgYWqQw++a8PSfmZ3uKlPcQiAx+NhCvvdbw+GOfZBVRf8fknzgCiwmrQTObgtVowVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="o8RhJ/Wr";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z1P1tC5h;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB49606A687
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 07:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB49606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o8RhJ/Wr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z1P1tC5h
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026kKZI2264842
	for <linux-pm@vger.kernel.org>; Sat, 2 Jan 2027 07:18:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9oYqOA8qVEaWJlgXZGfI9ZO9nF9A327s8Zq68KN23dk=; b=o8RhJ/Wr59i6bcct
	+9x0UXF19WB04XNbBdmD3imr0GRlnqXxLetmkx6PPtIk2OJli0FNFRICFZBTah5l
	gp9OojCZrCfGYxlw09CNwGdtWFqIc5Jup48FCzwP7nGG5/324/D7l1Jd/7ZsI+qU
	75RjR1IHmvMg0sqVTFVlzOdRQstpkYSLbW/xIO2Hz43qi4pGvDKVexhC3nlHkx9k
	ds1J1L7x5UuuzF3nZq7zjb7gfNGwztE7BQb6BpTPwnjvKNe/V4zOj19NHlgcW/aB
	UHZwOU0DBzzfNTFzUn5I1y213Gpp8iZdQLi1euTBJiqACnV4lKGSWC/g+rogR2G/
	wPZrgQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxrjj8bum-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 07:18:31 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbb2d6174aso12081569a91.0
        for <linux-pm@vger.kernel.org>; Fri, 01 Jan 2027 23:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798874310; x=1799479110; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9oYqOA8qVEaWJlgXZGfI9ZO9nF9A327s8Zq68KN23dk=;
        b=Z1P1tC5hiWAZj1wOEeDko2I87n6J/iL9+dWp0lD/cZAqhL6+Ia1ohrX2xCHvRFGslw
         3I+km8mAkc1ZWBiKQ2UYs8S/oRNVn84hq5cQUODBxP5nc+8vod0NyxGt15AF7WTZsfDe
         5T9JtO0/qSRmcl2gNqHH7RXeUurbTrL5sytFF+xxZmseSHZAvDSr9hkY4wy7ixf3pyk+
         c9MwlXQ5lYi3I99cdZnHZLlmbVf7cI0c0OhFJQSAwdB/iqpuUDDoLN1Be5/Ctam+8LW9
         rB2MkfuKqpffOFg6x4Bk+F1PagsAZn2DZ0CJeQrb7ST8nk4qR4lwvDpAS7JL9pbHRx1b
         hwmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874310; x=1799479110;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9oYqOA8qVEaWJlgXZGfI9ZO9nF9A327s8Zq68KN23dk=;
        b=0dAT0mQViUf8CMLp2IrBwuKfSqTeaALiKb9ib0EKmPfegJQCSri35XShCZj2HCaWU9
         H3hZYZ6K5/XZt/SIrpDUEF13EAA6tIEm7HZ+/5tK7MgkShnwsFzwkFOZjxSXLBK3IVU1
         txLwraROolhkwQKBNDpWVbOErY/sANMTNx3ThKviTn6yDNXdy6arPuFCpvWovCOnCkq3
         2pAQHXZ80GcCw3E/tEnFZqRzv+j8PfcYvVfykdp84ueWqWB4KGpvP/OAjxSOxcqoh5Ze
         7SvFvgQV+B7ktdGd2YNSoixCiQlVb8dBs/aOwfl1m+lBSf5qdeW7U91lmGHhywmHiylH
         p0Og==
X-Forwarded-Encrypted: i=1; AL+hErEw2k2c3M6SCcoTYSxywTqKbYVgWjPGVF15nriwaFJ6+8WozixX5uJeHKFF3ecLXBahJDyKzOtbFg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHnUiK0YC+pZSdn3FFnIxenT2xalkqWuu4c+NwQPxnd2T4vEX7E
	CeC0y7Q7PbSEeeni6p6sdfq6WQlQsYgyRxvvqkzlOxEbQ9OhW99rgkVBvyMUnoCNNRzLHeTij3c
	5y/3AFfKVQJ+FqzLrlpeKuWYM2vmCLxnfzEUMZsKs5ef6ahRO2Q5CDpA7+XIZ
X-Gm-Gg: AZFdTZcx+f6Hn05GmLjy21UCLZBh1rVy3PRO8WNQplhhrFU5JMIzHGphksYwghXt8V9
	h3h2nP3ETB3wpa4IZ1mldxMtAdzh2SeXJPLSx1KLCnAQHdKubQn7DNO8ljKZlHzOnjvFAAOqVhr
	GkNtE3gLwjuTCEZchMIefqdgdxzp0kq/Ko7SIueM6WXy9PYyD7xcBnpedfl+RurcbweE5Xhdt0a
	oHhbwmgrhZxBeQZx0c0Bu01lcuSgvRqe46BFqXSx4iGdIOt4hl74D2jNvBn8Lr+IGcioVmQWPKT
	HYSb7vsbbQ4x4/LxdCK5LiqnolvTP7X1T7FnkAK+uIy4c8dTfPq19ZY/Lt0zR+2+ClWuOocbqAp
	53kx6kQMCiIKhuKPtjATKmqF2+jYHCjWDFxhw/TMba408IP9WawoGlBijj8p9txucaNNUsTTWKE
	FgiNmaF18fPJYRCpTIAQ==
X-Received: by 2002:a17:90b:1c08:b0:3a4:f8da:2478 with SMTP id 98e67ed59e1d1-3bbbb48b293mr27113084a91.29.1798874309966;
        Fri, 01 Jan 2027 23:18:29 -0800 (PST)
X-Received: by 2002:a17:90b:1c08:b0:3a4:f8da:2478 with SMTP id 98e67ed59e1d1-3bbbb48b293mr27113042a91.29.1798874309033;
        Fri, 01 Jan 2027 23:18:29 -0800 (PST)
Received: from hu-ffaruque-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm29602822b3a.49.2027.01.01.23.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:18:28 -0800 (PST)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 12:47:42 +0530
Subject: [PATCH v18 2/6] reboot: hw_protection_trigger: use standardized
 numeric shutdown/reboot reasons instead of strings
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
Message-Id: <20270102-pscrr-framework-v18-2-51cecce4faf5@oss.qualcomm.com>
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
        kernel test robot <lkp@intel.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Bradley Morgan <bradley.morgan@linux.dev>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: 24jK2grtn485JCeTKvMC1aTyRFGkF191
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX1PH6ludgVrXU
 PD/l93WFTsYLRENtZl5/HLKT2d+TZn2z5QYOV/Sqowtu+LZyA4MmBz9tip20Dqcam5zk2JCN2IM
 AxejNUVOvjKo4aCUkmBZ3Y49DdiJz7Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX/DUCS3SGEHpm
 k2rAZl4y8264yk/47Y4gvuCnBP1qwBCmx0ToQnmrhkZw/pofZOtipYBz8Se/RKePkEmCkwbAYwy
 rqUARlvGhS1ffXHivLPSv80Eaah1LfKUQXBeq/9zH5eHo08RmcQC3NIOLfEhioMxLCeRcoLkN5y
 onhIjw3JXAk4xSfLzNgc54Zik87BmFwWcB6BKZElVw44TScxUEmtAdlQvyQoAB7fLx82p+AMriH
 H0PiLUg1af06z+IKxQksfvBv6udrF1iSSalGDt2XbYYrpCcYS0n44NheKi2YfJZ+oVclTDNk9qI
 IUOfYAKwKYrFtcRKu2xcm5/PnEgKRFmi0eVBbqN2Xw/rygtCoG92c3JYWe/Do6YSI3zGTtq9BHj
 kPW85hfFr3TPXQD/G3Xe/7f4+K8Vu+xLJJ0mWhtEf1BbjHiM1TNb5giJ14epuMH5m+hSeCWGOs6
 B/+ZzwTn/unSi/2/vdQ==
X-Authority-Analysis: v=2.4 cv=QbzzLcbv c=1 sm=1 tr=0 ts=6b38a4c7 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=pGLkceISAAAA:8 a=KKAkSRfTAAAA:8
 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=ZiwPBeudBFV7Wnp7M0cA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=cvBusfyB2V15izCimMoJ:22 a=AKGiAy9iJ-JzxKVHQNES:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: 24jK2grtn485JCeTKvMC1aTyRFGkF191
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 clxscore=1015 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701020028

Prepares the kernel for the Power State Change Reason (PSCR) recorder,
which will store shutdown and reboot reasons in persistent storage.

Instead of using string-based reason descriptions, which are often too
large to fit within limited storage spaces (e.g., RTC clocks with only 8
bits of battery-backed storage), we introduce `enum psc_reason`. This
enumerates predefined reasons for power state changes, making it
efficient to store and retrieve shutdown causes.

Key changes:
- Introduced `enum psc_reason`, defining structured reasons for power state
  changes.
- Replaced string-based shutdown reasons with `psc_reason` identifiers.
- Implemented `get_psc_reason()` and `set_psc_reason()` for tracking the
  last shutdown cause.
- Added `psc_reason_to_str()` to map enum values to human-readable strings.
- Updated `hw_protection_trigger()` to use `psc_reason` instead of string
  parameters.
- Updated all consumers of `hw_protection_trigger()` to pass an appropriate
  `psc_reason` value instead of a string.
- All structured logs now go through a single `pr_emerg()` in
  `__hw_protection_trigger()`, providing consistent output:
    HARDWARE PROTECTION <action>: <reason-code> (<reason-string>)

Co-developed-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
Acked-by: Mark Brown <broonie@kernel.org>
Acked-by: Tzung-Bi Shih <tzungbi@kernel.org>
Acked-by: Daniel Lezcano <daniel.lezcano@linaro.org>
Reviewed-by: Bradley Morgan <brads@mainlining.org>
Reviewed-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/202610130313.ziYum5Kq-lkp@intel.com/
Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

changes v18:
- regulator: core: don't fall through to an emergency shutdown on
  non-fatal events; the default case in regulator_handle_critical() now
  returns (Sashiko).
- Latch psc_first_reason atomically with try_cmpxchg() so a hardirq
  regulator notifier cannot race a process-context trigger (Sashiko).

changes v17:
- Fix macsmc-power build failure (reported by the kernel test robot)
  caused by hw_protection_trigger() API update.
- Use the appropriate PSC reason enum instead of a string argument.

changes v16:
- Add Reviewed-by tag from Bradley Morgan.
- Add Reviewed-by tag from Daniel Lezcano.
- Remove unused PSCR_MAX_REASON macro - Daniel Lezcano.
- Rename "Invalid" string to "Invalid reason" - Daniel Lezcano
changes v12:
- drop Tested-by: Faruque Ansari and Francesco Valla; the end-to-end
  recording flow they tested has been reworked (multi-provider) and the
  recorder driver is no longer part of the series - re-testing is welcome
changes v10
- regulator_handle_critical: set pscr = PSCR_UNKNOWN for default case
- add Acked-by: Daniel Lezcano ..
changes v9:
- Remove redundant pr_crit() messages before hw_protection_trigger()
- Replace psc_reason_to_str() switch with static const string array
- Mark psc_last_reason as static
changes v8:
- add Acked/Reviewed-by.
changes v6:
- added in this version
(cherry picked from commit 29591d88486c392e2264de73c4e90106f181b33c)
---
 drivers/platform/chrome/cros_ec_lpc.c |   2 +-
 drivers/power/supply/macsmc-power.c   |   2 +-
 drivers/regulator/core.c              |  16 ++---
 drivers/regulator/irq_helpers.c       |   9 +--
 drivers/thermal/thermal_core.c        |   3 +-
 include/linux/reboot.h                |  78 ++++++++++++++++++++++-
 kernel/reboot.c                       | 115 ++++++++++++++++++++++++++++++++--
 7 files changed, 202 insertions(+), 23 deletions(-)

diff --git a/drivers/platform/chrome/cros_ec_lpc.c b/drivers/platform/chrome/cros_ec_lpc.c
index 4ddd3ca0effa..a9224d29215c 100644
--- a/drivers/platform/chrome/cros_ec_lpc.c
+++ b/drivers/platform/chrome/cros_ec_lpc.c
@@ -455,7 +455,7 @@ static void cros_ec_lpc_acpi_notify(acpi_handle device, u32 value, void *data)
 		blocking_notifier_call_chain(&ec_dev->panic_notifier, 0, ec_dev);
 		kobject_uevent_env(&ec_dev->dev->kobj, KOBJ_CHANGE, (char **)env);
 		/* Begin orderly shutdown. EC will force reset after a short period. */
-		__hw_protection_trigger("CrOS EC Panic", -1, HWPROT_ACT_SHUTDOWN);
+		__hw_protection_trigger(PSCR_EC_PANIC, -1, HWPROT_ACT_SHUTDOWN);
 		/* Do not query for other events after a panic is reported */
 		return;
 	}
diff --git a/drivers/power/supply/macsmc-power.c b/drivers/power/supply/macsmc-power.c
index ad2c4dea0334..826b126840e5 100644
--- a/drivers/power/supply/macsmc-power.c
+++ b/drivers/power/supply/macsmc-power.c
@@ -584,7 +584,7 @@ static void macsmc_power_critical_work(struct work_struct *wrk)
 		 * Shutdown is now imminent. Kick userspace again and give it some
 		 * brief time to (hopefully) flush what's needed, before forcing.
 		 */
-		hw_protection_trigger("Battery voltage below design minimum", 1500);
+		hw_protection_trigger(PSCR_UNDER_VOLTAGE, 1500);
 	}
 
 	/*
diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index 8b734c2d9c84..2808f47483c6 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -5652,26 +5652,26 @@ EXPORT_SYMBOL_GPL(regulator_bulk_free);
 static void regulator_handle_critical(struct regulator_dev *rdev,
 				      unsigned long event)
 {
-	const char *reason = NULL;
+	enum psc_reason pscr;
 
 	if (!rdev->constraints->system_critical)
 		return;
 
 	switch (event) {
 	case REGULATOR_EVENT_UNDER_VOLTAGE:
-		reason = "System critical regulator: voltage drop detected";
+		pscr = PSCR_UNDER_VOLTAGE;
 		break;
 	case REGULATOR_EVENT_OVER_CURRENT:
-		reason = "System critical regulator: over-current detected";
+		pscr = PSCR_OVER_CURRENT;
 		break;
 	case REGULATOR_EVENT_FAIL:
-		reason = "System critical regulator: unknown error";
-	}
-
-	if (!reason)
+		pscr = PSCR_REGULATOR_FAILURE;
+		break;
+	default:
 		return;
+	}
 
-	hw_protection_trigger(reason,
+	hw_protection_trigger(pscr,
 			      rdev->constraints->uv_less_critical_window_ms);
 }
 
diff --git a/drivers/regulator/irq_helpers.c b/drivers/regulator/irq_helpers.c
index 6f20a1adbbcc..04f6953d9657 100644
--- a/drivers/regulator/irq_helpers.c
+++ b/drivers/regulator/irq_helpers.c
@@ -66,15 +66,16 @@ static void regulator_notifier_isr_work(struct work_struct *work)
 reread:
 	if (d->fatal_cnt && h->retry_cnt > d->fatal_cnt) {
 		if (!d->die)
-			return hw_protection_trigger("Regulator HW failure? - no IC recovery",
+			return hw_protection_trigger(PSCR_REGULATOR_FAILURE,
 						     REGULATOR_FORCED_SAFETY_SHUTDOWN_WAIT_MS);
+
 		ret = d->die(rid);
 		/*
 		 * If the 'last resort' IC recovery failed we will have
 		 * nothing else left to do...
 		 */
 		if (ret)
-			return hw_protection_trigger("Regulator HW failure. IC recovery failed",
+			return hw_protection_trigger(PSCR_REGULATOR_FAILURE,
 						     REGULATOR_FORCED_SAFETY_SHUTDOWN_WAIT_MS);
 
 		/*
@@ -255,13 +256,13 @@ static irqreturn_t regulator_notifier_isr(int irq, void *data)
 	if (d->fatal_cnt && h->retry_cnt > d->fatal_cnt) {
 		/* If we have no recovery, just try shut down straight away */
 		if (!d->die) {
-			hw_protection_trigger("Regulator failure. Retry count exceeded",
+			hw_protection_trigger(PSCR_REGULATOR_FAILURE,
 					      REGULATOR_FORCED_SAFETY_SHUTDOWN_WAIT_MS);
 		} else {
 			ret = d->die(rid);
 			/* If die() failed shut down as a last attempt to save the HW */
 			if (ret)
-				hw_protection_trigger("Regulator failure. Recovery failed",
+				hw_protection_trigger(PSCR_REGULATOR_FAILURE,
 						      REGULATOR_FORCED_SAFETY_SHUTDOWN_WAIT_MS);
 		}
 	}
diff --git a/drivers/thermal/thermal_core.c b/drivers/thermal/thermal_core.c
index e8d4da0aeac3..d29be36788e5 100644
--- a/drivers/thermal/thermal_core.c
+++ b/drivers/thermal/thermal_core.c
@@ -319,11 +319,10 @@ static void thermal_zone_device_halt(struct thermal_zone_device *tz,
 	 * Its a must for forced_emergency_poweroff_work to be scheduled.
 	 */
 	int poweroff_delay_ms = CONFIG_THERMAL_EMERGENCY_POWEROFF_DELAY_MS;
-	const char *msg = "Temperature too high";
 
 	dev_emerg(&tz->device, "%s: critical temperature reached\n", tz->type);
 
-	__hw_protection_trigger(msg, poweroff_delay_ms, action);
+	__hw_protection_trigger(PSCR_OVER_TEMPERATURE, poweroff_delay_ms, action);
 }
 
 void thermal_zone_device_critical(struct thermal_zone_device *tz)
diff --git a/include/linux/reboot.h b/include/linux/reboot.h
index aa08c3bbbf59..190b5838fda1 100644
--- a/include/linux/reboot.h
+++ b/include/linux/reboot.h
@@ -178,6 +178,73 @@ void ctrl_alt_del(void);
 extern void orderly_poweroff(bool force);
 extern void orderly_reboot(void);
 
+
+/**
+ * enum psc_reason - Enumerates reasons for power state changes.
+ *
+ * This enum defines various reasons why a system might transition into a
+ * shutdown, reboot, or kexec state. While originally intended for hardware
+ * protection events, `psc_reason` can be extended to track other system
+ * transitions, such as controlled reboots triggered by software or
+ * maintenance operations.
+ *
+ * The values in this enumeration provide structured and standardized
+ * identifiers that replace free-form string descriptions. They are designed
+ * to be stored efficiently, making them suitable for use in environments
+ * with limited storage, such as battery-backed RTC registers, non-volatile
+ * memory, or bootloader communication mechanisms.
+ *
+ * Importantly, the order of these values **must remain stable**, as
+ * bootloaders, user-space tools, or post-mortem investigation utilities
+ * may rely on their numerical representation for consistent behavior.
+ *
+ * @PSCR_UNKNOWN: Unknown or unspecified reason for the power state change.
+ *	This value serves as a default when no explicit cause is recorded.
+ *
+ * @PSCR_UNDER_VOLTAGE: Shutdown or reboot triggered due to supply voltage
+ *      dropping below a safe threshold. This helps prevent instability or
+ *      corruption caused by insufficient power.
+ *
+ * @PSCR_OVER_CURRENT: System shutdown or reboot due to excessive current draw,
+ *      which may indicate a short circuit, an overloaded power rail, or other
+ *      hardware faults requiring immediate action.
+ *
+ * @PSCR_REGULATOR_FAILURE: A critical failure in a voltage regulator, causing
+ *      improper power delivery. This may be due to internal component failure,
+ *      transient conditions, or external load issues requiring mitigation.
+ *
+ * @PSCR_OVER_TEMPERATURE: System shutdown or reboot due to excessive thermal
+ *	conditions. This attempts to prevent hardware damage when temperature
+ *	sensors detect unsafe levels, often impacting CPUs, GPUs, or power
+ *	components.
+ *
+ * @PSCR_EC_PANIC: Shutdown or reboot triggered by an Embedded Controller (EC)
+ *	panic. The EC is a microcontroller responsible for low-level system
+ *	management, including power sequencing, thermal control, and battery
+ *	management. An EC panic may indicate critical firmware issues, power
+ *	management errors, or an unrecoverable hardware fault requiring
+ *	immediate response. The EC reports the panic itself (e.g. the ACPI
+ *	notify value ACPI_NOTIFY_CROS_EC_PANIC on ChromeOS EC hardware); the
+ *	kernel only relays that report, see cros_ec_lpc_acpi_notify().
+ *
+ * @PSCR_REASON_COUNT: Number of defined power state change reasons. This
+ *	value is useful for range checking and potential future extensions
+ *	while maintaining compatibility.
+ */
+enum psc_reason {
+	PSCR_UNKNOWN,
+	PSCR_UNDER_VOLTAGE,
+	PSCR_OVER_CURRENT,
+	PSCR_REGULATOR_FAILURE,
+	PSCR_OVER_TEMPERATURE,
+	PSCR_EC_PANIC,
+
+	/* Number of reasons */
+	PSCR_REASON_COUNT,
+};
+
+const char *psc_reason_to_str(enum psc_reason reason);
+
 /**
  * enum hw_protection_action - Hardware protection action
  *
@@ -191,13 +258,13 @@ extern void orderly_reboot(void);
  */
 enum hw_protection_action { HWPROT_ACT_DEFAULT, HWPROT_ACT_SHUTDOWN, HWPROT_ACT_REBOOT };
 
-void __hw_protection_trigger(const char *reason, int ms_until_forced,
+void __hw_protection_trigger(enum psc_reason reason, int ms_until_forced,
 			     enum hw_protection_action action);
 
 /**
  * hw_protection_trigger - Trigger default emergency system hardware protection action
  *
- * @reason:		Reason of emergency shutdown or reboot to be printed.
+ * @reason:		Reason of emergency shutdown or reboot.
  * @ms_until_forced:	Time to wait for orderly shutdown or reboot before
  *			triggering it. Negative value disables the forced
  *			shutdown or reboot.
@@ -206,11 +273,16 @@ void __hw_protection_trigger(const char *reason, int ms_until_forced,
  * hardware from further damage. The exact action taken is controllable at
  * runtime and defaults to shutdown.
  */
-static inline void hw_protection_trigger(const char *reason, int ms_until_forced)
+static inline void hw_protection_trigger(enum psc_reason reason,
+					 int ms_until_forced)
 {
 	__hw_protection_trigger(reason, ms_until_forced, HWPROT_ACT_DEFAULT);
 }
 
+enum psc_reason get_psc_reason(void);
+enum psc_reason get_psc_first_reason(void);
+void set_psc_reason(enum psc_reason reason);
+
 /*
  * Emergency restart, callable from an interrupt handler.
  */
diff --git a/kernel/reboot.c b/kernel/reboot.c
index fe7973bff620..53a095553827 100644
--- a/kernel/reboot.c
+++ b/kernel/reboot.c
@@ -13,6 +13,7 @@
 #include <linux/export.h>
 #include <linux/kexec.h>
 #include <linux/kmsg_dump.h>
+#include <linux/power/power_on_reason.h>
 #include <linux/rcupdate.h>
 #include <linux/reboot.h>
 #include <linux/sched/signal.h>
@@ -51,6 +52,8 @@ int reboot_default = 1;
 int reboot_cpu;
 enum reboot_type reboot_type = BOOT_ACPI;
 int reboot_force;
+static enum psc_reason psc_last_reason = PSCR_UNKNOWN;
+static enum psc_reason psc_first_reason = PSCR_UNKNOWN;
 
 struct sys_off_handler {
 	struct notifier_block nb;
@@ -1023,10 +1026,111 @@ static void hw_failure_emergency_schedule(enum hw_protection_action action,
 			      msecs_to_jiffies(action_delay_ms));
 }
 
+/**
+ * get_psc_reason - Retrieve the last recorded power state change reason.
+ *
+ * This function returns the most recent power state change reason stored
+ * in `psc_last_reason`. The value is set using `set_psc_reason()` when a
+ * shutdown, reboot, or kexec event occurs.
+ *
+ * The reason can be used for system diagnostics, post-mortem analysis, or
+ * debugging unexpected power state changes. Bootloaders or user-space tools
+ * may retrieve this value to determine why the system last transitioned to
+ * a new power state.
+ *
+ * Return: A value from `enum psc_reason`, indicating the last known power
+ * state change reason.
+ */
+enum psc_reason get_psc_reason(void)
+{
+	return READ_ONCE(psc_last_reason);
+}
+EXPORT_SYMBOL_GPL(get_psc_reason);
+
+/**
+ * get_psc_first_reason - Retrieve the first power state change reason.
+ *
+ * Returns the first meaningful (non-PSCR_UNKNOWN) reason recorded during this
+ * boot, i.e. the root cause, as opposed to get_psc_reason() which returns the
+ * most recent one. A later event (a watchdog pretimeout, a kernel panic, ...)
+ * updates the last reason but leaves this one untouched, so a recorder using
+ * the "first" record policy can preserve the original cause.
+ *
+ * Return: A value from `enum psc_reason`.
+ */
+enum psc_reason get_psc_first_reason(void)
+{
+	return READ_ONCE(psc_first_reason);
+}
+EXPORT_SYMBOL_GPL(get_psc_first_reason);
+
+/**
+ * set_psc_reason - Set the reason for the last power state change.
+ *
+ * @reason: A value from `enum psc_reason` indicating the cause of the power
+ *          state change.
+ *
+ * This function records the reason for a shutdown, reboot, or kexec event
+ * by storing it in `psc_last_reason`. It ensures that the value remains
+ * consistent within the running system, allowing retrieval via
+ * `get_psc_reason()` for diagnostics, logging, or post-mortem analysis.
+ *
+ * Persistence Consideration:
+ * - This function **does not persist** the recorded reason across power cycles.
+ * - After a system reset or complete power loss, the recorded reason is lost.
+ * - To store power state change reasons persistently, additional tools such as
+ *   the Power State Change Reason Recorder (PSCRR) framework should be used.
+ */
+void set_psc_reason(enum psc_reason reason)
+{
+	enum psc_reason expected = PSCR_UNKNOWN;
+
+	WRITE_ONCE(psc_last_reason, reason);
+
+	/*
+	 * Latch the first meaningful reason of this boot as the root cause, so
+	 * that a later event overwriting the last reason does not hide it from
+	 * a recorder using the "first" record policy. Use try_cmpxchg() so the
+	 * latch is atomic against concurrent callers, e.g. a hardirq regulator
+	 * notifier racing with a process-context trigger.
+	 */
+	if (reason != PSCR_UNKNOWN)
+		try_cmpxchg(&psc_first_reason, &expected, reason);
+}
+EXPORT_SYMBOL_GPL(set_psc_reason);
+
+static const char * const pscr_reason_strs[] = {
+	[PSCR_UNKNOWN]            = POWER_ON_REASON_UNKNOWN,
+	[PSCR_UNDER_VOLTAGE]      = POWER_ON_REASON_BROWN_OUT,
+	[PSCR_OVER_CURRENT]       = POWER_ON_REASON_OVER_CURRENT,
+	[PSCR_REGULATOR_FAILURE]  = POWER_ON_REASON_REGULATOR_FAILURE,
+	[PSCR_OVER_TEMPERATURE]   = POWER_ON_REASON_OVER_TEMPERATURE,
+	[PSCR_EC_PANIC]           = POWER_ON_REASON_EC_PANIC,
+};
+
+/**
+ * psc_reason_to_str - Converts a power state change reason enum to a string.
+ * @reason: The `psc_reason` enum value to be converted.
+ *
+ * This function provides a human-readable string representation of the power
+ * state change reason, making it easier to interpret logs and debug messages.
+ *
+ * Return:
+ * - A string corresponding to the given `psc_reason` value.
+ * - `"Invalid reason"` if the value is not recognized.
+ */
+const char *psc_reason_to_str(enum psc_reason reason)
+{
+	if (reason < 0 || reason >= PSCR_REASON_COUNT)
+		return "Invalid reason";
+	return pscr_reason_strs[reason];
+}
+EXPORT_SYMBOL_GPL(psc_reason_to_str);
+
 /**
  * __hw_protection_trigger - Trigger an emergency system shutdown or reboot
  *
- * @reason:		Reason of emergency shutdown or reboot to be printed.
+ * @reason:		Reason of emergency shutdown or reboot.
  * @ms_until_forced:	Time to wait for orderly shutdown or reboot before
  *			triggering it. Negative value disables the forced
  *			shutdown or reboot.
@@ -1038,7 +1142,7 @@ static void hw_failure_emergency_schedule(enum hw_protection_action action,
  * pending even if the previous request has given a large timeout for forced
  * shutdown/reboot.
  */
-void __hw_protection_trigger(const char *reason, int ms_until_forced,
+void __hw_protection_trigger(enum psc_reason reason, int ms_until_forced,
 			     enum hw_protection_action action)
 {
 	static atomic_t allow_proceed = ATOMIC_INIT(1);
@@ -1046,8 +1150,11 @@ void __hw_protection_trigger(const char *reason, int ms_until_forced,
 	if (action == HWPROT_ACT_DEFAULT)
 		action = hw_protection_action;
 
-	pr_emerg("HARDWARE PROTECTION %s (%s)\n",
-		 hw_protection_action_str(action), reason);
+	set_psc_reason(reason);
+
+	pr_emerg("HARDWARE PROTECTION %s: %i (%s)\n",
+		 hw_protection_action_str(action), reason,
+		 psc_reason_to_str(reason));
 
 	/* Shutdown should be initiated only once. */
 	if (!atomic_dec_and_test(&allow_proceed))

-- 
2.34.1

