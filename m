Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608250;
	b=Gk4Uw2G23Ld9GbtMWrF43MEoi6ha1GIXNNHysEIk3vrloGwMa/S5U6d7VJqh1hb82/xh
	 twMRJLoiySrJ2wAzrI69bx6qc0OsErbDzTAk5MyHyvHS6aKn+N3XePBXs0A86e3d1AB8u
	 qmN0yyF+RLzK3+T3ruj/JXWrDXygvv/hE07cO3i4S+5zlSMl3HCNKv4o9Gt54c2xm1mNK
	 BpBBSzo7fSt4U2EAmnHzYKsi0OEHfxa87E1KxoHjCSlTr8imEZ91J55EmpoWrWzXxYwnz
	 gECkhrC1qdbGmP7Un4JNjw+fL8NTgjAfiKn8hkrafspTxDGoQ9sBEo/Y/95MDy23LMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608250;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=2dgixKsLJneFk7nb0BNEKURYZg870fPb8RXhNGbOHHc=;
	b=vCoG/KYxkS8oWnC+Z8pppsY8LTl44uQ7SnNZlevl9LMbQEq2SCWhRnDbNRjwpv3PssGn
	 6QXs/qxFfNk+3952qMoUoeUbEFlaWR9UIBkXotXqWrNaKtwOHNIrQHy827eQKut3qRKwY
	 oC7yj+i1nUDQeQJqNoKMDFL3DD+3n4mEcd2VdKdEsFMN7ibslWnmvDt/9hk2N8cRr0oAw
	 hz10b3+6vAVyxvvlD5JV+Ffs+GFHp+/KFM/cPpRlv7gfuJ9VYeCqrqv+69Bx+vA/BnAsC
	 TAV1ZPT0Lk8s9ndurgdImaiP5M5QW37hNLEdv/sGSU7QaUZ8z93oU7iyH9s46dK1z4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OVzx3CuX;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rQOG1RgA;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C79606A326
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 01:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C79606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OVzx3CuX;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rQOG1RgA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608248;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2dgixKsLJneFk7nb0BNEKURYZg870fPb8RXhNGbOHHc=;
	b=OVzx3CuX3ErJKLedRzzu3FqpSX3S6Ix7lQT0im6KB5/0Z+dKVcY1ylk54luaExqp0xbO1/
	AKDcjcTTbb+rXlWeDk2FA19ZkA7NW/1U7kqU6ZgoXxiTcVE6xXorOvZJaqJY1WI0Gd1BWr
	QN88/4S39PMj6NMo9/ria7/dHxPc8MU=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-389-i5tvzU-yPDe3D-D5KGZ_uw-1; Mon, 7 Dec 2026 01:50:46 +0000
X-MC-Unique: i5tvzU-yPDe3D-D5KGZ_uw-1
X-Mimecast-MFC-AGG-ID: i5tvzU-yPDe3D-D5KGZ_uw_1796608246
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93cb7f9bb86so538646385a.2
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 17:50:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608246; x=1797213046; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2dgixKsLJneFk7nb0BNEKURYZg870fPb8RXhNGbOHHc=;
        b=rQOG1RgA37QI/l0+wL96L0rYJPRlP8xGZMVFLGVe9aPRK3k3/uCYRLoqZvOR4+prIH
         K/eYke9KlqqTirzXZW2im1RLYFraOZXwJZ17jdi37JmM9p5xgCYqqtqEN4BtrIEYP40N
         4tu/flWJNVywVDJhJ9M13IkXGknDvwyj/uvfpNtgvt6iUywsOfTU7RiHC/chnoS2jphX
         Q+/ZqElJEed9q5GoQs8YRnctE/JgKgHLwct7TV2RUeyiyBXss+Y2lCWRBfjhmvIm6cG3
         3xARtsBrK/JZ3TPtQw3uu2EwPPgwHJoyQn5vjywi5WX47sBT6GLcNKfD4OuU101ybQ/l
         LxzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608246; x=1797213046;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2dgixKsLJneFk7nb0BNEKURYZg870fPb8RXhNGbOHHc=;
        b=Uip/kUeRCcUwkqELcQGtWA1QyoklWDrv29o1CrwIELL30RQ1TbYT7PrxsfrmofiZSw
         6j7bHp6FG/whNdaInc6BBhmscPLLOaxTTbOx/DFntFxUXNsZkTwykDOw4Mg0MqQr9KK2
         Muu9G07iufXERL5sbCUbkQXXVGO79bxzTRPC+IpIkmmln/ZRSrwFls0krEuxd041+JMf
         YXFXTxwjD8I65zWnwZvYXlvgPRuOylGRnEheLPnHWIgPJM2C/dYMGHDKAFAaSFvfZ0sT
         9ds1fRkGTAWbvFYtS8VhJ/n5xLsE9EcTlNztZMh50io+TL0/B7JJirtD8ZVaHnClnE9j
         Lc8w==
