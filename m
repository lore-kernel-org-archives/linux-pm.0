Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363895;
	b=YDhgJxzpJQJefvJpki6o6Oy92evD2BM/7Dd9ayJo3Q5B2MkqDBgBX/TvKnC9m7ywlyIA
	 GaJ+VQBsZm3VQoa4ZjFm2cBGYN6WJVlaaCSQYHMK7Kx9qy8wA76oKAKGj+mFmPqUFrkOD
	 KiLY9U6KNJWoCQ2gCzczanSdfrtGyPAZdXDNXH4ThMelygJgVpHyCVuqyjpZ1X3x6qAIL
	 pvqu4e1JHxI4zUwvDjho9vZWWdkCRCJhKvyABu8U5N9aQxal/uOjBd/+prK5oPlb8UPzL
	 +MQSTpq0cuHEJ4iv9Btny8W0RlEEy/2zBPycoa+QjdVgp8mGSmntr6nLH4ekDMdbEtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363895;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=WNU7+wcZD/0XAKH5jOdBla56sHaUexpy+VfETgi/Jc0=;
	b=E0OF9kh37UkIGJbEAijEGLY/GVbo0uHZYsUCzVaI9/zvuWc6RqdDEmZbEgEnO5BcQx04
	 Q5+c/tia0bIFxg6iB8w3BA6dt9tqMBbjU12wmfnxUM87btzVjB19gKd4fTudpvJn2hD3x
	 Bm4C8PVqAEyzw9ya23FkseuRrrdNQyinrWwfuMOOkzVPohT+WJOrBGUeUUoQhxru75RTc
	 LPN2tU55Vdrzx1ZDUytHVM1mo+63W6hvlFRofb+LR/AT1TzfrfmRLIC6Qy2KcL9fJ3uZ3
	 r5OZInnW5Ri1pnfZg0jqbc1yHMWsz/fDAtMHHMEZZ9atLKC2BDONjnpuCo/twMpTjww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IlIHnMVl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A175E606A322;
	Tue, 15 Dec 2026 19:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IlIHnMVl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6ABC1F01564;
	Tue, 15 Dec 2026 19:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363895;
	bh=WNU7+wcZD/0XAKH5jOdBla56sHaUexpy+VfETgi/Jc0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IlIHnMVlvz6sGm3uFnpdvi9zxAgPW8MLgsWc6GwrO9F8xuKKASh5GA+oGBBGuP1SW
	 y+S73zk4nPcXOmfpXG7kfjzb4Qnpieqj4h4aaa36dwgjMvGkqmvsEv/ssfPTCaT1Ke
	 snpD0LF04UrOUQqievfqo331GpYbuzDCjXdXgPkuibYLxSsTbF2/LxxxY0xhCKC6+M
	 wlI3Ph9nJZEp8fOkCPiWdgPZn5JErfgKhJBdGypuYrk2Suupo49+uBpHt409mPaKHr
	 JxI+t6HwqVNFJPiqsarZZFpFeNUhIs+nQj8ypR7jH/oDU5C9BmYnGID5Ae+oosYgT8
	 g90APBR0S5EDA==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Elijah Mock <elijah@elijahmock.com>
Subject:
 [PATCH v1 01/14] ACPI: PM: Prevent leaking wakeup power resource list on
 release
Date: Tue, 15 Dec 2026 20:30:26 +0100
Message-ID: <2291115.irdbgypaU6@rafael.j.wysocki>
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

If acpi_wakeup_gpe_init() fails in acpi_bus_get_wakeup_device_flags()
after acpi_extract_power_resources() populates the wakeup power resource
list for the given device, its wakeup.flags.valid remains 0.  That
causes acpi_free_power_resources_lists() to skip the removal of the
wakeup power resource list and leak the entries in that list on
release.

Address that by freeing the wakeup power resource list at the end of
acpi_bus_get_wakeup_device_flags() if wakeup.flags.valid is zero.

Fixes: 993cbe595dda ("ACPI / PM: Take order attribute of wakeup power resources into account")
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/scan.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/acpi/scan.c b/drivers/acpi/scan.c
index 9218264f8da1..dfab7f0d78bf 100644
--- a/drivers/acpi/scan.c
+++ b/drivers/acpi/scan.c
@@ -1120,6 +1120,13 @@ static void acpi_bus_get_wakeup_device_flags(struct acpi_device *device)
 	err = acpi_device_sleep_wake(device, 0, 0, 0);
 	if (err)
 		pr_debug("error in _DSW or _PSW evaluation\n");
+
+	/*
+	 * If wakeup.flags.valid is unset, the wakeup power resources will not
+	 * be used, so free them.
+	 */
+	if (!device->wakeup.flags.valid)
+		acpi_power_resources_list_free(&device->wakeup.resources);
 }
 
 static void acpi_bus_init_power_state(struct acpi_device *device, int state)
-- 
2.51.3




