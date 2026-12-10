Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918504;
	b=MCtJWDWHQmER48G5u1cKgcDVA1PugokPIdc3k/uWsp+CO+Ut0BMEk4+q8jtf5S+TbiJr
	 oGx2JGpKxfA+r2mZnSGg+oJaq9M2FCAyEGEMKMo9n6dPgFGZBT/hyPvIop2qrceWCB/Yn
	 uBr3lip89NrLOa7SnFSQaLXHa3qhnT/iRBwBCfccK9DQ5FX58smv/s1O1uhAK/sKDilQn
	 T6hUN1iTMiInm2KxVU4Rerx5eli3b1ZzU5M3NDSBjsQRUh5jxFYmt/POwOvettXD1nkEB
	 cvJgsBxLVnM57CjoXywnCePWngxwutm+yAw2aoYlKej5UZmkp/EQdtgRaOPr5EpNTWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918504;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Axk/RhTrlrC7mDbwiG72zuatSYzHVgPbo3/f3osrKwM=;
	b=VrpTa5ohhwIvEkWSko9jZrwhAYxrz4859HOGNI+V8Ta6pjpSESCu1smMxZvV1uTDTv1D
	 Vyu1cvQaYkogm3wWvv7Zk8gSPWwzXV3Yfmp6qEA4Htbd7muyf7uMbbx32KHdECj6V4qju
	 1ALGrFPCyqqBtxrFvlqd2yeOKSRiHU7Kq2RaJVhFstdfK2phcBkb+6ZaOfR8rpVWgSomH
	 2zZg0+ZpOjXox4AsPoiiZBVd0YLurp/HsddmXbTKQxXVdJw9Q0r2VPhPH5PsWtVVYSZ8f
	 JH491SWhVlMga+r+y2LM8/uFQKxaBRebJjkujDZ0njoQoctn00Q3Su4mNp+6+9vES9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="BdsKJ/vK";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="C7OCsuP/";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF21606A330
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FF21606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BdsKJ/vK;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=C7OCsuP/
Date: Thu, 10 Dec 2026 16:01:39 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918501;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Axk/RhTrlrC7mDbwiG72zuatSYzHVgPbo3/f3osrKwM=;
	b=BdsKJ/vK9CJCqo+rVUj9IejxDJITqrnkVrxHsvse81WOUoGGBmjFxm31+2dYHO7GE59z/p
	XEX2gH1LOW5MiXp7xL56gPhokkZ9glop4uDgnt0w82qfh1zpP+/7QwKgsBkkWljpuig4cX
	igtMdFGSMHmuKm2XXKFtDkNtCjSSTWxWAq9raVodhh4Fox4JLFjUM0xe/Nu+XXw1CdYdPJ
	9YlgGaW+VG8zjsI9T/H8X+9/KyqRN65fnLTslH8wpj3apCo+AMnvlO1x+2hNQ4iCjdhtt7
	/KNei7vNwygEyP9BYlroi/lD4RUN49mRGIBWkj7LA8TljOaiqXVggGhRklW3jQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918501;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Axk/RhTrlrC7mDbwiG72zuatSYzHVgPbo3/f3osrKwM=;
	b=C7OCsuP/Z+JWLDFXpb9Y9zRiWvW92RZlg4zB/Fjs9ubVcnVbxux3Z3v4u8QrywvL5ngZre
	iqsW2FiZuRfZqHDw==
From: "thermal-bot for Changyul Lee" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] powercap: Hold control_type->lock when
 removing a zone ID
Cc: Changyul Lee <lcy8047@gmail.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261113042214.2155381-1-lcy8047@gmail.com>
References: <20261113042214.2155381-1-lcy8047@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691849968.3153827.5229229619110110016.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     3fbf8c2407de12336962961bea648c4b98ef14b8
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//3fbf8c2407de12336962961bea648c4b98ef14b8
Author:        Changyul Lee <lcy8047@gmail.com>
AuthorDate:    Thu, 12 Nov 2026 23:22:14 -05:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 17:43:20 +01:00

powercap: Hold control_type->lock when removing a zone ID

powercap_register_zone() allocates the zone ID from the parent IDR
under control_type->lock, but powercap_release() removes it without
that lock. powercap_unregister_zone() calls device_unregister() after
dropping the lock, so removing one zone can change the IDR at the same
time as registering another zone of the same control type. The IDR can
then hand out an ID that is still in use, so device_register() fails
with -EEXIST, or keep an ID that was removed. intel_rapl_tpmi can do
this, as all packages share one control type and each package device
is bound and unbound on its own.

Take control_type->lock in powercap_release(). The device_register()
error path of powercap_register_zone() drops the last reference with
the lock held, so drop the lock before put_device() there.

Fixes: 75d2364ea0ca ("PowerCap: Add class driver")
Signed-off-by: Changyul Lee <lcy8047@gmail.com>
Link: https://patch.msgid.link/20261113042214.2155381-1-lcy8047@gmail.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/powercap/powercap_sys.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/powercap/powercap_sys.c b/drivers/powercap/powercap_sys.c
index 9a75f90..74fff08 100644
--- a/drivers/powercap/powercap_sys.c
+++ b/drivers/powercap/powercap_sys.c
@@ -388,11 +388,15 @@ static void powercap_release(struct device *dev)
=20
 	if (dev->parent) {
 		struct powercap_zone *power_zone =3D to_powercap_zone(dev);
+		struct powercap_control_type *control_type =3D
+						power_zone->control_type_inst;
=20
 		/* Store flag as the release() may free memory */
 		allocated =3D power_zone->allocated;
 		/* Remove id from parent idr struct */
+		mutex_lock(&control_type->lock);
 		idr_remove(power_zone->parent_idr, power_zone->id);
+		mutex_unlock(&control_type->lock);
 		/* Destroy idrs allocated for this zone */
 		idr_destroy(&power_zone->idr);
 		kfree(power_zone->name);
@@ -561,8 +565,8 @@ struct powercap_zone *powercap_register_zone(
 		 * ->release(), which may free the zone.
 		 */
 		power_zone->ops =3D NULL;
-		put_device(&power_zone->dev);
 		mutex_unlock(&control_type->lock);
+		put_device(&power_zone->dev);
=20
 		return ERR_PTR(result);
 	}
