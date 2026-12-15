Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339454;
	b=BQx0EgBdeh1V6bgi29l9nk8Wf3fuDDT0A5Ctd11SRY1wdnZoVA79QJze/DwrLmnpBgDr
	 jIfwtzBwicpnhnxgkR++U+Ux0WZ3sUpjpAsl98XCqZvtbHq6Jurfw6xgaQ8K6vlqCiFUX
	 sTP3X6KBUl4bNDQUyfvKLYjivIyx5wsbjfltKM3aaqwgTJgDwVI6qc/YKCbHZMyapF29T
	 +1gXlI60OqOr8TCBzPWlXzyv1WiZ7hqWlhouObb/RZGcKD1pPqxcM/gYhrNgcp+YjKqH5
	 WaC/+ezd/+7zXK+agwbwLNpJZujipc4tWx08Ne7sga9fvL49od9AKab4oT2dP5C9biA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Jjrbwkse/AjNdF4JJVPOED6ouZv612Inr56dijfIOuA=;
	b=eiPRSOigBGNhHhB2zCCWXZdCrFPNxvXLf5IpHpIc7tFsCD2/nRhGP+Xg8iTZLdyFpACj
	 yG47mA/qG4A0rSpc6B5N+5yi1tGcEsXTnsMJURK2E9wJ9Gu3MlSjzfcl8ejtG2+OL1Wja
	 POtqjZdQhnmR8ClIBCPFSogr39eBpD3OAAc/k72IkoLM58cIu0+DaMbXURts2ktwIxokD
	 yQwdQp4QDarCAlZMV6AoiKxcLyUZwbIxImCFDwXi4x2nU59CZmGczVthX8RmMri7v4M/z
	 h59B1+ikn2OsrQde5Zdkv0FuVv+St8+xQB3Ez5LOofbGycf2u/X16dQDWtebrWPklQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dPPOt7B5;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814DB606A697
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 12:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 814DB606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dPPOt7B5
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so796518a12.3
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 04:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797339453; x=1797944253; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jjrbwkse/AjNdF4JJVPOED6ouZv612Inr56dijfIOuA=;
        b=dPPOt7B5LyYf5z3556sO2qcU4RQYgkANfhSFl5Bk3fIvqSz2UXpXRkNDtgkWlJQEQi
         qrHMCY98u8Nf5njjkaC9H56g7ElCl/+gIT4fNztRdDAzgIM4bpqfASFwml62cOlSHIYb
         8ezF0EcaKlmQc082z1cKqj+TMBe+s88nuJBKABgtsrSkjopmgJkjr+OqPV4U5giqcyfr
         J4aU8zDXKOpIsoZ9Bw0v6nWGgo5IMNXSKX4wWl23SDP6/w0h1q223RbFM835dlxAIBRT
         WnLc3oZ/ut//94Ok5lOlwbMRTo0T4jL/vRjPPoKD0Vq+ZUtLxo0WSblArqgqa9++Ize3
         TZxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339453; x=1797944253;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jjrbwkse/AjNdF4JJVPOED6ouZv612Inr56dijfIOuA=;
        b=RRfboVf++0CgBXW8b/M/7Gp3gf5Ms9g8OL4XW4lB1KxfeFDTmiDD5+2MckItYQ9eD6
         DO5nuSvQxrQdhJaHyO9sS9Nq8qX/i1HfJkl0E4NDwzWcPIV8LeANsWs1REyXYzNWZ20S
         F7NBu1FP5aqxjO0u+e0zE9xUTeyYERF1gkhXLBFDry0HRnidpRg7EBvNx1GPhn5+m8t3
         R90NRt5GxqUJDbpBqPufrT1uD0/kdvgjs9tpGJ4C2jBw0aIA5oROGD4bAw/e6CkgK7Tw
         sZhuDvJl7Iir9y+6ywbUMa8flfmBTExetMqeb9HqhPmEsRkrcF3kMb4ukYPUDOhO6kwO
         PuQg==
X-Forwarded-Encrypted: i=1; AL+hErFdjgLhO3SHw5XaZ6Q55vOvZjlU1GAyIbMgB6KKDS6vZdJfTDO2CX944zwePnxbHkRAGb39gbysYQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEjAV9A27lzuLf96iUOcQurBeNDLxApW2BcDlNp4PBUDUXwuofx
	K7jczEoe7hHHkhg/3kFJqtP65+qEGnPrralzO/udTQjmla+BAl7o90GswrfLnWXO9N4=
