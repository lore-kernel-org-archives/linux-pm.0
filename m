Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837792;
	b=Ix2U7TrmBLd9tLJ+7aVBpKAqscIUc0/KJZlLTKBszCwVq/hjZfna7i27ZIwGM7+pFfdc
	 spnYERTImeNzgRl2eZNT0oJbMeaFankoJHvTiTzvo77fb6yCPX0PzjoD6WU0YcQmQl09p
	 4Y6qhmiAvz1OMMlMKGO4xmEDC6K7obsP8bdjVCjGovEG1Z0JJw0+bQrprgZ2mri8Zet7W
	 4fVL+Yew2yYn5KFPf8EGd2ai+Ma0oqZGuCkQM7QIb1qRc6sHqhcZamrWJHvw2qYRgFOgV
	 P6DBPdTKozO7eY1uuRey0j7RY5ysv9Fkz4Cfjhl0V/MEQ0z5KUMBK+JMCWZbv3+bqMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kA5nj00cCHyuzjsGw1dspOHYG9P01FKHTfgKmZ/AjLI=;
	b=xmh1fO3XCfSZNx3FMfZcrPD9qZSQMSyj6dflixlV3YKRLIXuu7/pXpKqeze5cKb5/jyO
	 8TNvCRLhBrObV6O5U6zBdXxCyx8V4X0DBwWLu4ydun6C1TNbBvFt5irKEsrGh9iT9LokV
	 6tcC1iJj608Upz8WukXjlX4hXpstoWaOE1OVQtouByfuiu65bx30IS5GVyO+TWcpq8OAF
	 MGgKsHJ5wo7agXh2ITq7XiS1qn/mwjbMdlc2tQP/O1fwyxZG9HW7nVEyZWfKVXQKgclOV
	 CDxFgUGxsXTu8BOnodHu3SDWKxWr9pitQCrKgqGffOpCIRVzNDSUVVFEAQLKZZ3YJjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsrLRa6J;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E452F606A31A
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 07:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E452F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsrLRa6J
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f723cd65f8so3388915ad.0
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 23:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797837791; x=1798442591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kA5nj00cCHyuzjsGw1dspOHYG9P01FKHTfgKmZ/AjLI=;
        b=bsrLRa6JleCtjmWIcDRnxV6qEw0CwgkZCicQlxjdXCxo3Z+V3JixjdlobTOU0/YB3h
         7hb9VHB7gr/voNNH61rH203plm/MGgfQ3ebuTR3ufwoQD6tBL+xXF5xzjCx1d0AtcdvD
         SY+vtYDhdHMFfGhSko5MZRZ/qW70sy5ZG1riieBgcP7qE2jeG2POT2SaTFzlC/ESKmyI
         057e6bIqtn8W2XW3yfpwokw1twz8fi4XIpZR9/dalNUUM2ByVS+LZOYetDJH/ozw0wKR
         f1aNke6eXVov4f3X1oTwIJhwo5on+mPld3ZlcClFo+qP0PH1zeuQqRy0xS/xo9Zo6Zia
         cOJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797837791; x=1798442591;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kA5nj00cCHyuzjsGw1dspOHYG9P01FKHTfgKmZ/AjLI=;
        b=be07K+g2d6e+J6twEkJON1N/vEyudXK4ufwocFi2npcYdsy2fnxWuTtJQtxMnlxWeT
         /Ig9rX5a6gQ153X/8IT4w3MIitymZqwMhh8Q63rvCz+kvrXptaA7TNbu0mpslT1KV5k/
         FJ2g/Bi5RLBWl6wvgKVKXKpvqJE5YCjKaDCmIAgrR3MK7V413F7Hxfjsu0hvYBte3Tmr
         /xekXGWbJIwCfsJ9YeElleyeqDk5p2wTnx6Ts078auND5BeBCVb15ND/FSty7sLoVW0Y
         gwQ77C7XoyyYizZ+UqFuXarI7lXqmjeKG5R+SH5H1tGsWwAISM2pIVszG9YoecoSX3e0
         7IPw==
X-Forwarded-Encrypted: i=1; AL+hErHJcXGxk/gzjbmkeedvn3INyPoq/jWblZ1YWLO94ewG7Qx8sWWowcyfLgf6kxqFQjn8mkUirZEqKA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF3ILxGGDPUwqRLimDr8bWSej3ikQ8IJZRa1SGLo2YPVmV28okh
	IXCLu0S09aFDG5izGup4mNQoVTve756ZY1PKQHkBz+KTe8LpoXwpNP3O
