Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044595;
	b=cev7sH7spKRw+bIdzAgJIM2XSvErhEDIvpw/9tj3rR8s6qPHhPvJG/v3rE1KV/Bnz/wv
	 J2Z8r8KVfzHbmEY4dJJgDj6veHxxngVLpRsExU8pMrskPu+56RdQVDOkWqJcgl1NuiE2B
	 AnWj+i2n1E2IauC14Y37Zunw/eP+Mt6r3LCe6R2x5ujnRgsf1SR2y9Pm3GWpKRS1HRuvy
	 FlIqznPfv/xalR52sZsX5VVlRraIH+QWhvpV4OYnFYhrjdynXbEh5WswdschFH2mLAuyC
	 KdBgCBmj72QDw1A2j2P2yj00OG4P1WtHrYJuXBamOm8WSzLpVJ8018ToSBe4VZxs29A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044595;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=4ZWXBGDv0pfWbv6L1+hInHxxuiUH1XzYs+O/ZLY881w=;
	b=UTyweJVU1PgDoTWG2ZAWzvM1IPLiu7lZe2c9B0FacUcdQAb+CvM+qn6QASDvGoP4xQbr
	 KYVaphX8UCTiGUpnO0puQf5ojP32hJKW/6qnheI33PcdMT93uL247GmhdTtPq3gNEuBge
	 a/xQuSMBppV2/zzb86LFGASaNSGCYY9CTMYxhBfSQd3TNK/uUmrhcRItcEj8v65IYOu2V
	 HyI7Gq7OvtUx3MySDI10MBnbZ53C2UVTIYxyjRt4WmIJevMRg7WrsNfTABJEDahyEIWp5
	 95CE5A7eX3xfGoo4MYdVr+vRzApXlKAKJa9+whlgBzALv4eXbYbbntKA2aULeE3Ls1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=opE13uwa;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A44D606A31C;
	Mon, 30 Nov 2026 13:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A44D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=opE13uwa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=4Z
	WXBGDv0pfWbv6L1+hInHxxuiUH1XzYs+O/ZLY881w=; b=opE13uway7RfOJu835
	zkOY2OYEzrde5doUzJkZTGsb47Ia4riRqdq6HH0aexflZ91FVy8gHc/3G89WT5xT
	wHt4bxMA0E+THZj94plCUqJwsYCKkSnELBOvAH4//e6mXzRdCE5HB4Qy7k9dXNIX
	7ZwsHcItttlDQ8/bR+KEhnwLo=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDXjpwLdw1rbA0nJA--.12038S2;
	Mon, 30 Nov 2026 21:15:55 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: amitk@kernel.org
Cc: thara.gopinath@gmail.com,
	rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] thermal: qcom: tsens: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:15:53 +0800
Message-ID: <20261130131553.81434-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:QCgvCgDXjpwLdw1rbA0nJA--.12038S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cry5CrWrZw47ZryftF4xWFg_yoW8JFy5pr
	4fKa4UCrn7WayUt3W2yry7WFyjqwn2vFW7trs7C3909Fy5AFyak34jqr4jg3s0yr4kGr13
	tryq9a1UA34DArDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUMbyXUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gv9xmsNdwuu5AAA3O

tsens.c initializes an MMIO regmap using devm_regmap_init_mmio(),
but QCOM_TSENS does not select REGMAP_MMIO. The driver can therefore
be enabled without the required register-transport implementation
and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 9066073c6c27 ("thermal: qcom: tsens: Add a skeletal TSENS drivers")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/thermal/qcom/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/thermal/qcom/Kconfig b/drivers/thermal/qcom/Kconfig
index a8cf7e2..2b9a7bd 100644
--- a/drivers/thermal/qcom/Kconfig
+++ b/drivers/thermal/qcom/Kconfig
@@ -3,6 +3,7 @@ config QCOM_TSENS
 	tristate "Qualcomm TSENS Temperature Alarm"
 	depends on NVMEM_QCOM_QFPROM
 	depends on ARCH_QCOM || COMPILE_TEST
+	select REGMAP_MMIO
 	help
 	  This enables the thermal sysfs driver for the TSENS device. It shows
 	  up in Sysfs as a thermal zone with multiple trip points. Disabling the

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

