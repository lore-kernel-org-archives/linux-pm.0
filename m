Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903957;
	b=Q7aoE5oJI9IWJxqcurkrkFDbOqbX62duVQN4u7mLea8n0xsnOswHa1amUuKbk67fmVh0
	 WWEeT94LRbb9z+wPEWoz+OryLLa+4fMYdd51kwDP0pyilRivW6VRZLN2i4YHjh2dbzypX
	 BrOMPWC+QTyw2cIYvRyhR/8JP1vyvZagkv+vyzUTbalTMyWxHoBya2LNHJmPWtk2/q2kg
	 njmoCzEj3BC5Fc5QMA5tiOgfS0bwMF/JJE1hUFKUQeS2k0ZmLakDYrJJFKx94r+aj4ZOi
	 0H66jYEqRathzD1HE1dWVgItuHRI0LKXkF+l1dRUsYFO2im8KUSMFNnOJoEY5K8XhIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903957;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=5rCfY4/R6hSbJaO4KF2TJqptMbDG6fY2nzK7c6dBiHo=;
	b=pRupmkQXU9niNV6YmCiezqDFfWoGE+unr4hgueWJj21KStwqUKNxuBHeLY+e0Gbsi/lD
	 gOD+piFD3WlbP7wMQdo96OMnDdTJ2rQWykiEDD3hHSW8/LLwZidnGVf2XFmHOCkjifiby
	 teDrmoWHXTB8RRIxCQsjuTykUGotFT+W0asVyrPtaDCbz+EL+qrKSkVhMkhV/7R9NF5/z
	 quz5nPxS8Zq7dM6NDsZFeV+qWktG1ffjr0ZzL3WK7EhuivUemE0QT/TeVBMRjlvgllvTQ
	 ileDTnbphjSoWTy4IcWGj2qg0fzdRzhXsjLzBpQE9i+S3VGEA4aLZQnw7hSlUMK7sXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=XhwuKyHi;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=7NzO2hW7;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF55606A33A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CF55606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=XhwuKyHi;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=7NzO2hW7
Date: Thu, 10 Dec 2026 11:59:13 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903955;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5rCfY4/R6hSbJaO4KF2TJqptMbDG6fY2nzK7c6dBiHo=;
	b=XhwuKyHi82ArDn9mwkJuooaCIQdbGgx4Maadz+/nXo9WdUZddKk0AVH7XuHV2TWAjngHs9
	jEWk7YIi87WxkYMoxIjHGMl5YnKxFlwa2zi4JDZ9xaX1FbskgnncTHHYgMHzXMzdAOMZFv
	sInKSfw2EdaOVA42XgNqa1hC57ieXN1t7zzeWZ1e8WhZgXNa8PrTDemHAJJJoa7wcxewyA
	sVWbTGSkr3BEp8UujSy8McyUR44mTYHwCW6lcBV6JTDSaSK77QkzX3wUhV3k4NeyI7LBVA
	2ZCVpxlvD6GLDqqHwHbOYvhp872rELI0894tx8aHE0DDy1b3kBGC1oEvezUfqA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903955;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5rCfY4/R6hSbJaO4KF2TJqptMbDG6fY2nzK7c6dBiHo=;
	b=7NzO2hW7dVMWY6KCpuIQbVoOGdkO7HfizYBatIz1ECynTq5VucjHAusJO79G2LcvXqdyBb
	kVF4y3bH3yRv2HCQ==
From: "thermal-bot for Rafael J. Wysocki" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] intel_idle: Disregard ACPI _CST
 evaluation returning no states
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 Artem Bityutskiy <artem.bityutskiy@intel.com>,
 Zhang Rui <rui.zhang@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <6218340.MhkbZ0Pkbq@rafael.j.wysocki>
References: <6218340.MhkbZ0Pkbq@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690395370.2286038.9022040786451193807.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     61f0ab20b98e614e67374bab25fce6b556af3848
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//61f0ab20b98e614e67374bab25fce6b556af3848
Author:        Rafael J. Wysocki <rafael.j.wysocki@intel.com>
AuthorDate:    Wed, 25 Nov 2026 15:17:24 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 27 Nov 2026 15:57:40 +01:00

intel_idle: Disregard ACPI _CST evaluation returning no states

Success is returned by acpi_processor_evaluate_cst() after producing
an empty idle state table which is useless.

Avoid attempting to use an empty idle state table coming from
_CST by checking the number of states in the idle state table
produced by acpi_processor_evaluate_cst().

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Artem Bityutskiy <artem.bityutskiy@intel.com>
Tested-by: Zhang Rui <rui.zhang@intel.com>
Link: https://patch.msgid.link/6218340.MhkbZ0Pkbq@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/idle/intel_idle.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/idle/intel_idle.c b/drivers/idle/intel_idle.c
index b8f58da..fc0aea2 100644
--- a/drivers/idle/intel_idle.c
+++ b/drivers/idle/intel_idle.c
@@ -1837,7 +1837,8 @@ static bool __init intel_idle_acpi_extract_cst_cstates(=
void)
 		if (!pr)
 			continue;
=20
-		if (acpi_processor_evaluate_cst(pr->handle, cpu, &acpi_state_table))
+		if (acpi_processor_evaluate_cst(pr->handle, cpu, &acpi_state_table) ||
+		    !acpi_state_table.count)
 			continue;
=20
 		acpi_state_table.count++;
