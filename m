Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574812;
	b=MnLq0D7k4l7Lv80kqW8qh+98kxem0tnYDD+TUsemG0pPyElUCi+SwkddFauwqugrVbJ3
	 un59g4kfzgz/wYL3kbcOllxsUih51OPQaUWYSTZbCRKe7K8z/RNr2qBurGTZC5xq88jdS
	 4IqbShm7NkgC4cgL4Uos0OGqa6+HDB9nylZ1J1i6L++iknrMwynwVLeGbSnjK3LzLskKC
	 avkgl3v8HMNKlQXX2MdeOmPsJiPja5MGtXUGh7R96rZ6Vvh7hqStufRMVgS9EVVTwtgZb
	 9DIIN4ZoU2SBRw/L719qcvn5+eh4vOH0rko89fGRpHWKkwSGiYQYkLolqY3BZ1RQ1Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VnDib15yNDS8NDYapw7OI0YybqVEcP2W+cUAZ2R21QQ=;
	b=vohFXVGPDKJkoBeWNicdx3qVal20t0LBGMSu9s+/d+7Sn3TlQudUgGSCD8jmG8znHwWB
	 wZ3I0ckl7L++JDpLvWSmMuMX/rsMpHpHCOrxfo3LDnTnsW96WNVd4fQAllsSWYlywK6Hu
	 wPszRKq+SsmLFHBSxMh2Jz/3NEP+MVvUxP6uQyrL3MdUl/ge6hMFdYuDRJY/9vbZFLr1v
	 w+tuR5h2XY0eDEy+YEGD2w11NIC5lc0rIV9UhlUy3pTFuTNwgp0KrFc9h1Jx5cWItMRZW
	 nv3XewDb81inQijOrVSJyDoU+S40UqygLUggaYRHeqIQ87RPsz/zNp3+9MBe3v2r0xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZgYbzn7;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97786606A31D
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 06:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97786606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZgYbzn7
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-389ac2a1c91so124484eec.0
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 22:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797574811; x=1798179611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VnDib15yNDS8NDYapw7OI0YybqVEcP2W+cUAZ2R21QQ=;
        b=qZgYbzn733VCqU/ukm37hT9YmbhulDV3JXHFPmz2OuRYShfM5JzIeAGklu4IYNe2d+
         YY8XE2QhV0aTAToZxWHz5iw7DalpsFpOEoPI+p/IoN+JrSHlXPrUIKmmvS1WoGd8lk9R
         uldoMTExUb3W7cKumUfLYWXJOcVoBtGjkr6MbjskBh3qsrpjdWXNbhD85bcp2+dFdT7A
         pXNt4VjuI/wAwUMaJoItVCGoNGIWZBc3NHtDmRyenwTQS7RYcnWHNwHVIApQhoTvbaLe
         bPU7PAsREH02WI85SdiZGve5mXdbVDsruEKUH82VhOQEOAgXKM7NxKr95XhcRug4wQBO
         5CvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574811; x=1798179611;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VnDib15yNDS8NDYapw7OI0YybqVEcP2W+cUAZ2R21QQ=;
        b=0ecor2BO3tMgeSOJuTbOhHe87btVeIfWbb8Xw9RVtpygo0jyGL4tL0ezvV2zYH1aUm
         N3gp8z/2b86prErmK/pryl46yzzHUyPchTeDmiOAVVIwyW/qg555I5gJO5LCgpP3lHHD
         h2WO1ZLjZYlqEyoo7QWdvTnuH6KynPOfgeehm7K34165nfz3cGD4u2mbyLdFhG4D+fIf
         ae1V7nQcAXwlRanpCXWYfmFjJSlveTYMshk6Q4aFU4otR80RXqxxG6Qzk0z/apCLBgFM
         GlyyPFthCqmJGbO8NiWNZtSWmtUY7B5CNJ9O+EKJCLDl0YaPuJM/lU0mXvv2p1Es50oq
         StqA==
X-Forwarded-Encrypted: i=1; AL+hErF15QGYRmraiR1VZPu6DjftR6OOTKkEjpbNlLITe/2HMpmxaPsrRlww7W8YuggCPyz0foBM8Kk67A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHe5ws3IKaGBWr/wgtdj9hXLW2TEuFEoXHNkV51BPTt9xdjUO47
	QEwRnOSIDrdZOqshLqVRq/yFV3w1E25h2KPRMWdef8lTqTfsTHOqw4W7
