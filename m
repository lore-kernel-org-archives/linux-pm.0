Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363890;
	b=ASZwzxMwv6snS0fm2F8vsqusJ/+xuKGpZCcqb25NNApM0ct1Ft6h71xRdt/bEbDD/iBk
	 TUzS+//GJPem4byKrVp0BBkktWs1orrvjYVcavhF0aYBLy2/ljG7qHMeDDPCvmM1xWN1x
	 tmbGZx61+xzPN19gpd5we30Bb2wMT2F/BnnL60bgzZNSaYd24/aSgTuHh/CS8Heqb+Dxn
	 cAhhDnG48zrknlQD4jdpPylPvOzgysTV2Uvy6BqAjTlOIUjEvPlF6pJ7AptJxlxIQWl22
	 UlMANWOYa9MFo6gnffZFQZdXhbxgy1XoJ4yEdqf//c+zD4V2L9ubP73QIZDAtLejdiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363890;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=a+Yw9Ekzc0/hKC3rzlyOns9+/3mEH+veDafqHKnZC/M=;
	b=U27xN7IsHngBoZ0vcM9iCP71bUiWRquLOGYSHqaSBqInzIMNdmBpnCv1zfRmfjxEDXOV
	 E5ktEbxZaFhfLBD0+stD7IhOCFfwMEt2V4I94eUObjK2EeWVUb2qbg1AVntQg9iQZduxs
	 1URGCiYeM0pwcOnN4gGUBirFIjbrs6ffzOAfrwLqWzDSiSEV3mjXXOFPpOwxfnvSTljyZ
	 KWTy1f8x8T+hSLz/aB7eC/pHHtT5F4F6APQ78O31rd1PrVeBYgxYrveDSC4r3vS8yGgZS
	 hCFpEDz2QwJ+GiEwUjDtIarTyQcHjBB3M5OYlZDLT2M9a2QMGO0lZBIFb9zrH8rbyFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H7L/vNof";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD40606A33D;
	Tue, 15 Dec 2026 19:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7L/vNof
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 771D01F0156F;
	Tue, 15 Dec 2026 19:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363890;
	bh=a+Yw9Ekzc0/hKC3rzlyOns9+/3mEH+veDafqHKnZC/M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H7L/vNof+ntrHa63x/E8x3T0bq53XZPXKW7D4LYSdxTLn/eoPzZFUvsdGap5oFqyC
	 gQzUxVfkpIBu+ir80iNlD9UlM57BrxhwnQjshE/zLUAokLZaW7LxieuHkbIWZPFsUJ
	 9MF9WFbjYXZhO97svPlvji3ZC3iCz7tz7zzWeqqI538v+mzjZA1Kl6xersE6Oa4TJB
	 QijZgeRBw0N05YhARMy5iDg4w9j8h0X4E48+JkFIwuuuJEQ3QvPzpARv6/0k3EJv22
	 rmAPUJ8P7JMOrT68OO/buWz8pWqotXzIvkFJd4arAqq4IuLG9Z4JBG56pX9+ThuSQn
	 Xmy+UzIFAom4g==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Elijah Mock <elijah@elijahmock.com>
Subject:
 [PATCH v1 03/14] ACPI: PM: Make acpi_power_transition() check power_resources
Date: Tue, 15 Dec 2026 20:32:09 +0100
Message-ID: <3457133.44csPzL39Z@rafael.j.wysocki>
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

No intentional functional impact.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/device_pm.c | 28 ++++++++++++----------------
 drivers/acpi/power.c     |  3 ++-
 2 files changed, 14 insertions(+), 17 deletions(-)

diff --git a/drivers/acpi/device_pm.c b/drivers/acpi/device_pm.c
index d975700936e8..b931716a7e99 100644
--- a/drivers/acpi/device_pm.c
+++ b/drivers/acpi/device_pm.c
@@ -227,16 +227,13 @@ int acpi_device_set_power(struct acpi_device *device, int state)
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
@@ -466,15 +463,14 @@ int acpi_device_update_power(struct acpi_device *device, int *state_p)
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
diff --git a/drivers/acpi/power.c b/drivers/acpi/power.c
index c77342a584f0..c70e415dafed 100644
--- a/drivers/acpi/power.c
+++ b/drivers/acpi/power.c
@@ -854,7 +854,8 @@ int acpi_power_transition(struct acpi_device *device, int state)
 	if (!device || (state < ACPI_STATE_D0) || (state > ACPI_STATE_D3_COLD))
 		return -EINVAL;
 
-	if (device->power.state == state || !device->flags.power_manageable)
+	if (device->power.state == state || !device->flags.power_manageable ||
+	    !device->power.flags.power_resources)
 		return 0;
 
 	if ((device->power.state < ACPI_STATE_D0)
-- 
2.51.3




