Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797840703;
	b=0G6+lXoBVFus1ZM4nOIZ/0G6c/uWRn3msRgaTZa5wQmDoTaLZyaOonXKde9QkzPm2KAo
	 exOkLXcYJ8LiR5ICmC0BWNrEAMKxblexJw6Xecw1WDIZa+2guDPjoLSK+AjHcktAou929
	 vGHAnv4CsVNlcCm9OhICoLPtPscM91i0egD5wAEzssDPIrh4HGw4ocMfyHH+ubRr9NxWy
	 1qGouCRmojnuPlamN+KmhhEvMbthoLviFJSejeIeKyp9ezHB0v+kAd3cJ/Ai7HXdK7sqe
	 h1dfrzVxZTrSQ5T5YPcwLzbiR6qCq+Y/rGvB2GhQSuTkp5N2z+eBTWS89l7DJaoFD7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840703;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=flWBUTiMeUvml63yDTxiGp4+vkjVxiojd9FpPnO4ROU=;
	b=xN7kYe7GpDEcRHZLOdaXt2xzSh6JBR9318iw/nJp980nIFZQbsSC+gbeatPExuz+uoPy
	 h5kA1udFi3Y5Ax2hbqtdYmEYXRsSpfwRzU382QKVYUJ9kfkFXjHCxC4zFGFnOxpwIUyHP
	 LU3XaaBaT5Mk6KTnlpiEOuyhjZ2LD+CdI+mpn385w7e7BqU49IHj+OhBdZAcHFLE6ANA+
	 rUVZaRugM5wKPYfn+BmQy20sqlB/Vn+fobwWAqKBk55wtljSPiEdE5nfxDHcnbdl7Sinm
	 b/TXF8s9YPMqrwTFJnuF0uciGq7cyQDEH9/xRXJkJNVMDxmmexg8hcgii8Fo1XppBHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nDQwWgWS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D70606A335;
	Mon, 21 Dec 2026 08:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nDQwWgWS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797840702;
	b=QkuQzeOekNaP0SYhoV7dLooaOlTM6NPxzVDHEkiEEHBWe8+rlRsAx/eV8k0FaWRIwR9H
	 jQB9XF5WLC9ESJtZV4cE6tmteYcgEavcWX69kYxvjdN3YEaov+ftL7NOd+jpMJElOQcyZ
	 Vmaaxp8Zw+lpl38CxKGcUP47RAx+9ETCgl0ldd1Ngn95+WhXE0hUTuJTBZ906DK9gPGH+
	 3q+Gl6HkGd/D7nz86ug9u+ySaokxL8U0et6ipexFHR9EesOmNOlHf+2dsX4cjq8G4/0a8
	 ZyBuZ8lDrX/LmzcBy7th+zQ9wnU8EyL4NnOxQ6S4UtBJfdbDvzUs0Unsye1HQvUlzkA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797840702;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=flWBUTiMeUvml63yDTxiGp4+vkjVxiojd9FpPnO4ROU=;
	b=qVZFdPNGPK6dr3ke1hTEAoizow3GX01SLr3dMqNxOjvLfHwKU7Blu6dm89iMUt9Nucem
	 l9wywGmw4CAhAB4pxZLbAdjMnDwtWZRs/OAh9JGvEeTP+ePn8HpXVVK3nc+PZJK2zuOoG
	 Wp6Y2EhZvvuSBK9O8XAEOdr07ZzXOije1wjSf3KJJowrmRqeVf9JfE3lq5wdOVQ3pQ/ra
	 HzWYZ3f86hS/m2tQe2O/mLZZKG2EHDIJ9f/iiqNVLYL3NW/NUjfOBN8FEhgt05J60xSj9
	 xTBLPx2vclsMRL4tTOvlugXtWTQNb0Ocyd8iyElVNBEBhhy6a998QEDU1Q3HB1ZSzjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6D39F1F000DB;
	Mon, 21 Dec 2026 08:11:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840702;
	bh=flWBUTiMeUvml63yDTxiGp4+vkjVxiojd9FpPnO4ROU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nDQwWgWSSOW+bTpw6cI2+HGUITrp8y5ksBFSBK6gSobM7XIctuQPk94JqsaNV3dJi
	 sx02RGaIqfxnK0aMbJy1m0wN36jGqyeFOCSGbIVfZOX2qVtCKHEAq67e/barw9Fqrc
	 8IEf4ZUqiRXJmTdbbBYyYstgBD+QCKmcVaDn7HGbxX/MXR2VADusqOJcUVaogkaMbe
	 +tx7bc433N/oEkNc55dXJhRVCLPAZthM8iYzawI53WBgA2cGCLR00amBksGtzQWgXq
	 ot1eIay3hBRuIBALp0DfZqmsWiZ8tJtT41EnsUAIYzGBZ/20JE0/JEG4vEn+btNXj7
	 +gIQUSC9iOlyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 022F556061;
	Mon, 21 Dec 2026 08:11:42 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 08:11:31 +0000
