Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903959;
	b=lxIdrbsvtAoyg8cXonKxv6aLau0IuFFajw5CRBepl0vdZYmbY0M+d8uREPmzdlsrXV2P
	 zHpBVOe5etnDgEQtsk79SNVq3bxEJ+5u47j6pB858t0CKtXmZ1Sxxm9ofjnE4uXAzZDSz
	 ZUEGmj0TKMv4Auh+2e7v94l4pibsau3/1kYpnPBoYmzZHbKcpwt8uQGIYlQkVgcKnDvze
	 b9LpEDsQFY/BGlDU9cxdrQihD2GYCvGUk4LBSZQ+6IM5WaJ5IS2ITbNlylQ6qb0UAtZbp
	 Gox+JuWuCybDPlZDZL+7BgA9b1kIyPttuhXt4zT+7OqgaLPUSSYnvNymUw9E+8WQKgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903959;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=rtMwi6pfy/md7/aWoaRjdSkmgcnc+Pq+u01S3vE+K1s=;
	b=j16rQ2eGbWYvv8ujFhsI28eIAK5OhdL+K4AC2amCtZtwS2k7G0F0tlhGtD9G30oWvrdl
	 S7eg9QgSlM/vlz4obfNVn03RDxIIIA2eH8GF32eEjH2k0BL8MV/46rEbskhyatJuXJFrS
	 2JGEw9EAKw+0uFuOot4Ury1VhobNlkD6OKfFHBUDhLb9KL5svbhIIgDJp6L5fOOfc8ra8
	 I45W5JtFvwZ7eG3/9nAMoplkE4Pxgqh2SjbuJ1aLsKHNDOWk7XeB3R8ASqoWL4ZsDKbki
	 QGovffiI0YULaUL4kZYcNow6G7Yc2oh9zk5kMerWyIa0nAO+U6S6V2XMN7RuzdLFvwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EnYttTZj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=DotCt7BH;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFC2606A327
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FFC2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EnYttTZj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=DotCt7BH
Date: Thu, 10 Dec 2026 11:59:15 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903956;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rtMwi6pfy/md7/aWoaRjdSkmgcnc+Pq+u01S3vE+K1s=;
	b=EnYttTZjpnClOwK/JKY1Y/hTdsPt/7XKDhcFagZ7x2oG9OM25dJNmThGroUV08PjMZxGow
	3HqNsGdmPzobk/WgmS8U+IS1bQC13yxFpwOSOaD08kSvj6s/4LoAU7+WEqh/YuLHJEln4x
	W9tZNVoOKGDAoZdKiln/HTmqafSl16x2Zkw6565JDY3PB5SGFSU3da9ckkKoFoyu7NXSZ8
	xjIr+/qke73s/3d8QXDhrgI38AGDFd7hn9i0KPQWnrk5DU+BYdUaWc6EwXlqh6rTb3xlRR
	srQPdK7anenRIxBP28jJq6rNy49u0RLRDE2ua4LWUuPpHAgOiI/M3WNEw+3QCg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903956;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rtMwi6pfy/md7/aWoaRjdSkmgcnc+Pq+u01S3vE+K1s=;
	b=DotCt7BHi4226IcCI6Ti1Is0jpTeryOgN6NV7Twlrnf38/B3wTWAjODNNbGclcgv82P5oP
	8K+/uaQHIrbPR1DQ==
From: "thermal-bot for Rafael J. Wysocki" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] intel_idle: Update no_acpi and use_acpi
 module parameter descriptions
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 Artem Bityutskiy <artem.bityutskiy@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <9711169.CDJkKcVGEf@rafael.j.wysocki>
References: <9711169.CDJkKcVGEf@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690395518.2286038.15093216612452038920.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     4df13b3342940b8ae8deaf849711800e5e5c2989
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//4df13b3342940b8ae8deaf849711800e5e5c2989
Author:        Rafael J. Wysocki <rafael.j.wysocki@intel.com>
AuthorDate:    Wed, 25 Nov 2026 15:16:31 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 27 Nov 2026 15:57:39 +01:00

intel_idle: Update no_acpi and use_acpi module parameter descriptions

The descriptions of the no_acpi and use_acpi module parameters of
intel_idle only mention ACPI _CST which is inaccurate after adding
ACPI _LPI support to the driver.

Update them to mention ACPI in general to avoid confusion.

Fixes: abc5c103c66d ("intel_idle: Add ACPI _LPI support")
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Artem Bityutskiy <artem.bityutskiy@intel.com>
Link: https://patch.msgid.link/9711169.CDJkKcVGEf@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/idle/intel_idle.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/idle/intel_idle.c b/drivers/idle/intel_idle.c
index 9f5e1c4..b8f58da 100644
--- a/drivers/idle/intel_idle.c
+++ b/drivers/idle/intel_idle.c
@@ -1769,11 +1769,11 @@ static bool __init intel_idle_state_needs_timer_stop(=
struct cpuidle_state *state
=20
 static bool no_acpi __read_mostly;
 module_param(no_acpi, bool, 0444);
-MODULE_PARM_DESC(no_acpi, "Do not use ACPI _CST for building the idle states=
 list");
+MODULE_PARM_DESC(no_acpi, "Do not use ACPI for building the idle state list"=
);
=20
 static bool force_use_acpi __read_mostly; /* No effect if no_acpi is set. */
 module_param_named(use_acpi, force_use_acpi, bool, 0444);
-MODULE_PARM_DESC(use_acpi, "Use ACPI _CST for building the idle states list"=
);
+MODULE_PARM_DESC(use_acpi, "Force using ACPI for building the idle state lis=
t");
=20
 static bool no_native __read_mostly; /* No effect if no_acpi is set. */
 module_param_named(no_native, no_native, bool, 0444);
