Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797666674;
	b=4fDjkjbHdV9ynkUqhifrHSyUFqwpjVhHRGp2jFJ+y4J4sqq3Hsmzv9rq1BSEarOuw5VE
	 kjxstJxUqO2qbIAiuEno234Zrkhda3onuXUqRk4z8hmejRGQ3o4cBLW1J9O415lYM5fPo
	 wARCKm/22wLhnY8I0DonrBcqEOoZWYkaFFh06MgJnjK44YOO0Gt+SfKJjrDKxplNK8hs5
	 /hNxbxB3Uv2rCyhoOk67kP93RAJDMpYsQqHez4XTRXKw1wXnXeLQHWidnH81Phpy1lIPm
	 1m+LQE5iH6O7X4IEP2isijtS0syglZw46OYTLmPzSoVNHFZJDKCbUkInQFniMY+junA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=az3dzf/orN2SZI0UzlXlxHa4b65yy89JT66QaGWSkLE=;
	b=IWXLYwkwKL+xMpkI2bnm4lYwXj7LNIXE9OpOdFL9FItG1avz83TEAaordih+0LfK/32A
	 Mg41/0JBLrKwaAWLXmEVWYRy4Af7DXjy46C6fBNewE5qohLNg4JkEv57gTIBiTScfyzMZ
	 IhWdy9F9n6W/P4R9si87qYdsPct5lwgP+zeN15NJBACSLT9fAzHuRz90PJCvC06/J8+ge
	 OQsZ8aXV8JX0DaIxd5pxmz0r/zfsGFzuCvwoNXlzMnrsKMTF9/kN3YSe7eeV6bYzOIOks
	 acmTH62aVcTFCG8dek936v3HmpXqRGD5e/YD/goK6Euy4vfbYM74ZNZ9GilvHbxrpeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="aUBO/jHi";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA72606A332
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 07:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EA72606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=aUBO/jHi
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1304018f8f.2
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1797666671; x=1798271471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=az3dzf/orN2SZI0UzlXlxHa4b65yy89JT66QaGWSkLE=;
        b=aUBO/jHiR/xGA9sGjBBYT9HhNw+6ssM3TLVey09HaTm7tl0GEtG1Bs+HTdvx0LJmOn
         iPRwbOc3cyz3K65+i4l6JKJhPnsqKVXkARz5pf19WcmpiNsDzonIPVbGZzPtmbnZ0kSB
         cWEyArPPFAfvSW1vmB+0NcX0MiXNM/U7d+i0I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797666671; x=1798271471;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=az3dzf/orN2SZI0UzlXlxHa4b65yy89JT66QaGWSkLE=;
        b=rB+clMe10orxjeSfR3Lc+Mrg+OXUqcngfbgyTA9hgr8Z+/YwNgiFgtZKb2AqoV5zbs
         yl6yi43KX8GPcR7CPxlL6ECQjo/zzE3N6g4T3cOOnEx9unkoaASzJejOWgE3sbl5SK8R
         eK3fMR+dx/HXRosSkZwKQJiCfiKw+HiRGKVpOfEd7yWr0CFjt+UClX8YPi/SUw+TGe6K
         RyAKEgi3ASz8iZ15hQUs6E4/+exQMKos2/cZbRVPUuzdFONlTTD6A+0/MxzHs653eONH
         8y/ek494GXB+a3jv/SRNm5Nh+W7TK+0d4gl5Yf1dN0SVaj/rn8PToU8Ze0xIr+KRG8Yw
         msHw==
X-Forwarded-Encrypted: i=1; AL+hErGpFrHsBWxV9xISfS+nW6em8VZibr2AQe5DULA2+etKNZKVeNKyC+x8MRP4Gb7rW1iO/AGH1Scsmg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGySP6SWv+gEceZIkU3atj6m+cPUTGzc2LD0waxkk0DBr7PoNXd
	ES46Y+uwBDg/ApLiT/3XRfmvPafVvGxGlRsCiEhcbnZwUVGMseZD6gACFvv+Pa2KkAU=
