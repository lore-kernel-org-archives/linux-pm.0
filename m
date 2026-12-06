Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598311;
	b=dmAaVyuvCVIAjmycyX975zpxcHv6ajTpwmZdKvkJKDqzQS+DvSqLiQeSNFQovSKBNH2B
	 vs/oNHY3yISDMzwKreLPCrynDG6jBdeAVxRf6tNFK6xqf2mCjQD5Qd0neQnjL/g5auKqd
	 Y3BZziqPQSqEyqIo0gAZ10jilm9gmigjbiuQ/c05AWRf7GStiMbFaWldWurZ7EbSDgbh0
	 lTJkihMhe/CmySzBdxALOfYuIn8dLc9P5SYKwpiyDOfHQ7uQlSRZtEJpI5jFuG8yXymbO
	 5yQ8gGTP4sgCWUPr28Ua+fU053RogPAe+idJKCM6bBwo+FWgZJOz+0VEy5xps5DsnoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HGGmze+5p7e9RUU9u30yu447S04nxLV3XhVMQQUcqy4=;
	b=nncton7F7yuVMnOZ3fBOR3QA1HAkU0HGC56dHi/cNjAaBAziXE/nswptnHJarSkv5OCC
	 1wBtFpiuMRHEVZztX7TSs82sJBSCGhxRO4S4Z7SSb2VWLe7WxjNpacxYWzomJqFsIW75H
	 S2SOu/y2MXuLR+Oa3LuW5X1jjbYYaG7XPXEAyPuzwuxUGBNUhlo98DAKWZcafK8AekhG6
	 HVz0N5+iWO6ieULjFhY3+PN1rnyErVGJ7q0G0I50VwArVcOj5IZd1RlJEkqaQlMGjgPBO
	 oWbWkjuvbClZRmxY8M9oj7PBAf69de8U2SW2tPKEUOLUbF34gtnZeElIEJpo4md+HKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=elCsSDfU;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29A160A262F
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 23:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D29A160A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=elCsSDfU
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5329af5fa7so205784066b.0
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 15:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598309; x=1797203109; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HGGmze+5p7e9RUU9u30yu447S04nxLV3XhVMQQUcqy4=;
        b=elCsSDfUJhY6dzEx3dr4+bHAfklId4Gc/IUeh7wb/vkRqWF99CNichhkVsxmc9LVaK
         KqdaDSqfSN4HK9rZL6Ctw8nadeRzEylk9lOyzCKKICpWAicBVIeMaHQWp7RqhmXFA8Hq
         cdBP3+SA5EUJ8dCM1ldJPDMXISksiIyguStOqWBtbId1uqVIGINANrwKioGJVAYH5nYS
         tyBY1sRTZP0fGIiPmpEQjFkFNwQzug6aWfE0BvLIi7f5K0waLVHBjhv4VYXq4M/AJ9R9
         FAq1w2FD3JrEkJO7es5uqT0sXxnl5JGJW+82Gtz7vl3D6H3ZTA0M2MmOORI1dJWAPdt+
         4b5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598309; x=1797203109;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HGGmze+5p7e9RUU9u30yu447S04nxLV3XhVMQQUcqy4=;
        b=MnASixo+HGncLcSDN+oZn1fpKA6w6XsLJPXIzfVHFB6uUOfwJgKR38aMqSXRGt6lcV
         XGCanjeripURIlFJyxamC5rqIzYkUPK/2z9jJJ5ehmFSGog+P307iwlWod72w76nkvnt
         PfZtNoM86uRvAI9j/gbekIMe946F58uAIoy1pkBLyD8EBj4II/gT2e4aZgV8tXSASw/k
         Y378209h0ALxZwtxwfVmo4n5hjEJIHZahr0Tf7fwt7mLLqLtmheywquQu5H9lbpGm4/p
         z4Lrx/LYdzbbmQYG/2RnAxzhZ2ZIEHE1hh2rz5FRenE83gyaeLkYDl4AG1ZR8G4hFcGn
         TBtQ==
