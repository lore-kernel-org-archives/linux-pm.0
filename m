Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903955;
	b=cbcbFzD6fstbhUnSMz8eDnz2Lyb+u8hppRjGgNN1G3ZAxmZhfZHa7oUi7FJL0kDcf/Fh
	 n3pPkMEs6/0oSRzKWX84ipT7DbLVHJ9d38BDKiH7OYzxQ6pYOIyq9OHVCPEt6clF7bK4w
	 TDis/f0wecLiD0lIegXJk7HVDUF5zWlu0+UrslRdS7S7HZBmf8HqZxLo9z4V4i6vF9yUV
	 vDMg8i+vS+y5wlEHfUNplgZKT/0idpmu2jq3B8O/pTI0RxYD7QQaq+R/dSYwrrsl0iB7m
	 LWAQ5XR9fMrDnakRHB58rnn6CxlMJTjcMfThjJu3r1AqY2pEuD+zuUtdjOe3kclvMEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903955;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=2wZRSTw9bTttHmgWYP388/XLNynnBTI0EaaO1d7e+5w=;
	b=X1fkwFAk15xxcT0682iYKCqpLvK1hpWa9CTH9Pw7S7/DFNBRE6O7Bo+au3KhCRkXI4Fw
	 UDfSo8kE6trx9Y4Vo+FZvZZgf35PEf95YfLSZ/hVRNkRV8w2pSyu+/ndGutD11bOGij4E
	 hbJQjwm+FluTf/B+7LITq4mjWoAHICvD2cNa9zwjc5JbsxeRto/3j4sTtu9LfrfOehuKg
	 FIGMsY2O/veBL1h8zmrd9TRZx0/04ZFHEDKWcwrbpWeO6NRs/q0h2T7c60jjaKaiqZWIt
	 m49GPA0bIdAuea6EJc6MCRfCyX8Lthy+fbjCcT9cx2J8Mn21+bfBEWsVpIkw8BEbQ4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=WluyCjwY;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=yiKf28D6;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC6D606A32F
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC6D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=WluyCjwY;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=yiKf28D6
Date: Thu, 10 Dec 2026 11:59:12 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903953;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2wZRSTw9bTttHmgWYP388/XLNynnBTI0EaaO1d7e+5w=;
	b=WluyCjwYUYFKEesma1VCeGCa8+IlXOL+mrskZt3wEmZcyFMrqwlYtgzopZEN0KDDywekn1
	Nbv/BByEIA1nOA4kA6i+F/plytYJhY2Pk0ejxj/eriOxGhgytX4FWgyPHkupvlLZwKcwOz
	P6slJqWpnQuetSrhYxhzfX8W2ByPAmkkHZ4c9GmiAFZIFmh9Xqd04f3aL+eji22p9r1rhE
	+T5P/g+7IaZaMEwgMTgJThgBoDeHtO6rSPs6gcALOGmFx76MUypVJYb2apGV8+sjNSoUCc
	qQs6/LHwpBhrPooI1AGZWsmV09etg9oiR+un+g9N4E8BjBPLIdyTbCuNkj2zBQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903953;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2wZRSTw9bTttHmgWYP388/XLNynnBTI0EaaO1d7e+5w=;
	b=yiKf28D6nUW/3tTzBUBzuVRz2FiNXM2rIx8QqYDw4WvHxDzDBemdihynx6Wmnrw3hhTIYi
	JQN22x7A7XZLkaAA==
From: "thermal-bot for Rafael J. Wysocki" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] intel_idle: Allow ACPI _CST to be
 preferred to ACPI _LPI
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 Artem Bityutskiy <artem.bityutskiy@intel.com>,
 Zhang Rui <rui.zhang@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <2080993.usQuhbGJ8B@rafael.j.wysocki>
References: <2080993.usQuhbGJ8B@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690395220.2286038.17170990626995408515.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     1d7b1029b36f6ec90ae2bb7c502c40446d739627
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//1d7b1029b36f6ec90ae2bb7c502c40446d739627
Author:        Rafael J. Wysocki <rafael.j.wysocki@intel.com>
AuthorDate:    Wed, 25 Nov 2026 15:20:27 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 27 Nov 2026 15:57:40 +01:00

intel_idle: Allow ACPI _CST to be preferred to ACPI _LPI

Add a new module parameter called "prefer_cst" to intel_idle for making
it prefer _CST for building the idle state list when using ACPI, even
if _LPI (preferred by default) is available.

This may be useful for diagnostics during platform bringup and as a
fallback mechanism on platforms with broken ACPI _LPI and functional
ACPI _CST.

