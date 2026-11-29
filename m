Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795922272;
	b=VK7tC6/r9s5yr5e57Dz2yKrCQ2JP1g+c+R0kvvVuLHq73SmVFXiCEVfbvb/gjULqgBkb
	 9LEP5baS65b/QptbfCs17d7I7K2YKnQRdz4Uj11IAi5OvVDCapElJelxrkfc5AKmv8Aaa
	 oSAahZySRTiN4/XyrYOHZfWoIgfo2PSrgbesBxEDaU5nfKPNzTRkZo7zB/UC+k2o/lgLy
	 pWloduEWx2o8WxWr3A+ve7F+PFqVlfBs1eisCqt3scjT1FrRD+KgGkecBqf8zi7wKUJfp
	 jAcDM6cNPIsGZQk+vhTWSJ+c9AnnQ+5CUgPH78BfCWlo2szOg1DxQ1XjNmwheDyrhxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795922272;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nLcYTVIAAFp10DfNCjZduJiS7PhXhbQlQ9V8ANYiAcM=;
	b=yRyUsKGI6voSy+vYktpcDyhaXPmQrz3HX3RaTMGWoJE0NcOVQwofS3D7h/dsziv3UO6Y
	 R1Muh6TBPWhLpTe8r9jP/p1SzL2sbDv82FZb/NDS5hE1K6kKNVXxUoyUHWPcxszrt3dHE
	 GRJomTm/k1zmPHCZD5E+JlqJp7u+gQB25GMvoEf7i1XdTr90NESl1CuX4ZMowIu+3GWcI
	 yFj4gmWkhalGNY8nhnOZJK3hsnH6JHJLajQBCkiXvvGD3Dd9GNUCdDK34Li8h7pKgkAsm
	 TsYWbXZfPpY8W9iQ4RLr+KQ8oI8cET19UcD8z+Gk5VJ13AtZ3UjJvHdX95tGO+08TlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TC6j81N+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A44606A31C;
	Sun, 29 Nov 2026 03:17:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TC6j81N+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795922272;
	b=AR1MLn3XHTwd4Ztqf8RBdhJl2Pfc6koARY1v1Y5/X13uGmBFp/iwIr4WcZ4XSLtYHwDo
	 44Jao91bH4kfw19isFxFUYXhnjKNiemHhMpCyqvCQgQq75e68f4/jZYFvWBamoQqCELmR
	 txkEqqLWV1meqn+6GEsrVgl4JKUEmQCQirb6bNsYsqJPMNRi3wKiqgBSoR42npnPXUhdp
	 s+Gev5Vty2UrPxxa/Nvb44LJczSg2sM+jTaufmPUMvs7PwEKjtd2nHduH2Vqbm9j1mJY0
	 Yc3zrsq1j7cEBCwzM6f+ffo5XVWSTI9n19tAnJY1C089yG8frnu6a9u1rKF6XQp1UZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795922272;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nLcYTVIAAFp10DfNCjZduJiS7PhXhbQlQ9V8ANYiAcM=;
	b=oSRRxjm1uQDQVk83pf0S2Ngqd1u1QzQDnRXbQTkP+RPrgNLc7VcqhYLc9x7IbebWBJxl
	 lwWLXZDstsJi4jVFlxVJZm2vbLcd78GjKyfLlJ/CtiE8DgULz/bzHfnCKGRIKkMp/88d6
	 1udTZoSnV1MrUowNQti1Wtv0K0jMeE14Oq8lNAPgiE1Mw+8iPyuKl1M9bdDhFe+WOshN4
	 Tm1cd5Lr6YW9zXG7DklMSl6IwiMre3YU6+/V4ebXBKfsPqqmFUDepPlvks3X9z1rKUCzh
	 /CYBbjocM63Cb5V9SvGd5XgjJvjkc5v1xaWRrqJiwqrZBVz4SXAjPNUAIsUtQVVxtLg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E21FD1F00898;
	Sun, 29 Nov 2026 03:17:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795922272;
	bh=nLcYTVIAAFp10DfNCjZduJiS7PhXhbQlQ9V8ANYiAcM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TC6j81N+HVN7RJW0AxD8/v2aDtRyMLqFVTErNU4MxE6u4MNBlMq8bNygf1CLD4JYY
	 wgfAL2rIXF5lyrxSkBxuZmYU79YkClvwUAbzaE5OBkhGS2TeytEMhUYmbrrhzxJx4x
	 lBaSZPeXryxXkx3wvctlZkduMi3S+52cNujs60cwpQbrBUDqox6bxIXCHxJJh/tA7k
	 hjC8QnO3ILkoZmzktkC8Mg3V5rXLGg4OS5xwLoPlLPToM8/rMuyKuUeTbAEVZOio0z
	 iIh8AVEHoXo3B06K7zfnxifNV2Jo83i0+AATGQXLXgEbor2FfhuEZtpaYoqI2QOKWF
	 4TdtaNw6XgChg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 786FC4E305;
	Sun, 29 Nov 2026 03:17:51 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Sat, 28 Nov 2026 21:17:49 -0600
