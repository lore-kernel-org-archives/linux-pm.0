Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390562;
	b=XaqqMQdAVUkrYAt+0QS1ztJu0mrcYjtnin5ZfoyzJ7oEskjq9rxswxdhXfRD3OAk8oiu
	 qMLFXcUS6VqpGJvN9tMLxLidCj6o1+OQE5/mLSvzyNU8M+yqAoigBO6mPATmL1SNlCmhF
	 8zg5lZnriY5UXwQWgWV+mKyq4ugRGXNxk9o6sx2oeqWS2rifyX2RiMPoTsY6HbzkN0Ggo
	 GJQu1RZK/UkpBkLLh9vZXe9QhRP0q8OjUHAp+GjIPHI66dae2YOB5Y36lKLXldVhGXBxi
	 dMmkmSDCimht1hXor+GePfHnTR56cn2kwB5X8IHF4Bl1T/ZgMG+X5/ogIu8dpVS+Z4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+DQy4zHk9hkQsjKpbOPgm+4LJMhT7+iSwsJ/p/a2HZk=;
	b=43gGU/mnw7DGKGVUjXSVF+PhEvM0CJCE8NuM8gQKnhLD7MVBHf9Rc89RoSkB62j464eM
	 vLFJbDXhXys2Z4rvH5eDJwFnqZe/Y/hENUU62nBtfI8N9znzo3BhKuxkgkbSVM+lERRbn
	 35+sHQtFsvsnpATTfoDSYE+d/WuqZ6BcIHSM6ed8J1qSne5pX6cdn685L/MUxQFmYVEM2
	 CwF/YP2+0SmIOhK6c2i9tZV1SxWrOOunsaQot+9jy0rhQwKJK+G2d+Y9AbPr7p9MQ0oPd
	 4tKJR0Fd3+f0T/22dxiqMYkfW0OG2f7VtQVmC0GzMpzoz9K5aKFJ824obS711NLvYLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTnbEKwE;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F40606A680
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 13:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9F40606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTnbEKwE
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3869f03af6aso1170861eec.1
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 05:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390561; x=1796995361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+DQy4zHk9hkQsjKpbOPgm+4LJMhT7+iSwsJ/p/a2HZk=;
        b=TTnbEKwEeYQQJ7OSorvy77O3gJp3FddLBwsAEP3QqkIn1YCObiM7Nzhs+K5FnMwZtx
         dJvU/tohZjm+v4xa+/J93XBPOQMD/dhyDTCarrNtDp/UfuO3eYM0vyZUmB8lMlM3856C
         5mDMEusAsQBLx+c1VocqHH0Hg51h1lucDfclwr/PnBNFeqzhb3uO/RjEy/5xJDMjrdWQ
         dsfxq3T5tBQYToQ3UR+OOxRfCk8h6gZBjasvHzuZ3TSqaP1zHOEB2CZE+lR99pykM8fY
         RlLT2mEf4tol3vjyDhIldJjt77MYufW1hbuzBWWbj2hXZBk77S0mlkQsoCfWV2R74KyI
         +gtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390561; x=1796995361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+DQy4zHk9hkQsjKpbOPgm+4LJMhT7+iSwsJ/p/a2HZk=;
        b=bq72HB/cEzIPnjiRnMnNAqPd+itfRjxRKaKOzwXWkp1BhrsztcYdwszS0YuWItM3Jn
         m4HTv3Um27I4R8gMKJcLn7xl9vxUrgwNHeJ9bIAQzlwYI6R3pL1RqvXuCNrFAHrAP2yX
         CPbVX8kCljAPu2C5M+OE0h/LmIsuJaBs2UypUZS+h/zNpeBAb8Y/ZUUd3GYZy+tur6ry
         7EdbYOKCZA4YG+gXxZC/2tLaTHSXicYlBC+C6//03Ig2F8Kip4zIoRxz3LoJ/SvrDcgk
         vOHNuqWeLWfo7HlGPPB1J9quu+F1ZWVuoC+nSlPWrd6btgXknL00tNb/JXGpoWhAW2JE
         jc2Q==
X-Forwarded-Encrypted: i=1; AL+hErEbOwMNwUDs0+tI/prdYB+eyXJGEzpSYBuv/wknsViiZPiyGzS6QQiivyuhQqnv7admJlpfQXMgLA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHkVDdlfR5wcilOoAKvlAWvhoK4u+dQ4cahJCG8Pp03UcI50bWk
	0L5VSex2U3bxbGDIHksRHqG47V6sTcC6IFV+dKRHVPqELMtpc3og4zA=
