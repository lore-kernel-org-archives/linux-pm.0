Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.142.111.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018546;
	b=ttTgMy0gn5fVHj4B33z0B9jkoeV/T/FuZtKbU38g0nX95WvVm8bgTwz+gGU9NubcE22v
	 vvt2fH6fXaPA++DwatfvgKVX+YHyObyiD07gCycSOZGKuEPaygJfhhFbSmXEs1E85leul
	 UQoUFBYHVtkemjI19a+pRDls1LrQ1sFfHEBYv5aoHzIWOMxibRE7jo/qj3z2b8PtxIyUH
	 RtcKOk5/RdKbbjkfotjuRzX62aKKcNtjvJ084YS+jiX6cBTpqvHG0ponpjp1hG5CwopMq
	 rIqfyTK67jVaGaVKpSKnvpK3tlX2hwpUD4Garus4wf6Bk2pdtr/p5yOIYsiTpFYQhDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018546;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Sonic-CAuth:X-Sonic-ID:X-Spam-Flag:X-Sonic-Spam-Details;
	bh=liLWuKLenzXKXqoiFMPZTmhZagSFxi+gB7ZMDc0TfFw=;
	b=e3W+puN4W2N2bi+I6NmgtpWgcOG7diTgClagalsJ4FEGLjCvVtZ6cerpW8jV/PgfjHXD
	 tXcAjuiqQhgGWWXsquma9b2Mi1D/5AUuQUEGnMHsGuOSq7FgM7zmc/r8XTxJI5fgiF69B
	 MpeAANOP+QBPFB+D8mzLIRQUy0PbI6o3K6YYSNQLWSh5laLVb4b84emnbuNShF/hYNc93
	 ADnED/WqMvEwngGEswAElWZU4BWyJLWb5Bq5wxr/1D96AOLli+JZ3DyZwGsMptBr4O286
	 ArEf6vosdn2Iz4SPFW47mzXBdC7tPMEdvR+Bx7ldq48tv3cgLksftajqSKhmRS8pRgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=murgatroid.com;
	spf=pass smtp.mailfrom=murgatroid.com;
	arc=none smtp.remote-ip=64.142.111.50
Received: from d.mail.sonic.net (d.mail.sonic.net [64.142.111.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC7E606A31C;
	Mon, 30 Nov 2026 06:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BC7E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=murgatroid.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=murgatroid.com
Received: from fred.murgatroid.com ([70.134.61.105])
	(authenticated bits=0)
	by d.mail.sonic.net (8.16.1/8.16.1) with ESMTPSA id 6AU61sb5032693
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Sun, 29 Nov 2026 22:01:54 -0800
Received: from murgatroid.com (tare.dyn.murgatroid.com [10.0.1.21])
	by fred.murgatroid.com (Postfix) with SMTP id 08CC92A60349;
	Sun, 29 Nov 2026 22:01:54 -0800 (PST)
Received: (nullmailer pid 4049026 invoked by uid 1000);
	Mon, 30 Nov 2026 06:01:53 -0000
From: Christopher Hoover <ch@murgatroid.com>
To: Heiko Stuebner <heiko@sntech.de>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org,
        Christopher Hoover <ch@murgatroid.com>
Subject: [PATCH 0/4] Add RK3308 TSADC support
Date: Sun, 29 Nov 2026 22:01:43 -0800
Message-ID: <20261130060147.4048953-1-ch@murgatroid.com>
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
X-Sonic-CAuth: UmFuZG9tSVZCkqx0EHccRH7B7MYk1d1PvMeu3Q3Au5oIe6swhrGUYHkUtXkGhXFpmmrnjHOMjM+YVpABWoFqykWjVAa8cDMy7PpUv7RrA9M=
X-Sonic-ID: C;/tUKi4Ps8RGMoIDlbBew7g== M;4nMui4Ps8RGMoIDlbBew7g==
X-Spam-Flag: Unknown
X-Sonic-Spam-Details: not scanned (too big) by cerberusd

The RK3308 TSADC is not supported upstream: there is no compatible, no
driver data and no node in rk3308.dtsi.  It is an RK3328-style TSADC
with two channels (channel 0 logic, channel 1 CPU), as in the Rockchip
vendor kernel.

Patch 1 adds the compatible to the binding, patch 2 the driver data,
patch 3 the TSADC node (disabled) and thermal zones to rk3308.dtsi,
patch 4 enables the TSADC on the Radxa ROCK Pi S.  Patches 1 and 2 are
for the thermal tree, patches 3 and 4 for the Rockchip tree.

Tested on a Radxa ROCK Pi S V1.3 (RK3308) running 6.18 with patch 2 and
an equivalent TSADC node and critical trips in a board DTS: both
channels read, in daily use.  The passive trips and the cpu0 cooling
map were not exercised.  The RK3308B variant is not covered.

dt_binding_check (rockchip-thermal.yaml) and dtbs_check (rk3308-evb,
rk3308-rock-pi-s) report nothing for these changes; checkpatch --strict
is clean.

Christopher Hoover (4):
  dt-bindings: rockchip-thermal: Add RK3308 compatible
  thermal/drivers/rockchip: Support RK3308 SoC in the thermal driver
  arm64: dts: rockchip: Add TSADC and thermal zones to rk3308
  arm64: dts: rockchip: Enable the TSADC on rk3308-rock-pi-s

 .../bindings/thermal/rockchip-thermal.yaml    |  1 +
 .../boot/dts/rockchip/rk3308-rock-pi-s.dts    |  4 ++
 arch/arm64/boot/dts/rockchip/rk3308.dtsi      | 70 +++++++++++++++++++
 drivers/thermal/rockchip_thermal.c            | 26 +++++++
 4 files changed, 101 insertions(+)


base-commit: f4585067150b85e33f60876149a6e742928da75e
-- 
2.53.0