Subject: [PATCH] cpufreq: mediatek: disable OPPs above the SoC's Vproc
 limit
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
Message-Id: <20261221-b4-mtk-cpufreq-opp-limit-v1-1-8df5e4db29bf@enser.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWOyw7CIBBFf6WZtRMtwUf8FeMCcCqjFhCoqWn4d
 0Hj8tzc1wKJIlOCY7dApBcn9q5Cv+rAWOWuhHypDGIjdr3oD6gljvmOJkxDpCf6EPDBI2ckI/V
 WStqTNlDjIdLA87f6dP5xmvSNTG59zaFVItRROWOb1HDtaM74H2smyyn7+G4HSykfBvjuD7AAA
 AA=
X-Change-ID: 20261218-b4-mtk-cpufreq-opp-limit-ec4b544e7ebc
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797840701; l=2984;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=3MLUcjsv0beOD9BqLJxp/wBPpzDpqB7ssTIenWqH4jc=;
 b=CbnIWWh67tGoI4URJ1KnQwbkSgV0HH5dDMvs4fEcxjsDSZa4k41K2EWXx7igFzqqTCbcWpPzl
 KzEBM/DAqPSDo7P/lehvOXBjoZfszrL5hcg1KBBCcskhHRiW/Xo0+EX
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The driver limits every Vproc request to the SoC's proc_max_volt. For an
OPP with a higher voltage it asks the regulator core for min_uV > max_uV,
and regulator_check_voltage() answers with BUG_ON().

Such an OPP is a device tree mistake, but it should not crash the kernel.
Disable these OPPs when the table is loaded and print a warning for each,
so that the rest of the table stays usable.

No in-tree MediaTek OPP table has an entry above its SoC's limit, so
nothing changes for them.

Found while adding support for MT8135, which is not in mainline yet and
has a limit of 1.25 V. An OPP at 1.275 V crashed the kernel during boot.
With this patch the kernel boots and disables that OPP.

Prepared with help from an AI coding assistant.

Fixes: bffcd33313dc ("cpufreq: mediatek: Record previous target vproc value")
Signed-off-by: Erik Peterson <emcp@enser.io>
---
Tested on an Amazon Fire HD 7 (2014, MT8135) running next-20261218 with
further MT8135 patches that are not posted yet. The kernel was started by
kexec from the vendor 3.10 kernel; a cold boot was not tested.
---
 drivers/cpufreq/mediatek-cpufreq.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/cpufreq/mediatek-cpufreq.c b/drivers/cpufreq/mediatek-cpufreq.c
index b3d059a2e42d..cefc644e7962 100644
--- a/drivers/cpufreq/mediatek-cpufreq.c
+++ b/drivers/cpufreq/mediatek-cpufreq.c
@@ -381,6 +381,33 @@ static struct device *of_get_cci(struct device *cpu_dev)
 	return &pdev->dev;
 }
 
+/*
+ * Every Vproc request is bounded above by proc_max_volt, and the regulator core
+ * treats a target above its bound as a bug, from the cpufreq governor's thread
+ * with the regulator lock held. Refuse such an OPP when the table is loaded.
+ */
+static void mtk_cpufreq_disable_overvolt_opps(struct mtk_cpu_dvfs_info *info)
+{
+	unsigned long max_uv = info->soc_data->proc_max_volt;
+	struct dev_pm_opp *opp;
+	unsigned long rate, uv;
+
+	for (rate = 0;; rate++) {
+		opp = dev_pm_opp_find_freq_ceil(info->cpu_dev, &rate);
+		if (IS_ERR(opp))
+			break;
+		uv = dev_pm_opp_get_voltage(opp);
+		dev_pm_opp_put(opp);
+
+		if (uv <= max_uv)
+			continue;
+		dev_warn(info->cpu_dev,
+			 "%lu Hz needs %lu uV, above the %lu uV limit: disabled\n",
+			 rate, uv, max_uv);
+		dev_pm_opp_disable(info->cpu_dev, rate);
+	}
+}
+
 static int mtk_cpu_dvfs_info_init(struct mtk_cpu_dvfs_info *info, int cpu)
 {
 	struct device *cpu_dev;
@@ -464,6 +491,8 @@ static int mtk_cpu_dvfs_info_init(struct mtk_cpu_dvfs_info *info, int cpu)
 		goto out_disable_sram_reg;
 	}
 
+	mtk_cpufreq_disable_overvolt_opps(info);
+
 	ret = clk_prepare_enable(info->cpu_clk);
 	if (ret) {
 		dev_err_probe(cpu_dev, ret, "cpu%d: failed to enable cpu clk\n", cpu);

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261218-b4-mtk-cpufreq-opp-limit-ec4b544e7ebc

Best regards,
--  
Erik Peterson <emcp@enser.io>


