Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903888;
	b=Jh08cOj6XvB1RdITrn/FRDgA8Dr+zg3jWnyBpdjxW6drpT4Wb2K+B66capKquNDhIltW
	 Qjq8UrKFpjMHANt5Cn1RiwiWcdZi5HUmY8efXCMn+PG/t1YIRPGhS3aU7Wr1x7yzs250X
	 F3LVqmLdgN7aRNHxk2hiKWO3MtGp1AG3jryiDRsw1WykUzR/8WsO76JDCyGj/O+RY9PiC
	 ixxj1U8m1+fFVHmw0su7SucjIQOSXJsaCP4S/SgV6rQ9/GJbGMDnpLsMcRw1xBvJCqJ9U
	 PcK322xuKUWIpEtQCSmWLB+GDYtGsg3ekEVsXe7IZrBnTKXUzrucvtenJV8YljY1gfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903888;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=uCvqotzckxqN7g1xhvjloFGtK9o0adLExEXbNTIkXgk=;
	b=nR9Mw2rmg2XvvbtmZOgZfpt0XuYjoTyS2BtBORRWxXJltiz9I+ICvCQODHJ2sXE+Lepl
	 wzjQBd+/4zoOkMK64ZyEWh6vpp66C/AmjyABzprOwx7xZtNgDZchM8LuHX8gjcq//jPUN
	 YKpW7jivyYaSPFdy0rZnjMp/fOh0Il3+oc0z2tgnv69JHJTQHRURT/NiwdqPTCKReWAV0
	 PbBJ0o+CBKLpAZ8oJ3Lurf9+HEv8K5s6hdUn4036WL/j87MuDsl+GrWmCmrNsviyZ4Uuu
	 Vjh+fenchquIl86+PK4tvo/lo4fAsmJaTwwSh28W8J3Lq8X7niJIxWDqqgXgRKffWMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CODAsiPP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=es5LFPhH;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 110B8606A325
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 110B8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CODAsiPP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=es5LFPhH
Date: Thu, 10 Dec 2026 11:58:04 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903886;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uCvqotzckxqN7g1xhvjloFGtK9o0adLExEXbNTIkXgk=;
	b=CODAsiPPqulfkRfTWoJXrkTERa8UWe5VOEx9DiCOG9srIKTmlHB8Ur1z0opBtbg1O0M3gf
	X2uLExb4f2talYxiCst/UBIGHEqyx0H1FeA6d6asYQjrMLX6xYDPPqyV2sZoVCUUDSJK3L
	B7HC1ix3E7cx9EIsBeYnQ/l79zvG0/KofXwLMifgrfRebmQZv7DfQp6vyqRmZdk2JYxJrz
	0X1tw3k3keVJvuzHP+fgrsGBNCOfYkOmQAzsVoCZyhn9QETMusEspxVx7/OHaOSLPMcAQw
	YvMeDwHcuajxCPRYjfrDb5Pza0bHo4oO8+ZgZhGOhl3DL61/r/oSL2msuhlcmg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903886;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uCvqotzckxqN7g1xhvjloFGtK9o0adLExEXbNTIkXgk=;
	b=es5LFPhH2eo3Grqbnpwa9w/mWu9aUC+qE0QhnTSghxjV00vVviZB+PER68gwh7nMPqn+Az
	qHOGzlOJbrX9MaCA==
From: "thermal-bot for Rafael J. Wysocki" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPI: sysfs: Fix acpi_object_path()
 return value
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 daniel.lezcano@kernel.org
In-Reply-To: <3078664.e9J7NaK4W3@rafael.j.wysocki>
References: <3078664.e9J7NaK4W3@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690388477.2286038.13635525821343418069.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     3a8fa26fe0f10af17c6771f9b66a9d8d45d166d0
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//3a8fa26fe0f10af17c6771f9b66a9d8d45d166d0
Author:        Rafael J. Wysocki <rafael.j.wysocki@intel.com>
AuthorDate:    Fri, 04 Dec 2026 17:18:22 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 21:47:16 +01:00

ACPI: sysfs: Fix acpi_object_path() return value

Since acpi_get_name() returns an acpi_status which is a positive
number on failure, its return value should not be returned to the
caller by acpi_object_path().

Make acpi_object_path() return -ENODATA if acpi_get_name() fails.

Fixes: e49bd2dd5a50 ("ACPI: use PNPID:instance_no as bus_id of ACPI device")
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Link: https://patch.msgid.link/3078664.e9J7NaK4W3@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/device_sysfs.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/acpi/device_sysfs.c b/drivers/acpi/device_sysfs.c
index c5434b9..adc2d79 100644
--- a/drivers/acpi/device_sysfs.c
+++ b/drivers/acpi/device_sysfs.c
@@ -23,9 +23,8 @@ static ssize_t acpi_object_path(acpi_handle handle, char *b=
uf)
 	struct acpi_buffer path =3D {ACPI_ALLOCATE_BUFFER, NULL};
 	int result;
=20
-	result =3D acpi_get_name(handle, ACPI_FULL_PATHNAME, &path);
-	if (result)
-		return result;
+	if (ACPI_FAILURE(acpi_get_name(handle, ACPI_FULL_PATHNAME, &path)))
+		return -ENODATA;
=20
 	result =3D sysfs_emit(buf, "%s\n", (char *)path.pointer);
 	kfree(path.pointer);
