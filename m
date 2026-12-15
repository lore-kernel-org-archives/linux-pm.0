Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343943;
	b=xjBQRztWjyxLhmKC+A7kAGdJw2WtJ1YstOYY1n2TVUAwZlT9d34iRsairOzWxpYawcuA
	 pyasVQOGZxOHQmBIyzS02wQJolYde74sjVl0tr7wAAlhllAl7UO6YEk/kFPqYh0s6vIId
	 hgcNYzmsxMzQWuTq6fG4IYLAK9yceIqxbPt9tDfhcCaR4JFu5SB11JdKNYsWP9oxos0Pu
	 xqut5ZuwNCgx8pmikIY8prTSxldAw4m8DKsty/XnnJnGBg1LD8fa6ERuMrZSBnukP/2sA
	 bS9NebUGQqUmGkNRT5T4Qf3mWOrwslYaN9a92HxpmhxEEddiNljWKK+/xrgPTTjYVbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n6TcxnEQhxIoSHhyf5RxM7G4lqOLm44sRJGh6JelG8M=;
	b=K3loBcZ/KqrwefgiUdzOO98E1bPROvRP9qj9iFaTYGv14+1CUnMKRkHMS3UMMBnXOdKW
	 7QhQ7RidU9X4RlosISWVhAnwdLFyozc85yYJxAo/UC1404Hw1Kdt4ebdJx8967NnIXxMW
	 ZZK6BpUjS2OZ4QCCRO3HUCWpJbnohC/rBuVVSHTBbIKaRlXm9oWsnR0xa2q+lPGVMP4Eh
	 /Wwyb/5a78XPON9gCiU+ukLvPGZpVB0vxblHozpiCWUQ4sLrMt6KYHJW6TgKMUacTG/j5
	 w8jkFCwBTWfortfp670yzuZiakgi+hTnDPcjPBwksyzUjUf2JPEDWhM6/GOJX0PK3yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHALDFFc;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DCB606A31F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81DCB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHALDFFc
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so421990a91.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 06:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343943; x=1797948743; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n6TcxnEQhxIoSHhyf5RxM7G4lqOLm44sRJGh6JelG8M=;
        b=nHALDFFcRIb4YGewJVydz2+MWsM/IJeyqrPjjouTyCPBTqsDaNTQtj+vqFYlF+GxAK
         AF01vtbW0fjC3WC+TVBKYz1Ea+Yl8HKPk2S3S61QvAXmK0qkTnuXsS0xSZVaVjZwypGz
         4X/wfFV4+p7pIa7hpzBIsAmaC/e42Z3trsUETD1UtprQyIEjWUAY+vrgDJ9/qkNR5xph
         cVANdnKDlZsLoaF34PWWakEA7Qz+c6uXdgrYvFrYeW8w64K1srL5k9WthJVI5J+NFg41
         Im4Dj8UZQtM0pwCkfWQHsQj+32dVY3kkQ0OicRY4JI0n7Zum1DNep1g5/JH0oGqNnzSA
         HqxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343943; x=1797948743;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n6TcxnEQhxIoSHhyf5RxM7G4lqOLm44sRJGh6JelG8M=;
        b=elAv4QwOT4VLwcj0bypwtTl2b8GUBeGnwEMpbiSUOd6L4HAJ3KX07YAdgheTtjkSvb
         3bnaVDj8Z+MWm1wvC4w82+gD0AtjguGjGMkZhFK2mQFlZkDY0dvsTjPKg1v1j5EQKTps
         +yddM6uwQaFp4eDKgBeaFfHHFSEChWr9zJ2CjL+31nMvqZA/67r2YAEeWM2bWaytAjFe
         JEE51jvqA4Xmg55iGmFBthzxdRLGEGLpat2dGgcaDBy6uzsA1kN5e8Mv7dfCjJPc8JmN
         g5v1Trdabr2/eSvIYBwIkipvOhEA8LFOA1ZTRvzmza0xFaWDgfTQbIEB+XqHQCaHJwKv
         drjA==
X-Forwarded-Encrypted: i=1; AL+hErGe5NX6qH//1lx3UDVIeeRbUmx5+f2IwHEtsB5pvAMAxdK4eKXdBl3xT10rvh8yTaAtVndiVnoi2g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFd4DOdCsdDb58G7nwJGTs9JCG0iolsHHJX0CsqqchHKMuHhXYL
	P+oYELTuo5uYvi0EZ4+5irqAZw29MgnCUulGIXp1SFDMGzGRLOCNgnmY
