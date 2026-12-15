Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363863;
	b=4rWcIWClTW3iYIgG8AQfmH1ErosB/ULBP5z9pH/lw4zjfSWGE4PP98cxIjxPDR3i/3VX
	 KQoKovD15G3f1nzmaW0sbcKGk0cW0Jn44p6vUTBpSrQZcKIlrtMHaVZakZG0nY99qjc9z
	 jP6cbPKC/1lKmuemEi2pn1Vstcdzw3MJUti4JqwPjVMIvYMwUxZIu3sbykGmrqeVZ0eIT
	 UFRKMDi7JcS7AFzeR/G4oaaw37+Faut/2tUHPzNWUV51BZkEMWtr01QBlODGZRYb9h8NR
	 r5ZuXBKzSER8n9efAS4LKZ0yRhhDlC/sxEwNHBxWiQmFjkdg9iAVn/pArG3fN4vc/Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363863;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=Gp7+J5+PnoHHTfXRwoJAGOVRodUbTdnrnmNEyxzLTSE=;
	b=nAKhETFa1cTSRYfWk+ftRQzIcN4/mRaCxiqAfEufdNo6lxDIgXn/sNjXfjXpFihLXEz6
	 /Nd1SJaOkYzKnl+0VJm0l36ls+XCujhyUW2aTqcVasBq1r5z0ZlKjhnsUIdJhVLtMhIrT
	 3romHKWS0dPrzI8PmhRPbXuPtUU9oSvmXV0LN1P+OMOeTd6TcOXev3gBFa5RBEl0j8+p0
	 X89YuJuOOQ+0qkyaiIjDgC2TOyBnT4YOkcryKDtmpysu8vC7fXk86oFln7TBLzKnssLps
	 vLjB+owNQEb4D1Q/vEsrVNNMsD58ej9I95ytP+VqizbuS1j6B7SvXQEwbaKc19p1suA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXTuzlRR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAAB2606A338;
	Tue, 15 Dec 2026 19:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXTuzlRR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0192E1F01566;
	Tue, 15 Dec 2026 19:44:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363863;
	bh=Gp7+J5+PnoHHTfXRwoJAGOVRodUbTdnrnmNEyxzLTSE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IXTuzlRRzVzjSh8tRMZLEG+5sJ0yx7z8L7WgFOe+rwtb9y26DBuRZ0MU0OwtQmn0F
	 /SBRwkYK3rPtGGNYLfiYh94SIZME/uPIGBiFpa2Eldb+6VNqQxzgzJaducawACyPjQ
	 FW2VzIEJmsRMsSn+T7jPDCguCVBEBbLAwSO453Q7VubCbldKs1N79CkNAmMWxqTgud
	 f++G7uPW7w44mtaonYkFQWMAMWSWC5TODrOgwjNBIWRwZCwZS+uLJa56PadDHtTBv3
	 FfSfvE86AnMGmPagJnunrPksvptyoJVc00eNFrIi270+gZEIjdVVipvxdSoXpeMr2j
	 5PRWwMJqCGWbw==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Elijah Mock <elijah@elijahmock.com>
Subject:
 [PATCH v1 13/14] ACPI: PM: Clean up local variables in
 acpi_power_get_inferred_state()
Date: Tue, 15 Dec 2026 20:38:58 +0100
Message-ID: <2299855.Mh6RI2rZIc@rafael.j.wysocki>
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

Move declarations of two local variables in acpi_power_get_inferred_state()
to the code block in which they are used and drop unnecessary local
variable initializations.

No intentional functional impact.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/power.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/acpi/power.c b/drivers/acpi/power.c
index 362a483ffd04..9b250edb8dd9 100644
--- a/drivers/acpi/power.c
+++ b/drivers/acpi/power.c
@@ -772,9 +772,7 @@ int acpi_disable_wakeup_device_power(struct acpi_device *dev)
 
 int acpi_power_get_inferred_state(struct acpi_device *device, int *state)
 {
-	u8 list_state = ACPI_POWER_RESOURCE_STATE_OFF;
-	int result = 0;
-	int i = 0;
+	int i;
 
 	if (!device || !state)
 		return -EINVAL;
@@ -785,6 +783,8 @@ int acpi_power_get_inferred_state(struct acpi_device *device, int *state)
 	 */
 	for (i = ACPI_STATE_D0; i <= ACPI_STATE_D3_HOT; i++) {
 		struct list_head *list = &device->power.states[i].resources;
+		u8 list_state;
+		int result;
 
 		if (list_empty(list))
 			continue;
-- 
2.51.3




