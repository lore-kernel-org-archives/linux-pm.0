Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903896;
	b=bT5K9NfcI9yHDP9okGmSjrWthhF/rNBl7dC+4sjp1fjNDELvwjH2Hpw6NwNB6cyvk6SJ
	 K/VgLJxJafbYQksuaJSAPg8+xsHM66PjcM8J/1/sXGCDv44rD6NPUa0zzeqMBNoelAhhq
	 sa2Yi1voH1Wj0CB1ORg0DQXy5UHjaUDThqMCKCiBXCq2DCuONnPLJM7K+uBc0GxviyI4J
	 Bu1EpFxm/YGb3puTnPZQwetN7QKrQZ7UI7vk3BvhIJZxCRcReqNoIA2Hw7mc4DdHxSkiT
	 P1ncO4w2PvNwm3vKWdIF1qYg5BSSpZkOHpZucX0kFXa/u3L6JlDUAPuPnZs/AUaENbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903896;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=rlqX99mC1sAbH+ySlMLV51t5SZdsILKOKS9/M2X0jtU=;
	b=sSVwDj9pJSQinDfIGGEyAascXb2LCPWlY48bAA+KoOwWl+DSgrxz2mflyAVwy9EVReJU
	 vTuL1WYji9bgmhBbIPEwogNL2xd3Cd+7+HWDKutccz92g3p71zKT9VyoLR1JhEGbDYcaR
	 Pfz4C80GveWQlQlWxhTXykik/Osu6K/HjxKYA/eWw8xWYj8waLQpvEAR62ov5HGgt0M5z
	 FlZMwdH8TAigYetz9hy7vgNCvArirnkYZmrf+UrdDBl8cbdX+qwRUJaYX9WlD4tl+6zOc
	 HcBjQSePDYjwVK9jD2u4NFjxFFX5eH78wxo8v/EovxC8y9G0ApV6ekUbG8X3gavBySw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=XM4w+pRC;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6Oo6M1AI;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9422606A323;
	Thu, 10 Dec 2026 11:58:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9422606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=XM4w+pRC;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6Oo6M1AI
Date: Thu, 10 Dec 2026 11:58:12 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903894;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rlqX99mC1sAbH+ySlMLV51t5SZdsILKOKS9/M2X0jtU=;
	b=XM4w+pRCI7zC8Jii5vOkVX27TbUhL55c6WbvoWMryfPK1rAdeAUU/6moRHRSwpEPSEpvbZ
	veOtU/eHpYCrldK+BiBSQHf59huR4Wn53gnWDM/1fCgkkSbw3RQkBM2tS/dISQA2m/71AA
	sK5zSsUfmWQ7wvr1E9vUTTdaMEqGTVzPSzrqKkqrPlgEl7VJnXMa3VVCufXZjuQTxrm7Ck
	TNo/d00Lu6H0WwdKJRm7yhyxuQ/9xEYQpU08xbUgKVIBmbzScq3H4Vw805xwJDUbjfZgz4
	nTTZFpLRCk/q/ruCOYCVnb/Gu9+osePjzFCzwRg30UKrHkpXeOwTKR0MBCcDYQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903894;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rlqX99mC1sAbH+ySlMLV51t5SZdsILKOKS9/M2X0jtU=;
	b=6Oo6M1AIHA9OAlVrpksUdRzFO+SMgBvjQOKd4XN/oNM9sKiqfbRVTZ4C11TEfYRQnLFvD1
	S1c17fJ6QztTUJCg==
From: "thermal-bot for Lee Jones" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal: int3400: Clean up ODVP
 attributes after unregistering thermal zone
Cc: stable@vger.kernel.org, Lee Jones <lee@kernel.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261203195529.3063246-4-lee@kernel.org>
References: <20261203195529.3063246-4-lee@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690389262.2286038.8409022185236096416.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     38c09e6e349a059cace68d65ff83f840e7951a95
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//38c09e6e349a059cace68d65ff83f840e7951a95
Author:        Lee Jones <lee@kernel.org>
AuthorDate:    Thu, 03 Dec 2026 19:54:14=20
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 21:23:58 +01:00

thermal: int3400: Clean up ODVP attributes after unregistering thermal zone

int3400_thermal_remove() calls cleanup_odvp() before
thermal_zone_device_unregister().  A concurrent sysfs mode write can
still invoke int3400_thermal_change_mode() -> evaluate_odvp(),
recreating the odvpN sysfs attributes before priv is freed and leaving
dangling attributes that trigger a use-after-free in odvp_show().

Move cleanup_odvp() after thermal_zone_device_unregister(), matching
the probe error path.

Fixes: 006f006f1e5c ("thermal/int340x_thermal: Export OEM vendor variables")
Closes: https://sashiko.dev/#/bug/linux-fb387528-ad8f-418c-b2af-878f7ad81af1
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261203195529.3063246-4-lee@kernel.org
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/thermal/intel/int340x_thermal/int3400_thermal.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/thermal/intel/int340x_thermal/int3400_thermal.c b/driver=
s/thermal/intel/int340x_thermal/int3400_thermal.c
index 5d70301..7cd5334 100644
--- a/drivers/thermal/intel/int340x_thermal/int3400_thermal.c
+++ b/drivers/thermal/intel/int340x_thermal/int3400_thermal.c
@@ -668,8 +668,6 @@ static void int3400_thermal_remove(struct platform_device=
 *pdev)
 			priv->adev->handle, ACPI_DEVICE_NOTIFY,
 			int3400_notify);
=20
-	cleanup_odvp(priv);
-
 	if (!priv->rel_misc_dev_res)
 		acpi_thermal_rel_misc_device_remove(priv->adev->handle);
=20
@@ -678,6 +676,7 @@ static void int3400_thermal_remove(struct platform_device=
 *pdev)
 	sysfs_remove_group(&pdev->dev.kobj, &uuid_attribute_group);
 	sysfs_remove_group(&pdev->dev.kobj, &imok_attribute_group);
 	thermal_zone_device_unregister(priv->thermal);
+	cleanup_odvp(priv);
 	kfree(priv->data_vault);
 	kfree(priv->trts);
 	kfree(priv->arts);
