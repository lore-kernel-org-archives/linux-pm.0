Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903913;
	b=p3/sFc9qthGVOXvFxZ+rEdIF2HcARKDrr/lQzdeA3RmzEJxYqA2Q7Y48xmF8Ui9LxcNb
	 ZCBkB2TehzW1eRFKakusqa/FUUsGx4wUCCcf2V+M74fMAvYBLoc71kHaOoe7EK2RxXSU5
	 eMrLJT1v7ttCDaPJnmujh435daqUwzQz0rsnHxIz2nLWAhPK3V3w6yJlziKpnpKvBl0Yv
	 GUJu+UnuoRZo7W8TXqIfqG65im4uoBBDo2ls/TEyQE2dDLUrPzekryZ9/uUqWH+D6f4au
	 QE5i7W1S2tw38KDkKy+ZjszyMZQcxY+MglI25QD9V/IUiweVM9SVUTfsx6dnyxyI9qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903913;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=mqeQotomBgva99KxlyXNmEeioFVaaL2aKK8Bpm+WtKw=;
	b=3l2Q2KjuOC5CsgKMMAimjbBT8CA3bRlSBBEHV0hXRUR6tGhYvJfDXKtkeI/5orGogXoX
	 1H8kNdRkY7P9GX96zWXHoSMQcDxihDWkgjo9hD5h2WojW/jNUsOsI8u0ld6vkx+qQvvNu
	 u7eHp/2Zz2qVohGjMgyCSBd7EP2C/lzrQ9VOOKv0UfGjN44Qs1uAmU1qXko69acebHAt6
	 GlGyE46J/yOGJKBoQvIbDMHL2+dJUCnXunG4gEdVf3Ciss/rXPAAqe7o1JoyIwfyAdOyp
	 mSHWCA6I6JjfiwnXnB4CiAGJHRV5oCBO3/qXlKiHELrUEk+OCQwwTLQ3cvjUpq5/NtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vXDKPs1K;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=pVE06iY1;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946A2606A327
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 946A2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vXDKPs1K;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=pVE06iY1
Date: Thu, 10 Dec 2026 11:58:28 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903910;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mqeQotomBgva99KxlyXNmEeioFVaaL2aKK8Bpm+WtKw=;
	b=vXDKPs1K9jxqC3cMTpH6SEfA20jFHfkVY75kVWY/lyKlWjsbgqCWM90/E5Ea6QGQHv709U
	/JHfB4kxqSEkpkeZs4X2GnQPxkhcHEPLQLIEhoJIWFfD2mRLkf6A4hUW6LFv93FYXtjHrr
	ppsIVePdCVZOqYMP2jqtWZULDbPDCdeof77+quzH67IxQ+daTkeeOa5NWA9JRhhvO0NVIR
	BiMcT4S47Keqrvna1zLgBbc/KFiluyAqrHD344AJOjIlUbEMSsIHKPN5nxIKlYWo7yBj54
	Q4SVGnm2+/DQt/wjsQTEzoAu1lBMrUukee5Dwlz1jB82nOjnTWrwukJFBKlfMw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903910;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mqeQotomBgva99KxlyXNmEeioFVaaL2aKK8Bpm+WtKw=;
	b=pVE06iY1OFZC0tJ0GOf7Jdx5eEH3AJo50FrAIbPl1xjxgAsliecSfnFCv7yF2xPYVqqlp/
	k+PJxRPWZZfwQKBg==
From: "thermal-bot for Kuppuswamy Sathyanarayanan" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpufreq: intel_pstate: Add Coral Rapids
 OOB mode support
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To:
 <20261203212737.1038294-1-sathyanarayanan.kuppuswamy@linux.intel.com>
References:
 <20261203212737.1038294-1-sathyanarayanan.kuppuswamy@linux.intel.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690390839.2286038.18037791752869880326.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     0c6ce045f66c1cf8e5500853f4d0630d93ee010f
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//0c6ce045f66c1cf8e5500853f4d0630d93ee010f
Author:        Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.i=
ntel.com>
AuthorDate:    Thu, 03 Dec 2026 13:27:37 -08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 20:13:29 +01:00

cpufreq: intel_pstate: Add Coral Rapids OOB mode support

Prevent intel_pstate from loading when Out-of-Band (OOB) P-states mode
is enabled.

The OOB identification mechanism for Coral Rapids servers is the same
as for prior generation CPUs such as Diamond Rapids. Add the Coral
Rapids CPU model to intel_pstate_cpu_oob_ids[] to ensure correct OOB
handling.

Reviewed-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Signed-off-by: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.i=
ntel.com>
Link: https://patch.msgid.link/20261203212737.1038294-1-sathyanarayanan.kuppu=
swamy@linux.intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/cpufreq/intel_pstate.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/cpufreq/intel_pstate.c b/drivers/cpufreq/intel_pstate.c
index 05c0ba0..727a8f9 100644
--- a/drivers/cpufreq/intel_pstate.c
+++ b/drivers/cpufreq/intel_pstate.c
@@ -2732,6 +2732,7 @@ static const struct x86_cpu_id intel_pstate_cpu_oob_ids=
[] __initconst =3D {
 	X86_MATCH(INTEL_ATOM_CRESTMONT_X,	core_funcs),
 	X86_MATCH(INTEL_ATOM_DARKMONT_X,	core_funcs),
 	X86_MATCH(INTEL_DIAMONDRAPIDS_X,	core_funcs),
+	X86_MATCH(INTEL_CORALRAPIDS_X,		core_funcs),
 	{}
 };
 #endif