Update the documentation accordingly.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Artem Bityutskiy <artem.bityutskiy@intel.com>
Tested-by: Zhang Rui <rui.zhang@intel.com>
[ rjw: Documentation tweak ]
Link: https://patch.msgid.link/2080993.usQuhbGJ8B@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 Documentation/admin-guide/pm/intel_idle.rst | 16 +++++++++++-----
 drivers/idle/intel_idle.c                   | 15 +++++++++------
 2 files changed, 20 insertions(+), 11 deletions(-)

diff --git a/Documentation/admin-guide/pm/intel_idle.rst b/Documentation/admi=
n-guide/pm/intel_idle.rst
index d1a6251..01bf716 100644
--- a/Documentation/admin-guide/pm/intel_idle.rst
+++ b/Documentation/admin-guide/pm/intel_idle.rst
@@ -94,7 +94,9 @@ objects representing the CPUs in the system and ``_LPI`` pr=
ocessing produces a
 non-empty list of valid idle states, it will be used.  Otherwise, ``_CST`` w=
ill
 be used so long as it is present under at least one of the ACPI objects
 representing the CPUs in the system and it returns a non-empty list of valid
-idle states.  In either case, since the ``CPUIdle`` subsystem expects that t=
he
+idle states.  [There is a module parameter that can be used to tell the driv=
er
+to prefer ``_CST`` to ``_LPI`` and reverse the order in which they are tried=
.]
+In either case, since the ``CPUIdle`` subsystem expects that the
 list of idle states supplied by the driver will be suitable for all of the C=
PUs
 handled by it and ``intel_idle`` is registered as the ``CPUIdle`` driver for=
 all
 of the CPUs in the system, ``intel_idle`` looks for the first CPU where the
@@ -223,10 +225,10 @@ even if they have been enumerated (see :ref:`cpu-pm-qos=
` in
 Documentation/admin-guide/pm/cpuidle.rst).
 Setting ``max_cstate`` to 0 causes the ``intel_idle`` initialization to fail.
=20
-The ``no_acpi``, ``use_acpi`` and ``no_native`` module parameters are
-recognized by ``intel_idle`` if the kernel has been configured with ACPI
-support.  In the case that ACPI is not configured these flags have no impact
-on functionality.
+The ``no_acpi``, ``use_acpi``, ``no_native``, and ``prefer_cst`` module
+parameters are recognized by ``intel_idle`` if the kernel has been configured
+with ACPI support.  If ACPI is not configured, these flags have no impact on
+functionality.
=20
 ``no_acpi`` - Do not use ACPI at all.  Only native mode is available, no
 ACPI mode.
@@ -237,6 +239,10 @@ C-states on/off status in native mode.
 ``no_native`` - Work only in ACPI mode, no native mode available (ignore
 all custom tables).
=20
+``prefer_cst`` - When using ACPI, try ``_CST`` first and fall back to
+``_LPI`` only if ``_CST`` does not provide usable idle states (by default,
+``_LPI`` is tried first and ``_CST`` is the fallback).
+
 The value of the ``states_off`` module parameter (0 by default) represents a
 list of idle states to be disabled by default in the form of a bitmask.
=20
diff --git a/drivers/idle/intel_idle.c b/drivers/idle/intel_idle.c
index fc0aea2..3c07469 100644
--- a/drivers/idle/intel_idle.c
+++ b/drivers/idle/intel_idle.c
@@ -1779,6 +1779,10 @@ static bool no_native __read_mostly; /* No effect if n=
o_acpi is set. */
 module_param_named(no_native, no_native, bool, 0444);
 MODULE_PARM_DESC(no_native, "Ignore cpu specific (native) idle states in lie=
u of ACPI idle states");
=20
+static bool prefer_cst __read_mostly; /* No effect if no_acpi is set. */
+module_param(prefer_cst, bool, 0444);
+MODULE_PARM_DESC(prefer_cst, "Prefer ACPI _CST idle states to ACPI _LPI idle=
 states");
+
 static struct acpi_processor_power acpi_state_table __initdata;
 static bool acpi_lpi_available __initdata;
=20
@@ -1855,13 +1859,12 @@ static bool __init intel_idle_acpi_extract_cst_cstate=
s(void)
=20
 static bool __init intel_idle_acpi_extract_cstates(void)
 {
-	if (intel_idle_acpi_extract_lpi_cstates())
-		return true;
+	if (prefer_cst)
+		return intel_idle_acpi_extract_cst_cstates() ||
+			intel_idle_acpi_extract_lpi_cstates();
=20
-	if (intel_idle_acpi_extract_cst_cstates())
-		return true;
-
-	return false;
+	return intel_idle_acpi_extract_lpi_cstates() ||
+		intel_idle_acpi_extract_cst_cstates();
 }
=20
 static bool __init intel_idle_acpi_probe(void)