X-Gm-Gg: AZFdTZe0AmPuC1f8Df8onZZmW7UP2V/P/LI7n+RhYosLjYNUo301Yt+VTLn+5zWiJX7
	Wx3j82uuYOo9pr+LK7K66XuSD3yzVXTPG+NIntzWtB6daAgtAuOG3JaBfNld79UPvU5IpkPW72j
	NYLxtpdtffOtJlFGnk5oU2qiSBAC5qjy82eJXjhyBRE505YkKB4zE8lBMRYuuwp+Wb/06yOKhMu
	eOB6bQY//wnMv+uN/i0PafR3zPx0JBjjMw9N5mfRHAN0r5ETj54cAvY5tZ08HloAgUIF8zC+Bz4
	hQLagvBLYRoTRG7nUSbu9daH7eBM4cuTpwOv46vGk9TXZRs+A1zYiUYvRBKDbWezOpD1V4l/Zqt
	7t1KZ0iQgk9ao3kEsxDMOEafM+NY918ieGzRASBZvxjFWVauk5hWPB9uSCdO2zpqfJDtqrhnCqw
	2DglS+fcwabzG8BOWpQRwy8lmvMFEEO/yQOauF3EdPe9M9Ijgm9+r6HzGk6RHZXYPW3jj66IpKB
	A6SkC+FTkrHf6cfJGsVcvQECieOchsSY1LVxfozvWpO1HjqvqRDu2ObyjO/KSyRLbJTc1RMIX4s
	fuZnpvtnmk6tBblZMOiDNMlllIQ7A/PtrP6K3O2kzzDfKyKw728C8EnTSFAkW/6MlkqvD8Rha73
	bzD9qR4sO1vw3yH1kSvrwLcNNWyc7qI7PmR75CopCqbtUzU0g4/lcTZ5yuPRO2l+cmUobIKII3+
	ncja88tjnVa0at9BwoBTfIx7VpL69sSMy8evrPWQByJN9PvT6C0DymwM3vXzFg6cq4kWkW1Ys=
X-Received: by 2002:a5d:6584:0:b0:4ba:18fa:1187 with SMTP id ffacd0b85a97d-4eee37bf69cmr1088134f8f.46.1797666671161;
        Fri, 18 Dec 2026 23:51:11 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0346sm2245301f8f.42.2026.12.18.23.50.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:51:10 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Frank Li <Frank.Li@nxp.com>
Cc: coresight@lists.linaro.org,
	regressions@lists.linux.dev,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	James Clark <james.clark@linaro.org>,
	linux-pm@vger.kernel.org,
	Mike Leach <mike.leach@arm.com>,
	Leo Yan <leo.yan@arm.com>,
	Christian Loehle <christian.loehle@arm.com>,
	linux-amarula@amarulasolutions.com,
	Peng Fan <peng.fan@nxp.com>,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawnguo@kernel.org>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2] arm64: dts: imx8mp: Set arm,primecell-periphid in the ETM nodes
Date: Sat, 19 Dec 2026 08:50:48 +0100
Message-ID: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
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

The ETM driver, when enabled, still binds to the nodes.

Fixes: ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm nodes")
Closes: https://lore.kernel.org/all/20261030171910.2822677-1-dario.binacchi@amarulasolutions.com/
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
The boot stalls since v7.4-rc1, so this is meant for v7.4.

Tested on an i.MX8MP Dual (Engicam i.Core MX8M Plus) with v7.4-rc7
and the ETM driver built in. 29 stalls in 50 boots without the patch,
0 in 200 with it.

This patch covers the boot only. A read of any other debug register
of the Cortex-A53 cores from CPU1 with CPU0 in cpu-pd-wait still
blocks. The probe of the ETM driver does such reads for etm1. It did
not stall in the boots above, where it runs right after the probe of
etm0.

Frank, Peng, is this dependence on the power of CPU0 expected? I found
nothing in the errata (IMX8MP_1P33A rev. 2.1).

Changes in v2:
- Add the Fixes tag.
- Drop the statement that the probe of the ETM driver does not stall
  and report the tests done on it.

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

