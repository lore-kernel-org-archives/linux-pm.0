Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903887;
	b=Kv6Xfp9/R8NyXSthn2Nh1Yh8Y9Ei1krmPDYx+XxIOKi9iTv8/woIL1pKWIJmLxhoHJRq
	 MbDeYMbSdc2J0FbfyD2azvwbtn/oCaaBI9J5Zo+bl8wmBBDWg0VhB6J7WL/QHDi3HtEQL
	 ON9aiki4h8gL90Yf2v5kVmmzurx2Ii89ysZUX+V0wV6w6Rgig6fFXkqpKXLngTwx5+vuK
	 kZUHDn5S0Y+2ibS/HSuJE9MwOiA6HC99lq6QVD2AA1wgTVNSyXA8peMeJtCKpY7d8EFJj
	 m+ufJDGX0VMvGFOVN8kC6wktkY1uGkJ0dWAm+OoMQpqB9NFkogpNmA54M7YRMNTgy3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903887;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=+tp7WwCCCdrM/cgiiBDA7RzROGP68PQwYGYqFF/X7kQ=;
	b=kmFV5kpEUECnoGVh8sX8sYuIaJxQpE/SQEiNaoDJOlQwxqlpf9QAygTqaC8TgtBfnHd3
	 wgO4UP+Ta0iRGzBImNYl4rK0zEcMCbt2ivEqcIIkOuje+CoBrWRv4OIhXHWHcOAI1FSQy
	 XeXqeP83fYFMIRF+9PDmTtKii2Usf3G+j3+TnRMCgdEEjm6EZRKac/rgJx4eCglZvV9Fo
	 asG7hPMR+uv6JjcE9D8BNzXUBu54nUiczd8dD5b3HXPBWioZTPDPfp7+rBWHq5cIYVUWd
	 c9/qMLnH8W0gnNixcYFrrBFD1y9eFf12UDJ/iLSa0isusgP2kojuqxmratYVzoqRX3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gLhY79sX;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qgQI4Ygz;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBC2606A6AC
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDBC2606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gLhY79sX;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qgQI4Ygz
Date: Thu, 10 Dec 2026 11:58:03 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903885;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+tp7WwCCCdrM/cgiiBDA7RzROGP68PQwYGYqFF/X7kQ=;
	b=gLhY79sXDXW+ttn7vu3sJPQIkdYdcbtSsPKiO2z9iliRWyGBvrvig+fB3Y4G8DDmjvsSqb
	inkzR1Ce8UbGutC82j4mnHN+TvJU2M6aZdzapO40aMkeqKEg9nfdFM4+EhTtcbYxK04Jxa
	jVzE0eJBgRUfGADqTDWI3wT35sZTGtKrfjK8q4n3CZVaQypgL9D0MeR5AFS/oofVTWLWPX
	tX+eUyi6c/uol9H1Hyv8FlJXODqQAeAfRvSWAs0QmTBPkNF0BQN+SzRQJvBsDa1mMs6IX1
	6DN9VniG6tjq/6oUkXQ2tf39Lmv0ITL64lVWqOi2BwDKlkfoUG7qNZMLbsurGA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903885;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+tp7WwCCCdrM/cgiiBDA7RzROGP68PQwYGYqFF/X7kQ=;
	b=qgQI4Ygz7SiYDuSs409v7X/Qck5oX2fe0gKK/D4uJ2qiu7WLsEWS9BUfZfWrSLX4YyBsS/
	daVzm8UHUO8nzGDQ==
From: "thermal-bot for Rafael J. Wysocki" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPI: utils: Add acpi_path_free and
 adjust acpi_handle_path()
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 daniel.lezcano@kernel.org
In-Reply-To: <3455879.44csPzL39Z@rafael.j.wysocki>
References: <3455879.44csPzL39Z@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690388329.2286038.4633031744612426150.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     64ad70f4bb33589822b1817503018961db7a9b83
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//64ad70f4bb33589822b1817503018961db7a9b83
Author:        Rafael J. Wysocki <rafael.j.wysocki@intel.com>
AuthorDate:    Fri, 04 Dec 2026 17:20:13 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 21:47:16 +01:00

ACPI: utils: Add acpi_path_free and adjust acpi_handle_path()

Introduce acpi_path_free for auto-freeing ACPI object paths returned
by acpi_handle_path() and adjust the latter to return a const char
pointer because that's what all of its users assign it to.  While at
it, clean up the acpi_handle_path() function body a bit.

Use acpi_path_free in acpi_handle_printk() and __acpi_handle_debug()
that already call acpi_handle_path() and make acpi_object_path()
call acpi_handle_path() and use acpi_path_free to reduce code
duplication.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
[ rjw: Kerneldoc comment refinement ]
Link: https://patch.msgid.link/3455879.44csPzL39Z@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/device_sysfs.c | 10 +++-------
 drivers/acpi/utils.c        | 19 +++++++++----------
 include/linux/acpi.h        |  5 ++++-
 3 files changed, 16 insertions(+), 18 deletions(-)

