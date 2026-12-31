Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683357;
	b=UxkbHFyzj1kOBKUWCbywq8lHKO2FYvX6a05Vc+KqtMqRRR7GcJYHp3KPD0omW1qodYDj
	 cdKTM3ctWXQm0uRY88buNuZ4ir5h11TroDyIJy2bfsWDFTs1Q2H/98CZ0QO55aHN3vKOg
	 oWpl9SPYTWjA/lWpZxaTW+lBNb1toUAIVK/iJSoLLE2YIyngAvKfNahQFiCHiAsr4Vzl7
	 nlGmI0iRGvlStOONginCUvwTvV8mjo2pOVwWPxFQWiwP17125YeJ4k4NVzAs1dhezwHCW
	 QiwgQ+vNJrrsJtFQ4469c+jV70qeexAxDlhp7Qmms+THB6sgJFmR5c0Iwufs/Gx2ucw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FyzsXXb8CnsJW9DxVdlQ1qIjMiTzA4+af7RgT420+iY=;
	b=39ub3P1T5q5sK47TK1j5ZgdPZycIO3PMnEpXlHXsVAa6ATB5Jfaviee6dHvFwBU718F/
	 aan3DALwDBnJ737ifV8KqfOADUs3YD+A6BsQW8V6adVScnRLPNgDIPpj94jqlawj0kwzc
	 YP4nZRvZLGrQW2DjkNnlJyviZjLLvOLDcotxBOZVuXGoYSuRHgdc02cM2Unqo5KcXzznD
	 YLFdJ0VzPQL3g9CCUDdL+SozKDmrgH2Y5MhmjV3WSPK1+CiXZV18zhj4xe58mqYJneKqR
	 WrtMuIewJmxhjKov7u3ehj0ByJEMzhZjWpepVfzmWA9q1+kX3DdSzelfsxegv/LpjIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7T03W6b;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F5B6606A31F
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 02:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F5B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7T03W6b
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56078cd1033so115845091cf.3
        for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 18:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683356; x=1799288156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FyzsXXb8CnsJW9DxVdlQ1qIjMiTzA4+af7RgT420+iY=;
        b=O7T03W6bU8DRZ3ZrJhyv+cQdObwgskj/JEUKWiTZvFUMnYG09jd/yXAnieJwTl+7sp
         KqLhuRuzj/0UFKVEZJ32WlZfNiLUpe8wrdByvt4XI+z6BEhXH9u+HZqVClifQwKrT5eA
         t8c9UnwV7H3Xphw2iRlAjb4Asa90bc8tgjom37JsR+tp2/TwEr4Cx6MSgWKHC4sZwVWb
         4jWtcD4gPxTXep2c967iaAR+4l1U8mqJUuMDBAotaevutvPRke/UtRAWbOWhln56HQYT
         TWJlwc4n23lxLbJMl8dbw9hCuJB7MApaCUwpAv3CDW2Mi6tue9I3AMk4cJg+dGa6deFU
         NGIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683356; x=1799288156;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FyzsXXb8CnsJW9DxVdlQ1qIjMiTzA4+af7RgT420+iY=;
        b=2z4DSXDoqcLsN6QE3/fAfpR5wGctUhYlBKMrKATjLxE03zd9pGD8K4pPCKWglQ5zoO
         0TvINncyDSovqL/EQWKUm+nTCgCYVjCntyvsAymhPQ3SNv9VAj3BWiT/5hxh8l3BVAnp
         bO+e5eS1Q3CLg/ZZCQZabw12qFzqihjbLhtGRLQN+srATNQowdtpfMhtP8uhymFELijG
         fEvnmmLsNw0aucDUUc8eXaQzwILD1ahg/CI5jrBhrUU0mLHBRtbHW2iA2+HdqNAnL7D0
         Z8gkTz+zFuYYygZ1FWSB1p6psCT2ER1tGqQ7uvimnKFtKlGz42tILJh77k2i+YkkGC6T
         rDmA==
