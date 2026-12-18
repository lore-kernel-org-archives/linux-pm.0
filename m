Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797584703;
	b=ZUqZ+19W37ptv38YX5fyfYueI2/Us6aPyKBQIOgSa4nuXgsvRjbbtIMyq3NjT+hmLwhm
	 wF5uUBvYdnrchQOPsDOpB0TjlHMV1jLnHaxQVOErUBCVayB4C3ziQr5inHseCGSAjNBO7
	 V16LcmZx1igeEmBCEGTRLI49VjtSZMA3elKOyNcRO+RfJGjflh8U55oosfSFnTDtcB/jY
	 2rqM9n+rOUPnem+NZD6KS9JOiO3CvQuIeLSr1KxbAlnrjzJdUq+Knn6/RJ8MtG+vq1nZT
	 dBkURUei3U0MRAdaYpU7Tjs6jUxeBvEh+kiG0Zc7QCJKp7f5K58MOHcF0DGQoIr9c+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584703;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FHAVK3TrOncFcrdgBhpKJmZtaZyJaqNW0TVyCoq3uX8=;
	b=JP8P2PZZB2bU8ViBues0JOwputKy2JzlJ6OiSnJh2s1yje1sIu+CiA4BR17QHeSlLw6Y
	 TPkn6OcCuMc4+Zf74237KuuX4bUH0AtD9hXKkI6y6vg0NlSxneIilaH5a+YAZq2i+ae6y
	 eDVD77fLWsjBVL0bKSgX35xu9a8EsxHEDKNAGPpsLoqeRG3vxVokLhkwVJFjyl0KX7iu1
	 Dtn2SZ5s8mPhUzes78bhYkOFMqYao97kIFc/2rjf9BFzwKdKQeTbQzhAG/3gM0Hd/TBK9
	 6bP8WVlGnmeQIe5hlrI3VXcXle6qaqjEsndiTVEQbayaJfZlnBNWcYA5DhVXijnm6jA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U9m/gd3V";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6589606A685;
	Fri, 18 Dec 2026 09:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9m/gd3V
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797584703;
	b=igM+hlkGeaRVUWeiG+l+PYJ1845WrqTPLsNIe8icN33MBT0L3VVLW/vdARpsuY+pS9x7
	 JRhsA9YrxnOokJx0I+ywBLFSSXmjtMDA5J6t3vfSg9wH6fOBLGzXIgRhCKkkU/1Hihj39
	 s3/UX33gB/Wt1bVJvnxXzr0rzj3bzIEX0e3AyY1NaRD4ey5Fkdw7cEzMVFR4EzGWpt+WW
	 L4DOXYVZugPVQ5FuCcOFFEqJp0GNZN7uO24HjefmofoeBWwZhfK5XafiKAQMlIh1jOflV
	 FUI34IhR8fYgXZjMqrf1XtF4wKbMXOke3xTrXHvOWA0pCkSK7nxhUYLOWrxfYbbPnqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797584703;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FHAVK3TrOncFcrdgBhpKJmZtaZyJaqNW0TVyCoq3uX8=;
	b=oJSW/mPhDy8OEhaBg9lptEtEme7prPqO2Oy8vY+zkfi2KENqFCck7j6cSQs+/Iah3A7n
	 XmTJF7h3n8EiJRzNi3pP2yifX9mIcOf6o57cWn/iD8inq/xYW6NU0OvkA0iP7rBrvnOZT
	 MKjt1B3ebEdE9NS0jjQIaGOBMGuGCtNHa/BTJHR4I2UrxHVqwqvGA3NsEUMzLw4Ag1eAD
	 zNLeKUnDo2adfZcd/QGwS6lDSL8K+gc2gHBkYJSVIB4c5JrOFfjM8l9ujt2bdYbEA33ES
	 8RyQM2r6M8AhUN1cRCSr6zdNJkdkDS4mWVghZHuCHPW0hH1Jn2OggU9+RdRMGMis1Wg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F11091F000D9;
	Fri, 18 Dec 2026 09:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584703;
	bh=FHAVK3TrOncFcrdgBhpKJmZtaZyJaqNW0TVyCoq3uX8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=U9m/gd3Vw9fKN0+rvPcPMYMV3vF9ip2JYpwqxgY3UJBYf2HF159hxOvUVBlokrWds
	 4jEiICOnGZ41qzf41/NLkTjndP9A2Mat+Oaag9uqki74HQh04bwkIb/SCTc4lFEZX1
	 NwY2gi55LxDiNI9JjG02FsAmIfp5Bpq3loTaP4ArlkB6UvuuDC4KUKF2CaCy/pJmyd
	 GzYiJL2ckB0+H0rkks7bIym5IC1te4NVvzxS5ZgPHO+Ff07DpDDYtjd1TaFJRVcPhl
	 VHKwjvpO4z74AjnndYxORX2NRrSHwfBFkMdp3zM3iRC0xb/q3G/yUad7UmMY7Mr5gO
	 Heg/xeCPYGd+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3834D528B9;
	Fri, 18 Dec 2026 09:05:02 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Fri, 18 Dec 2026 09:04:34 +0000
Subject: [PATCH v7 5/7] pmdomain: rockchip: Support active-low power-chain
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
Message-Id: <20261218-add-board-ok3572-c-pmdomain-v7-5-716d4a7448d3@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797584699; l=1094;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=XEMANCRUaBlNm5G1psf0lCpp7mZLEVJ43uUCXekGlpU=;
 b=JaDq+OHza0u5rwo+6v0eBrSyGL4yzgAO3K24pv2TdDFyBEOPMBqIOiWEjmFrdI8qkjBoFjAcL
 emq8qTDq4yhA9IzL65WoYk4HPXyrLlWDrhf/GMdKN1Eud6FOv19idfm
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
index 2bab09f782a3..75d639bff153 100644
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
2.53.0


