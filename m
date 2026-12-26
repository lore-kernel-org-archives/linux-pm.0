Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285771;
	b=hjZX+ofoDuBPr8Nso29ahSIDEIHLJdSQ4+ZWllEbf0C0Nwi53P6A5RXKUez3gQINs266
	 eex0k6YwMGNihdd53hI6fYPcs8IFRcR4lt+sqGzU/Fe+5JS+a2IfuNIFMCDv5Mp93SFgD
	 wL6Zb6SZAimCVcS5ZFj9kv6/D5ToejyZHeeYy+zReYU8jA2H716M9xr8Njh4rn/kHV/Q8
	 QqPCdrqkz8aCzpAdCgVjr3l+xKyb9obeikn2AsGkwjyTnp8NTkRNhyAcc49K73DCN4XaQ
	 Erx5mdq0L29ux+u90y+b3+b9JOdNz0DaUWa641urLeBpSvKXOvW/Dwfb3JKl5rCc3jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285771;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=84z6XK3vSdj3O1OYRGmAQ8HpeSvjvSi30YMUdjFWPL8=;
	b=4KycocS/30qoRMV5flJq7ZdKHaCx8gbHViDGJB+oRwjImpc88/x7n9qhRUEV+BGYy9oG
	 rrZHRqG76Vznd+kY56Z9/QOmr0KMg/p2k7hF/jUbsaOPhk4RsZLfXwVwCRLExtcSjrEb/
	 HE1B9HesLCcFWupzPOIoN8WWhAtNzXPLQp3YXqUW9gAvio6kaEVGQdyu1oH0JQtxBvu3e
	 RrSMV5ojD2BygpOlF8z8HZA3CfnmTHGlICh3+doP9B6s1lxDIcHG4M0u/hUW1ZRD7KsRr
	 HYkkJbzj/O7/DBWC5WRU1q0w6xF8Hv4mQ98OqNnp/Wr3VeR3REuR5KoGMDVV8yoCUUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JiakMq+0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6843C606A32D;
	Sat, 26 Dec 2026 11:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JiakMq+0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285771;
	b=cNH9ez1/Dg1g6HSENDpW6U5X7aFaXdr5avpY02uRHoNqz3pbzhA/Xa/GD1eflC9Ei447
	 1I51iU/UgDJnXzydPQrWYCWq6EzL4Z8WlvQGrMUWya6fsWiD3r/kFtv5IA3FhIjsQ/ISL
	 nkZ/7b2Wqe5y+VPHpgiKKhN/zc4Z3yS8ZUOzh7oaT1Zmv8uk4imTZPBeCPmjr6eV/EYVg
	 GVC1OUQuKTOTJOEjReFZjKNMzDPpd1nTnbcrDucuwiRoeMzSVyv9pclcbyp9NgqMW6d6O
	 tyef/8qUmZENjOZTS/ucnrn8XiCH7XmoU4MkNVHrxwR4n2LyUvE1qg0+kyKAP/NGxeA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285771;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=84z6XK3vSdj3O1OYRGmAQ8HpeSvjvSi30YMUdjFWPL8=;
	b=UiOG3PxyaiMk82Ugcj/SbC8415RagI54Izl3JfAeflCHLOS4GPjXt2LLmglmglRW8gmo
	 6xGK4EwnzaT/xmtQ6sKSqezT8+payQdCLuwGz0tzsD9Vc+h1mF+20mw1obW2h2xsmHSIH
	 0xywKz+Hmu1L6c0w2HdguFFQ+F7Upc+F0ahKKGAAs+ZL+DeQ8evarkBQY5XW7+ts2ic51
	 kXS+gUAJM4qf2ZxpW2y7Dng0Ji1Sl8gsfywUvmxHXW+jl5/OW8N7wVnKDwLt2MDamoxqZ
	 fwXHGx5MFzFkqmWrrkBBsdeQ3JWpASSU0A1R6BKekcW8fGcaky0dB+YVb0Xv8aRGokw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8B9831F000DB;
	Sat, 26 Dec 2026 11:49:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285771;
	bh=84z6XK3vSdj3O1OYRGmAQ8HpeSvjvSi30YMUdjFWPL8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=JiakMq+009Q0YHk+iG5wweSHiDbXP+qsiuuTYtLJvmKuOM/NTSW2wNTm0F/qo4ajr
	 Taa5yfdtMC7C6+bhdDOzMdJG9lVJvwD/pUtbOSH81alAsuCRBzL6+ebtz+anVEOyhq
	 ClhLQbZ3iFSCHmuKHZq/CaK0JgRXA+BuYcQ+MBGrPkkvIlU1LnpW0MBR6RTjmrjrBp
	 2uIfJxsu0VIF/1peQ4/nMgsR4h760VQ1n9V1hf81z/BBsuaCKYVyaTpwhxyySDTE85
	 wYTLyJSrqO6qYSESBkdZIykI0TMVtAh4beEg37t7rjQPmloQR41JLb4fD8shnCjkpk
	 3LynIvqfAcBXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 18C1C57C46;
	Sat, 26 Dec 2026 11:49:30 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v4 0/5] power: supply: Add Maxim MAX77843 wired charger
 support
