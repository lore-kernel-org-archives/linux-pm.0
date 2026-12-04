Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390620;
	b=FNEgqYBzvLZwb6rM/5uVv7TRdDMjEenoHMmEIOsdu2iWc40mfsy0gdzBS0tWsYfzlo5S
	 iRKXQ+ufzFyWCcpXJdUncsISYyOHzaHXP8a21vI9O2ShPOruCy/WMOFHKN2famcdDLt/O
	 oqNIJ4cYLoUB9OXT9NcA9G2fqn3tY5NyKXntSPD+IESSkTNpvT6wdJh2aXveHhZm2SXZT
	 srR/hh6wO6AOtVjzohe9LpM/pnilMitlgNcQi3fqLOah5xjP8L9YxSCWgg3KVSwFLIr53
	 1wtUYCdNtklhJqZYWLPANDBzsDVNlu7SOQymDVavNwknvXPJRRj3KrTJDRfzFNrjIeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IkeFCtwnfhNM5EymTuVBGG3a/MDf9STnKLA05cZaRqM=;
	b=Eg+mGn1+N3kwi3yqouKNFtJVktKQb33POEVaj4PAjTqYGOeRSKqh4HTEMTAdS648fSKu
	 9G1oAaZPNJrC/xJmPv8jlBlmFU6m435+D5kliT/QXsQnX4/YsU7YXZESx1Q+BRj/DsSeC
	 +1y8MRnfzWx2H2wZ1cLQAxQIUPH94zkmPSwhQHM3yTbreZmWJyl47a4OOYBsZlFEQt1ma
	 C6kyVkSLyKuEhBQWYBAnYopjbLik+0yx09IEBxiKLMqIwihVzmm5/xDWxiOmJFujMJuAl
	 vNJ+xva1ZeZ8JsmxyYT6Ju3BDQC8wSEWhLP13U8Z5xpJDN7tKsi9SfwHlAvU12Ug+fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mulYNQ8p;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4AF606A334
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 13:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F4AF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mulYNQ8p
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38190551625so948469eec.1
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 05:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390618; x=1796995418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IkeFCtwnfhNM5EymTuVBGG3a/MDf9STnKLA05cZaRqM=;
        b=mulYNQ8pVOqzVA5Z46vGVjv3SyebkN8yEHCM/h7Mnf+p+AJZZCQt0FrNDOF7ZtGYpx
         w/f7Bnz1mt1AdnZXFqp9mNWXTTiFdcS14Wt88UGZOcIUu0HZ8RDHLxkySdSWmNISa9Nl
         7sGNNX6gcI1C2o7qk34dr6pIGHzcEtY+6WOz3SpjK6VzLFUrZX24lWTL7eZ7kRHTlRB3
         yMjXFVx5Y6n8TN54e4H47suQvqQfFnP+tsw13Q2XzEj8XbBlKvPy7Q9Q2atCL17MMIMR
         EkBZgtGYBTD4uTzyqGv/SvQFKHAbY9G5Lwg268bJgSV/DxT5xvVx6gfrXQ5E/T+WlZAy
         6Rjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390618; x=1796995418;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IkeFCtwnfhNM5EymTuVBGG3a/MDf9STnKLA05cZaRqM=;
        b=OCBrPhgLMuMUedlaOtbG4XVJKEK+tiX1Q1h4CnhIpYW3G6WM4C8/yzYmVNwzFDgdIT
         SRxAGsHaHlxkMbQVvYFtBC9Bm6IWKShDWxnrgfaurV61+5sjiM0eS5XNJH/VEjMgmEcF
         SBkrSdpJ2QRb6Y5MT+lrexE9rjdCFcXZo3+lcy8IZoEy7+6mVJRflOf1K9RPxTjvfKVb
         hNxsU2ghEGqVCWN1SQN8TD1UTnOFnGmNPmHIFVxKqu0AcvgKzYgugmUfaHsZLwKfvjSm
         TrkUG2XcF5d4x6dkMZNMiHy3e1dGtQvvdxQCCu1vz/DIO+tnlel0p2B1+My2r+eSkXzz
         9CTw==
X-Forwarded-Encrypted: i=1; AL+hErEoClH3j832PLSvs7ZbKkgglWNlSeJ5f0CqF5yiugInDVYkDpuVAkQp8HahQju3MDZ7ir445X3Hfg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFGYajn5x3WeQtDXiHA8EA8dF1jY4x8yCXre1Dkt32GizWG0AkI
	CQNF95UUWHQRc7OYvMGEwNarg5Sr7rp6vaVTD79HgmpYnlZ99D7ALnY=
