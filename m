Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623780;
	b=rqlcX7FJKbvfeXyZhLiL0wi8KSaJUd4u3n2iswbZ5caelu7T09BJQNUv4BJKi4g3GUNR
	 FNiFSSFQf3olfHr+bPCuRpUd0FH1ATsyEcnSRCFd2UhxyY4dre56GghYMCBc+50qheoSp
	 MhYXEB+iUS87o3WAHqDk3eJJIA5/+e/UNUwZ3YIBcuJqcdcEJRsQ4jZLQOHePGNfJfsK3
	 CiH490t6sB01kmQttQgTNzPXiU+uuCXgUYYPj7UM9TqCwM+FalqRAnAn1a0baJY2PyKMZ
	 78KU0mmzkVkmG6vGCkAe6ZycSIxLyZA4R65MBH7y+e8TKmyWQQefYvVjIYEQC7xHeWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VDu7+oFfhJl68e0B+YWf4G+jS+83aE3Bs4uPJJvwKR4=;
	b=TRHBRIMmssUg7qNnoxDQe0Tt8H5jZ5UdlUqkeh/WE3b92S8XIFputbfNAb10Hx0jnTcv
	 8LzvBhs1nv9JF7O83Da+WdjfNJI4f/L9zgVZaXeg5jM0UN+CllA5znzony+Jnzr5De+/I
	 LGvwydvGIlN8+Sl8+VZVUgAy4pGOaLtpgCMe+NFFWF0W5wMKc4TmGjLbNCeADA++Se/Vk
	 CWygh9wD4OuNCL725n4Ufn8JtDbcIkVR9tX1CRowRplHJ1JL0g6+d707J014zxNVJ+1H2
	 92z9jugvmMN4DsNjHnrHTQCga3i+luLaHpgo90Gi30u7bQ4jH2KPbfhjq1STwwzs7EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=RUanGAAU;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CFA8606A333
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 19:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CFA8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=RUanGAAU
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a32576da88so1387959f8f.3
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797623777; x=1798228577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VDu7+oFfhJl68e0B+YWf4G+jS+83aE3Bs4uPJJvwKR4=;
        b=RUanGAAUEHNQZFcCdUkxKSqeoWfO6r4LS+Nf0E7pppOV5X8/Mt/UOr9zPIMagBvNvK
         kJm4YIKjwU2/bPm783PXCnCWzyN9NqF1CSIhBI29IN0995QyH0apEy/fMVcf6O6eVFjQ
         iY4CwFYu2YJFBdtZZssTNvNF2BjbF8jWHGY/I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623777; x=1798228577;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDu7+oFfhJl68e0B+YWf4G+jS+83aE3Bs4uPJJvwKR4=;
        b=Gr/px0qNbVLqxBnY7iahTuHTA5S5WrlZ4IRNjguPDpYuLZ3hrkD00YoopFEz+DRvM3
         dpzVd3vFXLyfEeu3xDzHed4O9LI8lLwwzMoND+pao4Vx4qwhnGOVLSzCCE7ajNF5ZS+V
         3oZMqOk/PWPkKha3U5fgp3iZn+jIJyoWcTURI3mg7TcuE5f/MajZofMX6SFTx7rowFfO
         H08eEB4JP7SduYLfDLXTE0+vffplElOoJDzSNkrFyuc92uNQbTOi5hlnoQvTPIDnTvxR
         XdfpeaKKlhwIjL5SGfO2Y7KA5P810BsZxEYDUGart/0i4m5x4dndu9crU+KMsIM9xxf6
         iedQ==
X-Forwarded-Encrypted: i=1; AL+hErES5WmjD4k0hAghNkgHgrWZYNDiiVljAbhBDrGmCmJjVURKyMZHgSuZRHIEW2uFcEU4FPmUItU1Sg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGWmU6vbuOhxgfrq0eiJaXqoJq2a0OrunZTHdzIH/oCqd0ictRa
	EXugWxAQyFAHGzrZNbA7D88+wwZPfcr/dvXrKt7wZ/8iy1MDAMMlKPk47sJxgoWX1+8=