Subject: [PATCH] power: supply: hwmon: reject writes that do not fit in an
 int
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261128-kbug-l100-v1-1-a175549834af@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAFyZC2sC/yXM0QpAMBSA4VfRubbaxoRXkQvmjIPQZlLy7obLr
 /7+CxxaQgdldIHFgxytS4CII9BDs/TIqAsGyWUmhMzZ1PqezYJzxovUmETlSqsMQr9ZNHR+r6r
 +7Xw7ot7fAdz3A1vSHJdtAAAA
X-Change-ID: 20261128-kbug-l100-094ff3585c56
To: Sebastian Reichel <sre@kernel.org>
Cc: Andrey Smirnov <andrew.smirnov@gmail.com>, 
 Guenter Roeck <linux@roeck-us.net>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795922271; l=2518;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=2IG9qfrBHVY5zndSoWUsPmZPFy3E1SqQ/V8fB6MNPJk=;
 b=caJmUE7GYtR4qXuToBhNiF9BxVFtI9MP3Ds3Shb3p0Tz+hYwRvycABgeVz/wq0yXAQn7+55sc
 3KL1P3G/6SEBrF7/WDNeS7aJB+7LfwLz75sh8CmO962ady980Efac+U
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

hwmon_attr_store() parses the user buffer with kstrtol() and passes the
resulting long to power_supply_hwmon_write(), which stores it in the int
member of union power_supply_propval before converting the unit:

	pspval.intval = val;

On 64-bit kernels a value outside the int range is silently truncated by
this assignment. For current and voltage attributes the following
check_mul_overflow() only sees the truncated value, and for temperature
attributes there is no check at all. Writing 4294967297 to in0_max, for
example, is accepted and sets VOLTAGE_MAX to 1000 uV instead of failing.

Return -EOVERFLOW, as the scaling overflow check already does, when the
value does not fit in an int.

The affected attributes are only writable by root and only exist for
supplies that mark the property writable.

Found by an automated code scan and confirmed by code inspection.

The fix and this changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Fixes: e67d4dfc9ff1 ("power: supply: Add HWMON compatibility layer")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The range check is placed before the narrowing assignment so that it
covers all three sensor types. -EOVERFLOW was chosen to match the error
the existing check_mul_overflow() path already returns. Clamping to the
int range, as many hwmon drivers do for limits, would be an alternative;
I kept rejecting because this function already rejects on overflow.

On 32-bit long and int have the same width, so nothing changes there.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/power/supply/power_supply_hwmon.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/power/supply/power_supply_hwmon.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/power/supply/power_supply_hwmon.c b/drivers/power/supply/power_supply_hwmon.c
index 95245e6a6baa..f76cbd7a6da1 100644
--- a/drivers/power/supply/power_supply_hwmon.c
+++ b/drivers/power/supply/power_supply_hwmon.c
@@ -279,6 +279,9 @@ power_supply_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
 	if (prop < 0)
 		return prop;
 
+	if (val < INT_MIN || val > INT_MAX)
+		return -EOVERFLOW;
+
 	pspval.intval = val;
 
 	switch (type) {

---
base-commit: f49a9afecd6d55842dab3f9b0ccb702d49db6654
change-id: 20261128-kbug-l100-094ff3585c56

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


