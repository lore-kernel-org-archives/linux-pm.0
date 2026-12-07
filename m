Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665927;
	b=pMvtk+fCv79bfHmprdqvv7GuwllhtJ3L/3IYiUO9Nr9FVswpXwiQxtM7SDYGSyebe9/Y
	 roNnrhusfq9WEM64ceZnxEZBCrCuIAB++Nl9HSxio2S+AavdmNrMlP81R57BEPh3RafmZ
	 XbSvu6KNToDTW0I2uMwn/p+096VIdMybYCB8CN9dSJHGsqqkmvE2HxOWAvBsf4veByg4T
	 vZm9lEGj0V+47IGnbCdphkhNzbgJC1hNg9Bz9hEChI1mOr1K00uijLHEdVuYmbteN4CO9
	 ZTddV52LxvhJa1GGbF8CaZJt2Z/flUD5xoT65RqRIxwYWc4UNVcE5Y4LBQ++IeCAX7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fH7sQWJOSu9tOC/OkFPmjVHDbmuNHhim/ut1/uPW0Fw=;
	b=B1nVME2zMnxZpk/pa/cDxdBmjIT7JMMCqYlxLp9/meJ9Z9Vixi4CQHlfUbgnF8S56ai8
	 2URjpt8dnPHbwvVJHfS+8WUqPQd2XRyeNw1BnnZdv0R4Qqbr4dHhuvfNmLnG6Lficb0Rd
	 dgLoHw/0kIXoMM4iRF4pf+7YbPcUUwk8w9Lr9JICaOIvjUwHQZV5PRKMPj9ltK2YV1a5J
	 EwoOd9oURxjmtyHDP0AqI8rXLfeRBKCZpcTS7i2o0mkkcBu1gvNigtjuuMTDhGR59iavo
	 syLrWCxw7hLUkaTkBWHxtcaf6IoGyBXL1633pP40MCspP97wxYOmlu4L5w+7GSfnsSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q8XkY3G1;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D0D606A31D
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 17:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0D0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q8XkY3G1
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71af0656bedso2022074eaf.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 09:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796665926; x=1797270726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fH7sQWJOSu9tOC/OkFPmjVHDbmuNHhim/ut1/uPW0Fw=;
        b=Q8XkY3G1HqtdXsWjKhyHZ9JGGMLxQPaOOWfbj23Muv6ZhV9A558N6Dq2zsMztlbfzK
         OlsSGYtbGBpWRWZGLXB688xlHpzBH6nIGPXaoQy8DM9hwF7peZDF0c5eqzYzY5TChjIV
         DcRJAfIVwvs3jadBJXGpBr2V/6UPmHhKgP2fDGAo4ONNvWThNfdG2RX79fA8Fxk5Y+cZ
         UwigLND5E3wl3G4g6i8cUb8mg6V89eEJ8yfoH5Ns2NzCiV+pOyROOJ0iZD8oCRqdOXJm
         aQ+Sv9tHO0su9QbCQtfZGe1A2GsP70mIHXpEHIDo5dUT8WxkTvEYN93l9P9me5aGo1+a
         xY+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665926; x=1797270726;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fH7sQWJOSu9tOC/OkFPmjVHDbmuNHhim/ut1/uPW0Fw=;
        b=AAR+t66PJ89fcpVFu5zbIVv2ngA1LDeHizl7h+iDN0PuUfALjxWWrnwXQpZWIk4Ifd
         TyYxHnM9T3IiwCbprbIHzQ7WmM2qowtX0J7tF2WqV1YtckTUKJBF5By6mp2vuY03cujC
         kRVWYMX+WhqOkkZvMPzmgJliwpAVWcUZ8pu8E4cZz1emBpkFTDzzaWBPxy2LEk0Abgkm
         J6weP++l6Kji/GKDJklDg01O+xLpJ4N7RZolrsVZL1KcF+L6rsAxCvMz25Ut95WCe+x6
         jItNmOke3oxI1qnaW0A/XwV4YWNeIRFTWiqEQu3eHzyG02LTdax7XkqhkhJlCTB7pcj5
         RRUQ==
X-Forwarded-Encrypted: i=1; AL+hErE9uFc3DLl7Xg7ANiVzPxpZZHdtavsRRXf7P9hZ+ITAf32XxzPRzEtYyhuz4ZQsfx/e49nQMZh+KA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ifs9YyX4JQVianjkgT1MoKA4zZs4C0sH3p2v/vNk7xw+ImvhR
	D3IJDYU8eDHoybudG43lJ18vsQm3QS5RO3E3tB4VoNTG4jDDLPnVmgv7