X-Gm-Gg: AZFdTZeQW5640JYYXiyLUvbG7JNfeWBsSRWP9mayntWgJqF604maUONeXtkWtcgA55T
	nHOS+L4V/x1WUmt6NwQNExr0+8TNUjsvOWaWV59HP61gzSqtbN66p7y3qoLjYakgyEc00J5f3RO
	6XgwoxZRpyysew+o0Ha2G8cNf6X+EwCCrRWM6k7034XQF/YNXxUoKdrtcTuvjggi+YDQqcOq1hP
	dtsmeq2ecbLw9UoKUF99847LOACp+ZtKMner0Ipp5OM8+uw/UCNH7Go6+TnohgrBR/WG9FhsQEZ
	z6nIdkFocRthgoKnN+LPbTDMDeWj+fTzNYcAZPf8JA6/i6fgvEgOPqAgNaO7rOl6y7yj+py8gPy
	zOxSItJQpCCCGZdEj2S95XXpWkI1ycm9ZQ7tTOOfKbpUyWA4rXJEHRn9der0HkgxiBeDntYRHZB
	lpLuxZVAtG9jM33TY27RR2h0O6BinzgTDFEOvGsWkO75n8nZLqhVGS6UFVzsrcAUrHEUJAhOMbl
	qKjHkOMZ9lk14yHB95Sb6yfEUF8hU4KFhdpYf+W1GZZz8CfgjCySQCMOS+k6f9Z8ZSJFhGf94U+
	AoxNqE4g/0RU/k8TIXaFlrIEZwzhBhAhQhu3xTga2ZGGPuHaSSDwCUlXGs985g/NJWLKaHh39pk
	ToY3bdfd35OYUSdTrR9e5DWSIuc0U3WDEJ/VLWrsQOjPBoJSwFDtKJyo3vc/3iIw76LjVX3yAGB
	e6PduB+yjj5moNWKrExXUL1WHBrX4mFJxVeqA2rknKyYpYpsjYWWqW5757ll/Pi4yqrg==
X-Received: by 2002:a5d:5f46:0:b0:4dd:1803:25e7 with SMTP id ffacd0b85a97d-4ec1c92bb09mr12901141f8f.19.1797623777413;
        Fri, 18 Dec 2026 11:56:17 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-30-28-88.retail.telecomitalia.it. [79.30.28.88])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea554761dbsm20552433f8f.0.2026.12.18.11.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:56:16 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Frank Li <Frank.Li@nxp.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	James Clark <james.clark@linaro.org>,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	coresight@lists.linaro.org,
	Christian Loehle <christian.loehle@arm.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	linux-pm@vger.kernel.org,
	Leo Yan <leo.yan@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	Peng Fan <peng.fan@nxp.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	regressions@lists.linux.dev,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] arm64: dts: imx8mp: Set arm,primecell-periphid in the ETM nodes
Date: Fri, 18 Dec 2026 20:56:08 +0100
Message-ID: <20261218195611.3026387-1-dario.binacchi@amarulasolutions.com>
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

With CPU0 powered down, a read of the peripheral ID registers of the
ETMs blocks until CPU0 is powered up again.

Since commit 65705b18162b ("cpuidle: psci: Move initialization a bit
earlier in the boot sequence") CPU0 may already be in cpu-pd-wait when
the AMBA bus reads them. The boot then stalls or hangs until the
watchdog resets the board.

Provide the peripheral ID in the device tree, as it was before commit
ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm
nodes"), so that the registers are no longer read at boot.

With this change the ETM driver, when enabled, still binds to the
nodes and its probe does not stall.

Closes: https://lore.kernel.org/all/20261030171910.2822677-1-dario.binacchi@amarulasolutions.com/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
The boot stalls since v7.4-rc1, so this is meant for v7.4.

Tested on an i.MX8MP Dual (Engicam i.Core MX8M Plus) with v7.4-rc7.
11 stalls in 20 boots without the patch, 0 in 20 with it.

This patch covers the boot only. A read of any other debug register
of the Cortex-A53 cores with CPU0 in cpu-pd-wait still blocks.

Frank, Peng, is this dependence on the power of CPU0 expected? I found
nothing in the errata (IMX8MP_1P33A rev. 2.1).

 arch/arm64/boot/dts/freescale/imx8mp.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp.dtsi b/arch/arm64/boot/dts/freescale/imx8mp.dtsi
index bec64cbb3634..96d49defdd9b 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp.dtsi
@@ -415,6 +415,7 @@ soc: soc@0 {
 		etm0: etm@28440000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28440000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_0>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
@@ -431,6 +432,7 @@ etm0_out_port: endpoint {
 		etm1: etm@28540000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28540000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_1>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
@@ -447,6 +449,7 @@ etm1_out_port: endpoint {
 		etm2: etm@28640000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28640000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_2>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
@@ -463,6 +466,7 @@ etm2_out_port: endpoint {
 		etm3: etm@28740000 {
 			compatible = "arm,coresight-etm4x", "arm,primecell";
 			reg = <0x28740000 0x1000>;
+			arm,primecell-periphid = <0xbb95d>;
 			cpu = <&A53_3>;
 			clocks = <&clk IMX8MP_CLK_MAIN_AXI>;
 			clock-names = "apb_pclk";
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
branch: imx8mp-etm-periphid

-- 
2.43.0

