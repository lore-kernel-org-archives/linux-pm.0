Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608257;
	b=LtuYlXG4IDLx2EKDR9EkML3S6eN5Ha4dGrcYaja9ztKgfRz3Rh43W5SPgdnLebeV5Ry3
	 ElMXCG4HeeCWgiJYk7WRD7gHTcqBcpcFtSwgrOnmNUGXxx/pTdfmy2OeBABAZFm/Nl9o1
	 vt3FM/bbdY/2VzT11p2rGcPjFoKiOjPtfb9+l1Pq9GJc+21Axmh4/cdDgCASd37Ml4h2Z
	 MfjxVQJ4i0y08tirUuR6bjAa3EAsy+oDTtlU/27VpO2gryFG6peSPIVIwZ+8V+seuWnqb
	 XpdG5TwyKROHgYWKo+GnYqNZA9y/unLShOEkJkx3pSrJeUf7NOilSkGX27M5J0Vp/5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608257;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=HNyr6X2haR5CJaoXb8/PdCYxYwCxqx6EG/HzkV0ZAf8=;
	b=igLM8TJu0gVKFevMxb9LaxFWyQcJvbcUoEW23vq2dOHhSsBq5ROvyO5EDaBAsCrN/syO
	 cIiLZQuzBo2hlogN/z04ziaj7A44Y1NHX1QtJah/f3eEnZur4tEvjo5+45XVNidq3SP/P
	 4ip9woO+WOVtWzrFVQCk/Qw61UoAssHpYIUWS2SDqlLXE/mqnihLtRPCNvN4TRAjG3oKA
	 atmAip9ak4jgYAT2ucY85VMvlDAmMtS45AhvqfkSu3hV33mlG83f6bgUpFg/KKKGspw4b
	 alsNwpHpaqK7iGWVALT7W6ZhRwEDFBHpH72t48rc59BlCu/R61DFU10BFLsA5OuFUAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dVYfA3mi;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KPdH8MQb;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD07C606A321
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 01:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD07C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dVYfA3mi;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KPdH8MQb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608255;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HNyr6X2haR5CJaoXb8/PdCYxYwCxqx6EG/HzkV0ZAf8=;
	b=dVYfA3mimnhc3we+ZHMrFkJZfkW6UpXNxNwldvcKRTyu2cByyD2YhGAfZ25OGQdtFXthRg
	5gYG9PcupkOVIHpKBa3Dq5jTXbhijKVNzesm4tlBDadZki2/Rq4+VX1YogVAvslvdNCvrV
	pRnZpBn+4MuRge2NfsLdeBIyU359UxU=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-249-chjdhqlxOU-nXcIfLpVu-w-1; Mon, 7 Dec 2026 01:50:54 +0000
X-MC-Unique: chjdhqlxOU-nXcIfLpVu-w-1
X-Mimecast-MFC-AGG-ID: chjdhqlxOU-nXcIfLpVu-w_1796608254
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f37c94ceeso690575485a.1
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 17:50:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608254; x=1797213054; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HNyr6X2haR5CJaoXb8/PdCYxYwCxqx6EG/HzkV0ZAf8=;
        b=KPdH8MQbAqj6PC942Awv4SwoDp7LCRuBaPoRasRPpRmk08Wl/aFtdc9I4EEC34H4i9
         xmpR0txJOnKqU9uHaTUsGD0yUuJbPdk6qUV4dnikLuz3MSYBOCbLgPoVwjo1r4Fug3bJ
         SJJ9vxrU5mPuDFz8D8YSLnCmDVKWYpbgqKQEr0aXCtFuwo5hpPYQzso0TvDi1itNuUqX
         T1WTe5KDNPT0WNe/VM+sXlHQsSI25PSf4FdPaVThiI0fkvUz5cqbIXlJvpZayct2O8FA
         jlEDRFgvZyn1L5hd8ualWWVvfNfD88ZmskSKGEN1ECNAvkZaL3EJTYkfMlaQRLPBCtS/
         v7yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608254; x=1797213054;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNyr6X2haR5CJaoXb8/PdCYxYwCxqx6EG/HzkV0ZAf8=;
        b=Wg71jDocSMbeS0UkyA9najCz+SnLgZvHiJBjKlHdkvgyzrmratUR15PYQJi11pilqj
         TJW2ehvCmV7rUexjb5jGzHRJaohWTYR7tZFQ0ZEQILu4XvvecK44FbQawlrk6RTITkE7
         /brRu0ydMh78k9mX+9gzxv6fY1SuSp1Adxz1dlb31/EcvwaajfUcpuDFTTw5kGxpR+nO
         9oeasnoHj3QZoG9aFIpgkUSelwUpctIYrfTw/ZYJIzHDrNuqZUTqr8144DqcWI4TySbd
         wbrrDO+cAWNmtUsVFPuBzACa6fpR6Bs10mALaixbLGYq6MvoYdYhiEwnxqVUB8Lb6+mK
         YjLA==
