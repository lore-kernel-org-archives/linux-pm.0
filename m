Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903960;
	b=F5rpB5bpX6OQXCZ8mLsmjWSVWWf8//lTxd45ezgsQT6hqoN+7QxnhNQi2BjlYRUroN3F
	 F6CF7svp1loNBOd+j/Ie/+fq02FsjJp3NhZGTaXwXdqMC/Je+8330T9gr+4VfHljq9wSo
	 X/CWbO3ydzqkR4yXeRaJHq4IKtFE3cSuV1Cn+1hb2VSYHTaEP6Thmt7G9gDE36Z58XN4B
	 ubZItFCdqsFHwewN5Z1tIwbptBrz5koGcnuc+RAJ8RId8aXobDEflhCXVEBiEdOmxRUsL
	 b9RrACPorvc9NQf5WDwzLGzq37JdwZNtKw325lXfKwvU5QKV4kDiH+3J0dAdilkgr+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903960;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=n4TTlr/hHNANKEq3U4+t5SuR7kLPPfqk+dzhPnzKFz4=;
	b=cAHe1FC4S2PW50DGMVSiC9fSEMi/gbFVQdwwU29KgflSuQYqHSFgKhba8Rsqt9uO/czL
	 lAnMp0X3NF8JbvCLbTNckEa6E9Is8rO5ojmKncLVhHRMoubyV/sJp/VH2MxheanjU87XO
	 OuKDo8Nydc46i5wTSj2WAw60mP4ghKoEwLgDDt+ueyXhpp2FNWSQN3fGpiCCTN/BgyM6d
	 C4WACCNpQ8tZFT5BzKbKyvHzP/8E1wOq94rm5bP10cbeHHmie2a4yPISKXA7Ot0TI2yHN
	 RE/J2FuaHCexGy8MUMV6jf+9FTxQocp5Rpq9/RGflwZFWhnN3SRMdHUPEefKMoYoj+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ImvNfmKu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=RhXiUSYT;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE349606A31D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE349606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ImvNfmKu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=RhXiUSYT
Date: Thu, 10 Dec 2026 11:59:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903958;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=n4TTlr/hHNANKEq3U4+t5SuR7kLPPfqk+dzhPnzKFz4=;
	b=ImvNfmKuNOByl9wNZqjTxte4/BpHaKuWu0xgNOXp4uyWtrmaBb1vIcgoB3yMKLiot6qiI4
	9uO/X81pMAMy61pS1HzWZyHAZ52NRASXdGq9LYwwnHu3eJKY0lUHUMEP8MW/ojQTLqDPo1
	3887WKy8fMQJ1AlMA1f/x/o1Ym+nvwGQwvpg80oWA7kbqMrwIWVU/lTH7KpBz8Fx/hWQjI
	nnSar70jSZhgjXIovZX+PuTCy9eOA3Aizy4bAwJkwK7dQymPJaiSBcvUVjB8hCvk6Iikij
	rNQXeMDX8JsFnAHbABzx9TUocsueHy5nMEpu8At/PAHtX/0v12n3OVk8w+XBLA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903958;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=n4TTlr/hHNANKEq3U4+t5SuR7kLPPfqk+dzhPnzKFz4=;
	b=RhXiUSYTdazXXPVa7ebpRo9IYno+HQF2ltk1sIvHcRXXtNcWyN2pZN4f7aoyPDC/Mc11ga
	MsMQtwHIz+uHsWAA==
From: "thermal-bot for Rafael J. Wysocki" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPI: fan: Use acpi_handle_debug/err()
 for diagnostic messages
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 Armin Wolf <W_Armin@gmx.de>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 daniel.lezcano@kernel.org
In-Reply-To: <2374022.iZASKD2KPV@rafael.j.wysocki>
References: <2374022.iZASKD2KPV@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690395674.2286038.17033229500076143317.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     e357651a132e2369fc0c68a0227a621f302b706f
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//e357651a132e2369fc0c68a0227a621f302b706f
Author:        Rafael J. Wysocki <rafael.j.wysocki@intel.com>
AuthorDate:    Wed, 25 Nov 2026 15:10:29 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Thu, 26 Nov 2026 15:15:08 +01:00

