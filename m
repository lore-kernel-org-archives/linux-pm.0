Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608259;
	b=1z0DcfPHthWate9/8LcK8ucAwe2fFZqTsgyBBBaBP0NMCj4ZhyhH4RqetRqRDTY4bpfK
	 1dHmUvpWKXo8iBfuEvvnI0mxFW6IU/mHDNfedrIOr68wlP8qF96SiCQjIHSylGi/GaXDF
	 5Zc8DfelRAUHWvJCRfib3PEpK/BHeK+0TWP/NaEmnu9csc49QU+/Q7tPeO/YGz0Y+tcUi
	 Vsaqp5KPi/JvSUhZEI/72IKqDgFcWo7vrt7Y1HASByjDMk5p2jz63U+0qhVYfm5nFaIcS
	 TiKYQxtgXPcE66RDUmPulr7drk1BSqYjyNk1pDwGjHoQeBRp7yMcGZNkuvBk2uR5XSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608259;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
	b=3VqOl/vw9NtSsn/EuiRtUUarYl2PeBtwiYvwjPStUStlNo6+9DRrF0NzzC8fx+cyutpg
	 wAG95Umz4Tlv9E0nHYiEoNQht7YdQpYy/0r57ilg7CtfpcjCJcTY7uVqiLWW8rr8ToiLD
	 RPk251oOYR61Cud24aiNBjp7X1BtrcBShplvobb6bGTA3/iHzuPgky7/2U5pBRetefZz5
	 zDqT56QUIfWac0Jp8vFuYyTjCzbdV0i8OAhXkN/FboGZnINIkQMCxs9d0RKGG3BFubDIq
	 dYxICsMkDcN+D+5jXj3gYFyO6u/eQidIw6wP00xHYzPZsHM0Mk/kO5LsuOMjsIovB3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dba735RI;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mcMk32Cw;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F2A606A689
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 01:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27F2A606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dba735RI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mcMk32Cw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608258;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
	b=Dba735RIIwI7CSZTSNuScIGyKrnhqyXWpiFQkgwEwJZnvTPnMIqma96UTCx3w8V1eteu3G
	dFr/cQV3ECPVLSgz9m8bXYxB0KaRLHlok0DuHcBYmbt77z2qhHe8gmDbzkodQ9oi6NSS1y
	dJqI4+mpWaBmShtMWLjL44EJPz0ROhA=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-30-IwurYrpsPBCT89f5EBJsBA-1; Mon, 7 Dec 2026 01:50:56 +0000
X-MC-Unique: IwurYrpsPBCT89f5EBJsBA-1
X-Mimecast-MFC-AGG-ID: IwurYrpsPBCT89f5EBJsBA_1796608256
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9213659143bso59506446d6.0
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 17:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608256; x=1797213056; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
        b=mcMk32CwvG6MNzIMBB/r5Vr31iBjrm9AIqLQKYofps5DPjPG4OhwVmZFbjHbWWmE6p
         AZw0xjVNofGs/vw9cYSywKxi9PrHKSsW08X3atBlCvegSjbVsgGdryR3uZQRioUlCJwm
         ko9KoRu5OAz1vmet9iT00zbc9FZTUT1cWvQ7gI0N8XlOVzo8pMh30Qt3QDJwXFiyN6CA
         B7gq1+dHwmfztE79ILhlOUWBDsUObQYWIrGQgYxmsVwG+ztdKMyK+V83JD3GgPrBfUxx
         XdcFpt5tIvn1OnqUsUSlSPat4f3Zyzvnh/XCDhg1G7NsdylKzgiOxfQB3F1uOu8YefYK
         W+/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608256; x=1797213056;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IqJ/I3SBmT+TlF1a1ITrU4MQI0I86wIjm69bETpMeHQ=;
        b=aGWXwqJO8c7FW+3LHZHIPwE3ijAkAz1X1vAopMQekiTq5uSWH/AhfQ59b4q7mrweO2
         6NV5I9FXKQUgyr/nIFXvgo5yDg1jv971gB0Og37LgjVLAPcfOQvwgBvm7MBgQ6Q6E/FH
         b+zExb6Pfs9wsu9d4ApoQQIcrQJeEV5SPP6kWmiWSUyVVL9+4yQZcJGokpP8qiefmviT
         LXxUkIRg3OpScoEijY8UkpeGhXfXAPCqyvOu9ET+eMMbGMO1652twwgzzFZipSVmJcCV
         AXE3azc8x/CT2+6zOdTcDt/59YH69JhS3J5WYr10CAVbhrTY3gVOziKu+rWVAApI+WXq
         01qQ==
