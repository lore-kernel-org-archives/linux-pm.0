Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903894;
	b=SuCJji/ZxdDMcnowCd7P+Lt/mhkMOHdljlObRGro67PWz4N2IHIsc6914AuL+Lc3BoLi
	 FDmvMFTjXMRW8hTmrSbIXZusQ9smI0D5gIE39kLlUJLijvGWCzYhg8Z1WElVgHkhgPPOD
	 QsCHnlvS/EXEdOXC/HBP41N0AH2KJ7gVURPOroOXaOAnP9CQwTyiptrxfmjuSQk4/P1pA
	 yALltcmVPX9t5xb3xleCkQy9rm5q7soKiCZ4Mb8u8qN1ut+MAEAVbf/yEW4zTVq6y+G4S
	 WvSR+vjnI4NtA1Fkvii90Bt33G8nFfU6tRj7B7C4tZ5i0acoxYt7lYFWrSrH7t7ok2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903894;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=w5q9+SQoAzbxJJ/IOoaSsV4J+piYfmGsquXmCXVdm5A=;
	b=4yLR4FJQ9pZ+QSeqc6/sjFI5Jc+zhFRm6PiNjIaJjnLly2JfwHFfjmAEQmWZqd4YMvpg
	 z4wT23pqkhXYxL7w3b06AmJ0Qg7bXmRbwKdAARn/wjCIS8cSg6oarMkGaRPfNwuoWzqYC
	 7R3hFS65+GKnOzxYF3RizL0SDhQ6g7TeQoxlP439oLgMGtMJP2f93hdlEZvg3tXeHNTSz
	 5nM0eieej+PxfPTsS+1mYR9X+oBvpNPmeN6anCTTceJnBfrr+lR6H9LRSIluL4Ld5R2uS
	 oRvjF/pVGy2JmhhKjklhfpHHXeFDOAs7/L7Ik3gdZms3MB8kvAj3CYuGVShoN5KNnYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=sPAx3tTs;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xsHWVVaC;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 064D8606A31A;
	Thu, 10 Dec 2026 11:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 064D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=sPAx3tTs;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xsHWVVaC
Date: Thu, 10 Dec 2026 11:58:10 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903892;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w5q9+SQoAzbxJJ/IOoaSsV4J+piYfmGsquXmCXVdm5A=;
	b=sPAx3tTsnLFjXm39gv2hIRlV/bhYqWNAFf8+UEPEHQVudJlZjUa1ztVl/Dwozo4aILHnWT
	2JGHYgOc3tMvcE7VyAoXB1Gu6CnrRte9lbzawzjNDPyFp0eWWSttOq5RCAVdssGeRpd+GV
	/65hkX4caVDtFXG4ECw9ia3p306ekKYRF4VE4xlFmsCP9lQ0y6KeZfGfyO1jjPQVnJYQuQ
	JlGdYE2b7YmZp3IUGHP8oej6oduyjg/Qamdj2W5rrHOSdcRpd++xvNMZ6lmV5SK+iRBt9Z
	Har9RBq4dNqFAQ+76zu6dUvBEyFpwaY/ktvaV2/sJsXgZj3em8tcnDEF/VHiaA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903892;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w5q9+SQoAzbxJJ/IOoaSsV4J+piYfmGsquXmCXVdm5A=;
	b=xsHWVVaC+pXAdnKRh14pX1Sv+i4Kx/fQL7riZvtWSpfbiGyR5vr04j4vT5GUH86JYUfhqF
	x3coY6pOYdGu7uDw==
From: "thermal-bot for Lee Jones" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] tools/thermal/tmon: Open log file with
 O_NOFOLLOW before validating and truncating
Cc: stable@vger.kernel.org, Lee Jones <lee@kernel.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261203195529.3063246-9-lee@kernel.org>
References: <20261203195529.3063246-9-lee@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690389097.2286038.3370886778729985891.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     a036663b902c18ce5c2a22aac8433bef9e681078
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//a036663b902c18ce5c2a22aac8433bef9e681078
Author:        Lee Jones <lee@kernel.org>
AuthorDate:    Thu, 03 Dec 2026 19:54:19=20
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 21:32:45 +01:00

