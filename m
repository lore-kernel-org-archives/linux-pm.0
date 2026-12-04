Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394208;
	b=Fjs4qByabFs7y4ehiZ4Nf8ZFzafM6eXsGFhUw6hHUY0h99onExGJUUb/fJROyy5OfP6d
	 pM9rHTO3N8LVLiomwDio2chKrwksEHDqD34xO1xzmWlkLOD9T8NIR9W+k0zO7rq/+jAVd
	 Dg0Cw1uGHBQqd6a35UrysQfJStsLWUdw29aH5KbdSuf7Fp4qVvYp6S7FEizaJV2Do038H
	 OpN+HQicO6esEYXo6aJjocJn5uS+cQYgxC9WUTC9rUmp0gyL8z2J9gJ0hUb9Aa4+BYWLJ
	 L91KeyCNhC25HzfGq2nP3wqXhXd7ShyEpjJ082f2ePmOhs6aByog/AKPTIVX1SyPLhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kW0CCa2N8r1womBNpVEzxGc8jEcZJARh8+J1RKwkTbE=;
	b=BllkmLfIUA6OPw+OeBUp+IiybSocWzbQNBfT3A40yQRhc/S0VJBysjpKctC1bB8Eby7O
	 0tqGXIyFBn36XtXU3pz+8MVri65/Gvxgx2+HNuVbqzlJDSIOE7mQs40XSxGRgxivx0m8D
	 QhhoRWhDgqW8LGIHxQnd8af5ld9mDwwEkixBhmbW1PDj9Fi/AK4xsNM7mn1oVmsQMQxbr
	 k9NzlNfvj34+rhiC4CfmGyYmcNxc5K3pAh6cuDhyLEqPHBf0vFW2b0vJ+yz3UhReN57Mo
	 hirHlwVA09lSc8Yhq+guPnTiUWSEIi5XQR5HBZ5g3SOKZaxlJ6WP2K2hK/Xb+sw+fgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojQMih4H;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C7A2606A32D
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 14:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C7A2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ojQMih4H
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so640883a91.3
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 06:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394207; x=1796999007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kW0CCa2N8r1womBNpVEzxGc8jEcZJARh8+J1RKwkTbE=;
        b=ojQMih4HLEVptcEFvvxkW8GhRwOMIHFHeceuMw5yGJbQX4qF9zRE8vWO8d8gE5V6d8
         1GGW6iUh4ULdp6HibYYwcwli8oyJXV9nNJk81bDM2wpIa7qEn/aoop/jup/dvJ3iQyJP
         ZmxOXey7g9BOaI8sZJAlodUj6DD1407DUuATu73x3epUqVCmv5WF0Lhpcad0pGkvL/7N
         X4jedUfI+xAzdBYxya40nXCNpqD1ZV9AI5SO66KM7BnjzsElrVl6XfrH0mD7qEnwfBPf
         VCEX3oKIF+pQE3yio1mUcjwWchTbw8kaVKFv2RSTD0vOhQ+adkRrK3JFpX7eqcmbC26m
         zreg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394207; x=1796999007;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kW0CCa2N8r1womBNpVEzxGc8jEcZJARh8+J1RKwkTbE=;
        b=WHeAWRGpHZnmm/k2/vLOViZFvqjSL+kykSV3eKcmT3ELFLH00LViNTqlTU6aNMFcOH
         nfBFVx53KgULZFdthxVNZUbV3Xf7gKemr7uZi715/8gtTDFfoZS0d9mU4JBlIFN1cRkU
         Jv+o90XFj72W2ySVtqhn0cIEZBuGYuM2yoOfbFQoVEUt2jAkc8XcvtXS/5xVwyWH71CU
         GzEWbDPkswEo1JLSpe1F0Y/gvcnKHyayW2yANbX3212SPPfVqlO+2BoEZwW52aQpP2rc
         vlv1i3Yvrtr+9TYgPfxipbpbMhwT7COlmcLcZj4vkCFe+/dIHIz2PLDBzILQHrA89xJ1
         hJVA==
X-Forwarded-Encrypted: i=1; AL+hErFcRmHeinglDuzTkhj9I8rSQJeKp0Rx3BK4AmF9uhgI4ag/aCngPs2eq2cKcDNPbEP2Rxj/ipL9LA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFWXTGTzQ8aQ0kC/ybweqXeFxcs6gmiVzmILsokU9eQLKe2gTWA
	ABHVgnP4GQ3ok/IQ+gI14gCFdpYZ1Bv+TApPTXjx3D8O1MgoqomdoeU2