diff --git a/drivers/acpi/device_sysfs.c b/drivers/acpi/device_sysfs.c
index adc2d79..68353c3 100644
--- a/drivers/acpi/device_sysfs.c
+++ b/drivers/acpi/device_sysfs.c
@@ -20,15 +20,11 @@
=20
 static ssize_t acpi_object_path(acpi_handle handle, char *buf)
 {
-	struct acpi_buffer path =3D {ACPI_ALLOCATE_BUFFER, NULL};
-	int result;
-
-	if (ACPI_FAILURE(acpi_get_name(handle, ACPI_FULL_PATHNAME, &path)))
+	const char *path __free(acpi_path_free) =3D acpi_handle_path(handle);
+	if (!path)
 		return -ENODATA;
=20
-	result =3D sysfs_emit(buf, "%s\n", (char *)path.pointer);
-	kfree(path.pointer);
-	return result;
+	return sysfs_emit(buf, "%s\n", path);
 }
=20
 struct acpi_data_node_attr {
diff --git a/drivers/acpi/utils.c b/drivers/acpi/utils.c
index 27ab228..195c997 100644
--- a/drivers/acpi/utils.c
+++ b/drivers/acpi/utils.c
@@ -599,18 +599,21 @@ EXPORT_SYMBOL(acpi_evaluate_ost);
  * acpi_handle_path: Return the object path of handle
  * @handle: ACPI device handle
  *
- * Caller must free the returned buffer
+ * Caller must ensure that the returned buffer will be freed.
  */
-char *acpi_handle_path(acpi_handle handle)
+const char *acpi_handle_path(acpi_handle handle)
 {
 	struct acpi_buffer buffer =3D {
 		.length =3D ACPI_ALLOCATE_BUFFER,
 		.pointer =3D NULL
 	};
=20
-	if (in_interrupt() ||
-	    acpi_get_name(handle, ACPI_FULL_PATHNAME, &buffer) !=3D AE_OK)
+	if (in_interrupt())
 		return NULL;
+
+	if (ACPI_FAILURE(acpi_get_name(handle, ACPI_FULL_PATHNAME, &buffer)))
+		return NULL;
+
 	return buffer.pointer;
 }
=20
@@ -628,19 +631,17 @@ char *acpi_handle_path(acpi_handle handle)
 void
 acpi_handle_printk(const char *level, acpi_handle handle, const char *fmt, .=
..)
 {
+	const char *path __free(acpi_path_free) =3D acpi_handle_path(handle);
 	struct va_format vaf;
 	va_list args;
-	const char *path;
=20
 	va_start(args, fmt);
 	vaf.fmt =3D fmt;
 	vaf.va =3D &args;
=20
-	path =3D acpi_handle_path(handle);
 	printk("%sACPI: %s: %pV", level, path ? path : "<n/a>", &vaf);
=20
 	va_end(args);
-	kfree(path);
 }
 EXPORT_SYMBOL(acpi_handle_printk);
=20
@@ -660,19 +661,17 @@ void
 __acpi_handle_debug(struct _ddebug *descriptor, acpi_handle handle,
 		    const char *fmt, ...)
 {
+	const char *path __free(acpi_path_free) =3D acpi_handle_path(handle);
 	struct va_format vaf;
 	va_list args;
-	const char *path;
=20
 	va_start(args, fmt);
 	vaf.fmt =3D fmt;
 	vaf.va =3D &args;
=20
-	path =3D acpi_handle_path(handle);
 	__dynamic_pr_debug(descriptor, "ACPI: %s: %pV", path ? path : "<n/a>", &vaf=
);
=20
 	va_end(args);
-	kfree(path);
 }
 EXPORT_SYMBOL(__acpi_handle_debug);
 #endif
diff --git a/include/linux/acpi.h b/include/linux/acpi.h
index 9d3f039..64010c6 100644
--- a/include/linux/acpi.h
+++ b/include/linux/acpi.h
@@ -1280,7 +1280,10 @@ static inline void acpi_ec_set_gpe_wake_mask(u8 action=
) {}
 #endif
=20
 #ifdef CONFIG_ACPI
-char *acpi_handle_path(acpi_handle handle);
+DEFINE_FREE(acpi_path_free, const char *, if (_T) ACPI_FREE((void *)_T));
+
+const char *acpi_handle_path(acpi_handle handle);
+
 __printf(3, 4)
 void acpi_handle_printk(const char *level, acpi_handle handle,
 			const char *fmt, ...);
