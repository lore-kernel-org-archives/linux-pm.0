Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796726823;
	b=Psu+5WVPBfh/BwhKsutrtJrq777UwvljMQ/StUT+GgzRXeOLBKQs3NZhNTNfeiuy+xAX
	 3epf2pWGNAR3ABc9pXOeya1VP76CKCubzlXmQR9oyovE/IAOO4BGOsxYWbInwrQHJtc6/
	 jQVM8Ro06b9eBiWYbj00bFuBNDM1ZFz8b20IutvZldrkYRaVmjVZ99Qh+OhxMUmVhY7De
	 9XmF9SjOZApjX8nioidXNdZT2qSyhV2sA1eO31sQTgzEc88jontYrDrdKyn6mSyO6Hfxt
	 4VfaWy69CKGefVb8biFZPCuBgNqvTCz4AOLkWjt0agVz9/DTL4UMGE4xxpCw02VSkmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726823;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SOi5iswIXlf82b0q9XrUeYkwSztJT/BXBMjieI+PLTo=;
	b=5oZhjjC1kqryd4oMkQSLzyuM0t4ViTSegsrCvPC3tf9B+hEjY+T9POoUB1uq9X+uyKJt
	 xKsdXCwih+YGUj+3x9VD6luNvefnbRUISKlJvbWxx4UAahKGK5HlDS72NHG+yL1fI3CKc
	 cPN8jWUlArIIRRycMbmr04XbPy7WZYE/j19SHNS6pVaCWhj9O9LtFMSLtTAQ6/pdf1xj3
	 Hp9jVclyCve3jxNACowCgUkJQDiLAD3Ky4PY6oIivgcRrTcnagJq/zM8HOgzSU+fDJ9zi
	 ZBt5FYQsmF2tdTuKRrmIRR7R7sxr1TyBeX66fpncSarwCUt5I1aypYR5csCTkmj4x2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCSCObBm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16792606A68A;
	Tue,  8 Dec 2026 10:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCSCObBm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796726822;
	b=nzIAuTmMWzLRrcfNRLkOuc5ZDhMDGSwuIaN+TF1ZFKLOQu83a+AKFCZ2+gFSxDVYO934
	 Rr4EXHtJ1fLat9ARlzfP4E4CvT+2ZNaTGUMhiV2CcYFOD3kX0nTusGfIDPgdZpdTdQWk6
	 1Ew2uJYipKz/qytUc3A2UDIphPz0mGfoQ0gg6nPNNle/VrCq+bg8nbU8KgHBIaLUG/ymE
	 d1OArdTAcBXz1zFOpYVJolnRy+PaUyOUJU7buZVF9+lZERcqXOMaMqYpO8427ozSyxg1E
	 HvDTzFBgmko9Qk53jXGWlXZGMsAe2J+1i9ay2Bvk8XZwmUp0MFkE271Lc11FQ9nG7pg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796726822;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SOi5iswIXlf82b0q9XrUeYkwSztJT/BXBMjieI+PLTo=;
	b=Qp+i21ITojgENLCysQofn/xisZUg6nV/wnb/Q24cBnG4jPXq5Y9FvVDdrBekj4BonP+N
	 mg5EXShcZm4O5WyOfvj3eNCOgKgMWJCA/PkBEu4cbc4dhcHisldvfTK3ahftrdSAYxdBp
	 29IwkHYu9GZeMdKvuiLAAV+2h20i/2GScBDA6lp2WNdcyT/t+hv1nAPnjfFlS+hryd2ub
	 +Op8OsxExgaCsE5n2+mdXICJStVTLqqiiMja0ay6+JaEb3QmozDFnOxO2kSRtkcSNI6p8
	 u8z29i2B+8E+BwdZvpKseY78Njp1EnXdowQXECET9FE/c6dS+MEL7xPtrTwX5hlYeVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F2031F00A14;
	Tue,  8 Dec 2026 10:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796726822;
	bh=SOi5iswIXlf82b0q9XrUeYkwSztJT/BXBMjieI+PLTo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RCSCObBmipzLglQH8OnGi5LK0ISagYNV6UxBsDUP6DX9BYcyfMnjNlzmGRG2IqrMJ
	 YARH380xNxabpNPP3VfGJ5IVcJNkfWSxmBYOSzfGv3eD2Fr61oLQYZscNbxKUzwmU0
	 An6no9X5ZNsK0cuDDpXuQZQ5787SvdaYJXypbekB9vz2aAlHRIaacBNP4/C76wbXJJ
	 ml4+ez8de/5150Svjj332nt2Wy3uJswqq9vu1SnsqVyNU6CshNDW+P1F5pBgFXkA/K
	 SvW0LpDfpjUejLjLM/oOun8HPXUioQ+XYSUAZBXwjbU4S3ySsWTmHWd/6TjOy9/Iqg
	 YKK1AOkCKM+xQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BB484512B8;
	Tue,  8 Dec 2026 10:47:01 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Tue, 08 Dec 2026 18:47:00 +0800
Subject: [PATCH v6 4/7] pmdomain: rockchip: Allow a per-domain clock-ungate
 bank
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
Message-Id: <20261208-add-board-ok3572-c-pmdomain-v6-4-600a5260268d@qq.com>
References: <20261208-add-board-ok3572-c-pmdomain-v6-0-600a5260268d@qq.com>
In-Reply-To: <20261208-add-board-ok3572-c-pmdomain-v6-0-600a5260268d@qq.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Elaine Zhang <zhangqing@rock-chips.com>, Ulf Hansson <ulfh@kernel.org>, 
 Lina Iyer <lina.iyer@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796726818; l=1165;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=n5P0VwKzKbZfQmawsrgd+ov0C14QvTGZPJAOBxz8qHo=;
 b=+lQuuZK92D4IvwXRrKMrUPm6LJxIqnEvjfuEeUeTPMHEE7wo4RhRtA1cgtxzMAZF90msxWhSx
 AyQDt4DpFt0AEJZcLnjAcje8YjIdquIt7KiB7d7AUfc7+1MJ7Ph0985
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Reply-To: 1579567540@qq.com
Content-Transfer-Encoding: 7bit

From: Cunhao Lu <1579567540@qq.com>

RK3572 ungates the NVM0, NPU and GPU clocks through the register at
0x154. Other domains use the register at 0x150. Add the domain offset
when writing the high-word mask so each transition ungates its clocks.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
---
 drivers/pmdomain/rockchip/pm-domains.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index c4d8ff2b515d..7001b19c5414 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -61,6 +61,7 @@ struct rockchip_domain_info {
 	u32 mem_offset;
 	u32 req_offset;
 	u32 status_offset;
+	u32 clk_ungate_offset;
 	u32 delay_us;
 };
 
@@ -412,7 +413,10 @@ static int rockchip_pmu_ungate_clk(struct rockchip_pm_domain *pd, bool ungate)
 
 	val = ungate ? (pd_info->clk_ungate_mask | clk_ungate_w_mask) :
 			clk_ungate_w_mask;
-	regmap_write(pmu->regmap, pmu->info->clk_ungate_offset, val);
+
+	regmap_write(pmu->regmap,
+		     pmu->info->clk_ungate_offset + pd_info->clk_ungate_offset,
+		     val);
 
 	return 0;
 }

-- 
2.34.1


