Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363874;
	b=lAxg7upiM6f+jb6+bQAPEXd9bKnS1AyAm2POrYejU4Pf4vw8fiMw7QRKFaSpvapB3t1R
	 Dsx89J4G8NCFYeqIvZVhnvFbJgcejmqdOQM6MrabZbKjvUNQbUBVcfByujYkb6hEwGHEL
	 mT2Bi1uSb+if2uw46RAQVmleiO3ltCmW7NJ8GWdI4W3q+YECGbhUYcJ31o9b6T760qMnk
	 DQaCYa8vqiTqBaelAqEwP9GqiNNz4psL8okaNufgVA+3uxajbs0KcLfGtpCoatLUDAdj+
	 pavCQN2OYtKRPmGDv7UrreQKOjX52Qych9q78pkzzfWJ72pPscq9ZdgRefX19rX9Xcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=fQc2XSEPVdpj+JMRZYXURUSTT6Oa+91z3EJyLaaWNus=;
	b=GteUfGj4Czixo51tUIU90O4MZcJXVsJ8FSJLX6htlLak6ahZmDWfshu9sBh2Fuf9sciq
	 T47ElgePS8VCaOemeLz376I86NqObY9q5dX6TBwR5cVJn40B92qVhv8o/x+EtIZfiTOOL
	 u3ZZZ41J6KhpK2sf34VBz48tcxmMeTokmW1q5MzwwyVi3VSo+0zpG5R6/71GRybarhe+2
	 RSIaHUDEBP5wD88VNV6yQleVkSpN57dp/2lz+Q5PplQDXdficMQauv+jQEoErqtFneg0C
	 tAop4Dyv0OWF9cfnwx8UDiEdc2BGbUC8exn4WSU+mdpbE6fUzqjS/OKzttUhMYO0HKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfY8CJwv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9183E606A6B8;
	Tue, 15 Dec 2026 19:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfY8CJwv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A94F91F01571;
	Tue, 15 Dec 2026 19:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363874;
	bh=fQc2XSEPVdpj+JMRZYXURUSTT6Oa+91z3EJyLaaWNus=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GfY8CJwvt48j5sIZcidwo6MXbpdyj00YAflG0HrQSNG0g/Ksr3666b09tQSZnkEHb
	 852AZaBypXI1Bs6+IiNwn3rvSV7jPHA+4aqzLVJ1iLoGOcw5j09IphOs5sbgwsDcs9
	 ky1y1KSxiAV/UHVbmtMucT6QRMDprb8xGQvD7Tt77rRHuOUGD607pkUE9dcCS/QBtT
	 VRuWR0Eaa1C+ltw1QjYPZHMODQilty4lOHb/I+xS4UenepBWaIcOheIbaOUWcFDcus
	 Q7KDPr9a0KqbxTbaHG/WsYir90l/XGFXBa6ug5ewnbrr4qoStRRJqmtAlNChjJUJJN
	 7dZscBtYszlKg==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Elijah Mock <elijah@elijahmock.com>
Subject: [PATCH v1 09/14] ACPI: PM: Extend some power resource debug messages
Date: Tue, 15 Dec 2026 20:36:35 +0100
Message-ID: <1881505.VLH7GnMWUR@rafael.j.wysocki>
Organization: Linux Kernel Development - Intel
In-Reply-To: <5127992.GXAFRqVoOG@rafael.j.wysocki>
References: <5127992.GXAFRqVoOG@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>

The debug messages printed when power resources are turned on during
system resume, or turned off during initialization because they are
unused, don't say why that happens.

Add the reason to them to make them easier to interpret.

No functional impact beyond debug messaging.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/power.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/power.c b/drivers/acpi/power.c
index ea340333f41f..0e76e8ba3c2a 100644
--- a/drivers/acpi/power.c
+++ b/drivers/acpi/power.c
@@ -1045,7 +1045,7 @@ void acpi_resume_power_resources(void)
 				acpi_resume_on_eb_gp12pxp(resource);
 			} else {
 				acpi_handle_debug(resource->device.handle,
-						  "Turning ON\n");
+						  "Refcount out of sync, turning ON\n");
 				__acpi_power_on(resource);
 			}
 		}
@@ -1182,7 +1182,7 @@ void acpi_turn_off_unused_power_resources(bool full_sync)
 		if (!resource->ref_count && ((resource->sync_state &&
 		     !acpi_power_get_state(resource, &state)) || full_sync) &&
 		    resource->state == ACPI_POWER_RESOURCE_STATE_ON) {
-			acpi_handle_debug(resource->device.handle, "Turning OFF\n");
+			acpi_handle_debug(resource->device.handle, "Unused, turning OFF\n");
 			__acpi_power_off(resource);
 		}
 
-- 
2.51.3




