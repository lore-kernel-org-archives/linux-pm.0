Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264399;
	b=l+mUzintnPjUAp4twMJdnqHOIcZnaoRGn6TsIAHkgNjnFWdnbLC4xbfPg/Rhyb/X90TG
	 dWjY/Unhq0eB2hp6ujmAqAO5wRmx9WHfwMIquJlkZkK3KMljGsiOWJuwPi2C6yN7ZgoZN
	 dOGSY9eiJVeUj60ZhjO/h2SAjGqzref9soHe4vGD0LQU1L648NZhRgPTP/ZZwAVkDQ/LK
	 E00sa4iY1RVTXBzXbku14l3izS5QF0Lsc8Id9cANdOS5Fw4qzBF3VJvcMdD91B+v8cGoR
	 MUWDVsVPA07sQFZtr2ePspCklWpzxrwtlrPvXoI70tqxccgBZThAOz7RDRE6821UObA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264399;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wtpPeXTVpzija/HMg6xpGoea7PpPM83GHLAWtdyiNS4=;
	b=LvB7GtQxIYQazuZrWHNprS1N6tB/1ucJXGZDG6NSS/gl2TV6f04Q4XHdvZgcInVQ6gqs
	 V9XaVp+jzeE07wZPoWOIOGD4+cjhGgxcs3cuL9TSCTdpJy5PtpoErZf0zBZNrG+woBehh
	 XMSzzasrpcQxp+lqlsDV+RX1eYkKlwBLJbkPlTDiUWKQuHW9IFP0tcI9KRJjEPk9d2jv1
	 Lj32jNF/yqG1elRj1uFu0WprZ9gcnhDiqeFZq5e9tf7/dotxqiPDQsDjwkwl0uXl0lisx
	 sKPwQSZCDrvb2nr6NjwskGUNVVYyTcrmpo9e0Z8k2HTN5BCIWDbdjh7CjAwPoPGSNng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nC6NvEkt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE3F606A322;
	Thu,  3 Dec 2026 02:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nC6NvEkt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796264398;
	b=3YS6ophD/zIt1vWPGRKsh1phVmG4qNXQMeZhcsEraJYyeVs65d7A2pQbjedzFG7S3TR2
	 pMjOvCpW8jMKUYzVtwDbtBxxUL7/D+kg/nxmhwCDW99ZBIRrrUw990amjst09RlfLvPRh
	 txZsLpaDY5w9xSeSy4XJxDLOH1JQmTMMXwm1YXldCZZOQgI0kC8bAaVIaFkSjkUZK22sB
	 491rgQFBI+4ccEQyfcEiikAAPcIgCYGGrJEZeO9p5bzT86hZB2S1F9cx9iEGNXmJVHOJg
	 bgL3NzB4Fd1Uu/iFDYP3X3qlC3IsDwViSfRALfTDJ2PiFTzMu8GL0+9WheiZE++16Bw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796264398;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wtpPeXTVpzija/HMg6xpGoea7PpPM83GHLAWtdyiNS4=;
	b=tBIthKPAmgTP2MRifrRt6wnr0KG8AezaF7mGY85q0G1XVdrqoPeqSPeadhkLJkbI8UMQ
	 /fMC389t90ud8dtLIYeGzHGDxlq0/GOA4cBUt9YwTljMPG7FMeVvFVN+ijQGwp2aOI/rL
	 wacxeq+qeKrkEGw7P1IwJFzDAKAoo0KSlIpjOuRap9gnnLdTl3oJfte+mqi7NtN+1j3oL
	 tHYcf0daWbHQsw0ZZ21bfU8bdYlVcmu7oz6yCgzbFIx+RVit4l41AphQ+llPewfbNe2r9
	 lkeK1IAs6b7TfBVVrVQQp86i+AdynecO+WSXSn0lixL1Lj9A8wVf4fRJQz7kGkWvBAg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1DEB71F00893;
	Thu,  3 Dec 2026 02:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796264398;
	bh=wtpPeXTVpzija/HMg6xpGoea7PpPM83GHLAWtdyiNS4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=nC6NvEktPuPajwT1tLmmRiWUcZaFcGvxfmxdUZ8/QClKcD56UR2C4DfF5tS4YwdSV
	 331R7AwzxPYNuF4gwXFb/Arrx9YizHDpbQMtY7bsyLJ3H+kXgHWZSA5dNwaRfVPUsL
	 bkIyLjOD2eU4Fk7iCNI8vBA27ftkQUTH/NukT7e9mVCifMUQI+9dEgd+WGRsx0MiNd
	 HuQ6bxUjeghkJrdAA2Higmi8S1XOSkLuiebc7Sao4wxG4vRUmq5oClAuXvBe1LfAxp
	 JIEw5F9gpuopUaeDTzs2qxrigzSRjFfEqr1H+ZRgIoyRruGGI5J6V1CqPicgYmFY4O
	 oo3uefk+pb0vg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9D6834F746;
	Thu,  3 Dec 2026 02:19:57 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
 lukasz.luba@arm.com
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 bchihi@baylibre.com, nfraprado@collabora.com, linux-pm@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 phone-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/5] thermal/drivers/mediatek/lvts: write LVTS_CALSCALE
 in configure
