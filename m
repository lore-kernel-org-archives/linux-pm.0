Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914819;
	b=bWxzBtfNe11TQa0G/UehOWzhksPbiAUsIufgV9nCcivpthJ49dC4ICw490fRjkVEmwvk
	 q7byRLDF9JMopGv1LlQACcjl5+YdowecBWDrTF4N/x9x1k0QsvCcyisrD8KOFbmpqtPJv
	 n4uaJuArsVTDpDxO6ETUzsuntIVJI8YXk8RE7Jlozzk3nZZiF86/i/SNYayQqRPv4w7YD
	 jbADDySoY/oH15EXs83Ubn0E1IBZW/ip49AtdusUQvQcxoT7EQJb0rt0UUDRrmJ9QSsEd
	 jSUaHkYDmAyr/PT0lQAj8GW1uecEqK6opDtHDVO1jN6Kpue9O1kbf7Ll4pD/FvRKqQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sHIobdeydt8PgoghMbKPPgneSG7MJ0tgnE61eXHOxWc=;
	b=MEHpcCLXYlegc96LDe8VlDsVcVX1HZ6lugMHIB8/WmQVHLpXuDMlcBNMSnFvN23+d7La
	 jvE7NKOg3KkR6Yv8HVawNEnpHi0WpNdkpyAFzXTIZpyI2o/OzWs+YkrZZyycDZWJ3yOjA
	 bSV/wYPTK07H08fQMDaCtjkQ2c5e1JqB4LlPQXIM36yN/g7qFSJH+Vj5demfzaAswQGV4
	 JC3VkHpuLJn0txwF3sgcPFjlaG0uLTCvvQvDjXHGSYe067z3dgxpL7UigTwcOPUMfoSJg
	 htDW/cCiQ22XI57sAHUbkQ6kzBOmtyJc2oKgcOW2jwpQrlfZqYd2E/g3NQFv+MiPcqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVEvDnTc;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF86060A3815
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 15:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF86060A3815
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVEvDnTc
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so636573b3a.0
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 07:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914818; x=1797519618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sHIobdeydt8PgoghMbKPPgneSG7MJ0tgnE61eXHOxWc=;
        b=zVEvDnTcTZjlyUH5OGBhrxnCksrlMjH9AmUXRvKKQb2vFnK5h+cBj9v6WI0PYH0AnR
         QPTYGAWLTxWjXKouDE15kZo21JehVxmAcUrBf9qXxTdMjgQg3OH/3bXi6Vx2RG4QcMd2
         a4GKrVpwmGr/oWPEDapLVurvaT+KYxiNJOWMn17kc0XeZQsQSladUbn1RcU8ip8+OUI9
         y12UK065j7yLDgiZm6mvvAjAijrj+sLWSuF+Qi4aAUTZMCttC6LLGrclc8HH8xPYeTM5
         mybAelbwWhZE19V4T7nwRmlAe3/hNZnBHp0UYZq58ZmgYurW1au5x/204TrzEvDhm5Y5
         PNaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914818; x=1797519618;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sHIobdeydt8PgoghMbKPPgneSG7MJ0tgnE61eXHOxWc=;
        b=M0B69uEIxdni9MSWbewse0m9/wF/8zjhMKJdCt/Kz5V/i3oXbiuP1TqHysCixmazfo
         08DMwQ8MO9uyVeLrsJYHfdF9YgYZwvJDrDq8tHEVCUuNQ+2CGHCdSGfU+dL+hH9O56QM
         y7RIIUTUxzU6y5cAaFR9yPfkzI0bBZT3CWUcsPxE6Bzgzu1zqWTuwPnw9fqUfJY8OkCn
         6EIkb5+lRpOzEHo17co+ymz/Iqe4rWpKHdJvuILomF8etPtN1urHDr5CIoBMB2AFcakA
         +CrYrcX73uqICOPgWQf/ZRcx0z9634l7cvxESMeA5QOwnabG8WxmusIt/gc5f2rgDI5y
         D84w==
X-Forwarded-Encrypted: i=1; AL+hErFcjeacAujuLlTa+ZlBOF6Bwhgt9WGyJTbp/p0FJ5WxoQs/pjQDkivVVrsUY4Mtw9omCPGI1hF1sQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEVT8dld8EEbfDGMoLJp+Iy8wHBBCp9khpZwTuDGjcn8nQ6/Nb/
	zJPe//gxVNgD4LfMZWnF7hwxup2kDBvbypheqdSpMAP/j+51vobe4R9y
