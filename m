Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742115;
	b=jcPuXYtk6oKiaufO/KSpwBCks5ctzLiPKXTwBOljRg66LuuQ4F5ZC6QoRkdKo7d3TloN
	 un8dOm8VJZQnDMZ+h1FmYg3P7e7qP2KWTUocaiqdOh90w+UA2Llz4DcgUkIjsWXg9RsVv
	 2LqoVuLzYZtT1IvoP6qoi9oCXpRk6W/P+17tZ4khNvy/rXJpauxmjzMDA9pj09HX9yyfR
	 EAFPBrDc+Ul12mDXVjjxV5Lf6iz4jMmayufUUJV4YN+fr3BzQSZRuHQeW49dASZf2Qmlm
	 c5rKYKWzWqu0hqUhyIrK/RoCFypHoxRiKaeOmv1niT0HBf9wgThBygodNA6t3wVI23w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GxOGZKM6H0I9Gn3uT09v9oY2EQZQmG96nKqaTM8yrdI=;
	b=IhlzI+naK8mPSTuPgA5FDLuB0HldA4zCh/wPzRBpjnFSSmFNA81kscbfu+kZ3j9N8VCG
	 hfsk36zv3uSxHb4ql/yKwYS8DgOGBjJp9Db5UDR6rVdqamfw1uhwxuytyo45qYi/mVnZ6
	 ERBt0Ti0rBBLHNjj9XAf8qmPIa4xrnNyjorRTYXxRfV+1xf72UobfqgSwSoRUl4p2kTLl
	 KUrcrD5kyPeHClzANnrGhy0nx1H4jfXr8VrucE7Yr3xyMj4Aq4pjPdiZ0wYNMcoIaAG+H
	 AEOukYzp9GPVANCm8iNFwUJBZbzHDCowDbki2wdTD3QZVjCY9Aq7ED7n8M3grU6qfUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZP95jGQ;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE7B606A32D
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 15:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FE7B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZP95jGQ
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b271e573adso2181966b3a.2
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 07:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742115; x=1797346915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GxOGZKM6H0I9Gn3uT09v9oY2EQZQmG96nKqaTM8yrdI=;
        b=KZP95jGQCHnD2dRJi2lUXlA6dEc1Fsd8bPTXmwemMrfTqdtHyoy7jns+fe9xCrpFiL
         aOhkb+xWXy1tx849gCFLgCoj+vhn9Idx+oRWaW2vDcGkZjEterY5L6x6gJs303bst+UT
         jOlpUcNIm1UdlXi7WBd9fdk2c7OEgXuiMZM22Yqpb8Y+ghCqY3CLkTDbJmH4fk0GzPIy
         UVY8LIecGqGIkk8NZ9TCL85iHnj8PMQoZIB0wQHVTiOtFC3rFEcas5WbszMSx8698RkG
         v7tqI2y8f17bdP5XX0tF1LnxSwWINXcR3+VnKFFnxMm+Cj7FnF5mQX2+Jh4RiTLfwaRE
         ZR2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742115; x=1797346915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GxOGZKM6H0I9Gn3uT09v9oY2EQZQmG96nKqaTM8yrdI=;
        b=1O/61nWneubnpGN8OttG0k8nHFn1Mr/ehCe5SXw9vTwMHbpJ4mAt47MTLwPA9BfHq9
         VQ6YsOAWvxfSTj0cAG+zwozpQeTCRJIfAC2/KRrmLMeN467+vzYv58q9SHc/DGbreUwc
         2vp88y4Sbn4ubipqZCSE1XjHQyfnvT4rMRf69Aw7d6qxhCCuaJDRFvJ2hReFlNmUL/ej
         l9o720mJ1kzkAOyYaob98kEO9cjeBtICZWD27p6o6G4m1mAV+un17FWMeozXmfCXA4EB
         Ku4sk++nJnsiYk1kA+mjjTcdh+orvuuz8gGOxYfJHkL1IplLXwGL+Qu3cedxHSxeL4AY
         JkJw==
X-Forwarded-Encrypted: i=1; AL+hErGOZjR48YEI3A6IlWkL9KYqWyHHsTbn/d1qcHlSz6LMt0LeH5QudhnFjMJjgtz8vlSUPJWyrnDADw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/5907OTy/B63Waqkevt0P7ilh5lRP3jk+qsmxlBSvFFXcIpZhg
	D2wXTYTJOGR15Qwrq8EgeOP2uWmtGUOtaBESHxwcYaqsd05IWTzPoDm0
X-Gm-Gg: AZFdTZc16oZTo57jV5RbbRKPYW9/Buz7GYuqn7t5xuF8M5HX7EHBBd4I5xuqdhMxSBv
	90Kz8VvPEwrPMmyOTtaqF0xTqWEXT+GmbFcLHVz+Pry1JSVMSCIJTylwvRxAFiwmBKjlc30BZDU
	seaWl72dVcjhit+/tr0gZVhfu6g/zrEzlQtvMm37Q50zq8mGqmyRPZvVSnG2bflSy8qF9pffemI
	sDfzhYkXy1i62sX/qYkml/e5vDy22LlQX105qZUY/8QS1j1ToGzkn4ksXUXfSAVe7f6z1RN0ueY
	KjRsEY33UC1DJBBjZSkAsUJK1Bj+x8nJypnYaPuKHvJ5Uk0SA9SjJZOUw0jWha17XbXf+crIhQP
	vl8FW1/NsFftuda8WnZFWDPDSp0Un0pndXU6HuN2F1MlWWC5h/RE0/g1JGQ9+JYHqljxPMx6OUh
	J6W+1DV742l9cIFPngz3EfoxB8b0PvOuUfOMpwzdC2Vvm8rx6eadcnLLd1t0doy6exiyQkFFgga
	qIad/VngWYRHYJihcAXlAZgINyGXGGEbsW0Nm+WaE0RidIrjNPu18cZKswnwmIjWHoyC5+MWtEg
	8VF69Cux/9LwYkFVYK0YpG3z95jRmHdH/h0c729b35uv28AYEERUM4DelZzinM0bkkmFlxes0fI
	DOOHsBwSxUh77c0UYVA==
X-Received: by 2002:a05:6a00:951c:b0:8e2:d40a:b3a5 with SMTP id d2e1a72fcca58-8e2d40ab45dmr4788195b3a.3.1796742114159;
        Tue, 08 Dec 2026 07:01:54 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:01:53 -0800 (PST)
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
Subject: [PATCH 0/8] mfd: bq257xx: Add support for the Southchip SC8886S
Date: Tue,  8 Dec 2026 23:01:38 +0800
Message-ID: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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
Patches 4 and 5 add the part-specific charger and regulator selectors.
Patch 6 adds the MFD support, including a manufacturer/device ID check so
the SC8886S can be told apart from the BQ25703A. The last two patches add
platform device ID tables so the sub-devices are auto-loaded.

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

 .../devicetree/bindings/mfd/ti,bq25703a.yaml  |  31 ++++-
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 drivers/mfd/bq257xx.c                         |  42 +++++++
 drivers/power/supply/bq257xx_charger.c        |  74 +++++++++++-
 drivers/regulator/bq257xx-regulator.c         | 114 +++++++++++++++++-
 include/linux/mfd/bq257xx.h                   |  23 ++++
 6 files changed, 282 insertions(+), 4 deletions(-)

