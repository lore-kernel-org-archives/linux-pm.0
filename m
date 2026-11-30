Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051376;
	b=fKj0gcZv8JvhfzoiTyMCrsbWu/UQCWyjcpUCYZj3wbbarsMXNjgj9Ko+JdS6Eim/Z42u
	 bGbS7buUlODKGs9p+4rNxXYFwRVc67CuChNZDqiG6FVa/OYI6tjZQpNK/oIK325bcWwfq
	 KdwAOr8qdOuRgHvrCEVYVZKyUu9b3OTbQncgL2UogFgKuJk3SBCUtINRPXRDw7mDSK5LJ
	 hZZ6micJBPFPPtkxi/enpP4Fc+iGDrMeOUYzmJMzPadxwus1/E6mc7stkwYO+qR809tAs
	 NF3U8YPiPMOi+s9AoQbQxskZ4Lig+0dBnbSRcmSNYTdYMZ8OVsWwweAi5OpARgR69vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051376;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=/5z7/MbWOPisSK1sWENgoBrGszWhxCvwOmHSNMipFiE=;
	b=dfrz7CeDoAZ9Vyz5IMDZkcTfY0KJL9w0BHXwtV9cN7VhWYU7NrJcubCv10GTS106nRR0
	 fg9On6oyQF2z8UYRkexuGRuL0Lh0gO2UDXeo+cqpfwL7LCQLSklWVjXgGOckl1P8E7k32
	 /xQM/oFux8H7SKRaV/WzYsGRcVMdojUwkckvj0ZEpQu9TPEt2NYYkTCiIfl+zMGKxgt1/
	 NAPcLaBERHoe6XPhGjOWm4pX+wAyl3ZTqrXLGcKWq+ujfaFKvIWkVSg21tveAFtltceM2
	 NPrkMbNBNXPG8pmuXdgQN4Mq5+7rQIR8t6l6+N5SHElZxQdKlljdL/+tb4oauzwNy0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2KHwAeQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80571606A327;
	Mon, 30 Nov 2026 15:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2KHwAeQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 851FF1F00897;
	Mon, 30 Nov 2026 15:09:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051376;
	bh=/5z7/MbWOPisSK1sWENgoBrGszWhxCvwOmHSNMipFiE=;
	h=From:To:Cc:Subject:Date;
	b=H2KHwAeQV6IBvBOUVQi0oLT5Rsy15xMxBFOr4KxRbnZfPVc6CM1x5kUw3erieowmb
	 vlOQx/ZdXAFH2zUMFPoV+AAdhXnIAyuYpaXDKdRu76mRtavFnClWdOYCrLciuJGll8
	 IRQGvlnYrBDm01c+g4MZFJ3MOBp8he11Ynf7baLIX2BhYHNzkFCcsA933S7rEis8PB
	 Usvh0nOn8JN7kALDwX7YHqGV87g0ypIPoORHpeIjznvWzNJ3Q7yV9Izqv7dWvKdWiI
	 aHE4aWjnpZZeW+XUnc0TI5hGXZ1pLXGlnjJruohdCbueHioTQ+x1tegVG+HW9Lr/Eq
	 9NMPa/NANGpRw==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
 Brian Norris <briannorris@chromium.org>
Subject:
 [PATCH v1] ACPI: TAD: Remove redundant pm_runtime_suspend() from probe
Date: Mon, 30 Nov 2026 16:09:33 +0100
Message-ID: <8773776.T7Z3S40VBb@rafael.j.wysocki>
Organization: Linux Kernel Development - Intel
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

The pm_runtime_suspend() call in acpi_tad_probe() is redundant
because __driver_probe_device() calls pm_request_idle() after
running the probe callback, so drop it.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpi_tad.c |    1 -
 1 file changed, 1 deletion(-)

--- a/drivers/acpi/acpi_tad.c
+++ b/drivers/acpi/acpi_tad.c
@@ -923,7 +923,6 @@ static int acpi_tad_probe(struct platfor
 	 */
 	pm_runtime_set_active(dev);
 	pm_runtime_enable(dev);
-	pm_runtime_suspend(dev);
 
 	/*
 	 * acpi_tad_remove() needs to run after unregistering the RTC class