X-Gm-Message-State: APuU4Z+nv+gsur6YOa8Y2f56D42JZgA+lxWmtbxRSqMcaXOUr0ragwvf
	/D07qK7ehTX0efmYofsFk0EFoXlHXc+8sada+ErvM7V52kMnBQub+aXuvixNaKsAKp5Hx0XIgAE
	eah/MkM+AE4bd+qDSDpm/lWhBzkVjI4omdIUQi7CfmwBHT+e1cS5upeiZHdEs
X-Gm-Gg: AZFdTZfX79i5ycbkxlavR62vhKe5XR9NuvQojg93ilJdbCO4xKmGA99IWDPHI86FMTz
	EDuzph/7IFRA5HSMRp3UTgtMi18dIcG3KaMJecNgZtf81YGguzP6NYvFHlY2PZKyTKY3tYGZzsP
	EC6jiQD4WqUwFEsCNuS08gokn86l8pp3f8Y2QxkvCp4ZJqVoEo++BIXXtLKLZjfIbdSJNEQLSiT
	kmwQwrHl9B51S3S4jOSy9xwfjCY9zSmGPanM+rtFci0TO5aDkq2It/Hk+kWzJ/pUzvDn0ppKH5G
	wOqG5pyAkn2AyCMm6Y/yntWt33HfOsJjsFshGVEhflJYFUN4AcJNcDCAt6hz9HLDC/8bmrcbXQJ
	YSihi6WcB1EhDNCfqKT8+sUTI0g/4fIjsQ/wF62bYVcVQ88iU50UHUP38Ph+ioviOlQjrGvQsZN
	81+MytnBlR3wbpgo797PZLTFlg5pKZ7MOLtYa8pDooK81E4k5m0FIFM1Xa
X-Received: by 2002:a05:620a:2610:b0:949:71fa:5b0f with SMTP id af79cd13be357-94a82f1d96fmr1298550085a.61.1796608245653;
        Sun, 06 Dec 2026 17:50:45 -0800 (PST)
X-Received: by 2002:a05:620a:2610:b0:949:71fa:5b0f with SMTP id af79cd13be357-94a82f1d96fmr1298548585a.61.1796608245229;
        Sun, 06 Dec 2026 17:50:45 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:44 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:38 -0500
Subject: [PATCH v4 5/9] clk: set sync_state callback for all clk providers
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-clk-sync-state-v4-5-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Maxime Ripard <mripard@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1444; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=m9WMADNBpgy30H8Y0aUNrE2PAVybLrdGZDD6Axyxp2M=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK5FqS+RPu/hzacqqs03e/nZlurji+YFsn1NvmXFw
 fFs08VtHaUsDGJcDLJiiixLco0KIlJX2d67o8kCM4eVCWQIAxenAExkQy0jw/z5zOYSl9VUpmho
 cnPtvLDOdfVO0/t356+TNbr6lLtXlpOR4ZbAp02FKziEg6srOKeuWyW7yOCsmtisJGaTxqWsiSk
 JzAA=
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Set in the core clk framework a sync_state callback of
dev_shared_sync_state() for all clk providers so that unused clocks are
disabled once all consumers of that device have probed.

dev_shared_sync_state() is used instead of clk_sync_state() since a
single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core only
allows a single sync_state callback per device. Rather than have each
framework install its own (mutually exclusive) callback, the clk, icc and
genpd subsystems all use this one shared callback.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/clk/clk.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 2b983fcda3d6..574a2609a5f7 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4556,8 +4556,12 @@ __clk_register(struct device *dev, struct device_node *np, struct clk_hw *hw)
 	core->dev = dev;
 	clk_pm_runtime_init(core);
 	core->of_node = np;
-	if (dev && dev->driver)
+	if (dev && dev->driver) {
 		core->owner = dev->driver->owner;
+		if (dev_set_drv_sync_state(dev, dev_shared_sync_state))
+			dev_dbg(dev,
+				"already has a sync_state callback; it must call clk_sync_state() to disable unused clocks\n");
+	}
 	core->hw = hw;
 	core->flags = init->flags;
 	core->num_parents = init->num_parents;

-- 
2.56.1

