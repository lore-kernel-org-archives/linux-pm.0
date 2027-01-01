Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790268;
	b=GVxPcnJyac85ygxXQG37TMdtvtGXSrDfmondfwZcOfDohFa9/nYEwesP0GMxhdSd5QXo
	 5xLTtvMArE2/vDIC7ooUvByYltLmr0Oq2iQvuGYehDBNEJuxbM/4SB4zZpKuKcSrr3FHA
	 UOKfQevPOKfgDU/e5Z8D9Da7F8eT9C6t9uSR8lDxQUGiOk3ZQPrc8v6VOu8MVpIcHwPIp
	 SMQ0HiP5W/4p0We621FiQiwfbKLD1lxlkPsOsw/jh4r4xvk9sU9wF9F6UN6XlNxFT9dDd
	 3gWZ/dcSMuxGWmriNsPu+ELW9cha+KqMSGuY2c2h9AN+9ikFYtXDgrFbhYUzgEn0tWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Dgagu9hFQGyhhceoqfpdToBgE2nOLClc5nOdKukApYo=;
	b=Ngs17lh9GIvIaKwrGzX+wMybFxOD44paX5RyraM+xmQSK4CR8xPn/VddAAP+rSIGE/Jo
	 DW1Nnm6MVdcggtq1lPy5bIe+LCewaiw5zExk3AW0wRqqmEIwcfnGaXNUifXVRLow6Xn0N
	 utDqio995CxjodyltjVxQi290uazFL4MbCHqEx9siH5XTGjIHHjuPo7Z5LJoeTzJtJGwu
	 g0L+FkESIaqHs6nVcG4S4/LEv4pdL4jmWtD+WnKmigdEf5I/QrB/kYwBeRgkn4Fi/hjRV
	 BOaQVt25gFbDz3qiBwBBC6G0ivLVh8bpC7tqPck9p9zOVWopxGpQrMgxnivsmcD+/iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xfkqhX2I;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE6F606A683
	for <linux-pm@vger.kernel.org>; Fri,  1 Jan 2027 07:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBE6F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xfkqhX2I
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso67662391fa.3
        for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 23:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790266; x=1799395066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dgagu9hFQGyhhceoqfpdToBgE2nOLClc5nOdKukApYo=;
        b=xfkqhX2IpU6Wf8zPYADj5DZkCTWhYiu6cSOjcaBy3Yw2rJ1qdpBHIKoJ/Q3VOhWRSr
         3lK3ZnCm+kkGbbyQpbkvmw9qbbV+xAMLvfvumBueTzheBbn6tIIX7yNyd2WGVYztoNlB
         pb+HOv+VYV2yIVyPWmCyEN0ePVyEKYvCymF4mEPyoq1oAOuAa96vl/ROWJGXOv8hbkOV
         XXS4y8ipJufDcv7NUCJ4PvVZdcIoJE95LaaVVodOgoj0vUkjSTIjGtvJU2PTqdWAYooW
         kbWDbTzdk0+6jGkV28k8A1A4jJevyW4BS97T38VkBNRWAcqe7/LpZqd0hjxPS6CMJ4q+
         Yd5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790266; x=1799395066;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dgagu9hFQGyhhceoqfpdToBgE2nOLClc5nOdKukApYo=;
        b=ory9hXKIt43z46Z4Ibqmpv9RzR8Qp57v3PZkSS1e9bZv9By2R4cg3SJEyrRcae7CPx
         8XF3fpGenubuW74EBC48j6JEsjobLENveszM3yMrfqa6wiJOJiqZSQqxYd9Rp0qs48V5
         liox+m+EQEtvYI8YZbIhshmQRrcdDlFxWFko9x3hNPCfwWbE6iCl2C2pDYFhcyZOficA
         xgh7G0+Z2IcmcZm1WpND70E8yWQpYRP6o0fPAu7gipCkxKVXXChsClQ7wkjGAk+6q1JL
         g58u/rhTh1en7jUT7uRqXZifRdsxvKVksKcYYGtYP6CPEx/5RNNLTQWPqAjf/2eOThHV
         8yyw==
