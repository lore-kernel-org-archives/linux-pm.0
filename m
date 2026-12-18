Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.0
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574827;
	b=QzK7mmhWyk/feH1QWIEA3qnLT5Cen+Ro7QFuQdZo+dgGrFdS8Nr1EYI3cIvCaZr4vWMR
	 CUs9caApAhVVJka45qROfGUlslG7JCgbXrT9F0ClbVzuSQ/oUWK0MBkgkb5P0bP3N5Uyp
	 9ug10Zh+4qYgbk2to/OE2EbHR2x0Xg0CM1LF6gIpnywfuG73aRi/yLeyvQGsdnoPU/waL
	 4O/aSJ3tao9ouDFZFWXiOYZARR3xqCZC9KdbKjXma0dc6Tg0iuBsiH+QT15d6ieIr5tG9
	 SDFjUETkQEqwtXRDrGu7ZxZ74kWHZEbnCtVwfzXwqLRv7jyyRLr16fYQaLKuz9hPMVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GH0pcIWMtoDUqpAStSHjEzlbJmrppmpYQ6L9WFf0AmI=;
	b=xm9JJP5SD0qF3qS8SnGgiat4B2SQ/vMJP52n0JZbxAKj00WbVuQZ6hHpGwHanHgpjSIG
	 71Ho2KiisxFaAaXCKqPpSoPLdrhTPFPDgI8XTc7XljihYatvxbRHr08um1GbeQ1H9M1Sz
	 L6agKTmY8w9uC3Dazw8ZSk6/mUXLqSbcPMPdULzyiy9uYtjgSycKXpxeYwBcp/gZR6X2p
	 qEmoBcwxS/esB/WM4iEQ4kyt7r3VZAC8Sm/2Ar2OIwDG1f2Vif+h5Y532HtN1f/vG6Cfu
	 wXKjiXgpGqZvfmPS7To4gOHB9jMVRsn9eE1G8NmeBplU7v5rDx8LOKPT7Zi4BQN6wZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KIlPoec4;
	arc=none smtp.remote-ip=74.125.229.0
Received: from mail-dy2-f0.google.com (mail-dy2-f0.google.com [74.125.229.0])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D31606A31D
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 06:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49D31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KIlPoec4
Received: by mail-dy2-f0.google.com with SMTP id 5a478bee46e88-33e5ae86ff2so267448eec.0
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 22:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797574825; x=1798179625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GH0pcIWMtoDUqpAStSHjEzlbJmrppmpYQ6L9WFf0AmI=;
        b=KIlPoec40TkQoIdXfPZpgFbR0JaWJyOpmjUGAnd+fkj+x/VAoqIw7GB5JerKYd+lgk
         slIj5H14tzmbRt4t42MX8tanbOUVsXbZIYZpXAEim1ag9ppr+EFhxe3XDa817DKlbOmJ
         y2zs09Bea4/iNckn0msj0u8wtONIhqvaSfLkILzbEZk4aW7L0WMv5Aa/AamXAR1/F8nV
         yfB6u1AIOFI8eLueuVScfWxA2bY1pRV4o1I5kn5nT8YQAQKa+MdveyspD6ADx6521RQe
         QfmaKzBSkeQSJfztSCtFoWUJih5Yk755v9GivRmOtVIIMCwaR7wrN87+kYk5g1uohMYV
         0CZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574825; x=1798179625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GH0pcIWMtoDUqpAStSHjEzlbJmrppmpYQ6L9WFf0AmI=;
        b=tF0D0ywpv8JoXuFLWwMSMRAErFDzkMGiTTnjS6/6fzYPn6WAJaE9I2s2IKmrRITV9b
         qzZL/hEJ4PY3Cf3D+V2zr+EN8YQulmWXv1+NQNksLgYae65lcydDBfZWmpGxbyV6Gh0X
         8U3wqDW5oFm0+hBAaUJMjKGF2d/w7ZervAgpANeKWoD9u0334Ln6aoYrXjgXxAlhpMsp
         OTBXNEBLkdNaDr86pyPQxyyDo3VdZ7t2939i3h+Awzlse9AmvRDS7R0/lKz3MBs78wlq
         TQnlhdkIN0g3XrNG7Q3fHPRDb51IQi2iEzDJl2Ud0otUOX/nEbFLvjO+PJOyoJmU25me
         0rmg==
X-Forwarded-Encrypted: i=1; AL+hErG9McInm4nBl+P01uu0B41fSiWxrWMOTNcllYbPF5hHaDDaoykhY5l8cr7lew+wQYTKvB2eLWGacQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEITjcvaUYGI7sLoNPSE3mNt/w6NmfX1RDhtB1U7UBlY7UPmvHz
	xj0iMtxxps3IBMIzuJ1zGuhImFMwNfqSUHvV654dIIdR+7GddHXTzFaF