X-Gm-Gg: AZFdTZfeu301yyDaof+WB8ISC/zYO8Qi9GVNGrEJNzHLk/bfb2l4CnAvBF7MQFnyO8G
	7j9WMfuzwrqRtQpytn4jO7m4b2UYBOlKWdBIl8BHZ4TKD01fvwwFSIpVOHgjByenBJXPlbushrU
	gjkfGbXBQwRPdRN4Hs9VNC2DPJ5o9jS0doLOH/oj1E7Xh8lyQYDa58l+KnDLRQ2pFfcPlGu+KUl
	h8H+7iT0Z/qzHKxn1wWbxLJ2qn0st8Q78el4vyveh9L3ElwrEFTVWDw7NKEepJLwkryVJGY/K6r
	kPWm0pIxaPMvj+zMmvmLFYHWKeZl0Gp8Djo/YChj2nSLdv2K6sfzSQ1ztbHFJxDRc9w2Ah6Le5J
	EPACbsSyeT7kWG/wfdAO6rC6ynSK90AC/e4bAumzNYfKLuY0xcp1HN+CnX1nSfcq0DQjyvYoB9Q
	RqLkMcsoSmtXXsMLOj8dad0cdYvPGGIeKzzzH17/MgiOE7XsXDMFrKhec9+VQP+1Uh3WtSxx2Hl
	dPjzej6JJ0ea/UP3/MvfP90wR2KTT5XNMU4dLGlzzwTxTIDepT6ertYvxY1d4qEFKqg33vuQ7VX
	hWbm+JqzMSYptgztUP+iv5tj5MSn0afKApccPUZe5KjeaCDJcVKTX9p52vwT0/tIOJUT5f/aevB
	VwiWmi/UprE3H/9UwpOeRgBvGNEiL+Fxce9vkOuo8
X-Received: by 2002:a05:6402:2812:b0:6b7:1c:eae6 with SMTP id 4fb4d7f45d1cf-6c7f9ec0f09mr1158346a12.10.1797339452659;
        Tue, 15 Dec 2026 04:57:32 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm617405a12.12.2026.12.15.04.57.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:31 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 12:57:28 +0000
Subject: [PATCH v4 3/7] thermal: core: track polling state and expose
 thermal_zone_is_polled()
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-b4-acpm-tmu-irq-storm-v4-3-46402d9fa4d8@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

Drivers that implement .set_trips() may handle boundaries differently
depending on whether the thermal core keeps polling the zone, such as
omitting or suppressing lower-bound hardware interrupts while passive
or regular polling detects cooling.

The core already tracks the current polling condition in
monitor_thermal_zone(), but struct thermal_zone_device and its polling
fields are private to drivers/thermal/thermal_core.h. In addition,
thermal_zone_set_trips() skips invoking .set_trips() whenever low and
high match tz->prev_low_trip and tz->prev_high_trip, which misses a
transition between polled and unpolled when a passive trip crosses with
[low, high] held unchanged by another trip or user-space threshold.

Expose thermal_zone_is_polled() (asserting @tz->lock, with a
!CONFIG_THERMAL stub) returning whether monitor_thermal_zone() schedules
polling for @tz, and record tz->prev_polled in
thermal_zone_device_init() (initialized to !!tz->polling_delay_jiffies
so tripless polled zones keep skipping .set_trips(-INT_MAX, INT_MAX) on
init and resume) and thermal_zone_set_trips() so .set_trips() is called
whenever the polling state changes.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/thermal_core.c | 21 +++++++++++++++++++++
 drivers/thermal/thermal_core.h |  2 ++
 drivers/thermal/thermal_trip.c |  7 ++++++-
 include/linux/thermal.h        |  3 +++
 4 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/thermal_core.c b/drivers/thermal/thermal_core.c
index e8d4da0aeac3..79bbd9531c5c 100644
--- a/drivers/thermal/thermal_core.c
+++ b/drivers/thermal/thermal_core.c
@@ -294,6 +294,26 @@ static void monitor_thermal_zone(struct thermal_zone_device *tz)
 		thermal_zone_device_set_polling(tz, tz->polling_delay_jiffies);
 }
 