X-Gm-Gg: AZFdTZftcQfnhpsY0iPVqNW5Wlbpee4xMo16g6Rq0yom/aVPsZM55fjW4P/UB7MN2P1
	oWSWE3ENUB3P/IaGEUa8Low0/ArRjWDnY5hwBYY2P9WGK+nYsoBRpDgZRPLmdRf8Pe6mKo0iccf
	mFW1IA2HF0f0m/DrRxhSAyOCx/Txubg29N2kGv9GmxTbL0at/p0G7Vl9XyLsGd0DcGD/QClbuUK
	npkWUUzgEdSG94bxshX5pwQK51saBuC0l918wrQWTs7d2vZIugx2McW4bNRFTRHqffeIm30MaTy
	v5tw5Mdx+2HcJB3U0445tIrG1OsXhGwU3IoYOtP8s5AlrKOd9un9Sy3eRSs0fN2jBooaoW/EF09
	BQ4lEQzo7IXT0MCJD+OGaIsUI7QrV7+jQ0InNYLmrcFZ0DCfHyj5F0KSVHuGcps0Vpw+SxGK4dz
	NbWlaQNl6RHbcewFEv1kwWhTo1DgH7y+VmxPECUQBUkFIlQHt58fnDCw04pPI+zhw1MUUb6EZJH
	HeC1eSj8EWgaXTMMq8o75ZoTUNqcTT/yQQjHuGn9hrnJFRnAewZryQntbWBuIRqKwW6BsvAXn9J
	IJ2N6A+ptKkLJbScf9rniw4GZMIYlS+CA5CcNYeT0IF/xOfC4RtuLGKhBW0juPQGPd0NNcQ=
X-Received: by 2002:a17:902:c947:b0:2f6:8b60:aef with SMTP id d9443c01a7336-2f68b600d76mr30470755ad.8.1797837791270;
        Sun, 20 Dec 2026 23:23:11 -0800 (PST)
Received: from zzz-VirtualBox.. ([94.243.13.32])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f741f30a02sm9301655ad.63.2026.12.20.23.23.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:23:10 -0800 (PST)
From: zzz4android@gmail.com
To: "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jacob Pan <jacob.jun.pan@linux.intel.com>,
	Boon Leong Ong <boon.leong.ong@intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-pm@vger.kernel.org,
	Peter Zmanovsky <zzz4android@gmail.com>,
	stable@vger.kernel.org,
	lvc-project@linuxtesting.org
Subject: [PATCH] thermal: intel: intel_soc_dts_iosf: Fix uninitialized use on MBI failure
Date: Mon, 21 Dec 2026 12:23:00 +0500
Message-ID: <20261221072300.4000-1-zzz4android@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Peter Zmanovsky <zzz4android@gmail.com>

The interrupt handler ignores the return value of iosf_mbi_read().
On failure iosf_mbi_read() does not touch its output parameter, so ptmc_out
and sticky_out are left uninitialized.

Check the result of every MBI access in the handler and bail out on
failure, so that a register is never programmed with a value that was
not successfully read.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: bc40b5e320df ("thermal: Intel SoC DTS thermal")
Signed-off-by: Peter Zmanovsky <zzz4android@gmail.com>
---
 drivers/thermal/intel/intel_soc_dts_iosf.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/intel/intel_soc_dts_iosf.c b/drivers/thermal/intel/intel_soc_dts_iosf.c
index 93773878398e..c79950ec6753 100644
--- a/drivers/thermal/intel/intel_soc_dts_iosf.c
+++ b/drivers/thermal/intel/intel_soc_dts_iosf.c
@@ -264,18 +264,28 @@ void intel_soc_dts_iosf_interrupt_handler(struct intel_soc_dts_sensors *sensors)
 
 	status = iosf_mbi_read(BT_MBI_UNIT_PMC, MBI_REG_READ,
 			       SOC_DTS_OFFSET_PTMC, &ptmc_out);
+	if (status)
+		goto err_unlock;
+
 	ptmc_out |= SOC_DTS_PTMC_APIC_DEASSERT_BIT;
 	status = iosf_mbi_write(BT_MBI_UNIT_PMC, MBI_REG_WRITE,
 				SOC_DTS_OFFSET_PTMC, ptmc_out);
+	if (status)
+		goto err_unlock;
 
 	status = iosf_mbi_read(BT_MBI_UNIT_PMC, MBI_REG_READ,
 			       SOC_DTS_OFFSET_PTTSS, &sticky_out);
-	pr_debug("status %d PTTSS %x\n", status, sticky_out);
+	if (status)
+		goto err_unlock;
+
+	pr_debug("PTTSS %x\n", sticky_out);
 	if (sticky_out & SOC_DTS_TRIP_MASK) {
 		int i;
 		/* reset sticky bit */
 		status = iosf_mbi_write(BT_MBI_UNIT_PMC, MBI_REG_WRITE,
 					SOC_DTS_OFFSET_PTTSS, sticky_out);
+		if (status)
+			goto err_unlock;
 		spin_unlock_irqrestore(&sensors->intr_notify_lock, flags);
 
 		for (i = 0; i < SOC_MAX_DTS_SENSORS; ++i) {
@@ -285,6 +295,12 @@ void intel_soc_dts_iosf_interrupt_handler(struct intel_soc_dts_sensors *sensors)
 		}
 	} else
 		spin_unlock_irqrestore(&sensors->intr_notify_lock, flags);
+
+	return;
+
+err_unlock:
+	pr_debug("PTMC/PTTSS access failed: %d\n", status);
+	spin_unlock_irqrestore(&sensors->intr_notify_lock, flags);
 }
 EXPORT_SYMBOL_GPL(intel_soc_dts_iosf_interrupt_handler);
 

-- 
2.43.0
