Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761355;
	b=00eiXqvfZ3uw0UlzIMK+E4BCOh/aR7P6imzSncfHRW2R71WyWXTm12pT2QWnTIQQMfqG
	 44ydL1tuc74H/e2oWtp+kq88vGJsKUmEE3R7KNSceJ8lHV2fUIKNFIv4SFmlszIuVH2tc
	 Q0Ozu4DOpEzAB7vsE8x4p2lbPZx7eoTDGOedc5Rij1dABQ3t+MmzPFa3hU0Ue6KZ8E977
	 giGLJ0JXwCht+w8qFARtkkP4yu1bsQBuenyrgDUm4IoTKHECW4yPxIcwpzNE6C/Jr1tM/
	 fzXmSB2Z/jKkeHdoN0+ZGuG8JzQH1LwX2WF1T0WKxJblTnYUPHpDDLKvmMJYD+4Reog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761355;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tkT/F+JvnD3dGFi6HMadz7TeeR/NYXgLc8RbPQdRtAM=;
	b=LhJNTQIHSzAVDCkVeIVC5wNKWawN/eReFxD/UHVj/CsrhqcJIY5JSdkHg+9H6tk9fhQe
	 +iXgdZfYc8V7Do298o+J75qhTeoKjvvPJo+UD+mdbpR4e3evXBevHLfLkEZzMg6NuK6S0
	 rBzzVRZsB1OJtiDwNAil3l72dodsNswxMeSj6BIO/mj2dcFKYzssdIs/MZeixQ+unnH5K
	 IGzcQODaHWl+qilIa994RvxSF+NHEIKp+sLoFrraO29rTNGo+MWulUtnXC/c/Z48IZkA8
	 G1FrH+y2N4i21giKAvQAyvdAVc8FDtghS7Ffis135fwgHu8XvrVEwrdrRHQW47+e/rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=LAAivWHH;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF253606A6BF
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 23:55:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF253606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=LAAivWHH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:
	Subject:Cc:To:From:Reply-To:Content-Type:In-Reply-To:References;
	bh=tkT/F+JvnD3dGFi6HMadz7TeeR/NYXgLc8RbPQdRtAM=; b=LAAivWHHLwS0fPzwzJTcccoYag
	zOZNZReXgZ/Zskd5kG1TIZiCpXrIORZ8vwkD0NleVvJ1Bf9mm16m9NK5+XogxYsXNltuhf8ZTEWtt
	GUQ33gKhwcufwAHXy1ZliN8dePwwIHD/JlWeNRJU9Jd4IVlotg+rgUwq+PvlQM/GuvhLsiIZSTPZZ
	plD8XABkxxFniBmQhjwj++gKX8zPX9TM2oiYa5YAaw1WCLD+k5elSNL4Bes7cYPQStScE3WbwBQFj
	vT/lsapIWQ8nMwPeWGzQiOVSHQyXqWVCFGPk3tXI4iuB1OJiiYH6KMXbbwPRDrGmTbW6O3YqUj0Hk
	jth6F1FQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: ulfh@kernel.org
Cc: heiko@sntech.de,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH] pmdomain: rockchip:  drop build-dependency on HAVE_ARM_SMCCC_DISCOVERY
Date: Fri,  1 Jan 2027 00:55:24 +0100
Message-ID: <20261231235525.927531-1-heiko@sntech.de>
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

Old 32bit Rockchip SoCs also have power-domains and while generic kernel
configs will enable PSCI support for other 32bit SoCs, there might be
special configurations that do not, which in turn will prevent the
power-domains from being build.

Yet power-domains are helpful for less power-consumption.

Since the recent commit 6cc03818814a ("firmware: smccc: Provide stubs
for HAVE_ARM_SMCCC_DISCOVERY=n"), we now have those stubs for when
the option is disabled, so now can drop that dependency altogether.

Signed-off-by: Heiko Stuebner <heiko@sntech.de>
---
 drivers/pmdomain/rockchip/Kconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/pmdomain/rockchip/Kconfig b/drivers/pmdomain/rockchip/Kconfig
index 17f2e6fe86b6..b04365e70f06 100644
--- a/drivers/pmdomain/rockchip/Kconfig
+++ b/drivers/pmdomain/rockchip/Kconfig
@@ -5,7 +5,6 @@ config ROCKCHIP_PM_DOMAINS
 	bool "Rockchip generic power domain"
 	default ARCH_ROCKCHIP
 	depends on PM
-	depends on HAVE_ARM_SMCCC_DISCOVERY
 	depends on REGULATOR
 	select PM_GENERIC_DOMAINS
 	help
-- 
2.53.0

