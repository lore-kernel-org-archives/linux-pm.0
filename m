Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079412;
	b=EOa5tOjdeQKMpiG4louFh0NO7xQjylx7lrDQmRNRn+zprbcAtCx3JaH/AQXWOq2lX18j
	 EhURH2lwTd95LAvQWgq1+r4cCvyT1/NlB3rTH+kpNh/YUOrNg5rZQwjuLEGt2V4GiyCqb
	 AWRUUYEJ6KC23NSR8IhWGuafpDaX4uUAR9NCXOLt2dcdfLel8Vyo4VBnjCEhd/WSyifs+
	 IvLUdIQHz180H4A7gyPK860BWySDohXqOsUgP5fpYAI6biRqJQHkkGwL+08pZwQpd5BgZ
	 AZoDMnALzDR+YTXPcWoBh0ZWHHBi2/h33urYAwLkXve4eCF9KfPKubBnsjX8aREEadQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079412;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xkxv+ie8nE5NNGZ/fVvQDQysnVkkXmZpodsqFsGp1to=;
	b=yT3IUhoQABgQ19mJD56OYaiTGmHQ2KsIbPfGEWGmoSpf546f+BzBq/nfpbpcGNeDc+vI
	 ybwHRPfiqVzutmpSBlqCPwsse7SpvWKvRDmlGsl6hWNzTT4qMLy5LxEVqA1Yr8OJyEwpD
	 cWS0egpQGBB+XFWXf8gvCvNPk60D8zQSan9U7dzMuuzPEwOIpDY4Yl3pOT7aEEXqWeOMr
	 uzB/pmCDGbU/Tbdh8YtIQTVeuXOKe0rz10dMbmALXNdND9pf/8iNgb3LNEnzl94CDjeBe
	 paa29pQtbaOakQ5S1xycbLxbWHg94BdFZoVK9m7+rbdrS3Po/nFuFN85ccb5rAKpKjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTX+5Iar;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04617606A31A
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 22:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTX+5Iar
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796079411;
	b=di6VPsxWoPPcQk3BR7UvAQijs8mnsmPAYO+ViN4im5phJZ3GK52aW/u6HZR3Vz20YxIW
	 wBLoBEQ9YzhVvGGXvNY7ivpZYuZL3FWPxeBOHY9M9POV/OI9hH6AOXfFvAehIU031zlj2
	 ImcsoZFm21HqDXA0h/zOT9l45qqrcc7CyYsD1tC4UNDapvSm826maslaLFSTVpgn9hOk0
	 e+dds5pYm+MYfQuj9eZztLARxOq1kq43HElYdKYka4XmD8/TlGsBlklegYZdxtMn1Jdu0
	 EBIlHGJDFRvl0uf5F7Y8+WL+sg1AYgua8p0WMg/fjWpqDzxbOTd/CutcgEHJINVzgeg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796079411;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xkxv+ie8nE5NNGZ/fVvQDQysnVkkXmZpodsqFsGp1to=;
	b=P6RJgRhiy0nEdBHlylP685ybu3CNh+vxApBNEM2NefYHuGRltIFwihNJ8yGQY2Upfcte
	 EnYQf9rqIiTW4bdAvNAx1l6NyZFAut6fW8FskzYj7Dr4XFvtu+QemeqdfCC3APLETmk7k
	 KjoIjVjgEcQU1Bz0NNfszkq6rLj0Xr/B7oy9JBFlAibVh3bO3drCzW2kofN6wSTM3tm8/
	 q3oiefXxrWd3CpI3EQ28qlTNjbWx6trV/29q1wAv1bo55pFdOObU1/YzcsRjVJkSck6dR
	 ihGQcsUzyPv8orG2dBgiWWcsmLgUS6AkMIW/3qYv176Du/c1ljddNWHirFp/iq5//iQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 926981F00896;
	Mon, 30 Nov 2026 22:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079411;
	bh=xkxv+ie8nE5NNGZ/fVvQDQysnVkkXmZpodsqFsGp1to=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dTX+5IarnjLbgKDSuLYLcwbpC4Ki2rK/euZ7FXV9UplHnAc1pP/bg/u+YOy+gbWKr
	 VzHO2Jibhgyxmj9q/az/7novRzgQWEGy69z9AjBJBYKYjG4CItwOgQ3TVKPrZNcjY3
	 N7DkY8AR0486a9HmVz5dlsjNjnc004l5LHmAfu27kNOGpWu9Sb112TSv/H+FQEdkhY
	 AicOq1IKXyjEii1QaqHk/obAbWJzMlgTZG3yjP/WkexpN45eoScGF+g6ehxcPchC88
	 cHa5VAYO5FmHVwQ8WaCGDrMlZo5pZZu1RC1XcZSx7WTWS7CkunwVniXeuKjbZ0s0br
	 WZn+0FS4QBKmQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1FF994EACE;
	Mon, 30 Nov 2026 22:56:42 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 02:56:40 +0400