Date: Sat, 26 Dec 2026 11:49:28 +0000
Message-Id: <20261226-power-supply-max77843-charger-v4-0-3ed918e7fe64@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XPTU7DMBAF4KtEXmPkv8SmK+6BWIztSWrUNKmdh
 FZV7s40ZVGxAZbPevrm+coK5oSF7aory7ikkoYjBfNUsbCHY4c8RcpMCdVIpQQfh0/MvMzjeLj
 wHs7WOqM5dXNH7w4kBglQeycZGWPGNp03/+39nsvsPzBMN/S7kfE00+HpXmMeCvIw9H2adpUIy
 geL1rYODC2oYxNBWxDGUWrRxmg8KsNu+j6VaciX7TOL3LA/7l4kF7x50QSGxtROv3Y9pMMzzdj
 kRf1LU6RFZwC1E02A+FPTj5r8TdOkoTfgbASQUj1q67p+AUlZAHzEAQAA
X-Change-ID: 20261220-power-supply-max77843-charger-8a1ec1aa5b81
To: lee@kernel.org, sre@kernel.org, krzk@kernel.org, cw00.choi@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, mfd@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285768; l=2984;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=62YodJu4T6H2OWfnqHpdM9I9JdczA01u9py04Qr8aGE=;
 b=+SIh+afPQPTjedVMB5PO7x3qn4nNLysoD6iwxmRkblYV3XPIemyGoAvfV0/w0p5sZ7fSGmyyx
 Chk0pr9uAhOBA3jdNQ1myA2KIA2UmVRl8Rp8+rgFhjry85511W2zNbL
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

First fix MUIC and MFD teardown on adapter removal and preserve the
OTG limit when programming the charger regulator. These fixes can be
applied independently of the new driver. The MUIC cleanup should
precede enabling MFD child removal.

The last two patches use the existing platform cells without a new
DT binding and add read-only status polling every five seconds while
awake, with an immediate refresh after resume. Boards loading the
driver will see the new power supply.

Changes in v4
- Fix child and work lifetimes and preserve the OTG current limit.
- Serialize MUIC IRQ flags with a dedicated spinlock so the shared
  threaded IRQ does not block on worker I2C or extcon notifiers.
- Avoid duplicate charger init error logging in max77843_probe().
- Drop both unsupported firmware lookups and clarify MFD matching.
- Align top-off and high-temperature foldback reporting with the
  in-tree MAX77693 driver and refresh state immediately on resume.
- Compare the fields used by the charger, including both programmed
  currents. Cover the new file in the Maxim PMIC MAINTAINERS entry.
- Link to v3: https://lore.kernel.org/r/20261221-power-supply-max77843-charger-v3-0-eb4a87daa112@gmail.com

Changes in v3
- Drop the proposed DT child. Match the charger by platform name,
  use the parent firmware node and provide a platform module alias.
- Remove the redundant OF and device table includes.
- Link to v2: https://lore.kernel.org/r/20261220-power-supply-max77843-charger-v2-0-d84ae3806cad@gmail.com

Changes in v2
- Ignore self-supplied VBUS in OTG mode.
- Poll the OTG state as well as the input and battery status registers
  and discard incomplete samples on read failure.
- Link to v1: https://lore.kernel.org/r/20261220-power-supply-max77843-charger-v1-0-693fe7c64583@gmail.com

OpenAI Codex (GPT-6) assisted with development, commit messages and
local tests. Sashiko assisted with review. No hardware testing yet.

---
Jiang Tianyou (5):
      extcon: max77843: Drain MUIC work before releasing the IRQ domain
      mfd: max77843: Remove children before releasing the charger regmap
      regulator: max77693: Preserve the MAX77843 OTG current limit
      mfd: max77843: Match the charger and fuel gauge by platform name
      power: supply: max77843: Report wired charger state

 MAINTAINERS                             |   1 +
 drivers/extcon/extcon-max77843.c        | 170 ++++++------
 drivers/mfd/max77843.c                  |  69 ++---
 drivers/power/supply/Kconfig            |  11 +
 drivers/power/supply/Makefile           |   1 +
 drivers/power/supply/max77843-charger.c | 462 ++++++++++++++++++++++++++++++++
 drivers/regulator/max77693-regulator.c  |  11 +-
 7 files changed, 597 insertions(+), 128 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-power-supply-max77843-charger-8a1ec1aa5b81

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