X-Gm-Gg: AZFdTZeKhR1BXWyfHXkAkaRK2Zlo6vpKgfFQSk6UrZwyKzQjKUmnf/e+aly33WJBiJu
	jdn9MkHS2zJQeBKDe1MgPZjI5HgZ9hIo9OcZuz+EmqBE4MS9NmLFJyWeTF07Yjm/WJ4dCNKccdL
	4JAZg+hMvkl+fG/BU3uWDGfdOusevOub7C3KDzVxTtl5GDPNmCZ+1maPPZ5IlNEMod8VN8IU83M
	yZlfPzIWGmoa9wqUvZx6X1FTqIeb938YF2Xfcq0bCcTFW3FlbKyuz6wUeIT697FXoYkeEB3MYpN
	HfXBRiHQi+ge93bd0lvH8xvqS5frtlsvWIUqRCct4mVk1h62uXrOPmu9zQ7w9yBUBqKftBEngvj
	RtsYRG9Oyw5orh4O+VnmDdwkz8cF4uE6Xtb0OhxuLTe7ylwLIO/5hUmJd7GocAeBLsTJ3+HSGGp
	kZ4rrkpzhV4yJCGRHglXvB7zO5MVP0a3bBT72kIN4R1z4Bv0ia8RqOMWDtuHRQMNbY0yDZTE5Qv
	mWU5Y1Y9XTKZjBpd4vVnWpJDzpb4gYrOc19busdZeIFLMZz8dQLiwZnBUEMGaHIvTIqSstHwuH9
	x9FSfkLHF83Oc3H7b40s1eqD9/+DN8dKnfvYBqvvQrBQjA==
X-Received: by 2002:a05:7300:748e:b0:389:d450:8e4d with SMTP id 5a478bee46e88-38a84d4fec7mr1379765eec.7.1797574810528;
        Thu, 17 Dec 2026 22:20:10 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm25260699eec.5.2026.12.17.22.20.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:20:10 -0800 (PST)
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
Subject: [PATCH v2 0/2] fixp-arith, power: supply: Fix linear interpolation overflow and VBAT-to-Ri bounds
Date: Fri, 18 Dec 2026 14:20:01 +0800
Message-ID: <20261218062003.2728167-1-li.richking@gmail.com>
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

As suggested by Linus Walleij on v1, fix the 32-bit intermediate
product overflow directly in fixp_linear_interpolate() instead of
open-coding 64-bit interpolation in power_supply_vbat2ri(), and audit
all 11 call sites of fixp_linear_interpolate() across the tree:

1. Affected by 32-bit (y1 - y0) * (x - x0) overflow (fixed by patch 1):
   - drivers/power/supply/power_supply_core.c (power_supply_vbat2ri):
     31 intervals across the 12 Samsung SDI VBAT-to-Ri tables exceed
     S32_MAX (up to 2.19e10).
   - drivers/hwmon/ntc_thermistor.c (get_temp_mc):
     14 cold-temperature intervals across four NTC tables (ncpXXwb473,
     ncpXXwl333, ncpXXwf104 and ncpXXwm474) exceed S32_MAX (up to
     6.54e9); binary-search lookup bounds in lookup_comp() are sound.

2. Audited and unaffected by overflow or lookup bounds:
   - drivers/power/supply/power_supply_core.c
     (power_supply_temp2resist_simple, power_supply_ocv2cap_simple):
     products stay within 2.3e6 across all in-tree C and DT tables;
     their descending loop bounds were already fixed in commit
     093d27bb6f2d ("power: supply: core: Fix boundary conditions in
     interpolation").
   - drivers/iio/adc/qcom-vadc-common.c
     (qcom_vadc_map_voltage_temp, qcom_vadc_map_temp_voltage):
     products stay within 7.88e8 across all VADC maps; ascending bounds
     clamp before interpolation.
   - drivers/platform/x86/{acer-wmi.c, hp/hp-wmi.c,
     uniwill/uniwill-acpi.c}:
     fan/PWM scaling products stay within 65025.

Patch 2 then fixes only the remaining table_len - 1 loop bound in
power_supply_vbat2ri() while keeping its fixp_linear_interpolate() call.

Verified across x86_64, i386 and arm64 under QEMU TCG (34,973,472
table points tested across Samsung SDI, NTC, QCOM VADC and fan/PWM
curves with zero mismatches after both patches, zero undefined symbols
on 32-bit i386, and W=1 CONFIG_WERROR=y builds across all 13 translation
units including <linux/fixp-arith.h>). LLM tooling assisted with the
treewide caller range audit, temporary KUnit sweep and patch drafting.

Changes in v2:
- Keep calling fixp_linear_interpolate() in power_supply_vbat2ri() and
  fix the 32-bit product overflow in <linux/fixp-arith.h> instead
  (Linus Walleij).
- Audit all 11 in-tree fixp_linear_interpolate() callers and document
  the second real overflow user in drivers/hwmon/ntc_thermistor.c.
- Split into a 2-patch series: library overflow fix + power_supply_vbat2ri()
  last-interval loop bound fix.

Link to v1: https://lore.kernel.org/r/20261217105111.1325580-1-li.richking@gmail.com

Li Ruijian (2):
  fixp-arith: Avoid overflow in fixp_linear_interpolate()
  power: supply: core: Interpolate the last interval in
    power_supply_vbat2ri()

 drivers/power/supply/power_supply_core.c | 16 ++++++++++------
 include/linux/fixp-arith.h               |  2 +-
 2 files changed, 11 insertions(+), 7 deletions(-)


base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
-- 
2.43.0

