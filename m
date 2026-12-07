Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608242;
	b=QC3XL5p0HU1uvbZ6Edlcc90JBMc8gvCK4/+wbK6cJVb4hXGefjBW/Q5HcgzzcXwRAeWk
	 hn5VwbUDuVVHtMsKlUacbLmQyya745xaxU89wTYFhjAZZSDaJhmY9SI7rzVuODdKVmjbz
	 0WOOQ1oqG2V6u0hKP6QnM88eN609+i3mkQnN32pZPwjfs0KuCpAa+iBiT584oj6ic/sle
	 nlSvsAbxkCwbSmGe4xXXCtNR1xafVF4uq/YKEG2cjgSHmNlo0aprXB3YUSfK5frif82dc
	 10U7iDsu1bMmPMKQYUyuIwIAIm3i+MituQPG/TTC2YaukXO2sEMK5fB7mBm0gd3WSXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608242;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=XGFTSd83bkKvF0P9aNf8K+bov5Tb/oa3VibBEWaC/Gs=;
	b=n6Xo4H3i53a0HlTFhAZ336XfhkbVcLDCHmTxaPJr0JFBI76oiRfi5OYFSj5w2+O40jCg
	 sgch5vfcYcsaGXfGGPAnOat7ZNfmBTf2kdh0UWBpAEFNtmRAQAYk/v6RVgWySHF6L922y
	 IA7hYa9JfDA0kcgkH1QMHK+FfvGP/G8VOHjwpoH+J/YO7MbF8elzqYQVrdiyrOlFGQBeK
	 7zcGcR+3BTM72zmzz13Xn81M+0ewPuHyz8UwtFqkhtH8KfLUqhBTdxI2XaOsGQgDNFJQY
	 jgxhszF3IjqUNQgQEUqyckNV15L4OaJ3RDF0068bc9423qKqlKY9YW/n9Rsy5lzAtOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TVsWRxCI;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VTalk33i;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0061606A322
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 01:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0061606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TVsWRxCI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VTalk33i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608240;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XGFTSd83bkKvF0P9aNf8K+bov5Tb/oa3VibBEWaC/Gs=;
	b=TVsWRxCI/oAVx0Ubq9GIrmsaazx3/annnlsAxlJ0ZMqNFEhir6UEqwfyKiVeHN9JKws7c6
	l448KPS+30DJeqnngYdV3zAUsLKfYRMPel0C4ZxYM4vUgxCVx8Ji+9zPLV/TxgNxGSljvv
	EDbMJvqNvHX5g7/iAWD9cOx3+ahY9UM=
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-279-P7TtwQuoPqOLxjT9O7IRgQ-1; Mon, 7 Dec 2026 01:50:39 +0000
X-MC-Unique: P7TtwQuoPqOLxjT9O7IRgQ-1
X-Mimecast-MFC-AGG-ID: P7TtwQuoPqOLxjT9O7IRgQ_1796608238
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-537548d4bc0so74396081cf.2
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 17:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608238; x=1797213038; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XGFTSd83bkKvF0P9aNf8K+bov5Tb/oa3VibBEWaC/Gs=;
        b=VTalk33iJ5tp/CdtC8OHHB/NMw+qFAPdth/pqEZy6RMqRv5so86WpU7o/3Hvns8Y/L
         viDxGNVIqRTDUjtU829cnGjklCIw9I65oLzVgzzDz2zX3NPlj8PJY+Cf9/Dp86685YQF
         rukXjLdraivb+QKZwWEYeXdMoMHRfefoh/BPZFhLpTwKcBT+MAyymGLQ0KzMNF8SFbU6
         z+BmD7Pu12PLrN6YZk6Rcush82Tw5HmiBYqmgnzcMt/ILuWs5aOVSa4oEvUQpVFSptbp
         1XAJ8sO3sHfB+AwYDNq8b5ywKTScNJMVRbOolIEYcesmNgV/0YEhM53lbr9HyAYBAcgr
         gNbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608238; x=1797213038;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XGFTSd83bkKvF0P9aNf8K+bov5Tb/oa3VibBEWaC/Gs=;
        b=pHXD50+61mbClN240Fc3UhDqQ8Hcupr2ecQRnohfk/I2ok0/Ktm5Lop928lW9vAY8k
         c+N8lzrPwGswXx374atOn7TS+Owku2R6RebhdRpKaEE26IzPasL3bEwFOMENcHb8VFT/
         ys8+WFyjGJGZzhzjficULBaOrDPJpTgAHvMoHIR/MoReKmKtwV99TFsib1r22ANGvgAL
         92WBjGRipY+AIcOM8drR6ajTGxJ9m8Ykj8eiOWDShl2TpKAzuEIdsU9A5hPmE0ehmadI
         ZpdDvhRwcC1gI7ZWdGxOxjbG3dFqPcYssMmmZMg5cjbFmOTB56FvfhnJ1BFROcDwJGho
         lCnA==
