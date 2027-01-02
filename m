Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898679;
	b=scNRN0TURRWYL3gCNWjYorg6h3oHWEDOGiUVPFuBc2Qel4cQAHShIIvbDg96yBaLO/tQ
	 9qiFa0ZIDWb2XJh4+hW6j9qdYCYxsxT5XrSkcrHfFwVrnx2TbEH76TB5q9jAFZwMKQQWH
	 sfQtRHOw/HZBWRTAjHnH8yLH0+Am+K7sUft1Qq8T0Q+fmmzPaCLpM9hE7gw1GeEnptq1D
	 2qeXZLfPmbfyECtdGMi0xxsgGywCwJJXiOKCDsJRh2H5mlWs9HZQH5ewnUpr5Y6LD7tHD
	 WM+sJQ9ELq8REqMOrk0Xc43Sg5vldW4/azfJPjw3nYvRTeKXxLKtf1im7NlL0qtxiWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rxa1mT2Y9FnspYb4HohitfVDJQKSXzLInTNeLwZlvIw=;
	b=ltyAQZCh/92bRD+KFt+IAnlZlXgPd5nNoc0B4EjmMgaJEYhs2GHsavF09K5s1aMpAxvz
	 r2gXsCV54OicmFYRFasEgYzJOGqiJ3ijIezCcq+WKyDbX2qfpwOEMf9uHDj6DYlKz0bpu
	 3eNNNPCo6z32h9a+Vce5WJleJUc3RXK3fOKtblioZbcemSVx0O+odInK03Xt6dczq+GkJ
	 eMk9XlW/76G2EGT4KdNP6JX7LSN/9K9iPfD8dp/kFLxYiGwloyDrhrZereiZW2VL2uJ7S
	 3mUMMYaSc8OzpKz2rs9r4bW19Ujx3iiY13AOdEnGNCnob2wtS7B6RDHkUoFCnD9miNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OLREzWBH;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91C2606A686
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 14:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C91C2606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OLREzWBH
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2fa4938ff44so3009175ad.1
        for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 06:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898678; x=1799503478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rxa1mT2Y9FnspYb4HohitfVDJQKSXzLInTNeLwZlvIw=;
        b=OLREzWBHYRPMCGL2g9ROi6FZtYbYHiAdFxvVm2LVvCm+ol0oZBG7m2tLeiVBFH9cBd
         b62y4yu7qTYb4FahMkO+7f4MgIibVU2jE0lH/SOjjUKzFZGjeKWl8jSt3+WKKAt+bDt2
         bd5/ICYot8Zbf6zqRFfjwZCAAUD26h/rKcaKa0d436Au3HjwsIFNelfSdnebiU84Q3Xg
         Ss/Y2oxYjAcS/fcu+WVq85vKNxC/1cppahcitrxdpf5AY3m5preq7Q41vy+llA35X3OF
         9DFQ4XG4dXFl9zyp7PFT5GKKSNKK4dJCmmDj0Ipng4sqVRBBgrUC8P7B+oY8BreHU0mJ
         Y7Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898678; x=1799503478;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rxa1mT2Y9FnspYb4HohitfVDJQKSXzLInTNeLwZlvIw=;
        b=NB4rYaBS1p2C3cQTGKYIYOpXjQM/IywQkJ3Osks2VkgeMgCGx0/UGSgsa/AjUgbPQg
         AZ7To+Br9/ZswvnHKPIGJ17omruyjOV2CifAu900GwFa4GCXuP3B33VSFkCasDiOCHsB
         SWxQH41IoikP5eLTwlWwMzGkt/1r5W0hZFDhcWA7xU8844JIRRNqyl3sk5oU/tod2BLg
         C+gGXDrMoCIis59ZtzZikxg+WGV3bvMMfjxtAee7uZ3004nx4UrG9ioo9N5NxGbY4iES
         2lKl+CZFO+ZUrR9oBq+Mf/tszGr/kPtrutp/l9C5DU5eKOjMqdyyyjUooG+h+TtIxadf
         hxTA==
X-Forwarded-Encrypted: i=1; AL+hErFLD/pjBSTduRg4QCl6DWBhzyEN+yGKlkBGoiGx9dTZp9b2kHbT+CZ1bbA2+H0QjPeWSM8didSHsw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH0UptUsBvd2MeJtN3Po7FIYFt0xNEl9GiK07WIfHWl3TmxlWnc
	Gzz818/3a1ngRgonYcHIVfHVZ0vLuzKFyyRAuYWST1gBc38DVgf4KOB9
