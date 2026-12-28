Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469966;
	b=n/5QVOsWsHHpNSolaE/+oYFG/tdZrtRZWJ4dPBev9YN2bhdUEyVVOHSiUoLNRcUMkgsH
	 w1rfQgYKOoSUdKaj3K6Rdhu2uhIRo1fci9Lfav2LQxiDx/MD1TZj60BqSTeOazDRMRMH+
	 Dtua+ePwBnvjPT9VpoF37ic63todzs02YvQaa9+f4pP0XLkfxjv1CD9lORpKZHlNdk2oD
	 ruj/roEBkWPDwejdqHPaKCQozcMkIMjn0AAE2Msm/oAk54JXiM4EDiPITiXlaoyxFT66C
	 Puub2VHGCvUwIyToJN4D6HvhYJYpC48SzRjncGsifDel2m3kZ3OYwYSB70pN+kBClNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469966;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=qMrtd1MmXuKQEdzO2AqKFXVBiawtguPemjc3GvDFBlE=;
	b=VDi04B/OBxnEssT3mVHT8mXZKGP4xU6j2ULEpjNB15axIpUL4LiJ6QjMVYqp98FYWGQ8
	 GR3Ghn64hgYbpEifxn1KOwiYFlSF1G+kZkzuWExMuflT878n9tQiSA/QPUPPO0LKBYPJ1
	 Jd5eMn687si56E7/YCEm7qL4QJvMvWJ6AULdx4DkfH2NUUjrizn4miD3pW/qLuJ379hKx
	 HQMP92pv9aVmE7Nn5ptW8bMm8KlTylvNPSgGFv8K9oDhRy3o8flDSYuuFph4C+uUUpQ8Q
	 ZXB3S+WtVDSlPlR4/KZiZVDhMPFG89QIu0gIeAj7G8zHf4t4ADHRslW9DRqhXQYlmXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0dZv9vY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FEB606A31F;
	Mon, 28 Dec 2026 14:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0dZv9vY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49C151F000DA;
	Mon, 28 Dec 2026 14:59:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469966;
	bh=qMrtd1MmXuKQEdzO2AqKFXVBiawtguPemjc3GvDFBlE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B0dZv9vY35EzSdJLAdXuoLM0BUtba/776W2oELfMuYiR7TGLRbKNmCPvXG4vNPEXv
	 j1PAhENSqE2XdCLREuoEmk46Lc1AUp8mH+IfSOW2xFr7vs1JI2hKGoHTnRCcAPqduZ
	 bHS0Qf2hshBKHa7bDqVT1DHe7+0nx0gzEDD8NDLB4M/Fv3pgB4IoKQCaA23Hg0F9O8
	 Ynn1GHFufliUpXlRRiBigu3tNSccGZAhb/3U+jAfdM/ao827OuBzKfvvkp13auPQmY
	 8rMwd71E5BY+/Hygb5C5ntkGijd2V8kae9ma4sI40i4rx4bfAKky8cx9ncGhyxRphE
	 +UcbH+yIM62xg==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Elijah Mock <elijah@elijahmock.com>
Subject:
 [PATCH v1.1 03/14] ACPI: PM: Make acpi_power_transition() check
 power_resources
Date: Mon, 28 Dec 2026 15:59:22 +0100
Message-ID: <2863366.mvXUDI8C0e@rafael.j.wysocki>
Organization: Linux Kernel Development - Intel
In-Reply-To: <5127992.GXAFRqVoOG@rafael.j.wysocki>
References: <5127992.GXAFRqVoOG@rafael.j.wysocki>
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

Since the majority of acpi_power_transition() callers check
power.flags.power_resources before calling it, add that check to
acpi_power_transition() itself and remove it from those callers.

However, since the removed checks prevented acpi_power_transition()
from being called for devices without power resources, rearrange the
initial checks in it to make it return 0 (success) for those devices
before checking its state argument to avoid changing the observable
behavior of the code.

No intentional functional impact.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---

v1 -> v1.1
   * Rearrange the initial checks in acpi_power_transition() (Sashiko,
     https://sashiko.dev/#/patchset/5127992.GXAFRqVoOG%40rafael.j.wysocki)

---
 drivers/acpi/device_pm.c |   28 ++++++++++++----------------
 drivers/acpi/power.c     |   10 ++++++++--
 2 files changed, 20 insertions(+), 18 deletions(-)

--- a/drivers/acpi/device_pm.c
+++ b/drivers/acpi/device_pm.c
@@ -227,16 +227,13 @@ int acpi_device_set_power(struct acpi_de
 				goto end;
 		}
 
-		if (device->power.flags.power_resources)
-			result = acpi_power_transition(device, target_state);
+		result = acpi_power_transition(device, target_state);
 	} else {
 		int cur_state = device->power.state;
 
-		if (device->power.flags.power_resources) {
-			result = acpi_power_transition(device, ACPI_STATE_D0);
-			if (result)
-				goto end;
-		}
+		result = acpi_power_transition(device, ACPI_STATE_D0);
+		if (result)
+			goto end;
 
 		if (cur_state == ACPI_STATE_D0) {
 			int psc;
@@ -466,15 +463,14 @@ int acpi_device_update_power(struct acpi
 		if (result)
 			return result;
 	} else {
-		if (device->power.flags.power_resources) {
-			/*
-			 * We don't need to really switch the state, bu we need
-			 * to update the power resources' reference counters.
-			 */
-			result = acpi_power_transition(device, state);
-			if (result)
-				return result;
-		}
+		/*
+		 * We don't need to really switch the state, but we need to
+		 * update the power resources' reference counters.
+		 */
+		result = acpi_power_transition(device, state);
+		if (result)
+			return result;
+
 		device->power.state = state;
 	}
 	if (state_p)
--- a/drivers/acpi/power.c
+++ b/drivers/acpi/power.c
@@ -851,10 +851,16 @@ int acpi_power_transition(struct acpi_de
 {
 	int result = 0;
 
-	if (!device || (state < ACPI_STATE_D0) || (state > ACPI_STATE_D3_COLD))
+	if (!device)
 		return -EINVAL;
 
-	if (device->power.state == state || !device->flags.power_manageable)
+	if (!(device->flags.power_manageable && device->power.flags.power_resources))
+		return 0;
+
+	if (state < ACPI_STATE_D0 || state > ACPI_STATE_D3_COLD)
+		return -EINVAL;
+
+	if (device->power.state == state)
 		return 0;
 
 	if ((device->power.state < ACPI_STATE_D0)