ACPI: fan: Use acpi_handle_debug/err() for diagnostic messages

Use acpi_handle_debug() or acpi_handle_err() for printing all of the
remaining diagnostic messages in the ACPI fan driver core code that
are still printed relative to the fan ACPI device object.

It is better to print them relative the device object's path in the
ACPI namespace because that's where the problems actually happen.

Also, add FW_BUG to error messages printed on errors that cause probe
to fail.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Armin Wolf <W_Armin@gmx.de>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Link: https://patch.msgid.link/2374022.iZASKD2KPV@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/fan_core.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/acpi/fan_core.c b/drivers/acpi/fan_core.c
index f1efa0d..95ffacf 100644
--- a/drivers/acpi/fan_core.c
+++ b/drivers/acpi/fan_core.c
@@ -109,7 +109,8 @@ static int fan_get_state_acpi4(struct acpi_fan *fan, unsi=
gned long *state)
 	if (fan->fif.fine_grain_ctrl) {
 		/* This control should be same what we set using _FSL by spec */
 		if (fst.control > 100) {
-			dev_dbg(&device->dev, "Invalid control value returned\n");
+			acpi_handle_debug(device->handle,
+					  "Invalid control value returned\n");
 			goto match_fps;
 		}
=20
@@ -123,7 +124,7 @@ match_fps:
 			break;
 	}
 	if (i =3D=3D fan->fps_count) {
-		dev_dbg(&device->dev, "No matching fps control value\n");
+		acpi_handle_debug(device->handle, "No matching fps control value\n");
 		return -EINVAL;
 	}
=20
@@ -193,7 +194,7 @@ static int fan_set_state_acpi4(struct acpi_fan *fan, unsi=
gned long state)
=20
 	status =3D acpi_execute_simple_method(device->handle, "_FSL", value);
 	if (ACPI_FAILURE(status)) {
-		dev_dbg(&device->dev, "Failed to set state by _FSL\n");
+		acpi_handle_debug(device->handle, "Failed to set state by _FSL\n");
 		return -ENODEV;
 	}
=20
@@ -236,13 +237,13 @@ static int acpi_fan_get_fif(struct acpi_fan *fan, struc=
t acpi_device *device)
=20
 	union acpi_object *obj __free(acpi_object_free) =3D buffer.pointer;
 	if (!obj || obj->type !=3D ACPI_TYPE_PACKAGE) {
-		dev_err(&device->dev, "Invalid _FIF data\n");
+		acpi_handle_err(device->handle, FW_BUG "Invalid _FIF data\n");
 		return -ENODATA;
 	}
=20
 	status =3D acpi_extract_package(obj, &format, &fif);
 	if (ACPI_FAILURE(status)) {
-		dev_err(&device->dev, "Invalid _FIF element\n");
+		acpi_handle_err(device->handle, FW_BUG "Invalid _FIF element\n");
 		return -ENODATA;
 	}
=20
@@ -281,7 +282,7 @@ static int acpi_fan_get_fps(struct acpi_fan *fan, struct =
device *dev,
=20
 	union acpi_object *obj __free(acpi_object_free) =3D buffer.pointer;
 	if (!obj || obj->type !=3D ACPI_TYPE_PACKAGE || obj->package.count < 2) {
-		dev_err(&device->dev, "Invalid _FPS data\n");
+		acpi_handle_err(device->handle, FW_BUG "Invalid _FPS data\n");
 		return -ENODATA;
 	}
=20
@@ -297,7 +298,8 @@ static int acpi_fan_get_fps(struct acpi_fan *fan, struct =
device *dev,
 		status =3D acpi_extract_package(&obj->package.elements[i + 1],
 					      &format, &fps);
 		if (ACPI_FAILURE(status)) {
-			dev_err(&device->dev, "Invalid _FPS element\n");
+			acpi_handle_err(device->handle,
+					FW_BUG "Invalid _FPS element\n");
 			return -ENODATA;
 		}
 	}
