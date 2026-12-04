Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373695;
	b=mxG9yoYSMPVuZBV+S2trqz0XADlvSvlrpO/VWiS0q0zhdOxeEDOmyFyDrqFJhLr6unn0
	 QOLnkCdA1P69115dOPyDCfo7WbfhBW/Hufo7jfBNqOFDqlLIdE9endBmtX/hqCOHfdwk+
	 xAOqEunZaRTYOMC4eIpWDgTKUntyVoM9UoMTLiId5XhfquNp15v+SBNtayaXmcNZ5FtZV
	 lPQt1qAJu85bYsWqHPoDzO/WGXs4IpKLtpml4NWZ4SS8aHRq3tY035s0ktWzarOlY1aaH
	 Zg6g2LOYj6JgZK8UQSYTSji64RybHAEAJIrwHsUQ9pR4TKXnvbH/S//2VYkf3cVrd5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373695;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mY9RMVjS+BVjauggUa48X1oyPAs9Tue6OqaCnnDqPXk=;
	b=O99BYV9PQTYeHXyYFI5WphS9CtMOiLOuriLUq86BHjHrRSPyaorYRzgSZLMcwdHM9Idc
	 QGbJZCEJVUcs0THtMqzl+7B6xXoYbgol2sSB/QLaorfBDoe8rUzK+PP9dxPJwIj9MN67w
	 y7Jv4qciWVg9GuI/YKtrtalhirbdG4wL6WqFBsupuc/6i1Ao9N6f7O0Tjh8W9xIWTR/DV
	 eYGz3TmJM+OGWTKqqXQ7o0aSSdyLt5oOlH5VToC3maWECz4pia/raBrxwWJ3ZvQxYEe9U
	 027lU6JA5CvfzuvhrkrxEKEGwc1op7KRLB22uVTswTZYUoPOebAra3O+z2chgyLWy+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIoFk4+5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213D3606A69F
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 08:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIoFk4+5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0D961F00897;
	Fri,  4 Dec 2026 08:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796373695;
	bh=mY9RMVjS+BVjauggUa48X1oyPAs9Tue6OqaCnnDqPXk=;
	h=From:To:Cc:Subject:Date;
	b=jIoFk4+5rkPEhPCXqRYtFiUFqmTjNmlgrziqeGhFieFomPRlFq/mEj8l8sfe8yg+3
	 e3ej3OhfKpIcfIILfJ7qrL2ADScj6D08MSdtRxjVBKcl6+8I9r9hJBvAzsklRI1/Nq
	 mKSQj72UHiPEuirrjgql+qXEWpmRsuukGWyVqLquXXqtlHmySmQCRWuyY7rm8xUAqp
	 pMjSL65F0QEohEE9v6x7cASAGtl2ZzBL7oRO0Synxvq6Eca84JqI7TaCECeugTgmz8
	 UeYSj8nBYwwZVkQwGypNPU9a/daOxW8EvsUnIsaeSTRqIdqg83YU8PSHHkpoyDyxCW
	 vVvvWHViucWgg==
From: Geert Uytterhoeven <geert@kernel.org>
To: Serv Pol <servpol@tuta.io>,
	Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [PATCH] power: supply: BATTERY_GL_E750_MCU should depend on ATH79
Date: Fri,  4 Dec 2026 09:41:30 +0100
Message-ID: <dfa0b288f4ab6075986c76b85989fe3488955394.1796373577.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Geert Uytterhoeven <geert+renesas@glider.be>

The GL.iNet GL-E750 MCU is only present on GL.iNet GL-E750 travel
routers, which are based on a Qualcomm Atheros QCA9531 SoC.  Hence add a
dependency on ATH79, to prevent asking the user about this driver when
configuring a kernel without support for Qualcomm Atheros SoC support.

Fixes: 63891e7ef8a62e66 ("power: supply: Add GL.iNet GL-E750 MCU battery driver")
Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
---
 drivers/power/supply/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/power/supply/Kconfig b/drivers/power/supply/Kconfig
index 69dad23c847bc836..f59ce21c82f49fda 100644
--- a/drivers/power/supply/Kconfig
+++ b/drivers/power/supply/Kconfig
@@ -1249,6 +1249,7 @@ config BATTERY_GL_E750_MCU
 	tristate "GL.iNet GL-E750 status MCU battery driver"
 	depends on SERIAL_DEV_BUS
 	depends on OF || COMPILE_TEST
+	depends on ATH79 || COMPILE_TEST
 	help
 	  Say Y or M here to enable the battery driver for the status
 	  microcontroller of the GL.iNet GL-E750 (Mudi) travel router.
-- 
2.43.0

