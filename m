Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363866;
	b=D2DQ6wnP7pg7fu00ij/fhiOYKr0XlNTrfAu9+PlKnd20hd5mtkcqrAAQ//Cijf7tDoBU
	 Gb4lxFXUgZB/MTny+lGwqab6rAawpS6lnxjnsrcClnVFImQGY+/yFNXRycUcIb2V7Pr55
	 J47HPvlPLDXDlfuZtDD2eaza/5iEujW+3jlgown+gPf5GQhFS2qAV9Id+kQFawZO78yej
	 6kOuygyNjGsQ5ebNh6OCWnY0hOsDxANY22r5FhzxzBxqsM8/YqPXLHFBUl8H3J5FlU9gP
	 VKQeXAfapu2C2/DKSazhJGdAQGd3CpDjXQ/X9TbKXbqcHgm4SkifKCv8nSBgCn3klNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363866;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=tXiI2UTj9LL3OZQfaZylYXIn+6pK90BgGJnslzEnrtc=;
	b=GLcNQh18TQWUHVGZ+T5w7htuNBSaVamIeZzQeYJ8NRLGKUFb4IJZF/BA3mIyRmEMxv4P
	 eKaG5+BqWxH7+lG4fcI7uF2sNUhvm0y9Bjt7ThrgpT/hx0C8cMGLGOwsPJidLR0mlVoia
	 IV3tPuydS4CnS+qsqbtyhDAVfmiGCjWT/S3ZOITJE9FFJFbHi937xcvC6S0IzdYZiuZFM
	 aY1GHFVCMfqL7fq2JoH9oR0ASKSm47MS75PVg9MgEzJ26MrebzbZk1C2/1yoDa7GBIeO6
	 wmSE+bz/7SvmUhBAZYPV0H5e0CPv3NKtCtE5VjsF0MV1eyggBM5BZ6M3hTQQuAMcvTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SP/rZc7X";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2271606A6AB;
	Tue, 15 Dec 2026 19:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SP/rZc7X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95CF71F01564;
	Tue, 15 Dec 2026 19:44:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363866;
	bh=tXiI2UTj9LL3OZQfaZylYXIn+6pK90BgGJnslzEnrtc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SP/rZc7XXVDbMi7admxO56PlWetTMXusi5HiUf0NARlmiDqvZTnbsW5a4Dbw88jnn
	 /soy7wq5q5QZ6dB2k9oxgzaycYgtlnwVTSULHa9pHNb9UiB/zwYrO8bhFx/gCePMWW
	 N3TWmUrDkM/6XH2v+XmdNbxdWEqti7K52CM7zIMmyu8efOA6g1/FOyIlpXDpYFdwbE
	 avjDUIRclxp3cb12UoWPrsqGuYPtAxud4GCneJjH5W7WBSJN7FoKmNCCR6KL9QwA4a
	 sXjCflUXpCnJz/7Uma2pY6nT3LTFJhnyhHuj9MtD/I9dp0SWBsfkggMndACq3xbqKS
	 TWFzK150G2//A==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Elijah Mock <elijah@elijahmock.com>
Subject:
 [PATCH v1 12/14] ACPI: PM: Fold __get_state() into acpi_power_update_state()
Date: Tue, 15 Dec 2026 20:38:19 +0100
Message-ID: <2734710.Lt9SDvczpP@rafael.j.wysocki>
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

Since acpi_power_update_state() is the only caller of and effectively
a wrapper around __get_state(), fold the latter into the former to
simplify the code and reduce its size.

No intentional functional impact.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/power.c | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/drivers/acpi/power.c b/drivers/acpi/power.c
index d5d43ef64d1e..362a483ffd04 100644
--- a/drivers/acpi/power.c
+++ b/drivers/acpi/power.c
@@ -189,33 +189,27 @@ int acpi_extract_power_resources(union acpi_object *package, unsigned int start,
 	return err;
 }
 
-static int __get_state(acpi_handle handle, u8 *state)
+static int acpi_power_update_state(struct acpi_power_resource *resource)
 {
-	acpi_status status = AE_OK;
+	acpi_handle handle = resource->device.handle;
 	unsigned long long sta = 0;
-	u8 cur_state;
+	acpi_status status;
+
+	if (resource->state != ACPI_POWER_RESOURCE_STATE_UNKNOWN)
+		return 0;
 
 	status = acpi_evaluate_integer(handle, "_STA", NULL, &sta);
 	if (ACPI_FAILURE(status))
 		return -ENODEV;
 
-	cur_state = sta & ACPI_POWER_RESOURCE_STATE_ON;
+	resource->state = sta & ACPI_POWER_RESOURCE_STATE_ON;
 
 	acpi_handle_debug(handle, "Power resource is %s\n",
-			  str_on_off(cur_state));
+			  str_on_off(resource->state));
 
-	*state = cur_state;
 	return 0;
 }
 
-static int acpi_power_update_state(struct acpi_power_resource *resource)
-{
-	if (resource->state != ACPI_POWER_RESOURCE_STATE_UNKNOWN)
-		return 0;
-
-	return __get_state(resource->device.handle, &resource->state);
-}
-
 static int acpi_power_get_list_state(struct list_head *list, u8 *state)
 {
 	struct acpi_power_resource_entry *entry;
-- 
2.51.3