X-Gm-Gg: AZFdTZf2ziQslsHcuw3Uzl0HxwdpNM0QvhV3MmhHuQ4m1Qvy/zvqxG1iELyS4+nn700
	0xqN+P0TVeYTp8epozclKKfjkqy8tVksKmLZeSECnstAj60dUAHZOKpmMfrzx/qoT1+tOn3EzWw
	BWjtPdGu9qiZLD+Pdj/T5qS8R+c5GaQj154stCg7q5dgT1yl8fTnSym2FjNTrTkyTKbjpjSEOHt
	GAN0C1VS/Z84yDR6DVxt/HW4I+EpuWFqjkkwv2/6z4WdTf7awbS6rBryQbphx6QKM38O1Xtm0+d
	RmySzhBwx4xM1Oq686gnpQObXBvfx0cn7UxgvAiW4cPx/RiPHlTcFrCLU3cY7VrCtf2wMt3DTPe
	Y/Ie+4CMKdS9agGSPL4cts0VLuBBceF8S/OkWJagidCC8FyvJv2M6Bz2wflA3tmhCYFQWNKuvkj
	vyl9x3hxx6+JG7rgVaq1oIoo8MYsStMc7iV2MpNMHMHgobt3rIDQ0Bf3qL+XeJyv13u4WeZRy16
	ZcWMT8/64RBRdMkSyrIF6pPAjV21Umsqd2Wg9PUSrPBcp4pcv/oW9AbIPQLCG0+UQFXxeQeCtL1
	2gwo3tqPmOaHmZQO+5DATfCBGdSYi3f3XXPp+ZauQft8yy+MlPCCHPILoQUfqFT7lTj3KlXV14M
	tdA==
X-Received: by 2002:a17:90b:390b:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b8ea024c93mr7496822a91.33.1797343942643;
        Tue, 15 Dec 2026 06:12:22 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:22 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v3 0/8] mfd: bq257xx: Add support for the Southchip SC8886/SC8886S
Date: Tue, 15 Dec 2026 22:12:01 +0800
Message-ID: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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

The SC8886 and SC8886S are register-compatible with the TI BQ25703A
battery charger, though some registers differ. Their charge voltage DAC
is 12 bits at 8 mV per LSB instead of 11 bits at 16 mV, and their OTG
voltage DAC has a wider range with an extra range-select bit. The two
parts differ in the manufacturer ID (0x01 for the SC8886, 0x03 for the
SC8886S) and OTG voltage range (3.00-20.80 V and 3.00-24.00 V).

The first two patches add the Southchip vendor prefix and the DT binding.
Patch 3 adds the register and type definitions shared by the sub-drivers.
Patches 4 and 5 add the part-specific charger and regulator support.
Patch 6 adds the MFD support, including a manufacturer/device ID check so
the SC8886 family can be told apart from the BQ25703A. The last two
patches add platform device ID tables so the sub-devices are auto-loaded.

Changes in v3:
- Add support for the SC8886 alongside the SC8886S: same charger and DAC
  layout, manufacturer ID 0x01, OTG ranges 3.00-19.52 V (low) and
  4.28-20.80 V (high).
- Name the shared definitions and functions after the SC8886 family.
- Drop the Acked-by from the binding patch, which changed, and request
  review again.
- Link to v2: https://lore.kernel.org/all/20261210150003.853955-1-jerrysteve1101@gmail.com/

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
Link: https://archive.org/details/sc-8886-s-datasheet-v-1.2.0-en/SC8886/

Jun Yan (8):
  dt-bindings: vendor-prefixes: Add Southchip prefix
  dt-bindings: mfd: bq25703a: Add Southchip SC8886/SC8886S
  mfd: bq257xx: Add SC8886/SC8886S register and type definitions
  power: supply: bq257xx: Add SC8886/SC8886S support
  regulator: bq257xx: Add SC8886/SC8886S OTG voltage range support
  mfd: bq257xx: Add support for Southchip SC8886/SC8886S
  power: supply: bq257xx: Add platform device ID table
  regulator: bq257xx: Add platform device ID table

 .../devicetree/bindings/mfd/ti,bq25703a.yaml  |  58 ++++-
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 drivers/mfd/bq257xx.c                         |  52 +++++
 drivers/power/supply/bq257xx_charger.c        |  75 ++++++-
 drivers/regulator/bq257xx-regulator.c         | 210 +++++++++++++++++-
 include/linux/mfd/bq257xx.h                   |  33 +++
 6 files changed, 426 insertions(+), 4 deletions(-)

