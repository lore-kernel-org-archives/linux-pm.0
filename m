Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980049;
	b=YrS0XI5+PMlfNZADqZNenauX6afGbYt5yLbSbCylGCkcYTXznHky3XXYmss482giH+tz
	 j3zNnRkSpkj+BhJ2OvYTKh7e7t73S0P38SBr72vi86oMcv5NxKtOoSQ+oUZzl7K7wIrSM
	 icl0kcuZ69QBXc7OPOgDN2SN13NcqD87HxpX0qcYhhWpWf8dXCEXTVbOa1CWnPACgPq6d
	 /kINMb/wEsqF1iCxjvdN6S/UgFSdZ4NyTubZOrSQXvpWXIWjC3a0So3940UgUMhzg2Zrt
	 rV7XACY+5CxPZBA3qzmW8+owXcDRyNzaC16QkPO0ragG8f4cpkHx/KJOapEc0jF5PRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980049;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ggUGmzZoGLNaFPHzz8KBLd+BjnahBF5mngW2JN7jsxQ=;
	b=p5euBMjpqQ3YeV3EW6ThwAiOUJ7LFSYBntlKfiFkieq9KfPU74NXoMpb+WFn1B2yYSVJ
	 ygL4bgd+EHBUEi8jUDJ9TkbUxci5xqWH6Nw8ecWw0m2QFwysnFFrlKQDY3fDHjSBF7jPi
	 xpPoxCUyRrCMP+CzkE3FkUVemzxYB6Jb6nQeu1Nl9Jl2+klB4Kl2d7cF7XN3D0Qd6ZQDi
	 0T3ER6Gz/Wt//hRRyX8FhLd3Vv0GTgrq4yzFbTpgRi9IuplHwf83LlEKNAzdsmTxRj1ud
	 /7rd1Agx5Bv1BlIE3wW/uUfnkqQAUpo6sI5PXQalB8g1bPDUJuqjboRP0NipWAZoR4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwN3b9+8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E10606A31A;
	Fri, 11 Dec 2026 09:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwN3b9+8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC8851F0093B;
	Fri, 11 Dec 2026 09:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796980049;
	bh=ggUGmzZoGLNaFPHzz8KBLd+BjnahBF5mngW2JN7jsxQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YwN3b9+8DWtkHwNLpXOxk3nfCmHXXqOPLjntXh+PoYEBuCfLcv5e14Y8+q246XvOh
	 CsPcvZeKIUwr/Solk6BU+z2+OAUR59TVmCqdgOcFAAoPpzSZ2Wbul2geJl04F3DrLd
	 /BVbxhsWmcQAFWz0U6G1MFG7emj6elct0IMmqqaVZT5LrsV17+OIpPnCTzJPXAQlTi
	 lQcjB/lXWDtuaONxnBBQj8oC1PMkd4A5lPd8efi8dBvAriOT7Xy1th1AKr3fV8KbUz
	 dOfGEAVM6mOkbVJs7wFJKur5bP5E6WHSVmN5LJYt1WchEww+/NtV5PAU3dBdWblVMM
	 n+V9AI7d1GzwA==
Date: Fri, 11 Dec 2026 09:07:22 +0000
From: Lee Jones <lee@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?iso-8859-1?Q?Rafal_Milecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, Ulf Hansson <ulfh@kernel.org>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>, mfd@lists.linux.dev,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org, linux-hwmon@vger.kernel.org,
	linux-pm@vger.kernel.org, Brian Masney <masneyb@kernel.org>
Subject: [GIT PULL] Immutable branch between MFD, Clk, HWMON, PM Domain and
 Reset due for the v7.5 merge window
Message-ID: <20261211090722.GH49569@kernel.org>
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>

Enjoy!

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/lee/mfd.git ib-mfd-clk-hwmon-pmdomain-reset-v7.5

for you to fetch changes up to dfd4a7553060162cdc220ef82fad72e2b3133abe:

  hwmon: Add Broadcom PMB PVTMON monitoring (2026-12-11 09:04:06 +0000)

