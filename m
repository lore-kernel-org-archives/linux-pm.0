Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797584703;
	b=wwpT7vnBBZYE3ZJ3mlkdMUEYKPuAUga+RfVTZl2OvRbc4U7a7L339nu2ooKB5ZjreOwC
	 hDy+LcpQCemDbfUneUC0mfzAF2yRJfGeDlElTAFXRO++gGL31QuQSAlYfYDE2n98wteHL
	 kJAXrWYhZCs4bq/RF63PAOm8BABaTT3spTDGXtkPpq1k7Xn4a3eWYegAKLfCOlJCABYIc
	 jMxbbEVkc56L6rcey9kY4HTkapAQJ4eh8xBDuAzKg5xn9CEEMaVBwxFuopwI9xlKjO6rr
	 QHBuXUkzxkAbl9TD1Rrkcejb2ho9dKwoTcuKVlPdpmdle5bXZHTJtkwrE/eHpD/qSCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584703;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SsAmd/+SIiUN87CIHo3JCQTs96L0zEUCnuJzb4ME8tY=;
	b=XRCkb4fjdtibf4NytrjI87shHEyxNlSGXM1onrslKYKBVTqhBVBrKfN9nZ+aOWVbLGr9
	 VW8eD4O/ROVa+I+CnlaCIRb0qopQGBjVOfg4Z63uZ/+GbIG9whwERhDuDUaHY9LZ9j4zP
	 BiUDH0K92kzG3nO3OO9DjmJQRVGMV0BEsfCUZzTpneA9VCfIjHFrkbtxuCFdmMy3fZj2K
	 ygHhvsnu54R4O9E4miKMHMPgBruFMIjJLrOFa5DriwafkTiFHSqcxIFfvff2FF6kuKxrN
	 vpTM/tHnuXzTf/w4PRhGZZO/vOyzqioZCnCf9EaKE6IMarI9UO83tbQ6qyB6o/++sow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeI5bh+l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 446B4606A332;
	Fri, 18 Dec 2026 09:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TeI5bh+l
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797584702;
	b=Kk9uMD23/jb/ijMmoMss8FXLl/4sAJ1BjRy1IFmu9ew+adu7EX5HRHeUnJ/1Uf94Un6N
	 O72LkJpzeBhRp+RGqzrSeilDUVgo7v3zbtSsNZTVaPQ5tbSOenGnNupOg0qz+VVK9Qx3v
	 bPjR22UjmkwbRSRnlQxjcNAMsSLWdwGeSNa872lsGFhQD+nUo+MRCrgdrC3lbtKgpqOQh
	 7ONp4saGz7pz23qmAwhFU6lOxfgHPO+xCx+lBxtnI0sVCDYG6xSFTJ1hTCq9HXS2+YcXt
	 P4br7FFKQ+CH4G762BEkGJS/KSRRToXIl8oCYbeSQH2k8ZU4pn80TXXinkjLpMwPGEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797584702;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SsAmd/+SIiUN87CIHo3JCQTs96L0zEUCnuJzb4ME8tY=;
	b=ockb5Cl5A3tEbfTk7hI2XVOh2qJOf/kqy0nmNJskBOLUXGOJIARESWHWjLmSsUt9JX2C
	 xKdaRqK7/M1PvVZER5sJJLAfR4IgXBBTwkUuRI9rVASIgDhd1FvSBcfbc9vt3B9yuUQjG
	 m7jHcchtv9m2VHNSHyPkxrIFmyz7LDldJ+zBdUy8sjijJSWQ+Q/MDpeYFHwSGEVzuPS23
	 9jCEzngKzg6dqX1KwCkGzv/A9NVINhriVGbuyPHX09wSowFGBqOH9ug53d9M9uUNMuhvM
	 a25RSTCUEDLxxBEhk8fAe76Hm1fKTz6SlMDx1CjRHV+9vsnFzmIQyNOTY5OrvsYKTfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 140611F000DB;
	Fri, 18 Dec 2026 09:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584702;
	bh=SsAmd/+SIiUN87CIHo3JCQTs96L0zEUCnuJzb4ME8tY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TeI5bh+l1KwpmdF+B6zwdfPAyXbbtYPNzBntOBoUH8lgeKXaXZ4PaHEIXIyRHV3xt
	 VU05KLs0F+ytQ5GJcFj+R/+zjo/Ilhi6tYL//Fw58xW+Cq3kjVhah6LEI+PIr6fsgR
	 M9zsFbzGkR1yuvoJa+z9aRofeSoAF8ROeQ7JLP4tr5vbYF6VGzBKabDeBOPzEfiD4N
	 A10cVYwxa/LvuU5SehooZw9stvdj+TxAxY6jEY/hLIm6d4R0HGdWy+do3ob3AY+7xo
	 O5ap0gfoL32IgRuNxrHandZPbkmKMKO5rVphSC8HhsL5UW1bMb+X1FBCNuxYkb5H62
	 Gjzn//HVOdycQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8F59C528AD;
	Fri, 18 Dec 2026 09:05:01 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Fri, 18 Dec 2026 09:04:31 +0000
Subject: [PATCH v7 2/7] pmdomain: rockchip: Use an unsigned clock-ungate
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
Message-Id: <20261218-add-board-ok3572-c-pmdomain-v7-2-716d4a7448d3@qq.com>
References: <20261218-add-board-ok3572-c-pmdomain-v7-0-716d4a7448d3@qq.com>
In-Reply-To: <20261218-add-board-ok3572-c-pmdomain-v7-0-716d4a7448d3@qq.com>
To: Ulf Hansson <ulfh@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Elaine Zhang <zhangqing@rock-chips.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Lina Iyer <lina.iyer@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797584699; l=1257;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=K4QpDSPO6on7aSBp3qitkGMj+ifUjZ9kufsOiLhDfHk=;
 b=xGrwvGh84Zttn3RJIYe3TrTvGqU2xu4lB6dh0O2tAQfRa9wlQqHX5qpcZXFviNsLAEX8cOOXV
 cJneZuFyx52ApZ50x/D5bJkNj7p4CLjRngbzZokg8rGBrVS/GGkAlB5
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
index 44ad85baba05..730c15cd77d3 100644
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
2.53.0