X-Gm-Message-State: APuU4Z+xYa0vNyCW1H85Qfw312IWREkRI/yrtYnJ4TlwJA3Wtq4RMunu
	/lS2mJGR4onYipG5yW4Okgi4qNnX58jDZAmJGzV5af7EdD717P2njdWkfKU+zOSfoy1rQv8h/bq
	IHe7sAD/7z4ujfD7yeS6OBBB0W1nhRb9xwYbpRhbPLDEwKSH+KxdduPrB6qV7
X-Gm-Gg: AZFdTZf7EZ7RQ5g8Lyoe/7NNTxFj+YwjV5/sm1Xjhh0iqjfk8nnxB4lYc6enwHehEk+
	e39BzDWuKhhQ83mRVVBHt8jCKNwR4+zbw5He4+ZbWF7m3PwrX8cgrRUFOWvySftPvuajMzmLR/x
	CuRydoN1nrJLQV1UPrYlWcBRROKdfpNXkiySAlHZBf0W7+YkntSR6rhUk9mf7igSCyYd8CR8+ox
	86TabPBkoUgSM3Sg9JfUb95dSZo63tTL0XqWbEEyXMlu0mtC8KkFYu56y9PmRk2gomJY4Jm/xMZ
	HX87PVRGFUnEhsaYE1ZcdyB7zwfKjQbhM3bhrSBmyIZIXvPRQf39dd1WQrsIaIvGS34jmVwsFTs
	IR4Gybh5SVGR57rbfuepmcB/6BzRWEhqUZtQ+GROoW5W/ExShERQlp5StZrpSUtXu2zq9y8xNi4
	PjSWQWFNsuFpq3rDSFyfVi3ZACzjWaThRBOXQWJwrQ/q4XTfvsfhS/Q7wG
X-Received: by 2002:a05:620a:1330:b0:93e:c12c:fbba with SMTP id af79cd13be357-94a82f283e8mr1411791485a.71.1796608238581;
        Sun, 06 Dec 2026 17:50:38 -0800 (PST)
X-Received: by 2002:a05:620a:1330:b0:93e:c12c:fbba with SMTP id af79cd13be357-94a82f283e8mr1411789785a.71.1796608238046;
        Sun, 06 Dec 2026 17:50:38 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:37 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:36 -0500
Subject: [PATCH v4 3/9] interconnect: allow sync_state to be called for any
 device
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
Message-Id: <20261206-clk-sync-state-v4-3-5990a685ecc6@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1865; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=ssxml4z9AFw9OW1Xb24UdjP0MBOdP1Zmnnk6jU2+2rE=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK5OCl1y+Nz+c1tviq8/EB6olMQp+fuL+MJXEmuXz
 +mOXyW1tqOUhUGMi0FWTJFlSa5RQUTqKtt7dzRZYOawMoEMYeDiFICJpC5gZPhYvHBuLK+tNN8f
 rod/2q5dXnj3/+wWl6YFiVqpfx1WTfBmZOjmKOMVKY1kWSCSdOzE7r2bZqa+kzT1WbgrZH7XhgV
 OJYwA
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

A single device node can be a provider for several kinds of resources
(clocks, power domains, interconnects, ...) at once, but the driver
core only allows a single sync_state callback per device. In preparation
for allowing a shared sync_state callback to be installed, let's update
icc_sync_state() so that it can be called for devices that are not
interconnect providers. In that case, icc_sync_state() will return
early.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/interconnect/core.c | 28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
index 802f07e806d5..88b9f5552587 100644
--- a/drivers/interconnect/core.c
+++ b/drivers/interconnect/core.c
@@ -1253,12 +1253,30 @@ void icc_sync_state(struct device *dev)
 	struct icc_node *n;
 	static int count;
 
-	count++;
-
-	if (count < providers_count)
-		return;
-
 	mutex_lock(&icc_lock);
+
+	/*
+	 * icc_sync_state() may be called for any device, including ones that
+	 * are not interconnect providers. This happens when a device provides
+	 * several kinds of resources (clocks, power domains, interconnects,
+	 * ...) and a shared sync_state callback is used for all of them. Only
+	 * count devices that are actually registered interconnect providers,
+	 * otherwise unrelated devices would bump the counter and flip the
+	 * interconnect framework into its synced state too early.
+	 */
+	list_for_each_entry(p, &icc_providers, provider_list)
+		if (p->dev == dev)
+			goto found;
+
+	mutex_unlock(&icc_lock);
+	return;
+
+found:
+	if (++count < providers_count) {
+		mutex_unlock(&icc_lock);
+		return;
+	}
+
 	mutex_lock(&icc_bw_lock);
 	synced_state = true;
 	list_for_each_entry(p, &icc_providers, provider_list) {

-- 
2.56.1