X-Gm-Message-State: APuU4Z/84Rqquv5HoHgxQ+q1/JeYDneztyfR+NOgeGR84jfMnKNIwcvD
	jOOtiiHHfuDu7pNWgE62WF6g+YRwxlRbDygGpxwNw+xBDw5Z3w49ForwArWjdaOaRsiKgREvxhn
	IaVLGnzuLSXv0qIz/Kst/zdjTrtIK3AhaGEJWF9Buy4kzQv5LhAJdTC2IQ1Ra
X-Gm-Gg: AZFdTZcJFu79wSuAYWg8UctBk+ihiGtVzUC+vzPipQJSnMaEIFuiPz5DMTSVj+YQKlu
	Lhx9EI8MLoHDRqh4oEPjDNGxs9JNQCKVaz6Nl+1cQxdzQ08jjtkB8W+NHeywcF+LZP8HjhilssA
	AiRaodpK8un2Rs0JXkp084HkDNf6XdsUvdk4fyh44bj83pSRXoFVWdviyY1vIyDYSSbiFeh4O7o
	67FFgDa144mr6HfZ8KQb4h86ELrpmP6uuwyaX+EIGd+DwnmiTw86KXzHH/cUPJj6wg5zIOA1190
	tq7HbZU2Kn1CSKLQaIF1r2ResUVHIO9kYBTECF/G9K2F/Zx/CAGiiKtrNgwVGQrBpqr6u/L/cZx
	rvbba2TywIFyRe+e+TEgW6k50y8kQ43h4WJcpjO/fndnlxz09pOVYrebjs4ntKbpe8CjCQnnDOV
	vXTDprWp7+LBoyQdfvnXwG0HQ4tLAAgnvqq0DKlsq3lU1zQZqZPruOBAwo
X-Received: by 2002:a05:620a:4515:b0:93c:290e:9e9c with SMTP id af79cd13be357-94a722b43cbmr1801600285a.16.1796608252078;
        Sun, 06 Dec 2026 17:50:52 -0800 (PST)
X-Received: by 2002:a05:620a:4515:b0:93c:290e:9e9c with SMTP id af79cd13be357-94a722b43cbmr1801597685a.16.1796608251634;
        Sun, 06 Dec 2026 17:50:51 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:51 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:40 -0500
Subject: [PATCH v4 7/9] pmdomain: core: use dev_shared_sync_state instead
 of genpd_sync_state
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
Message-Id: <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1510; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=uzMHl5MZyKtxr8gPOgJr2tVyJj0W4Jbqx/CGS2v45oA=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK7/ufFkmQZzsfiibaWbGtV3WG6u/37k9ayZq24cP
 8qV+fZ6eEcpC4MYF4OsmCLLklyjgojUVbb37miywMxhZQIZwsDFKQATKfZgZHjXsvTvBwFTTXtj
 vVmzbd5GeS18cPGT86efVYr9S1iv8QYwMsya5XZ9NfPbhP+fHRoYZ7HVTzynnHhGPe9dBec9P/a
 lkVwA
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Set in the core pmdomain framework a sync_state callback of
dev_shared_sync_state() instead of genpd_sync_state() for all pmdomain
drivers once all consumers of that device have probed.

dev_shared_sync_state() is used instead of genpd_sync_state() since a
single device node can be a provider for several kinds of resources at
once (clocks, interconnects, power domains, ...), but the driver core only
allows a single sync_state callback per device. Rather than have each
framework install its own (mutually exclusive) callback, the clk, icc and
genpd subsystems all use this one shared callback.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/pmdomain/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index fb40827895df..737ee89f849b 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -2816,7 +2816,7 @@ int of_genpd_add_provider_simple(struct device_node *np,
 		genpd->sync_state = GENPD_SYNC_STATE_SIMPLE;
 		device_set_node(&genpd->dev, fwnode);
 	} else {
-		dev_set_drv_sync_state(dev, genpd_sync_state);
+		dev_set_drv_sync_state(dev, dev_shared_sync_state);
 	}
 
 	put_device(dev);
@@ -2890,7 +2890,7 @@ int of_genpd_add_provider_onecell(struct device_node *np,
 	if (!dev)
 		sync_state = true;
 	else
-		dev_set_drv_sync_state(dev, genpd_sync_state);
+		dev_set_drv_sync_state(dev, dev_shared_sync_state);
 
 	put_device(dev);
 

-- 
2.56.1