X-Gm-Gg: AZFdTZeAA3XiZaZx7nfIbwjg+s+3/o90doU8dbsKsp57KiC93kaXEdfnxPm5N7l4kyv
	FnZN7bECVEW71BkFHRB3f23Tx4s4YybYOu3EpLUWB2JXqRh2a1L6Z8y/gzA19iSV91kKz45T6kN
	CZhDN2N/NJa/b+TF2OflCTKzrw871eiImnFlP1K74FE4+h6VBlOa2D+X7dJpRRtISwXZSZvb+ba
	YJ7Q39stNBFiriBgP5LHIxBSTwEI6lQKsp9VLj6FfltoIVbYYCfhGj74bXofg1Yj8TJdml8sIUE
	GZRpuCtF2OHOoXJ8yAiNvoR2rGIKbWlPKg9REP/1MK5enfTl7UH7PVXf1B+Ks+ldwOJSg/SGj8H
	T0pu1BvzmZHOJHzZ97641Y2B5sIHj/mGmlA9Pr+U5pEiXxwH3bP8v9aXDDdsBTJEjh/KyE89LGW
	D0WkxsGnM357/o1U65YcPUoy6/8t8GKEddOeASJJIFlvfyI5UpLk9PYa9/hNonKG9wFK5foWGWc
	BiM0HKz40nSaY59KoNOrxX9Vt/Ot4DNQApqcfhlHDjqEB/Xv4JAs4SlnHzNI4A/V2asCmuVCLfp
	RQFbmeByD4TPYKZDTZk1BbHyymWiF+uE3ZohEVUBEiFtaD5kWFDnUI3xBUXZ/A==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr2770245eec.2.1796390618185;
        Fri, 04 Dec 2026 05:23:38 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm7152700eec.16.2026.12.04.05.23.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:23:37 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: 
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Ihor Odainyi <pv4k@odayny.com>,
	Antoine Sidem <sidemantoine@gmail.com>,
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
Subject: [PATCH 11/14] acpi: disable battery and adapter for x86 apple machines
Date: Fri,  4 Dec 2026 08:12:51 -0500
Message-ID: <20261204131619.5059-12-atharvatiwarilinuxdev@gmail.com>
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

When macsmc-power is enabled on an Intel Mac, skip acpi-sbs
and the ACPI battery and adapter drivers, since macsmc-power
now provides them. This avoids duplicate devices.

Tested-by: Ihor Odainyi <pv4k@odayny.com>
Tested-by: Antoine Sidem <sidemantoine@gmail.com>
Tested-by: Aditya Garg <aditya.garg@linux.dev>
Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
---
 drivers/acpi/sbs.c       | 5 ++++-
 drivers/acpi/x86/utils.c | 5 +++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/acpi/sbs.c b/drivers/acpi/sbs.c
index f10bbf13c..368bcae72 100644
--- a/drivers/acpi/sbs.c
+++ b/drivers/acpi/sbs.c
@@ -634,6 +634,10 @@ static int acpi_sbs_probe(struct platform_device *pdev)
 	int result = 0;
 	int id;
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_MACSMC_POWER) && x86_apple_machine)
+		return -ENODEV;
+
 	device = ACPI_COMPANION(&pdev->dev);
 	if (!device)
 		return -ENODEV;
@@ -664,7 +668,6 @@ static int acpi_sbs_probe(struct platform_device *pdev)
 					acpi_battery_add(sbs, id);
 		}
 	}
-
 	if (!sbs->manager_present)
 		acpi_battery_add(sbs, 0);
 
diff --git a/drivers/acpi/x86/utils.c b/drivers/acpi/x86/utils.c
index 418951639..2c54c0f67 100644
--- a/drivers/acpi/x86/utils.c
+++ b/drivers/acpi/x86/utils.c
@@ -14,6 +14,7 @@
 #include <linux/dmi.h>
 #include <linux/pci.h>
 #include <linux/platform_device.h>
+#include <linux/platform_data/x86/apple.h>
 #include <asm/cpu_device_id.h>
 #include <asm/intel-family.h>
 #include "../internal.h"
@@ -608,6 +609,10 @@ bool acpi_quirk_skip_acpi_ac_and_battery(void)
 	long quirks = 0;
 	int i;
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_MACSMC_POWER) && x86_apple_machine)
+		return true;
+
 	dmi_id = dmi_first_match(acpi_quirk_skip_dmi_ids);
 	if (dmi_id)
 		quirks = (unsigned long)dmi_id->driver_data;
-- 
2.55.0