X-Forwarded-Encrypted: i=1; AL+hErEA9JpbkaMBePq/qJ//HYOJO3Fi5EEJnK8ID2jHkhc2jcxJuMKnezZbv2Q0yVCYO47iH1s25Y9geg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/umGHCViLyjUAVKwWlolC2+5cvEB0vIZArEH6LvYH7dkvdzSE0
	0QiCk3+Gh0cwSr30qIfs2ArTOgUBgMP3/DB4xacVmt6mmKSc3MT4EAFlqHL4tJWbhQ==
X-Gm-Gg: AZFdTZeo9DZcPN7mS9LtrcnYLiZCTF7qGVZaa13kswkNsyTu7SiYwiXPst0+wjXKQN5
	yvrCk4+vazz6CoN2BLGTeNS6X1kAbwXvPhO5KbditmEiChURrzitFhY3o7kEfDWT6dNIgw77kzs
	iiymWZH+yqT0vrGude6ACp2zucMcJyAirLsIB6emMWijG26Ix1Oj05ZoaFhwhmKas/oIr61C1Z9
	D0CWqh7BkHzoqx0jcDx1Rway+6Vh+No7V7ZFdSJpuUzc+CTpiODS1zrYl/OTglXCdPzss/Hv7C6
	oL4XxJxt2TCFiOIvwbNFQoX6umfE7D35gTRmi6wjg2FmuE/UXf0g2HiJ7OVWvFsgnRbzewXRC85
	MYSf567sMb6LRvZRFaXWLVKjYsCDC8oxmuinl2vcfV7totvuG+lxghoyrz2UGRDNwOX51jC0AWC
	mXyIX9QrGFJjC4GflX3jkbPYiDhsAM8fW9/SzxaqF5w7l4kCZxhNh0gUf0g7+19c/JhzthtIiNo
	3AVVZEfHCjlh3X2NUMMPxxFG8MC4W8OCjVcbMpt9sFxcWthxNf3X2utKONbddrgtQqe58C4Rg5R
	aL5ivfcl6FyLNv6llF6s68WVhkMeirQeZX/bnqPyMO83iR7htjYoPmy5BQviXUY48pNFmhg1qtr
	DOBsE9thdfoQARrfij4OHLY70vbOk0CZi3ZXjbKas+zGOpAJJLz7hkEudz21pMBRDxoRID7gyJj
	bhaz0K9H+ArY5zdygAlsKdmwG6RUZW4pyjPLNktPDbrlFc5YC7Oq3aNbc0wy/2qdN1XpLJAhR5c
	5vstrkdaqBu9E6bTuYHJtdovsu2D2LW4couu2RACjmsegkq9+O4UlrEoXR3dP5XAGT7oVb9w4C5
	sxaFxHKIVQn3a6yqPLLgNLGWTBixdLgoAJYXZAPpR2lMLeGSgQdU+259mmMvpOn8
X-Received: by 2002:a17:906:c3d2:b0:c52:6fa0:5f1d with SMTP id a640c23a62f3a-c526fa060d1mr338346866b.35.1796598309272;
        Sun, 06 Dec 2026 15:05:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525d80542esm364709566b.25.2026.12.06.15.05.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:05:08 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Amit Kucheria <amitk@kernel.org>
Cc: Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Stephen Boyd <swboyd@chromium.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] thermal/drivers/qcom/tsens: Do not arm a threshold outside the trip range
Date: Mon,  7 Dec 2026 00:05:08 +0100
Message-ID: <20261206230508.629715-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

tsens_set_trips() clamps both bounds of the window to trip_min_temp and
trip_max_temp and always enables the upper and lower interrupts. With
no trip below the temperature the thermal core passes -INT_MAX, which
becomes trip_min_temp: 0 C on IPQ8074 and IPQ5332, -40 C on the IPs
with ADC-coded thresholds (v0, v0.1 and v1). Once the temperature is
below that value, the lower interrupt is asserted. The threaded handler
calls thermal_zone_device_update(), the core computes the same window,
thermal_zone_set_trips() returns early because nothing changed, and the
level interrupt fires again. The same happens on the upper side, from
trip_max_temp up to a trip above it.