X-Gm-Gg: AZFdTZfVzp6xx/ksee2JaEqitpMY9feUxsHCtUdxM03yt8Ku0Dk8uAMyMVMt9jFE+DH
	MmeR1gH/JL+bBCrGWY3iTgey4TH4MNTY7VqIO8Cv5ZWOEWAGjGXDY1+hw1UzQtFIokBLuBOK10C
	v/DDsHbv7jYexKl+ll+MrSj/fNbrNWy7yT2GLd6/2+NHsJkpuvvbN+Ck8Rk/3TNhEn+tAmfHG/D
	VuSOIDyZZ+5ydTd+y+DI8eMWXIhaKo4IHHSYwu9EsH0TXXcmMXSZrgypH3TOSlZjIpKTvRNcqJY
	Tvyf52Ebd/pN+2x5pU4BnMME8rXcYmbf7i+1thQ0XKh7Tg7pZ54XAKWExpgySo9U95E0U6+za1s
	YhT9twXksPTi0wtsy9rm9KMvI8UM0bV1gBdu90fZCRFRb125BM8Dejh5dVDfbxwATq1Lnt5A1km
	K0uD5/IC5yozAojPr9TAR9QTiyizUb3EJOrUq41YHHtQikgEl+YmduSLXJpQPuSmjDV7t7FMi1U
	0jYN5yvtE1S1Xu0yqHo1FMYLLAXWEf1s1zVIXw5jhs3HZ7EfYZ82IJeRf35lHyLjQSODd0+BYtT
	IoorgJPuDd8KdPOGWzXUWK5dxfGrAtnQuEO4aPPo50djdL5xTbYMIbUGc1TLM59za1WvX4dqEHp
	p5p+15+kj2E+VdoSITcC0KI6mu7IvfXQVvQlYnweG
X-Received: by 2002:a17:90b:5646:b0:3b0:99f8:eba8 with SMTP id 98e67ed59e1d1-3b86f3b71famr6790900a91.66.1796914816624;
        Thu, 10 Dec 2026 07:00:16 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:16 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 0/8] mfd: bq257xx: Add support for the Southchip SC8886S
Date: Thu, 10 Dec 2026 22:59:55 +0800
Message-ID: <20261210150003.853955-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The SC8886S is register-compatible with the TI BQ25703A battery charger,
though some registers differ. Its charge voltage DAC is 12 bits at 8 mV
per LSB instead of 11 bits at 16 mV, and its OTG voltage DAC has a wider
range with an extra range-select bit.

The first two patches add the Southchip vendor prefix and the DT binding.
Patch 3 adds the register and type definitions shared by the sub-drivers.
Patches 4 and 5 add the part-specific charger and regulator support.
Patch 6 adds the MFD support, including a manufacturer/device ID check so
the SC8886S can be told apart from the BQ25703A. The last two patches add
platform device ID tables so the sub-devices are auto-loaded.

Changes in v2:
- Report the OTG output voltage through .get_voltage instead of mapping
  it to a regulator selector.
- Keep the current OTG voltage range where possible, and order the range
  and DAC writes so changing it cannot overshoot VBUS.
- Document that raising the shared maximum voltage does not affect the
  other devices, as each supported compatible defines its own range.
- Add the Acked-by tags from Conor Dooley to the dt-bindings patches.
- Add Fixes and Cc: stable tags to the platform device ID table patches.
- Link to v1: https://lore.kernel.org/all/20261208150146.591931-1-jerrysteve1101@gmail.com/

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf

Jun Yan (8):
  dt-bindings: vendor-prefixes: Add Southchip prefix
  dt-bindings: mfd: bq25703a: Add Southchip SC8886S
  mfd: bq257xx: Add SC8886S register and type definitions
  power: supply: bq257xx: Add SC8886S support
  regulator: bq257xx: Add SC8886S OTG voltage range support
  mfd: bq257xx: Add support for Southchip SC8886S
  power: supply: bq257xx: Add platform device ID table
  regulator: bq257xx: Add platform device ID table

 .../devicetree/bindings/mfd/ti,bq25703a.yaml  |  31 ++-
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 drivers/mfd/bq257xx.c                         |  42 ++++
 drivers/power/supply/bq257xx_charger.c        |  74 ++++++-
 drivers/regulator/bq257xx-regulator.c         | 183 +++++++++++++++++-
 include/linux/mfd/bq257xx.h                   |  23 +++
 6 files changed, 351 insertions(+), 4 deletions(-)