tools/thermal/tmon: Open log file with O_NOFOLLOW before validating and trunc=
ating

prepare_logging() opens /var/tmp/tmon.log with fopen(..., "w+") before
checking lstat() for symlinks or ownership.  Because tmon runs as root
and fopen("w+") follows symlinks and immediately truncates the target,
a local attacker can clobber arbitrary files via a symlink in /var/tmp.

Open the log file with open(..., O_RDWR | O_CREAT | O_NOFOLLOW |
O_CLOEXEC, 0600) without O_TRUNC, validate that the opened descriptor
refers to a regular file owned by the current user via fstat(), and
only then call ftruncate() and fdopen().

Fixes: 951fda3d8c64 ("tmon: Check log file for common secuirty issues")
Closes: https://sashiko.dev/#/bug/linux-d4578ca3-42ad-4e17-b59d-fc6d213bd412
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261203195529.3063246-9-lee@kernel.org
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 tools/thermal/tmon/tmon.c | 36 ++++++++++++++++++++++++------------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/tools/thermal/tmon/tmon.c b/tools/thermal/tmon/tmon.c
index 70a2ec5..701163b 100644
--- a/tools/thermal/tmon/tmon.c
+++ b/tools/thermal/tmon/tmon.c
@@ -8,6 +8,7 @@
  */
=20
 #include <getopt.h>
+#include <fcntl.h>
 #include <unistd.h>
 #include <stdio.h>
 #include <stdlib.h>
@@ -130,37 +131,48 @@ static void start_syslog(void)
=20
 static void prepare_logging(void)
 {
-	int i;
+	int i, fd;
 	struct stat logstat;
=20
 	if (!logging)
 		return;
 	/* open local data log file */
-	tmon_log =3D fopen(TMON_LOG_FILE, "w+");
-	if (!tmon_log) {
+	fd =3D open(TMON_LOG_FILE, O_RDWR | O_CREAT | O_NOFOLLOW | O_CLOEXEC,
+		  0600);
+	if (fd < 0) {
 		syslog(LOG_ERR, "failed to open log file %s\n", TMON_LOG_FILE);
 		return;
 	}
=20
-	if (lstat(TMON_LOG_FILE, &logstat) < 0) {
+	if (fstat(fd, &logstat) < 0) {
 		syslog(LOG_ERR, "Unable to stat log file %s\n", TMON_LOG_FILE);
-		fclose(tmon_log);
-		tmon_log =3D NULL;
+		close(fd);
 		return;
 	}
=20
 	/* The log file must be a regular file owned by us */
-	if (S_ISLNK(logstat.st_mode)) {
-		syslog(LOG_ERR, "Log file is a symlink.  Will not log\n");
-		fclose(tmon_log);
-		tmon_log =3D NULL;
+	if (!S_ISREG(logstat.st_mode)) {
+		syslog(LOG_ERR, "Log file is not a regular file.  Will not log\n");
+		close(fd);
 		return;
 	}
=20
 	if (logstat.st_uid !=3D getuid()) {
 		syslog(LOG_ERR, "We don't own the log file.  Not logging\n");
-		fclose(tmon_log);
-		tmon_log =3D NULL;
+		close(fd);
+		return;
+	}
+
+	if (ftruncate(fd, 0) < 0) {
+		syslog(LOG_ERR, "Unable to truncate log file %s\n", TMON_LOG_FILE);
+		close(fd);
+		return;
+	}
+
+	tmon_log =3D fdopen(fd, "w+");
+	if (!tmon_log) {
+		syslog(LOG_ERR, "failed to open log file %s\n", TMON_LOG_FILE);
+		close(fd);
 		return;
 	}
=20