Subject: [PATCH] power: supply: ab8500_btemp: cancel the periodic work on
 unbind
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
Message-Id: <20261201-s2p-d93-v1-1-573698a80884@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqAIBCF4avErBPUQKirRIvUqaaFiVMRSHfPa
 vnB/14GxkTI0FUZEp7EtIUCVVfgljHMKMgXg5baKKVbwToK3zZilGg9WqeMNFDqmHCi63vqh99
 82BXd/s7hvh/+IqIZawAAAA==
X-Change-ID: 20261129-s2p-d93-a0ebdebc1606
To: Linus Walleij <linusw@kernel.org>, Sebastian Reichel <sre@kernel.org>, 
 Arun Murthy <arun.murthy@stericsson.com>, 
 Anton Vorontsov <anton.vorontsov@linaro.org>
Cc: linux-pm@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796079401; l=2115;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=K63T2WoTv0/9jzyzTLsDafH+noP3+/KpN9yihJe4WL8=;
 b=r21Tqd9Ljax8mDA43OqJ5Nm44i3Zc8B2vmc5fETxUffTPmn2ydW0r/k1ENSA0PANEom7a5oYu
 EL2aza43EpbBrF4oKkvtLBkooq1Ca54N+GhpRhaifPy8exUdXMU/X5k
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

ab8500_btemp_unbind() destroys btemp_wq while btemp_periodic_work is
still armed: the work requeues itself on every run, so a timer is
always pending once bind has started the measurements. When the timer
fires it queues the work on the destroyed workqueue, and after removal
of the driver the timer, which is embedded in the freed driver data, is
still pending.

Cancel the periodic work before destroying the workqueue and clear the
pointer, so that an external power change after unbind does not queue
on the destroyed workqueue either. A change that races with unbind
itself is not covered.

Fixes: 1f855824757e ("ab8500-btemp: AB8500 battery temperature driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/power/supply/ab8500_btemp.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/power/supply/ab8500_btemp.c b/drivers/power/supply/ab8500_btemp.c
index ea9dec3135fc..be5118b566fe 100644
--- a/drivers/power/supply/ab8500_btemp.c
+++ b/drivers/power/supply/ab8500_btemp.c
@@ -456,7 +456,7 @@ static void ab8500_btemp_periodic(struct ab8500_btemp *di,
 	 */
 	cancel_delayed_work_sync(&di->btemp_periodic_work);
 
-	if (enable)
+	if (enable && di->btemp_wq)
 		queue_delayed_work(di->btemp_wq, &di->btemp_periodic_work, 0);
 }
 
@@ -675,8 +675,10 @@ static void ab8500_btemp_unbind(struct device *dev, struct device *master,
 {
 	struct ab8500_btemp *di = dev_get_drvdata(dev);
 
-	/* Delete the work queue */
+	/* Stop the periodic measurement and delete the work queue */
+	cancel_delayed_work_sync(&di->btemp_periodic_work);
 	destroy_workqueue(di->btemp_wq);
+	di->btemp_wq = NULL;
 }
 
 static const struct component_ops ab8500_btemp_component_ops = {

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d93-a0ebdebc1606

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


