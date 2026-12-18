Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797584703;
	b=Xuy5QFTvuLfJ3hGoQQR59or1v1nJH1oRKm2RcoxK5Yl/aBqocPfQ4QYNd8xYZ+3kuSv2
	 Sk/1E1fDe1v7w48z60cpwWj9bQQYJ6kM6t3RjbIiIGTU2axKDFCpFhx/bKypvUo5IPjyB
	 VYqfam+zQBcgxUriGrJp+4HapMwH8OaoFEMr1779HgWwPIb6KpwBTKCZfeQkwIrV0gYmo
	 8EsPHyaske/YgEojCgoMyTHXhGIYC0PniHMTBNh9wdM1aseCvx9ULJGpKqs11SU7CCfBy
	 GmdTto7nxhEy+dblpBQLuSLnZ2pkrb5G+CniPE5vA6Q2/NqD5sWE/oWD8tDZIKhX2tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584703;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OV1NNZEEi4stBpKxOC2w/z/v7d1VAdLg4ddU45nFKtg=;
	b=bZUShxdZGieKnkr0hypLaY/ukONng60C16em1/crB5w/XhbEMdldVJEf5dyXAX8DEI+C
	 vbVUmHpQgMEXRF8gGB7AH9sPHpIrJ0+v9IaRuhD8b9ZFQ9qFbmo1rk5zCYiDNpRIocFJU
	 Xpi5f9Hcfjvre2h5k0ulWWW/ntTfXEbrV3fGtrZ91Ei53KunsivtptdD4CgcNgh773Jok
	 YiJbd9d3KMdp3869Ay06V9sG0XZSqVCjrtF/IGWhYyGovt17gh3ooxusldaYCV/c8pjCz
	 745Ok6F8xw5uoHSDfkTR4Y3o7eDfR8ZJX0h9T5Wio3iCzNvPN++eByQnxAg4wSyKcwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MtkEC5O0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C4B1606A33F;
	Fri, 18 Dec 2026 09:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MtkEC5O0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797584703;
	b=f4M05W6Fe7AX1ey+YH4zZei0umFxSkq05vM0Aou3yxsGA9EAPXWRY/mWx6WLDYPjVIrt
	 WmGc18nDRFaw/E5r+js/o5XRz0YGSFgkF9rz0MpAUTpL5d75U7+IQg/9JlCR78YsfTtr5
	 gsU+nO8EtuD+3B7WdnXg/tUqDFFCZzBKi3LqIyGvSpHhzFs/EaNj7/Hw4Apz5MAZA5tec
	 zVBVrmeMpMmfVa/qvZCXyr2f6xQQz2BWhjJS4lF/CNcCMZxxbac63XeSTUx0enbKGvw2c
	 1YeU3rRqEasG2IpYAPEg/VIoEEcVj5a253uKhX/mCLPPlCWYd6Ci5q8Fp9VWmU+Zlxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797584703;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OV1NNZEEi4stBpKxOC2w/z/v7d1VAdLg4ddU45nFKtg=;
	b=X9x+DnF5VvjnEi4KBxuSENjMa307pMjtE3s6oq82CNs98g6aT6wMwd4MZS+jiaf9BGQb
	 W6m0Tsy2iQ1LemvKiRaqOXtFfXz5St9tr/foJ4OgMu3FHHPFs7K0S1icB7cH9s2J/oovn
	 8PEZPGvPyzVsdXmKIYXypI//CszIE8O46GquYoSW4B/9JxWcT8OBNZK+JLZXk/zx5XmTo
	 4YU8KjzRvjSw5lEXEdLMyxQ6X0ONCXoLPoE+bgDmHblMN+x4rsGGy1sRiDSGhlLqtgCHb
	 i7ffcESQkz+LFxIL6duAHwa/QHVYiZakpbqFAVpHAQIjV7qHze7Oa7b+EuSWpyr8MZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D9F31F008B0;
	Fri, 18 Dec 2026 09:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584703;
	bh=OV1NNZEEi4stBpKxOC2w/z/v7d1VAdLg4ddU45nFKtg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MtkEC5O0hG07sch9arNyxc7y0VKwhM3TFtgkKckrolrvwEPK9GM81rqJrieajp5B4
	 htrCReb0ZLLpvHmYRyHK8lXROgKCTM89aoV066OOqLsXBnVlXrwVkMGR51MdyxSVzk
	 Z34FnYbsUYVmMJDCmdQ/Vp/J2i/YuBucLDlJBFISo202rv8XL9in9RtmVJgbmtvdaJ
	 XSI2CAzKI4SzGauJ5hsXJOvaxFQLYQ8ZpZkRUHz0iTRhDoarnrdX6yc0iAPJDRu77x
	 PeLZmVa2YvcbUirBO/9hfPjKERerJmT3ZBg7zePHP3bwmuGKHWKngbYz8LWReTmM/x
	 42EVDdkMDpmkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 04AF3528B5;
	Fri, 18 Dec 2026 09:05:02 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Fri, 18 Dec 2026 09:04:33 +0000
Subject: [PATCH v7 4/7] pmdomain: rockchip: Allow a per-domain clock-ungate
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
Message-Id: <20261218-add-board-ok3572-c-pmdomain-v7-4-716d4a7448d3@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797584699; l=1165;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=um3Hm4o9Bz13RA++/4bQLOlhkpdsXpXyORrBwkCC2oA=;
 b=YQP7w0ZnnDl3+C9nNe6jCVCoHZf5w+pAOammi3GwVzDhsqEkn29irehuZcufSCbHp11xbjEJ2
 92VzQJpxi3iAFhXhuBcH1InwSXY+0skjmyltmrGYz+/go/v1HB0wDgQ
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
index a5c7f4d6a06a..2bab09f782a3 100644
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
2.53.0


