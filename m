Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363877;
	b=Pc05tluLNbSwyAT+PxqL/GBUvv5BgXXhF1FOHBn9wWIN88eNk3gu0gxqFLX2qtq8HK3O
	 HN51UFxsM5Y6fnm+dhjUH7eqkXylhwWh5f65EPYVr4/cez6lqIYxcwwBt4GdEWsADjlDW
	 VETiAz7GZ4RDrCelRPTHetvAN0Uc7K8eetAmwRNvwbWpjRUkiRXk8jTI1smL+ap/UCj7E
	 Mf6x8NeCLUGP0lFxtI9IrLBtxQPnWyHvtWx8QXum9+Md+pKf70/X/+UZx4Q4z6aiErejz
	 EyHnxBSdPvqhc+TzpYuKD2DqCgcPAO123E/8AofF850/zhcmrdwTFwic7LsinZ/Friw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363877;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=yiKw0iX8f5MxKLGnRIHM4vNkoUy56xwENpj4LrNj/bA=;
	b=UPdENldniqvDRNZNINzAD1Ik/mLG0zzGy1jNUFoFAq4fmycfA1+CkFKO0hzD23nEACIK
	 c3Vf/tpiTKKconiowZV//P1IuXE6FrCHT0oRkajYXD/fV4YJvSkw0FgmX/lbPxztswYf3
	 60JLgKg16qYtvUjQPfUEPHfoYUyFFenlnXZB5c+qtRGDKuEaG4KXKh3kaYqdNMX/4XGdd
	 b3RW7DNZ2N9x8qvY5cpSNSRFCMNyjOt//4SApXA4iqncc31NCm3irF90joyh0y2O44itU
	 YWGKl6C/gGmJXAxzOX7cB1BMMJRWK1WHA7e+fzXhYs22neHykYdKZ8c+Vl9OO2TLUYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkbz5bK6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84ED0606A686;
	Tue, 15 Dec 2026 19:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkbz5bK6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 470791F00936;
	Tue, 15 Dec 2026 19:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363877;
	bh=yiKw0iX8f5MxKLGnRIHM4vNkoUy56xwENpj4LrNj/bA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lkbz5bK60Ge/KJ7YS7BEmU6ZkEuyogzpgh1mDY1rtQ+qeujzZcUjD9NvGWNYocvFm
	 /dPbJ2tjPKnO+I666j/aQrd5og/DJjvcNzVK8ovmIqb6K/wH3EGS4z1BpdIgBxEODN
	 lMbycEWLvBfqZybdr9ihan3UvBDf9EgzOVrS+mzlU8DLTsLGWcvLPxzaK+5QRLfoZ3
	 uGV9Q/x0Y1EtgXUWJ5F/UY6ASeEg3xyPCrOw1xHAPDsaxh8kpyx9uFeFx9SXYPGHQU
	 nKE9sE+KBN/NUU08SYFAjzVdQOj2Im1mdQqPwZzjoRFNIFGazTsv5Q8WAzW5YxEb8e
	 bJbMS3Hmk9vLg==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Elijah Mock <elijah@elijahmock.com>
Subject:
 [PATCH v1 08/14] ACPI: PM: Improve acpi_power_get_inferred_state() debug
 messaging
Date: Tue, 15 Dec 2026 20:35:50 +0100
Message-ID: <3379463.5fSG56mABF@rafael.j.wysocki>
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

Move the debug print statement, which is rather difficult to interpret,
from acpi_power_get_list_state() to the only caller of that function,
acpi_power_get_inferred_state(), and adjust it to be printed relative to
the ACPI handle of the device in question and include the power state
corresponding to the power resource list.

No functional impact beyond debug messaging.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/power.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/power.c b/drivers/acpi/power.c
index 67afb641d899..ea340333f41f 100644
--- a/drivers/acpi/power.c
+++ b/drivers/acpi/power.c
@@ -245,8 +245,6 @@ static int acpi_power_get_list_state(struct list_head *list, u8 *state)
 			break;
 	}
 
-	pr_debug("Power resource list is %s\n", str_on_off(cur_state));
-
 	*state = cur_state;
 	return 0;
 }
@@ -822,6 +820,9 @@ int acpi_power_get_inferred_state(struct acpi_device *device, int *state)
 		if (result)
 			return result;
 
+		acpi_handle_debug(device->handle, "Power resource list for %s is %s\n",
+				  acpi_power_state_string(i), str_on_off(list_state));
+
 		if (list_state == ACPI_POWER_RESOURCE_STATE_ON) {
 			*state = i;
 			return 0;
-- 
2.51.3