Date: Thu, 03 Dec 2026 02:19:57 +0000
Message-Id: <20261203021956.43607-2-iasnezhkov@gmail.com>
In-Reply-To: <20261203021956.43607-1-iasnezhkov@gmail.com>
References: <20261203021956.43607-1-iasnezhkov@gmail.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796264396; l=1297;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=DYrxhdgwzyZKyYK7uuUfD/mXUR1qWdWVyP4LbW2s0aI=;
 b=Cz/uERx2Y2tFgJYuMAWH9sFdKMu+49Um/tCL1nLePyF5LTqNxR9rjY8Gg6VQJ3rxto0r1ZEYS
 xASio9g5HfMBj8CkNeqxyaZYuYzxoKUFePF2H61lFzIvS8lbPhLNtNp
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Reply-To: iasnezhkov@gmail.com
Content-Transfer-Encoding: 7bit

From: Ilia Snezhkov <iasnezhkov@gmail.com>

lvts_ctrl_configure() assigns 0x300 and LVTS_CALSCALE_CONF (0x300) to
the local variable `value`, then immediately overwrites `value` with
the LVTS_MSRCTL0 filter setting without ever writing LVTS_CALSCALE
(0x0048).

Remove the dead duplicate assignment and write LVTS_CALSCALE_CONF to
LVTS_CALSCALE(lvts_ctrl->base), matching the comment above it and
MediaTek's downstream initialization sequence.

Fixes: f5f633b18234 ("thermal/drivers/mediatek: Add the Low Voltage Thermal Sensor driver")
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
---
No code changes since v1.
Found and drafted with an AI coding assistant.

 drivers/thermal/mediatek/lvts_thermal.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/thermal/mediatek/lvts_thermal.c b/drivers/thermal/mediatek/lvts_thermal.c
index 350fffd..e034c6c 100644
--- a/drivers/thermal/mediatek/lvts_thermal.c
+++ b/drivers/thermal/mediatek/lvts_thermal.c
@@ -1197,8 +1197,8 @@ static int lvts_ctrl_configure(struct device *dev, struct lvts_ctrl *lvts_ctrl)
 	/*
 	 * LVTS_CALSCALE : ADC voltage round
 	 */
-	value = 0x300;
 	value = LVTS_CALSCALE_CONF;
+	writel(value, LVTS_CALSCALE(lvts_ctrl->base));
 
 	/*
 	 * LVTS_MSRCTL0 : Sensor filtering strategy
-- 
2.54.0 (Apple Git-157)



