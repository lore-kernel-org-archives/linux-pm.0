Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796726824;
	b=ni+o3yWHI3dWE3aaBPOSmhh+7l3umjHZlrhqSe2/NU/bjHxVAfuWG4jtxIEtfPx5Q0qt
	 8fn/WOX+JMBbiK5nUqv+SIC2ala7zqydthH6+2pNqWgIzdWFDd7acbsn6Gu3ToDTJgFpx
	 UhgSzlgAz8a9qpiWKHHnGWf2CCZZ/w3EnLN0l/oUmclExqChWP2fbkUoiZQ//1+VfGzZg
	 F/PlRju7IvmpMNqvIcU7525vQxb8OOaiBZ+aixDO0Uc5ezzKmIEpbf1uMjULNnMv2Dwby
	 FiWm723YGxDbPF/2ASEKfP7oRHANUyn+2ykBDj3RFWl9rfpkbuRVzIba4DGwfsOkdMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726824;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JsgKkHVKY43iaPoXm3qFLsFEA/fHrhlX95dM0irUNlY=;
	b=el4Q9smZR6Ju43tI6hgSNtrr1U63EWXP4Lj/QsdRA0DBIp3t1O5MVGXyhe8a+C73X8Sd
	 2M+j1/d8wosoD0UwE0VnZNm2oGuJ1WohrNuLhMGf5ZbRJNTFgb3WHvnEhAbTyVyCTMW5l
	 EN12xcnAL3DfCaD9qItNPCwDRzOQ2hgCkAZusT4Axjoxdv6qrCB7H0Ap83JVLjjdf4+q+
	 OgeZMYzQ1yZlnv398YWJssBF5d4eQVTxA7QVYTWrbLhT747kdEZevYWJCUo50rEImMQuw
	 obU8VhBcGWxPjYIX1ggkCYS5qBs77BALBM283jO+lHRkajt9Bo+UbOi/jnQLijQZYfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGt5Bn+r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A75660A2601;
	Tue,  8 Dec 2026 10:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGt5Bn+r
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796726824;
	b=cGm3A+ipTCVEuWHiJtQIsXEj6zkHs/irc0XGRMQb4FvNshna3rYtXucW1WFQykqMidbh
	 uw3zZIjIoyvDfeoGgCMXU4vD1IyI8jfPHH5oMZXHFMDvTZi7sKTVjhmVaNZ1VK7G5uerd
	 k9el/+iej6D6vTfJv5ssfGq5vkHgb+fLe6wiYkfq/bQLmRBnqgTzvDM1Xg3Lv+ty+HgdQ
	 hR5bKhuMR9uHOFMMlPinGjfsddJllx254aYLA1iB2ODiL16SFekg9JfjDQhDaWcR/JIus
	 CehdHe91fWJX0aNIh00OUQZHwVjD1mBlq9hcnMfFU5SKnSrdPR4NRViDUyTCYc+UVPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796726824;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JsgKkHVKY43iaPoXm3qFLsFEA/fHrhlX95dM0irUNlY=;
	b=g04P+qZyCbvQWCvxG2uIEWaKheO1jE7QkaKF1kHhlGYlW/FdYHQpVnrUpYDY/afxi0UA
	 G4LqOp0Fi7dg2ZY9u9YWJlSkatP9lj1bG6srZ277P4myH+Eco5lTthyeOQsMTVfQNq/hB
	 eW7DYk+k8eQJ0ykadumJ4bDlhEkiKdkqAorvBsgtNmbA8URgzFp1PbpFVbGxNyUZRF2oc
	 YiyNh5yK/kEBLRSW8brds+3971gDXFDQCZuuUK9JmO0v+6vuZOnIMi2i16AKkeOBsRSgj
	 HlZbo62o0nSzZEpVYD7STyR/eLMLEEzHXTkofbrxVwqERaAb5HePihPnN7FHlg7PWnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B60551F00A13;
	Tue,  8 Dec 2026 10:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796726824;
	bh=JsgKkHVKY43iaPoXm3qFLsFEA/fHrhlX95dM0irUNlY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bGt5Bn+rU4AsKCDr7yuu9Y6cZhtNzdMPXpHlNRvLI78J5LvoLoaKPLg+4LN/CTOFm
	 gVvpmyIOQaHm2FwE0Nl6jYknd6SqBB6n/wQHnfQvkuCvKzs4SyqYg6FboCyXuH5Ygu
	 c5gBg0Fk+UMtP2F3Cq6eT300hPtAc6Qh2u6iwi7bPncqLyBS3yVXmPv4jhclVbATFq
	 ioFh0p/AL6Iw6KlEwHLAhv11D6u/0EfKqJRC0UCWf/7k2N0iViTBRkUGOU1jA4Xs1g
	 qiI3MD+4WXvgxUm1HZS589kidw1dwDOs69W/s8x2xG93Jvtc7a+XbYQNSCj8xppC0l
	 WKyqypVAIBu8w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E21D0512BC;
	Tue,  8 Dec 2026 10:47:01 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Tue, 08 Dec 2026 18:47:01 +0800
Subject: [PATCH v6 5/7] pmdomain: rockchip: Support active-low power-chain
 status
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
Message-Id: <20261208-add-board-ok3572-c-pmdomain-v6-5-600a5260268d@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796726818; l=1094;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=Tl30IH7wPkKggK/XZFfvXLJpIyR16V02Srl6UUaXCYo=;
 b=ttcVh0hAqG0MSFrh1toEMN2SCAFTv82Wovt+/tPcl9tPNQMOIoeDHverhZI5s4Slk/1fyxHh3
 eHfv++sWM0kC9BOGgBxPI926rb/ekkCIuh+S1sJMyjT+r1Qn5aBs8eL
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Reply-To: 1579567540@qq.com
Content-Transfer-Encoding: 7bit

From: Cunhao Lu <1579567540@qq.com>

The memory reset sequence waits for the power chain to come up before
cycling domain memory. RK3572 reports completion by clearing the chain
status bit.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
---
 drivers/pmdomain/rockchip/pm-domains.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index 7001b19c5414..41ea915c77cf 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -66,6 +66,8 @@ struct rockchip_domain_info {
 };
 
 struct rockchip_pmu_info {
+	bool chain_status_inverted;
+
 	u32 pwr_offset;
 	u32 status_offset;
 	u32 req_offset;
@@ -558,6 +560,9 @@ static bool rockchip_pmu_domain_is_chain_on(struct rockchip_pm_domain *pd)
 	regmap_read(pmu->regmap,
 		    pmu->info->chain_status_offset + pd->info->mem_offset, &val);
 
+	if (pmu->info->chain_status_inverted)
+		return !(val & pd->info->mem_status_mask);
+
 	/* 1'b1: power on, 1'b0: power off */
 	return val & pd->info->mem_status_mask;
 }

-- 
2.34.1