----------------------------------------------------------------
Immutable branch between MFD, Clk, HWMON, PM Domain and Reset due for the v7.5 merge window
-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEdrbJNaO+IJqU8IdIUa+KL4f8d2EFAmsbvSAACgkQUa+KL4f8
d2FOXQ/8CJhtdiYI+2nkez5ldqpKgtHXpcm1EVkFVj/meZRjxkv7GxHkog3yVzyD
nd9mro18Ex0ZFeeSLF9J9nOORwxuAyq2DcHMJ6oou32S5ZB8QId3HUDkY4fx5dji
Lz9I28HnB/iYz3z0c7La6/p3a12RCeyzh3zZpd0KQaxk1/W5tz7rL3YW68L2zKh5
l19227qB8oAbTHwWx65dyDsaFNZy/xO8y8C5/uRiQ+Hcy0FqEbsZN8VtszuCIuPZ
XzgtEo556A1ld/Gq5OQ8VFLflWzo9M6kIbAoPIniLlv5T70WoGFUlLpCM0a7qD0y
IbEZJaGLZCqfveB00O7SB/4uMcVhZ2V5JaRamDVBDrZVY1DUjpvDAZZgM+TKg02D
J2JeiDyc/4kKew9zCyH7yFVTuPUra7n4BCrpmY00AiU5dk4i1rjBhbBBzKnUnuwD
Mr6I83KOlQO665IXGSaetu+1+mQyekxmVSZbjnPI0K2KFDqAERbY2SD16JF8pMzA
WMKTgTI3hTY8CL7jRegPvwLgIa8dB5Hn1hhpaZhQH5Q1YCcqC7vnIbALspb8a1EE
Kl34ujuBx5h3pa8fLN+qzyqqjOpOAyL06Spjn5OzQKvv6JWRMX/PedyiRfrzpzfJ
c9oSr7whuh01R4OHEWTbQF1UoEpttNNxmhz49gVmAGpjlR3HI+c=
=z4AM
-----END PGP SIGNATURE-----

----------------------------------------------------------------
Linus Walleij (6):
      dt-bindings: mfd: Describe the BCM6846 PMC complex
      mfd: bcmbca-pmb: Add a shared BCMBCA PMC3 PMB transport
      pmdomain: bcm: Add BCMBCA PMB power domains
      reset: Add BCMBCA block resets through the PMB
      clk: bcm: Add BCMBCA PMB clocks
      hwmon: Add Broadcom PMB PVTMON monitoring

 .../devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml  | 238 +++++++++++++
 Documentation/hwmon/bcm_pmb_pvtmon.rst             |  53 +++
 Documentation/hwmon/index.rst                      |   1 +
 MAINTAINERS                                        |  15 +
 drivers/clk/bcm/Kconfig                            |  11 +
 drivers/clk/bcm/Makefile                           |   1 +
 drivers/clk/bcm/clk-bcmbca-pmb.c                   | 382 +++++++++++++++++++++
 drivers/hwmon/Kconfig                              |  18 +
 drivers/hwmon/Makefile                             |   1 +
 drivers/hwmon/bcm_pmb_pvtmon.c                     | 231 +++++++++++++
 drivers/mfd/Kconfig                                |  12 +
 drivers/mfd/Makefile                               |   1 +
 drivers/mfd/bcmbca_pmc3_pmb.c                      | 291 ++++++++++++++++
 drivers/pmdomain/bcm/Kconfig                       |  10 +
 drivers/pmdomain/bcm/Makefile                      |   1 +
 drivers/pmdomain/bcm/bcmbca-pmb.c                  | 279 +++++++++++++++
 drivers/reset/Kconfig                              |  13 +
 drivers/reset/Makefile                             |   1 +
 drivers/reset/reset-bcmbca-pmb.c                   | 227 ++++++++++++
 include/dt-bindings/clock/brcm,bcm6846-pmb.h       |  42 +++
 include/dt-bindings/power/brcm,bcm6846-pmb.h       |  12 +
 include/dt-bindings/reset/brcm,bcm6846-pmb.h       |  11 +
 include/linux/mfd/bcmbca-pmb.h                     |  11 +
 23 files changed, 1862 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml
 create mode 100644 Documentation/hwmon/bcm_pmb_pvtmon.rst
 create mode 100644 drivers/clk/bcm/clk-bcmbca-pmb.c
 create mode 100644 drivers/hwmon/bcm_pmb_pvtmon.c
 create mode 100644 drivers/mfd/bcmbca_pmc3_pmb.c
 create mode 100644 drivers/pmdomain/bcm/bcmbca-pmb.c
 create mode 100644 drivers/reset/reset-bcmbca-pmb.c
 create mode 100644 include/dt-bindings/clock/brcm,bcm6846-pmb.h
 create mode 100644 include/dt-bindings/power/brcm,bcm6846-pmb.h
 create mode 100644 include/dt-bindings/reset/brcm,bcm6846-pmb.h
 create mode 100644 include/linux/mfd/bcmbca-pmb.h

-- 
Lee Jones