X-Gm-Gg: AZFdTZfR8iKm/qDCEwGNMcMJpxIjBeEOmPcj+G1AggnSSWOoBwUGV8OjilTJmgtdyQN
	12s4fFOrpqnx4CwE0eGKdyC/zn2Xd9YMoAZq/J0gGphACLaHJIAUJcQFmCpBk3Z2egWV8KmkoNq
	Fwokg5m7REgj7p9YXWSw4vyhUS+M2U+PjN3dPLzhVqBZrnWOLqL+rWbsIxYhMLUVTsI6D7+lin5
	ehJRQF7IEMBCUIY/pOEG14S21m7Z5yWINs/nm7upYAhEKYI0pbto2gj4JvuTh35g8E2J+4SwaRv
	Y+2obIi2+6EYmpdAeluum8M0nvP9ww2DWzl7GBL4ZhZDhvxVwg7NYunJJLzgnIVLi64zHM2Au1I
	IjMBeySkXQRba77/NvNl71esUxFOQNes77LTjfU3xaQPdTHAq6O+c1JJ6wHWxbk3kGtkflr/K7P
	AFu1vqb+PIFLppYmQAUJwaTOSEg9elCeD1QnOC8IZWPV4YKhkXSrc961RGTBc+CUt8t2TItKFNh
	8tV+U0aJSOruSrjHQ2B57ALktqflBbcgT2FrD8QmcrZY/tOMT1qBwfznXoYWrfiGnthNs6WUQYm
	ZgHy31B/YxFcgVYzt6hE1Cmuf6rgvz7MkNPPWdOl3n9SqA==
X-Received: by 2002:a05:693c:69d5:b0:384:6487:b155 with SMTP id 5a478bee46e88-38a726ab2fdmr4251731eec.29.1797574825346;
        Thu, 17 Dec 2026 22:20:25 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm25260699eec.5.2026.12.17.22.20.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:20:25 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Guenter Roeck <linux@roeck-us.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-pm@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] fixp-arith: Avoid overflow in fixp_linear_interpolate()
Date: Fri, 18 Dec 2026 14:20:02 +0800
Message-ID: <20261218062003.2728167-2-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218062003.2728167-1-li.richking@gmail.com>
References: <20261218062003.2728167-1-li.richking@gmail.com>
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

In fixp_linear_interpolate(), (y1 - y0) * (x - x0) is evaluated in
32-bit int before dividing by (x1 - x0). Callers passing microvolts,
microohms, ohms or millicentigrades can overflow int even when all
endpoints and the interpolated result fit well within 32 bits:

- drivers/power/supply/power_supply_core.c: power_supply_vbat2ri()
  overflows across 31 intervals in the 12 Samsung SDI battery resistance
  tables (up to 2.19e10). At 3.775 V on the EB535151VU discharge table,
  100000 * 25000 wraps and returns 169101 uOhm between endpoints of
  205000 and 305000 uOhm.
- drivers/hwmon/ntc_thermistor.c: get_temp_mc() overflows across 14
  cold-temperature intervals in four NTC tables (ncpXXwb473, ncpXXwl333,
  ncpXXwf104 and ncpXXwm474, up to 6.54e9). At 1715500 Ohm on
  ncpXXwb473, (-35000 - -40000) * (1715500 - 2228000) wraps and returns
  -36253 mC instead of -39677 mC.

Widen the product to s64 and divide with div_s64(), which is already
included via <linux/math64.h> and used by fixp_sin32_rad() in the same
header.

LLM tooling assisted with the treewide caller range audit, KUnit test
sweep and patch drafting.

Suggested-by: Linus Walleij <linusw@kernel.org>
Fixes: 8d502ef682fd ("fixp-arith: add a linear interpolation function")
Cc: stable@vger.kernel.org
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Changes in v2:
- New patch fixing the 32-bit product overflow in <linux/fixp-arith.h>
  as requested by Linus Walleij, also fixing cold-range overflow in
  drivers/hwmon/ntc_thermistor.c.
- Link to v1: https://lore.kernel.org/r/20261217105111.1325580-1-li.richking@gmail.com

 include/linux/fixp-arith.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/fixp-arith.h b/include/linux/fixp-arith.h
index 4d4f4a7d4749..abb46b6da424 100644
--- a/include/linux/fixp-arith.h
+++ b/include/linux/fixp-arith.h
@@ -158,7 +158,7 @@ static inline int fixp_linear_interpolate(int x0, int y0, int x1, int y1, int x)
 	if (x1 == x0 || x == x1)
 		return y1;
 
-	return y0 + ((y1 - y0) * (x - x0) / (x1 - x0));
+	return y0 + div_s64((s64)(y1 - y0) * (x - x0), x1 - x0);
 }
 
 #endif
-- 
2.43.0

