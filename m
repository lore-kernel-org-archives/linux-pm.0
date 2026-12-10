Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903932;
	b=JsyBO8DZFqIV076aC0WQfBK1ZQTo7yxYuBDldf+Vm2jwT9/etidXKgyjv3hHtTCiiYaJ
	 5KNSKHSt7BQWaRIzCmrLXBZHWkn3B/3fB72NKGpo1eZ2MRCKDUo1QQGAs6VdZPoA5xl9b
	 Phq6HaQMNun8GbdKyqeMs1plIRo/ZTj07/QdiJ3/Un+vR0+3gb7NX15dz/c7QVf+sgr+J
	 gCd0XUKBnrmOI6rk681M7CrXcfUzNWp+qW0q5cAYSLpiVoWBCeqrCRfeILmfhXcoWiSjS
	 wdGL+DIAjmV9NvGMRSOuBNniwMc3+WQvdGQ4YcEaAiGSPqB1ktt2MiD71hNoiBpmTTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903932;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=wPelcRNQoW1NsOcluadJGb2RNbdJYhD2jT+0O8R7DBU=;
	b=DhdqHaJZll5SqOMZ2wY+d8XlgNk2hfiynOaB2LDFMnaMgFMA5OkSy9TtyCpgp/483J6F
	 5qqnblOlLF974PcErO8o1oxrGO/6Vog/VeNQXfOLxahbHGKsYVHoqs19ncY9GWjrE8ps6
	 Hv3o6HhmJnGyFN0qmMqP9+DZXvGEg1/mE2CGZgEgrfU2tihMBGs9tRn7Xipx+F6v2Fw0E
	 cE1nBHqbchXEQntaWvbkzkiAZtMX345P4QdKwREG1HGF87EdeO9mxB4awzQyBNgDr8Nkj
	 befndU3F3MveaigvbUQv8MhlQ3kE/cCov8ZWe4oRFHTpVf3z5i4vvt6Ftz6rcw7uqoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=j3kESD69;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=fwtd4TAc;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68465606A323
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68465606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=j3kESD69;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=fwtd4TAc
Date: Thu, 10 Dec 2026 11:58:49 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903930;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wPelcRNQoW1NsOcluadJGb2RNbdJYhD2jT+0O8R7DBU=;
	b=j3kESD69hxxVnT+qAb3Be3ZfXF007nv3lS7RDGwLkbVXOhYwJ/MsoRChYbI/rUwHrmOilE
	Cq+u1J745Kvs/4nV+RxQpTWSHdCT5LFbFa9CITGMzBoGro7UH4jzPC0N/iYNWbKbGR0RKG
	2vrP8nNRutAG7E9FhBBjLDPVTB2JRax9jpQhSEUM+OHexzKomrM3ukh6OP+rlSEN69sMH6
	E6GkipovhIz+17ujkahWXZFvcW4bEMUafR3kJkFbnJjysmCjgnBsmGQye7nKIJZVHjqvLi
	sIVFxUKwQZdv6qBFOLc6M6T4mtBSA2y+TUmOOGtXSgSTamxKXs2JUMSkBOOR0A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903930;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wPelcRNQoW1NsOcluadJGb2RNbdJYhD2jT+0O8R7DBU=;
	b=fwtd4TAcg3mdOllnIcQefR96g0eAtgN2o+KqYUVTTFzLnBgG3WwjpCIoGnJ1AuR2rBw+PQ
	VzV4/yWtCBADxRAw==
From: "thermal-bot for Moncef Mechri" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPI: LPIT: Avoid u64 multiplication
 overflow in residency counters
Cc: Moncef Mechri <moncef.mechri@gmail.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To:
 <20261130-acpi-lpit-residency-overflow-v1-1-baa9d8b085ce@gmail.com>
References:
 <20261130-acpi-lpit-residency-overflow-v1-1-baa9d8b085ce@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690392918.2286038.8957414574977559138.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     06911ab63c9ce1d93753d992367481b0e94e2eea
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//06911ab63c9ce1d93753d992367481b0e94e2eea
Author:        Moncef Mechri <moncef.mechri@gmail.com>
AuthorDate:    Mon, 30 Nov 2026 02:06:05 -03:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 02 Dec 2026 20:45:35 +01:00

ACPI: LPIT: Avoid u64 multiplication overflow in residency counters

lpit_read_residency_counter_us() converts a raw residency counter to
microseconds as div64_u64(counter * 1000000ULL, frequency). The
multiplication overflows u64 once the counter exceeds U64_MAX / 1000000,
about 1.8e13 ticks, so a wide counter can wrap in the conversion long
before the hardware counter rolls over.