X-Gm-Gg: AZFdTZelIMTZBWEQBObTpOXQr7yWtxHqOzSmpWv+ZRPl54ZmYx7HZNY3q977ec3Ja/O
	NysKUSa6ixOGZoJAtofchRsnB/JlNFaRIy2s5IWVq3LVk94LEzfHAKF3TtTxdL74vA0eEpBof8t
	B51w+R1n7rO55TeiEXWGrHpfR362G1JOJ/GvHp63OO48sW1Ro8hSX2eiGTRavJjpVrIEg1IVD7e
	+cOP+XYTQWGVt6P5i4o56Glqr1vkAW5qlX4R3/zQFjlTcOeGM2o5COzn5HRZf1Tcyz2wR0/9OD8
	gwTDJD1pqD4g/Wdf2Q8cmOwE+a+2izHMFHEsW9YkuqJ9pM09QdBwsGzxKfTNiz4SjKEme3x4JDn
	bwHsctO2FQnkXW4J1yf4zTztNYfPT/4YrgZN966PHk6+9bLN2hAztVG1ebtihm/Ot76DzzKv/N1
	22YLpua17lMCXiF5JUd5q6v2Ecxc3yIb5Ch0u+Hqv2BrKke25w5mXy6IW2NtcOVFLCtF+b5Dx9b
	vJgx1AorMuYo3ln3qjgKFp0W65DlXzQYBBGkLjIcYMB6OEtfdt9In1y32mjmbYDp5CK1XCk2ayA
	RplVkV9fi5vzcAiWkX22hWYI2l+IexgicSW6aDBLHZUIX6YgDpVlfqB1M+PyT4NiAQEfdenHvEL
	Z0CPTka86vcrujXliuzKKR5RDAONBic66rtJto3gbgucrnOJd
X-Received: by 2002:a17:902:e949:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f77210b946mr260972935ad.3.1798898678004;
        Sat, 02 Jan 2027 06:04:38 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:04:37 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 0/7] Add BCM47622 support to the BCMBCA PMB drivers
Date: Sat,  2 Jan 2027 22:03:55 +0800
Message-ID: <20270102140417.1204477-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The BCM47622 reaches its Power Management Bus through the same PMC3
interface as the BCM6846.

Add support for it alongside existing BCM6846 support by specifying
the BCM47622 specific data.

Tested on the ASUS RT-AX55 (BCM6755)

Changes in v2:
- pmdomain: use designated initializers for the BCM47622 power block
  (Florian)
- Collect tags from Rob and Florian
- Link to v1: https://lore.kernel.org/r/20261224073316.285601-1-hjf3108@gmail.com

Ho Jie Feng (7):
  dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
  mfd: bcmbca-pmb: Add BCM47622 support
  pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
  reset: bcmbca-pmb: Add BCM47622 support
  clk: bcm: bcmbca-pmb: Add BCM47622 support
  hwmon: (bcm_pmb_pvtmon) Add BCM47622 support
  ARM: dts: broadcom: bcm47622: Add PMC

 .../bindings/mfd/brcm,bcm6846-pmc.yaml        | 35 ++++++---
 Documentation/hwmon/bcm_pmb_pvtmon.rst        |  8 +-
 MAINTAINERS                                   |  3 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      | 46 ++++++++++++
 drivers/clk/bcm/Kconfig                       |  3 +-
 drivers/clk/bcm/clk-bcmbca-pmb.c              | 37 ++++++++--
 drivers/hwmon/Kconfig                         |  6 +-
 drivers/hwmon/bcm_pmb_pvtmon.c                | 73 ++++++++++++++-----
 drivers/mfd/Kconfig                           |  3 +-
 drivers/mfd/bcmbca_pmc3_pmb.c                 | 38 +++++++++-
 drivers/pmdomain/bcm/Kconfig                  |  5 +-
 drivers/pmdomain/bcm/bcmbca-pmb.c             | 44 +++++++++--
 drivers/reset/reset-bcmbca-pmb.c              | 24 ++++++
 include/dt-bindings/clock/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/power/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/reset/brcm,bcm47622-pmb.h |  8 ++
 16 files changed, 299 insertions(+), 50 deletions(-)
 create mode 100644 include/dt-bindings/clock/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/power/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/reset/brcm,bcm47622-pmb.h


base-commit: 5a05cba5d4d4d5cd80e893bc0be7c36e3273c5b9
-- 
2.98.0