+/**
+ * thermal_zone_is_polled - check if a thermal zone is currently polled
+ * @tz: thermal zone device to check
+ *
+ * Check whether the thermal core will keep polling @tz based on its configured
+ * polling and passive delays and currently active passive trips, matching
+ * monitor_thermal_zone(). Must be called with @tz->lock held (for example
+ * from .set_trips() or .set_trip_temp() callbacks).
+ *
+ * Return: true if polling is scheduled for @tz, false otherwise.
+ */
+bool thermal_zone_is_polled(struct thermal_zone_device *tz)
+{
+	lockdep_assert_held(&tz->lock);
+
+	return (tz->passive > 0 && tz->passive_delay_jiffies) ||
+	       tz->polling_delay_jiffies;
+}
+EXPORT_SYMBOL_GPL(thermal_zone_is_polled);
+
 static struct thermal_governor *thermal_get_tz_governor(struct thermal_zone_device *tz)
 {
 	if (tz->governor)
@@ -1310,6 +1330,7 @@ static void thermal_zone_device_init(struct thermal_zone_device *tz)
 	tz->passive = 0;
 	tz->prev_low_trip = -INT_MAX;
 	tz->prev_high_trip = INT_MAX;
+	tz->prev_polled = !!tz->polling_delay_jiffies;
 	for_each_trip_desc(tz, td) {
 		struct thermal_instance *instance;
 
diff --git a/drivers/thermal/thermal_core.h b/drivers/thermal/thermal_core.h
index 7ef7c6cab437..9a85b9eca2bc 100644
--- a/drivers/thermal/thermal_core.h
+++ b/drivers/thermal/thermal_core.h
@@ -101,6 +101,7 @@ struct thermal_governor {
  *			trip point.
  * @prev_high_trip:	the above current temperature if you've crossed a
  *			passive trip point.
+ * @prev_polled:	whether polling was active on the previous update.
  * @ops:	operations this &thermal_zone_device supports
  * @tzp:	thermal zone parameters
  * @governor:	pointer to the governor for this thermal zone
@@ -138,6 +139,7 @@ struct thermal_zone_device {
 	int passive;
 	int prev_low_trip;
 	int prev_high_trip;
+	bool prev_polled;
 	struct thermal_zone_device_ops ops;
 	struct thermal_zone_params *tzp;
 	struct thermal_governor *governor;
diff --git a/drivers/thermal/thermal_trip.c b/drivers/thermal/thermal_trip.c
index 4b8238468b53..65501c695f37 100644
--- a/drivers/thermal/thermal_trip.c
+++ b/drivers/thermal/thermal_trip.c
@@ -53,6 +53,7 @@ EXPORT_SYMBOL_GPL(thermal_zone_for_each_trip);
 
 void thermal_zone_set_trips(struct thermal_zone_device *tz, int low, int high)
 {
+	bool polled;
 	int ret;
 
 	lockdep_assert_held(&tz->lock);
@@ -60,12 +61,16 @@ void thermal_zone_set_trips(struct thermal_zone_device *tz, int low, int high)
 	if (!tz->ops.set_trips)
 		return;
 
+	polled = thermal_zone_is_polled(tz);
+
 	/* No need to change trip points */
-	if (tz->prev_low_trip == low && tz->prev_high_trip == high)
+	if (tz->prev_low_trip == low && tz->prev_high_trip == high &&
+	    tz->prev_polled == polled)
 		return;
 
 	tz->prev_low_trip = low;
 	tz->prev_high_trip = high;
+	tz->prev_polled = polled;
 
 	dev_dbg(&tz->device,
 		"new temperature boundaries: %d < x < %d\n", low, high);
diff --git a/include/linux/thermal.h b/include/linux/thermal.h
index 306ad17aed89..b6f094bc462f 100644
--- a/include/linux/thermal.h
+++ b/include/linux/thermal.h
@@ -307,6 +307,7 @@ struct thermal_zone_device *thermal_zone_get_zone_by_name(const char *name);
 int thermal_zone_get_temp(struct thermal_zone_device *tz, int *temp);
 int thermal_zone_get_slope(struct thermal_zone_device *tz);
 int thermal_zone_get_offset(struct thermal_zone_device *tz);
+bool thermal_zone_is_polled(struct thermal_zone_device *tz);
 bool thermal_trip_is_bound_to_cdev(struct thermal_zone_device *tz,
 				   const struct thermal_trip *trip,
 				   struct thermal_cooling_device *cdev);
@@ -366,6 +367,8 @@ static inline int thermal_zone_get_slope(
 static inline int thermal_zone_get_offset(
 		struct thermal_zone_device *tz)
 { return -ENODEV; }
+static inline bool thermal_zone_is_polled(struct thermal_zone_device *tz)
+{ return false; }
 
 static inline void *thermal_zone_device_priv(struct thermal_zone_device *tz)
 {

-- 
2.56.1.987.g2ec0ab4260-goog

