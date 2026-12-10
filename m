Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903837;
	b=d9QdpGq5rSmlM0Lki3Hl2p1dlrF6IchVyj0YxOwaL2w0Y9jjY5CEtsAl5pJjJ8vhzT8L
	 044i8zP1BkXZj7WHy6JOTo0roP2bFtX4gf6ri148U+qu3itLr9F63xngPLHapPaBgDWel
	 RzNI1HmJ3fC/3rhGYrUqYOB6DGlt+v7sRiGHtZVUabjYi66PfhZDtrcodolzQZEn/fsuR
	 urSbzATzlE4IdzKnhfn4Cvlj0xuJprpkZQwL/pY5jsyFGen0FzpoMlMI+emoPiwtOvWe5
	 dBvi9dM7o0Txk4rjiy/CaK94F87u/ksYEaIgUeM65jKwS7rLwlUkqIbXseW8jhi4XdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903837;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=tRxtfl93/ij3YBUWHGqzUZZ6TwC76WgSKFqat4CjGj8=;
	b=EDmlN5h1XW2uGAYkL69gEmXEKNJN7qZ99EJGjQdE4HeNWLVQWI/OSxOKVklThkUxSiXk
	 XLUNzBpQleJT7d8iO5xV31n9QH70EmTUC6jPfR13QM62W5Bfq6Lrhi6ckQS/AoQOWXpEZ
	 o1hvTmV8TVW1gAifr0IBjDwVokcsBDCdBaI/k5apNI3z9US8MX2VnM340UKJmjS0JhbB7
	 yK3aI46B2GUjd/IA1vZkjCb2iDXsMYfH2aR6XothLAyofTT+2sf4DJFQW+fl0wI6842N0
	 zI493kqF0+Fp0QkxEQcghY0+epNEz+F0ytfaDSFrSO+QvtaVNNfSDBT9ycJYl9OeP2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=445iAd6J;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=pXPVHpi1;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C00606A69E
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C00606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=445iAd6J;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=pXPVHpi1
Date: Thu, 10 Dec 2026 11:57:13 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903835;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tRxtfl93/ij3YBUWHGqzUZZ6TwC76WgSKFqat4CjGj8=;
	b=445iAd6JnBVyvN0zs+GDn9ojR+0X7Wp0DZastVzO4nrMQvsuImgcmTAXTtkNY3fgY1AyQB
	6Geax1MQcAof4UJ15iPTYnZfXPXwG7AqgQqYwCayNoudcwKTTw4yMU2SEMnMCkuS+6oLbq
	TkjQy7NXFuyNFb7WT6BkFu3kS/zON/wibvPSYifXltl3WU6GwhuKIus/fhaQiYEayA85cs
	3FtAtmZQbESfVos0RWQ+Js3RzMAwHcw+UxYLYbcfBaIqjhuHOfkGVuLxZPQuhjsFqeN/0v
	AIJJscHUeyt7dC4PjcO/5+l4S8dyDzJUe1J/1eTjJPJy7+i0L4JyabNwmOsK+Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903835;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tRxtfl93/ij3YBUWHGqzUZZ6TwC76WgSKFqat4CjGj8=;
	b=pXPVHpi1q0W7BtSKhp/VwDJN1rF01cHBTKL+vWabwOLpd86XiHkVS7NOe0Ylb9dv2DVPpZ
	cwNp027Dwpw0JKBw==
From: "thermal-bot for Ilia Snezhkov" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/mediatek/lvts:
 Serialize lvts_set_trips() per controller
Cc: Ilia Snezhkov <iasnezhkov@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261203021956.43607-4-iasnezhkov@gmail.com>
References: <20261203021956.43607-4-iasnezhkov@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690383375.2286038.16420822738894880516.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     1b5f2a17618c550fb8425432c37922b15e19515a
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//1b5f2a17618c550fb8425432c37922b15e19515a
Author:        Ilia Snezhkov <iasnezhkov@gmail.com>
AuthorDate:    Thu, 03 Dec 2026 02:19:59=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 16:39:38 +01:00

thermal/drivers/mediatek/lvts: Serialize lvts_set_trips() per controller

Each struct lvts_ctrl manages up to four sensors, each registered as an
independent thermal_zone_device with its own tz->lock. Concurrent
lvts_set_trips() calls for sensors sharing a controller therefore run
without mutual exclusion while updating lvts_ctrl->{low,high}_thresh,
performing a read-modify-write on LVTS_MONINT in lvts_update_irq_mask(),
and writing LVTS_OFFSETL and LVTS_OFFSETH.

Two concurrent callers can lose each other's LVTS_MONINT enable bits or
leave the programmed threshold registers inconsistent with the stored
controller thresholds.

Add a per-controller spinlock_t to struct lvts_ctrl and serialize
lvts_set_trips() with guard(spinlock)(&lvts_ctrl->lock).

Fixes: 2bba1acf7a4c ("thermal/drivers/mediatek/lvts_thermal: Manage threshold=
 between sensors")
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261203021956.43607-4-iasnezhkov@gmail.com
---
 drivers/thermal/mediatek/lvts_thermal.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/thermal/mediatek/lvts_thermal.c b/drivers/thermal/mediat=
ek/lvts_thermal.c
index 6d39025..aaadc00 100644
--- a/drivers/thermal/mediatek/lvts_thermal.c
+++ b/drivers/thermal/mediatek/lvts_thermal.c
@@ -4,6 +4,7 @@
  * Author: Balsam CHIHI <bchihi@baylibre.com>
  */
=20
+#include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/clk-provider.h>
 #include <linux/delay.h>
@@ -16,6 +17,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/reset.h>
+#include <linux/spinlock.h>
 #include <linux/thermal.h>
 #include <dt-bindings/thermal/mediatek,lvts-thermal.h>
=20
@@ -181,6 +183,7 @@ struct lvts_ctrl {
 	void __iomem *base;
 	int low_thresh;
 	int high_thresh;
+	spinlock_t lock; /* protects thresholds and LVTS_MONINT */
 };
=20
 struct lvts_domain {
@@ -451,6 +454,8 @@ static int lvts_set_trips(struct thermal_zone_device *tz,=
 int low, int high)
 	u32 raw_high =3D lvts_temp_to_raw(high, lvts_data);
 	bool should_update_thresh;
=20
+	guard(spinlock)(&lvts_ctrl->lock);
+
 	lvts_sensor->low_thresh =3D low;
 	lvts_sensor->high_thresh =3D high;
=20
@@ -987,6 +992,7 @@ static int lvts_ctrl_init(struct device *dev, struct lvts=
_domain *lvts_td,
=20
 		lvts_ctrl[i].low_thresh =3D INT_MIN;
 		lvts_ctrl[i].high_thresh =3D INT_MIN;
+		spin_lock_init(&lvts_ctrl[i].lock);
 	}
=20
 	/*
