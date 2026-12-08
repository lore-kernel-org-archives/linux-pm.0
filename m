Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796726823;
	b=gx2SSJRct84m669Zc2Mqed5sYLe+Tkv8qkJKBIM2nvbnMrzMc0ZKsTi20U15gk0kTZ9L
	 cDjnS00Izdbbu7rJW9TFWyE9Der94s6die7ZC1z0tQmClNHPSag9LrkLj+uG3loNmLrHk
	 +NfQj1C7n+khH5Szo/gRRiQ7hYCcLEEpjsmRnLpBMWbb3Ku7NfvGkaVzlzo7Gm9vtsdNg
	 4A3kteYmh6yOoNECzXrOr7ODfuC1n2jkfGnzKT92Pqdi7f9VcgU1aNFHADQrB1lCKa3xz
	 C3tYYA6YoIPDNn6F9MuJixXaeO8HUmjapOnsUN+xqCazZnlQNxQquq9EmlqoLTduTig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726823;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZBG+X+QciXpiOecrC2Mtnx3DbvI1NmVM1AlrQscoaoc=;
	b=SBiw8VMk46iXY5E3Grk6FTDUVlF4rWusilclgXgtnoCzmserajOv27xLatdcxpUxp6iw
	 ZpLMdISeu779pQy2Kwhar7QwxOzharp1qNgRdfUkTIU/XdZ8AHZL1KJhL0/1xGN+LqgYn
	 9JAdt+VOmN23BdrjrYmp35GhrF4bvfrC2RCemE8HgdiqKz8+6ekrpedPDUI68gsd1U0w2
	 L9b3z5RecVoc69l2pTQJEnNMz70uyPPFE0L4v2dFFX0gM86fHka4z9TyofiH0ic32Oym8
	 /kBDTyZNlWBbhN8ypZaQfsEzcCLoembcOQhL1lgo3ujz6PE3UATFS1B12gdIW54yERQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+N0Vr4R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9839606A686;
	Tue,  8 Dec 2026 10:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+N0Vr4R
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796726822;
	b=IHX3jmszBbhX0/ZN5ChGdph0M0cU4AwYYV+YncFlcks59qHIT+tIMu5L/sd36EQA7Yj5
	 UXy2YIgIzRM/l2+IhtkmHo+CrInFPcojef7DEIkH1aQBv8wejczRjx2A0vBwVLRkFrX8r
	 pcRa7WG5+7Bko8QgjCmfpStKEdpS61dITCbEEgbp6NRLUfT1WNtYB44+40QSmWksz/Myl
	 WkF5I61m+6lYyvu/m1hs7d9uazmnd4XC8Y57twGoS/RKYIGDsiiuL7TdgQCn9NlJF4PqV
	 dCj/jJ/ytEJ65BiZ0MlFpPy7NdrYXNlkKZTDA4Qxx+lKB+GxFVashzeWe5ueDTmEJ8A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796726822;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZBG+X+QciXpiOecrC2Mtnx3DbvI1NmVM1AlrQscoaoc=;
	b=iDxG1XZPjvhOVYj7wwkaxwAtVjWX0DzupKOkP/iN6a6Yx1rWn66loZeRhuHZMPQnUZtp
	 n8Ru014IDX1knffQv2lXa3gpmflplTvhR269dQz04BoYJKh2AExWVBhOCLONaByBY4Rk1
	 vXzLfORCQeatXIez+dp5PFixDalmsVfbNDbiX6OJHSLW2NVnfdHr+oaJcfe08sYINDwBR
	 47/V04ChgX9xbUIYoWkv2JLiW24nc4NpsMe+RAF6z+Z9o1feAnekjWpSQjcuG5bWySTQh
	 8hbeBSApZH7aulfjI+imffEEKjS3xWyW5aSVOg+A2rQh0/bFLc6S1xFUWimOYPGWXdg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DE8041F00A06;
	Tue,  8 Dec 2026 10:47:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796726822;
	bh=ZBG+X+QciXpiOecrC2Mtnx3DbvI1NmVM1AlrQscoaoc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S+N0Vr4RWufntrEE3wfFCtcUD1WWk1hxW9o560yGP9QjTAi0+45T5DlCh2i0h0/uQ
	 XqEUZIEdBKbcVv0/mE9YwgmxlUAGLovTq35yRHJFuIV0208FgkwQovVvv8ar2Z0pE6
	 Q8tSYhYHETLJklj8VGYK8Dclv1KpPFG75bCemQ5S+WVD7fIEVJlR5Od6MrNPyuRJg2
	 mCPLGedtJTFb5QM05o1uBSI8sCHmCyzy9MctMDgHAzTD13sdWgGRtbqo45jOISrNK6
	 M7oyOSf0lIiVtSsmQBVjmAdu4x13HKYUdF43fcO1wv0qA1Psbj3Y7kivzBko2paeQV
	 fqJw1X95jeLDw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 687FA512B0;
	Tue,  8 Dec 2026 10:47:01 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Tue, 08 Dec 2026 18:46:58 +0800
Subject: [PATCH v6 2/7] pmdomain: rockchip: Use an unsigned clock-ungate
 mask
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
Message-Id: <20261208-add-board-ok3572-c-pmdomain-v6-2-600a5260268d@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796726818; l=1257;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=iIOeyEf8ChBVlp4riPTuG6LOVF3reMWEnqzINLHo37g=;
 b=Myy6NWkjMwRgixC5fzZrMhDtjdFsJByeEwEcU0+FztkAKXaR4z4kFg+j9gHXDo5eZF6veZnwj
 sxkx/iRsG97A5OVJgstbJ5EnvB5xNwX8A5iFHUpgeTCKKVbdk5CppI6
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Reply-To: 1579567540@qq.com
Content-Transfer-Encoding: 7bit

From: Cunhao Lu <1579567540@qq.com>

The PHP domain on RK3576 uses bit 15 of the clock-ungate register.
Its high-word write enable occupies bit 31. Store the mask as u32 so
the left shift that constructs the register value is unsigned.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
---
 drivers/pmdomain/rockchip/pm-domains.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index 17a6334b0b9f..f8c741087fbe 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -54,9 +54,9 @@ struct rockchip_domain_info {
 	bool need_regulator;
 	int pwr_w_mask;
 	int req_w_mask;
-	int clk_ungate_mask;
 	int mem_status_mask;
 	int repair_status_mask;
+	u32 clk_ungate_mask;
 	u32 pwr_offset;
 	u32 mem_offset;
 	u32 req_offset;
@@ -397,8 +397,8 @@ static int rockchip_pmu_ungate_clk(struct rockchip_pm_domain *pd, bool ungate)
 {
 	const struct rockchip_domain_info *pd_info = pd->info;
 	struct rockchip_pmu *pmu = pd->pmu;
+	u32 clk_ungate_w_mask = pd_info->clk_ungate_mask << 16;
 	unsigned int val;
-	int clk_ungate_w_mask = pd_info->clk_ungate_mask << 16;
 
 	if (!pd_info->clk_ungate_mask)
 		return 0;

-- 
2.34.1