On an IPQ8074 with the lower threshold of one sensor written above its
temperature, the uplow interrupt fired 42555 times in 5 seconds, and
the handler neither moved the threshold nor masked the interrupt.

Arm a bound only when it lies inside trip_min_temp..trip_max_temp, and
disable the interrupt of that side otherwise. -INT_MAX and INT_MAX ask
for no event. A trip outside the range is no longer signalled by an
interrupt and is seen only when the zone is polled; until now it was
reached only through the interrupt storm.

Fixes: 634e11d5b450 ("drivers: thermal: tsens: Add interrupt support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
The lower threshold write and the interrupt count above were done with
devmem on an IPQ8074 running a kernel without this patch. With this patch,
a userspace build of tsens_set_trips() and tsens_set_interrupt() taken
from this file, run against a model of one v2 sensor and of the core's
early return in thermal_zone_set_trips(), leaves the interrupt deasserted
at -5, -45 and 206 C where the unpatched code never stops.

I used Claude (Anthropic) to help write these patches.

 drivers/thermal/qcom/tsens.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/thermal/qcom/tsens.c b/drivers/thermal/qcom/tsens.c
index 3e5a501a4910e..61d4d8f8f1fa2 100644
--- a/drivers/thermal/qcom/tsens.c
+++ b/drivers/thermal/qcom/tsens.c
@@ -755,6 +755,7 @@ static int tsens_set_trips(struct thermal_zone_device *tz, int low, int high)
 	struct tsens_irq_data d;
 	unsigned long flags;
 	int high_val, low_val, cl_high, cl_low;
+	bool high_en, low_en;
 	u32 hw_id = s->hw_id;
 
 	if (tsens_version(priv) < VER_0_1) {
@@ -770,6 +771,17 @@ static int tsens_set_trips(struct thermal_zone_device *tz, int low, int high)
 	cl_high = clamp_val(high, priv->feat->trip_min_temp, priv->feat->trip_max_temp);
 	cl_low  = clamp_val(low, priv->feat->trip_min_temp, priv->feat->trip_max_temp);
 
+	/*
+	 * A bound outside trip_min_temp..trip_max_temp, such as -INT_MAX or
+	 * INT_MAX when there is no trip on that side, is not armed. A clamped
+	 * threshold would fire at a temperature the thermal core does not see
+	 * as a crossing: the window stays the same, set_trips() is not called
+	 * again, and the level interrupt stays asserted for as long as the
+	 * temperature is beyond the clamped value.
+	 */
+	high_en = cl_high == high;
+	low_en  = cl_low == low;
+
 	high_val = tsens_mC_to_hw(s, cl_high);
 	low_val  = tsens_mC_to_hw(s, cl_low);
 
@@ -780,13 +792,14 @@ static int tsens_set_trips(struct thermal_zone_device *tz, int low, int high)
 	/* Write the new thresholds and clear the status */
 	regmap_field_write(priv->rf[LOW_THRESH_0 + hw_id], low_val);
 	regmap_field_write(priv->rf[UP_THRESH_0 + hw_id], high_val);
-	tsens_set_interrupt(priv, hw_id, LOWER, true);
-	tsens_set_interrupt(priv, hw_id, UPPER, true);
+	tsens_set_interrupt(priv, hw_id, LOWER, low_en);
+	tsens_set_interrupt(priv, hw_id, UPPER, high_en);
 
 	spin_unlock_irqrestore(&priv->ul_lock, flags);
 
-	dev_dbg(dev, "[%u] %s: (%d:%d)->(%d:%d)\n",
-		hw_id, __func__, d.low_thresh, d.up_thresh, cl_low, cl_high);
+	dev_dbg(dev, "[%u] %s: (%d:%d)->(%d%s:%d%s)\n",
+		hw_id, __func__, d.low_thresh, d.up_thresh,
+		cl_low, low_en ? "" : " off", cl_high, high_en ? "" : " off");
 
 	return 0;
 }

base-commit: f79e51c70ef3209103fbe0200a1a012eaad763d9
-- 
2.53.0