X-Gm-Gg: AZFdTZdEE6MA5mnjSgZWUmR03Zgl4wVBL0+8FjHXGwyCwRkTAuv/cQ8aRquvUW2BWkc
	w5nIWYhx7l0ekiOyG/zuP501rKXLp+w0laJJefRExRlZSQ9wn3S8ctvxBrGl7vTRQjpP0QQqgC8
	ZayTTHL1UDqFVEY/urRZQCb8JqHUW2iVb/KvadZvVo5Lz7ylIVg97Nmjxiq/8r4JKlF+GeMqsji
	FdlbFixtwIgx0V8+f686n6BXNpLAvPM8Hs2pabNHK+B1raCumd4nGOzJz4MIqlpqP4FOl6C2D/u
	xXDs2+dhLxdhnIGo01PRhHwMVFnPcApYPAP5/oeZUMD6dLFPO6Rf5niJKXuDGb+e2fIcU6p/3Bv
	wG7mJIn/+J8imTTsLNbJ+Pi2K/iwh0U9fh/TE/zmpY7nXURBP9gH8cN0lEDlUm0fTRsfk3+Ym+J
	nAzv9LbPK6DqoQjeWln0enx+JaJ/RsNJTs1ME6O+liCFHJMykOQv45LbMDENgKS/PNas65uZu8F
	nM4u5HUvgTUTa3/tnqnb8oZqbGbrUgQs1LSCCCREUBb8ftcBJe2egZur9Zl1TDRBDvhA/9egySO
	UgJBq13qe+aCjZkjjv9+C31YJjlyl5PIioYt2v/uK53BPrPxjqqS0WMIMu75Cg==
X-Received: by 2002:a05:7300:4312:b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-38742d574b9mr7045174eec.13.1796390560687;
        Fri, 04 Dec 2026 05:22:40 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm7152700eec.16.2026.12.04.05.22.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:22:40 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: 
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Aditya Garg <aditya.garg@linux.dev>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sebastian Reichel <sre@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-leds@vger.kernel.org,
	mfd@lists.linux.dev,
	platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 09/14] treewide: disable other rtc's in t2 macs
Date: Fri,  4 Dec 2026 08:12:49 -0500
Message-ID: <20261204131619.5059-10-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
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

The CMOS RTC and the ACPI TAD clock don't work correctly on
T2 Macs. When macsmc-rtc is enabled, turn them off on these
machines so macsmc-rtc is the only clock.

Apple also uses RTC to update NTP instead of wallclock so we
do that also.

Tested-by: Aditya Garg <aditya.garg@linux.dev>
Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
---
 arch/x86/kernel/rtc.c   | 5 +++++
 drivers/acpi/acpi_tad.c | 5 +++++
 drivers/rtc/rtc-cmos.c  | 5 +++++
 3 files changed, 15 insertions(+)

diff --git a/arch/x86/kernel/rtc.c b/arch/x86/kernel/rtc.c
index 314b062a1..90f24e6ce 100644
--- a/arch/x86/kernel/rtc.c
+++ b/arch/x86/kernel/rtc.c
@@ -3,6 +3,7 @@
  * RTC related functions
  */
 #include <linux/acpi.h>
+#include <linux/platform_data/x86/apple.h>
 #include <linux/platform_device.h>
 #include <linux/mc146818rtc.h>
 #include <linux/export.h>
@@ -101,6 +102,10 @@ EXPORT_SYMBOL(rtc_cmos_write);
 
 int update_persistent_clock64(struct timespec64 now)
 {
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_RTC_DRV_MACSMC) && has_apple_t2_chip)
+		return -ENODEV;
+
 	return x86_platform.set_wallclock(&now);
 }
 
diff --git a/drivers/acpi/acpi_tad.c b/drivers/acpi/acpi_tad.c
index 45459a4ca..a13716451 100644
--- a/drivers/acpi/acpi_tad.c
+++ b/drivers/acpi/acpi_tad.c
@@ -28,6 +28,7 @@
 #include <linux/ktime.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/platform_data/x86/apple.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/rtc.h>
@@ -845,6 +846,10 @@ static int acpi_tad_probe(struct platform_device *pdev)
 		return -ENODEV;
 	}
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_RTC_DRV_MACSMC) && has_apple_t2_chip)
+		caps &= ~ACPI_TAD_RT;
+
 	if (!acpi_has_method(handle, "_PRW")) {
 		dev_info(dev, "Missing _PRW\n");
 		caps &= ~(ACPI_TAD_AC_WAKE | ACPI_TAD_DC_WAKE);
diff --git a/drivers/rtc/rtc-cmos.c b/drivers/rtc/rtc-cmos.c
index fa04ece15..f930a36d0 100644
--- a/drivers/rtc/rtc-cmos.c
+++ b/drivers/rtc/rtc-cmos.c
@@ -33,6 +33,7 @@
 #include <linux/init.h>
 #include <linux/interrupt.h>
 #include <linux/spinlock.h>
+#include <linux/platform_data/x86/apple.h>
 #include <linux/platform_device.h>
 #include <linux/log2.h>
 #include <linux/pm.h>
@@ -944,6 +945,10 @@ cmos_do_probe(struct device *dev, struct resource *ports, int rtc_irq)
 		.priv = &cmos_rtc,
 	};
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_RTC_DRV_MACSMC) && has_apple_t2_chip)
+		return -ENODEV;
+
 	/* there can be only one ... */
 	if (cmos_rtc.dev)
 		return -EBUSY;
-- 
2.55.0