X-Gm-Gg: AZFdTZchePsGIEybDxXOnLyQExerLwF1uyeoEzGfj157yCZ5wM9NeFsp4Frw6+YSuND
	K0Oev8E+8svl4ihlEYtb4gK+4r3FJif0VTy5Ag4fFZYRwAWf1QEWlSm/WcdapUOet+wtQOzweGl
	0EVuvGrdSZ4Lj8rmKzsj3K8vh9BEMP/AOwa+OD3E/Iehpj+ZE193Q+r9jcRriWc9Hurjw9uO3Qy
	4zErqIO4rMIDBH+nNS8jQcwA+kNtWrgjJ5F8lC4WJgb6UVwFVKBYSFL3JKdOzHe863jhoBtd8w8
	PSnIr6CdniwkaMWUEyxRLHVKbfwYS+qPHu1UhTzjhDHZykOvfTxR4pZpqyPMdbmsNfZVLktXxGz
	ImsI7Ddmvq6k26zZRWE6Exo31eYDog1TydIgtWBgbEDYm5BxAX9rJi/jgSOPa9SomBxXjM9eHLe
	hIT4tZa88Q5YU5xjJPvynQTs+fMOaVhmG2WJnstqYWBm0ghL132F2FEJBOMflBeKbGmli4HIGlY
	ILhnTQjeJD8PMAFSeizFJrVoU15uIgEm8z7iwWcZPOi0WcTYoKRB+1v7oeh4EOhnkC6Hih4OR0V
	bBeIx8nEPKIEVG+kQ9Eo4h0sex+v94Az
X-Received: by 2002:a17:90b:2b8f:b0:3b5:67cd:80a7 with SMTP id 98e67ed59e1d1-3b5e0653b5fmr1771805a91.17.1796394207101;
        Fri, 04 Dec 2026 06:23:27 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfeb6e33sm1698969a91.3.2026.12.04.06.23.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:23:26 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	me@ziyao.cc,
	linux.amoon@gmail.com,
	shuwei.wu@mailbox.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	ipedrosa@redhat.com,
	aurelien@aurel32.net,
	srini@kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT K3
Date: Fri,  4 Dec 2026 22:23:09 +0800
Message-ID: <20261204142313.137015-1-duge1256@gmail.com>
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

This series adds polling temperature monitoring for the SpacemiT K3 SoC.
It exposes seven on-die sensors for the SoC, VPU, GPU and four CPU
clusters through the thermal and hwmon interfaces. It does not add
thermal trips, cooling maps or interrupt-driven updates.

This series depends on the K3 eFuse v4 series [1], which provides the
NVMEM driver and the primary and backup voltage reference calibration
cells.

Tested on a SpacemiT K3 COM260 Kit after a cold boot. All seven channels
reported temperatures through both the thermal and hwmon interfaces.
The test kernel also included the separate SoC information patches,
which are not required by this series.

TSEN CFG bits 25/26 still need clarification. After enabling the sensors,
the downstream driver [2] sets both bits, reads back CFG, clears both
bits and reads it back again. This RFC leaves those bits unchanged.
I have asked SpacemiT what these bits control, whether this sequence is
required, and whether there are any timing or readback requirements.
I am waiting for their reply.

Feedback on the initialization sequence and testing on other K3 boards,
including the Pico-ITX, would be welcome.

[1] https://lore.kernel.org/all/20261129144250.3212056-1-duge1256@gmail.com/
[2] https://github.com/spacemit-com/linux-6.18/blob/k3-br-v1.0.y/drivers/thermal/k3-thermal.c#L242-L251

Jiayu Du (3):
  dt-bindings: thermal: Add SpacemiT K3 temperature sensor
  thermal/drivers/spacemit/k3: Add temperature sensor support
  riscv: dts: spacemit: Describe K3 temperature monitoring

 .../bindings/thermal/spacemit,k3-tsensor.yaml |  82 +++++++
 MAINTAINERS                                   |   6 +
 arch/riscv/boot/dts/spacemit/k3.dtsi          |  51 ++++
 drivers/thermal/spacemit/Kconfig              |  11 +
 drivers/thermal/spacemit/Makefile             |   1 +
 drivers/thermal/spacemit/k3_tsensor.c         | 224 ++++++++++++++++++
 6 files changed, 375 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
 create mode 100644 drivers/thermal/spacemit/k3_tsensor.c


base-commit: d6bcfc94eb4da6e089c5473970cd96727292fd97
prerequisite-patch-id: 46efc135593cf02c0fe0e4ecee64414c6a0bf4ae
prerequisite-patch-id: 90781adce6b9f5e27c5460e3e49b0fa28455fcd9
prerequisite-patch-id: 54588ceef7a5671170d430e464d41ea2cb1cca01
-- 
2.43.0