X-Forwarded-Encrypted: i=1; AL+hErFERMxRrCFXgvPfC6iX/ldFnCpKUndPeiOFNetTHVgci3niRD62xYE2l+ivt3IwTcnelP215MXmmA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGGAD2dupMnbNXE+X0NxttkajPMXvzxabQyRUQqaIlwnRheUuse
	SMc+U6PxgT/wOLc/wNDA4k37oIwCCY2Fn1QOkn7HbShnWpgmy4e36Z+j
X-Gm-Gg: AZFdTZeEXUYt1/34ImxDAZe5a5NK60sYK3IM8txVHlEnk6ly1YkAN2hgI9qwlmq6N+I
	BSGiVmd5zxG51JlWLYq0uE6yNKofx8WLGAobVGcfCcmzf1f5lZ3pfqX4EaltBUUkW80zQCSpJHD
	RTRrzjvfmvTymMqTbNHvoPN1FEabZ/97/U4PPSMH3HDGNRAunwczBQ1D6iuEUDD3Mw2CmER+4qo
	Eaj+kYNoGoxsH3rb8+lZLqXLdN7JIARWOP1SUb1vxxWDeI9Rvcruddike+2eUyyP3ywYFL4NB8l
	Abi5vmJCVmI0OvYUrCpYzSfJW75Boo5/AFbUCGXyGQaUgPDLfJFWE5urGAx7fZGBMBC06oU6DWj
	XgSAAGQzqGBI4Z6fUfDSF9dmkYG/hO6brBfB6L/2Ygyxjnshgfd5AT8+WlLGVPxVuUROexn0198
	7Tvxu9zppyCDAR78ns3/oBvSva27MyyJcaPxEfjBZ1mYOgd6tk9N2JWQW1uGUzgQUUPobootGBu
	a7juiilj8/kkKA3chZbS86uqqD9s8XpF6cUppHH5AuclvwJ1vGe1GAOjFZAQPjruhjflbwh33Lj
	cUQuT5UBaCImEZJO5sCbFMsdGgZrl810UaOSdy/AvuxZFw5t8wHP5keHWMWnaRxjeKItItB2h7l
	JYPEmBPgbgxdhESLMcrNjAiqAoZvRZiiCqXKm4v5y7WuRf0TREhRqUXHdw34w
X-Received: by 2002:a05:622a:14d0:b0:535:266e:f121 with SMTP id d75a77b69052e-5608f3bce3fmr512128451cf.1.1798683356583;
        Wed, 30 Dec 2026 18:15:56 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5609110ba1esm208872751cf.26.2026.12.30.18.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:15:56 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: brgl@kernel.org
Cc: krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	luka.gejak@linux.dev,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] power: sequencing: Add the Samsung Exynos Modems 5300 and 5400
Date: Wed, 30 Dec 2026 21:15:46 -0500
Message-ID: <20261231021553.365721-1-trijalsaha2012@gmail.com>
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

This series adds a power sequencing driver for the Samsung Exynos Modems
5300 and 5400, which are PCIe devices in phones with Google Tensor SoCs.
It turns the modem on before the PCIe link is trained and provides its
two resets.

It builds on its own. The clock buffer of the modem is on the SPMI bus
from [1].

Testing: Pixel 8 with a Modem 5300 and Pixel 9 Pro XL with a Modem 5400,
on Linux 7.4.

[1] https://lore.kernel.org/all/20261231021325.365078-1-trijalsaha2012@gmail.com/

Trijal Saha (4):
  dt-bindings: clock: Describe the Samsung S5910 clock buffer
  dt-bindings: power: Describe the Exynos modem PMU
  power: sequencing: Add support for the Exynos Modems 5300 and 5400
  MAINTAINERS: Add an entry for the Exynos modem power sequencing driver

 .../bindings/clock/samsung,s5910.yaml         |  45 ++
 .../bindings/power/samsung,s5300-pmu.yaml     | 119 ++++
 MAINTAINERS                                   |  10 +
 drivers/power/sequencing/Kconfig              |  19 +
 drivers/power/sequencing/Makefile             |   1 +
 .../power/sequencing/pwrseq-samsung-s5300.c   | 523 ++++++++++++++++++
 6 files changed, 717 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/samsung,s5910.yaml
 create mode 100644 Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml
 create mode 100644 drivers/power/sequencing/pwrseq-samsung-s5300.c


base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.98.0