X-Gm-Gg: AZFdTZf4o7RxgTEDH0yhJ1kpcuZWw6W5CSxAJyztRutJFHH0OE2fFrP6E5ycYO1AgkW
	JQX2cao2ehRnAEnKWLz0cdr9+N+Oq44Wh+LMA0VTW07XtCx3RyT/xsCk1M4sXDgWo7eDNqDGE6X
	gRdBSKk/oGaTITqxSwK0HBk7K6ZMfu3/Ft6nqAMiXb+7TIi/iR3yN980yISk2VdfWhPPGMlVzKd
	huLNHKmSV8DXOBYWMq2YA2v7EWOQy9EeJwDRVgWcxHxxUFgWriIiqSsBiOHNIavKwNhZJT9yvoi
	QIUtsKPOaD0i6C3xihMMda/LBiY2Q/NSYQTL8uedf8Enda1clfSIy2EX4n1al0XHk/Eovxi7uXT
	FXb8ErAJ3NHfT+kDWybe8SPSYRbN4gl5sWHMagt/iGnE5cWWG1bk+shYyEhDetAeguy593gtBo6
	eQ/HuM1ZiBnyPq4NyQaQk081zgeaFMavntwBuXOo3JCfKBvk1Ma3nfpYvASZlInYttJHqXMN03L
	lEq3zGVdEH6guYmFa4EIbD6hVqr/lnFpwKn5KH8y5Gay8+R0m2d6JfwrCah6OZzQDcLcK35vRWG
	Qk2m4gA8G3VD0cBTUkd4UfDfO0N5Rg==
X-Received: by 2002:a05:6820:f001:b0:71a:ecfc:4434 with SMTP id 006d021491bc7-71bf207e470mr8507831eaf.61.1796665925666;
        Mon, 07 Dec 2026 09:52:05 -0800 (PST)
Received: from neuromancer ([75.28.21.198])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11215911a34.18.2026.12.07.09.52.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:52:05 -0800 (PST)
From: Chris Morgan <macroalpha82@gmail.com>
To: linux-rockchip@lists.infradead.org
Cc: devicetree@vger.kernel.org,
	shawn.lin@rock-chips.com,
	linux-pm@vger.kernel.org,
	heiko@sntech.de,
	conor+dt@kernel.org,
	krzk+dt@kernel.org,
	robh@kernel.org,
	sre@kernel.org,
	t.schramm@manjaro.org,
	xsf@rock-chips.com,
	Chris Morgan <macromorgan@hotmail.com>
Subject: [PATCH V6 0/3] Add Cellwise CW2217
Date: Mon,  7 Dec 2026 11:51:59 -0600
Message-ID: <20261207175202.3423121-1-macroalpha82@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Chris Morgan <macromorgan@hotmail.com>

Add the Cellwise CW2217 battery gauge driver. This driver is based on
the sources used for Rockchip's Board Support package [1] but has
been updated to use the regmap API and devm helpers.

[1] https://github.com/rockchip-linux/kernel/blob/develop-6.12/drivers/power/supply/cw221x_battery.c

Changes Since V5:
 - Added myself underneath the original author in the header.
 - Removed cw2217_get_chip_id() since it only really contains
   one specific function.
 - Corrected M to m for the abbreviation because we're dealing with
   milliohms not megaohms.
 - Replaced i2c_set_clientdata() and i2c_get_clientdata() with dev_set
   versions.

Changes Since V4:
 - Updated bindings to set 64 as the minItems and 80 as the maxItems
   for all battery profiles. 64 remains the min and max for the cw2015
   series and 80 remains the min and max for the others.
 - Renived the status okay line from the vita-pro device tree for the
   battery monitor since it is implied.

Changes Since V3:
 - Two more small fixes requested by Sashiko, one trivial fix for the
   to not always write CW2217_CONFIG_RESTART for the cw2217_active
   method and a small fix for the regmap writeable/volatile ranges.

Changes Since V2:
 - Fixed more bugs pointed out by Sashiko.
 - Corrected an integer overflow condition when measuring current.
 - Corrected logic for when we don't have a user specified battery
   profile.
 - Added power supply changed logic in the worker.
 - Updated the Kconfig text to note support for the cw2215 and cw2218.
 - Added a check to ensure polling interval cannot be below 250ms.

Changes Since V1:
 - Added a default value for the shunt resistor in the binding
   documentation, and updated the commit description to note that the
   min and max for the battery profile is now per-compatible string.
 - Fixed bugs pointed out by Sashiko bot, and corrected units for
   temp and shunt resistor values.
 - Corrected include pointed out by kernel test robot.
 - Noted in the commit message the patch is based on original work by
   Xu Shengfei at Rockchip. I did not list him as co-developed or
   signed-off since I did not have his permission (yet) to do so,
   but I have his authorship included in the file itself.

Chris Morgan (3):
  dt-bindings: power: cw2015: add cw2215, cw2217, and cw2218
  power: supply: cw2217: Add support for Cellwise cw2217
  arm64: dts: rockchip: Add Battery Gauge to Anbernic Vita-Pro

 .../bindings/power/supply/cw2015_battery.yaml |  41 +-
 .../rockchip/rk3576-anbernic-rg-vita-pro.dts  |  20 +-
 drivers/power/supply/Kconfig                  |  11 +
 drivers/power/supply/Makefile                 |   1 +
 drivers/power/supply/cw2217_battery.c         | 863 ++++++++++++++++++
 5 files changed, 930 insertions(+), 6 deletions(-)
 create mode 100644 drivers/power/supply/cw2217_battery.c

-- 
2.53.0