On a Dell XPS 13 7390 (i7-10710U), the LPIT CPU residency counter is
MSR 0x632, 64 bits wide, with a counter frequency of 0, so
lpit_update_residency() uses tsc_khz (1,599,960 kHz at that point). The
exported low_power_idle_cpu_residency_us therefore wraps after about
11,529 s (3.2 hours) of total residency. On that laptop, MSR 0x632 read
36462035739024 while the sysfs file showed 11259838786 us, which is
exactly ((36462035739024 * 1000000) mod 2^64) / 1599960000. The
correct value is 22789342070 us. Across a 20,995 s suspend-to-idle the
sysfs value went up by only 9,464 s, which made the package look as if
it had been in C10 for less than half of the suspend.

The memory-mapped system residency counter on this laptop is 32 bits
wide at 9580 Hz, so its conversion cannot overflow there.

Convert whole seconds and the remainder separately. The remainder is
smaller than the frequency, so mul_u64_u64_div_u64() can scale it
without overflowing, and its quotient always fits in u64. Applied to
the full counter instead, that helper would raise #DE on x86-64 when the
quotient does not fit, which the frequency =3D 1 fallback in
lpit_update_residency() could cause. Use the new helper for both the
FFH and the memory-mapped counters.

The result is now exact whenever it fits in u64. One that does not,
which takes a frequency below 1 MHz, still wraps modulo 2^64.

Checked in userspace against an exact 128-bit computation, including
frequencies up to U64_MAX and 2 million pseudorandom inputs. On the
same laptop, a test module containing the same helper ran it in kernel
context on boundary inputs and on the live MSR value, and matched the
expected u64 results, including the wrap when the quotient exceeded
U64_MAX. The patched file was compile-tested with W=3D1 against
Fedora 7.3.6 x86-64 headers; a kernel with this patch has not been
booted.

Fixes: eeb2d80d502a ("ACPI / LPIT: Add Low Power Idle Table (LPIT) support")
Signed-off-by: Moncef Mechri <moncef.mechri@gmail.com>
[ rjw: Moved the new comment inside the new function and trimmed it ]
Link: https://patch.msgid.link/20261130-acpi-lpit-residency-overflow-v1-1-baa=
9d8b085ce@gmail.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpi_lpit.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/acpi_lpit.c b/drivers/acpi/acpi_lpit.c
index b8d98b1..89912b3 100644
--- a/drivers/acpi/acpi_lpit.c
+++ b/drivers/acpi/acpi_lpit.c
@@ -8,6 +8,7 @@
=20
 #include <linux/cpu.h>
 #include <linux/acpi.h>
+#include <linux/math64.h>
 #include <asm/msr.h>
 #include <asm/tsc.h>
 #include "internal.h"
@@ -22,6 +23,21 @@ struct lpit_residency_info {
 static struct lpit_residency_info residency_info_mem;
 static struct lpit_residency_info residency_info_ffh;
=20
+static u64 lpit_residency_us(u64 count, u64 frequency)
+{
+	u64 rem, sec;
+
+	/*
+	 * Multiplying the full counter by 1000000 overflows u64 once it exceeds
+	 * about 1.8e13 ticks (about 3.2 hours at 1.6 GHz), so convert whole
+	 * seconds and the remainder separately. The remainder is below the
+	 * frequency, so its scaled quotient is below 1000000 and cannot
+	 * overflow.
+	 */
+	sec =3D div64_u64_rem(count, frequency, &rem);
+	return sec * 1000000ULL + mul_u64_u64_div_u64(rem, 1000000ULL, frequency);
+}
+
 static int lpit_read_residency_counter_us(u64 *counter, bool io_mem)
 {
 	int err;
@@ -35,7 +51,7 @@ static int lpit_read_residency_counter_us(u64 *counter, boo=
l io_mem)
 		if (error)
 			return error;
=20
-		*counter =3D div64_u64(count * 1000000ULL, residency_info_mem.frequency);
+		*counter =3D lpit_residency_us(count, residency_info_mem.frequency);
 		return 0;
 	}
=20
@@ -47,7 +63,7 @@ static int lpit_read_residency_counter_us(u64 *counter, boo=
l io_mem)
=20
 		*counter &=3D mask;
 		*counter >>=3D residency_info_ffh.gaddr.bit_offset;
-		*counter =3D div64_u64(*counter * 1000000ULL, residency_info_ffh.frequency=
);
+		*counter =3D lpit_residency_us(*counter, residency_info_ffh.frequency);
 		return 0;
 	}
=20
