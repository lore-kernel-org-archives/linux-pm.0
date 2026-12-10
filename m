Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903931;
	b=H+d3W1AWV/ENt813+BRDzzw7XHkuqTfCsBchlMN6cmv0e+IO0bN0+Huhea+d5ritPaG3
	 vbvK7bKxLZy7SupNuUTyqndSSMCW3RdY3s1nxx+8E1VKB+5oBBAMSjLm1TtAx5T/TuU+S
	 QHTDLyN58FtwuAZPqS0XDmW77f03BXXf36n/Q+eG17dWv5SGz0GEdooCXqnyHgVIPyolX
	 qdAtI6LiM40UOkQlDjnDDhjhZHU2F4/6ivyXj94UmFO+jjVsBVFSgcQI21guPQnMUVmjT
	 8+N9kRIuA3RzDZDFYs95KZw2MCdwGCPKDWn3asBNdQ9WKEDBXHJKkgy+xohtE7+hYbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903931;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=krRTnAlf9uIq7IzEADOUsBv/xGSkEimviOO/vP7gjo4=;
	b=p/GyBPs0XZq+cJ0p5TqiKwx5DSvl6vT+mYpWtwNhZ4PMIUnVFV67ZS2Z64bJjXHZ/VbS
	 sJCuL63tPihHp9xcyzMjjv6mHiguVJ2zKBqmEVUigxMFM7y3R4GLR032f+HyyiUqTInSB
	 efnz40xaUofzhfn7QwUPK3r75ooBaC3yngOgGlEtrAoNpHjZ/mra4Vk8+J/syN3yoDpTo
	 0bb9oAQ9EF/qlq62QLzz/0vwV4JhL30P8SfsoOCwao2Asz65+j2quT8FHUEaFU3QlNCea
	 s8FEqamiGGqRz5pR8pzDxBwHHarA4L4pURHIFRiX/YQtnS65qYzPAUnq+S0ulXlhbWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Mh2X4Sl+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=69xXK7XI;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0616606A32F
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0616606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Mh2X4Sl+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=69xXK7XI
Date: Thu, 10 Dec 2026 11:58:47 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903929;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=krRTnAlf9uIq7IzEADOUsBv/xGSkEimviOO/vP7gjo4=;
	b=Mh2X4Sl+VQeCRxP6rZ25GpoGQGTbIRxT36qhHj8GnjQbin6ggNH316BfA/SjzbT/RkHDbm
	MgTps/X6il5cG7Xre/qllNKS1mQAKRiBxfDddByAj2M1kI35CkDvGc0ZltmTHwAG8zdF4n
	jJuV1OPxlDEGpjolKNZoKFGRktJ06XuQanJWTdFbFsiXWlIKDR551xt1UmR8tc9qh+1ESI
	veBiyOS84yvyd3Lb/FxDEEscL0YW90O27hxgxvSOiIJKRUygKg64Cwi42NHt9iuc+R5KGO
	L0w/BI5bGLO9w1Gw0TA8F3uOgWpyMQzTfSF/Wa6NmZEMTmndW+By7e72DJ57vQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903929;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=krRTnAlf9uIq7IzEADOUsBv/xGSkEimviOO/vP7gjo4=;
	b=69xXK7XI2dv/3bNwbYNXsFnaIuVGNAalm94zK4/omMTToKySYlwVOBfyn9b2pzfNy8l+jG
	DD9FZ5XUHcHnlUDQ==
From: "thermal-bot for Rafael J. Wysocki" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPI: TAD: Remove redundant
 pm_runtime_suspend() from probe
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 Brian Norris <briannorris@chromium.org>, daniel.lezcano@kernel.org
In-Reply-To: <8773776.T7Z3S40VBb@rafael.j.wysocki>
References: <8773776.T7Z3S40VBb@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690392770.2286038.17420174332476886886.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     17487803a5fd1a13300fc9a809a9a2fc1ebe6799
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//17487803a5fd1a13300fc9a809a9a2fc1ebe6799
Author:        Rafael J. Wysocki <rafael.j.wysocki@intel.com>
AuthorDate:    Mon, 30 Nov 2026 16:09:33 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 02 Dec 2026 20:50:01 +01:00

ACPI: TAD: Remove redundant pm_runtime_suspend() from probe

The pm_runtime_suspend() call in acpi_tad_probe() is redundant
because __driver_probe_device() calls pm_request_idle() after
running the probe callback, so drop it.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Brian Norris <briannorris@chromium.org>
Link: https://patch.msgid.link/8773776.T7Z3S40VBb@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpi_tad.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/acpi/acpi_tad.c b/drivers/acpi/acpi_tad.c
index 9c29355..642eecd 100644
--- a/drivers/acpi/acpi_tad.c
+++ b/drivers/acpi/acpi_tad.c
@@ -923,7 +923,6 @@ static int acpi_tad_probe(struct platform_device *pdev)
 	 */
 	pm_runtime_set_active(dev);
 	pm_runtime_enable(dev);
-	pm_runtime_suspend(dev);
=20
 	/*
 	 * acpi_tad_remove() needs to run after unregistering the RTC class