X-Gm-Message-State: APuU4Z+zEGKpe0LmZadSBxex9LwxyEQYQXVdXlxrYZimDS9jTszc5bJB
	K9dpLdXggixOwB5ypugGCxJPu12tCcQ8gM7T5pdz7UwxEhCCmmPJCp6Ashc++beqgMLrbSjFzaT
	FcdGsXGVCTAZ00URTkzCF4jYTtv3vLvY3SnLns4zLqm6KyuE7gmNEs6RXYPth
X-Gm-Gg: AZFdTZcyLGqL9dgvicEAVwzYqrDs7DcVpNuXVlfwaviZOO2Cxq9tebDYc5gvlHnJrQE
	HG7TBD/ld8vFJM7P7kWAri2bCYdeA8x9jbaktjgdaJ787TS8CpM/L3F/q1ljmdFgHgyGYhpUNFF
	v5nMN8E3yXlzVNwiDn8ZYb9Lacq16GpliQQMHSjnUkM7MAImPYUg9O1UaWGvlYTTZzbwzQayvnv
	P+yOv0W6Z4pRAnUHXQqvXraaKtcg0H9UACakp0mnwDmOLQ8NbbHFj1HprNqU8r/2ZgYSlB5goIM
	Ke4g4oiwe5t0hO5uu9GxGDA+RTC5Z7AUQbG5OsKPt0Wz/gi/u11HcWKgz0n1qYe4qorSFJbxkdp
	AV5+RKpjK7oZcZH+WK4W+x/fQOkihrPKZf4Ov/8KEv0PY8qHG7/o6nImJm6NG6mJ3h/OPuz8AfK
	6ZMcuIvWok9wUzZhDucfKuChzFOkgUKqzmxoNG1Fk7SOg5CU3W6ENtvzOh
X-Received: by 2002:a05:620a:272a:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a82676d15mr1277874685a.11.1796608255662;
        Sun, 06 Dec 2026 17:50:55 -0800 (PST)
X-Received: by 2002:a05:620a:272a:b0:94a:b4d:b085 with SMTP id af79cd13be357-94a82676d15mr1277871285a.11.1796608255060;
        Sun, 06 Dec 2026 17:50:55 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:54 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:41 -0500
Subject: [PATCH v4 8/9] interconnect: configure all providers to use
 dev_shared_sync_state()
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
Message-Id: <20261206-clk-sync-state-v4-8-5990a685ecc6@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1245; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=S31xnCOz9xauZ3M+xN4gwMnEe3rDF7yPNUYA47ZAChU=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBG6E7lqzJax8+9aJG39x65UcOSYntnTlwalnbyx8n
 6CbzMsg1VHKwiDGxSArpsiyJNeoICJ1le29O5osMHNYmUCGMHBxCsBE5i1lZJjZsudh67SN1RzL
 E2SPHY40/LqOv9qKcZr4/+j0FfrhD3oZGRb0OzL0XEmb6ba9V7nRyGH+fOd9G1a9kA8w1nadxdz
 PxAYA
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Set in the core interconnect framework a sync_state callback of
dev_shared_sync_state(), which is used instead of icc_sync_state() since
a single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core only
allows a single sync_state callback per device. Rather than have each
framework install its own (mutually exclusive) callback, the clk, icc and
genpd subsystems all use this one shared callback.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/interconnect/core.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
index 88b9f5552587..ac719026edc9 100644
--- a/drivers/interconnect/core.c
+++ b/drivers/interconnect/core.c
@@ -1203,6 +1203,10 @@ int icc_provider_register(struct icc_provider *provider)
 	list_add_tail(&provider->provider_list, &icc_providers);
 	mutex_unlock(&icc_lock);
 
+	if (dev_set_drv_sync_state(provider->dev, dev_shared_sync_state))
+		dev_dbg(provider->dev,
+			"already has a sync_state callback; it must call icc_sync_state()\n");
+
 	dev_dbg(provider->dev, "interconnect provider registered\n");
 
 	return 0;

-- 
2.56.1