X-Forwarded-Encrypted: i=1; AL+hErF56GY330VZdXNkiEsPJDRpoE5xUrvuCfGsN7hvN8Jc3vwczRD20Uw6Z5Nu0X7vMMUY7RiH6iOrVQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEje3Su2aNnBUOPa8YoAAOxPjgwTe7JxnfnNcI+fuWCxB6UuSYg
	+wxWBUPlMALGC1NCleF110B6GKjjumkW5Y2XZeGkGG7RVZs3ZR5rss4Y9GggceQqsh9e1A==
X-Gm-Gg: AZFdTZecwtE+9qn+XyzjQg1fj1KSlbmvTja/CXc7WwjRvV72JDI1Vhk01vsYZ0pNqHL
	BocaOqbQSlqwDi6wTGPFmO6NFYiE9CkW68viSAjrDrQe+ki3boCNSaK8BCdwbU2febjuC8emZkT
	h/8hJUv7DxG9aeE/W8gHXEaOkfRURVvOj0x9robBLGt6P117I9LVM+J6rtlwiJO46qnNZq2rdcp
	ohjZHXnvs1qZuFvi4CQlJL2LkDFbPWfsbHauHD5Y2dHcCnYjoSQXMM/aj5AWoNrfIFPRMwcvbYX
	o/wPqdSJCE6gcz2h+egr8GeWR88eugwHVntT/OXM1RlTdESvNu6/SRcHFiH9KOMibw8N0VPiNRe
	omqMSzxpS1RFzeUfDpvW9vafKSubZu8GDJPVlClFxmTb1EvwRvOw3KPuY+UThpzoQJ6eQaUHP5R
	Nq/J8U3XroYBNUEyczvBvkR/VmJKpnTgdZrThAzEweSMQC1p1NipvUI94dCwSKw99oFCKRcoqpq
	SAh+aVNzlYXyOaUxIp6q5LK4vJ/DJ4bMKEa8ACF6lcdoV6xNqko56XuqJhhMaTKTd7oiKZoWWG4
	tbd1coYGWSpyyx22jQXR2LcD57HHyvFjXs3h6DO13tr2f9e35nTuRDNg63B330r7SoI/+hBv
X-Received: by 2002:a2e:be09:0:b0:3bc:dcd8:2aa8 with SMTP id 38308e7fff4ca-3c253b5a7bemr64304531fa.14.1798790265837;
        Thu, 31 Dec 2026 23:57:45 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:57:45 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-leds@vger.kernel.org
Subject: [PATCH 2/2] power: supply: chagall-battery: keep polling after I2C errors
Date: Fri,  1 Jan 2027 11:45:56 +0400
Message-Id: <20270101074556.176-3-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101074556.176-1-liu1298662399@gmail.com>
References: <20270101074556.176-1-liu1298662399@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Chagall status worker returns before rearming itself when its I2C
read fails. A single transient error can therefore stop periodic
battery updates.

Rearm the worker on that error path without changing the last known
status or reporting an unobserved change.

AI helped review and draft the changes. QEMU/KUnit injected a
status-read error and checked rearming.

Fixes: fbc1d056d3f3 ("power: supply: Add driver for Pegatron Chagall battery")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM32 object and Tegra30 Chagall DTB; QEMU/KUnit status-read
failure and rearm. No Chagall board test.

diff --git a/drivers/power/supply/chagall-battery.c b/drivers/power/supply/chagall-battery.c
index a7bdc6eab972..bdeb4e48c9e4 100644
--- a/drivers/power/supply/chagall-battery.c
+++ b/drivers/power/supply/chagall-battery.c
@@ -165,7 +165,7 @@ static void chagall_battery_poll_work(struct work_struct *work)
 
 	ret = chagall_battery_get_value(cg, POWER_SUPPLY_PROP_STATUS, &state);
 	if (ret)
-		return;
+		goto reschedule;
 
 	state = chagall_battery_get_status(state);
 
@@ -174,7 +174,8 @@ static void chagall_battery_poll_work(struct work_struct *work)
 		power_supply_changed(cg->battery);
 	}
 
-	/* continuously send uevent notification */
+reschedule:
+	/* Continue polling after a transient I2C failure. */
 	schedule_delayed_work(&cg->poll_work,
 			      msecs_to_jiffies(CHAGALL_BATTERY_DATA_REFRESH));
 }

